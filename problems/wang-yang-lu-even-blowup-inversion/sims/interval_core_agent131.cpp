#define main cover2main
#include "corebuild/cover2s.hpp"
#undef main
static unsigned chooseR131(const unsigned* a,int n,int target){
 auto dfs=[&](auto&&self,unsigned cand,int need)->unsigned{
   if(need<=0)return 0;if(__builtin_popcount(cand)<need)return ~0u;
   if(need==1)return cand&-cand;
   for(unsigned q=cand;q;q&=q-1){int v=__builtin_ctz(q);unsigned sub=self(self,cand&a[v],need-1);if(sub!=~0u)return sub|(1u<<v);}
   return ~0u;
 };unsigned r=dfs(dfs,(1u<<n)-1,target);return r==~0u?0:r;
}
struct GramWitness131{unsigned R=0;array<unsigned char,17> lab{};long long nodes=0;bool capped=false;};
static int gram131(int x,int y,int alt){if(alt){int z=((y&0x55)<<1)|((y&0xaa)>>1);return __builtin_parity((unsigned)(x&z));}return __builtin_parity((unsigned)(x&y));}
static GramWitness131 gramsearch131(const unsigned* adj,int n,int target,int k,int alt,long long cap){
 assert(k>=1&&k<=4&&(!alt||k%2==0));GramWitness131 res;unsigned all=(1u<<n)-1;int N=1<<k;
 unsigned compat[16]={};for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(gram131(x,y,alt))compat[x]|=1u<<y;
 // All linear isometries of the form. Their pointwise stabilizer on the
 // chosen label values makes orbit pruning exact.
 vector<array<unsigned char,16>> iso;array<unsigned char,4> bas{};
 auto gen=[&](auto&&self,int d)->void{if(d==k){array<unsigned char,16> map{};for(int x=1;x<N;x++)map[x]=map[x&(x-1)]^bas[__builtin_ctz(x)];iso.push_back(map);return;}
  for(int x=1;x<N;x++)if(gram131(x,x,alt)==gram131(1<<d,1<<d,alt)){
    bool ok=true;for(int j=0;j<d;j++)if(gram131(x,bas[j],alt)!=gram131(1<<d,1<<j,alt))ok=false;
    if(ok){int m=0;for(int s=0;s<(1<<d);s++){int y=0;for(int j=0;j<d;j++)if(s>>j&1)y^=bas[j];if(y==x)m=1;}if(!m){bas[d]=x;self(self,d+1);}}
  }
 };gen(gen,0);assert(!iso.empty());
 array<unsigned char,17> labs{};array<unsigned char,17> ord{};array<unsigned,17> initial{};for(int i=0;i<n;i++)initial[i]=(1u<<N)-1;
 vector<unsigned> reps(1u<<N);vector<unsigned char> have(1u<<N);
 auto getrep=[&](unsigned used){if(have[used])return reps[used];unsigned keep=(1u<<N)-1;for(auto&m:iso){bool ok=true;for(unsigned q=used;q;q&=q-1){int x=__builtin_ctz(q);if(m[x]!=x){ok=false;break;}}if(ok)for(int x=0;x<N;x++)if(m[x]<x)keep&=~(1u<<x);}have[used]=1;return reps[used]=keep;};
 auto dfs=[&](auto&&self,unsigned cand,unsigned R,const array<unsigned,17>& dom,int len,unsigned used)->bool{
   if(++res.nodes>cap){res.capped=true;return false;}if(len>=target){res.R=R;res.lab=labs;return true;}if(len+__builtin_popcount(cand)<target)return false;
   int v=-1,mi=N+1;for(unsigned q=cand;q;q&=q-1){int i=__builtin_ctz(q);int t=__builtin_popcount(dom[i]);if(t<mi){mi=t;v=i;if(mi==1)break;}}
   assert(v>=0&&mi>0);unsigned bit=1u<<v,rest=cand^bit;unsigned reps0=getrep(used);
   for(unsigned q=dom[v]&reps0;q;q&=q-1){int x=__builtin_ctz(q),p=0;while(p<len&&!(((adj[v]>>ord[p])&1)^gram131(x,labs[ord[p]],alt)))p++;
     for(int j=p;j<len;j++)assert(((adj[v]>>ord[j])&1)^gram131(x,labs[ord[j]],alt));
     labs[v]=x;for(int j=len;j>p;j--)ord[j]=ord[j-1];ord[p]=v;
     auto nd=dom;unsigned nc=rest;
     for(unsigned t=rest;t;t&=t-1){int i=__builtin_ctz(t);unsigned d=nd[i],good=0;for(unsigned yq=d;yq;yq&=yq-1){int y=__builtin_ctz(yq);bool seen=false,ok=true;for(int j=0;j<=len;j++){int a=((adj[i]>>ord[j])&1)^((compat[y]>>labs[ord[j]])&1);if(a)seen=true;else if(seen){ok=false;break;}}if(ok)good|=1u<<y;}nd[i]=good;if(!good)nc&=~(1u<<i);}
     if(self(self,nc,R|bit,nd,len+1,used|(1u<<x)))return true;
     for(int j=p;j<len;j++)ord[j]=ord[j+1];if(res.capped)return false;
   }
   return self(self,rest,R,dom,len,used);
 };dfs(dfs,all,0,initial,0,0);return res;
}
// A131 exact tight-core reduction and extension test, shape 69.
#include <map>
#include <set>
#include <sstream>
#include <unordered_map>
#include <random>
struct Core69{array<unsigned,12> adj{};map<pair<int,int>,int> par;};
static unsigned qcore(unsigned w){if(w>>8&1)w^=7u<<6;if(w>>11&1)w^=7u<<9;return (w&255)|((w>>1)&768);}
static unsigned lcore(unsigned q){return (q&255)|((q&768)<<1);}
static array<unsigned,12> canonical69(const unsigned* adj,unsigned a,unsigned b,int& aq,int& bq,int& delta,unsigned& key){
 key=~0u;array<unsigned,12> result{};
 for(int dual=0;dual<2;dual++)for(int sw=0;sw<2;sw++)for(int co=0;co<2;co++){
   int B=sw?9:6,C=sw?6:9;int compB=dual^co,compC=1^((adj[B]>>C)&1)^co;
   auto code=[&](int a,int b,int comp,array<int,3>& bestp){array<int,3> p{a,a+1,a+2};int best=64;
     do{int c=0;for(int j=0;j<3;j++)if(((adj[p[j]]>>b)&1)^comp)c|=1<<j;
       int t=3;for(int j=0;j<3;j++)for(int k=j+1;k<3;k++,t++)if(((adj[p[j]]>>p[k])&1)^dual)c|=1<<t;
       if(c<best){best=c;bestp=p;}
     }while(next_permutation(p.begin(),p.end()));return best;};
   array<int,3> bp,cp;int bc=code(B,C,compB,bp),cc=code(C,B,compC,cp);unsigned k=0;
   for(int j=0;j<6;j++){int i=dual?5-j:j;int x=((adj[i]>>B)&1)^dual,y=((adj[i]>>C)&1)^dual;k=(k<<2)|(x+2*y);}
   k=(k<<6)|bc;k=(k<<6)|cc;if(k>=key)continue;key=k;delta=dual;
   int p[12];for(int i=0;i<6;i++)p[i]=dual?5-i:i;for(int i=0;i<3;i++){p[6+i]=bp[i];p[9+i]=cp[i];}
   result.fill(0);unsigned aa=0,bb=0;for(int i=0;i<12;i++){if(a>>p[i]&1)aa|=1u<<i;if(b>>p[i]&1)bb|=1u<<i;for(int j=0;j<12;j++)if(i!=j&&(((adj[p[i]]>>p[j])&1)^dual))result[i]|=1u<<j;}aq=qcore(aa);bq=qcore(bb);
   // Key must specify the entire transformed tournament (no hash collision).
   for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)assert(result[i]>>j&1);
   for(int i=0;i<6;i++)for(int j=6;j<12;j++){int t=(key>>(12+2*(5-i)))&3;assert(((result[i]>>j)&1)==((t>>(j>=9))&1));}
   for(int i=0;i<3;i++)for(int j=0;j<3;j++)assert(((result[6+i]>>(9+j))&1)==(((bc>>i)^(cc>>j))&1));
 }
 return result;
}
struct Rep69{array<unsigned,4> col;array<unsigned char,17> ord;int alt=0;};
struct Abs69{long long nodes=0,reps=0;bool capped=false;int count=0;array<unsigned char,4096> covered{};vector<Rep69> all;};
static void enum69(const unsigned* adj,int alt,long long cap,Abs69& res){
 int n=12,k=4,N=16;unsigned all=(1u<<n)-1;unsigned compat[16]={};for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(gram131(x,y,alt))compat[x]|=1u<<y;
 vector<array<unsigned char,16>> iso;array<unsigned char,4> bas{};
 auto gen=[&](auto&&self,int d)->void{if(d==k){array<unsigned char,16> map{};for(int x=1;x<N;x++)map[x]=map[x&(x-1)]^bas[__builtin_ctz(x)];iso.push_back(map);return;}
  for(int x=1;x<N;x++)if(gram131(x,x,alt)==gram131(1<<d,1<<d,alt)){bool ok=true;for(int j=0;j<d;j++)if(gram131(x,bas[j],alt)!=gram131(1<<d,1<<j,alt))ok=false;
    if(ok){int m=0;for(int s=0;s<(1<<d);s++){int y=0;for(int j=0;j<d;j++)if(s>>j&1)y^=bas[j];if(y==x)m=1;}if(!m){bas[d]=x;self(self,d+1);}}
  }
 };gen(gen,0);assert(!iso.empty());
 array<unsigned char,17> labs{},ord{};array<unsigned,17> initial{};for(int i=0;i<n;i++)initial[i]=(1u<<N)-1;
 vector<unsigned> reps(1u<<N);vector<unsigned char> have(1u<<N);
 auto getrep=[&](unsigned used){if(have[used])return reps[used];unsigned keep=(1u<<N)-1;for(auto&m:iso){bool ok=true;for(unsigned q=used;q;q&=q-1){int x=__builtin_ctz(q);if(m[x]!=x){ok=false;break;}}if(ok)for(int x=0;x<N;x++)if(m[x]<x)keep&=~(1u<<x);}have[used]=1;return reps[used]=keep;};
 auto dfs=[&](auto&&self,unsigned cand,const array<unsigned,17>& dom,int len,unsigned used)->bool{
   if(++res.nodes>cap){res.capped=true;return true;}if(!cand){res.reps++;
     for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)assert(((adj[ord[i]]>>ord[j])&1)^gram131(labs[ord[i]],labs[ord[j]],alt));
     Rep69 rep{};rep.ord=ord;rep.alt=alt;for(int i=0;i<n;i++)for(int j=0;j<4;j++)if(labs[i]>>j&1)rep.col[j]|=1u<<i;Basis bb;for(auto x:rep.col)bb.add(x,0);assert(bb.r==4);res.all.push_back(rep);
     for(int x=0;x<N;x++){unsigned cross=0;for(int i=0;i<n;i++)if(gram131(x,labs[i],alt))cross|=1u<<i;unsigned w=all^cross;
       for(int j=0;j<=n;j++){if(!res.covered[w]){res.covered[w]=1;res.count++;}if(j<n)w^=1u<<ord[j];}}
     return res.count==(1<<n);
   }
   int v=-1,mi=N+1;for(unsigned q=cand;q;q&=q-1){int i=__builtin_ctz(q);int t=__builtin_popcount(dom[i]);if(t<mi){mi=t;v=i;if(mi==1)break;}}
   if(mi==0)return false;assert(v>=0);unsigned bit=1u<<v,rest=cand^bit;unsigned reps0=getrep(used);
   for(unsigned q=dom[v]&reps0;q;q&=q-1){int x=__builtin_ctz(q),p=0;while(p<len&&!(((adj[v]>>ord[p])&1)^gram131(x,labs[ord[p]],alt)))p++;
     labs[v]=x;for(int j=len;j>p;j--)ord[j]=ord[j-1];ord[p]=v;
     auto nd=dom;bool ok=true;for(unsigned t=rest;t;t&=t-1){int i=__builtin_ctz(t);unsigned d=nd[i],good=0;for(unsigned yq=d;yq;yq&=yq-1){int y=__builtin_ctz(yq);bool seen=false,valid=true;for(int j=0;j<=len;j++){int a=((adj[i]>>ord[j])&1)^((compat[y]>>labs[ord[j]])&1);if(a)seen=true;else if(seen){valid=false;break;}}if(valid)good|=1u<<y;}nd[i]=good;if(!good){ok=false;break;}}
     if(ok&&self(self,rest,nd,len+1,used|(1u<<x)))return true;for(int j=p;j<len;j++)ord[j]=ord[j+1];
   }return false;
 };dfs(dfs,all,initial,0,0);
}
// A positive rank certificate on n vertices, retaining at least 9+k.
static int rho9(const unsigned* adj,int n,int maxrank,long long cap,bool& capped,unsigned* cert=nullptr){
 if(unsigned R=chooseR131(adj,n,9)){if(cert)*cert=R;return 0;}
 for(int r=1;r<=maxrank;r++)for(int alt=0;alt<=int(r%2==0);alt++){
   auto w=gramsearch131(adj,n,9+r,r,alt,cap);capped|=w.capped;
   if(w.R){if(cert)*cert=w.R;assert(__builtin_popcount(w.R)==9+r);unsigned R=w.R,cor[17];for(int i=0;i<n;i++){cor[i]=adj[i];for(int j=0;j<n;j++)if(i!=j&&gram131(w.lab[i],w.lab[j],alt))cor[i]^=1u<<j;}while(R){unsigned src=0;for(unsigned q=R;q;q&=q-1){int i=__builtin_ctz(q);if((cor[i]&R)==(R^(1u<<i)))src|=1u<<i;}assert(__builtin_popcount(src)==1);R^=src;}return r;}
 }return -1;
}
static void buildext69(const Core69& core,const uint16_t* w,int m,unsigned off,unsigned* adj){
 for(int i=0;i<12;i++){adj[i]=core.adj[i];for(int j=0;j<m;j++)if(!(w[j]>>i&1))adj[i]|=1u<<(12+j);}
 for(int j=0;j<m;j++)adj[12+j]=w[j];int t=0;for(int j=0;j<m;j++)for(int k=j+1;k<m;k++,t++)if(off>>t&1)adj[12+j]|=1u<<(12+k);else adj[12+k]|=1u<<(12+j);
}
// Enumerate core representations of the size needed for a positive
// single-extension witness. Each representation simultaneously certifies
// every outside pattern that agrees on the retained core; deleted bits free.
struct Batch131 {long long nodes=0,reps=0;bool capped=false;int count=0;};
static Batch131 batchsingle131(const unsigned* adj,int k,int alt,long long cap,Abs69& a){
 int n=12,N=1<<k,target=8+k;unsigned all=4095;Batch131 st;
 unsigned compat[16]={};for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(gram131(x,y,alt))compat[x]|=1u<<y;
 vector<array<unsigned char,16>> iso;array<unsigned char,4> bas{};
 auto gen=[&](auto&&self,int d)->void{if(d==k){array<unsigned char,16> map{};for(int x=1;x<N;x++)map[x]=map[x&(x-1)]^bas[__builtin_ctz(x)];iso.push_back(map);return;}
  for(int x=1;x<N;x++)if(gram131(x,x,alt)==gram131(1<<d,1<<d,alt)){
    bool ok=true;for(int j=0;j<d;j++)if(gram131(x,bas[j],alt)!=gram131(1<<d,1<<j,alt))ok=false;
    if(ok){int m=0;for(int s=0;s<(1<<d);s++){int y=0;for(int j=0;j<d;j++)if(s>>j&1)y^=bas[j];if(y==x)m=1;}if(!m){bas[d]=x;self(self,d+1);}}
  }
 };gen(gen,0);assert(!iso.empty());
 array<unsigned char,17> labs{},ord{};array<unsigned,17> initial{};for(int i=0;i<n;i++)initial[i]=(1u<<N)-1;
 vector<unsigned> reps(1u<<N);vector<unsigned char> have(1u<<N);
 auto getrep=[&](unsigned used){if(have[used])return reps[used];unsigned keep=(1u<<N)-1;for(auto&m:iso){bool ok=true;for(unsigned q=used;q;q&=q-1){int x=__builtin_ctz(q);if(m[x]!=x){ok=false;break;}}if(ok)for(int x=0;x<N;x++)if(m[x]<x)keep&=~(1u<<x);}have[used]=1;return reps[used]=keep;};
 auto dfs=[&](auto&&self,unsigned cand,unsigned R,const array<unsigned,17>& dom,int len,unsigned used)->bool{
   if(++st.nodes>cap){st.capped=true;return true;}if(len==target){st.reps++;assert(__builtin_popcount(R)==len);for(int i=0;i<len;i++)for(int j=i+1;j<len;j++)assert(((adj[ord[i]]>>ord[j])&1)^gram131(labs[ord[i]],labs[ord[j]],alt));unsigned deleted=all^R;
     for(int x=0;x<N;x++){unsigned cross=0;for(int i=0;i<len;i++)if(gram131(x,labs[ord[i]],alt))cross|=1u<<ord[i];unsigned w=R^cross;
       for(int j=0;j<=len;j++){for(unsigned t=deleted;;t=(t-1)&deleted){unsigned ww=w|t;if(!a.covered[ww]){a.covered[ww]=1;a.count++;st.count++;}if(!t)break;}if(j<len)w^=1u<<ord[j];}}
     return a.count==4096;}
   if(len+__builtin_popcount(cand)<target)return false;int v=-1,mi=N+1;for(unsigned q=cand;q;q&=q-1){int i=__builtin_ctz(q);int t=__builtin_popcount(dom[i]);if(t<mi){mi=t;v=i;if(mi==1)break;}}
   assert(v>=0&&mi>0);unsigned bit=1u<<v,rest=cand^bit;unsigned reps0=getrep(used);
   for(unsigned q=dom[v]&reps0;q;q&=q-1){int x=__builtin_ctz(q),p=0;while(p<len&&!(((adj[v]>>ord[p])&1)^gram131(x,labs[ord[p]],alt)))p++;
     for(int j=p;j<len;j++)assert(((adj[v]>>ord[j])&1)^gram131(x,labs[ord[j]],alt));labs[v]=x;for(int j=len;j>p;j--)ord[j]=ord[j-1];ord[p]=v;
     auto nd=dom;unsigned nc=rest;for(unsigned t=rest;t;t&=t-1){int i=__builtin_ctz(t);unsigned d=nd[i],good=0;for(unsigned yq=d;yq;yq&=yq-1){int y=__builtin_ctz(yq);bool seen=false,valid=true;for(int j=0;j<=len;j++){int b=((adj[i]>>ord[j])&1)^((compat[y]>>labs[ord[j]])&1);if(b)seen=true;else if(seen){valid=false;break;}}if(valid)good|=1u<<y;}nd[i]=good;if(!good)nc&=~(1u<<i);}
     if(self(self,nc,R|bit,nd,len+1,used|(1u<<x)))return true;for(int j=p;j<len;j++)ord[j]=ord[j+1];
   }return self(self,rest,R,dom,len,used);
 };dfs(dfs,all,0,initial,0,0);return st;
}
// A compact reusable triple-obstruction table for one rank-four witness.
static bool interval_on131(){static bool enabled=!getenv("A131_DISABLE_INTERVAL");return enabled;}
struct Tri131 {array<unsigned char,4096> qm{};array<uint64_t,1024> tri{};array<unsigned char,256> same{};
 bool has(unsigned a,unsigned b) const {unsigned key=(a<<8)|b;return (tri[key>>6]>>(key&63))&1;}
 bool hits(const array<uint16_t,4>& w) const {unsigned v[4];for(int i=0;i<4;i++)v[i]=qm[w[i]];
 if(interval_on131())for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(v[i]==v[j]&&same[v[i]])return true;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(has(v[i]^v[j],v[i]^v[k]))return true;return false;}
};
static Tri131 makeTri131(const Rep69& rep){Tri131 f;Basis b;for(auto x:rep.col)b.add(x,0);assert(b.r==4);unsigned free=0;for(int j=0;j<12;j++)if(!b.v[j])free|=1u<<j;
 auto q=[&](unsigned w){unsigned r=b.reduce(w),v=0;int t=0;for(unsigned s=free;s;s&=s-1)v|=((r>>__builtin_ctz(s))&1)<<t++;return v;};
 for(int j=0;j<12;j++)f.qm[1<<j]=q(1u<<j);for(int w=1;w<4096;w++)if(w&(w-1))f.qm[w]=f.qm[w&(w-1)]^f.qm[w&-w];
 int P[13],np=1;P[0]=0;unsigned u=0;for(int j=0;j<12;j++){u^=1u<<rep.ord[j];int x=f.qm[u];if(find(P,P+np,x)==P+np)P[np++]=x;}
 for(int i=0;i<np;i++)for(int j=0;j<np;j++)for(int k=0;k<np;k++){unsigned key=((P[i]^P[j])<<8)|(P[i]^P[k]);f.tri[key>>6]|=1ull<<(key&63);f.same[P[i]^P[j]^P[k]^f.qm[4095]]=1;}return f;
}
// Exact rank-five interval-augmentation pair witnesses from one checked rank-four
// core representation. A returned orientation bit is a genuine certificate.
struct Aug131 {
 struct Interval {unsigned l,r,I;};
 array<unsigned char,4096> qm{};
 array<signed char,4096> lab{};
 array<unsigned,13> S{};
 array<unsigned char,13> P{};
 array<vector<Interval>,256> ints;
 int alt=0;
 explicit Aug131(const Rep69& rep):alt(rep.alt){
  qm=makeTri131(rep).qm;lab.fill(-1);
  // If cross=L*a, the actual new label is G*a, G=I or hyperbolic swap.
  // Because G^2=I, Gram(G*a,G*b)=Gram(a,b).
  for(int x=0;x<16;x++){unsigned w=0;for(int j=0;j<4;j++)if(x>>j&1)w^=rep.col[j];assert(lab[w]==-1);lab[w]=x;}
  S[0]=4095;P[0]=qm[S[0]];
  for(int i=0;i<12;i++){S[i+1]=S[i]^(1u<<rep.ord[i]);P[i+1]=qm[S[i+1]];}
  for(unsigned l=0;l<12;l++)for(unsigned r=l+1;r<=12;r++){unsigned c=P[l]^P[r];if(c)ints[c].push_back({l,r,S[l]^S[r]});}
 }
 unsigned mask(unsigned x,unsigned y)const{
  unsigned a=qm[x],b=qm[y],m=0;
  // All caller patterns have survived the rank-four single cover.
  if(find(P.begin(),P.end(),a)!=P.end()||find(P.begin(),P.end(),b)!=P.end())return 0;
  for(unsigned s=0;s<=12;s++){unsigned c=a^P[s];if(ints[c].empty())continue;
   for(unsigned t=0;t<=12;t++)if((b^P[t])==c){
    if(s==t)return 3; // same gap, choose either mutual order
    for(auto I:ints[c]){
     assert(s!=I.l&&s!=I.r&&t!=I.l&&t!=I.r);
     int u=lab[x^S[s]^I.I],v=lab[y^S[t]^I.I];assert(u>=0&&v>=0);
     unsigned bit=(s<t)^gram131(u,v,alt)^1^(I.l<s&&s<I.r)^(I.l<t&&t<I.r);
     m|=1u<<bit;if(m==3)return m;
    }
   }
  }return m;
 }
};
struct Cand69{array<uint16_t,4> w;uint16_t p;};
struct Stats69{long long models=0,params=0,elim=0,initial=0,remain=0,ranklow=0,absorb=0,trip=0,cores=0,caps=0,unknownlow=0,nodes=0,reps=0,tuplecaps=0;};
static void analyze69(unsigned key,const Core69& core,Stats69& st,long long cap,bool triple){
 int n=12,target=9;int low=-1;bool lowcap=false;if(chooseR131(core.adj.data(),n,target))low=0;else for(int r=1;r<=3&&low<0;r++)for(int alt=0;alt<=int(r%2==0)&&low<0;alt++){
   auto w=gramsearch131(core.adj.data(),n,target+r,r,alt,2000000);if(w.R){low=r;unsigned R=w.R,cor[17];for(int i=0;i<n;i++){cor[i]=core.adj[i];for(int j=0;j<n;j++)if(i!=j&&gram131(w.lab[i],w.lab[j],alt))cor[i]^=1u<<j;}while(R){unsigned src=0;for(unsigned q=R;q;q&=q-1){int i=__builtin_ctz(q);if((cor[i]&R)==(R^(1u<<i)))src|=1u<<i;}assert(__builtin_popcount(src)==1);R^=src;}}else if(w.capped)lowcap=true;
 }
 cerr<<"core "<<key<<" p="<<core.par.size()<<" low="<<low<<endl;st.cores++;st.params+=core.par.size();for(auto&[p,c]:core.par)st.models+=c;
 if(low>=0){st.ranklow++;st.elim+=core.par.size();return;}
 if(lowcap){st.unknownlow++;cout<<"lowcap "<<key<<"\n";return;}
 Abs69 a;enum69(core.adj.data(),0,cap,a);bool cap0=a.capped;if(a.count<4096){a.capped=false;enum69(core.adj.data(),1,a.nodes+cap,a);}st.caps+=cap0||a.capped;st.nodes+=a.nodes;st.reps+=a.reps;
 int her[4]={};int hercap=0;auto beforebatch=a.covered;
 for(int k=0;k<=3;k++)for(int alt=0;alt<=int(k>0&&k%2==0);alt++){auto b=batchsingle131(core.adj.data(),k,alt,2000000,a);her[k]+=b.count;hercap+=b.capped;cerr<<"  batch k="<<k<<" alt="<<alt<<" nodes="<<b.nodes<<" reps="<<b.reps<<" new="<<b.count<<" cap="<<b.capped<<endl;}
 cerr<<"  hereditary singles ranks="<<her[0]<<","<<her[1]<<","<<her[2]<<","<<her[3]<<" caps="<<hercap<<" total covered="<<a.count<<endl;
 if(getenv("A131_COMPARE")){int err=0;for(int w=0;w<4096;w++)if(!beforebatch[w]){unsigned adj[17]={};uint16_t ww=w;buildext69(core,&ww,1,0,adj);bool capped=false;int r=rho9(adj,13,3,200000,capped);if(!capped&&bool(r>=0)!=bool(a.covered[w]))err++;}cerr<<"  batch comparison mismatches="<<err<<endl;assert(!err);}
 array<vector<uint16_t>,1024> bad;for(int w=0;w<4096;w++)if(!a.covered[w])bad[qcore(w)].push_back(w);
 // Process raw tuple candidates in fixed-size chunks. Early filters are
 // ordinary positive triple certificates, and never omit a survivor.
 mt19937 rng(key);shuffle(a.all.begin(),a.all.end(),rng);vector<Tri131> early;
 size_t m=min<size_t>(a.all.size(),getenv("A131_EARLY")?atoi(getenv("A131_EARLY")):64);for(size_t i=0;i<m;i++)early.push_back(makeTri131(a.all[i]));
 vector<pair<int,int>> params;vector<long long> before;vector<Cand69> cand;long long raw=0;vector<Cand69> chunk;chunk.reserve(1<<18);
 auto flush=[&](){for(auto&f:early){size_t keep=0;for(auto&c:chunk)if(!f.hits(c.w))chunk[keep++]=c;chunk.resize(keep);if(chunk.empty())break;}
   if(cand.size()+chunk.size()>10000000)return false;cand.insert(cand.end(),chunk.begin(),chunk.end());chunk.clear();return true;};
 for(auto&[p,mult]:core.par){int id=params.size();params.push_back(p);before.push_back(0);int aq=p.first,offset=p.second;
   for(int x=0;x<1024;x++)if(!bad[x].empty()&&!bad[x^aq].empty())for(int y=0;y<1024;y++)if(!bad[y].empty()&&!bad[(triple?x:0)^y^offset].empty())
     for(auto w1:bad[x])for(auto w2:bad[x^aq])for(auto w3:bad[y])for(auto w4:bad[(triple?x:0)^y^offset]){chunk.push_back({{w1,w2,w3,w4},(uint16_t)id});before[id]++;raw++;if(chunk.size()==(1<<18)&&!flush()){st.tuplecaps++;cout<<"tuplecap "<<key<<"\n";return;}}
 }
 if(!flush()){st.tuplecaps++;cout<<"tuplecap "<<key<<"\n";return;}
 cerr<<"  cover="<<a.count<<" candidates="<<raw<<" after early="<<cand.size()<<" reps="<<a.reps<<endl;st.initial+=raw;if(cand.empty()){if(raw)st.trip++;else st.absorb++;st.elim+=core.par.size();return;}
 // For each known rank-four core representation, quotient by its column
 // space. Prefix/suffix classes P record all insertions. Three outside
 // vectors can be inserted with a common nonzero class iff their two
 // differences occur as differences from the same element of P.
 size_t epoch=m;for(size_t i=m;i<a.all.size();i++){if(cand.empty())break;auto f=makeTri131(a.all[i]);epoch++;size_t keep=0;for(auto&c:cand)if(!f.hits(c.w))cand[keep++]=c;cand.resize(keep);if(epoch%100==0)cerr<<"  rep "<<epoch<<" remaining "<<keep<<endl;}
 // For each pair, independently certify both possible mutual arcs.
 // Cache only positive universal pair obstructions; an unknown is kept.
 // Positive witnesses extend to all patterns agreeing on retained core
 // coordinates; deleted outside vertices also give wildcard positions.
 unordered_map<unsigned,int> pairs;map<unsigned,unordered_map<uint32_t,int>> wildcard;long long pairhits=0,searches=0,wildhits=0,augboth=0,augorient=0;size_t pkeep=0;
 vector<Aug131> aug; if(interval_on131()&&!cand.empty()){size_t lim=min(a.all.size(),size_t(getenv("A131_AUG_REPS")?max(0,atoi(getenv("A131_AUG_REPS"))):128));aug.reserve(lim);for(size_t i=0;i<lim;i++)aug.emplace_back(a.all[i]);}
 auto augmask=[&](unsigned x,unsigned y){unsigned m=0;for(auto&f:aug){m|=f.mask(x,y);if(m==3)break;}return m;};
 auto wk=[&](unsigned mask,unsigned x,unsigned y,int off){unsigned R=mask&4095;bool a=mask>>12&1,b=mask>>13&1;return (a?x&R:0)|((b?y&R:0)<<12)|((a&&b?off:0)<<24);};
 auto certpair=[&](unsigned x,unsigned y,int off){for(auto&[m,keys]:wildcard)if(keys.count(wk(m,x,y,off))){wildhits++;return true;}
   uint16_t ww[2]={(uint16_t)x,(uint16_t)y};unsigned adj[17]={};buildext69(core,ww,2,off,adj);bool capped=false;unsigned R=0;searches++;int r=rho9(adj,14,4,50000,capped,&R);
   if(r<0)return false;assert(__builtin_popcount(R)==9+r);wildcard[R][wk(R,x,y,off)]=r;return true;};
 for(auto& cc:cand){bool hit=false;for(int i=0;i<4&&!hit;i++)for(int j=i+1;j<4&&!hit;j++){
   unsigned x=min(cc.w[i],cc.w[j]),y=max(cc.w[i],cc.w[j]),key=x|(y<<12);auto it=pairs.find(key);
   if(it==pairs.end()){unsigned m=augmask(x,y);augboth+=m==3;augorient+=__builtin_popcount(m);bool both=((m&1)||certpair(x,y,0))&&((m&2)||certpair(x,y,1));it=pairs.emplace(key,both).first;}if(it->second){hit=true;pairhits++;}
 }if(!hit)cand[pkeep++]=cc;}cand.resize(pkeep);
 cerr<<"  pair tests="<<pairs.size()<<" eliminated tuples="<<pairhits<<" remain="<<cand.size()<<" literal searches="<<searches<<" wildcard hits="<<wildhits<<" masks="<<wildcard.size()<<" interval both="<<augboth<<" interval orientations="<<augorient<<endl;
 vector<long long> after(params.size());for(auto&c:cand)after[c.p]++;for(size_t i=0;i<params.size();i++)if(!after[i])st.elim++;
 cerr<<"  remain="<<cand.size()<<endl;st.remain+=cand.size();if(cand.empty())st.trip++;
 if(!cand.empty()){cout<<"residual core="<<key<<" cover="<<a.count<<" params="<<params.size()<<" initial=";for(auto x:before)cout<<x<<",";cout<<" remain=";for(auto x:after)cout<<x<<",";cout<<" reps="<<a.reps<<" cap="<<(cap0||a.capped)<<"\n";for(size_t ti=0;ti<min<size_t>(cand.size(),20);ti++){auto&c=cand[ti];auto p=params[c.p];cout<<"tuple "<<key<<" "<<p.first<<" "<<p.second<<" ";for(auto w:c.w)cout<<w<<",";cout<<"\n";}}
}
// The outside types form two pairs or one pair plus two singles
// in F2^4 / span(core types). The outside order can be chosen freely.
struct Desc131 {bool triple;int a,b;unsigned ga,gb;};
static Desc131 desc131(const string& full){
 assert(full.size()==16);vector<int> z;int ct[16]={};for(char c:full){int x=c<='9'?c-'0':c-'a'+10;assert(x>=0&&x<16);z.push_back(x);ct[x]++;}
 assert(ct[0]==6);int h1=-1,h2=-1;for(int x:z)if(x&&ct[x]==3){if(h1<0)h1=x;else if(x!=h1){if(h2<0)h2=x;else assert(h2==x);}}
 assert(h1>0&&h2>0&&h1!=h2);int H[4]={0,h1,h2,h1^h2};vector<int> R,O;string small;
 for(int i=0;i<16;i++){int x=z[i];if(x==0||x==h1||x==h2){R.push_back(i);small+='0'+(x==0?0:x==h1?1:2);}else O.push_back(i);}
 assert(small=="000000111222"&&O.size()==4);auto co=[&](int i){int x=z[i],r=16;for(int h:H)r=min(r,x^h);return r;};
 bool found=false;do{if(co(O[0])==co(O[1])&&co(O[0])&&co(O[2])&&co(O[3])&&co(O[0])!=co(O[2])){found=true;break;}}while(next_permutation(O.begin(),O.end()));assert(found);
 bool triple=co(O[2])!=co(O[3]);if(triple)assert((co(O[0])^co(O[2])^co(O[3]))==0);
 auto coeff=[&](int x){for(int i=0;i<4;i++)if(H[i]==x)return i;assert(false);return -1;};
 auto gap=[&](int i){unsigned g=0;for(int k=0;k<12;k++)if(R[k]>i)g|=1u<<k;return g;};
 Desc131 d{triple,coeff(z[O[0]]^z[O[1]]),coeff(z[O[2]]^z[O[3]]^(triple?z[O[0]]:0)),gap(O[0])^gap(O[1]),gap(O[2])^gap(O[3])^(triple?gap(O[0]):0)};
 cerr<<"shape="<<full<<" outside=";for(int i:O)cerr<<i<<",";cerr<<" triple="<<d.triple<<" coeff="<<d.a<<","<<d.b<<" gaps="<<d.ga<<","<<d.gb<<endl;return d;
}
int main(int argc,char**argv){string full=getenv("A131_SHAPE")?getenv("A131_SHAPE"):"000000111222478c";auto ds=desc131(full);string rows="000000111222";int n=12;array<U,2> z{7u<<6,7u<<9};Cover c(n,z,0);AllOrders ao(c,10000000);ao.run();assert(!ao.stopped);cerr<<"core cover states="<<c.states<<" counts="<<c.cnt[1]<<","<<c.cnt[2]<<","<<c.cnt[3]<<"\n";
 map<unsigned,Core69> cores;long long models=0;for(int u1=0;u1<c.sz;u1++)for(int u2=0;u2<c.sz;u2++)for(int d=0;d<4;d++){
   int q[4]={0,u1,u2,u1^u2};bool ok=true;for(int l=1;l<4;l++)if(c.f[l][q[l]]||(c.must[l][q[l]]&(1<<(__builtin_parity((unsigned)(d&l))^1))))ok=false;if(!ok)continue;
   unsigned u[2]={lcore(u1),lcore(u2)};assert(c.qmap[u[0]]==u1&&c.qmap[u[1]]==u2);for(int off=0;off<2;off++){
     unsigned adj[12]={};int cr[2]={((d&1))|(off<<1),off|(d&2)};for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int a=rows[i]-'0',b=rows[j]-'0',ui=((u[0]>>i)&1)|(((u[1]>>i)&1)<<1),uj=((u[0]>>j)&1)|(((u[1]>>j)&1)<<1);int ca=((a&1)?cr[0]:0)^((a&2)?cr[1]:0);int back=__builtin_parity((unsigned)((a&uj)^(b&ui)^(ca&b)));if(back)adj[j]|=1u<<i;else adj[i]|=1u<<j;}
     auto umask=[&](int t){return ((t&1)?u[0]:0)^((t&2)?u[1]:0);};int aq,bq,delta;unsigned key;auto a=canonical69(adj,umask(ds.a)^ds.ga,umask(ds.b)^ds.gb,aq,bq,delta,key);auto&v=cores[key];if(v.par.empty())v.adj=a;else assert(v.adj==a);if(ds.triple&&delta)bq^=63;v.par[{aq,bq}]++;models++;
   }
 }
 assert(models==604872&&cores.size()==9464);
 cerr<<"core models="<<models<<" classes="<<cores.size()<<"\n";int start=argc>1?atoi(argv[1]):0,limit=argc>2?atoi(argv[2]):cores.size(),inc=argc>3?atoi(argv[3]):1;long long cap=argc>4?atoll(argv[4]):1000000;assert(inc>0);Stats69 st;int index=0;
 for(auto&[key,core]:cores){int j=index++;if(j<start||j>=limit||(j-start)%inc)continue;analyze69(key,core,st,cap,ds.triple);if(st.cores%100==0){cerr<<"progress "<<j+1<<" cores="<<st.cores<<" params="<<st.params<<" elim="<<st.elim<<" initial="<<st.initial<<" remain="<<st.remain<<"\n";}}
 cerr<<"TOTAL cores="<<st.cores<<" models="<<st.models<<" params="<<st.params<<" eliminated="<<st.elim<<" low="<<st.ranklow<<" single="<<st.absorb<<" triple_or_pair="<<st.trip<<" initial="<<st.initial<<" remain="<<st.remain<<" caps="<<st.caps<<" lowcap="<<st.unknownlow<<" tuplecap="<<st.tuplecaps<<" nodes="<<st.nodes<<" reps="<<st.reps<<"\n";
}
