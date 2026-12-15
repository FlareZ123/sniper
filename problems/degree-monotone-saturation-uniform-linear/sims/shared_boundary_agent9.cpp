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
   if(chains.empty())return false; // |H|>=13, at most 11 marked vertices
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
// Demand cover with pair incompatibilities, independent of all unmarked edges.
int cover(array<int,6> d,const vector<int>& allowed,const set<Edge>& impossible,int bound){
 int i=0,sum=0,mx=0;for(int x:d){sum+=x;mx=max(mx,x);}if(!sum)return 0;
 if(max(mx,(sum+2)/3)>=bound)return bound;
 while(!d[i])i++;
 for(int m:allowed)if(m&(1<<i)){
  auto dd=d;bool valid=true;for(int j=0;j<6;j++)if(m&(1<<j))if(--dd[j]<0)valid=false;
  if(!valid)continue;
  vector<int> next;
  for(int w:allowed)if(!impossible.count(minmax(m,w))&&(!(w&(1<<i))||w>=m))next.push_back(w);
  bound=min(bound,1+cover(dd,next,impossible,bound-1));
 }
 return bound;
}
int main(){
 const int expected1[8]={13,14,15,16,21,19,24,22};
 const int expected2[8]={311,191,100,310,97,140,7,33};
 const int keep1[8]={32,24,16,29,17,19,7,9};
 const int keep2[8]={613,337,160,450,173,194,43,55};
 const int mins[8]={7,8,8,7,8,8,11,10};
 int pi=0;
 for(const auto& p:patterns){
  vector<int> kept;int b1=0,b2=0,k2=0;
  for(int z=1;z<64;z++){
   Graph g(10,p,z);if(!g.valid())continue;
   auto [x,y]=obstruction(g);
   if(x<0){kept.push_back(z);assert(count(z&60)<=2);}
   else{b1++;cout<<p.name<<" one "<<z<<" pair "<<x<<","<<y<<"\n";}
  }
  set<Edge> incompatible;
  for(int z:kept)for(int w:kept)if(z<=w){
   int bad=0;
   for(int e:{0,1}){
    Graph g(11,p,z,w,e);if(!g.valid()){bad++;continue;}
    auto [x,y]=obstruction(g);
    if(x<0)k2++;
    else{bad++;b2++;cout<<p.name<<" two "<<z<<","<<w<<","<<e<<" pair "<<x<<","<<y<<"\n";}
   }
   if(bad==2)incompatible.insert({z,w});
  }
  Graph g(9,p);array<int,6> d;for(int i=0;i<6;i++)d[i]=g.cap[i+3];
  int lower=cover(d,kept,incompatible,100);
  assert(b1==expected1[pi]&&int(kept.size())==keep1[pi]);
  assert(b2==expected2[pi]&&k2==keep2[pi]);
  assert(lower==mins[pi]);
  cout<<"SUMMARY "<<p.name<<" one "<<kept.size()<<"/"<<b1<<" two "<<k2<<"/"<<b2<<" min_outside "<<lower<<" masks";
  for(int z:kept)cout<<" "<<z;
  cout<<"\n";pi++;
 }
 cout<<"PASS shared-boundary arbitrary-order compressed exclusions\n";
}
