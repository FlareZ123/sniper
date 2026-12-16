// Effective A268434 lower-root curvature certificate, Agent 10.
// g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math lah_effective_agent10.cpp -o lah_effective
// Requires IEEE-754 binary64, basic operations rounded once, round-to-nearest, no FMA contraction.
// No library transcendental values are trusted: exp and trig use Taylor enclosures.

#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cfloat>
#include <cfenv>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
using std::max; using std::min;
static_assert(std::numeric_limits<double>::is_iec559 && std::numeric_limits<double>::digits==53 && std::numeric_limits<double>::radix==2);
static_assert(FLT_EVAL_METHOD==0);
double dn(double x){return std::nextafter(x,-std::numeric_limits<double>::infinity());}
double up(double x){return std::nextafter(x,std::numeric_limits<double>::infinity());}
struct I{
 double l,h;
 I():l(0),h(0){}
 I(double x):l(x),h(x){}
 I(double a,double b):l(a),h(b){if(!(a<=b)||!std::isfinite(a)||!std::isfinite(b))throw std::runtime_error("bad interval");}
};
I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}
I operator-(I a){return {-a.h,-a.l};}
I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){
 double x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;
 return {dn(min(min(x,y),min(z,w))),up(max(max(x,y),max(z,w)))};
}
I operator/(I a,I b){
 if(b.l<=0&&b.h>=0)throw std::runtime_error("interval zero divisor");
 return a*I(dn(1/b.h),up(1/b.l));
}
I rat(long long a,long long b){return I(double(a))/I(double(b));}
I sq(I a){
 double m=max(std::abs(a.l),std::abs(a.h));
 double n=a.l>0?a.l:(a.h<0?-a.h:0);
 return {n==0?0:dn(n*n),up(m*m)};
}
I nonneg(I a){return {max(0.,a.l),max(0.,a.h)};}
I sqrtI(I a){
 a=nonneg(a);
 double l=a.l==0?0:max(0.,dn(std::sqrt(a.l))),h=up(std::sqrt(a.h));
 while(l>0&&sq(I(l)).h>a.l)l=max(0.,dn(l));
 while(sq(I(h)).l<a.h)h=up(h);
 return {l,h};
}
double absU(I a){return max(std::abs(a.l),std::abs(a.h));}
I widen(I a,double e){return a+I(-e,e);}
I powi(I a,unsigned n){I r(1);while(n){if(n&1)r=r*a;n>>=1;if(n)a=a*a;}return r;}
I invfac[150];
void init(){invfac[0]=I(1);for(int k=1;k<150;k++)invfac[k]=invfac[k-1]/I(k);}
I PI(){return I(rat(3141592653589793LL,1000000000000000LL).l,rat(3141592653589794LL,1000000000000000LL).h);}
I exppt(double x){
 if(!std::isfinite(x))throw std::runtime_error("nonfinite exp");
 int k=0;double y=x;while(std::abs(y)>0.125){y*=0.5;k++;}
 I s=invfac[16];for(int j=15;j>=0;j--)s=s*I(y)+invfac[j];
 double e=(I(2)*powi(I(std::abs(y)),17)*invfac[17]).h;
 s=widen(s,e);
 for(int j=0;j<k;j++)s=sq(s);
 return nonneg(s);
}
I expI(I a){return {exppt(a.l).l,exppt(a.h).h};}
I sincospt(double x,bool cosine){
 // Range reduction by an exact integer times an enclosure of 2*pi.
 long long k=std::llround(x/(2*3.14159265358979323846));
 I y=I(x)-I(double(k))*I(2)*PI();
 if(absU(y)>4)throw std::runtime_error("trig reduction");
 I z=sq(y);int p=cosine?0:1;int n=24;
 I s=invfac[2*n+p];if(n%2)s=-s;
 for(int j=n-1;j>=0;j--){I a=invfac[2*j+p];if(j%2)a=-a;s=s*z+a;}
 if(!cosine)s=s*y;
 double e=(powi(I(absU(y)),2*n+p+2)*invfac[2*n+p+2]).h;
 s=widen(s,e);
 return {max(-1.,s.l),min(1.,s.h)};
}
I trig(I a,bool cosine){
 double m=a.l+(a.h-a.l)*.5;
 double e=up(max(m-a.l,a.h-m));
 if(e>=2)return {-1,1};
 I s=widen(sincospt(m,cosine),e);
 return {max(-1.,s.l),min(1.,s.h)};
}
I sinI(I a){return trig(a,false);}
I cosI(I a){return trig(a,true);}
I sinhP(I a){ // monotone endpoint evaluation
 I v=(exppt(a.l)-exppt(-a.l))/I(2),w=(exppt(a.h)-exppt(-a.h))/I(2);
 return {v.l,w.h};
}
I coshP(I a){
 double l=a.l<=0&&a.h>=0?0:min(std::abs(a.l),std::abs(a.h)),h=absU(a);
 I v=(exppt(l)+exppt(-l))/I(2),w=(exppt(h)+exppt(-h))/I(2);
 return {max(1.,v.l),w.h};
}
struct C{
 I re,im;
 C():re(0),im(0){}
 C(double a):re(a),im(0){}
 C(I a):re(a),im(0){}
 C(I a,I b):re(a),im(b){}
};
C operator+(C a,C b){return {a.re+b.re,a.im+b.im};}
C operator-(C a){return {-a.re,-a.im};}
C operator-(C a,C b){return a+-b;}
C operator*(C a,C b){return {a.re*b.re-a.im*b.im,a.re*b.im+a.im*b.re};}
C csq(C a){return {sq(a.re)-sq(a.im),I(2)*a.re*a.im};}
C operator/(C a,C b){
 I den=sq(b.re)+sq(b.im);
 if(den.l<=0)throw std::runtime_error("complex zero divisor");
 return {(a.re*b.re+a.im*b.im)/den,(a.im*b.re-a.re*b.im)/den};
}
double magU(C a){return sqrtI(sq(a.re)+sq(a.im)).h;}
double magL(C a){return sqrtI(sq(a.re)+sq(a.im)).l;}
C widen(C a,double e){return {widen(a.re,e),widen(a.im,e)};}
C expC(C a){I r=expI(a.re);return {r*cosI(a.im),r*sinI(a.im)};}
C sinhC(C a){return (expC(a)-expC(-a))/C(2);}
C coshC(C a){return (expC(a)+expC(-a))/C(2);}
struct J{
 C v,d,dd;
 J():v(),d(),dd(){}
 J(C a):v(a),d(),dd(){}
 J(I a):v(a),d(),dd(){}
 J(double a):v(a),d(),dd(){}
 J(C a,C b,C c):v(a),d(b),dd(c){}
};
J operator+(J a,J b){return {a.v+b.v,a.d+b.d,a.dd+b.dd};}
J operator-(J a){return {-a.v,-a.d,-a.dd};}
J operator-(J a,J b){return a+-b;}
J operator*(J a,J b){return {a.v*b.v,a.d*b.v+a.v*b.d,a.dd*b.v+C(2)*a.d*b.d+a.v*b.dd};}
J jsq(J a){return {csq(a.v),C(2)*a.v*a.d,C(2)*(csq(a.d)+a.v*a.dd)};}
J compose(J z,C f,C fp,C fpp){return {f,fp*z.d,fpp*csq(z.d)+fp*z.dd};}
J expJ(J a){C v=expC(a.v);return {v,v*a.d,v*(a.dd+csq(a.d))};}
J coshJ(J a){C v=coshC(a.v),w=sinhC(a.v);return compose(a,v,w,v);}
J sinhJ(J a){C v=sinhC(a.v),w=coshC(a.v);return compose(a,v,w,v);}
J reciprocal(J a){
 C v=C(1)/a.v;return compose(a,v,-csq(v),C(2)*csq(v)*v);
}
J operator/(J a,J b){return a*reciprocal(b);}
J seriesL(J z,int kind){
 // L1=sum z^k/(k+1), L2=sum z^k/(2k+3).
 double rho=magU(z.v);
 if(!(rho<0.98))throw std::runtime_error("log/atanh series radius");
 int m=8;while(m<100&&powi(I(rho),m-2).h>1e-14)m+=4;
 I om=I(1)-I(rho);
 // Use coefficient <=1 and exact geometric tails for derivatives.
 I rr=I(rho);I tail0=powi(rr,m)/om;
 I tail1=powi(rr,m-1)*(I(m)/om+rr/sq(om));
 I tail2=powi(rr,m-2)*(I(m*(m-1))/om+I(2*m)*rr/sq(om)+I(2)*sq(rr)/(sq(om)*om));
 auto coeff=[&](int k){return I(1)/I(kind==1?k+1:2*k+3);};
 C v(0),d(0),dd(0);
 for(int k=m-1;k>=0;k--)v=v*z.v+C(coeff(k));
 for(int k=m-1;k>=1;k--)d=d*z.v+C(I(k)*coeff(k));
 for(int k=m-1;k>=2;k--)dd=dd*z.v+C(I(k*(k-1))*coeff(k));
 return compose(z,widen(v,tail0.h),widen(d,tail1.h),widen(dd,tail2.h));
}
J sinhcJ(J z){
 if(magL(z.v)>0.5)return sinhJ(z)/z;
 double rho=magU(z.v);
 
 if(rho>12){
   // sinhc(z)=integral_0^1 cosh(t*z)dt, with differentiated
   // integrands t*sinh(t*z), t^2*cosh(t*z).
   I e=expI(I(absU(z.v.re)));
   return compose(z,widen(C(0),e.h),widen(C(0),(e/I(2)).h),widen(C(0),(e/I(3)).h));
 }
 int m=24;while(m<64&&powi(I(rho),2*m-2).h*invfac[2*m+1].h>1e-15)m+=4;
 C zz=csq(z.v),v(0),d(0),dd(0);
 for(int k=m-1;k>=0;k--)v=v*zz+C(invfac[2*k+1]);
 for(int k=m-1;k>=1;k--)d=d*zz+C(I(2*k)*invfac[2*k+1]);
 d=d*z.v;
 for(int k=m-1;k>=1;k--)dd=dd*zz+C(I(2*k*(2*k-1))*invfac[2*k+1]);
 // For all three tails, next-term ratio <= 1/2 (checked).
 I rhoI(rho);
 I first0=powi(rhoI,2*m)*invfac[2*m+1];
 I first1=I(2*m)*powi(rhoI,2*m-1)*invfac[2*m+1];
 I first2=I(2*m*(2*m-1))*powi(rhoI,2*m-2)*invfac[2*m+1];
 // derivative second ratio <= rho^2/[(2m-1)(2m)] times factor <2
 if((I(2)*sq(rhoI)/I((2*m-1)*(2*m))).h>=.5)throw std::runtime_error("sinhc tail");
 return compose(z,widen(v,(I(2)*first0).h),widen(d,(I(2)*first1).h),widen(dd,(I(2)*first2).h));
}
I seriesEven(I z,int start,bool alternating){
 // sum_{k>=0} (+/-)^k z^k/(2*k+start)!, 0<=z<=1.
 z=nonneg(z); if(z.h>1.001)throw std::runtime_error("even series domain");
 int m=12;I s(0);
 for(int k=m-1;k>=0;k--){I a=invfac[2*k+start];if(alternating&&k%2)a=-a;s=s*z+a;}
 double e=(I(2)*powi(I(z.h),m)*invfac[2*m+start]).h;
 return widen(s,e);
}
I log1pdiv(I z){
 // alternating series, z in [0,.5]
 z=nonneg(z);if(z.h>=.6)throw std::runtime_error("log1p radius");
 int m=40;I s(0);
 for(int k=m-1;k>=0;k--){I a=I(1)/I(k+1);if(k%2)a=-a;s=s*z+a;}
 return widen(s,(powi(I(z.h),m)/I(m+1)).h);
}
struct Hvals {I U,L,V,W,sh,ch,th;};
Hvals hvals(I h){
 h=nonneg(h);I z=sq(h);
 I C2=seriesEven(z,2,false),H2=seriesEven(z,3,false),S2=-seriesEven(z,3,true);
 I ch=I(1)+z*C2,sh=h*(I(1)+z*H2);
 I U=(I(1)+z*H2)/ch,th=h*U;
 I L=C2*log1pdiv(z*C2),V=seriesEven(z,2,true);
 I W=(S2+C2-H2+z*S2*C2)/ch;
 return {U,L,V,W,sh,ch,th};
}
I Hfun(double x){I X(x);return sinI(X)*sinhP(X)*coshP(X)/cosI(X);}
I Kfun(double a){I A(a);return sinI(A)*cosI(A)*coshP(A)/sinhP(A);}
I invertK(double target){
 // K strictly decreasing on [2/3,pi/2]; outside endpoints clamp.
 double l=rat(2,3).l,h=(PI()/I(2)).h;
 for(int j=0;j<45;j++){
   double m=l+(h-l)*.5;
   if(m<=rat(2,3).l){l=m;continue;}
   if(m>=(PI()/I(2)).h){h=m;continue;}
   if(m<rat(2,3).h||m>(PI()/I(2)).l)break;
   I f=Kfun(m);
   if(f.l>target)l=m;
   else if(f.h<target)h=m;
   else { // interval ambiguous: keep a conservative local bracket by a few ulps,
          // or simply stop with the current enclosing interval.
     break;
   }
 }
 return {l,h};
}
struct SData {I x,a,lam; C T,A,D,cs,q,sp,spp,sppp; J jT,jA,jD,jcs,jl;};
SData makeS(I x){
 I hlo=Hfun(x.l),hhi=Hfun(x.h);
 I a(invertK(hhi.h).l,invertK(hlo.l).h);
 // include exact lambda=0 endpoint, clamp positive x etc
 I sx=sinhP(x),cx=coshP(x),sa=sinI(a),ca=cosI(a),sha=sinhP(a),cha=coshP(a);
 ca=nonneg(ca);sx=nonneg(sx);
 I sinx=nonneg(sinI(x)),cosx=cosI(x);
 I den=sq(sx)+sq(sa);
 I l=sx*cx/(I(2)*cosx*cha*den);l=nonneg(l);
 C T(sx*cx/den,-sa*ca/den);
 C A(I(2)*sinx*cha,I(2)*cosx*sha);
 C D(I(2)*cosx*cha,-I(2)*sinx*sha);
 C cs(cx*sa,-sx*ca);
 C q=C(1)-csq(T)+C(l)*A;
 C sp=D/q;
 C U=C(1)-csq(T);
 C Tp=U*sp,Ap=D*sp,Dp=-A*sp;
 C qp=-C(2)*T*Tp+A+C(l)*Ap;
 C spp=(Dp-qp*sp)/q;
 C Tpp=-C(2)*T*U*csq(sp)+U*spp;
 C App=-A*csq(sp)+D*spp;
 C Dpp=-D*csq(sp)-A*spp;
 C qpp=-C(2)*(csq(Tp)+T*Tpp)+C(2)*Ap+C(l)*App;
 C sppp=(Dpp-C(2)*qp*spp-qpp*sp)/q;
 C csp=cs*T*sp,cspp=cs*csq(sp)+cs*T*spp;
 return {x,a,l,T,A,D,cs,q,sp,spp,sppp,{T,Tp,Tpp},{A,Ap,App},{D,Dp,Dpp},{cs,csp,cspp},{C(l),C(1),C(0)}};
}
J integrand(const SData &s,I r,I t){
 I h=nonneg(r*t);auto H=hvals(h);
 J T2=jsq(s.jT),z=T2*J(sq(H.th));
 J L1=seriesL(z,1),L2=seriesL(z,2);
 J Ee=J(sq(t))*(-J(H.L)+J(I(.5)*sq(H.U))*T2*L1-s.jl*s.jA*J(H.V));
 J Od=J(r*sq(t)*t)*s.jD*(J(H.W)-T2*J(powi(H.U,3))*L2);
 J Eo=s.jl*Od;
 return J(2)*s.jcs*expJ(Ee)*(s.jD*J(H.ch)*coshJ(Eo)+J(H.sh)*Od*sinhcJ(Eo));
}
J integral(const SData &s,I r,int nt,double tail){
 J sum;
 for(int j=0;j<nt;j++){
   // exact interval endpoints for equal mesh in [0,11]
   I a=I(11)*I(j)/I(nt),b=I(11)*I(j+1)/I(nt);
   I t(max(0.,a.l),b.h);
   sum=sum+integrand(s,r,t);
 }
 sum=sum*J(I(11)/I(nt));
 sum.v=widen(sum.v,tail);sum.d=widen(sum.d,tail);sum.dd=widen(sum.dd,tail);
 return sum;
}

