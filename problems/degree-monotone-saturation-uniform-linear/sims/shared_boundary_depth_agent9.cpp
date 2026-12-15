// All-order path compression for the shared-port mixed CLZ branch.
// C++17, no external dependencies. A survivor is only a relaxed profile.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <tuple>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Edge=pair<int,int>;
const int C=0,U=1,V=2,P=3,Q=4,Z=9,W=10;
struct Pattern { const char* name; vector<Edge> edges; };
const vector<Pattern> patterns={
 {"empty",{}},{"one-port",{{P,5}}},{"two-ports",{{P,5},{Q,7}}},
 {"cross",{{5,7}}},{"cross-port-on",{{5,7},{P,5}}},
 {"cross-port-off",{{5,7},{P,6}}},{"cross-two-on",{{5,7},{P,5},{Q,7}}},
 {"cross-two-off",{{5,7},{P,6},{Q,8}}}};
int count(Mask x){return __builtin_popcount(x);}
int first(Mask x){assert(x);return __builtin_ctz(x);}
struct Graph {
 int n; array<Mask,32> a{}; array<int,32> cap{};
 Graph(int n,const Pattern& p,int z=0,int w=0,bool zw=false):n(n){
  for(auto [i,j]:vector<Edge>{{C,U},{C,V},{U,V},{U,5},{U,6},{V,7},{V,8}}) add(i,j);
  for(auto [i,j]:p.edges)add(i,j);
  for(int j=0;j<6;j++){if(z&(1<<j))add(Z,j+3);if(w&(1<<j))add(W,j+3);}
  if(zw)add(Z,W);
  for(int i=0;i<n;i++)cap[i]=(i==C?2:i==P||i==Q?3:4)-count(a[i]);
 }
 void recalc(){for(int i=0;i<n;i++)cap[i]=(i==C?2:i==P||i==Q?3:4)-count(a[i]);}
 void add(int i,int j){assert(i!=j);a[i]|=1u<<j;a[j]|=1u<<i;}
 bool valid()const{
  for(int i=0;i<n;i++)if(cap[i]<0)return false;
  if(a[P]&a[Q])return false;
  for(int i:{P,Q})for(int j=0;j<n;j++)if((a[i]&(1u<<j))&&(a[i]&a[j]))return false;
  return true;
 }
};
// A positive result is an actual path in the reduced graph, not a heuristic.
bool old_path(const array<Mask,32>& h,int v,Mask left){
 if(!left)return true;
 if(!(h[v]&left))return false;
 Mask avail=left|(1u<<v);int ones=0;
 for(Mask t=left;t;t&=t-1){int d=count(h[first(t)]&avail);if(!d)return false;if(d==1&&++ones>1)return false;}
 Mask seen=1u<<v,fr=seen;
 while(fr){int w=first(fr);fr&=fr-1;Mask z=h[w]&avail&~seen;seen|=z;fr|=z;}
 if(seen!=avail)return false;
 for(Mask t=h[v]&left;t;t&=t-1){int w=first(t);if(old_path(h,w,left^(1u<<w)))return true;}
 return false;
}
struct Solver {
 const Graph& g; array<int,32> cap; vector<Edge> chains; int end;
 uint64_t leaves=0;
 Solver(const Graph& g):g(g),cap(g.cap){}
 bool old_exists()const{
  auto h=g.a;int n=g.n;
  for(auto [i,j]:chains){assert(n<32);h[n]=(1u<<i)|(1u<<j);h[i]|=1u<<n;h[j]|=1u<<n;n++;}
  Mask full=(1u<<n)-1;
  for(int r:{C,P,Q})if(old_path(h,r,full^(1u<<r)))return true;
  return false;
 }
 bool walk(int v,Mask left){
  if(!left){
   if(chains.empty())return false; // prior bound |H|>|marked| for every tested profile
   leaves++;return !old_exists();
  }
  Mask opts=left==(1u<<end)?left:left&~(1u<<end);
  for(Mask t=opts;t;t&=t-1){int w=first(t);
   if(g.a[v]&(1u<<w))if(walk(w,left^(1u<<w)))return true;
   if(cap[v]>0&&cap[w]>0){
    cap[v]--;cap[w]--;chains.push_back({v,w});
    if(walk(w,left^(1u<<w)))return true;
    chains.pop_back();cap[v]++;cap[w]++;
   }
  }
  return false;
 }
 bool orientation(int x,int y){ // omit y, end at x
  end=x;Mask all=((1u<<g.n)-1)^(1u<<y);
  for(int r:{C,P,Q})if(r!=x&&r!=y){assert(chains.empty());if(walk(r,all^(1u<<r)))return true;}
  return false;
 }
};
Edge obstruction(const Graph& g){
 for(int x=0;x<g.n;x++)for(int y=x+1;y<g.n;y++)if(!(g.a[x]&(1u<<y))){
  Solver s(g);if(s.orientation(x,y))continue;
  Solver t(g);if(!t.orientation(y,x))return {x,y};
 }
 return {-1,-1};
}
// Deeper exact induced profiles, using the same proven compression lemma.
void expect(Graph& g,bool excluded,const string& label){
 g.recalc();assert(g.valid());auto [x,y]=obstruction(g);
 cout<<label<<" "<<x<<","<<y<<endl;
 assert((x>=0)==excluded);
}
int main(){
 vector<int> masks={1,2,4,8,16,24,32,36,40};
 for(int m:{24,36,40})for(int w:masks){
  Graph g(11,patterns[7],m,w,true);
  if(g.valid())expect(g,true,"double-edge "+to_string(m)+" "+to_string(w));
 }
 for(int m:{24,36,40})for(int w:{24,36,40})if(m<=w && !(m==24&&w==36)){
  Graph g(11,patterns[7],m,w,false);
  if(g.valid())expect(g,true,"double-incompatible "+to_string(m)+" "+to_string(w));
 }
 for(int m:{24,36,40})for(int e:{0,1}){
  Graph g(12,patterns[7],m);g.add(9,10);g.add(9,11);if(e)g.add(10,11);
  expect(g,e==1,"double-zero-pair "+to_string(m)+" "+to_string(e));
 }
 for(int shared:{2,1,0}){
  int n=15-shared; int f=shared==2?1:shared==1?2:16;
  for(int cross=0;cross<f;cross++){
   Graph g(n,patterns[7],24,36);g.add(9,11);g.add(9,12);
   int a=13-shared,b=a+1;g.add(10,a);g.add(10,b);
   int k=0;for(int u:{11,12})for(int v:{a,b})if(u!=v&&u!=a&&u!=b&&v!=11&&v!=12){if(cross&(1<<k))g.add(u,v);k++;}
   expect(g,shared>0||count(cross)>1,"two-double "+to_string(shared)+" "+to_string(cross));
  }
 }
 for(int pidx:{6,7})for(int cross:{0,1,3,6,7,15}){
  Graph g(13,patterns[pidx]);g.add(3,9);g.add(3,10);g.add(4,11);g.add(4,12);
  for(int i=0;i<2;i++)for(int j=0;j<2;j++)if(cross&(1<<(2*i+j)))g.add(9+i,11+j);
  expect(g,count(cross)>1,string(patterns[pidx].name)+" port-pair "+to_string(cross));
 }
 // Columns are the six bipartite 2-by-2 cross-edge orbits.
 const array<int,6> cross_orbits={0,1,3,6,7,15};
 const array<int,15> keep={3,3,15,15,31,15,31,3,15,11,15,11,11,11,11};
 int k=0;
 for(int a=3;a<9;a++)for(int b=a+1;b<9;b++){
  for(int j=0;j<6;j++){
   int cross=cross_orbits[j];
   Graph g(13,patterns[7]);g.add(a,9);g.add(a,10);g.add(b,11);g.add(b,12);
   for(int u=0;u<2;u++)for(int v=0;v<2;v++)if(cross&(1<<(2*u+v)))g.add(9+u,11+v);
   expect(g,!(keep[k]&(1<<j)),"off-singletons "+to_string(a)+" "+to_string(b)+" "+to_string(cross));
  }k++;
 }
 cout<<"PASS deeper profiles"<<endl;
}
