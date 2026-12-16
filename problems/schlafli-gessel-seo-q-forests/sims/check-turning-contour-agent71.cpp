// Rigorous certificate of the limiting turning-point contour at the equilibrium barrier.
// g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off check-turning-contour-agent71.cpp -lmpfr -lgmp -o check
// Interval arithmetic adapted from Agent2's check-equilibrium-near-unit-agent2.cpp.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cfenv>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <limits>
#include <vector>
#include <mpfr.h>
using namespace std;
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53);
static double dn(double x){assert(isfinite(x));return nextafter(x,-numeric_limits<double>::infinity());}
static double up(double x){assert(isfinite(x));return nextafter(x,+numeric_limits<double>::infinity());}
struct I {double l,h; I(double x=0):l(x),h(x){assert(isfinite(x));} I(double a,double b):l(a),h(b){assert(isfinite(a)&&isfinite(b)&&a<=b);} };
static I operator+(I x,I y){return I(dn(x.l+y.l),up(x.h+y.h));}
static I operator-(I x,I y){return I(dn(x.l-y.h),up(x.h-y.l));}
static I operator-(I x){return I(-x.h,-x.l);}
static I operator*(I x,I y){double a=x.l*y.l,b=x.l*y.h,c=x.h*y.l,d=x.h*y.h;return I(dn(min({a,b,c,d})),up(max({a,b,c,d})));}
static I operator/(I x,I y){assert(y.l>0||y.h<0);return x*I(dn(1/y.h),up(1/y.l));}
static I sq(I x){if(x.l>=0)return I(dn(x.l*x.l),up(x.h*x.h));if(x.h<=0)return I(dn(x.h*x.h),up(x.l*x.l));return I(0,up(max(x.l*x.l,x.h*x.h)));}
static I rat(int64_t n,int64_t d=1){assert(abs(n)<(1LL<<53)&&d>0&&d<(1LL<<53));if(d==1)return I(double(n));return I(double(n))/I(double(d));}
struct Mp {mpfr_t a,b;Mp(){mpfr_init2(a,80);mpfr_init2(b,80);}~Mp(){mpfr_clear(a);mpfr_clear(b);}};
static thread_local Mp mp;
using Fun=int(*)(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);
static double eval(double x,Fun f,mpfr_rnd_t r){mpfr_set_d(mp.a,x,MPFR_RNDN);f(mp.b,mp.a,r);double v=mpfr_get_d(mp.b,r);assert(isfinite(v));return v;}
static I mono(I x,Fun f){return I(eval(x.l,f,MPFR_RNDD),eval(x.h,f,MPFR_RNDU));}
static I expi(I x){return mono(x,mpfr_exp);}
static I logi(I x){assert(x.l>0);return mono(x,mpfr_log);}
static I sqrti(I x){assert(x.l>=0);return mono(x,mpfr_sqrt);}
static I atani(I x){return mono(x,mpfr_atan);}
static I asini(I x){assert(x.l>=-1&&x.h<=1);return mono(x,mpfr_asin);}
static I sini(I x){assert(x.l>=0&&x.h<1.57);return mono(x,mpfr_sin);}
static I cosi(I x){assert(x.l>=0&&x.h<1.57);return I(eval(x.h,mpfr_cos,MPFR_RNDD),eval(x.l,mpfr_cos,MPFR_RNDU));}
static I tani(I x){assert(x.l>=0&&x.h<1.57);return mono(x,mpfr_tan);}
static I pi(){mpfr_const_pi(mp.a,MPFR_RNDD);double l=mpfr_get_d(mp.a,MPFR_RNDD);mpfr_const_pi(mp.a,MPFR_RNDU);return I(l,mpfr_get_d(mp.a,MPFR_RNDU));}
static const I PI=pi(), a=rat(1,20), BL=rat(868,100), BH=rat(8688,1000), ALo=2+2/BH, AHi=2+2/BL, A(ALo.l,AHi.h), D0=rat(3,100), tail=expi(I(3)-16);
static I zval(I B){return B*expi(-2-2/B);}
static I rfun(I w){return w/(1+w);}
static I diff(I B,I v,I E){I d=E-1;return logi(1+d/(1+B))-(2+2/B)*B*d/((1+B)*(B+E))+v*E/(B+E);}
static I bval(I B,I v,I E){I b=expi(diff(B,v,E))-1;return I(max(0.,b.l),max(0.,b.h));}
static void common(){
 I zlo=zval(BL),zhi=zval(BH);assert(zlo.h<.9335 && zhi.h<.935);
 I r0lo=rfun(BL),r0hi=rfun(BH),r03=rfun(BL*expi(-D0)),r30=rfun(BL*expi(-10*D0));
 assert(r30.l>.5);
 // Phi''' = r(1-r)[3+t(2r-1)]. On [tc,tc+.03] and [tc,tc+.30].
 I lmin=r0hi*(1-r0hi)*(3-AHi*(2*r0hi-1));
 I lmax=r30*(1-r30)*(3-(ALo-10*D0)*(2*r30-1));
 assert(lmin.l>.11&&lmax.h<.2);
 // Complex fourth derivative on 0<=d<=.03, |y|<=.12.
 // |r-r0| <= Bmax sqrt(d^2+y^2)/((1+Bmin e^-d cos y)(1+Bmin)).
 I eta=BH*D0*sqrti(I(17))/((1+BL*expi(-D0)*cosi(4*D0))*(1+BL));
 I err=(2*r0hi-1)*eta+sq(eta), pmin=r0hi*(1-r0hi),pmax=r0lo*(1-r0lo);
 assert((1-6*pmax).l>0);
 I m4=(pmax+err)*(4*(2*r0hi-1+2*eta)+sqrti(sq(AHi)+sq(4*D0))*(1-6*pmin+6*err));
 assert(m4.h<.5);
 assert((rat(1,2)*(1-sq(D0)/4)/(1+rat(25,2)*sq(D0))).l>.4);
 assert(((2/PI)*(logi(I(13))-atani(I(5))+PI/4)).l>1);
 assert((4*(1-expi(-rat(11,5)))-rat(11,5)).l>0 && (AHi-a).h<2.2); // G decreasing in B
 assert(logi(zhi+expi(-ALo)).h<.1);
 I t=I(16)-AHi;assert((t*zhi*expi(-t)).h<1 && t.l>1); // diff>=2v-6 at v>=16
 assert(AHi.h<2.4);
 I w=zhi*expi(a);assert(w.h<.983);
 assert(tani(rat(7,5)).h<6 && tani(I(1)).h<2);
 assert((a*rat(15,28)).h<.1);
 assert((a*logi((1+w)/(1-w))/sq(rat(14,5))).h<.1);
 cout<<"local constants: Phi''' lower "<<lmin.l<<" upper "<<lmax.h<<" Phi'''' modulus upper "<<m4.h<<" z(BL) upper "<<zlo.h<<" z(BH) upper "<<zhi.h<<endl;
}
struct Node {I r;double Q;};
static vector<Node> potential(){
 constexpr int NV=3200;
 I hv=rat(1,200);vector<double> lo(NV),hi(NV);
 for(int j=0;j<NV;j++){
  I v0=rat(j,200),v1=rat(j+1,200);lo[j]=(j==0?0:bval(BH,v0,expi(v0)).l);hi[j]=bval(BL,v1,expi(v1)).h;
  assert(lo[j]>=0&&hi[j]>=lo[j]);
 }
 // At the limiting edge and H_c<=0, Q(0)=H_c+A_c<=AHi.
 vector<Node> Q={{I(0),AHi.h}};
 vector<I> rs;
 for(int i=1;i<=10;i++)rs.push_back(rat(i,10000));
 for(int i=2;i<=10;i++)rs.push_back(rat(i,1000));
 for(int i=6;i<=50;i++)rs.push_back(rat(i,500));
 for(int i=11;i<=300;i++)rs.push_back(rat(i,100));
 for(I r:rs){
  double c=sqrti(1-expi(-r)).l;assert(c>0&&c<1);I sum=0;
  for(int j=0;j<NV;j++){double b=max(lo[j],min(c,hi[j]));I U=atani((1-I(c))*sqrti(I(b))/(I(b)+I(c)));sum=sum+I(U.h);}
  double val=((2/PI)*hv*sum+tail).h;val=min(val,Q.back().Q);Q.push_back({r,val});
 }
 assert(Q.back().Q<a.l);
 cout<<"potential nodes "<<Q.size()<<" Q(1e-4) upper "<<Q[1].Q<<" Q(3) upper "<<Q.back().Q<<endl;
 return Q;
}
static I pen(const vector<Node>&Q,double alpha){assert(alpha>Q.back().Q);I sum=0;for(size_t i=0;i+1<Q.size()&&Q[i].Q>alpha;i++)sum=sum+(Q[i+1].r-Q[i].r)*I(up(Q[i].Q-alpha));return sum;}
// Exact turning tangent difference. G increases in d and decreases in B.
static I G(double d){return sq(I(d))+(I(d)-AHi)*logi((1+BL*expi(-I(d)))/(1+BL))-2*I(d);}
static double Vratio(double A,double r,double hl,double hh){
 assert(A>=0&&r>=0&&r<1&&hl>=0&&hh>hl&&hh<.8);
 I k=1-sq(I(r)),v=k*sq(sini(I(hh)));assert(v.l>0&&v.h<1);
 I sinc=(hl==0?I(1):sq(sini(I(hl))/I(hl)));
 I angle=(r==0?I(0):atani(I(r)*tani(I(hh)))/(2*I(hh)));
 return (-rat(1,2)+I(A)*k*sinc*(-logi(1-v)/v)/8+angle).h;
}
struct Piece {I d0,d1,y0,y1;};
static vector<Piece> pieces(){
 vector<I> d={D0,rat(15,100),rat(4,10),rat(7,10),rat(115,100),rat(165,100),A-a};
 vector<I> y={4*D0,rat(6,10),I(1),rat(11,10),rat(12,10),rat(14,10),rat(3,2)};
 vector<Piece> v;for(int i=0;i<6;i++)v.push_back({d[i],d[i+1],y[i],y[i+1]});return v;
}
static pair<I,I> split(I x){double m=(x.l+x.h)/2;assert(m>x.l&&m<x.h);return {I(x.l,m),I(m,x.h)};}
static void curve(const vector<Node>&Q){
 double worstV=-1e9,worstD=-1e9;int boxes=0,maxdepth=0;
 for(const auto& P:pieces()){
  struct B {I x;int depth;};vector<B> todo={{I(0,1),0}};
  while(!todo.empty()){
   auto B=todo.back();todo.pop_back();I d=P.d0+(P.d1-P.d0)*B.x,y=P.y0+(P.y1-P.y0)*B.x;
   d=I(max(D0.l,d.l),min((A-a).h,d.h));y=I(max(P.y0.l,y.l),min(P.y1.h,y.h));
   double aa=(AHi-I(d.l)).h;I w=BH*expi(-I(d.l));double r=max(0.,((w-1)/(w+1)).h);
   double hh=(y/2).h,hl=(y/2).l;bool ok=(2*cosi(I(hh))-I(aa)*I(r)).l>0;
   double vb=1.,db=1.;
   if(ok){
    const int M=128;vb=-1e9;
    for(int j=0;j<M;j++){
     double l=(j==0?0:(I(hh)*rat(j,M)).l),h=(I(hh)*rat(j+1,M)).h;
     vb=max(vb,Vratio(aa,r,l,h));
    }
    double vc=Vratio(aa,r,hl,hh);
    // D=G+V. Upper bound G at BL and d_h, and the penalty at the least alpha.
    I upper=G(d.h)+I(vc)*sq(y)+pen(Q,max(a.l,(ALo-I(d.h)).l));
    db=upper.h;ok=vb<-1e-5&&db<-1e-6;
   }
   if(ok){boxes++;maxdepth=max(maxdepth,B.depth);worstV=max(worstV,vb);worstD=max(worstD,db);continue;}
   if(B.depth>=30){cerr<<"failed d="<<d.l<<","<<d.h<<" y="<<y.l<<","<<y.h<<" V="<<vb<<" D="<<db<<endl;abort();}
   auto [l,h]=split(B.x);todo.push_back({l,B.depth+1});todo.push_back({h,B.depth+1});
  }
 }
 I ray=G((AHi-a).h)+pen(Q,a.l);assert(ray.h<1.6);
 cout<<" curve boxes "<<boxes<<" depth "<<maxdepth<<" vertical upper "<<worstV<<" connector upper "<<worstD<<" ray upper "<<ray.h<<endl;
}
int main(){assert(fegetround()==FE_TONEAREST);cout<<setprecision(14);common();auto Q=potential();curve(Q);cout<<"PASS turning-point contour at the equilibrium barrier"<<endl;}
