// Exact finite residual check for a degree-two complement vertex with
// nonadjacent complement neighbors. All arithmetic is integer.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
using I = __int128_t;
int main() {
  std::int64_t raw=0, mean_range=0, reciprocal_q=0, integer_q=0, mean_ok=0, all=0;
  for (std::int64_t k=2;k<500;++k) {
    for (std::int64_t m=1;m<=k/2;++m) {
      std::int64_t n=k-m, P=m*n+k;
      for (std::int64_t p=2;p<=k;++p) {
        ++raw;
        std::int64_t Dp=(m+1)*p-1;
        std::int64_t Mn=(m+1)*Dp*P, Md=m*(m*P+Dp);
        auto g=std::gcd(Mn,Md); Mn/=g; Md/=g;
        if (I(4)*Mn<I(3*k+6)*Md || I(Mn)>I(k+1)*Md) continue;
        ++mean_range;
        I denom=I(n+1)*P*Md-I(n)*Mn;
        I numer=I(n)*n*Mn*P;
        if (denom<=0 || numer%denom!=0) continue;
        ++reciprocal_q;
        I Dq=numer/denom;
        if ((Dq+1)%(n+1)!=0) continue;
        I q=(Dq+1)/(n+1);
        if (q<2 || q>k) continue;
        ++integer_q;
        if (I(k+3)*Mn!=I(Md)*(3*k+5+m*p+n*q)) continue;
        ++mean_ok;
        I A=I(k)*p-1,B=I(k)*q-1;
        if ((I(m)*B+n*A)*(k-1)*Mn != I(k)*Md*A*B) continue;
        ++all;
        assert(k==2 && m==1 && n==1 && p==2 && q==2 && Mn==3 && Md==1);
        std::cerr << "SURVIVOR k=" << k << " m=" << m << " n=" << n << " p=" << p << " q=" << (long long)q << " M=" << Mn << "/" << Md << '\n';
      }
    }
  }
  std::cout << "raw=" << raw << " mean_range=" << mean_range << " reciprocal_q=" << reciprocal_q << " integer_q=" << integer_q << " mean_ok=" << mean_ok << " all=" << all << '\n';
  assert(all==1);
}
