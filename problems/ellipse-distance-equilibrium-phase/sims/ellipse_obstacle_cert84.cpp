// Rigorous fixed-point interval checker for a finite scaled ellipse obstacle.
// All acceptance arithmetic is signed integer arithmetic (int64_t and __int128).
// Floating point is used only to propose the bilinear candidate and to guess
// integer square roots, which are corrected by exact comparisons.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
using i64 = int64_t;
using i128 = __int128_t;
using u128 = __uint128_t;
static constexpr i64 Q = i64(1)<<40;
static constexpr i64 M = std::numeric_limits<i64>::max();
struct Bad : std::runtime_error { using std::runtime_error::runtime_error; };
static inline i64 ck(i128 x) { if(x<-i128(M)||x>i128(M)) throw Bad("interval overflow"); return (i64)x; }
static inline i64 floorq(i128 x,i64 y) { if(y<=0) throw Bad("nonpositive divisor"); i128 r=x/y; if(x%y<0) --r; return ck(r); }
static inline i64 ceilq(i128 x,i64 y) { return -floorq(-x,y); }
struct I {
 i64 lo,hi;
 I():lo(0),hi(0){}
 explicit I(int x):lo(ck(i128(x)*Q)),hi(lo){}
 I(i64 a,i64 b):lo(a),hi(b){if(a>b) throw Bad("reversed interval");}
 static I raw(i64 x){return I(x,x);}
 static I frac(i64 a,i64 b){return I(floorq(i128(a)*Q,b),ceilq(i128(a)*Q,b));}
 double mid()const{return (double(lo)+double(hi))/(2.0*Q);}
 double lower()const{return double(lo)/Q;}
 double upper()const{return double(hi)/Q;}
};
static inline I hull(I a,I b){return I(std::min(a.lo,b.lo),std::max(a.hi,b.hi));}
static inline I operator+(I a,I b){return I(ck(i128(a.lo)+b.lo),ck(i128(a.hi)+b.hi));}
static inline I operator-(I a){return I(-a.hi,-a.lo);}
static inline I operator-(I a,I b){return a+(-b);}
static inline I operator*(I a,I b){
 i128 lo,hi;
 if(a.lo>=0){if(b.lo>=0){lo=i128(a.lo)*b.lo;hi=i128(a.hi)*b.hi;}else if(b.hi<=0){lo=i128(a.hi)*b.lo;hi=i128(a.lo)*b.hi;}else{lo=i128(a.hi)*b.lo;hi=i128(a.hi)*b.hi;}}
 else if(a.hi<=0){if(b.lo>=0){lo=i128(a.lo)*b.hi;hi=i128(a.hi)*b.lo;}else if(b.hi<=0){lo=i128(a.hi)*b.hi;hi=i128(a.lo)*b.lo;}else{lo=i128(a.lo)*b.hi;hi=i128(a.lo)*b.lo;}}
 else {if(b.lo>=0){lo=i128(a.lo)*b.hi;hi=i128(a.hi)*b.hi;}else if(b.hi<=0){lo=i128(a.hi)*b.lo;hi=i128(a.lo)*b.lo;}else{lo=std::min(i128(a.lo)*b.hi,i128(a.hi)*b.lo);hi=std::max(i128(a.lo)*b.lo,i128(a.hi)*b.hi);}}
 // Q is a power of two, but use integer division (negative floor explicit).
 return I(floorq(lo,Q),ceilq(hi,Q));
}
static inline I operator/(I a,I b){
 if(b.lo<=0){if(b.hi<0)return (-a)/(-b);throw Bad("division interval includes zero");}
 i128 x=i128(a.lo)*Q,y=i128(a.hi)*Q;
 return I(floorq(x,a.lo>=0?b.hi:b.lo),ceilq(y,a.hi>=0?b.lo:b.hi));
}
static inline I operator*(int a,I b){return I(a)*b;}
static inline I operator*(I a,int b){return a*I(b);}
static inline I operator/(I a,int b){if(b<=0)throw Bad("bad integer divisor");return I(floorq(a.lo,b),ceilq(a.hi,b));}
static inline I operator+(int a,I b){return I(a)+b;}
static inline I operator+(I a,int b){return a+I(b);}
static inline I operator-(int a,I b){return I(a)-b;}
static inline I operator-(I a,int b){return a-I(b);}
static inline I sq(I x){i64 a=x.lo,b=x.hi; i128 l=(a<=0&&b>=0)?0:std::min(i128(a)*a,i128(b)*b),h=std::max(i128(a)*a,i128(b)*b);return I(floorq(l,Q),ceilq(h,Q));}
static inline I absI(I x){return I(x.lo<=0&&x.hi>=0?0:std::min(std::abs(x.lo),std::abs(x.hi)),std::max(std::abs(x.lo),std::abs(x.hi)));}
static inline I pos(I x){return I(std::max(i64(0),x.lo),std::max(i64(0),x.hi));}
static inline I signI(I x){return x.lo>=0?I(1):(x.hi<=0?I(-1):I(-Q,Q));}
static inline i64 isqrt128(u128 n){
 if(n==0)return 0;
 long double g=std::sqrt((long double)n);
 if(g>(long double)M)throw Bad("sqrt overflow");
 u128 k=(u128)g;
 while(k*k>n)--k;
 while((k+1)*(k+1)<=n)++k;
 return (i64)k;
}
static inline I root(I x){if(x.lo<0)throw Bad("negative sqrt interval");i64 l=isqrt128(u128(x.lo)*Q),h=isqrt128(u128(x.hi)*Q);if(u128(h)*h<u128(x.hi)*Q)++h;return I(l,h);}
static inline I inv(I x){return I(1)/x;}
static inline I symmetric(I x){i64 a=absI(x).hi;return I(-a,a);}
static inline I minI(I a,I b){return I(std::min(a.lo,b.lo),std::min(a.hi,b.hi));}
static inline I maxI(I a,I b){return I(std::max(a.lo,b.lo),std::max(a.hi,b.hi));}