bool geometry(const SData &s,double &local,double &outer){
 // qRe on the entire horizontal displacement band |h|<=1.
 I t=sq(sinI(s.a)),cha=coshP(s.a);
 for(int j=0;j<200;j++){
   I hl=I(-1)+I(2)*I(j)/I(200),hh=I(-1)+I(2)*I(j+1)/I(200);
   I w=s.x+I(hl.l,hh.h),z=sq(sinhP(w));
   I k=(t+(I(2)*t-I(1))*z)/sq(z+t)+I(2)*s.lam*sinI(w)*cha;
   outer=min(outer,k.l);
   if(j>=50&&j<150)local=min(local,k.l);
 }
 return true;
}
void check_endpoint_and_tail(){
 I a=rat(2,3);
 I K=sinI(a)*cosI(a)*coshP(a)/sinhP(a);
 if(!(Hfun(rat(709,1000).h).h<K.l && K.h<Hfun(rat(71,100).l).l))
   throw std::runtime_error("endpoint x bracket");
 // Use slightly wider rational endpoint bracket; exact H monotonic.
 I x(rat(709,1000).l,rat(71,100).h),sx=sinhP(x),cx=coshP(x);
 I l=sx*cx/(I(2)*cosI(x)*coshP(a)*(sq(sx)+sq(sinI(a))));
 if(!(l.l>.5))throw std::runtime_error("endpoint lambda");
 if(!(sinI(a).l>rat(61,100).h && (cosI(a)/sinI(a)).h<rat(13,10).l &&
      (I(1)/sq(sinI(a))).h<rat(27,10).l && (I(2)*coshP(PI()/I(2))).h<rat(51,10).l && expI(rat(11,10)).l>3))
   throw std::runtime_error("strip bounds");
 // Tail expression: 60000 exp(.72) times sum of three pieces.
 I small=powi(I(11),6)*expI(I(1)-rat(3,10)*I(121))/I(6);
 I middle=I(3)*powi(I(4),6)*expI(I(4))*powi(I(16),7)*expI(-rat(22,100)*I(256));
 I far=powi(I(16),7)*powi(I(4),6)*expI(-I(4)*(I(256)/I(6)-I(1)))/I(40);
 I bound=I(60000)*expI(rat(72,100))*(small+middle+far);
 if(!(bound.h<rat(1,1000).l))throw std::runtime_error("tail bound");
 std::cout<<"endpoint lambda lower="<<l.l<<" tail upper="<<bound.h<<std::endl;
}

