// Rigorous zero-face inward collar, q=log_2(3), dual power derivative certificate.
// g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math zero_collar.cpp -lmpfr -lgmp
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
#include <gmp.h>
#if __has_include(<mpfr.h>)
#include <mpfr.h>
#else
extern "C" {
using mpfr_prec_t=long; using mpfr_exp_t=long; using mpfr_sign_t=int;
typedef struct { mpfr_prec_t _mpfr_prec; mpfr_sign_t _mpfr_sign; mpfr_exp_t _mpfr_exp; mp_limb_t* _mpfr_d; } __mpfr_struct;
typedef __mpfr_struct mpfr_t[1]; typedef __mpfr_struct* mpfr_ptr; typedef const __mpfr_struct* mpfr_srcptr;
enum mpfr_rnd_t {MPFR_RNDN=0,MPFR_RNDZ=1,MPFR_RNDU=2,MPFR_RNDD=3,MPFR_RNDA=4};
void mpfr_init2(mpfr_ptr,mpfr_prec_t); void mpfr_clear(mpfr_ptr);
int mpfr_set_d(mpfr_ptr,double,mpfr_rnd_t); int mpfr_pow(mpfr_ptr,mpfr_srcptr,mpfr_srcptr,mpfr_rnd_t);
int mpfr_log(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); double mpfr_get_d(mpfr_srcptr,mpfr_rnd_t);
}
#endif
using std::min;using std::max;
static constexpr double INF=std::numeric_limits<double>::infinity();
inline double dn(double x){return std::nextafter(x,-INF);} inline double up(double x){return std::nextafter(x,INF);}
struct I {
 double l,h;
 I(double x=0):l(x),h(x){} I(double l_,double h_):l(l_),h(h_){if(!(l<=h))throw std::runtime_error("bad interval");}
 double width()const{return up(h-l);} double mid()const{return l+(h-l)*.5;}
};
inline I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}
inline I operator-(I a){return {-a.h,-a.l};}
inline I operator-(I a,I b){return a+(-b);}
inline I operator*(I a,I b){double x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;return {dn(min(min(x,y),min(z,w))),up(max(max(x,y),max(z,w)))};}
inline I operator/(I a,I b){if(b.l<=0&&b.h>=0)throw std::runtime_error("division by zero interval");return a*I(dn(1/b.h),up(1/b.l));}
inline I ab(I a){if(a.l>=0)return a;if(a.h<=0)return -a;return {0,max(-a.l,a.h)};}
inline I sq(I a){a=ab(a);return {max(0.,dn(a.l*a.l)),up(a.h*a.h)};}
inline I cube(I a){return sq(a)*a;}
inline double maxabs(I a){return max(-a.l,a.h);}
inline I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
struct MP {
 mpfr_t x,a,z;
 MP(){mpfr_init2(x,96);mpfr_init2(a,96);mpfr_init2(z,96);}
 ~MP(){mpfr_clear(x);mpfr_clear(a);mpfr_clear(z);}
 double pow(double v,double e,mpfr_rnd_t r){if(v==0&&e>0)return 0;if(v==1||e==0)return 1;if(v<=0)throw std::runtime_error("power domain");mpfr_set_d(x,v,MPFR_RNDN);mpfr_set_d(a,e,MPFR_RNDN);mpfr_pow(z,x,a,r);return mpfr_get_d(z,r);}
 I log(double v){mpfr_set_d(x,v,MPFR_RNDN);mpfr_log(z,x,MPFR_RNDD);double l=mpfr_get_d(z,MPFR_RNDD);mpfr_log(z,x,MPFR_RNDU);return {l,mpfr_get_d(z,MPFR_RNDU)};}
 I power(double v,I e){return {pow(v,v<1?e.h:e.l,MPFR_RNDD),pow(v,v<1?e.l:e.h,MPFR_RNDU)};}
} mp;
I Q,P,R,S;
static constexpr int NG=4096,KLO=-1074,KHI=16;
struct FastPower {
 I exponent,c2,c3;std::array<I,NG> tab;std::array<I,KHI-KLO+1> factor;
 void init(I a){exponent=a;c2=a*(a-I(1))/I(2);c3=a*(a-I(1))*(a-I(2))/I(6);
  for(int j=0;j<NG;j++){double b=1.+double(j)/NG;tab[j]=mp.power(b,a);}
  for(int k=KLO;k<=KHI;k++)factor[k-KLO]=mp.power(2,I(k)*a);
 }
 I endpoint(double x) const {
  if(x==0)return I(0);if(x==1)return I(1);if(x<0||!std::isfinite(x))throw std::runtime_error("nonpositive power base");
  int k;double m=std::frexp(x,&k)*2;--k;
  if(k<KLO||k>KHI)return mp.power(x,exponent);
  int j=int((m-1)*NG);assert(0<=j&&j<NG);double b=1.+double(j)/NG;
  double z0=(m-b)/b;I z(max(0.,dn(z0)),up(z0));
  I poly=I(1)+z*(exponent+z*(c2+z*c3));
  double rem=sq(sq(z)).h; // exponents in (0,2): absolute fourth derivative <= 12, so remainder <= z^4
  I res=factor[k-KLO]*tab[j]*(poly+I(-rem,rem));res.l=max(0.,res.l);return res;
 }
 I eval(I x)const{if(x.l<0)throw std::runtime_error("negative power base");I lo=endpoint(x.l);if(x.l==x.h)return lo;return {lo.l,endpoint(x.h).h};}
} FR,FS;
I fr(I x){return FR.eval(ab(x));}
I fs(I x){return FS.eval(ab(x));}
I fp(I x){return ab(x)*fr(x);}
I phi(I x){if(x.l>=0)return FR.eval(x);if(x.h<=0)return -FR.eval(-x);return {-FR.endpoint(-x.l).h,FR.endpoint(x.h).h};}
using Box=std::array<I,4>;
struct AD { I v;std::array<I,4> g;AD(I x=I(0)):v(x){g.fill(I(0));} AD(double x):AD(I(x)){} static AD var(I x,int i){AD a(x);a.g[i]=I(1);return a;} };
AD operator+(AD a,AD b){AD z(a.v+b.v);for(int i=0;i<4;i++)z.g[i]=a.g[i]+b.g[i];return z;}
AD operator-(AD a){AD z(-a.v);for(int i=0;i<4;i++)z.g[i]=-a.g[i];return z;}
AD operator-(AD a,AD b){return a+(-b);}
AD operator*(AD a,AD b){AD z(a.v*b.v);for(int i=0;i<4;i++)z.g[i]=a.g[i]*b.v+a.v*b.g[i];return z;}
AD operator/(AD a,AD b){AD z(a.v/b.v);for(int i=0;i<4;i++)z.g[i]=(a.g[i]-z.v*b.g[i])/b.v;return z;}
AD chain(AD x,I val,I deriv){AD a(val);for(int i=0;i<4;i++)a.g[i]=deriv*x.g[i];return a;}
AD ar(AD x){return chain(x,fr(x.v),R*fs(x.v));} // positive x only
AD as(AD x){return chain(x,fs(x.v),S*fs(x.v)/x.v);} // positive x only
AD ap(AD x){return chain(x,fp(x.v),P*phi(x.v));}
AD aph(AD x){return chain(x,phi(x.v),R*fs(x.v));}