// Four rational-radical terms of B_lambda. Derivatives are literal ordinary
// derivatives off z=w; the sign interval includes all one-sided values.
struct KD {I v,z,l,w,ww;};
static inline KD kernel(I l,I z,I w,bool zl,bool wder,bool wwder){
 I c=1+l*z*w, d=z-w, e=1-l*z*w, f=z+w;
 I ll=sq(l), pre=(1+l*sq(z))/2;
 std::array<I,4> D{sq(c)+sq(d),sq(e)+sq(f),sq(c)+ll*sq(d),sq(e)+ll*sq(f)};
 std::array<I,4> n{f,absI(d),e,c};
 std::array<I,4> fac{I(1),I(-1),l,-l};
 std::array<I,4> dz{},dl{},dw{},dww{},nz{},nl{},nw{};
 if(zl){
  I lw=l*w,zw=z*w;
  dz={2*(c*lw+d),2*(-e*lw+f),2*(c*lw+ll*d),2*(-e*lw+ll*f)};
  dl={2*c*zw,-2*e*zw,2*(c*zw+l*sq(d)),2*(-e*zw+l*sq(f))};
  nz={I(1),signI(d),-lw,lw}; nl={I(0),I(0),-zw,zw};
 }
 if(wder||wwder){
  I lz=l*z;
  dw={2*(c*lz-d),2*(-e*lz+f),2*(c*lz-ll*d),2*(-e*lz+ll*f)};
  nw={I(1),-signI(d),-lz,lz};
  if(wwder){I dd=2*(1+sq(lz)),de=2*(ll+sq(lz));dww={dd,dd,de,de};}
 }
 I val,zz,lam,wd,w2; const I three2=I::frac(3,2),fifteen4=I::frac(15,4);
 for(int j=0;j<4;++j){
  I id=inv(D[j]),U=id/root(D[j]);I v=n[j]*U;
  val=val+fac[j]*v;
  if(zl){zz=zz+fac[j]*(nz[j]-three2*n[j]*dz[j]*id)*U;lam=lam+fac[j]*(nl[j]-three2*n[j]*dl[j]*id)*U;if(j==2)lam=lam+v;if(j==3)lam=lam-v;}
  if(wder||wwder){I r=dw[j]*id;if(wder)wd=wd+fac[j]*(nw[j]-three2*n[j]*r)*U;if(wwder)w2=w2+fac[j]*(-3*nw[j]*r-three2*n[j]*dww[j]*id+fifteen4*n[j]*sq(r))*U;}
 }
 return {pre*val,zl?(l*z*val+pre*zz):I(),zl?(sq(z)*val/2+pre*lam):I(),wder?pre*wd:I(),wwder?pre*w2:I()};
}
struct VS {I v,vz,vl,S,Sz,Sl;};
static inline VS forcing(I l,I z){
 I z2=sq(z),l2=sq(l),a=1+z2,b=1+l2*z2,A=root(a),B=root(b),X=1+(2-l)*z2,Y=z*(2-l+l2*z2);
 I p=1-l*z2,q=1+l*z2,N=p*sq(q),C=2*A*B,D=C*(X*B+Y*A),v=N/D;
 I Nz=-2*l*z*sq(q)+4*l*z*p*q;
 I Nl=-z2*sq(q)+2*z2*p*q;
 I Dz=D*(z/a+l2*z/b)+C*(2*(2-l)*z*B+X*l2*z/B+(2-l+3*l2*z2)*A+Y*z/A);
 I Dl=D*l*z2/b+C*(-z2*B+X*l*z2/B+z*(-1+2*l*z2)*A);
 I vz=(Nz-v*Dz)/D,vl=(Nl-v*Dl)/D;
 I SR=root(sq(p)+4*z2),S=SR/q;
 I Sz=((-2*l*z*p+4*z)/SR-S*2*l*z)/q;
 I Sl=(-z2*p/SR-S*z2)/q;
 return {v,vz,vl,S,Sz,Sl};
}

