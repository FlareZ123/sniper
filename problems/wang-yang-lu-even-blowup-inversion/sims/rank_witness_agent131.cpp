// Agent 131: rank-correction cyclic-clause and isotropic block CEGAR.
// Base cover is exactly A142. This augments its CNF with necessary conditions.
#define main a142_main
#define avoid a142_avoid
#include "sharp_core_deletion142.cpp"
#undef main
#undef avoid
static unsigned chooseR131(const unsigned* a,int n,int target){
 auto dfs=[&](auto&&self,unsigned cand,int need)->unsigned{
   if(need<=0)return 0;if(__builtin_popcount(cand)<need)return ~0u;
   if(need==1)return cand&-cand;
   for(unsigned q=cand;q;q&=q-1){int v=__builtin_ctz(q);unsigned sub=self(self,cand&a[v],need-1);if(sub!=~0u)return sub|(1u<<v);}
   return ~0u;
 };unsigned r=dfs(dfs,(1u<<n)-1,target);return r==~0u?0:r;
}
static int xorlist131(SAT&s,vector<int> v,int zero){
 sort(v.begin(),v.end());vector<int> w;for(size_t i=0;i<v.size();){size_t j=i+1;while(j<v.size()&&v[j]==v[i])j++;if((j-i)%2)w.push_back(v[i]);i=j;}if(w.empty())return zero;int x=w[0];for(size_t i=1;i<w.size();i++)x=s.xor_(x,w[i]);return x;
}
static int and131(SAT&s,int a,int b){int c=s.var();s.clause({-c,a});s.clause({-c,b});s.clause({c,-a,-b});return c;}
// Search rank <=k Gram corrections, both nonalternating and alternating
// forms when applicable. It is an exact search if not capped.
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
struct ArcSat131{
 SAT&s;Cover&c;int arc[17][17]={},cyc[17][17][17][4]={};int zero;long long cuts=0,nodes=0;
 ArcSat131(SAT&s0,Cover&c0,int Y[16][17],int dg[16]):s(s0),c(c0){
  zero=s.var();s.clause({-zero});int C[4][4]={};for(int i=0;i<4;i++){C[i][i]=dg[1<<i];for(int j=0;j<i;j++)C[i][j]=C[j][i]=s.var();}
  int rows[17]={},fp[17];fill(fp,fp+17,-1);int D=0;for(int i=0;i<c.n;i++){for(int k=0;k<4;k++)rows[i]|=((c.z[k]>>i)&1)<<k;if(c.freeMask>>i&1)fp[i]=D++;}assert(D==c.D);
  for(int i=0;i<c.n;i++)for(int j=i+1;j<c.n;j++){
    vector<int> v;int a=rows[i],b=rows[j];if(a&&fp[j]>=0)v.push_back(Y[a][fp[j]]);if(b&&fp[i]>=0)v.push_back(Y[b][fp[i]]);
    for(int k=0;k<4;k++)for(int l=0;l<4;l++)if((a>>k&1)&&(b>>l&1))v.push_back(C[k][l]);arc[i][j]=xorlist131(s,v,zero);
  }
 }
 int cyclic(int i,int j,int k,int flips){
   int f0=(flips&1)^((flips>>2)&1),f1=(flips&1)^((flips>>1)&1);int code=f0+2*f1;
   int&v=cyc[i][j][k][code];if(!v){int a=s.xor_(arc[i][j],arc[j][k]),b=s.xor_(arc[i][j],arc[i][k]);v=and131(s,f0?a:-a,f1?-b:b);}return v;
 }
 void cut(unsigned R,unsigned X){vector<int> v;for(int i=0;i<c.n;i++)if(R>>i&1)for(int j=i+1;j<c.n;j++)if(R>>j&1)for(int k=j+1;k<c.n;k++)if(R>>k&1){int f=((X>>i&1)&&(X>>j&1))|(((X>>i&1)&&(X>>k&1))<<1)|(((X>>j&1)&&(X>>k&1))<<2);v.push_back(cyclic(i,j,k,f));}assert(!v.empty());s.clause(v);cuts++;}
 int out(int i,int j){assert(i!=j);return i<j?-arc[i][j]:arc[j][i];}
 int par2[17][17][17]={},par3[17][17][17]={},par3cyc[17][17][17][17][4]={};
 int p2(int a,int y,int x){int&v=par2[a][y][x];if(!v)v=s.xor_(out(y,x),out(y,a));return v;}
 int p3(int a,int x,int z){assert(x<z);int&v=par3[a][x][z];if(!v)v=s.xor_(out(x,z),s.xor_(out(a,x),out(a,z)));return v;}
 // Given a literal Gram witness, allow arbitrary label modifications in one
 // isotropic direction, and arbitrary transitive order within each same-v run.
 void blockcut(unsigned R,const array<unsigned char,17>& lab,int alt,int e,const unsigned* corrected){
   unsigned X=0;for(int i=0;i<c.n;i++)if((R>>i&1)&&gram131(lab[i],e,alt))X|=1u<<i;if(!X)return;
   vector<int> ord;for(unsigned T=R;T;){int v=-1;for(unsigned q=T;q;q&=q-1){int i=__builtin_ctz(q);if((corrected[i]&T)==(T^(1u<<i))){assert(v<0);v=i;}}assert(v>=0);ord.push_back(v);T^=1u<<v;}
   int a=-1,groups[17]={};int prev=-1,g=-1;for(int v:ord){int b=X>>v&1;if(b!=prev){g++;prev=b;}groups[v]=g;if(b&&a<0)a=v;}assert(a>=0);
   int cx[17][17]={};vector<int> xx,yy;for(int i=0;i<c.n;i++)if(R>>i&1)(X>>i&1?xx:yy).push_back(i);
   auto flip=[&](int i,int j){return gram131(lab[i],lab[j],alt);};
   for(int x:xx)for(int z:xx)if(x<z){int t;if(x==a)t=-zero;else if(z==a)t=zero;else{t=p3(a,x,z);if(flip(x,z)^flip(a,x)^flip(a,z))t=-t;}cx[x][z]=t;cx[z][x]=-t;}
   vector<int> bad;
   for(int y:yy)for(int x:xx)if(x!=a){int t=p2(a,y,x),val=((corrected[y]>>x)^(corrected[y]>>a))&1;val^=flip(y,x)^flip(y,a);bad.push_back(val?-t:t);}
   for(int x:xx)for(int z:xx)if(x<z&&groups[x]!=groups[z]){int t=cx[x][z];bool want=groups[x]<groups[z];bad.push_back(want?-t:t);}
   for(int y:yy)for(int z:yy)if(y<z&&groups[y]!=groups[z]){int t=out(y,z);bool want=(groups[y]<groups[z])^flip(y,z);bad.push_back(want?-t:t);}
   for(int x:xx)for(int y:xx)if(x<y&&groups[x]==groups[y])for(int z:xx)if(y<z&&groups[x]==groups[z]&&x!=a&&y!=a&&z!=a){
     int A=cx[x][y],B=cx[x][z],C=cx[y][z];int f0=(A<0)^(C<0),f1=(A<0)^(B<0);int code=f0+2*f1;int&v=par3cyc[a][x][y][z][code];if(!v){int u=s.xor_(abs(A),abs(C)),w=s.xor_(abs(A),abs(B));v=and131(s,f0?u:-u,f1?-w:w);}bad.push_back(v);
   }
   for(int x:yy)for(int y:yy)if(x<y&&groups[x]==groups[y])for(int z:yy)if(y<z&&groups[y]==groups[z]){int f=flip(x,y)|(flip(x,z)<<1)|(flip(y,z)<<2);bad.push_back(cyclic(x,y,z,f));}
   sort(bad.begin(),bad.end());bad.erase(unique(bad.begin(),bad.end()),bad.end());bad.erase(remove(bad.begin(),bad.end(),zero),bad.end());assert(find(bad.begin(),bad.end(),-zero)==bad.end());s.clause(bad);cuts++;
 }
 void gramcut(unsigned R,const array<unsigned char,17>& lab,int alt){vector<int> v;for(int i=0;i<c.n;i++)if(R>>i&1)for(int j=i+1;j<c.n;j++)if(R>>j&1)for(int k=j+1;k<c.n;k++)if(R>>k&1){int f=gram131(lab[i],lab[j],alt)|(gram131(lab[i],lab[k],alt)<<1)|(gram131(lab[j],lab[k],alt)<<2);v.push_back(cyclic(i,j,k,f));}assert(!v.empty());s.clause(v);cuts++;}
 void allrankzero(){int need=c.n-7;for(unsigned R=0;R<(1u<<c.n);R++)if(__builtin_popcount(R)==need)cut(R,0);}
 void getAdj(unsigned* a){fill(a,a+c.n,0);for(int i=0;i<c.n;i++)for(int j=i+1;j<c.n;j++)if(ccadical_val(s.s,arc[i][j])>0)a[j]|=1u<<i;else a[i]|=1u<<j;}
};
int avoid131(Cover&c,int seconds,vector<int>& U,const string& cnf=""){SAT s;s.save=!cnf.empty();int Y[16][17]={},dg[16]={};for(int l=1;l<16;l<<=1){for(int j=0;j<c.D;j++)Y[l][j]=s.var();dg[l]=s.var();}for(int l=1;l<16;l++){int a=l&-l,b=l^a;if(b){for(int j=0;j<c.D;j++)Y[l][j]=s.xor_(Y[a][j],Y[b][j]);dg[l]=s.xor_(dg[a],dg[b]);}}
 for(int l=1;l<16;l++)for(int x=0;x<c.sz;x++){if(!c.f[l][x]&&!c.must[l][x])continue;vector<int> v;for(int j=0;j<c.D;j++)v.push_back(x>>j&1?-Y[l][j]:Y[l][j]);if(!c.f[l][x]&&c.must[l][x]!=3)v.push_back(c.must[l][x]==1?-dg[l]:dg[l]);s.clause(v);}
 ArcSat131 arcs(s,c,Y,dg);arcs.allrankzero();
 auto t=chrono::steady_clock::now()+chrono::seconds(seconds);ccadical_set_terminate(s.s,&t,terminate);int r=0,iter=0;long long witnessCuts=0;int maxIter=getenv("A131_ITERS")?atoi(getenv("A131_ITERS")):100000;
 for(;iter<maxIter;iter++){
   if(chrono::steady_clock::now()>t){r=0;break;}
   r=ccadical_solve(s.s);if(r!=10)break;unsigned adj[17];arcs.getAdj(adj);
   assert(!chooseR131(adj,c.n,c.n-7));
   bool found=false;int maxRank=getenv("A131_RANK")?atoi(getenv("A131_RANK")):3;
   assert(maxRank>=1&&maxRank<=4);
   for(int k=1;k<=maxRank&&!found;k++)for(int alt=0;alt<=int(k%2==0)&&!found;alt++){
     int target=c.n-7+k;long long cap=getenv("A131_NODES")?atoll(getenv("A131_NODES")):500000;
     auto w=gramsearch131(adj,c.n,target,k,alt,cap);arcs.nodes+=w.nodes;
     if(!w.R){if(w.capped)cerr<<"rank "<<k<<" alt="<<alt<<" cap after "<<w.nodes<<" nodes\n";continue;}
     assert(__builtin_popcount(w.R)==target);unsigned corrected[17];for(int i=0;i<c.n;i++){corrected[i]=adj[i];for(int j=0;j<c.n;j++)if(i!=j&&gram131(w.lab[i],w.lab[j],alt))corrected[i]^=1u<<j;}unsigned R=w.R;
     while(R){unsigned sources=0;for(unsigned q=R;q;q&=q-1){int i=__builtin_ctz(q);if((corrected[i]&R)==(R^(1u<<i)))sources|=1u<<i;}assert(__builtin_popcount(sources)==1);R^=sources;}
     arcs.gramcut(w.R,w.lab,alt);if(!getenv("A131_PLAIN"))for(int e=1;e<(1<<k);e++)if(!gram131(e,e,alt))arcs.blockcut(w.R,w.lab,alt,e,corrected);witnessCuts++;found=true;if(iter%100==99)cerr<<"rank "<<k<<" alt="<<alt<<" witness, nodes="<<w.nodes<<" iteration="<<iter<<"\n";
   }
   if(!found){cerr<<"No rank <= "<<maxRank<<" witness within caps. iterations="<<iter<<" nodes="<<arcs.nodes<<"\n";break;}
 }
 if(iter==maxIter)r=0;
 cerr<<"rank-witness iterations="<<iter<<" cuts="<<arcs.cuts<<" witness="<<witnessCuts<<" nodes="<<arcs.nodes<<" status="<<r<<"\n";
 if(s.save){ofstream f(cnf);f<<"p cnf "<<s.N<<" "<<s.saved.size()<<"\n";for(auto&v:s.saved){for(int x:v)f<<x<<" ";f<<"0\n";}}
 if(r==10){for(int l=1;l<16;l<<=1){int v=0;for(int j=0;j<c.D;j++)if(ccadical_val(s.s,Y[l][j])>0)v|=1<<j;U.push_back(v);}int d=0;for(int l=1;l<16;l<<=1)if(ccadical_val(s.s,dg[l])>0)d|=l;U.push_back(d);}return r;}
