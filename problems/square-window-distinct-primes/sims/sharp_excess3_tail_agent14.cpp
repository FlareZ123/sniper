// Exact GMP bridge and tail base. No floating point arithmetic.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
constexpr unsigned BASE=131072, START=90000;
mpz_class powz(mpz_class x,unsigned n){mpz_class y;mpz_pow_ui(y.get_mpz_t(),x.get_mpz_t(),n);return y;}
vector<unsigned> first_primes(unsigned n){unsigned bound=2*n;for(;;bound*=2){vector<unsigned char> p(bound+1,1);p[0]=p[1]=0;for(unsigned i=2;i*i<=bound;++i)if(p[i])for(unsigned j=i*i;j<=bound;j+=i)p[j]=0;vector<unsigned> ps;for(unsigned i=2;i<=bound;++i)if(p[i])ps.push_back(i);if(ps.size()>=n){ps.resize(n);return ps;}}}
int main(){auto ps=first_primes(BASE+3);mpz_class P=30,f=1;unsigned prev=0,blocks=0;
 // Check all rational inequalities used by the infinite analytic tail.
 assert(powz(30,12)*powz(100,5)<powz(11,12)*powz(1173,5));
 mpq_class y(9,19);mpq_class ln_lower=2*(y+y*y*y/3+y*y*y*y*y/5);assert(ln_lower>mpq_class(101624,100000));
 assert(mpq_class(1263,100)*mpq_class(121,900)*mpq_class(361,210)*mpq_class(5,14)>1);
 for(unsigned a=START;a<=BASE;){for(unsigned k=prev+1;k<=a;++k){P*=ps[k+2];f*=k;}prev=a;
  mpz_class lhs=P*f*powz(361,a),rhs=powz(mpz_class(210)*a*a,a);
  if(a==BASE){assert(lhs*powz(5,a)>rhs*powz(14,a));break;}
  unsigned b=min(BASE-1,a+max(1U,a/16));while(true){mpz_class Q=1;for(unsigned p:ps){if(p>b)break;Q*=p;}if(lhs>Q*rhs)break;assert(b>a);b=a+(b-a)/2;}
  ++blocks;cout<<"bridge "<<a<<".."<<b<<" PASS\n";a=b+1;
 }
 cout<<"PASS "<<blocks<<" exact bridge blocks; tail base "<<BASE<<"\n";
}
