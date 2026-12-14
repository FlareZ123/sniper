// A17: exact finite divisor search for all remaining cyclic class-complement profiles.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
#include <unordered_set>
#include <boost/multiprecision/cpp_int.hpp>
using U=uint64_t; using W=__uint128_t; using Big=boost::multiprecision::uint256_t;
using namespace std;
constexpr U Q=1000000000ULL;
constexpr U SPFMAX=56250000;
vector<uint32_t> spf;
vector<U> primes;
vector<U> cup(7500);
bool auditOnly=false;
unordered_set<U> verifiedLarge;
U trialTests=0;
U ceildiv(W a,W b){return U((a+b-1)/b);}
U rootceil(W a){U r=U(sqrtl((long double)a)); while(W(r)*r<a)++r; while(r>0&&W(r-1)*(r-1)>=a)--r; return r;}
U sqrt_ratio(W n,W d){return rootceil((W(Q)*Q*n+d-1)/d);}
void prep_sine(){
 for(U k=2;k<7500;++k){
  W k2=W(k)*k,k4=k2*k2,k6=k4*k2;
  U sum=0;
  for(U j=1;2*j<=k;++j){W j2=W(j)*j,j4=j2*j2,j6=j4*j2;
   W poly=15*k6-25*j2*k4+12*j4*k2-3*j6;
   // intermediate 15*k6-25*j2*k4 positive since j<=k/2
   U z=ceildiv(W(Q)*750*k6,157*W(j)*poly);
   sum+=(2*j==k?1:2)*z;
  }
  cup[k]=sum;
 }
}
void prep_spf(){
 spf.resize(SPFMAX+1);for(U n=2;n<=SPFMAX;++n){
  if(!spf[n]){spf[n]=n;primes.push_back(n);}
  for(U p:primes){if(p>spf[n]||p*n>SPFMAX)break;spf[p*n]=p;}
 }
}
U modmul(U a,U b,U n){return U(W(a)*b%n);}
U modpow(U a,U e,U n){U t=1;for(;e;e>>=1,a=modmul(a,a,n))if(e&1)t=modmul(t,a,n);return t;}
bool prime(U n){
 if(n<=SPFMAX)return n>=2&&spf[n]==n;
 for(U p:{2ULL,3ULL,5ULL,7ULL,11ULL,13ULL,17ULL,19ULL,23ULL,29ULL,31ULL,37ULL})if(n%p==0)return false;
 U d=n-1,s=0;while(!(d&1))d>>=1,++s;
 // deterministic Miller-Rabin for unsigned 64-bit integers
 for(U a:{2ULL,325ULL,9375ULL,28178ULL,450775ULL,9780504ULL,1795265022ULL}){
  if(a%n==0)continue; U x=modpow(a%n,d,n); if(x==1||x==n-1)continue;
  bool ok=false;for(U i=1;i<s;++i){x=modmul(x,x,n);if(x==n-1){ok=true;break;}}
  if(!ok)return false;
 }
 return true;
}
U rho(U n){
 if(n%2==0)return 2;if(n%3==0)return 3;
 // Deterministic seed/constant schedule. Fallback exact trial division if needed.
 for(U c=1;c<=64;++c){U x=2,y=2,d=1;for(U t=0;t<100000&&d==1;++t){
  x=(modmul(x,x,n)+c)%n;y=(modmul(y,y,n)+c)%n;y=(modmul(y,y,n)+c)%n;
  d=gcd(x>y?x-y:y-x,n);
 }if(d>1&&d<n)return d;}
 for(U p:primes){if(p>n/p)break;if(n%p==0)return p;}
 // All inputs here are < 7500^3, so trial divisors through sqrt(n) were available.
 cerr<<"factor failure "<<n<<"\n";abort();
}
// Exact independent prime verification: MR only accelerates factor discovery.
// A factor above the SPF table is checked against every prime up to its square root.
void verify_prime(U p){
 if(p<=SPFMAX){assert(p>=2&&spf[p]==p);return;}
 if(!verifiedLarge.insert(p).second)return;
 for(U q:primes){if(q>p/q)break;++trialTests;assert(p%q!=0);}
 assert(p<7500ULL*7500*7500); // sqrt(p) lies far below SPFMAX
}
struct Exps {int c=0,f=0,l=0;};
void factor_add(U n,map<U,Exps>& E,int which,int sign=1){
 if(n==1)return;
 if(n<=SPFMAX){while(n>1){U p=spf[n];auto& v=E[p];(which==0?v.c:which==1?v.f:v.l)+=sign;n/=p;}return;}
 // strip tiny factors before Miller-Rabin/Rho
 for(U p:primes){if(p>100)break;while(n%p==0){auto& v=E[p];(which==0?v.c:which==1?v.f:v.l)+=sign;n/=p;}}
 if(n==1)return;
 if(n<=SPFMAX){factor_add(n,E,which,sign);return;}
 if(prime(n)){auto& v=E[n];(which==0?v.c:which==1?v.f:v.l)+=sign;return;}
 U d=rho(n);assert(d>1&&d<n&&n%d==0);factor_add(d,E,which,sign);factor_add(n/d,E,which,sign);
}
int vp(U n,U p){assert(n>0);int a=0;while(n%p==0){n/=p;++a;}return a;}
// all fixed inputs are positive. Exact prime-wise bounds proved in the manuscript.
int cap_exp(U p,Exps z,U X,U b,U X1,U b1,U d0,U e0){
 int c=z.c,f=z.f,l=z.l;assert(c>=0&&f>=0&&l>=0);
 int out=c;  // k<=S -> common gcd(s,e) bound
 if(p!=2&&X1%p&&e0%p){ // S=E=0 possible
  out=max(out,f);
  if(d0%p){ // d unit is required for L0 divisible
   if(b%p)out=max(out,l);
   else if((X-4)%p)out=max(out,min(2*l,l+vp(b,p)));
   else out=max(out,2*l);
  }
 }
 if(p==2&&c){ // S=E>=1, including e-2 pole at S=1
  out=max({out,c+2,f+2});
 }
 if(c&&d0%p&&e0%p){ // k>S with d,e of equal valuation S
  int v=vp(d0+e0,p);
  for(int S=1;S<=c;++S){
   int extra;
   if(S==v)extra=(l<S?l:2*l+(p==2));
   else {int lam=min(S,v);extra=(l<lam?l:2*lam+(p==2));}
   out=max(out,S+extra);
  }
 }
 return out;
}
// Necessary phase and interval-variance inequalities. Fixed-point upper bounds only.
bool phase_ok(U X,U b,U amin){
 U u=X-3,q=b+1,k=X/gcd(X,b),diff=X*u-b*q;
 U th=ceildiv(W(Q)*b*(X-b),W(X)*X)+ceildiv(W(Q)*X,amin);
 U fac=ceildiv(W(Q)*(X-1),2*X)+sqrt_ratio(W(X-1)*diff, W(2)*X*X*b*q);
 if(X&1){ // odd cycle weights all equal, stronger Frobenius bound
  fac=ceildiv(W(Q)*(X-1),2*X)+sqrt_ratio(W(X-1)*diff, W(4)*X*X*b*q);
 }
 U sq=rootceil((W(th)*Q+X-1)/X);
 U rhs=ceildiv(W(th)*fac,Q)+ceildiv(W(sq)*cup[k],Q);
 if(W(rhs)*6*k*k < W(Q)*(k*k-1))return false;
 U f2=Q+2*sqrt_ratio(diff,W(X)*b*q);
 U rhs2=ceildiv(W(th)*f2,Q);
 if(W(rhs2)*4*k*k < W(Q)*(k*k-(k&1)))return false;
 return true;
}
constexpr array<U,9> mods={64,63,55,13,17,19,23,29,31};
constexpr U product_mod(){U v=1;for(U p:mods)v*=p;return v;}
constexpr U MOD=product_mod();
array<U,9> masks;
constexpr array<U,7> mods2={37,41,43,47,53,59,61};
constexpr array<U,7> mods3={67,71,73,79,83,89,97};
constexpr U MOD2=584803025179ULL,MOD3=19657257924641ULL;
array<U,7> masks2;
array<W,7> masks3;
void prep_masks(){
 for(size_t i=0;i<mods.size();++i)for(U x=0;x<mods[i];++x)masks[i]|=1ULL<<(x*x%mods[i]);
 for(size_t i=0;i<mods2.size();++i)for(U x=0;x<mods2[i];++x)masks2[i]|=1ULL<<(x*x%mods2[i]);
 for(size_t i=0;i<mods3.size();++i)for(U x=0;x<mods3[i];++x)masks3[i]|=W(1)<<(x*x%mods3[i]);
}
struct Counts {U pairs=0,crt=0,phase=0,capbig=0,caplow=0,divisors=0,modpass=0,square=0,eroot=0,feasible=0;};
Counts cnt;
Big isqrt_big(Big n){if(n==0)return 0;unsigned len=boost::multiprecision::msb(n)+1;Big x=Big(1)<<((len+1)/2);while(true){Big y=(x+n/x)>>1;if(y>=x)return x;x=y;}}
// exact conversion from a bounded positive Big to u128
W toW(const Big& b){return W((b>>64).convert_to<U>())<<64 | (b & ((Big(1)<<64)-1)).convert_to<U>();}
struct Search {
 U X,b,u,q,d0,e0,A,B,C,L,amin;Big minJ;U d0mod,d1mod,d0mod2,d1mod2,d0mod3,d1mod3;vector<pair<U,int>> fac;
 Big D0,D1;
 bool modtest(U j) const {U z=U((W(d1mod)*j+d0mod)%MOD);for(size_t i=0;i<mods.size();++i)if(!(masks[i]>>(z%mods[i])&1))return false;return true;}
 bool test2(U j) const {U z=U((W(d1mod2)*j+d0mod2)%MOD2);for(size_t i=0;i<mods2.size();++i)if(!(masks2[i]>>(z%mods2[i])&1))return false;return true;}
 bool test3(U j) const {U z=U((W(d1mod3)*j+d0mod3)%MOD3);for(size_t i=0;i<mods3.size();++i)if(!(masks3[i]>>(z%mods3[i])&1))return false;return true;}
 void check(const Big& J){
  Big disc=D0+D1*J;Big t=isqrt_big(disc);if(t*t!=disc)return;++cnt.square;
  if((t+L)%(2*B))return;Big e=(t+L)/(2*B);++cnt.eroot;
  if(e%e0)return;Big d=(e/e0)*d0;if(d<=u+1)return;Big a=d-u-1;
  if(a<amin||((Big(X)*a)%b))return;Big Y=Big(X)*a/b;if(Y<=a||e<=q)return;Big v0=e-q;
  if(Y<=v0+1|| (Y*v0)%2 || d==e)return;Big g=Y-1-v0;
  if(g<=65000000 || 60*a<=12*b+Big(X)*X*X)return;
  Big s=Big(X)+Y;assert(s*e-s-e==J);assert(Big(u)*v0==(a+1)*q);
  ++cnt.feasible;cout<<"RESIDUAL "<<X<<" "<<b<<" "<<a<<" "<<Y<<" "<<g<<" "<<v0<<" J="<<J<<"\n"<<flush;
 }
 void recW(size_t i,W J,W lower){
  if(i==fac.size()){++cnt.divisors;if(modtest(U(J%MOD))){++cnt.modpass;if(test2(U(J%MOD2))&&test3(U(J%MOD3)))check(Big(J));}return;}
  auto [p,k]=fac[i];for(int j=0;j<=k&&J>=lower;++j){recW(i+1,J,lower);if(j<k)J/=p;}
 }
 void recB(size_t i,Big J){
  if(i==fac.size()){++cnt.divisors;if(modtest((J%MOD).convert_to<U>())){++cnt.modpass;if(test2((J%MOD2).convert_to<U>())&&test3((J%MOD3).convert_to<U>()))check(J);}return;}
  auto [p,k]=fac[i];for(int j=0;j<=k&&J>=minJ;++j){recB(i+1,J);if(j<k)J/=p;}
 }
 void run(){
  U x=gcd(X,b),X1=X/x,b1=b/x,g0=gcd(u,q);d0=u/g0;e0=q/g0;
  U h=gcd(X1,e0);assert(gcd(b1,d0)==1);
  A=b1*e0/h;B=X1*d0/h;C=X1*e0*(X-b-2)/h;
  assert(gcd(A,B)==1&&C>0);L=A+B+C;
  // |F2|=C+2A-2B and |FL|=b1*((X-1)*(X-b-2)-4)/g0
  assert(C+2*A>2*B);U F=C+2*A-2*B;
  U D=(X-1)*(X-b-2)-4;assert(D%g0==0);U R=b1*(D/g0);
  assert(R>0);
  map<U,Exps> E;
  factor_add(X1,E,0);factor_add(e0,E,0);factor_add(X-b-2,E,0);factor_add(h,E,0,-1);
  factor_add(F,E,1);factor_add(b1,E,2);factor_add(D/g0,E,2);
  // verify exact factor products, including cancellation in C
  U cprod=1,fprod=1,lprod=1;
  Big cap=1;
  for(auto [p,z]:E){verify_prime(p);assert(z.c>=0&&z.f>=0&&z.l>=0);for(int j=0;j<z.c;++j)cprod*=p;for(int j=0;j<z.f;++j)fprod*=p;for(int j=0;j<z.l;++j)lprod*=p;
   int e=cap_exp(p,z,X,b,X1,b1,d0,e0);if(e){fac.push_back({p,e});for(int j=0;j<e;++j)cap*=p;}
  }
  assert(cprod==C&&fprod==F&&lprod==R);
  assert(cap<=Big(4)*C*F*R*R);
  minJ=Big(amin)*amin;
  // More precise monotonic raw denominator lower bound, rounded down.
  // s=X(amin+b)/b, e=q(amin+u+1)/u.
  Big ss=Big(X)*(amin+b),ee=Big(q)*(amin+u+1);
  Big Jfloor=(ss*ee-ss*u-ee*b)/(Big(b)*u);
  minJ=max(minJ,Jfloor);
  assert(Big(A)*minJ>C);
  if(cap<minJ){++cnt.caplow;return;}
  if(auditOnly)return;
  sort(fac.begin(),fac.end(),[](auto l,auto r){return l.first>r.first;});
  D0=Big(L)*L-Big(4)*B*C;D1=Big(4)*A*B;
  d0mod=(D0%MOD).convert_to<U>();d1mod=(D1%MOD).convert_to<U>();
  d0mod2=(D0%MOD2).convert_to<U>();d1mod2=(D1%MOD2).convert_to<U>();
  d0mod3=(D0%MOD3).convert_to<U>();d1mod3=(D1%MOD3).convert_to<U>();
  if(boost::multiprecision::msb(cap)<128)recW(0,toW(cap),toW(minJ));else{++cnt.capbig;recB(0,cap);}
 }
};
void report(U lo,U hi){cerr<<"X "<<lo<<".."<<hi<<" pairs="<<cnt.pairs<<" crt="<<cnt.crt<<" phase="<<cnt.phase<<" caplow="<<cnt.caplow<<" capbig="<<cnt.capbig<<" divisors="<<cnt.divisors<<" modpass="<<cnt.modpass<<" square="<<cnt.square<<" eroot="<<cnt.eroot<<" feasible="<<cnt.feasible<<"\n";}
int main(int argc,char**argv){
 U lo=argc>1?strtoull(argv[1],nullptr,10):71,hi=argc>2?strtoull(argv[2],nullptr,10):7499;
 assert(lo>=71&&hi<=7499&&lo<=hi);
 auditOnly=argc>3&&string(argv[3])=="audit";
 prep_sine();prep_spf();prep_masks();
 for(U X=lo;X<=hi;++X){U u=X-3;
  for(U b=10*X/61+1;3*b<2*X;++b){if(2*b==X)continue;++cnt.pairs;U q=b+1;
   U b1=b/gcd(X,b),d0=u/gcd(u,q);if(gcd(b1,d0)!=1)continue;++cnt.crt;
   U diff=X*u-b*q;assert(diff>0);
   U amin=max<U>((12*b+X*X*X)/60+1,b*(65000001ULL*u+q)/diff+1);
   if(!phase_ok(X,b,amin))continue;++cnt.phase;
   Search s{};s.X=X;s.b=b;s.u=u;s.q=q;s.amin=amin;s.run();
  }
  if(X%100==0)report(lo,X);
 }
 report(lo,hi);cerr<<"large primes certified="<<verifiedLarge.size()<<" trial divisions="<<trialTests<<"\n";assert(cnt.feasible==0);
}