int main(int argc,char**argv){string file=argc>1?argv[1]:"shapes16.txt";int start=argc>2?atoi(argv[2]):0,inc=argc>3?atoi(argv[3]):1,limit=argc>4?atoi(argv[4]):999999,secs=argc>5?atoi(argv[5]):10;long long cap=argc>6?atoll(argv[6]):10000000;assert(inc>0&&cap>0);ifstream f(file);assert(f);int id,t;string lens,rows;while(f>>id>>t>>lens>>rows){if(id<start||id>=limit||(id-start)%inc)continue;int n=rows.size();array<U,4> z{};for(int i=0;i<n;i++){int x=rows[i]<='9'?rows[i]-'0':rows[i]-'a'+10;for(int k=0;k<4;k++)if(x>>k&1)z[k]|=1u<<i;}
 auto tm=chrono::steady_clock::now();Cover c(n,z);AllOrders ao(c,cap);ao.run();vector<int> u;int r=c.complete?20:avoid131(c,secs,u,argc>7?string(argv[7])+to_string(id)+".cnf":"");double dt=chrono::duration<double>(chrono::steady_clock::now()-tm).count();cout<<id<<" "<<r<<" states="<<c.states<<" full="<<c.full<<" stopped="<<ao.stopped<<" secs="<<dt<<" U=";for(int x:u)cout<<x<<",";cout<<" counts=";for(int k=1;k<16;k++)cout<<c.cnt[k]<<",";cout<<"\n";cout.flush();}}
