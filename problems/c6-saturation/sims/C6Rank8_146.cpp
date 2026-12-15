// A146: exact biconnected loopless multigraph kernels and length CSP.
// C++17. No external graph-isomorphism or SAT dependency.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int V=16,E=24,N=32;
int pop(Mask x){return __builtin_popcount(x);}
int first(Mask x){assert(x);return __builtin_ctz(x);}
struct Edge{int u,v;};
struct Kernel{
 int n=0; vector<Edge> e;
};
using Mat=array<array<unsigned char,V>,V>;
Mat matrix(const Kernel&k){Mat a{};for(auto [u,v]:k.e){assert(u!=v);++a[u][v];++a[v][u];}return a;}
using Colors=array<int,V>;
using Signature=array<unsigned char,V+1>;
Colors refine(const Mat&a,int n,Colors c){
 for(;;){
  array<Signature,V> sig{};array<int,V> order{};int q=0;
  for(int u=0;u<n;++u){sig[u][0]=c[u];order[u]=u;q=max(q,c[u]+1);for(int v=0;v<n;++v)sig[u][1+c[v]]+=a[u][v];}
  sort(order.begin(),order.begin()+n,[&](int u,int v){return sig[u]<sig[v];});
  Colors nc{};int t=0;for(int i=1;i<n;++i){t+=(sig[order[i]]!=sig[order[i-1]]);nc[order[i]]=t;}
  // Refinement is ordered by old color; equal class count means stable.
  if(t+1==q)return nc;
  c=nc;
 }
}
string canonRec(const Mat&a,int n,Colors c){
 c=refine(a,n,c);array<int,V> cnt{};int q=0;
 for(int i=0;i<n;++i){++cnt[c[i]];q=max(q,c[i]+1);}
 if(q==n){array<int,V> p{};for(int u=0;u<n;++u)p[c[u]]=u;string out(1,char(n));for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)out+=char(a[p[i]][p[j]]);return out;}
 int sel=-1;for(int i=0;i<q;++i)if(cnt[i]>1&&(sel<0||cnt[i]<cnt[sel]))sel=i;
 string best;array<int,V> used{};int nu=0;
 for(int u=0;u<n;++u)if(c[u]==sel){
  // Identical rows outside the two vertices imply an exact transposition automorphism.
  bool twin=false;for(int j=0;j<nu&&!twin;++j){int w=used[j];bool eq=true;for(int z=0;z<n;++z)if(z!=u&&z!=w&&a[u][z]!=a[w][z]){eq=false;break;}if(eq)twin=true;}
  if(twin)continue;
  used[nu++]=u;
  auto d=c;d[u]=q;auto key=canonRec(a,n,d);if(best.empty()||key<best)best=move(key);
 }
 return best;
}
string canon(const Kernel&k){return canonRec(matrix(k),k.n,Colors{});}
Kernel fromCanon(const string&s){Kernel k;k.n=(unsigned char)s[0];int z=1;for(int u=0;u<k.n;++u)for(int v=u+1;v<k.n;++v){int m=(unsigned char)s[z++];for(int i=0;i<m;++i)k.e.push_back({u,v});}return k;}
Kernel subdiv(Kernel k,int i){auto [u,v]=k.e[i];int w=k.n++;k.e[i]={u,w};k.e.push_back({v,w});return k;}
vector<int> representatives(const Kernel&k){vector<int> r;bool seen[V][V]{};for(int i=0;i<(int)k.e.size();++i){auto [u,v]=k.e[i];if(u>v)swap(u,v);if(!seen[u][v]){seen[u][v]=true;r.push_back(i);}}return r;}
vector<string> nextKernels(const vector<string>&old){
 unordered_set<string> out;out.reserve(old.size()*12);
 auto insert=[&](const Kernel&k){out.insert(canon(k));};
 for(size_t oi=0;oi<old.size();++oi){auto k=fromCanon(old[oi]);int n=k.n;
  for(int u=0;u<n;++u)for(int v=u+1;v<n;++v){auto g=k;g.e.push_back({u,v});insert(g);}
  for(int i:representatives(k)){
   auto h=subdiv(k,i);for(int u=0;u<n;++u){auto g=h;g.e.push_back({u,n});insert(g);}
   for(int j:representatives(h)){auto g=subdiv(h,j);g.e.push_back({n,n+1});insert(g);}
  }
  if((oi+1)%10000==0)cerr<<"generation "<<oi+1<<"/"<<old.size()<<" distinct="<<out.size()<<'\n';
 }
 vector<string> ans;ans.reserve(out.size());for(auto &s:out)ans.push_back(s);sort(ans.begin(),ans.end());return ans;
}
vector<string> kernels(int c){assert(c>=2&&c<=8);vector<string> v{canon(Kernel{2,{{0,1},{0,1},{0,1}}})};cerr<<"rank=2 kernels="<<v.size()<<'\n';for(int i=3;i<=c;++i){v=nextKernels(v);cerr<<"rank="<<i<<" kernels="<<v.size()<<endl;}return v;}
void save(const vector<string>&ks,const string&path){ofstream o(path,ios::binary);assert(o);uint64_t n=ks.size();o.write((char*)&n,8);for(auto&s:ks){uint16_t l=s.size();o.write((char*)&l,2);o.write(s.data(),l);}assert(o);}
vector<string> load(const string&path){ifstream in(path,ios::binary);assert(in);uint64_t n;in.read((char*)&n,8);assert(in);vector<string> ks;ks.reserve(n);while(n--){uint16_t l;in.read((char*)&l,2);string s(l,'\0');in.read(s.data(),l);assert(in);ks.push_back(move(s));}assert(in.peek()==EOF);return ks;}
using Graph=array<Mask,N>;
void add(Graph&g,int u,int v){assert(u!=v&&!(g[u]&(Mask(1)<<v)));g[u]|=Mask(1)<<v;g[v]|=Mask(1)<<u;}
Mask reach(const Graph&g,int u,Mask seen,int r){if(r==1)return g[u]&~seen;Mask ans=0,a=g[u]&~seen;while(a){int v=first(a);a&=a-1;ans|=reach(g,v,seen|(Mask(1)<<v),r-1);}return ans;}
bool sat(const Graph&g,int n){Mask all=(Mask(1)<<n)-1;for(int u=0;u<n;++u)if(reach(g,u,Mask(1)<<u,5)!=(all&~(g[u]|(Mask(1)<<u))))return false;return true;}
void maxClique(const array<Mask,N>&a,Mask avail,Mask chosen,Mask&best){if(pop(chosen)+pop(avail)<=pop(best))return;if(!avail){best=chosen;return;}while(avail){if(pop(chosen)+pop(avail)<=pop(best))return;int u=first(avail);avail&=avail-1;maxClique(a,avail&a[u],chosen|(Mask(1)<<u),best);}if(pop(chosen)>pop(best))best=chosen;}
Mask leaves(const Graph&g,int n){Mask all=(Mask(1)<<n)-1,eligible=0;array<Mask,N>a{};for(int u=0;u<n;++u){if(reach(g,u,Mask(1)<<u,4)==(all&~(Mask(1)<<u))){eligible|=Mask(1)<<u;a[u]=reach(g,u,Mask(1)<<u,3);}}Mask best=0;maxClique(a,eligible,0,best);return best;}
void emit(const Graph&g,int n,Mask leaf){cout<<"edges=";for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)if(g[u]&(Mask(1)<<v))cout<<u<<'-'<<v<<',';cout<<" leaves=";while(leaf){int u=first(leaf);leaf&=leaf-1;cout<<u<<',';}cout<<'\n';}
using Dom=array<uint8_t,E>;
inline bool single(unsigned m){return m&&!(m&(m-1));}
uint8_t conv[64][128];
void initConv(){for(int a=0;a<64;++a)for(int b=0;b<128;++b){int sum=0;for(int l=1;l<=5;++l)if(b&(1<<l))sum|=a<<l;conv[a][b]=sum&63;}}
struct Count{uint64_t kernels=0,setup=0,nodes=0,terminal=0,saturated=0,candidate=0;int best=0;Count&operator+=(const Count&c){kernels+=c.kernels;setup+=c.setup;nodes+=c.nodes;terminal+=c.terminal;saturated+=c.saturated;candidate+=c.candidate;best=max(best,c.best);return *this;}};
struct Path{Mask mask;uint8_t len;uint8_t sums=0;unsigned epoch=0;};
struct CSP{
 Kernel k;int n,m,target,cap,ki;bool minimal,quiet;
 array<vector<pair<int,int>>,V> adj;
 array<array<vector<Path>,V>,V> paths;
 vector<Mask> cycles,parallelGroups;
 array<Mask,V> inc{};
 array<array<Mask,V>,V> between{};
 uint8_t allow[E][E][7]{}; // candidate length of e -> allowed values for f
 Dom staticDom{};
 const Dom* cur=nullptr;unsigned epoch=0;
 Count cnt;
 CSP(Kernel k_,int target_,int cap_,int ki_,bool minimal_,bool quiet_=false):k(move(k_)),n(k.n),m(k.e.size()),target(target_),cap(cap_),ki(ki_),minimal(minimal_),quiet(quiet_){
  ++cnt.kernels;
  assert(n<=V&&m<=E&&cap<N);
  for(int i=0;i<m;++i){auto [u,v]=k.e[i];adj[u].push_back({v,i});adj[v].push_back({u,i});inc[u]|=Mask(1)<<i;inc[v]|=Mask(1)<<i;between[u][v]|=Mask(1)<<i;between[v][u]|=Mask(1)<<i;}
  for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)if(pop(between[u][v])>1)parallelGroups.push_back(between[u][v]);
  for(int root=0;root<n;++root){
   auto dfs=[&](auto&&self,int u,Mask seen,Mask edges,int d)->void{
    if(d&&u>root)paths[root][u].push_back({edges,uint8_t(d)});
    if(d==5)return;
    for(auto [v,i]:adj[u])if(!(seen&(Mask(1)<<v)))self(self,v,seen|(Mask(1)<<v),edges|(Mask(1)<<i),d+1);
   };dfs(dfs,root,Mask(1)<<root,0,0);
  }
  for(int u=0;u<n;++u)for(int v=u+1;v<n;++v){auto&ps=paths[u][v];sort(ps.begin(),ps.end(),[](auto&a,auto&b){return a.len<b.len||(a.len==b.len&&a.mask<b.mask);});}
  for(int i=0;i<m;++i){auto[u,v]=k.e[i];if(u>v)swap(u,v);for(auto&p:paths[u][v])if(!(p.mask&(Mask(1)<<i)))cycles.push_back(p.mask|(Mask(1)<<i));}
  sort(cycles.begin(),cycles.end());cycles.erase(unique(cycles.begin(),cycles.end()),cycles.end());
 }
 int distance(int u,int v,Mask ban){if(u==v)return 0;if(u>v)swap(u,v);for(auto&p:paths[u][v])if(!(p.mask&ban))return p.len;return 6;}
 bool possible(int u,int v,int r,Mask ban){if(r<0||r>5)return false;if(u==v)return r==0;if(r==0)return false;if(u>v)swap(u,v);for(auto&p:paths[u][v]){if(p.len>r)break;if(p.mask&ban)continue;if(p.epoch!=epoch){p.epoch=epoch;unsigned a=1;Mask e=p.mask;while(e&&a){int i=first(e);e&=e-1;a=conv[a][(*cur)[i]];}p.sums=a;}if(p.sums&(1<<r))return true;}return false;}
 static bool relaxed(int r,int dist){return dist==0?r==0:(r>=dist&&r<=5);}
 bool singleStatic(int e,int l){
  if(l==1)return true;
  auto [u,v]=k.e[e];Mask ban=Mask(1)<<e;
  int ds[2][V];for(int w=0;w<n;++w){ds[0][w]=distance(u,w,ban);ds[1][w]=distance(v,w,ban);}
  for(int i=1;i<l;++i)for(int w=0;w<n;++w){if((w==u&&i==1)||(w==v&&i==l-1))continue;if(!relaxed(5-i,ds[0][w])&&!relaxed(5-l+i,ds[1][w]))return false;}
  for(int i=1;i<l;++i)for(int j=i+2;j<l;++j)if(j-i!=5&&!relaxed(5-l+j-i,ds[0][v]))return false;
  return true;
 }
 bool singleDynamic(int e,int l){
  if(l==1)return true;
  auto [u,v]=k.e[e];Mask ban=Mask(1)<<e;
  for(int i=1;i<l;++i)for(int w=0;w<n;++w){if((w==u&&i==1)||(w==v&&i==l-1))continue;if(!possible(u,w,5-i,ban)&&!possible(v,w,5-l+i,ban))return false;}
  for(int i=1;i<l;++i)for(int j=i+2;j<l;++j)if(j-i!=5&&!possible(u,v,5-l+j-i,ban))return false;
  return true;
 }
 bool pairStatic(int e,int f,int l,int t,const array<int,4>&ds){
  auto[u,v]=k.e[e];auto[x,y]=k.e[f];bool par=u==x&&v==y,incident=u==x||u==y||v==x||v==y;
  if(par){if(l>t||(l==1&&t==1)||l+t==6)return false; // e<f, canonical parallel order
   if((l==2&&(t==3||t==5))||(l==3&&t==4)||(l==4&&t==6))return false;
   if(minimal&&l==4&&t==4)return false;
  }
  if(l==6&&t>=4)return false;
  if(t==6&&l>=4)return false;
  if(l==4&&t==4&&incident&&!par)return false;
  if(incident&&((l==4&&t>=5)||(t==4&&l>=5)))return false;
  for(int i=1;i<l;++i)for(int j=1;j<t;++j){if(!relaxed(5-i-j,ds[0])&&!relaxed(5-i-t+j,ds[1])&&!relaxed(5-l+i-j,ds[2])&&!relaxed(5-l+i-t+j,ds[3]))return false;}
  return true;
 }
 bool pairDynamic(int e,int f,int l,int t){
  auto[u,v]=k.e[e];auto[x,y]=k.e[f];Mask ban=(Mask(1)<<e)|(Mask(1)<<f);
  for(int i=1;i<l;++i)for(int j=1;j<t;++j){if(!possible(u,x,5-i-j,ban)&&!possible(u,y,5-i-t+j,ban)&&!possible(v,x,5-l+i-j,ban)&&!possible(v,y,5-l+i-t+j,ban))return false;}
  return true;
 }
 bool setup(){
  for(int e=0;e<m;++e){for(int l=1;l<=6;++l)if(singleStatic(e,l))staticDom[e]|=1<<l;if(!staticDom[e])return false;}
  for(int e=0;e<m;++e)for(int f=e+1;f<m;++f){auto[u,v]=k.e[e];auto[x,y]=k.e[f];Mask ban=(Mask(1)<<e)|(Mask(1)<<f);array<int,4>ds{distance(u,x,ban),distance(u,y,ban),distance(v,x,ban),distance(v,y,ban)};
   for(int l=1;l<=6;++l)if(staticDom[e]&(1<<l))for(int t=1;t<=6;++t)if((staticDom[f]&(1<<t))&&pairStatic(e,f,l,t,ds)){allow[e][f][l]|=1<<t;allow[f][e][t]|=1<<l;}
  }
  ++cnt.setup;return true;
 }
 bool budget(const Dom&d){
  int minCore=n,max3=3*n;Mask possibleSupports=(Mask(1)<<n)-1;
  for(int i=0;i<m;++i){if(!d[i])return false;minCore+=first(d[i])-1;if(!(d[i]&2)){auto[u,v]=k.e[i];possibleSupports&=~((Mask(1)<<u)|(Mask(1)<<v));}}
  if(minCore>cap)return false;
  for(int i=0;i<m;++i){int l=31-__builtin_clz(unsigned(d[i]));auto[u,v]=k.e[i];if(l==1){max3+=bool(possibleSupports&(Mask(1)<<u))+bool(possibleSupports&(Mask(1)<<v));}else max3+=3*(l-1+(l==2));}
  return max3>=3*target;
 }
 bool propagate(Dom&d){
  bool changed=true;
  while(changed){changed=false;
   // Arc consistency of static pair constraints.
   bool ac=true;while(ac){ac=false;for(int e=0;e<m;++e){if(!d[e])return false;for(int f=0;f<m;++f)if(f!=e){uint8_t a=0;unsigned vals=d[e];while(vals){int l=first(vals);vals&=vals-1;a|=allow[e][f][l];}uint8_t b=d[f]&a;if(!b)return false;if(b!=d[f]){d[f]=b;ac=changed=true;}}}}
   // Cycle length 6 forbidden. A cycle with only one nonfixed length removes its unique bad value.
   for(Mask cyc:cycles){int sum=0,i=-1,free=0;Mask z=cyc;while(z){int e=first(z);z&=z-1;if(single(d[e]))sum+=first(d[e]);else{i=e;++free;if(free>1)break;}}if(free==0&&sum==6)return false;if(free==1&&sum<6&&sum>=0){int l=6-sum;uint8_t a=d[i]&~(1<<l);if(!a)return false;if(a!=d[i]){d[i]=a;changed=true;}}}
   int five=0,six=0;for(int e=0;e<m;++e){five+=d[e]==(1<<5);six+=d[e]==(1<<6);}if(five>2||six>1||(five&&six))return false;
   if(five==2||six==1){for(int e=0;e<m;++e)if(!single(d[e])){uint8_t a=d[e]&~((1<<5)|(1<<6)|(six?(1<<4):0));if(!a)return false;if(a!=d[e]){d[e]=a;changed=true;}}}
   if(minimal)for(Mask gr:parallelGroups){int twos=0;for(Mask z=gr;z;z&=z-1)twos+=d[first(z)]==(1<<2);if(twos>3)return false;if(twos==3)for(Mask z=gr;z;z&=z-1){int e=first(z);if(!single(d[e])&&(d[e]&(1<<2))){d[e]&=~(1<<2);if(!d[e])return false;changed=true;}}}
   if(!budget(d))return false;
   cur=&d;++epoch;assert(epoch);
   // Branch pairs: possible direct adjacency or a length-five path.
   for(int u=0;u<n;++u)for(int v=u+1;v<n;++v){bool direct=false;for(Mask z=between[u][v];z;z&=z-1)if(d[first(z)]&2){direct=true;break;}if(!direct&&!possible(u,v,5,0))return false;}
   // Candidate chain lengths require all known branch/interior pairs and internal pairs.
   for(int e=0;e<m;++e){unsigned vals=d[e]&~2;while(vals){int l=first(vals);vals&=vals-1;if(!singleDynamic(e,l)){d[e]&=~(1<<l);if(!d[e])return false;changed=true;}}}
   // A fixed chain's interior vertices must be compatible with every other chain length.
   for(int e=0;e<m;++e)if(single(d[e])&&d[e]!=2){int l=first(d[e]);for(int f=0;f<m;++f)if(f!=e&&(!single(d[f])||f>e)){unsigned vals=d[f]&~2;while(vals){int t=first(vals);vals&=vals-1;if(!pairDynamic(e,f,l,t)){d[f]&=~(1<<t);if(!d[f])return false;changed=true;}}}}
   // Cached path sumsets can only overestimate after a shrink in this pass.
   // The next pass invalidates all caches, so pruning is sound.
  }
  return true;
 }
 void terminal(const Dom&d){
  ++cnt.terminal;Graph g{};int nn=n;for(int e=0;e<m;++e){int l=first(d[e]);auto[u,v]=k.e[e];int x=u;for(int z=0;z<l-1;++z){assert(nn<cap);add(g,x,nn);x=nn++;}add(g,x,v);}assert(nn<=cap);
  if(!sat(g,nn))return;
  ++cnt.saturated;Mask leaf=leaves(g,nn);int total=nn+pop(leaf);if(total>cnt.best)cnt.best=total;
  if(total>=target){++cnt.candidate;if(quiet)return;cout<<"CANDIDATE kernel="<<ki<<" core="<<nn<<" total="<<total<<' ';emit(g,nn,leaf);cout.flush();}
 }
 void dfs(Dom d){++cnt.nodes;if(!propagate(d))return;int e=-1;for(int i=0;i<m;++i)if(!single(d[i])){if(e<0||pop(d[i])<pop(d[e])||(pop(d[i])==pop(d[e])&&adj[k.e[i].u].size()+adj[k.e[i].v].size()>adj[k.e[e].u].size()+adj[k.e[e].v].size()))e=i;}
  if(e<0){terminal(d);return;}for(int l=6;l>=1;--l)if(d[e]&(1<<l)){Dom c=d;c[e]=1<<l;dfs(c);}
 }
 Count run(){if(setup())dfs(staticDom);return cnt;}
};
void printCount(const Count&c,int lo,int hi){cout<<"SUMMARY range=["<<lo<<","<<hi<<") kernels="<<c.kernels<<" setup="<<c.setup<<" nodes="<<c.nodes<<" terminal="<<c.terminal<<" saturated="<<c.saturated<<" candidates="<<c.candidate<<" bestTested="<<c.best<<'\n';cout.flush();}
// Small-rank literal audit, independent of the CSP path and pruning logic.
// Only the common graph representation and exact path/clique routines are shared.
Count brute(const Kernel&k,int cap){
 Count cnt;cnt.kernels=1;Graph g{};int m=k.e.size();array<int,E>L{};
 auto dfs=[&](auto&&self,int e,int nn)->void{
  ++cnt.nodes;if(e==m){++cnt.terminal;if(!sat(g,nn))return;++cnt.saturated;Mask leaf=leaves(g,nn);
   // Independently enumerate every subset of eligible supports for small cores.
   Mask eligible=0,all=(Mask(1)<<nn)-1;array<Mask,N>compat{};
   for(int u=0;u<nn;++u)if(reach(g,u,Mask(1)<<u,4)==(all&~(Mask(1)<<u))){eligible|=Mask(1)<<u;compat[u]=reach(g,u,Mask(1)<<u,3);}
   int best=0;for(Mask sub=eligible;;sub=(sub-1)&eligible){bool ok=true;for(Mask z=sub;z;z&=z-1){int u=first(z);if((sub&~(Mask(1)<<u))&~compat[u]){ok=false;break;}}if(ok)best=max(best,pop(sub));if(!sub)break;}
   assert(best==pop(leaf));cnt.best=max(cnt.best,nn+best);return;
  }
  auto[u,v]=k.e[e];int lo=1;if(e&&k.e[e-1].u==u&&k.e[e-1].v==v)lo=max(2,L[e-1]);
  for(int l=lo;l<=6&&nn+l-1<=cap;++l){
   if(l<=5&&(reach(g,u,Mask(1)<<u,6-l)&(Mask(1)<<v)))continue;
   int x=u;for(int z=nn;z<nn+l-1;++z){add(g,x,z);x=z;}add(g,x,v);L[e]=l;
   self(self,e+1,nn+l-1);
   auto del=[&](int a,int b){g[a]&=~(Mask(1)<<b);g[b]&=~(Mask(1)<<a);};del(x,v);for(int z=nn+l-2;z>=nn;--z)del(z==nn?u:z-1,z);
  }
 };dfs(dfs,0,k.n);return cnt;
}
int main(int argc,char**argv){
 if(argc==4&&string(argv[1])=="audit"){auto ks=load(argv[2]);int cap=atoi(argv[3]);initConv();Count fast,slow;for(int i=0;i<(int)ks.size();++i){auto k=fromCanon(ks[i]);CSP c(k,0,cap,i,false,true);auto a=c.run(),b=brute(k,cap);if(a.saturated!=b.saturated||a.best!=b.best){cerr<<"AUDIT MISMATCH kernel="<<i<<" CSP="<<a.saturated<<","<<a.best<<" brute="<<b.saturated<<","<<b.best<<'\n';return 2;}fast+=a;slow+=b;}cout<<"AUDIT PASS kernels="<<ks.size()<<" saturated="<<fast.saturated<<" maxFull="<<fast.best<<" CSPnodes="<<fast.nodes<<" bruteNodes="<<slow.nodes<<'\n';return 0;}
 if(argc==4&&string(argv[1])=="generate"){int c=atoi(argv[2]);auto ks=kernels(c);save(ks,argv[3]);return 0;}
 if(argc!=7){cerr<<"usage: generate rank file | search file target coreCap lo hi (hi=-1 for all)\n";return 2;}
 assert(string(argv[1])=="search");auto ks=load(argv[2]);int target=atoi(argv[3]),cap=atoi(argv[4]),lo=atoi(argv[5]),hi=atoi(argv[6]);if(hi<0)hi=ks.size();assert(lo>=0&&hi>=lo&&hi<=(int)ks.size());
 initConv();Count total;for(int i=lo;i<hi;++i){CSP c(fromCanon(ks[i]),target,cap,i,true);total+=c.run();if((i-lo+1)%1000==0){cerr<<"progress "<<i+1<<"/"<<hi<<" nodes="<<total.nodes<<" terminal="<<total.terminal<<" candidates="<<total.candidate<<'\n';}}
 printCount(total,lo,hi);return total.candidate?1:0;
}
