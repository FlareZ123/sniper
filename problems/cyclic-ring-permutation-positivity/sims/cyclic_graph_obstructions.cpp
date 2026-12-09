// Exact full-function graph obstruction certificates for Cooper–Hyatt Q2.
// Build: g++ -O3 -std=c++17 cyclic_graph_obstructions.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using U = std::uint32_t;
int n;
std::vector<std::vector<U>> bad;
std::vector<int> f, assigned;
std::uint64_t nodes;
int mod(int a) { a %= n; return a < 0 ? a+n : a; }
bool visit(const std::vector<U>& masks) {
  ++nodes;
  if ((int)assigned.size()==n) return true;
  int x=-1,kbest=n+1;
  for(int i=0;i<n;++i) if(f[i]<0) {
    int k=__builtin_popcount(masks[i]);
    if(k<kbest) {x=i;kbest=k;}
  }
  if(kbest==0) return false;
  U choices=masks[x], all=(U(1)<<n)-1;
  while(choices) {
    int y=__builtin_ctz(choices);
    choices &= choices-1;
    auto next=masks;
    bool ok=true;
    for(int z=0;z<n;++z) if(f[z]<0&&z!=x) {
      U allowed=next[z];
      for(int a:assigned) {
        // bad[d][r] = {delta : d*delta = r mod n}
        U forbidden=bad[mod(x-a)][mod((z-a)*(y-f[a]))];
        // rotate delta to w=delta+f[a] modulo n
        int v=f[a];
        forbidden=((forbidden<<v)|(forbidden>>(n-v)))&all;
        allowed &= ~forbidden;
        if(!allowed) break;
      }
      if(!allowed) {ok=false;break;}
      next[z]=allowed;
    }
    if(!ok) continue;
    f[x]=y;assigned.push_back(x);
    if(visit(next)) return true;
    assigned.pop_back();f[x]=-1;
  }
  return false;
}
bool exhaustive(int N) {
  n=N; assert(n>=3&&n<32);
  bad.assign(n,std::vector<U>(n,0));
  for(int d=0;d<n;++d) for(int w=0;w<n;++w)
    bad[d][mod(d*w)] |= U(1)<<w;
  f.assign(n,-1); f[0]=f[1]=0; assigned={0,1};
  std::vector<U> masks(n,((U(1)<<n)-1)&~U(1));
  nodes=0;
  bool sat=visit(masks);
  std::cout<<"n="<<n<<" normalized full graphs: "<<(sat?"SAT":"UNSAT")
           <<", search nodes="<<nodes<<"\n";
  if(sat) {
    for(int i=0;i<n;++i) for(int j=i+1;j<n;++j) for(int k=j+1;k<n;++k)
      if(mod((j-i)*(f[k]-f[i])-(k-i)*(f[j]-f[i]))==0)
        throw std::runtime_error("invalid SAT witness");
  }
  return sat;
}
void witness(std::vector<int> p) {
  n=(int)p.size();
  auto a=p;std::sort(a.begin(),a.end());
  for(int i=0;i<n;++i) if(a[i]!=i) throw std::runtime_error("not a permutation");
  for(int i=0;i<n;++i) for(int j=i+1;j<n;++j) for(int k=j+1;k<n;++k)
    if(mod((j-i)*(p[k]-p[i])-(k-i)*(p[j]-p[i]))==0)
      throw std::runtime_error("witness has a determinant-zero triple");
  std::cout<<"n="<<n<<" explicit zero-triple permutation: PASS\n";
}
int main() {
  for(int n:{9,10,14,16,24}) if(exhaustive(n)) return 1;
  witness({0,1,3,2});
  witness({0,1,3,2,5,4});
  witness({0,1,3,7,5,4,2,6});
  witness({0,1,3,9,11,6,5,10,2,4,8,7});
  std::cout<<"ALL FIVE OBSTRUCTIONS AND FOUR WITNESSES PASS\n";
}
