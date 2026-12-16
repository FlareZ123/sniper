// Exact enumeration of the low-cost cyclic-kernel profiles in C49^2.
// Input: one row m, amax(49), amax(343), cutoff, 48 sorted nonzero costs.
// All costs are nonnegative integers at scale 10^8, supplied by the Python certificate.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using I = std::int64_t;
int F(int m) { return 1+(m+1)*(m+1)/4; }
int m,amax49,amax343,a,T;
I cutoff;
std::array<I,48> s;
std::array<I,49> prefix;
std::array<int,48> profile;
std::uint64_t examined;

bool contradiction(int len) {
  std::array<int,7> bp{};
  for(int i=0;i<len;++i) for(int l=0;l<profile[i];++l) ++bp[l];
  int q=1,g=0;
  for(int x:bp) q+=F(x)-1;
  auto test=[&](int k) {
    int h=std::min({49,F(a)+g,7*std::min(7,1+std::max(0,a-3)+g)});
    int z=std::min({49,q,7*(std::max(0,m-amax343-5-2*k)+1)});
    return h*z>=T;
  };
  if(test(0)) return true;
  for(int i=0;i<len && profile[i]>=2;++i) {
    int x=profile[i]; g+=x-1;
    for(int l : {x-2,x-1}) {q-=F(bp[l])-F(bp[l]-1); --bp[l];}
    if(test(i+1)) return true;
  }
  return false;
}
void rec(int rem,int cap,int idx,I cost) {
  if(rem==0) {
    ++examined;
    if(!contradiction(idx)) {
      std::cerr<<"SURVIVOR m="<<m<<" a="<<a<<" cost="<<cost<<" profile=";
      for(int i=0;i<idx;++i) std::cerr<<profile[i]<<',';
      std::cerr<<'\n'; std::exit(1);
    }
    return;
  }
  if(idx==48 || cap==0 || rem>cap*(48-idx)) return;
  int q=rem/cap,x=rem%cap;
  // Relax monotonicity except for the largest remaining occupancy;
  // cheapest filling gives a rigorous lower bound on future cost.
  I lower=cost+cap*(prefix[idx+q]-prefix[idx])+(x?x*s[idx+q]:0);
  if(lower>cutoff) return;
  int min_b=(rem+47-idx)/(48-idx);
  for(int b=std::min(cap,rem);b>=min_b && b>=1;--b) {
    I next=cost+b*s[idx];
    if(next>cutoff) continue;
    profile[idx]=b;
    rec(rem-b,b,idx+1,next);
  }
}
int main() {
  int rows=0;
  std::uint64_t total=0;
  while(std::cin>>m>>amax49>>amax343>>cutoff) {
    assert(m>=69 && m<=97 && amax49>=0 && amax49<=13 && amax343>=0 && cutoff>=0);
    for(I &x:s) {if(!(std::cin>>x)) return 2; assert(x>=0);}
    assert(std::is_sorted(s.begin(),s.end()));
    prefix[0]=0; for(int i=0;i<48;++i)prefix[i+1]=prefix[i]+s[i];
    examined=0;T=std::min(2401,F(m));
    for(a=0;a<=amax49;++a) rec(m-a-5,7,0,5*s[0]);
    std::cout<<m<<' '<<examined<<'\n';
    total+=examined;++rows;
  }
  std::cout<<"PASS "<<rows<<' '<<total<<'\n';
}
