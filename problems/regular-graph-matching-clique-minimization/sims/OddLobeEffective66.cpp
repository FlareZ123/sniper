// Exact integer-interval certificate for the odd-degree direct-bridge theorem.
// g++ -O3 -std=c++17 OddLobeEffective66.cpp -o odd66
// ./odd66 204 16382
#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
using boost::multiprecision::cpp_int;
using u64=std::uint64_t;
using u128=__uint128_t;
constexpr u64 Q=u64(1)<<40; // normalized positive polynomial bounds
constexpr u64 R=u64(1)<<50; // logarithm bounds
[[noreturn]] void die(const char* s){std::fprintf(stderr,"FAIL: %s\n",s);std::exit(1);}
u64 narrow(u128 x){if(x>std::numeric_limits<u64>::max())die("u64 overflow");return static_cast<u64>(x);}
u64 sum(u64 a,u64 b){return narrow(u128(a)+b);}
u64 rd(u128 num,u64 den,bool up){if(!den)die("zero divisor");if(up){if(num>~u128(0)-(den-1))die("u128 overflow");num+=den-1;}return narrow(num/den);}
u64 rd_big(cpp_int num,const cpp_int& den,bool up){if(num<0||den<=0)die("bad big divisor");if(up)num+=den-1;cpp_int x=num/den;if(x>std::numeric_limits<u64>::max())die("big overflow");return x.convert_to<u64>();}
// All recurrences have nonnegative rational coefficients. Store integers
// bounding Q times each exact normalized polynomial; round each term out.
struct Bounds{u64 E,Em1,Vm1,Vm2,A,B;};
Bounds eval(int n,u64 p,bool up){
 u64 E=Q,V=Q,Em1=0,Vm1=0,Vm2=0;
 u64 Pprev=Q,P=rd(u128(1000)*Q,p,up),Wprev=Q,Wm1=0,Wm2=0,Pm1=0;
 for(u64 j=1;j<static_cast<u64>(n/2);++j){
  E=sum(E,rd(u128(1000)*V,p,up));
  const u64 d=2*j+1;
  const u64 Vnew=rd(u128(E)+(d-1)*u128(V),d,up);
  const u64 W=rd(u128(P)+(d-1)*u128(Wprev),d,up);
  const u64 Pnew=sum(sum(rd(u128(1000)*W,p,up),rd((d-1)*u128(P),d,up)),rd((d-1)*u128(Pprev),d*(d-2),up));
  if(j==static_cast<u64>(n/2-1)){Em1=E;Vm1=Vnew;Vm2=V;Wm1=W;Wm2=Wprev;Pm1=P;}
  V=Vnew;Pprev=P;P=Pnew;Wprev=W;
 }
 E=sum(E,rd(u128(1000)*V,p,up));
 const u64 B=sum(P,rd(Pm1,n-1,up));
 const u64 A=narrow(u128(B)+(n-2)*u128(sum(Wm1,rd(Wm2,n-1,up))));
 if(!(E>=Q&&Em1>=Q&&A>0&&B>0&&Vm1>0&&Vm2>0))die("invalid bounds");
 return {E,Em1,Vm1,Vm2,A,B};
}
// Bound R*log(num/den) for 1<=num/den<=2, by the positive atanh
// series with 24 terms.  Its tail <=2*(1/3)^49/(49*(1-1/9)) < 1/R.
u64 logmant(const cpp_int& num,const cpp_int& den,bool up){
 if(num<den||num>2*den||den<=0)die("logmant domain");
 const u64 t=rd_big((num-den)*R,num+den,up),u=rd(u128(t)*t,R,up);
 u64 power=t,total=0;
 for(u64 j=0;j<24;++j){total=sum(total,rd(power,2*j+1,up));power=rd(u128(power)*u,R,up);}
 return narrow(2*u128(total)+(up?1:0));
}
u64 logbound(const cpp_int& num,cpp_int den,bool up){
 if(num<den||den<=0)die("log domain");
 u64 e=0;while(num>=2*den){den*=2;++e;}
 return narrow(u128(e)*logmant(2,1,up)+logmant(num,den,up));
}
// Deterministic witness selection from the lower log bound. Correctness
// of selection is not assumed: both inequalities are checked separately.
u64 choose(int n){
 const u64 L=logbound(8*n,1,false);
 const cpp_int d=10*cpp_int(L)+3*cpp_int(R),s=d*d;
 return rd_big(4000*cpp_int(n)*100*cpp_int(R)*R+s/2,s,false);
}
void certify(int n,u64 p){
 if(!p)die("invalid rational witness");
 Bounds lo=eval(n,p,false),hi=eval(n,p,true);
 // At z=p/1000, Q_(n-1)>0 iff (n-1)*(1000/p)*V_(m-1)*V_(m-2)>E_(m-1)^2.
 const cpp_int left=cpp_int(n-1)*1000*lo.Vm1*lo.Vm2,right=cpp_int(p)*hi.Em1*hi.Em1;
 // Stronger exact margin: n*(Q_(n-1)/q_(n-2)^2)>1/10.
 if(!(10*cpp_int(n)*(left-right)>right)){std::fprintf(stderr,"n=%d p=%llu threshold\n",n,(unsigned long long)p);die("threshold margin");}
 // Exact rational upper X=(1000/p)*A^2+B^2, lower E. The lower
 // Stirling bound on log((n-1)!!) gives the displayed pressure upper.
 const cpp_int Xnum=1000*cpp_int(hi.A)*hi.A+cpp_int(p)*hi.B*hi.B,Xden=cpp_int(p)*Q*Q;
 const u64 LX=logbound(Xnum,Xden,true),LE=logbound(lo.E,Q,false),Ln=logbound(n,1,false),L2=logmant(2,1,false);
 const cpp_int U=cpp_int(LX)-rd(u128(2*n+2)*LE,n,false)-Ln+R-rd(L2,n,false)+rd(R,3*u64(n)*n,true);
 // Stronger exact margin: n*Delta<-3/20.
 if(!(20*cpp_int(n)*U < -3*cpp_int(R))){std::fprintf(stderr,"n=%d p=%llu pressure\n",n,(unsigned long long)p);die("pressure margin");}
}
int main(int argc,char**argv){
 const int lo=argc>1?std::atoi(argv[1]):204,hi=argc>2?std::atoi(argv[2]):16382;
 if(lo<204 || hi<lo || lo%2 || hi%2 || hi>16382)die("range");
 int count=0;
 for(int n=lo;n<=hi;n+=2){auto p=choose(n);certify(n,p);++count;}
 std::printf("PASS: %d even orders %d..%d; exact rational z=p/1000; n*Q/q_(n-2)^2>1/10 and n*Delta<-3/20; integer arithmetic only\n",count,lo,hi);
}
