#include <bits/stdc++.h>
using namespace std;
using U=unsigned;
int gram(int x,int y,int alt){if(alt)y=((y&0x55)<<1)|((y&0xaa)>>1);return __builtin_parity(U(x&y));}
struct Basis{array<U,17> v{};int r=0;void add(U x){for(int i=16;i>=0;i--)if(x>>i&1){if(v[i])x^=v[i];else{v[i]=x;r++;return;}}}U reduce(U x)const{for(int i=16;i>=0;i--)if(x>>i&1)x^=v[i];return x;}};
struct SearchStats{long long nodes=0,reps=0;bool capped=false;};
// One common exact deletion-aware label enumerator. Only verified leaves
// are accepted; a cap aborts without drawing a negative conclusion.
template<class Callback> SearchStats enumerate(const U* adj,int n,int k,int alt,int target,long long cap,Callback cb){
 int N=1<<k;U all=(1u<<n)-1;SearchStats st;U compat[16]={};for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(gram(x,y,alt))compat[x]|=1u<<y;
 vector<array<unsigned char,16>> iso;array<unsigned char,4> bas{};
 auto gen=[&](auto&&self,int d)->void{if(d==k){array<unsigned char,16> m{};for(int x=1;x<N;x++)m[x]=m[x&(x-1)]^bas[__builtin_ctz(x)];iso.push_back(m);return;}for(int x=1;x<N;x++)if(gram(x,x,alt)==gram(1<<d,1<<d,alt)){bool ok=true;for(int j=0;j<d;j++)if(gram(x,bas[j],alt)!=gram(1<<d,1<<j,alt))ok=false;if(ok){bool dep=false;for(int s=0;s<(1<<d);s++){int y=0;for(int j=0;j<d;j++)if(s>>j&1)y^=bas[j];if(y==x)dep=true;}if(!dep){bas[d]=x;self(self,d+1);}}}};gen(gen,0);assert(!iso.empty());
 array<unsigned char,17> labs{},ord{};array<U,17> initial{};for(int i=0;i<n;i++)initial[i]=(1u<<N)-1;
 vector<U> orbit(1u<<N);vector<unsigned char> have(1u<<N);auto getrep=[&](U used){if(have[used])return orbit[used];U keep=(1u<<N)-1;for(auto&m:iso){bool ok=true;for(U q=used;q;q&=q-1){int x=__builtin_ctz(q);if(m[x]!=x){ok=false;break;}}if(ok)for(int x=0;x<N;x++)if(m[x]<x)keep&=~(1u<<x);}have[used]=1;return orbit[used]=keep;};
 auto dfs=[&](auto&&self,U cand,U R,const array<U,17>&dom,int len,U used)->bool{
  if(++st.nodes>cap){st.capped=true;return true;}if(len==target){st.reps++;for(int i=0;i<len;i++)for(int j=i+1;j<len;j++)assert(((adj[ord[i]]>>ord[j])&1)^gram(labs[ord[i]],labs[ord[j]],alt));return cb(R,labs,ord,len);}
  if(len+__builtin_popcount(cand)<target)return false;int v=-1,mi=N+1;for(U q=cand;q;q&=q-1){int i=__builtin_ctz(q),t=__builtin_popcount(dom[i]);if(t<mi){v=i;mi=t;if(mi==1)break;}}assert(v>=0&&mi>0);U bit=1u<<v,rest=cand^bit;
  for(U q=dom[v]&getrep(used);q;q&=q-1){int x=__builtin_ctz(q),p=0;while(p<len&&!(((adj[v]>>ord[p])&1)^gram(x,labs[ord[p]],alt)))p++;for(int j=p;j<len;j++)assert(((adj[v]>>ord[j])&1)^gram(x,labs[ord[j]],alt));labs[v]=x;for(int j=len;j>p;j--)ord[j]=ord[j-1];ord[p]=v;
   auto nd=dom;U nc=rest;for(U t=rest;t;t&=t-1){int i=__builtin_ctz(t);U good=0;for(U yq=nd[i];yq;yq&=yq-1){int y=__builtin_ctz(yq);bool seen=false,ok=true;for(int j=0;j<=len;j++){int b=((adj[i]>>ord[j])&1)^((compat[y]>>labs[ord[j]])&1);if(b)seen=true;else if(seen){ok=false;break;}}if(ok)good|=1u<<y;}nd[i]=good;if(!good)nc&=~(1u<<i);}
   if(self(self,nc,R|bit,nd,len+1,used|(1u<<x)))return true;for(int j=p;j<len;j++)ord[j]=ord[j+1];
  }return self(self,rest,R,dom,len,used);
 };dfs(dfs,all,0,initial,0,0);return st;
}
struct Rep {array<U,4> col{};array<unsigned char,17> ord{};int alt;};
struct Core {array<U,12> adj{};set<pair<int,int>> par;bool triple=true;};
U qc(U w){if(w>>8&1)w^=7u<<6;if(w>>11&1)w^=7u<<9;return (w&255)|((w>>1)&768);}
Core decode(U key,string shape,bool params=true){Core c;auto add=[&](int i,int j,int x){if(x)c.adj[i]|=1u<<j;else c.adj[j]|=1u<<i;};int bc=(key>>6)&63,cc=key&63;
 for(int i=0;i<6;i++)for(int j=i+1;j<12;j++){int t=(key>>(12+2*(5-i)))&3;add(i,j,j<6?1:((t>>(j>=9))&1));}
 for(int i=0;i<3;i++)for(int j=0;j<3;j++)add(6+i,9+j,((bc>>i)^(cc>>j))&1);
 for(int b:{6,9}){int code=b==6?bc:cc,t=3;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++,t++)add(b+i,b+j,(code>>t)&1);}
 if(!params)return c;
 // Recover all admissible relation parameters, using all inverse color
 // permutations, not merely the canonical tie-break of the old generator.
 // R is the 12-vertex reference order; Z columns are B,C indicators.
 // In the reference order, B_H restricted to ker(Z^T) must vanish.
 int da=3,db=0;U ga=0,gb=shape=="69"?0:4064;
 for(int dual=0;dual<2;dual++)for(int sw=0;sw<2;sw++){
  array<int,3> bp{sw?9:6,sw?10:7,sw?11:8};do{array<int,3> cp{sw?6:9,sw?7:10,sw?8:11};do{
   int p[12];for(int i=0;i<6;i++)p[i]=dual?5-i:i;for(int i=0;i<3;i++){p[6+i]=bp[i];p[9+i]=cp[i];}
   for(int d=0;d<4;d++){
    U B[12]={};for(int i=0;i<12;i++){if((i>=6&&i<9&&(d&1))||(i>=9&&(d&2)))B[i]|=1u<<i;for(int j=i+1;j<12;j++)if(!(((c.adj[p[i]]>>p[j])&1)^dual)){B[i]|=1u<<j;B[j]|=1u<<i;}}
    vector<U> ker;for(int i=0;i<12;i++)if(i!=8&&i!=11)ker.push_back((1u<<i)^(i>=6?1u<<(i<9?8:11):0));bool ok=true;for(U x:ker){U y=0;for(U t=x;t;t&=t-1)y^=B[__builtin_ctz(t)];for(U z:ker)if(__builtin_parity(y&z))ok=false;}if(!ok)continue;
    auto mask=[&](int coef,U gap){U u=gap;if(coef&1)u^=B[8];if(coef&2)u^=B[11];U v=0;for(int i=0;i<12;i++)if(u>>i&1)v|=1u<<p[i];return qc(v);};
    if(shape=="both"){for(U g:{0u,4064u})c.par.insert({mask(da,ga),mask(db,g)^(dual?63:0)});}else c.par.insert({mask(da,ga),mask(db,gb)^(dual?63:0)});
   }
  }while(next_permutation(cp.begin(),cp.end()));}while(next_permutation(bp.begin(),bp.end()));
 }
 return c;
}
struct Filter {array<unsigned char,4096> qm{};array<uint64_t,1024> tri{};array<unsigned char,256> same{};Filter(const Rep&r){Basis b;for(U x:r.col)b.add(x);assert(b.r==4);U f=0;for(int j=0;j<12;j++)if(!b.v[j])f|=1u<<j;auto q=[&](U x){U z=b.reduce(x),v=0;int t=0;for(U s=f;s;s&=s-1)v|=((z>>__builtin_ctz(s))&1)<<t++;return v;};for(int j=0;j<12;j++)qm[1<<j]=q(1<<j);for(U w=1;w<4096;w++)if(w&(w-1))qm[w]=qm[w&(w-1)]^qm[w&-w];int P[13],np=1;P[0]=0;U u=0;for(int j=0;j<12;j++){u^=1u<<r.ord[j];int x=qm[u];if(find(P,P+np,x)==P+np)P[np++]=x;}for(int i=0;i<np;i++)for(int j=0;j<np;j++)for(int k=0;k<np;k++){U key=((P[i]^P[j])<<8)|(P[i]^P[k]);tri[key>>6]|=1ull<<(key&63);same[P[i]^P[j]^P[k]^qm[4095]]=1;}}
 bool hits(const array<uint16_t,4>& w,bool interval)const{U v[4];for(int i=0;i<4;i++)v[i]=qm[w[i]];if(interval)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(v[i]==v[j]&&same[v[i]])return true;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){U key=((v[i]^v[j])<<8)|(v[i]^v[k]);if((tri[key>>6]>>(key&63))&1)return true;}return false;}
};
struct Aug{struct I{U l,r,i;};array<unsigned char,4096> qm{};array<signed char,4096> lab{};array<U,13>S{};array<unsigned char,13>P{};array<vector<I>,256> ints;int alt;
 Aug(const Rep&r):alt(r.alt){qm=Filter(r).qm;lab.fill(-1);for(int x=0;x<16;x++){U w=0;for(int j=0;j<4;j++)if(x>>j&1)w^=r.col[j];assert(lab[w]==-1);lab[w]=x;}S[0]=4095;P[0]=qm[S[0]];for(int i=0;i<12;i++){S[i+1]=S[i]^(1u<<r.ord[i]);P[i+1]=qm[S[i+1]];}for(U l=0;l<12;l++)for(U r=l+1;r<=12;r++){U c=P[l]^P[r];if(c)ints[c].push_back({l,r,S[l]^S[r]});}}
 U mask(U x,U y)const{U a=qm[x],b=qm[y],m=0;assert(find(P.begin(),P.end(),a)==P.end()&&find(P.begin(),P.end(),b)==P.end());for(U s=0;s<=12;s++){U c=a^P[s];if(ints[c].empty())continue;for(U t=0;t<=12;t++)if((b^P[t])==c){if(s==t)return 3;for(auto z:ints[c]){assert(s!=z.l&&s!=z.r&&t!=z.l&&t!=z.r);int u=lab[x^S[s]^z.i],v=lab[y^S[t]^z.i];assert(u>=0&&v>=0);U bit=(s<t)^gram(u,v,alt)^1^(z.l<s&&s<z.r)^(z.l<t&&t<z.r);m|=1u<<bit;if(m==3)return m;}}}return m;}
};
struct Cand{array<uint16_t,4>w;int p;};
struct Stat {long long params=0,raw=0,early=0,post=0,pairs=0,both=0,one=0,searches=0,wild=0,remain=0,reps=0;int covered=0,cap=0;};
Stat run_core(U key,string shape,int seconds=10){Stat o;auto begin=chrono::steady_clock::now();auto check=[&](){if(chrono::duration<double>(chrono::steady_clock::now()-begin).count()>seconds)throw 2;};Core c=decode(key,shape);o.params=c.par.size();
 vector<Rep> reps;array<unsigned char,4096> covered{};int cnt=0;try{
 for(int k=4;k>=0;k--)for(int a=0;a<=int(k>0&&k%2==0);a++){
  int target=8+k,N=1<<k;auto st=enumerate(c.adj.data(),12,k,a,target,3000000,[&](U R,auto& labs,auto&ord,int len){if(k==4){Rep r{};r.alt=a;r.ord=ord;for(int i=0;i<12;i++)for(int j=0;j<4;j++)if(labs[i]>>j&1)r.col[j]|=1u<<i;Basis b;for(U x:r.col)b.add(x);assert(b.r==4);reps.push_back(r);}U del=4095^R;for(int x=0;x<N;x++){U cross=0;for(int i=0;i<len;i++)if(gram(x,labs[ord[i]],a))cross|=1u<<ord[i];U w=R^cross;for(int j=0;j<=len;j++){for(U t=del;;t=(t-1)&del){U ww=w|t;if(!covered[ww]){covered[ww]=1;cnt++;}if(!t)break;}if(j<len)w^=1u<<ord[j];}}return cnt==4096;});if(st.capped)o.cap|=4;check();if(cnt==4096){o.covered=cnt;o.reps=reps.size();return o;}
 }o.covered=cnt;o.reps=reps.size();array<vector<uint16_t>,1024>bad;for(int w=0;w<4096;w++)if(!covered[w])bad[qc(w)].push_back(w);
 mt19937 rng(key);shuffle(reps.begin(),reps.end(),rng);vector<Filter>early;for(size_t i=0;i<min(size_t(64),reps.size());i++)early.emplace_back(reps[i]);vector<Cand>cand,chunk;chunk.reserve(1<<18);auto flush=[&](){for(auto&f:early){size_t z=0;for(auto&c:chunk)if(!f.hits(c.w,true))chunk[z++]=c;chunk.resize(z);if(chunk.empty())break;}if(cand.size()+chunk.size()>10000000)throw 1;cand.insert(cand.end(),chunk.begin(),chunk.end());chunk.clear();check();};int pp=0;for(auto [a,b]:c.par){for(int x=0;x<1024;x++)if(!bad[x].empty()&&!bad[x^a].empty())for(int y=0;y<1024;y++)if(!bad[y].empty()&&!bad[x^y^b].empty())for(auto w1:bad[x])for(auto w2:bad[x^a])for(auto w3:bad[y])for(auto w4:bad[x^y^b]){chunk.push_back({{w1,w2,w3,w4},pp});o.raw++;if(chunk.size()==(1<<18))flush();}pp++;}flush();o.early=cand.size();
 for(size_t i=early.size();i<reps.size()&&!cand.empty();i++){Filter f(reps[i]);size_t z=0;for(auto&c:cand)if(!f.hits(c.w,true))cand[z++]=c;cand.resize(z);if(i%32==0)check();}o.post=cand.size();
 vector<Aug>aug;if(!cand.empty())for(size_t i=0;i<min(size_t(256),reps.size());i++)aug.emplace_back(reps[i]);
 unordered_map<U,bool> pairs;map<U,unordered_set<U>> wildcard;size_t keep=0;
 auto wk=[&](U R,U x,U y,int off){U m=R&4095;bool a=R>>12&1,b=R>>13&1;return (a?x&m:0)|((b?y&m:0)<<12)|((a&&b?off:0)<<24);};
 auto cert=[&](U x,U y,int off){for(auto&[m,keys]:wildcard)if(keys.count(wk(m,x,y,off))){o.wild++;return true;}U adj[17]={};for(int i=0;i<12;i++){adj[i]=c.adj[i];if(!(x>>i&1))adj[i]|=1u<<12;if(!(y>>i&1))adj[i]|=1u<<13;}adj[12]=x|(off?1u<<13:0);adj[13]=y|(off?0:1u<<12);o.searches++;bool hit=false;for(int k=0;k<=4&&!hit;k++)for(int a=0;a<=int(k>0&&k%2==0)&&!hit;a++)enumerate(adj,14,k,a,9+k,50000,[&](U R,auto&,auto&ord,int len){hit=true;wildcard[R].insert(wk(R,x,y,off));if((R&12288)==12288){int i=find(ord.begin(),ord.begin()+len,12)-ord.begin(),j=find(ord.begin(),ord.begin()+len,13)-ord.begin();if(abs(i-j)==1)wildcard[R].insert(wk(R,x,y,off^1));}return true;});return hit;};
 for(auto&v:cand){bool hit=false;for(int i=0;i<4&&!hit;i++)for(int j=i+1;j<4&&!hit;j++){U x=min(v.w[i],v.w[j]),y=max(v.w[i],v.w[j]),pk=x|(y<<12);auto it=pairs.find(pk);if(it==pairs.end()){U m=0;for(auto&f:aug){m|=f.mask(x,y);if(m==3)break;}o.both+=m==3;o.one+=m==1||m==2;bool ok=((m&1)||cert(x,y,0))&&((m&2)||cert(x,y,1));it=pairs.emplace(pk,ok).first;if(pairs.size()%32==0)check();}if(it->second)hit=true;}if(!hit)cand[keep++]=v;}cand.resize(keep);o.pairs=pairs.size();o.remain=cand.size();
 }catch(int cap){o.cap|=cap;}return o;
}
int main(int argc,char**argv){string shape=argv[1];int shard=atoi(argv[2]),step=atoi(argv[3]),seconds=argc>4?atoi(argv[4]):10;U key;int unknown;long long idx=0,n=0,done=0,res=0,caps=0;while(cin>>key>>unknown){if(idx++%step!=shard)continue;auto begin=chrono::steady_clock::now();assert(!unknown);Stat s=run_core(key,shape,seconds);bool ok=!(s.cap&3)&&s.remain==0; // a representation cap only omits positive witnesses
 cout<<key<<" "<<ok<<" "<<s.cap<<" "<<s.params<<" "<<s.covered<<" "<<s.reps<<" "<<s.raw<<" "<<s.early<<" "<<s.post<<" "<<s.pairs<<" "<<s.both<<" "<<s.one<<" "<<s.searches<<" "<<s.wild<<" "<<s.remain<<" "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;n++;done+=ok;res+=s.remain>0;caps+=!ok&&bool(s.cap&3);if(n%20==0)cerr<<"progress "<<n<<" excluded="<<done<<" residual="<<res<<" caps="<<caps<<endl;}cerr<<"TOTAL "<<n<<" excluded="<<done<<" residual="<<res<<" caps="<<caps<<endl;}
