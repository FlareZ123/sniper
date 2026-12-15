#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <numeric>
#include <string>
#include <vector>
#include <unordered_set>
using namespace std; using Mask=uint64_t;
constexpr int MAXN=40;
struct Edge{int u,v;};struct Kernel{int n=0;vector<Edge>e;};using Matrix=vector<vector<int>>;
int low(Mask x){return __builtin_ctzll(x);}int pop(Mask x){return __builtin_popcountll(x);}
Matrix matrix(const Kernel&k){Matrix a(k.n,vector<int>(k.n));for(auto[u,v]:k.e){a[u][v]++;a[v][u]++;}return a;}
vector<int> degrees(const Kernel&k){vector<int>d(k.n);for(auto[u,v]:k.e){d[u]++;d[v]++;}return d;}
// Exact canon: partition refinement then individualize smallest unresolved cell.
vector<int> refine(const Matrix&a,vector<int>c){int n=a.size();while(true){int q=1+*max_element(c.begin(),c.end());vector<vector<int>>sig(n);for(int u=0;u<n;u++){sig[u]={c[u]};for(int col=0;col<q;col++){vector<int>x;for(int v=0;v<n;v++)if(c[v]==col)x.push_back(a[u][v]);sort(x.begin(),x.end());sig[u].insert(sig[u].end(),x.begin(),x.end());}}
 vector<int>p(n),z(n);iota(p.begin(),p.end(),0);sort(p.begin(),p.end(),[&](int u,int v){return sig[u]<sig[v];});int j=0;z[p[0]]=0;for(int i=1;i<n;i++){j+=sig[p[i]]!=sig[p[i-1]];z[p[i]]=j;}if(z==c)return z;c=z;}}
string recCanon(const Matrix&a,vector<int>c){c=refine(a,c);int n=a.size(),q=1+*max_element(c.begin(),c.end());if(q==n){vector<int>p(n);for(int u=0;u<n;u++)p[c[u]]=u;string s;s.push_back(char(n));for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)s.push_back(char(a[p[i]][p[j]]));return s;}
 vector<int>cnt(q);for(int x:c)cnt[x]++;int sel=-1;for(int x=0;x<q;x++)if(cnt[x]>1&&(sel<0||cnt[x]<cnt[sel]))sel=x;string best;vector<int>done;for(int u=0;u<n;u++)if(c[u]==sel){bool twin=false;for(int v:done){bool equal=true;for(int w=0;w<n;w++)if(w!=u&&w!=v&&a[u][w]!=a[v][w]){equal=false;break;}if(equal){twin=true;break;}}if(twin)continue;done.push_back(u);auto z=c;z[u]=q;string s=recCanon(a,z);if(best.empty()||s<best)best=s;}return best;}
string canon(const Kernel&k){auto a=matrix(k);auto d=degrees(k);vector<int>val=d;sort(val.begin(),val.end());val.erase(unique(val.begin(),val.end()),val.end());for(int&v:d)v=lower_bound(val.begin(),val.end(),v)-val.begin();return recCanon(a,d);}
Kernel fromCanon(const string&s){Kernel k;k.n=static_cast<unsigned char>(s[0]);int z=1;for(int u=0;u<k.n;u++)for(int v=u+1;v<k.n;v++){int m=static_cast<unsigned char>(s[z++]);for(int i=0;i<m;i++)k.e.push_back({u,v});}return k;}
Kernel subdiv(Kernel k,int i){auto[u,v]=k.e[i];int w=k.n++;k.e[i]={u,w};k.e.push_back({w,v});return k;}
// Operations adding a new edge between old vertices or subdivisions of old edges.
// Starting with the triple-edge theta kernel, these preserve 2-vertex-connectivity.
vector<Kernel> nextKernels(const vector<Kernel>&old){unordered_set<string>out;out.reserve(old.size()*10);auto insert=[&](Kernel k){out.insert(canon(k));};
 for(size_t ki=0;ki<old.size();ki++){auto&k=old[ki];int n=k.n,m=k.e.size();for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){auto h=k;h.e.push_back({u,v});insert(h);}
  for(int i=0;i<m;i++){if(i&&k.e[i].u==k.e[i-1].u&&k.e[i].v==k.e[i-1].v)continue;auto h=subdiv(k,i);int w=n;for(int u=0;u<n;u++){auto g=h;g.e.push_back({u,w});insert(g);}
   for(int j=i;j<(int)h.e.size();j++){
    if(j>i+1&&j<m&&k.e[j].u==k.e[j-1].u&&k.e[j].v==k.e[j-1].v)continue;
    if(j==m)continue;auto p=subdiv(h,j);p.e.push_back({w,n+1});insert(p);
   }
  }
  if((ki+1)%10000==0)cerr<<"gen "<<ki+1<<"/"<<old.size()<<" distinct "<<out.size()<<'\n';
 }
 vector<string>keys;keys.reserve(out.size());for(auto&s:out)keys.push_back(s);sort(keys.begin(),keys.end());vector<Kernel>ans;ans.reserve(keys.size());for(auto&s:keys)ans.push_back(fromCanon(s));return ans;}