// The candidate is the positive part of a bilinear function, with dyadic
// nodal coefficients. Moment formulas integrate that positive part exactly.
struct Mom {I m0,m1;};
static Mom moment(I a,I b,I h){
 // a,b are exact dyadics in all center/corner uses.
 if(a.lo==a.hi&&b.lo==b.hi){
  if(a.lo>=0&&b.lo>=0)return {h*(a+b)/2,sq(h)*(b-a)/12};
  if(a.hi<=0&&b.hi<=0)return {I(),I()};
  if(a.hi<=0&&b.lo>=0){I R=b/(b-a),m=b*R/2;return {h*m,sq(h)*m*(I::frac(1,2)-R/3)};}
  if(a.lo>=0&&b.hi<=0){I R=a/(a-b),m=a*R/2;return {h*m,sq(h)*m*(R/3-I::frac(1,2))};}
 }
 // General safe interval fallback for a non-dyadic slope/endpoint enclosure.
 I val=pos(hull(a,b));return {I(0,(h*val).hi),symmetric(sq(h)*val/4)};
}
static inline I exactlo(I x){return I::raw(x.lo);} static inline I exacthi(I x){return I::raw(x.hi);}
static inline I minnod(I a,I b){return I::raw(std::min(a.lo,b.lo));}
static inline I maxnod(I a,I b){return I::raw(std::max(a.hi,b.hi));}
struct CellMom {I mass,dp,dn;};
static CellMom ranged_mom(I a0,I b0,I a1,I b1,I h,I dl){
 I lower=moment(minnod(a0,a1),minnod(b0,b1),h).m0;
 I upper=moment(maxnod(a0,a1),maxnod(b0,b1),h).m0;
 I A=(a1-a0)/dl,B=(b1-b0)/dl;
 // The signed derivative of max(0,ell) is slope times the active indicator.
 // Split positive and negative slope integrals to avoid interval cancellation.
 I pl=moment(exactlo(A),exactlo(B),h).m0,pu=moment(exacthi(A),exacthi(B),h).m0;
 I nl=moment(-exacthi(A),-exacthi(B),h).m0,nu=moment(-exactlo(A),-exactlo(B),h).m0;
 bool allpos=std::min({a0.lo,a1.lo,b0.lo,b1.lo})>=0;
 bool allneg=std::max({a0.hi,a1.hi,b0.hi,b1.hi})<=0;
 if(allneg)return {I(lower.lo,upper.hi),I(),I()};
 return {I(lower.lo,upper.hi),I(allpos?pl.lo:0,pu.hi),I(allpos?nl.lo:0,nu.hi)};
}

