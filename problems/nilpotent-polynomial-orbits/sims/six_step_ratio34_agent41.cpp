// Exact finite search for the A41 ratio-34 cubic obstruction.
// C++17; uint64 arithmetic with unsigned __int128 modular products.
#include <algorithm>
#include <boost/multiprecision/cpp_int.hpp>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <set>
#include <vector>
using U = uint64_t;
using W = unsigned __int128;
using I = __int128;
U mul(U a,U b,U m){return W(a)*b%m;}
U power(U a,U b,U m){U r=1%m; for(;b;b>>=1,a=mul(a,a,m))if(b&1)r=mul(r,a,m);return r;}
// Fast screening only. Every terminal factor is independently certified below.
bool prime(U n){
 if(n<2)return false;
 for(U p:{2,3,5,7,11,13,17,19,23,29,31,37})if(n%p==0)return n==p;
 U d=n-1,s=0;while(!(d&1))d>>=1,++s;
 for(U a:{2ULL,325ULL,9375ULL,28178ULL,450775ULL,9780504ULL,1795265022ULL}){
  if(a%n==0)continue;
  U x=power(a%n,d,n);if(x==1||x==n-1)continue;
  bool ok=false; for(U j=1;j<s;j++){x=mul(x,x,n);if(x==n-1){ok=true;break;}}
  if(!ok)return false;
 }
 return true;
}
std::mt19937_64 rng(20261208);
U factor(U n){
 for(U p:{2,3,5,7,11,13,17,19,23,29,31,37})if(n%p==0)return p;
 for(;;){U c=rng()%(n-1)+1,x=rng()%(n-2)+2,y=x,d=1;
  auto f=[&](U z){return U((W(mul(z,z,n))+c)%n);};
  for(U i=0;i<2000000 && d==1;i++){x=f(x);y=f(f(y));d=std::gcd(x>y?x-y:y-x,n);}
  if(d>1&&d<n)return d;
 }
}
std::set<U> certified{2};
void certify(U n);
void split(U n,std::map<U,int>& f){
 if(n==1)return;
 if(prime(n)){certify(n);++f[n];return;}
 U d=factor(n);assert(d>1&&d<n&&n%d==0);split(d,f);split(n/d,f);
}
// Lucas certificates: complete recursively certified factorization of n-1.
// A witness for each q forces every prime divisor l of n to have q^e | l-1,
// for the full power q^e || n-1. Thus n-1 | l-1, proving n prime.
void certify(U n){
 if(certified.count(n))return;
 assert(n>2);
 std::map<U,int> f;split(n-1,f);
 W product=1;for(auto [q,e]:f)for(int j=0;j<e;j++)product*=q;
 assert(product==n-1);
 for(auto [q,e]:f){
  bool ok=false;
  for(U a=2;a<n;++a){
   U x=power(a,(n-1)/q,n);
   if(power(a,n-1,n)==1 && std::gcd((x+n-1)%n,n)==1){ok=true;break;}
  }
  assert(ok);
 }
 certified.insert(n);
}
U norm(I n,U m){I r=n%m;return U(r<0?r+m:r);}
U orbit(U A,U b,U m){I c=(A-3)/2; auto P=[&](U x){U x1=norm(I(x)-1,m),x2=norm(I(x)+1,m);return norm(1-2*I(x)+I(mul(mul(x,x1,m),U(c)%m,m))-I(mul(mul(mul(x,x1,m),x2,m),b%m,m)),m);};return P(P(P(A%m)));}
int main(){
 constexpr U N=1ULL<<29,B=70109;constexpr int t=34;
 U examined=0,derivpass=0,sizepass=0,adics=0,hits=0;
 using boost::multiprecision::cpp_int;
 for(U b=2;b<B;b++){
  U H=32*b*b*b-78*b+43;
  std::map<U,int> f;split(H,f);W prod=1;
  for(auto [p,e]:f)for(int j=0;j<e;j++)prod*=p;
  assert(prod==H);
  for(auto [p,e]:f){U A=1;for(int j=0;j<e;j++){
   if(A>(N-1)/p)break;
   A*=p;
   if(A<17||A%8!=1)continue;
   ++examined;
   I hm=4*(8*I(b)*b*b+20*I(b)*b+8*I(b)-6-t);
   I hp=4*(8*I(b)*b*b-52*I(b)*b+114*I(b)-85+t);
   if(hm%(A-1)||hp%(A+1))continue;
   ++derivpass;
   if (256*boost::multiprecision::pow(cpp_int(b),13)>=19683*boost::multiprecision::pow(cpp_int(A),7))continue;
   ++sizepass;
   U m=A*A;
   assert(orbit(A,b,m)==0); // redundant with A|H, retained for audit
   auto P=[&](cpp_int x)->cpp_int{return 1-2*x+((A-3)/2)*x*(x-1)-b*x*(x-1)*(x+1);};
   cpp_int F=P(P(P(cpp_int(A))));
   assert(F%m==0);
   if (F%(cpp_int(A)*m)==0)++adics;
   if(F==-boost::multiprecision::pow(cpp_int(A),t)){++hits;std::cout<<"hit "<<A<<" "<<b<<"\n";}

  }}
 }
 std::cout<<"b=2.."<<B-1<<", prime-power pairs="<<examined<<", derivative pairs="<<derivpass<<", size-pass pairs="<<sizepass<<", A^3 pairs="<<adics<<", hits="<<hits<<", certified primes="<<certified.size()<<"\n";
 assert(hits==0);
}
