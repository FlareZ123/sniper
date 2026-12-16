#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using V=std::array<int,3>;
using U=uint64_t;
V sub(V a,V b){return {a[0]-b[0],a[1]-b[1],a[2]-b[2]};}
V cr(V a,V b){return {a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]};}
int dot(V a,V b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
int ix(V a){return 16*a[0]+4*a[1]+a[2];}
bool box(V a){return a[0]>=0&&a[0]<4&&a[1]>=0&&a[1]<4&&a[2]>=0&&a[2]<4;}
int pc(U x){return __builtin_popcountll(x);}
struct State{V a,b,d;U mask;bool before,after;};
int main(){
 std::vector<V> grid;for(int p=0;p<64;p++)grid.push_back({p/16,p/4%4,p%4});
 std::vector<State> states;
 for(int p=0;p<64;p++)for(int q=0;q<64;q++)if(p!=q){
  V a=grid[p],b=grid[q],d=sub(b,a);
  int n=std::gcd(std::gcd(std::abs(d[0]),std::abs(d[1])),std::abs(d[2]));
  for(int&x:d)x/=n;
  U mask=0;for(int t=0;t<=n;t++){V x={a[0]+t*d[0],a[1]+t*d[1],a[2]+t*d[2]};assert(box(x));mask|=U(1)<<ix(x);}
  V before={a[0]-d[0],a[1]-d[1],a[2]-d[2]};
  V after={b[0]+d[0],b[1]+d[1],b[2]+d[2]};
  states.push_back({a,b,d,mask,box(before),box(after)});
 }
 assert(states.size()==4032);
 long long arcs=0;
 for(const auto&a:states)for(const auto&b:states){
  if(pc(a.mask&~b.mask)<2||pc(b.mask&~a.mask)<2)continue;
  V c=cr(a.d,b.d);if(c==V{0,0,0})continue;
  V w=sub(b.a,a.b);if(dot(w,c)!=0)continue;
  int k=0;while(c[k]==0)k++;
  int alpha=cr(w,b.d)[k],beta=cr(a.d,w)[k],den=c[k];
  if(den<0){den=-den;alpha=-alpha;beta=-beta;}
  if(alpha<0||beta<0||(a.after&&alpha>=den)||(b.before&&beta>=den))continue;
  ++arcs;
 }
 std::cout<<"states="<<states.size()<<" admissible_directed_transitions="<<arcs<<"\n";
 assert(arcs==54624);
 std::cout<<"PASS: independent exact reconstruction of all local geometric transition predicates\n";
}