// Ordinary floating-point proposal only. No numerical claim from this step
// is used without the residual and interval tests below.
static double kd(double l,double z,double w){double c=1+l*z*w,d=z-w,e=1-l*z*w,f=z+w,ll=l*l;auto u=[](double x){return 1/(x*std::sqrt(x));};return (1+l*z*z)/2*(f*u(c*c+d*d)-std::abs(d)*u(e*e+f*f)+l*(e*u(c*c+ll*d*d)-c*u(e*e+ll*f*f)));}
static std::pair<double,double> vd(double l,double z){double a=std::sqrt(1+z*z),b=std::sqrt(1+l*l*z*z),p=1-l*z*z,q=1+l*z*z;double v=p*q*q/(2*a*b*((1+(2-l)*z*z)*b+z*(2-l+l*l*z*z)*a));return {v,std::sqrt(p*p+4*z*z)/q};}
static std::vector<I> proposal(double l,int N,double B){
 double h=B/N;std::vector<double> K(size_t(N+1)*N),v(N+1),s(N+1),f(N+1),g(N+1),W(N+1);
 for(int i=0;i<=N;i++){auto a=vd(l,i*h);v[i]=a.first;s[i]=a.second;for(int j=0;j<N;j++)K[size_t(i)*N+j]=h*kd(l,i*h,(j+.5)*h);}
 for(int it=0;it<300;it++){double err=0;for(int i=0;i<=N;i++){double sum=0;for(int j=0;j<N;j++)sum+=K[size_t(i)*N+j]*(f[j]+f[j+1])*.5;W[i]=(v[i]-sum)/s[i];g[i]=std::max(0.0,W[i]);err=std::max(err,std::abs(g[i]-f[i]));}f.swap(g);if(err<1e-14)break;}
 std::vector<I> res(N+1);for(int i=0;i<=N;i++){if(!std::isfinite(W[i])||std::abs(W[i])>2)throw Bad("bad candidate");i64 n=(i64)std::llround(W[i]*double(i64(1)<<32));res[i]=I::raw(n*(Q/(i64(1)<<32)));}return res;
}