I Ei,Ray;
struct Data{std::array<I,3>w,g,z,ls;I u;};
AD first(const Box& box,int chart,Data* data=nullptr){
 AD a=AD::var(box[0],0),theta=AD::var(box[1],1),b=.5-a,t=a/(1-a),v=ar(t),vs=as(t);
 std::array<AD,3> row;row[chart]=AD(1);row[(chart+1)%3]=AD::var(box[2],2);row[(chart+2)%3]=AD::var(box[3],3);
 AD u=row[0],v1=row[1],v2=row[2];
 std::array<AD,3> w={a,b,.5},g={1-2*theta*v,1+theta*(v-vs),-1+theta*(v+vs)},z={u+v1,u+v2,-u-2*a*v1-2*b*v2};
 std::array<AD,3> ls={-a,-b-(1-theta)*.5,-theta*.5};
 AD H=ap(u);for(int i=0;i<3;i++){H=H-AD(P)*u*aph(z[i])+AD(R)*g[i]*ap(z[i]);if(data){data->w[i]=w[i].v;data->g[i]=g[i].v;data->z[i]=z[i].v;data->ls[i]=ls[i].v;}}
 if(data)data->u=u.v;return H;
}
I second(const Data& d,I ep){
 I out(0);for(int i=0;i<3;i++){
  I w=d.w[i],g=d.g[i],z=d.z[i],ls=d.ls[i],ns=ls*d.u,os=ls+g,ons=ns+d.u;
  I di=ns-ls*z,doo=ons-os*z;
  I il=w+I(ep.l)*ls,ih=w+I(ep.h)*ls,ol=w+I(ep.l)*os,oh=w+I(ep.h)*os,li=hull(il,ih),lo=hull(ol,oh);
  if(li.l<=0||lo.l<=0)return I(-INF,INF);
  I xi=hull(z+I(ep.l)*di/il,z+I(ep.h)*di/ih),xo=hull(z+I(ep.l)*doo/ol,z+I(ep.h)*doo/oh);
  out=out+sq(w*di)/cube(li)*fs(xi)-sq(w*doo)/cube(lo)*fs(xo);
 }return out;
}
// All following ray bounds are divided by p*r. u=1, |v_i|<=Ray.
struct RayData{std::array<I,3>w,k,d,s0,ss;};
RayData raydata(I a){
 I b=I(.5)-a,t=a/(I(1)-a),v=fr(t),vs=fs(t);
 return {{a,b,I(.5)},{-I(2)*v,v-vs,v+vs-I(1)},{-I(2)*v,v-vs,v+vs},{I(1)-a,a,I(-1)},{I(0),I(.5),I(.5)}};
}
// Ray curvature and epsilon derivative of H_hv/(p*r) at ray, i=1,2.
struct RB{I R0,C1,C2;};
RB ray_h(const RayData& d,I ep,I theta){
 I h=ep*theta,A=(I(1)-h)*I(.5),B=(I(1)+h)*I(.5),Y=B/A;
 I YS=fs(Y);I R0=YS/(I(4)*cube(A));
 I CY=(S*YS/Y*theta/(I(2)*sq(A))/sq(A)+YS*theta/cube(A))*I(.5); // d_eps [Y^s/(2 A^2)]
 std::array<I,3> Zp;
 for(int i=0;i<3;i++){
  I w=d.w[i],k=d.k[i],s0=w+ep*d.s0[i],si=s0+h*d.ss[i],al=si+h*k;
  if(al.l<=0||si.l<=0)throw std::runtime_error("ray nonpositive alpha");
  I X=si/al,XS=fs(X),alp=d.s0[i]+theta*(d.ss[i]+k);
  R0=R0-sq(s0*k)*XS/cube(al);
  // X'= -theta*k*w/alpha^2, exact cancellation of terms proportional to eps.
  Zp[i]=k*XS/sq(al)*(d.s0[i]-s0*S*theta*k*w/(al*si)-I(2)*s0*alp/al);
 }
 return {R0,Zp[0]+Zp[2]+CY,Zp[1]+Zp[2]+CY};
}
// Integrated row Hessian K_i/epsilon; eta in [0,1] parametrizes output perspective.
std::array<I,3> ray_K(const RayData& d,I ep,I theta,I v1,I v2,int parts){
 I a=d.w[0],b=d.w[1],h=ep*theta;std::array<I,3> l={a*(I(1)-ep),b*(I(1)-ep)-(ep-h)*I(.5),(I(1)-h)*I(.5)};
 std::array<I,3> g={I(1)+theta*d.d[0],I(1)+theta*d.d[1],I(-1)+theta*d.d[2]};
 std::array<I,3> f={l[0]+a*v1,l[1]+b*v2,-(I(1)+h)*I(.5)-a*v1-b*v2};
 std::array<I,3> out={I(0),I(0),I(0)};
 for(int i=0;i<3;i++){
  // Ratio F/L fractional-linear in eta: range hull of endpoints.
  for(int j=0;j<parts;j++){
   I zl=ep*I(double(j)/parts),zh=ep*I(double(j+1)/parts),ll=l[i]+zl*g[i],lh=l[i]+zh*g[i],L=hull(ll,lh);
   if(L.l<=0)throw std::runtime_error("ray L");
   I X=hull((f[i]+zl)/ll,(f[i]+zh)/lh);
   if((i<2&&X.l<=0)||(i==2&&X.h>=0))throw std::runtime_error("ray sign");
   I ax=ab(X),term=fs(ax)*(R*g[i]-S*(i==2?I(-1):I(1))/ax)/sq(L);
   out[i]=out[i]+term/I(parts);
  }
 }
 return out;
}
// certify all parameters in a block by a fixed lower eigenvalue and upper gradient norm.
// For any x>=0, lambda_min>=mu iff diag>mu and determinant positive.
bool ray_block(I a,int nt,int ne,int nv,int nz,double &ratio){
 RayData d=raydata(a);double rmin=INF;std::vector<double> cs(nt),mus(nt);ratio=0;
 for(int j=0;j<nt;j++){
  double cnorm=0,mu=INF;
  for(int k=0;k<ne;k++){
   I theta(double(j)/nt,double(j+1)/nt),ep=Ei*I(double(k)/ne,double(k+1)/ne);ep.l=max(0.,ep.l);
   auto rb=ray_h(d,ep,theta);rmin=min(rmin,rb.R0.l);cnorm=max(cnorm,(sq(a*rb.C1)+sq(d.w[1]*rb.C2)).h);
   for(int v=0;v<nv;v++)for(int w=0;w<nv;w++){
    I v1=Ray*I(2.*v/nv-1.,2.*(v+1)/nv-1.),v2=Ray*I(2.*w/nv-1.,2.*(w+1)/nv-1.);
    auto K=ray_K(d,ep,theta,v1,v2,nz);I h11=sq(a)*(K[0]+K[2]),h22=sq(d.w[1])*(K[1]+K[2]),h12=a*d.w[1]*K[2];
    double x=h11.l,y=h22.l,z=maxabs(h12);if(x<=0||y<=0){ratio=INF;return false;}
    I disc=sq(I(x)-I(y))+I(4)*sq(I(z));double root=up(std::sqrt(disc.h));
    double lower=((I(x)+I(y)-I(root))*I(.5)).l;
    if(lower<=0){ratio=INF;return false;}mu=min(mu,lower);
   }
  }
  cs[j]=up(std::sqrt(cnorm));mus[j]=mu;
 }
 if(rmin<=0){ratio=INF;return false;}
 I sum(0);for(int j=0;j<nt;j++){
  I m0=(j?sum/I(j):I(cs[j]));sum=sum+I(cs[j]);I m1=sum/I(j+1);double c=max(m0.h,m1.h);
  ratio=max(ratio,(Ei*sq(I(c))/(I(rmin)*I(mus[j]))).h);
 }
 return ratio<1;
}
struct Node{Box b;int depth;};
uint64_t nodes=0,accepted=0,discarded=0,hpos=0,split=0,ray=0;int maxdepth=0;double mincert=INF;
bool accept(const Box& b,int chart,std::array<double,4>& score,double& lb){
 Data d;AD h=first(b,chart,&d);Box c;for(int i=0;i<4;i++)c[i]=I(b[i].mid());
 I mv=first(c,chart).v;for(int i=0;i<4;i++){I dx=b[i]-c[i];mv=mv+h.g[i]*dx;score[i]=maxabs(h.g[i])*b[i].width();}
 double low=max(0.,max(h.v.l,mv.l)); // H1>=0 from endpoint gradient and major face
 for(int parts: {1,4,16,64}){
  double min2=INF;bool fail=false;I remainder(0);
  for(int j=0;j<parts;j++){
   I ep=Ei*I(double(j)/parts,double(j+1)/parts);ep.l=max(0.,ep.l);
   double lower=(P*R*second(d,ep)).l;min2=min(min2,lower);
   if(min2==-INF){fail=true;break;}
   I weight=I(1)/I(parts)*(I(1)-I(2*j+1)/I(2*parts));
   remainder=remainder+weight*I(min(0.,lower));
  }
  if(fail)continue;
  if(min2>=0){++hpos;lb=low;return true;}
  lb=(I(low)+Ei*remainder).l;if(lb>=0)return true;
 }
 return false;
}
void stats(const char* type,int chart,size_t pending){std::cout<<type<<" chart "<<chart<<" nodes "<<nodes<<" accepted "<<accepted<<" ray "<<ray<<" positiveH2 "<<hpos<<" split "<<split<<" pending "<<pending<<" maxdepth "<<maxdepth<<" mincert "<<std::setprecision(17)<<mincert<<std::endl;}
bool run(int chart,I alo,I ahi,uint64_t limit){
 std::vector<Node> st{{{I(alo.l,ahi.h),I(0,1),I(-1,1),I(-1,1)},0}};
 while(!st.empty()){
  Node n=st.back();st.pop_back();++nodes;maxdepth=max(maxdepth,n.depth);
  if(nodes>limit){stats("LIMIT",chart,st.size()+1);return false;}
  if(chart==0&&maxabs(n.b[2])<=Ray.l&&maxabs(n.b[3])<=Ray.l){++ray;continue;}
  std::array<double,4> score;double lb=0;
  if(accept(n.b,chart,score,lb)){++accepted;mincert=min(mincert,lb);continue;}
  int j=0;double best=-1;
  for(int i=0;i<4;i++){
   double scale=(i==0?.2:(i==1?1.:2.));double s=n.b[i].width()/scale;s*=1.+std::min(4.,score[i]);if(s>best){best=s;j=i;}
  }
  double m=n.b[j].mid();if(n.depth>100||!(n.b[j].l<m&&m<n.b[j].h)){
   stats("FAIL",chart,st.size());for(I x:n.b)std::cerr<<'['<<x.l<<','<<x.h<<"] ";std::cerr<<"lb "<<lb<<'\n';return false;}
  Node l=n,r=n;l.b[j].h=m;r.b[j].l=m;l.depth=r.depth=n.depth+1;st.push_back(r);st.push_back(l);++split;
  if(nodes%100000==0)stats("PROGRESS",chart,st.size());
 }
 stats("PASS",chart,0);return true;
}
int main(int argc,char** argv){assert(std::numeric_limits<double>::is_iec559&&std::fegetround()==FE_TONEAREST);Q=mp.log(3)/mp.log(2);R=I(1)/(Q-I(1));P=R+I(1);S=R-I(1);FR.init(R);FS.init(S);Ei=I(1)/I(80);Ray=I(1)/I(32);int chart=argc>1?std::atoi(argv[1]):0;int n=argc>2?std::atoi(argv[2]):64;
 I alo=I(1)/I(20),ahi=I(1)/I(4);
 if(chart<0){int nt=argc>3?std::atoi(argv[3]):64,ne=argc>4?std::atoi(argv[4]):8,nv=argc>5?std::atoi(argv[5]):4,nz=argc>6?std::atoi(argv[6]):8;int start=argc>7?std::atoi(argv[7]):0,end=argc>8?std::atoi(argv[8]):n;assert((nt&(nt-1))==0&&(ne&(ne-1))==0&&(nv&(nv-1))==0&&(nz&(nz-1))==0&&(n&(n-1))==0);
 double mx=0;for(int j=start;j<end;j++){I a=alo+(ahi-alo)*I(double(j)/n,double(j+1)/n);double ratio;bool ok=ray_block(a,nt,ne,nv,nz,ratio);std::cout<<"ray "<<j<<" "<<std::setprecision(10)<<a.l<<" "<<a.h<<" ratio "<<ratio<<" "<<(ok?"PASS":"FAIL")<<std::endl;if(!ok)return 1;mx=max(mx,ratio);}std::cout<<"RAY PASS maxratio "<<mx<<std::endl;return 0;}
 return run(chart,alo,ahi,argc>2?std::strtoull(argv[2],nullptr,10):10000000)?0:1;
}
