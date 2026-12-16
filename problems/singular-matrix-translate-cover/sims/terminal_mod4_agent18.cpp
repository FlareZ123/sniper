// Exact critical homogeneous-minor census for the 3x3 and 4x4 squares.
// Build: g++ -O3 -std=c++17 terminal_mod4_agent18.cpp -o mod4 && ./mod4
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U = uint64_t;
struct Minor { unsigned rows, cols; int size; std::vector<U> bits; };
int rank(std::vector<unsigned> a, int n) {
  int t=0;
  for(int j=0;j<n;++j) {
    int i=t; while(i<n && !(a[i]>>j&1)) ++i;
    if(i==n) continue;
    std::swap(a[i],a[t]);
    for(int k=t+1;k<n;++k) if(a[k]>>j&1) a[k]^=a[t];
    ++t;
  }
  return t;
}
struct Census {
  int n,k,N,W;
  std::vector<Minor> a;
  std::vector<int> chosen, rows, cols;
  uint64_t total=0, critical=0;
  explicit Census(int n):n(n),k(2*n-3),N(1<<(n*n)),W((N+63)/64),rows(n),cols(n) {
    for(unsigned R=1;R<(1u<<n);++R) for(unsigned C=1;C<(1u<<n);++C) {
      int s=__builtin_popcount(R); if(s!=__builtin_popcount(C)) continue;
      Minor b{R,C,s,std::vector<U>(W)};
      for(int X=0;X<N;++X) {
        std::vector<unsigned> sub;
        for(int i=0;i<n;++i) if(R>>i&1) {
          unsigned z=0; int t=0;
          for(int j=0;j<n;++j) if(C>>j&1) { z|=((X>>(n*i+j))&1u)<<t; ++t; }
          sub.push_back(z);
        }
        if(rank(sub,s)==s) b.bits[X>>6]|=U(1)<<(X&63);
      }
      a.push_back(std::move(b));
    }
  }
  bool visit(int start,int degree) {
    if((int)chosen.size()==k) {
      ++total;
      if(degree!=n*(n-1)) return true;
      for(int i=0;i<n;++i) if(rows[i]!=n-1 || cols[i]!=n-1) return true;
      ++critical;
      int count=0;
      for(int w=0;w<W;++w) {
        U v=~U(0); for(int j:chosen) v&=a[j].bits[w];
        count+=__builtin_popcountll(v);
      }
      if(count%4) {
        std::cerr<<"FAIL n="<<n<<" count="<<count<<" tuple:";
        for(int j:chosen) std::cerr<<' '<<a[j].rows<<','<<a[j].cols;
        std::cerr<<'\n'; return false;
      }
      return true;
    }
    for(int j=start;j+(k-(int)chosen.size())<=(int)a.size();++j) {
      auto &b=a[j]; chosen.push_back(j);
      for(int i=0;i<n;++i) { rows[i]+=(b.rows>>i)&1; cols[i]+=(b.cols>>i)&1; }
      if(!visit(j+1,degree+b.size)) return false;
      for(int i=0;i<n;++i) { rows[i]-=(b.rows>>i)&1; cols[i]-=(b.cols>>i)&1; }
      chosen.pop_back();
    }
    return true;
  }
};
int main() {
  for(int n:{3,4}) {
    Census c(n); if(!c.visit(0,0)) return 1;
    uint64_t choose=1;
    for(int j=1;j<=c.k;++j) choose=choose*(c.a.size()-j+1)/j;
    if(c.total!=choose || c.critical==0) return 2;
    std::cout<<"PASS n="<<n<<" minors="<<c.a.size()<<" tuples="<<c.total<<" critical="<<c.critical<<'\n';
  }
}
