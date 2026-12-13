#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint64_t;
constexpr int MAXN=40;
struct Edge{int u,v;};
struct Kernel{int n=0;vector<Edge> e;};
using Matrix=vector<vector<int>>;
int low(Mask x){return __builtin_ctzll(x);}
int pop(Mask x){return __builtin_popcountll(x);}
Matrix matrix(const Kernel&k){Matrix a(k.n,vector<int>(k.n));for(auto [u,v]:k.e){a[u][v]++;if(u!=v)a[v][u]++;}return a;}
vector<int> degrees(const Kernel&k){vector<int>d(k.n);for(auto [u,v]:k.e){d[u]++;d[v]++;}return d;}
// Exact individualization-refinement canonical form. Refine by old color,
// loop multiplicity and sorted multiplicities into each current color class.
vector<int> refine(const Matrix&a,vector<int> c){int n=a.size();while(true){int q=1+*max_element(c.begin(),c.end());vector<vector<int>> sig(n);for(int u=0;u<n;u++){sig[u]={c[u],a[u][u]};for(int col=0;col<q;col++){vector<int>x;for(int v=0;v<n;v++)if(c[v]==col)x.push_back(a[u][v]);sort(x.begin(),x.end());sig[u].insert(sig[u].end(),x.begin(),x.end());}}
 vector<int> p(n),z(n);iota(p.begin(),p.end(),0);sort(p.begin(),p.end(),[&](int u,int v){return sig[u]<sig[v];});int j=0;z[p[0]]=0;for(int i=1;i<n;i++){j+=sig[p[i]]!=sig[p[i-1]];z[p[i]]=j;}if(z==c)return z;c=z;}}
string recCanon(const Matrix&a,vector<int> c){c=refine(a,c);int n=a.size(),q=1+*max_element(c.begin(),c.end());if(q==n){vector<int> p(n);for(int u=0;u<n;u++)p[c[u]]=u;string s;s.push_back(char(n));for(int i=0;i<n;i++)for(int j=i;j<n;j++)s.push_back(char(a[p[i]][p[j]]));return s;}
 vector<int> cnt(q);for(int x:c)cnt[x]++;int sel=-1;for(int x=0;x<q;x++)if(cnt[x]>1&&(sel<0||cnt[x]<cnt[sel]))sel=x;string best;for(int u=0;u<n;u++)if(c[u]==sel){auto z=c;z[u]=q;string s=recCanon(a,z);if(best.empty()||s<best)best=s;}return best;}
string canon(const Kernel&k){auto a=matrix(k);return recCanon(a,vector<int>(k.n));}
Kernel fromCanon(const string&s){Kernel k;k.n=static_cast<unsigned char>(s[0]);int z=1;for(int u=0;u<k.n;u++)for(int v=u;v<k.n;v++){int m=static_cast<unsigned char>(s[z++]);for(int i=0;i<m;i++)k.e.push_back({u,v});}return k;}
Kernel subdiv(Kernel k,int i){auto [u,v]=k.e[i];int w=k.n++;k.e[i]={u,w};k.e.push_back({w,v});return k;}
vector<Kernel> nextKernels(const vector<Kernel>&old){map<string,Kernel> out;auto insert=[&](Kernel k){auto d=degrees(k);if(*min_element(d.begin(),d.end())<3)return;auto key=canon(k);if(!out.count(key))out.emplace(key,fromCanon(key));};
 for(auto&k:old){int n=k.n;auto m=k.e.size();for(int u=0;u<n;u++){for(int v=u;v<n;v++){auto h=k;h.e.push_back({u,v});insert(h);}auto h=k;int w=h.n++;h.e.push_back({u,w});h.e.push_back({w,w});insert(h);}
  for(int i=0;i<(int)m;i++){auto h=subdiv(k,i);int w=n;for(int u=0;u<=w;u++){auto g=h;g.e.push_back({u,w});insert(g);}auto g=h;int z=g.n++;g.e.push_back({w,z});g.e.push_back({z,z});insert(g);
   for(int j=0;j<(int)h.e.size();j++){auto p=subdiv(h,j);p.e.push_back({w,n+1});insert(p);}
  }
 }
 vector<Kernel> ans;for(auto&[s,k]:out)ans.push_back(k);return ans;}