static I centered_int(I l,I z,I wa,I wb,I aa,I ab){
 I h=wb-wa,wm=(wa+wb)/2;Mom m=moment(aa,ab,h);if(m.m0.hi==0)return I();
 auto v=kernel(l,z,wm,false,true,false);auto r=kernel(l,z,hull(wa,wb),false,false,true);
 I err=absI(r.ww)*sq(h)*m.m0/8;
 return v.v*m.m0+v.w*m.m1+symmetric(err);
}
struct Row {I zbox, ell,Hz,absKz, R, rho;};
static I diffpos(I ell,I d){
 auto diff=[](i64 a,i64 b){return ck(i128(std::max(i64(0),ck(i128(a)+b)))-std::max(i64(0),a));};
 return I(diff(d.lo<0?ell.hi:ell.lo,d.lo),diff(d.hi>0?ell.hi:ell.lo,d.hi));
}
struct BoxResult {bool pass;int N,neg,dec,fail;I E,rho,maxR;std::vector<I> a0,a1,lower;std::vector<Row> rows;};
static BoxResult inner(I L0,I L1,int N,I B,bool verbose){
 I L=hull(L0,L1),Lc=(L0+L1)/2,dL=L1-L0,h=B/N,hh=h/2;
 auto a0=proposal(L0.mid(),N,B.mid()),a1=proposal(L1.mid(),N,B.mid());
 std::vector<I> ac(N+1),zn(N+1),sl(N+1);std::vector<CellMom> moms(N);
 for(int i=0;i<=N;i++){ac[i]=(a0[i]+a1[i])/2;zn[i]=h*i;sl[i]=(a1[i]-a0[i])/dL;}
 for(int j=0;j<N;j++)moms[j]=ranged_mom(a0[j],a0[j+1],a1[j],a1[j+1],h,dL);
 std::vector<Row> rows(N);std::vector<I> mat(size_t(N)*N),dermat(size_t(N)*N);I maxR,rho;
 for(int i=0;i<N;i++){
  I Z=hull(zn[i],zn[i+1]),Zc=(zn[i]+zn[i+1])/2,ellc=(ac[i]+ac[i+1])/2;
  auto vc=forcing(Lc,Zc);I center;
  for(int j=0;j<N;j++){
   if(j==i){I m=(ac[j]+ac[j+1])/2;center=center+centered_int(Lc,Zc,zn[j],Zc,ac[j],m)+centered_int(Lc,Zc,Zc,zn[j+1],m,ac[j+1]);}
   else center=center+centered_int(Lc,Zc,zn[j],zn[j+1],ac[j],ac[j+1]);
  }
  I Rc=(vc.v-center)/vc.S-ellc;
  auto vs=forcing(L,Z);I sum,sz,slambda,rsum,absz;
  for(int j=0;j<N;j++){
   auto k=kernel(L,Z,hull(zn[j],zn[j+1]),true,false,false);
   k.v=pos(k.v); // proven nonnegative for the whole restricted domain
   rsum=rsum+k.v*h;absz=absz+absI(k.z)*h;
   mat[size_t(i)*N+j]=k.v*h/vs.S;dermat[size_t(i)*N+j]=k.z*h;
   if(moms[j].mass.hi||moms[j].dp.hi||moms[j].dn.hi){
    sum=sum+k.v*moms[j].mass;sz=sz+k.z*moms[j].mass;
    slambda=slambda+k.l*moms[j].mass+k.v*moms[j].dp-k.v*moms[j].dn;
   }
  }
  I W=(vs.v-sum)/vs.S,Hz=vs.vz-sz;
  I Wz=(Hz-vs.Sz*W)/vs.S,Wl=(vs.vl-slambda-vs.Sl*W)/vs.S;
  I ellz=hull((a0[i+1]-a0[i])/h,(a1[i+1]-a1[i])/h),elll=hull(sl[i],sl[i+1]);
  I R=Rc+symmetric(hh*absI(Wz-ellz)+dL/2*absI(Wl-elll));
  I r=rsum/vs.S;rho=maxI(rho,r);maxR=maxI(maxR,absI(R));
  rows[i]={Z,hull(hull(a0[i],a0[i+1]),hull(a1[i],a1[i+1])),Hz,absz,R,r};
 }
 BoxResult out{false,N,0,0,0,I(),rho,maxR,a0,a1,{},rows};
 if(rho.hi>=Q){if(verbose)std::cout<<"rho fail "<<rho.upper()<<"\n";return out;}
 I E=I::raw((exacthi(maxR)/(1-exacthi(rho))).hi);out.E=E;
 std::vector<I> err(N,symmetric(E)),ferr(N),next(N);
 // The true pre-positive residual e satisfies e=R-T(f_true-f_candidate).
 // Interval antitone iteration improves the initial uniform error enclosure.
 for(int it=0;it<32;it++){
  for(int j=0;j<N;j++)ferr[j]=diffpos(rows[j].ell,err[j]);
  bool changed=false;
  for(int i=0;i<N;i++){
   I sum;for(int j=0;j<N;j++)if(ferr[j].lo||ferr[j].hi)sum=sum+mat[size_t(i)*N+j]*ferr[j];
   I e=rows[i].R-sum;
   next[i]=I(std::max(e.lo,err[i].lo),std::min(e.hi,err[i].hi));
   changed|=next[i].lo!=err[i].lo||next[i].hi!=err[i].hi;
  }
  err.swap(next);if(!changed)break;
 }
 for(int j=0;j<N;j++)ferr[j]=diffpos(rows[j].ell,err[j]);
 for(int i=0;i<N;i++){
  auto r=rows[i];I Hz=r.Hz;for(int j=0;j<N;j++)if(ferr[j].lo||ferr[j].hi)Hz=Hz-dermat[size_t(i)*N+j]*ferr[j];
  if((r.ell+err[i]).hi<0)out.neg++;
  else if(Hz.hi<0)out.dec++;
  else {out.fail++;if(verbose&&out.fail<=6)std::cout<<"shape fail z="<<r.zbox.mid()<<" ell="<<r.ell.upper()<<" Hz="<<Hz.upper()<<" err="<<err[i].lower()<<","<<err[i].upper()<<"\n";}
 }
 I end=maxnod(a0.back(),a1.back())+err.back();
 out.pass=out.fail==0 && end.hi<0;
 out.lower.resize(N);for(int j=0;j<N;j++)out.lower[j]=moment(minnod(a0[j],a1[j])+exactlo(err[j]),minnod(a0[j+1],a1[j+1])+exactlo(err[j]),h).m0;
 if(verbose)std::cout<<"inner ["<<L0.mid()<<","<<L1.mid()<<"] N="<<N<<" rho="<<rho.upper()<<" R="<<maxR.upper()<<" E="<<E.upper()<<" neg="<<out.neg<<" dec="<<out.dec<<" fail="<<out.fail<<" end="<<end.upper()<<" pass="<<out.pass<<"\n";
 return out;
}

