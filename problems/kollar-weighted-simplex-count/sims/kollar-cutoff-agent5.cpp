// Exact degree-(D+1) cutoff proof in dimensions 8 and 9, using the previous dimension's cutoff.
// g++ -std=c++17 -O3 kollar-cutoff-agent5.cpp -DDIM=9 -o kollar-cutoff && ./kollar-cutoff
// GCC bitset iteration extensions. All arithmetic decisions are integral.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
#ifndef DIM
#define DIM 9
#endif
static_assert(DIM==8 || DIM==9);
constexpr int D=DIM,T=D+1,MAX=(D==8?16384:65536);
constexpr long long choose(int n,int k){long long r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
constexpr int target(){long long r=1;for(int j=1;j<=D;j++)r+=choose(2*j-1,j);return r;}
constexpr int TARGET=target();
constexpr long long S=1LL<<24;
using Vec=array<long long,D>;
using Bits=bitset<MAX>;
using Box=array<long long,2*(D-1)>;
struct Plane{Vec h;int weight;};
vector<Plane> H;
vector<Bits> pairgraph;
vector<int> order;
vector<Vec> cuts;
vector<Vec> affine;
Bits all;
int base=0;
map<Vec,pair<int,int>> planes;
uint64_t nodes=0,pruned=0,infeasible=0,unresolved=0;
int maxdepth=0,minleaf=1000000;
Vec primitive(Vec h){long long g=0;for(auto x:h)g=gcd(g,x);assert(g>0);for(auto&x:h)x/=g;return h;}
// All lattice points of degree <=T. A tail vector h tests h.g<=0.
void enumerate(Vec& a,int i,int left){
 if(i<D-1){for(int k=0;k<=left;k++){a[i]=k;enumerate(a,i+1,left-k);}return;}
 a[i]=left;Vec h{};long long t=0;
 for(int j=D-1;j>=0;j--){t+=a[j];h[j]=t-(D-j);}
 if(*max_element(h.begin(),h.end())<=0){base++;return;}
 if(*min_element(h.begin(),h.end())>=0)return;
 h=primitive(h);bool neg=*find_if(h.begin(),h.end(),[](auto x){return x!=0;})<0;
 if(neg)for(auto&x:h)x=-x;
 auto&w=planes[h];if(neg)w.second++;else w.first++;
}
// Positive rational lambda with a+lambda*b<=0. hiD=0 means +infinity.
bool incompatible(const Vec&a,const Vec&b){
 long long loN=0,loD=1,hiN=0,hiD=0;
 for(int k=0;k<D;k++){
  if(b[k]==0){if(a[k]>0)return false;}
  else if(b[k]>0){if(a[k]>=0)return false;
   if(!hiD||(__int128)(-a[k])*hiD<(__int128)hiN*b[k]){hiN=-a[k];hiD=b[k];}}
  else if(a[k]>0&&(__int128)a[k]*loD>(__int128)loN*(-b[k])){loN=a[k];loD=-b[k];}
  if(hiD&&(__int128)loN*hiD>(__int128)hiN*loD)return false;
 }
 return true;
}
void prepare(){
 int n=H.size();pairgraph.resize(n);order.resize(n);iota(order.begin(),order.end(),0);
 uint64_t edges=0;
 for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(incompatible(H[i].h,H[j].h)){
  pairgraph[i].set(j);pairgraph[j].set(i);edges++;
 }
 vector<int> degree(n);for(int i=0;i<n;i++)degree[i]=pairgraph[i].count();
 sort(order.begin(),order.end(),[&](int a,int b){return degree[a]<degree[b];});
 cout<<"pair_edges="<<edges<<"\n";
}
// Every disjoint pair contributes at least min(weights), regardless of
// the choice of greedy matching.
int pairbound(Bits active){
 int gain=0;
 for(int i:order)if(active[i]){
  Bits cand=active&pairgraph[i];
  if(cand.any()){int j=cand._Find_first();gain+=min(H[i].weight,H[j].weight);active.reset(j);}
  active.reset(i);
 }
 return gain;
}
// Normalize sum g_i=1, eliminate g_1=1-sum_{i>=2}g_i. Endpoints in units of 1/S.
// Integer endpoint bounds are exact for the whole continuous box.
pair<long long,long long> bounds(const Vec&h,const Box&b){
 long long lo=h[0]*S,hi=lo;
 for(int j=1;j<D;j++){long long x=h[j]*b[2*(j-1)],y=h[j]*b[2*(j-1)+1];lo+=min(x,y);hi+=max(x,y);}
 return {lo,hi};
}
// Tighten only by necessary consequences of h.g<=0. Round OUTWARD.
bool tighten(Box&b){
 for(int pass=0;pass<4;pass++){
  bool changed=false;
  for(const auto&h:cuts){
   auto [lo,hi]=bounds(h,b);if(lo>0)return false;if(hi<=0)continue;
   for(int j=1;j<D;j++){
    long long c=h[j];int k=2*(j-1);
    if(c>0){long long v=b[k]+((-lo)+c-1)/c;if(v<b[k+1]){b[k+1]=v;changed=true;}}
    else if(c<0){long long v=b[k+1]-((-lo)+(-c)-1)/(-c);if(v>b[k]){b[k]=v;changed=true;}}
    if(b[k]>b[k+1])return false;
   }
  }
  if(!changed)break;
 }
 return true;
}
void search(Box b,Bits mix,int lb,int depth){
 nodes++;maxdepth=max(maxdepth,depth);
 if(!tighten(b)){infeasible++;return;}
 array<long long,D-1> score{};
 for(int h=mix._Find_first();h<(int)H.size();h=mix._Find_next(h)){
  auto [lo,hi]=bounds(affine[h],b);
  if(hi<=0){lb+=H[h].weight;mix.reset(h);}
  else if(lo>=0){mix.reset(h);} // dropping equality cases only weakens the lower bound
  else for(int j=1;j<D;j++)score[j-1]+=abs(affine[h][j])*H[h].weight;
 }
 int bound=lb+pairbound(mix);
 if(bound>=TARGET){pruned++;minleaf=min(minleaf,bound);return;}
 int k=-1;__int128 mx=-1;
 for(int j=0;j<D-1;j++){
  long long w=b[2*j+1]-b[2*j];__int128 v=(__int128)w*score[j];
  if(w>1&&v>mx){k=j;mx=v;}
 }
 if(k<0){unresolved++;return;}
 int j=2*k;long long m=(b[j]+b[j+1])/2;Box a=b;a[j+1]=m;b[j]=m;
 // Closed children cover the parent including every splitting boundary.
 search(a,mix,lb,depth+1);search(b,mix,lb,depth+1);
}
int main(){
 Vec a{};for(int k=0;k<=T;k++)enumerate(a,0,k);
 for(const auto&[key,w]:planes){
  Vec h=key;base+=min(w.first,w.second);int k=abs(w.first-w.second);
  if(k){if(w.first<w.second)for(auto&x:h)x=-x;int i=H.size();assert(i<MAX);H.push_back({h,k});all.set(i);}
 }
 cout<<"D="<<D<<" target="<<TARGET<<" base="<<base<<" planes="<<H.size()<<"\n";
 prepare();cout<<"root_pair_bound="<<base+pairbound(all)<<"\n";
 // Normalize sum g_i=a_D=1 and eliminate g_1=1-sum_{i>=2}g_i.
 for(auto&p:H){Vec h=p.h;for(int j=1;j<D;j++)h[j]-=h[0];affine.push_back(h);}
 Vec simplex{};simplex.fill(1);simplex[0]=-1;cuts.push_back(simplex);
 // Complement of near-equal exclusion (D-1)*a_D<=A.
 Vec near{};near[0]=1;for(int j=1;j<D;j++)near[j]=-j;cuts.push_back(near);
 Box root{};for(int j=0;j<D-1;j++)root[2*j+1]=S;
 search(root,all,base,0);
 cout<<"nodes="<<nodes<<" certified="<<pruned<<" infeasible="<<infeasible<<" unresolved="<<unresolved<<" maxdepth="<<maxdepth<<" min_leaf_bound="<<minleaf<<"\n";
 assert(nodes==2*(pruned+infeasible+unresolved)-1);
 return unresolved?1:0;
}
