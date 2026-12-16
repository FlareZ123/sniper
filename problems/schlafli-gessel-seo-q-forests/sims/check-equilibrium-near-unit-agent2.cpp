// Rigorous scalar certificate for the equilibrium-potential near-unit q-SGS theorem.
// g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off check-equilibrium-near-unit-agent2.cpp -lmpfr -lgmp -o check
// Binary64 intervals use outward nextafter for basic operations; all transcendental
// evaluations are MPFR directed at 80 bits then directed to binary64.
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
static inline double dn(double x){assert(isfinite(x));return nextafter(x,-numeric_limits<double>::infinity());}
static inline double up(double x){assert(isfinite(x));return nextafter(x,+numeric_limits<double>::infinity());}
struct I { double l,h; I(double x=0):l(x),h(x){assert(isfinite(x));} I(double a,double b):l(a),h(b){assert(isfinite(a)&&isfinite(b)&&a<=b);} };
static inline I operator+(I x,I y){return I(dn(x.l+y.l),up(x.h+y.h));}
static inline I operator-(I x,I y){return I(dn(x.l-y.h),up(x.h-y.l));}
static inline I operator-(I x){return I(-x.h,-x.l);}
static inline I operator*(I x,I y){double a=x.l*y.l,b=x.l*y.h,c=x.h*y.l,d=x.h*y.h;return I(dn(min({a,b,c,d})),up(max({a,b,c,d})));}
static inline I operator/(I x,I y){assert(y.l>0||y.h<0);return x*I(dn(1/y.h),up(1/y.l));}
static inline I sq(I x){if(x.l>=0)return I(dn(x.l*x.l),up(x.h*x.h));if(x.h<=0)return I(dn(x.h*x.h),up(x.l*x.l));return I(0,up(max(x.l*x.l,x.h*x.h)));}
static inline I rat(int64_t n,int64_t d=1){assert(abs(n)<(1LL<<53)&&d>0&&d<(1LL<<53));if(d==1)return I(double(n));return I(double(n))/I(double(d));}
struct Mp {mpfr_t a,b;Mp(){mpfr_init2(a,80);mpfr_init2(b,80);}~Mp(){mpfr_clear(a);mpfr_clear(b);}};
static thread_local Mp mp;
using Fun=int(*)(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);
static inline double eval(double x,Fun f,mpfr_rnd_t r){mpfr_set_d(mp.a,x,MPFR_RNDN);f(mp.b,mp.a,r);double v=mpfr_get_d(mp.b,r);assert(isfinite(v));return v;}
static inline I mono(I x,Fun f){return I(eval(x.l,f,MPFR_RNDD),eval(x.h,f,MPFR_RNDU));}
static inline I expi(I x){return mono(x,mpfr_exp);}
static inline I logi(I x){assert(x.l>0);return mono(x,mpfr_log);}
static inline I sqrti(I x){assert(x.l>=0);return mono(x,mpfr_sqrt);}
static inline I atani(I x){return mono(x,mpfr_atan);}
static inline I asini(I x){assert(x.l>=-1&&x.h<=1);return mono(x,mpfr_asin);}
static inline I sini(I x){assert(x.l>=0&&x.h<1.57);return mono(x,mpfr_sin);}
static inline I cosi(I x){assert(x.l>=0&&x.h<1.57);return I(eval(x.h,mpfr_cos,MPFR_RNDD),eval(x.l,mpfr_cos,MPFR_RNDU));}
static inline I tani(I x){assert(x.l>=0&&x.h<1.57);return mono(x,mpfr_tan);}
static I pi(){mpfr_const_pi(mp.a,MPFR_RNDD);double l=mpfr_get_d(mp.a,MPFR_RNDD);mpfr_const_pi(mp.a,MPFR_RNDU);return I(l,mpfr_get_d(mp.a,MPFR_RNDU));}
static const I PI=pi(), A=rat(19,10), ZL=rat(78,100), ZH=rat(87,100);
static I ta(I z){return -rat(164,100)-rat(26,10)*(z-ZL);}
static I ar(I z){return rat(245,1000)-rat(1215,1000)*(z-ZL);}
static I Y(I z){return rat(6,5)+rat(10,9)*(z-ZL);}
// bdiff = Phi'(ta+v)-Phi'(ta), stable without large cancellations at v=0.
static I bdiff(I z,I v,I B,I E){I T=ta(z), d=E-1;return logi(1+d/(1+B))+T*B*d/((1+B)*(B+E))+v*E/(B+E);}
static I bval(I z,I v,I B,I E){I a=expi(bdiff(z,v,B,E))-1;return I(max(0.,a.l),max(0.,a.h));}
static I edgegap(I z){I v=ta(z)+A,B=z*expi(A),E=expi(v),d=E-1;return logi(1+d/(1+B))-A*B*d/((1+B)*(B+E))+v*E/(B+E);}
static void root_condition(){
 // For v>=16, bdiff>=2v-5, so normalized arcsin tail <=exp(2.5-16).
 // bdiff is increasing in v, decreasing in z (proved analytically).
 constexpr int N=16000;
 vector<I> vs,Es;vs.reserve(N);Es.reserve(N);
 for(int j=0;j<N;j++){vs.push_back(rat(j,1000));Es.push_back(expi(vs.back()));}
 double worst=-1e9;
 for(int i=780;i<870;i++){
  I zl=rat(i,1000), zh=rat(i+1,1000), B=zh*expi(-ta(zh)); I sum=PI/2;
  for(int j=1;j<N;j++){
   I d=bdiff(zh,vs[j],B,Es[j]);assert(d.l>0);
   double e=expi(-I(d.l)/2).h;sum=sum+I(asini(I(min(1.,e))).h);
  }
  I G=ta(zl)+(2/PI)*rat(1,1000)*sum+expi(rat(5,2)-16);
  worst=max(worst,G.h);assert(G.h<-0.001);
 }
 I eg=edgegap(ZH);assert(eg.l>0.0015);
 cout<<"root condition: 90 intervals, upper "<<worst<<"; edge gap lower "<<eg.l<<endl;
}
static vector<double> Q;
static constexpr int NU=400, NV=3200;
static I hu=rat(1,200), hv=rat(1,200);
static void potential_bounds(){
 // Complete z band: bdiff decreases in z, edgegap decreases in z.
 // Exact cell extrema of F(b,c)=atan((1-c)sqrt(b)/(b+c)) occur at b=c
 // or at endpoint nearer c. Use c lower bound, then bound b on each cell.
 vector<double> BLo(NV),BHi(NV);
 I BL=ZL*expi(-ta(ZL)), BH=ZH*expi(-ta(ZH));
 for(int j=0;j<NV;j++){
  I v0=rat(j,200),v1=rat(j+1,200);
  BLo[j]=(j==0?0:bval(ZH,v0,BH,expi(v0)).l);
  BHi[j]=bval(ZL,v1,BL,expi(v1)).h;
  assert(BLo[j]>=0&&BHi[j]>=BLo[j]);
 }
 double delta=edgegap(ZH).l;
 for(int i=0;i<=NU;i++){
  I C=sqrti(1-expi(-I(delta)-rat(i,200))); double c=C.l;assert(c>0&&c<1);
  I sum=0;
  for(int j=0;j<NV;j++){
   double b=max(BLo[j],min(c,BHi[j]));
   I U=atani((1-I(c))*sqrti(I(b))/(I(b)+I(c)));sum=sum+I(U.h);
  }
  double val=((2/PI)*hv*sum+expi(rat(5,2)-16)).h;
  if(i)val=min(val,Q.back()); // true Q is decreasing in u.
  Q.push_back(val);
 }
 assert(Q.back()<ar(ZH).l);
 cout<<"Q bounds: "<<NU+1<<" left-tail grid points, "<<NV<<" v-cells each; Q0<="<<Q.front()<<" Q(2)<="<<Q.back()<<endl;
}
static I pen(double alpha){assert(alpha>Q.back()); I sum=0;for(int i=0;i<NU&&Q[i]>alpha;i++)sum=sum+I(up(Q[i]-alpha));return hu*sum;}
static void local_vertical(){
 I H=rat(13,20),W=ZH*expi(A),r=(W-1)/(W+1),k=1-sq(r);
 assert((2*cosi(H)-A*r).l>0);
 double worst=-1e9;
 for(int j=0;j<650;j++){
  I hl=rat(j,1000),hr=rat(j+1,1000),sc=(j==0?I(1):sq(sini(hl)/hl));
  I v=k*sq(sini(hr)),f=-logi(1-v)/v;
  I bound=-rat(1,2)+A*k*sc*f/8+atani(r*tani(hr))/(2*hr);
  worst=max(worst,bound.h);assert(bound.h<-0.006);
 }
 I zc=rat(200,243),wm=zc*expi(ar(zc));assert(wm.h<.998);
 assert(tani(rat(7,5)).h<6);
 assert((ar(ZL)*rat(15,28)).h<.25);
 assert((ar(ZL)*logi(I(999))/sq(rat(14,5))).h<.25);
 cout<<"local vertical: 650 h-cells, upper "<<worst<<"; right w upper "<<wm.h<<endl;
}
static I D(I z,I u,I y){
 I w=z*expi(-u),WA=z*expi(A),RA=WA/(1+WA),LA=logi(1+WA),cy=cosi(y),sy=sini(y);
 I den=1+2*w*cy+sq(w),ang=atani(w*sy/(1+w*cy));
 return sq(u+A)-sq(y)+u*(logi(den)/2-LA)-A*(u+A)*RA+y*ang;
}
static I G(I z,I u){I w=z*expi(-u),WA=z*expi(A),RA=WA/(1+WA);return sq(u+A)+u*(logi(1+w)-logi(1+WA))-A*(u+A)*RA;}
struct Box {I z,x;int depth;};
static pair<I,I> split(I a){double mid=(a.l+a.h)/2;assert(mid>a.l&&mid<a.h);return {I(a.l,mid),I(mid,a.h)};}
static void connector(){
 vector<Box> todo={{I(ZL.l,ZH.h),I(0,1),0}};
 int count=0,maxdepth=0;double worst=-1e9;
 while(!todo.empty()){
  Box B=todo.back();todo.pop_back(); I az=ar(B.z),y=Y(B.z),u=-A+(A-az)*B.x;
  u=I(max(u.l,-A.h),min(u.h,-az.l)); I val=D(B.z,u,y)+pen(-u.h);
  if(val.h<-.001){count++;maxdepth=max(maxdepth,B.depth);worst=max(worst,val.h);continue;}
  assert(B.depth<40);
  if((B.z.h-B.z.l)*10>(B.x.h-B.x.l)) {auto [l,h]=split(B.z);todo.push_back({l,B.x,B.depth+1});todo.push_back({h,B.x,B.depth+1});}
  else {auto [l,h]=split(B.x);todo.push_back({B.z,l,B.depth+1});todo.push_back({B.z,h,B.depth+1});}
 }
 cout<<"horizontal connector: "<<count<<" closed boxes, depth "<<maxdepth<<", upper "<<worst<<endl;
 vector<I> zs={I(ZL.l,ZH.h)};count=0;worst=-1e9;
 while(!zs.empty()){
  I z=zs.back();zs.pop_back();I a=ar(z);I g=G(z,-a)+pen(a.l);
  if(g.h<.85){count++;worst=max(worst,g.h);continue;}
  auto [l,h]=split(z);zs.push_back(l);zs.push_back(h);
 }
 cout<<"right-ray tail: "<<count<<" closed z intervals, G+Pi upper "<<worst<<endl;
 assert(tani(I(1)).h<2);
}
int main(){assert(fegetround()==FE_TONEAREST);cout<<setprecision(12);root_condition();potential_bounds();local_vertical();connector();cout<<"PASS equilibrium-potential 87/100 near-unit theorem"<<endl;}