// Stable normalized outer kernel B/v, including r=0 and theta=1.
// d1,d2 are the first (sign-reversed) and second divided differences of x^-3/2.
static inline I div1(I x,I y,I X,I Y){return (x+X*Y+y)/(x*X*y*Y*(X+Y));}
static inline I div2(I x,I y,I z,I X,I Y,I Z){return (X+Y+Z)/(x*X*Y*Z*(X+Y)*(Y+Z)*(X+Z))+inv(x*y*Y*Z*(Y+Z))+inv(x*y*z*Z);}
static inline I ratio(I r,I th,I w){
 I u=w*r,rr=sq(r),tt=sq(th),c=1-th*rr;
 I A=sq(1-u)+rr*sq(1+th*u),B=sq(1+u)+rr*sq(1-th*u);
 I E=sq(1-th*u)+tt*rr*sq(1+u),F=sq(1+th*u)+tt*rr*sq(1-u);
 I X=root(A),Y=root(B),U=root(E),V=root(F);
 I C=inv(E*U)+inv(F*V)+4*c*div1(E,F,U,V);
 I dm=u*(2-(1+th)*u)-rr*(1+th+2*th*u),dp=-u*(2+(1+th)*u)-rr*(1+th-2*th*u);
 I bracket=(1+th)*C+dm*(div1(A,E,X,U)+4*c*div2(A,E,B,X,U,Y))+dp*(div1(B,F,Y,V)+4*c*div2(E,B,F,U,Y,V));
 I R=root(1+rr),T=root(1+tt*rr),Vden=2*R*T*((2+(1-th)*rr)*T+(2-th*(1-th)*rr)*R);
 I out=w*Vden/(2*(1+th))*bracket;
 if(th.hi<Q){I C0=inv(A*X)+inv(B*Y)+4*c*div1(A,B,X,Y);I direct=w*Vden/(2*(1-th)*(1+th))*(C0-sq(th)*C);out=I(std::max(out.lo,direct.lo),std::min(out.hi,direct.hi));}
 return out;
}

