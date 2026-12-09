// Exact capped-simplex interval certificate, Agent 5.
// g++ -DDIM=11 -DSAMPLE=256 -O3 -std=c++17 -fopenmp kollar-simplex-agent5.cpp -o check
// OMP_NUM_THREADS=3 ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
#ifndef DIM
#define DIM 11
#endif
#ifndef SAMPLE
#define SAMPLE 256
#endif
static_assert(DIM>=8 && DIM<=12 && SAMPLE>0);
constexpr int D=DIM,T=D+1;
constexpr long long choose(int n,int k){long long r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
constexpr int target(){long long r=1;for(int j=1;j<=D;j++)r+=choose(2*j-1,j);return r;}
constexpr int TARGET=target();
constexpr long long S=1LL<<24;
using Vec=array<int,D>;
using Box=array<long long,2*D>;
struct Plane{Vec h,affine;int weight;uint64_t perm;};
vector<Plane> H;
vector<int> order;
vector<vector<int>> graph;
int nl,nr;
vector<Vec> cuts;
int base=0;
map<Vec,pair<int,int>> planes;
uint64_t nodes=0,pruned=0,infeasible=0,unresolved=0;
int maxdepth=0,minleaf=1000000000;
Vec primitive(Vec h){int g=0;for(auto x:h)g=gcd(g,x);assert(g>0);for(auto&x:h)x/=g;return h;}
bool lexinside(const Vec&h){for(auto x:h)if(x)return x<0;return true;}
void enumerate(Vec&a,int i,int left){
 if(i<D-1){for(int k=0;k<=left;k++){a[i]=k;enumerate(a,i+1,left-k);}return;}
 a[i]=left;Vec h{};int t=0;for(int j=D-1;j>=0;j--){t+=a[j];h[j]=t-(D-j);}
 if(*max_element(h.begin(),h.end())<=0){base++;return;}
 if(*min_element(h.begin(),h.end())>=0)return;
 h=primitive(h);bool neg=lexinside(h);if(neg)for(auto&x:h)x=-x;auto&w=planes[h];if(neg)w.second++;else w.first++;
}
bool incompatible(const Vec&a,const Vec&b){
 int loN=0,loD=1,hiN=0,hiD=0;
 for(int k=0;k<D;k++){
  if(b[k]==0){if(a[k]>0)return false;}
  else if(b[k]>0){if(a[k]>=0)return false;if(!hiD||(-a[k])*hiD<hiN*b[k]){hiN=-a[k];hiD=b[k];}}
  else if(a[k]>0&&a[k]*loD>loN*(-b[k])){loN=a[k];loD=-b[k];}
  if(hiD&&loN*hiD>hiN*loD)return false;
 }
 return true;
}
void prepare(){
 nr=H.size()-nl;graph.resize(nl);order.resize(nl);iota(order.begin(),order.end(),0);
 uint64_t edges=0;
 #pragma omp parallel for schedule(dynamic,32) reduction(+:edges)
 for(int i=0;i<nl;i++){
  auto& row=graph[i];row.reserve(SAMPLE);
  // Deterministic pseudorandom full-cycle scan. Each retained edge is tested exactly.
  uint64_t state=0x9e3779b97f4a7c15ull*(i+1);auto next=[&](){state^=state>>12;state^=state<<25;state^=state>>27;return state*2685821657736338717ull;};
  int j=next()%nr, step=1+next()%nr;while(gcd(step,nr)!=1)step=step%nr+1;
  for(int z=0;z<nr && (int)row.size()<SAMPLE;z++,j=(j+step)%nr)if(incompatible(H[i].h,H[nl+j].h))row.push_back(j);
  edges+=row.size();
 }
 sort(order.begin(),order.end(),[&](int a,int b){if(graph[a].size()!=graph[b].size())return graph[a].size()<graph[b].size();return a<b;});
 cout<<"left="<<nl<<" right="<<nr<<" pair_edges="<<edges<<" graph_bytes="<<edges*4<<endl;
}
int pairbound(const vector<int>& active){
 vector<unsigned char> ar(nr),al(nl);
 for(int h:active){if(h<nl)al[h]=1;else ar[h-nl]=1;}
 int gain=0;
 for(int i:order)if(al[i]){
  for(int j:graph[i])if(ar[j]){gain+=min(H[i].weight,H[nl+j].weight);ar[j]=0;break;}
 }
 return gain;
}
struct Interval {
 array<long long,D> l,w;
 long long budget;
 explicit Interval(const Box&b):budget(S){for(int j=0;j<D;j++){l[j]=b[2*j];w[j]=b[2*j+1]-l[j];budget-=l[j];}}
 pair<long long,long long> bounds(const Plane&p)const{
  long long base=0;for(int j=0;j<D;j++)base+=p.h[j]*l[j];
  long long lo=base,hi=base,r=budget;uint64_t q=p.perm;
  for(int j=0;j<D&&r>0;j++,q>>=4){int k=q&15;long long t=min(r,w[k]);lo+=t*p.h[k];r-=t;}
  r=budget;for(int j=D-1;j>=0&&r>0;j--){int k=(p.perm>>(4*j))&15;long long t=min(r,w[k]);hi+=t*p.h[k];r-=t;}
  return {lo,hi};
 }
};
bool tighten(Box&b){
 for(int pass=0;pass<6;pass++){
  bool changed=false;long long slo=0,shi=0;
  for(int j=0;j<D;j++){slo+=b[2*j];shi+=b[2*j+1];}
  if(slo>S||shi<S)return false;
  for(int j=0;j<D;j++){
   long long l=max(b[2*j],S-(shi-b[2*j+1])),u=min(b[2*j+1],S-(slo-b[2*j]));
   if(l>u)return false;if(l!=b[2*j]||u!=b[2*j+1])changed=true;b[2*j]=l;b[2*j+1]=u;
  }
  long long maxsum=0;for(int j=0;j<D;j++)maxsum+=j*b[2*j+1];
  if(maxsum<S)return false;
  for(int j=1;j<D;j++){
   long long l=b[2*j+1]-(maxsum-S+j-1)/j;
   if(l>b[2*j]){b[2*j]=l;changed=true;}if(b[2*j]>b[2*j+1])return false;
  }
  long long totalLo=0,totalHi=0;for(int j=0;j<D;j++){totalLo+=b[2*j];totalHi+=b[2*j+1];}
  if(totalLo>S||totalHi<S)return false;
  Interval iv(b);long long maxnear=0,r=iv.budget;
  for(int j=0;j<D;j++)maxnear+=j*iv.l[j];
  for(int j=D-1;j>=0&&r>0;j--){long long t=min(r,iv.w[j]);maxnear+=j*t;r-=t;}
  assert(r==0);if(maxnear<S)return false;
  if(!changed)break;
 }
 return true;
}
void search(Box b,const vector<int>&active,int lb,int depth){
 nodes++;maxdepth=max(maxdepth,depth);if(nodes%10000==0)cerr<<"nodes="<<nodes<<" certified="<<pruned<<" unresolved="<<unresolved<<" depth="<<depth<<" active="<<active.size()<<endl;
 if(!tighten(b)){infeasible++;return;}
 Interval iv(b);array<long long,D> score{};vector<int> mix;mix.reserve(active.size());
 for(int h:active){auto [lo,hi]=iv.bounds(H[h]);if(hi<=0)lb+=H[h].weight;else if(lo<0){mix.push_back(h);for(int j=0;j<D;j++)score[j]+=abs(H[h].h[j]-H[h].h[(H[h].perm>>(4*(D/2)))&15])*H[h].weight;}}
 int bound=lb>=TARGET?lb:lb+pairbound(mix);if(bound>=TARGET){pruned++;minleaf=min(minleaf,bound);return;}
 int k=-1;__int128 mx=-1;for(int j=0;j<D;j++){long long w=b[2*j+1]-b[2*j];__int128 v=(__int128)w*score[j];if(w>1&&v>mx){k=j;mx=v;}}
 if(k<0){unresolved++;if(unresolved<=3){cerr<<"unresolved bound "<<bound<<" box ";for(auto x:b)cerr<<x<<",";cerr<<endl;}return;}
 int j=2*k;long long m=(b[j]+b[j+1])/2;Box a=b;a[j+1]=m;b[j]=m;search(a,mix,lb,depth+1);search(b,mix,lb,depth+1);
}
int main(){Vec a{};for(int k=0;k<=T;k++)enumerate(a,0,k);
 vector<Plane> right;
 for(const auto&[key,w]:planes){Vec h=key;base+=min(w.first,w.second);int k=abs(w.first-w.second);if(k){if(w.first<w.second)for(auto&x:h)x=-x;Vec af=h;for(int j=1;j<D;j++)af[j]-=af[0];array<int,D> ix{};iota(ix.begin(),ix.end(),0);sort(ix.begin(),ix.end(),[&](int a,int b){return h[a]<h[b]||(h[a]==h[b]&&a<b);});uint64_t perm=0;for(int j=0;j<D;j++)perm|=uint64_t(ix[j])<<(4*j);(lexinside(h)?H:right).push_back({h,af,k,perm});}}
 nl=H.size();H.insert(H.end(),right.begin(),right.end());right.clear();planes.clear();
 cout<<"D="<<D<<" target="<<TARGET<<" base="<<base<<" planes="<<H.size()<<endl;
 prepare();vector<int> all(H.size());iota(all.begin(),all.end(),0);cout<<"root_pair_bound="<<base+pairbound(all)<<endl;
 Vec simplex{};simplex.fill(1);simplex[0]=-1;cuts.push_back(simplex);Vec near{};near[0]=1;for(int j=1;j<D;j++)near[j]=-j;cuts.push_back(near);
 Box root{};for(int j=0;j<D;j++)root[2*j+1]=S;search(root,all,base,0);
 cout<<"nodes="<<nodes<<" certified="<<pruned<<" infeasible="<<infeasible<<" unresolved="<<unresolved<<" maxdepth="<<maxdepth<<" min_leaf_bound="<<minleaf<<endl;
 assert(nodes==2*(pruned+infeasible+unresolved)-1);return unresolved?1:0;
}
