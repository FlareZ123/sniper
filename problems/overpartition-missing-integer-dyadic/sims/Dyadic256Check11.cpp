#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
// Independent literal truncated product, and divisor-count coefficient test.
int main(int argc, char** argv) {
 unsigned maxn=argc>1?stoul(argv[1]):14;
 if(maxn<4||maxn>17)return 2;
 unsigned N=1u<<maxn;
 vector<unsigned> d(N+1); vector<int64_t> s(N+1),s2(N+1);
 for(unsigned a=1;a<=N;++a)for(unsigned m=a;m<=N;m+=a){++d[m];s[m]+=a;s2[m]+=int64_t(a)*a;}
 vector<uint8_t> product(N+1); product[0]=1;
 for(unsigned j=1;j<=N;++j){
  for(unsigned m=N;m>=j;--m)product[m]=product[m]+3*product[m-j];
  for(unsigned m=j;m<=N;++m)product[m]=product[m]-product[m-j];
 }
 vector<int64_t> S(maxn+1),W(maxn+1),C(maxn+1),D(maxn+1),L(maxn+1),Ds(maxn+1);
 for(unsigned n=2;n<=maxn;++n){
  unsigned x=1u<<n;
  for(unsigned a=1;a<x/2;a+=2)S[n]+=int64_t(d[a])*d[x-a];
  for(unsigned u=3;u*u<x;u+=4)D[n]+=d[x-u*u];
  assert(S[n]%4==2&&D[n]%2==0);
  W[n]=S[n]+(n>=4?W[n-2]:0); Ds[n]=D[n]+(n>=4?Ds[n-2]:0);
  for(unsigned j=2;j<=n;++j)L[n]+=(n-j+1)*S[j];
 }
 for(unsigned n=4;n<=maxn;++n){
  unsigned x=1u<<n; int64_t k=0,ell=0,Y=0,H=0,b2=0;
  for(unsigned a=1;a<x;++a){ H+=int64_t(d[a])*s[x-a];b2+=int64_t(d[a])*d[x-a]; }
  for(unsigned u=1;u*u<x;++u){
   unsigned m=x-u*u; C[n]+=(u%2?-1:1)*int64_t(d[m]);Y+=(u%2?-1:1)*s[m];
   for(unsigned a=1;2*a<m;++a)ell^=((d[a]/2)&1)*((d[m-a]/2)&1);
   if(u%2)for(unsigned v=1;v*v<m;++v)k^=(d[m-v*v]/2)&1;
  }
  int64_t e=(n%2==0),o=1-e,h=(n+1)/4,z=(Ds[n]/2+k+ell)&1,r=(n-1)/2;
  auto mod=[](int64_t v,int64_t p){return (v%p+p)%p;};
  assert(mod(H+5*n+L[n]+2*Ds[n],8)==0);
  assert(mod(b2-n*n-2*W[n]-16*h,32)==0);
  assert(mod(Y-12*e-7*o,16)==0);
  int64_t ans=152*C[n]+80*W[n]+32*L[n]+40*int64_t(n)*n+172*n+212+66*e+80*o+128*h+192*o*r*r+128*z;
  cout<<n<<" product="<<unsigned(product[x])<<" formula="<<mod(ans,256)<<" z="<<z<<"\n";
  assert(mod(ans,256)==product[x]);
 }
}