struct Cert {double mlo,phase,bracket;I lambda;C D1,D2;};
Cert certify(const SData &s,I r,int nt,double tail){
 J M=integral(s,r,nt,tail);
 double mlo=magL(M.v);
 if(mlo<=0)return {mlo,-1,-1,s.lam,C(),C()};
 C D1=M.d/M.v,D2=M.dd/M.v-csq(D1);
 I rr=sq(r);
 I ph=s.A.im+rr*D1.im;
 if(ph.l<=0)return {mlo,ph.l,-1,s.lam,D1,D2};
 // bracket = 3+2 lambda N Re A+2 lambda Re D1
 //           + lambda Im(D*s'+r^2 D2)/phase.
 // r interval includes 0; use N lower bound 1/r_upper^2, Re A>=0.
 I pos=I(2)*s.lam*nonneg(s.A.re)/I(rr.h);
 I corr=I(2)*s.lam*D1.re+s.lam*(s.D*s.sp+C(rr)*D2).im/ph;
 I br=I(3)+pos+corr;
 return {mlo,ph.l,br.l,s.lam,D1,D2};
}
void printI(I a){std::cout<<"["<<a.l<<","<<a.h<<"]";}
int main(int argc,char**argv){
 if(std::fegetround()!=FE_TONEAREST)throw std::runtime_error("need round-to-nearest");
 init();std::cout<<std::setprecision(12);check_endpoint_and_tail();
 if(argc!=1)throw std::runtime_error("no arguments: run complete certified cover");
 const int nx=200,nr=4,nt=550,from=0,to=200;
 const double rmax=.0625;
 double minM=1e100,minPh=1e100,minB=1e100,maxsp=0,maxspp=0,maxsppp=0,minq=1e100,maxT=0,maxA=0,maxD=0,maxl=0;
 int fails=0,total=0; double minLocal=1e100,minOuter=1e100,maxRaise=0;
 for(int ix=from;ix<to;ix++){
   I lo=rat(71,100)*I(ix)/I(nx),hi=rat(71,100)*I(ix+1)/I(nx);
   I x(max(0.,lo.l),hi.h);auto s=makeS(x);
   minq=min(minq,s.q.re.l);maxsp=max(maxsp,magU(s.sp));maxspp=max(maxspp,magU(s.spp));maxsppp=max(maxsppp,magU(s.sppp));maxT=max(maxT,magU(s.T));maxA=max(maxA,magU(s.A));maxD=max(maxD,magU(s.D));maxl=max(maxl,s.lam.h);
   maxRaise=max(maxRaise,(I(2)*s.lam*coshP(s.a)).h);
   geometry(s,minLocal,minOuter);
   for(int ir=0;ir<nr;ir++){
     I ra=I(rmax)*I(ir)/I(nr),rb=I(rmax)*I(ir+1)/I(nr);
     I r(max(0.,ra.l),rb.h);
     try{
       Cert c=certify(s,r,nt,.001);
       total++;minM=min(minM,c.mlo);minPh=min(minPh,c.phase);minB=min(minB,c.bracket);
       if(!(c.mlo>0&&c.phase>0&&c.bracket>0)){
         fails++;
         std::cout<<"FAIL ix="<<ix<<" ir="<<ir<<" x=";printI(x);std::cout<<" lam=";printI(s.lam);std::cout<<" M="<<c.mlo<<" ph="<<c.phase<<" br="<<c.bracket<<" D1=";printI(c.D1.re);std::cout<<",";printI(c.D1.im);std::cout<<std::endl;
       }
     }catch(const std::exception&e){fails++;std::cout<<"EXC "<<ix<<" "<<ir<<" "<<e.what()<<std::endl;}
   }
   if((ix+1)%10==0)std::cout<<"progress "<<ix+1<<" total="<<total<<" fails="<<fails<<" min "<<minM<<" "<<minPh<<" "<<minB<<std::endl;
 }
 if(!(minLocal>rat(7,10).h&&minOuter>rat(35,100).h&&maxRaise<rat(14,10).l&&maxl<rat(54,100).l&&maxsp<rat(51,10).l&&maxspp<50&&maxsppp<1000)){
   std::cout<<"GEOMETRY FAIL local="<<minLocal<<" outer="<<minOuter<<" maxRaise="<<maxRaise<<std::endl;fails++;
 }
 std::cout<<"GEOMETRY local="<<minLocal<<" outer="<<minOuter<<" maxRaise="<<maxRaise<<std::endl;
 std::cout<<"DONE total="<<total<<" fails="<<fails<<" minM="<<minM<<" minPh="<<minPh<<" minB="<<minB<<" minq="<<minq<<" maxsp="<<maxsp<<" maxspp="<<maxspp<<" maxsppp="<<maxsppp<<" maxT="<<maxT<<" maxA="<<maxA<<" maxD="<<maxD<<" maxl="<<maxl<<std::endl;
 if(total!=800||fails!=0||minM<=0||minPh<=0||minB<=0)return 1;
 return 0;
}