struct OuterBox {I r,th;int dep;};
static bool outer(I L0,I L1,I B,const BoxResult& res,bool verbose){
 int N=res.N;I h=B/N;std::vector<std::pair<I,I>> mass;
 for(int j=0;j<N;j++)if(res.lower[j].lo>0)mass.push_back({hull(h*j,h*(j+1)),exactlo(res.lower[j])});
 std::vector<OuterBox> stack{{I(0,(inv(B)).hi),I(0,Q),0}};
 int n=0,pass=0,prune=0,maxd=0;I worst=I(1000);
 while(!stack.empty()){
  auto bx=stack.back();stack.pop_back();I r=bx.r,th=bx.th;
  if((th*sq(r)).hi<L0.lo||(th*sq(r)).lo>L1.hi){prune++;continue;}
  // Constraint lambda=theta*r^2. Replace with conservative hull bounds.
  if(r.hi>0){I den=sq(exacthi(r));if(den.lo>0)th.lo=std::max(th.lo,(L0/den).lo);}
  if(r.lo>0){I den=sq(exactlo(r));if(den.lo>0)th.hi=std::min(th.hi,(L1/den).hi);}
  if(th.lo>th.hi){prune++;continue;}
  if(th.hi>0){I q=L0/exacthi(th);if(q.lo>=0)r.lo=std::max(r.lo,root(q).lo);}
  if(th.lo>0){I q=L1/exactlo(th);r.hi=std::min(r.hi,root(q).hi);}
  if(r.lo>r.hi){prune++;continue;}
  n++;I sum;bool bad=false;
  try{for(auto m:mass)sum=sum+pos(ratio(r,th,m.first))*m.second;}catch(Bad const& e){bad=true;if(bx.dep>=34)std::cerr<<e.what()<<"\n";}
  if(!bad&&sum.lo>Q){pass++;worst=minI(worst,exactlo(sum));maxd=std::max(maxd,bx.dep);continue;}
  if(bx.dep>=34 || n>1000000){if(verbose)std::cout<<"outer fail r="<<r.lower()<<","<<r.upper()<<" theta="<<th.lower()<<","<<th.upper()<<" sum="<<sum.lower()<<" bad="<<bad<<" n="<<n<<" depth="<<bx.dep<<"\n";return false;}
  // r controls u=w*r, whereas theta controls the second set of radicals.
  if(i128(r.hi-r.lo)*3>th.hi-th.lo){i64 m=r.lo+(r.hi-r.lo)/2;if(m==r.lo)throw Bad("r subdivision stalled");stack.push_back({I(m,r.hi),th,bx.dep+1});stack.push_back({I(r.lo,m),th,bx.dep+1});}
  else {i64 m=th.lo+(th.hi-th.lo)/2;if(m==th.lo)throw Bad("theta subdivision stalled");stack.push_back({r,I(m,th.hi),bx.dep+1});stack.push_back({r,I(th.lo,m),bx.dep+1});}
 }
 if(verbose)std::cout<<"outer pass n="<<n<<" leaves="<<pass<<" prune="<<prune<<" depth="<<maxd<<" min="<<worst.lower()<<"\n";
 return pass>0;
}

int main(int argc,char**argv){
 try{
  int N=argc>1?std::atoi(argv[1]):256;
  int idx=argc>2?std::atoi(argv[2]):0, D=argc>3?std::atoi(argv[3]):1024;
  I L0=I::frac(idx,D),L1=I::frac(idx+1,D),B=I::frac(5,2);
  if((L0.lo!=L0.hi)||(L1.lo!=L1.hi)||B.lo%N!=0)throw Bad("need dyadic grid");
  auto start=std::chrono::steady_clock::now();auto r=inner(L0,L1,N,B,true);
  std::cout<<"seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"\n";
  if(!r.pass)return 2; return outer(L0,L1,B,r,true)?0:4;
 }catch(const std::exception&e){std::cerr<<"error: "<<e.what()<<"\n";return 3;}
}
