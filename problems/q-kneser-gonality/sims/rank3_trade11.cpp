// Exhaustive F_3 search for six regular matched pairs with >=5 missing arcs.
// Build: g++ -O3 -std=c++17 rank3_trade11.cpp -o rank3_trade11
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using V = array<int,2>;
using M = array<int,4>; // row-major
int r(int x) { return (x%3+3)%3; }
V vec(int x) { return {x/3,x%3}; }
M mat(int x) { return {x/27,x/9%3,x/3%3,x%3}; }
int code(V x) { return 3*x[0]+x[1]; }
int code(M x) { return 27*x[0]+9*x[1]+3*x[2]+x[3]; }
V sub(V a,V b) { return {r(a[0]-b[0]),r(a[1]-b[1])}; }
M sub(M a,M b) { for(int i=0;i<4;i++) a[i]=r(a[i]-b[i]); return a; }
M add(M a,M b) { for(int i=0;i<4;i++) a[i]=r(a[i]+b[i]); return a; }
M outer(V a,V b) { return {r(a[0]*b[0]),r(a[0]*b[1]),r(a[1]*b[0]),r(a[1]*b[1])}; }
int det(M a) { return r(a[0]*a[3]-a[1]*a[2]); }
int rk(M a) { return det(a)?2:code(a)?1:0; }
V col(M a,V x) { return {r(a[0]*x[0]+a[1]*x[1]),r(a[2]*x[0]+a[3]*x[1])}; }
V row(V x,M a) { return {r(x[0]*a[0]+x[1]*a[2]),r(x[0]*a[1]+x[1]*a[3])}; }
V scale(V a,int x) { return {r(x*a[0]),r(x*a[1])}; }
M mul(M a,M b) { V x=col(a,{b[0],b[2]}),y=col(a,{b[1],b[3]}); return {x[0],y[0],x[1],y[1]}; }
M inv(M a) { int d=det(a); assert(d); return {r(d*a[3]),r(-d*a[1]),r(-d*a[2]),r(d*a[0])}; }
// Difference between A-type graphs (also works for B-type graphs).
bool disjoint(V u,V f,M F) {
  if(!code(u)||!code(f)) return false;
  V w=col(F,{f[1],r(-f[0])});
  return r(u[0]*w[1]-u[1]*w[0])!=0;
}
struct C { V u,v,f,g; M F,G; };
vector<C> groups[9];
int label(C a) { return ((code(a.v)*9+code(a.f))*9+code(a.g))*81+code(a.F); }
M mate(C a) { return sub(add(a.F,outer(a.u,a.g)),outer(a.v,a.f)); }
// -1: prohibited; bits 1 and 2: missing arrows i->j and j->i.
int relation(const C& a,const C& b) {
  if(!disjoint(sub(a.u,b.u),sub(a.f,b.f),sub(a.F,b.F))) return -1;
  if(!disjoint(sub(a.v,b.v),sub(a.g,b.g),sub(a.G,b.G))) return -1;
  int x=rk(sub(add(sub(a.F,b.G),outer(a.u,b.g)),outer(b.v,a.f)));
  int y=rk(sub(add(sub(b.F,a.G),outer(b.u,a.g)),outer(a.v,b.f)));
  return !x||!y ? -1 : (x==2)+2*(y==2);
}
struct Choice { int group,index,out,in; };
using Available=array<vector<int>,9>;
array<uint64_t,7> nodes{};
uint64_t leaves=0;
int maximum=-1;
// Test all existing pairs against a new candidate. Copying is deliberate:
// each branch has its own in/out degrees, each bounded by one.
bool extend(vector<Choice>& p,int g,int i) {
  Choice b{g,i,0,0};
  for(auto& a:p) {
    int s=relation(groups[a.group][a.index],groups[g][i]);
    if(s<0) return false;
    int x=s&1,y=(s>>1)&1;
    a.out+=x; a.in+=y; b.in+=x; b.out+=y;
    if(a.out>1||a.in>1||b.out>1||b.in>1) return false;
  }
  p.push_back(b); return true;
}
void search(const vector<Choice>& p,const Available& available,int mask) {
  int d=p.size(); ++nodes[d];
  if(d==6) {
    ++leaves; int m=0; for(auto a:p) m+=a.out;
    if(m>maximum) maximum=m;
    return;
  }
  if(d+__builtin_popcount((unsigned)mask)<6) return;
  // The next group is fixed by the current list sizes; include or omit it.
  int g=0;
  for(int h=1;h<=8;h++) if(mask>>h&1)
    if(!g||available[h].size()<available[g].size()) g=h;
  assert(g); int rest=mask&~(1<<g);
  for(int i:available[g]) {
    auto q=p; if(!extend(q,g,i)) continue;
    Available a;
    for(int h=1;h<=8;h++) if(rest>>h&1)
      for(int j:available[h]) { auto test=q; if(extend(test,h,j)) a[h].push_back(j); }
    search(q,a,rest);
  }
  if(d+__builtin_popcount((unsigned)rest)>=6) search(p,available,rest);
}
int main() {
  for(int u=1;u<=8;u++) for(int v=1;v<=8;v++)
    for(int f=1;f<=8;f++) for(int g=1;g<=8;g++)
      for(int F=1;F<81;F++) {
        C a{vec(u),vec(v),vec(f),vec(g),mat(F),{}};
        if(rk(a.F)!=1||!disjoint(a.u,a.f,a.F)) continue;
        a.G=mate(a);
        if(rk(a.G)==1&&disjoint(a.v,a.g,a.G)) groups[u].push_back(a);
      }
  for(int g=1;g<=8;g++) { cout<<"group "<<g<<": "<<groups[g].size()<<"\n"; assert(groups[g].size()==2016); }
  // GL(P) acts transitively on the nonzero u, so any six-pair witness
  // can be transformed to contain a member of group 1. Enumerate the
  // four stabilizer orbits of that group, rather than all 2016 roots.
  vector<M> gl;
  for(int a=0;a<81;a++) if(det(mat(a))) gl.push_back(mat(a));
  assert(gl.size()==48);
  map<int,int> ids;
  for(int i=0;i<2016;i++) assert(ids.emplace(label(groups[1][i]),i).second);
  vector<bool> seen(2016);
  int orbits=0,covered=0;
  for(int i=0;i<2016;i++) if(!seen[i]) {
    C a=groups[1][i]; int size=0;
    for(M P:gl) for(M Z:gl) for(int alpha=1;alpha<=2;alpha++) for(int beta=1;beta<=2;beta++) {
      if(scale(col(P,a.u),beta)!=a.u) continue;
      M iz=inv(Z);
      C b{a.u,scale(col(P,a.v),alpha),scale(row(a.f,iz),alpha),scale(row(a.g,iz),beta),mul(mul(P,a.F),iz),{}};
      int j=ids.at(label(b));
      if(!seen[j]) { seen[j]=true; ++size; ++covered; }
    }
    ++orbits; cout<<"orbit "<<orbits<<": representative "<<i<<", size "<<size<<"\n";
    vector<Choice> p{{1,i,0,0}}; Available av;
    for(int g=2;g<=8;g++) for(int j=0;j<2016;j++) {
      auto test=p; if(extend(test,g,j)) av[g].push_back(j);
    }
    search(p,av,508); // bits 2 through 8
  }
  cout<<"orbits "<<orbits<<", covered "<<covered<<"\n";
  cout<<"nodes"; for(auto n:nodes) cout<<" "<<n; cout<<"\n";
  cout<<"six-pair leaves "<<leaves<<", maximum missing arcs "<<maximum<<"\n";
  assert(covered==2016 && maximum<5);
}
