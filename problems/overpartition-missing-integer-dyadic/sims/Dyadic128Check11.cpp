#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
// Independent, literal truncated product of (1+3q^j)/(1+q^j).
// Separately calculate the theorem's C_n and W_n from positive divisor counts.
int main(int argc, char** argv) {
  unsigned maxn = argc>1 ? stoul(argv[1]) : 14;
  if(maxn<3 || maxn>17) return 2;
  unsigned N=1u<<maxn;
  vector<unsigned> d(N+1);
  for(unsigned a=1; a<=N; ++a) for(unsigned m=a; m<=N; m+=a) ++d[m];
  vector<uint8_t> product(N+1); product[0]=1;
  for(unsigned j=1; j<=N; ++j) {
    for(unsigned m=N; m>=j; --m) product[m]=(product[m]+3*product[m-j])&127u;
    for(unsigned m=j; m<=N; ++m) product[m]=(product[m]+128u-product[m-j])&127u;
  }
  vector<int64_t> S(maxn+1), W(maxn+1), C(maxn+1);
  for(unsigned j=2; j<=maxn; ++j) {
    unsigned x=1u<<(j-1);
    // S_{2j-2} = sum_{a odd < x} d(a)d(2x-a).
    for(unsigned a=1; a<x; a+=2) S[j]+=int64_t(d[a])*d[2*x-a];
    assert(S[j]%4==2);
    W[j]=S[j]+(j>=4?W[j-2]:0);
  }
  for(unsigned n=3; n<=maxn; ++n) {
    unsigned x=1u<<n;
    for(unsigned u=1; uint64_t(u)*u<x; ++u) C[n]+=(u%2?-1:1)*int64_t(d[x-u*u]);
    int64_t e=(n%2==0), o=1-e;
    int64_t ans=24*C[n]+16*W[n]+72*int64_t(n)*n+12*n+20+2*e+16*(1+int64_t(n-1)*(n-1))*o;
    ans=(ans%128+128)%128;
    cout<<n<<" "<<unsigned(product[x])<<" "<<ans<<" C="<<C[n]<<" W="<<W[n]<<"\n";
    assert(ans==product[x]);
  }
}