vector<Kernel> kernels(int c){vector<Kernel> v{{1,{{0,0}}}};for(int i=2;i<=c;i++){v=nextKernels(v);cerr<<"c="<<i<<" kernels="<<v.size()<<endl;}return v;}
using Graph=array<Mask,MAXN>;
void add(Graph&g,int u,int v){assert(u!=v);assert(!(g[u]&(Mask(1)<<v)));g[u]|=Mask(1)<<v;g[v]|=Mask(1)<<u;}
Mask endpoints(const Graph&g,int u,Mask seen,int r){if(r==1)return g[u]&~seen;Mask ans=0,a=g[u]&~seen;while(a){int v=low(a);a&=a-1;ans|=endpoints(g,v,seen|(Mask(1)<<v),r-1);}return ans;}
// A partially expanded kernel: g has fixed unit edges, h has all not-yet-
// expanded kernel pairs. A flexible pair may have ANY positive length.
// This relaxation cannot omit an actual simple path between known vertices.
Mask flexEnd(const Graph&g,const Graph&h,int u,Mask seen,int r){
 Mask a=(g[u]|h[u])&~seen,b=h[u]&~seen;if(r==1)return a;
 Mask ans=b; // one flexible edge of length exactly r
 while(a){int v=low(a);a&=a-1;Mask z=seen|(Mask(1)<<v);
  ans|=flexEnd(g,h,v,z,r-1);
  if(b&(Mask(1)<<v))for(int t=1;t<r-1;t++)ans|=flexEnd(g,h,v,z,t);
 }return ans;
}
bool possibleSat(const Graph&g,const Graph&h,int n,int branches){
 Mask all=(Mask(1)<<n)-1;
 // Check degree-two interior vertices first; h is zero there.
 for(int j=0;j<n;j++){int u=(j+branches)%n;Mask need=all&~(g[u]|h[u]|(Mask(1)<<u));
  if(need&&(flexEnd(g,h,u,Mask(1)<<u,5)&need)!=need)return false;
 }return true;
}
void del(Graph&g,int u,int v){assert(g[u]&(Mask(1)<<v));g[u]&=~(Mask(1)<<v);g[v]&=~(Mask(1)<<u);}
bool sat(const Graph&g,int n){Mask all=(Mask(1)<<n)-1;for(int d=2;d<n;d++)for(int u=0;u<n;u++)if(pop(g[u])==d){if(endpoints(g,u,Mask(1)<<u,5)!=(all&~(g[u]|(Mask(1)<<u))))return false;}return true;}
// Leaf supports: length four to every other core vertex; pairwise length three.
// This exact branch-and-bound is small; each recursion chooses one vertex or
// skips it; intersecting candidate sets enforces the clique condition.
void leafClique(const array<Mask,MAXN>&a,Mask avail,Mask chosen,Mask&best){if(pop(chosen)+pop(avail)<=pop(best))return;if(!avail){best=chosen;return;}while(avail){if(pop(chosen)+pop(avail)<=pop(best))return;int u=low(avail);avail&=avail-1;leafClique(a,avail&a[u],chosen|(Mask(1)<<u),best);}if(pop(chosen)>pop(best))best=chosen;}
Mask leaves(const Graph&g,int n){Mask all=(Mask(1)<<n)-1,eligible=0;array<Mask,MAXN>a{};for(int u=0;u<n;u++)if(endpoints(g,u,Mask(1)<<u,4)==(all&~(Mask(1)<<u))){eligible|=Mask(1)<<u;a[u]=endpoints(g,u,Mask(1)<<u,3);}Mask best=0;leafClique(a,eligible,0,best);return best;}
void emit(const Graph&g,int n,Mask leaf){cout<<"edges=";for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(g[u]&(Mask(1)<<v))cout<<u<<'-'<<v<<',';cout<<" leaves=";while(leaf){int u=low(leaf);leaf&=leaf-1;cout<<u<<',';}cout<<'\n';}
// Enumerate path lengths, with equal parallel edges ordered. Loops are length
// 3; nonloops 1..6, at most one length-one path per unordered endpoint pair.
// Optional upper bound N on core order is harmless when targeting n<=N.
struct Search{
 int c,N,lo,hi;uint64_t tested=0,satcnt=0;vector<uint64_t> testedN,satN;vector<int> bestLeaves;vector<Graph> witnesses;vector<Mask> wl;int bestTotal=0;
 Search(int c_,int N_,int lo_,int hi_):c(c_),N(N_),lo(lo_),hi(hi_),testedN(N+1),satN(N+1),bestLeaves(N+1,-1),witnesses(N+1),wl(N+1){}
 void one(const Kernel&k,int ki){int m=k.e.size();vector<int>L(m);Graph g{};vector<Graph> flex(m+1);
  // Every unassigned nonloop pair is relaxed to one edge of arbitrary positive length.
  for(int i=m-1;i>=0;i--){flex[i]=flex[i+1];auto [u,v]=k.e[i];if(u!=v){flex[i][u]|=Mask(1)<<v;flex[i][v]|=Mask(1)<<u;}}
  auto go=[&](auto&&self,int i,int n)->void{
   if(i==m){tested++;testedN[n]++;if(!sat(g,n))return;satcnt++;satN[n]++;Mask l=leaves(g,n);int ell=pop(l);if(ell>bestLeaves[n]){bestLeaves[n]=ell;witnesses[n]=g;wl[n]=l;}if(n+ell>bestTotal){bestTotal=n+ell;cout<<"NEW c="<<c<<" kernel="<<ki<<" core="<<n<<" leaves="<<ell<<" total="<<bestTotal<<' ';emit(g,n,l);cout.flush();}return;}
   auto [u,v]=k.e[i];int lower=(u==v?3:1),upper=(u==v?3:6);if(i>0&&k.e[i-1].u==u&&k.e[i-1].v==v)lower=max(lower,max(2,L[i-1]));for(int t=lower;t<=upper&&n+t-1<=N;t++){
    // Any new simple cycle must traverse the entire new chain. Loops here have length 3.
    if(u!=v&&t<=5&&(endpoints(g,u,Mask(1)<<u,6-t)&(Mask(1)<<v)))continue;
    int x=u;for(int z=n;z<n+t-1;z++){add(g,x,z);x=z;}add(g,x,v);L[i]=t;
    // Any actual completion realizes a relaxed five-path or adjacency among
    // every pair of currently known vertices. No C6-free pruning on flex edges.
    if(i+1==m||possibleSat(g,flex[i+1],n+t-1,k.n))self(self,i+1,n+t-1);
    del(g,x,v);for(int z=n+t-2;z>=n;z--)del(g,z==n?u:z-1,z);
   }
  };if(possibleSat(g,flex[0],k.n,k.n))go(go,0,k.n);
 }
 void run(const vector<Kernel>&ks){for(int i=lo;i<hi;i++){one(ks[i],i);if((i+1)%100==0)cerr<<"kernel "<<i+1<<"/"<<hi<<" tested="<<tested<<" sat="<<satcnt<<endl;}
  cout<<"SUMMARY c="<<c<<" N="<<N<<" kernels="<<ks.size()<<" range=["<<lo<<","<<hi<<") tested="<<tested<<" sat="<<satcnt<<" max_total="<<bestTotal<<'\n';for(int n=1;n<=N;n++)if(testedN[n]){cout<<"core="<<n<<" tested="<<testedN[n]<<" sat="<<satN[n]<<" max_leaves="<<bestLeaves[n]<<'\n';if(bestLeaves[n]>=0)emit(witnesses[n],n,wl[n]);}}
};
int main(int argc,char**argv){assert(argc>=3);int c=atoi(argv[1]),N=atoi(argv[2]);assert(c>=2&&N>=1&&N<=MAXN);auto ks=kernels(c);if(argc>3&&string(argv[3])=="count")return 0;int lo=argc>3?atoi(argv[3]):0,hi=argc>4?min((int)ks.size(),atoi(argv[4])):(int)ks.size();Search s(c,N,lo,hi);s.run(ks);}
