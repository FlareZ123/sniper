// Exact bounded-layer residual check. GMP integer additions/multiplications only.
// For each n, add the new factors (1+x^(n/2^j)) when 2^j divides n.
// For n<640 check all k<=degree/2, by reciprocity; thereafter only
// k<=1600*s, with degree >=2*1600*s. Coefficients through 1600*s+1
// stabilize once floor(n/2^(s-1)) >=1600*s+1.
#include <gmpxx.h>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N0=640;
int main(int argc,char**argv){
  if(argc!=2)return 2;
  const int s=atoi(argv[1]);
  if(s<4||s>6)return 2;
  const int K=1600*s, cap=K+1, end=(1<<(s-1))*cap;
  vector<mpz_class> c(1,mpz_class(1));
  uint64_t degree=0, factors=0, checked=0, additions=0, skipped=0, zeros=0;
  mpz_class lhs,rhs;
  for(int n=1;n<=end;n++){
    if(n==N0){
      if(degree/2 < (uint64_t)K || c.size()<=size_t(cap)) return 3;
      c.resize(cap+1);
    }
    int first=cap+2;
    for(int h=0;h<s;h++){
      int div=1<<h;
      if(n%div)continue;
      int w=n/div;
      degree+=w;
      if(n>=N0&&w>cap)continue;
      factors++;
      first=min(first,w);
      size_t old=c.size()-1;
      size_t hi=(n<N0)?old+w:min(old+size_t(w),size_t(cap));
      c.resize(hi+1);
      for(size_t j=hi+1;j-->size_t(w);){
        mpz_add(c[j].get_mpz_t(),c[j].get_mpz_t(),c[j-w].get_mpz_t());
        additions++;
      }
    }
    if(n<(1<<(s-1)))continue;
    int hi=(n<N0)?int(degree/2):K;
    int lo=(n==(1<<(s-1)))?1:max(1,first-1);
    if(hi>=int(c.size())-1)return 4;
    if(lo>hi){skipped++;continue;}
    for(int k=lo;k<=hi;k++){
      if(c[k-1]<=0||c[k]<=0||c[k+1]<=0)return 5;
      mpz_mul(lhs.get_mpz_t(),c[k].get_mpz_t(),c[k].get_mpz_t());
      mpz_mul(rhs.get_mpz_t(),c[k-1].get_mpz_t(),c[k+1].get_mpz_t());
      int sign=mpz_cmp(lhs.get_mpz_t(),rhs.get_mpz_t());
      if(sign<0){
        cerr<<"FAIL s="<<s<<" n="<<n<<" k="<<k<<" values "<<c[k-1]<<" "<<c[k]<<" "<<c[k+1]<<"\n";return 1;
      }
      zeros+=sign==0;checked++;
    }
    if(n==N0-1||n%10000==0||n==end)
      cout<<"checkpoint s="<<s<<" n="<<n<<" checked="<<checked<<" additions="<<additions<<" equal="<<zeros<<"\n"<<flush;
  }
  cout<<"PASS s="<<s<<" end="<<end<<" factors="<<factors<<" additions="<<additions<<" inequalities="<<checked<<" equal="<<zeros<<" skipped="<<skipped<<"\n";
}
