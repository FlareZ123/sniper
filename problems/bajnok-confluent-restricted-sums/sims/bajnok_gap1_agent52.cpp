// Exhaustive normalized three-restricted-sumset inverse census, gap exactly one.
// This is an ordinary exact integer computation, not a Lean formalization.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using U = std::uint64_t;
int p, m;
std::uint64_t nodes;
std::vector<U> solutions;
int pop(U s) { return __builtin_popcountll(s); }
int first(U s) { assert(s); return __builtin_ctzll(s); }
U bit(int a) { return U(1) << a; }
std::vector<int> elements(U s) {
  std::vector<int> r;
  for (; s; s &= s-1) r.push_back(first(s));
  return r;
}
void dfs(U selected, U available, int n) {
  ++nodes;
  assert(pop(selected)==n);
  if(n==m) { solutions.push_back(selected); return; }
  if(n+pop(available)<m) return;
  // Invariant: available comprises larger elements that do not complete
  // a distinct zero-sum triple with any pair in selected.
  while(available) {
    int a=first(available); available &= available-1;
    if(n+1+pop(available)<m) return;
    U bad=0;
    for(U r=selected; r; r &= r-1) {
      int b=first(r), c=(2*p-a-b)%p;
      if(c!=a && c!=b) bad |= bit(c);
    }
    dfs(selected|bit(a), available & ~bad, n+1);
  }
}
U scale(U s, int d) {
  U r=0; for(int a:elements(s)) r |= bit(a*d%p); return r;
}
U canonical(U s) {
  U r=s; for(int d=2;d<p;++d) { U v=scale(s,d); if(v<r) r=v; } return r;
}
U tripleImage(U s) {
  auto a=elements(s); U r=0;
  for(int i=0;i<m;++i) for(int j=i+1;j<m;++j) for(int k=j+1;k<m;++k)
    r |= bit((a[i]+a[j]+a[k])%p);
  return r;
}
int main() {
  struct Expected { int prime; std::uint64_t nodes; int count; int orbits; };
  const Expected expected[] = {
    {11,166,7,2}, {17,1561,10,2}, {23,11027,11,1}, {29,65781,14,1},
    {41,1679659,20,1}, {47,7529956,23,1}, {53,31761077,26,1}, {59,127108496,29,1}
  };
  for(auto e:expected) {
    p=e.prime; assert(p%6==5 && p<64); for(int d=2;d*d<=p;++d) assert(p%d!=0);
    m=(p+7)/3; assert(2<=3 && 3<=m-2 && 3*(m-3)+1==p-1);
    U all=bit(p)-1; solutions.clear(); nodes=0; dfs(0,all,0);
    std::set<U> orbits;
    for(U s:solutions) { assert(pop(s)==m); assert(tripleImage(s)==(all^1)); orbits.insert(canonical(s)); }
    // All normalized APs are dilates of [2t-1,4t], p=6t-1.
    int t=(p+1)/6; U ap=0; for(int a=2*t-1;a<=4*t;++a) ap|=bit(a);
    assert(pop(ap)==m && tripleImage(ap)==(all^1));
    std::set<U> wanted={canonical(ap)};
    if(p==11 || p==17) {
      U qr=0; for(int a=1;a<p;++a) qr|=bit(a*a%p);
      if(p==11) qr|=1; // {0} plus quadratic residues.
      assert(pop(qr)==m && tripleImage(qr)==(all^1));
      assert(canonical(qr)!=canonical(ap)); wanted.insert(canonical(qr));
    }
    assert(nodes==e.nodes && solutions.size()==static_cast<unsigned>(e.count));
    assert(orbits.size()==static_cast<unsigned>(e.orbits) && orbits==wanted);
    std::cout<<"p="<<p<<" m="<<m<<" nodes="<<nodes<<" solutions="<<solutions.size()<<" orbits="<<orbits.size()<<" PASS\n";
    for(U s:orbits) { std::cout<<"  "; for(int a:elements(s)) std::cout<<a<<","; std::cout<<"\n"; }
  }
}
