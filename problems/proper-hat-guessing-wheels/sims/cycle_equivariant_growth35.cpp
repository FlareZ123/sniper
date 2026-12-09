// Exact finite-state growth certificate for translation-equivariant
// five-color proper hat-guessing rules on cycles. No solver required.
// g++ -O3 -std=c++17 cycle_equivariant_growth35.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using Rule = std::array<int,4>;
constexpr int N=1<<20;
std::vector<Rule> rules;
int rotate5[4][32];

// A rule chooses one forbidden incoming difference g(s) for each
// neighbor-color difference s, excluding 0 and s.
void gen(std::array<int,5>& g,int s) {
  if(s==5) {
    Rule r{};
    for(int e=1;e<=4;e++) for(int d=1;d<=4;d++)
      if(d!=g[(d+e)%5]) r[e-1]|=1<<(d-1);
    rules.push_back(r); return;
  }
  for(int d=1;d<=4;d++) if(d!=s) {g[s]=d;gen(g,s+1);}
}

// State: four 5-bit masks of reachable sums, indexed by last
// nonzero difference. Each allowed transition adds the outgoing e.
int step(int id,const Rule& r) {
  int x[4]; for(int d=0;d<4;d++) x[d]=(id>>(5*d))&31;
  int z=0;
  for(int e=0;e<4;e++) {
    int s=0;for(int d=0;d<4;d++) if(r[e]>>d&1) s|=x[d];
    z|=rotate5[e][s]<<(5*e);
  }
  return z;
}

// Preserve inclusion-minimal images. Transitions are monotone,
// so each discarded state contains a retained state.
std::vector<int> advance(const std::vector<int>& curr) {
  std::vector<uint8_t> seen(N),below(N);
  for(int id:curr) for(const Rule& r:rules) seen[step(id,r)]=1;
  below=seen;
  for(int b=0;b<20;b++) for(int x=0;x<N;x++)
    if(x>>b&1) below[x]|=below[x^(1<<b)];
  std::vector<int> next;
  for(int id=0;id<N;id++) if(seen[id]) {
    bool minimal=true;
    for(int b=0;b<20;b++) if((id>>b&1)&&below[id^(1<<b)]) {
      minimal=false; break;
    }
    if(minimal) next.push_back(id);
  }
  return next;
}

int main() {
  std::array<int,5> g{};gen(g,0);assert(rules.size()==324);
  for(int e=0;e<4;e++) for(int s=0;s<32;s++)
    rotate5[e][s]=((s<<(e+1))|(s>>(4-e)))&31;
  std::vector<int> curr;
  for(int miss=0;miss<4;miss++) {
    int id=0;for(int d=0;d<4;d++) if(d!=miss)
      id|=(1<<(d+1))<<(5*d);
    curr.push_back(id);
  }
  const int expected[]={4,288,1040,338,180,60};
  for(int k=0;k<6;k++) {
    assert(curr.size()==static_cast<size_t>(expected[k]));
    std::printf("steps %d: %zu minimal states\n",k+1,curr.size());
    // Five transitions already cover every residue on any three columns.
    if(k>=4) for(int id:curr) for(int skip=0;skip<4;skip++) {
      int un=0;for(int d=0;d<4;d++) if(d!=skip) un|=(id>>(5*d))&31;
      assert(un==31);
    }
    if(k<5) curr=advance(curr);
  }
  std::vector<int> pattern;
  for(int a=0;a<4;a++) for(int b=a+1;b<4;b++)
    for(int c=0;c<4;c++) if(c!=a&&c!=b)
      for(int s=0;s<5;s++)
        pattern.push_back((31<<(5*a))|(31<<(5*b))|((1<<s)<<(5*c)));
  std::sort(pattern.begin(),pattern.end());
  std::sort(curr.begin(),curr.end());
  assert(curr==pattern);
  // Stability is also proved analytically in the manuscript.
  assert(advance(curr)==curr);
  std::puts("PASS: five-step union-of-three and six-step stable growth");
}