vector<Kernel> kernels(int c){vector<Kernel>v{{2,{{0,1},{0,1},{0,1}}}};for(int i=3;i<=c;i++){v=nextKernels(v);cerr<<"c="<<i<<" kernels="<<v.size()<<endl;}return v;}
using Graph=array<Mask,MAXN>;
void add(Graph&g,int u,int v){assert(u!=v);assert(!(g[u]&(Mask(1)<<v)));g[u]|=Mask(1)<<v;g[v]|=Mask(1)<<u;}
void del(Graph&g,int u,int v){assert(g[u]&(Mask(1)<<v));g[u]&=~(Mask(1)<<v);g[v]&=~(Mask(1)<<u);}
Mask endpoints(const Graph&g,int u,Mask seen,int r){if(r==1)return g[u]&~seen;Mask ans=0,a=g[u]&~seen;while(a){int v=low(a);a&=a-1;ans|=endpoints(g,v,seen|(Mask(1)<<v),r-1);}return ans;}
Mask flexEnd(const Graph&g,const Graph&h,int u,Mask seen,int r){Mask a=(g[u]|h[u])&~seen,b=h[u]&~seen;if(r==1)return a;Mask ans=b;while(a){int v=low(a);a&=a-1;Mask z=seen|(Mask(1)<<v);ans|=flexEnd(g,h,v,z,r-1);if(b&(Mask(1)<<v))for(int t=1;t<r-1;t++)ans|=flexEnd(g,h,v,z,t);}return ans;}
bool possibleSat(const Graph&g,const Graph&h,int n,int branches){Mask all=(Mask(1)<<n)-1;for(int j=0;j<n;j++){int u=(j+branches)%n;Mask need=all&~(g[u]|h[u]|(Mask(1)<<u));if(need&&(flexEnd(g,h,u,Mask(1)<<u,5)&need)!=need)return false;}return true;}
bool sat(const Graph&g,int n){Mask all=(Mask(1)<<n)-1;for(int d=2;d<n;d++)for(int u=0;u<n;u++)if(pop(g[u])==d){if(endpoints(g,u,Mask(1)<<u,5)!=(all&~(g[u]|(Mask(1)<<u))))return false;}return true;}
void leafClique(const array<Mask,MAXN>&a,Mask avail,Mask chosen,Mask&best){if(pop(chosen)+pop(avail)<=pop(best))return;if(!avail){best=chosen;return;}while(avail){if(pop(chosen)+pop(avail)<=pop(best))return;int u=low(avail);avail&=avail-1;leafClique(a,avail&a[u],chosen|(Mask(1)<<u),best);}if(pop(chosen)>pop(best))best=chosen;}
Mask leaves(const Graph&g,int n){Mask all=(Mask(1)<<n)-1,eligible=0;array<Mask,MAXN>a{};for(int u=0;u<n;u++)if(endpoints(g,u,Mask(1)<<u,4)==(all&~(Mask(1)<<u))){eligible|=Mask(1)<<u;a[u]=endpoints(g,u,Mask(1)<<u,3);}Mask best=0;leafClique(a,eligible,0,best);return best;}
void emit(const Graph&g,int n,Mask leaf){cout<<"edges=";for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(g[u]&(Mask(1)<<v))cout<<u<<'-'<<v<<',';cout<<" leaves=";while(leaf){int u=low(leaf);leaf&=leaf-1;cout<<u<<',';}cout<<'\n';}
struct Search{
 int c,N,lo,hi;uint64_t tested=0,satcnt=0,nodes=0;vector<uint64_t>testedN,satN;vector<int>bestLeaves;vector<Graph>witnesses;vector<Mask>wl;int bestTotal=0;
 Search(int c_,int N_,int lo_,int hi_):c(c_),N(N_),lo(lo_),hi(hi_),testedN(N+1),satN(N+1),bestLeaves(N+1,-1),witnesses(N+1),wl(N+1){}
 void one(const Kernel&k,int ki){int m=k.e.size();vector<int>L(m);Graph g{};vector<Graph>flex(m+1);for(int i=m-1;i>=0;i--){flex[i]=flex[i+1];auto[u,v]=k.e[i];flex[i][u]|=Mask(1)<<v;flex[i][v]|=Mask(1)<<u;}
  auto go=[&](auto&&self,int i,int n,Mask goodBranch,int a2,int a4,int a5,int a6,Mask longEnds)->void{
   nodes++;if(n+a2+pop(goodBranch)+2*(m-i)+max(0,k.n/2-a4)+2*max(0,2-a5)+3*max(0,1-a6)<3*c-1)return;
   if(i==m){if(n+a2+pop(goodBranch)<3*c-1)return;tested++;testedN[n]++;if(!sat(g,n))return;satcnt++;satN[n]++;Mask l=leaves(g,n);int ell=pop(l);if(ell>bestLeaves[n]){bestLeaves[n]=ell;witnesses[n]=g;wl[n]=l;}if(n+ell>bestTotal){bestTotal=n+ell;cout<<"NEW c="<<c<<" kernel="<<ki<<" core="<<n<<" leaves="<<ell<<" total="<<bestTotal<<' ';emit(g,n,l);cout.flush();}return;}
   auto[u,v]=k.e[i];int lower=1;if(i>0&&k.e[i-1].u==u&&k.e[i-1].v==v)lower=max(2,L[i-1]);Mask uv=(1ULL<<u)|(1ULL<<v);
   for(int t=lower;t<=6&&n+t-1<=N;t++){
    if(t==4&&(a6||((longEnds&uv)!=0)))continue;
    if(t==5&&(a5>=2||a6))continue;
    if(t==6&&(a4||a5||a6))continue;
    if(t==5&&a4){bool share=false;for(int j=0;j<i;j++)if(L[j]==4&&(uv&((1ULL<<k.e[j].u)|(1ULL<<k.e[j].v))))share=true;if(share)continue;}
    if(t>=3){bool conflict=false;for(int j=i-1;j>=0&&k.e[j].u==u&&k.e[j].v==v;j--){int z=L[j];if((z==2&&(t==3||t==5))||(z==3&&t==4)||(z==4&&t==5))conflict=true;}if(conflict)continue;}
    if(t==2&&i>=3&&k.e[i-3].u==u&&k.e[i-3].v==v&&L[i-3]==2)continue;
    if(t<=5&&(endpoints(g,u,Mask(1)<<u,6-t)&(Mask(1)<<v)))continue;
    int x=u;for(int z=n;z<n+t-1;z++){add(g,x,z);x=z;}add(g,x,v);L[i]=t;
    if(i+1==m||possibleSat(g,flex[i+1],n+t-1,k.n))self(self,i+1,n+t-1,t==1?goodBranch:goodBranch&~uv,a2+(t==2),a4+(t==4),a5+(t==5),a6+(t==6),longEnds|(t>=4?uv:0));
    del(g,x,v);for(int z=n+t-2;z>=n;z--)del(g,z==n?u:z-1,z);
   }
  };if(possibleSat(g,flex[0],k.n,k.n))go(go,0,k.n,(1ULL<<k.n)-1,0,0,0,0,0);
 }
 void run(const vector<Kernel>&ks){for(int i=lo;i<hi;i++){one(ks[i],i);if((i+1)%1000==0)cerr<<"kernel "<<i+1<<"/"<<hi<<" tested="<<tested<<" sat="<<satcnt<<" nodes="<<nodes<<endl;}
  cout<<"SUMMARY c="<<c<<" N="<<N<<" kernels="<<ks.size()<<" range=["<<lo<<","<<hi<<") tested="<<tested<<" sat="<<satcnt<<" max_total="<<bestTotal<<" nodes="<<nodes<<'\n';for(int n=1;n<=N;n++)if(testedN[n]){cout<<"core="<<n<<" tested="<<testedN[n]<<" sat="<<satN[n]<<" max_leaves="<<bestLeaves[n]<<'\n';if(bestLeaves[n]>=0)emit(witnesses[n],n,wl[n]);}}
};
void save(const vector<Kernel>&ks,const string&path){ofstream f(path,ios::binary);uint64_t sz=ks.size();f.write((char*)&sz,8);for(auto&k:ks){unsigned char n=k.n,m=k.e.size();f.put(n);f.put(m);for(auto[u,v]:k.e){f.put(u);f.put(v);}}}
vector<Kernel> load(const string&path){ifstream f(path,ios::binary);assert(f);uint64_t sz;f.read((char*)&sz,8);vector<Kernel>ks;ks.reserve(sz);for(uint64_t i=0;i<sz;i++){Kernel k;k.n=f.get();int m=f.get();for(int j=0;j<m;j++)k.e.push_back({f.get(),f.get()});ks.push_back(k);}assert(f.peek()==EOF);return ks;}
int main(int argc,char**argv){assert(argc>=3);int c=atoi(argv[1]);string path=argv[2];if(argc==3){auto ks=kernels(c);save(ks,path);return 0;}int N=atoi(argv[3]);auto ks=load(path);int lo=argc>4?atoi(argv[4]):0,hi=argc>5?min((int)ks.size(),atoi(argv[5])):(int)ks.size();Search s(c,N,lo,hi);s.run(ks);}
