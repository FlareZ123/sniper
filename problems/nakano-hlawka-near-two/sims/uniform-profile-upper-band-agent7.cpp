// Sharp uniform-profile threshold over upper exponents b in [27/10,P].
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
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
 double width()const{return up(h-l);} double mid()const{return l+(h-l)*0.5;}
 bool pt()const{return l==h;}
};
inline I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}
inline I operator-(I a){return {-a.h,-a.l};}
inline I operator-(I a,I b){return a+(-b);}
inline I operator*(I a,I b){double x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;return {dn(min(min(x,y),min(z,w))),up(max(max(x,y),max(z,w)))};}
inline I operator/(I a,I b){if(b.l<=0&&b.h>=0)throw std::runtime_error("division by zero interval");return a*I(dn(1/b.h),up(1/b.l));}
inline I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
inline I inter(I a,I b){return {max(a.l,b.l),min(a.h,b.h)};}
inline I ab(I a){if(a.l>=0)return a;if(a.h<=0)return -a;return {0,max(-a.l,a.h)};}
inline double maxabs(I a){return max(-a.l,a.h);}
struct MP {
 mpfr_t x,a,z;
 MP(){mpfr_init2(x,80);mpfr_init2(a,80);mpfr_init2(z,80);}
 ~MP(){mpfr_clear(x);mpfr_clear(a);mpfr_clear(z);}
 double pow(double v,double e,mpfr_rnd_t r){if(v==0&&e>0)return 0;if(v==1||e==0)return 1;if(v<=0)throw std::runtime_error("power domain");mpfr_set_d(x,v,MPFR_RNDN);mpfr_set_d(a,e,MPFR_RNDN);mpfr_pow(z,x,a,r);return mpfr_get_d(z,r);}
 I log(double v){mpfr_set_d(x,v,MPFR_RNDN);mpfr_log(z,x,MPFR_RNDD);double l=mpfr_get_d(z,MPFR_RNDD);mpfr_log(z,x,MPFR_RNDU);return {l,mpfr_get_d(z,MPFR_RNDU)};}
} mp;
I pw(I x,I a){if(x.l<0)throw std::runtime_error("negative power base");if(a.l>=0)return {x.l==0?0:mp.pow(x.l,x.l<=1?a.h:a.l,MPFR_RNDD),x.h==0?(a.l>0?0:1):mp.pow(x.h,x.h<=1?a.l:a.h,MPFR_RNDU)};if(a.h<=0)return {mp.pow(x.h,x.h<=1?a.h:a.l,MPFR_RNDD),mp.pow(x.l,x.l<=1?a.l:a.h,MPFR_RNDU)};throw std::runtime_error("power exponent straddles zero");}
I sp(I x,I a){if(a.l<=0)throw std::runtime_error("signed power exponent");if(x.l>=0)return pw(x,a);if(x.h<=0)return -pw(-x,a);return {-pw(I(-x.l),a).h,pw(I(x.h),a).h};}
I ap(I x,I a){return pw(ab(x),a);}
I plog(I x,I a){
 if(x.l<0||a.l<=0)throw std::runtime_error("power-log domain");
 auto val=[&](double v,double e){return v==0?I(0):pw(I(v),I(e))*mp.log(v);};
 I l0=val(x.l,a.l),l1=val(x.h,a.l),h0=val(x.l,a.h),h1=val(x.h,a.h);
 double lo=min(l0.l,l1.l),hi=max(h0.h,h1.h);
 bool maybe=(x.l==0||(I(1)+I(a.l)*mp.log(x.l)).l<=0)
          &&(x.h>0&&(I(1)+I(a.l)*mp.log(x.h)).h>=0);
 if(maybe)lo=min(lo,(-I(3.0/8)/I(a.l)).l);
 return {lo,hi};
}
I splog(I x,I a){if(x.l>=0)return plog(x,a);if(x.h<=0)return -plog(-x,a);return hull(-plog(I(0,-x.l),a),plog(I(0,x.h),a));}
using Box=std::array<I,6>;
struct Eval{I H;std::array<I,6> G;};
const I UPPER(dn(27.0/10),up(177571.0/65536));
const I L0(dn(26037.0/20000),up(26037.0/20000)), B0(dn(27.0/10),up(27.0/10)), SLOPE(dn(33.0/125),up(33.0/125)), PHI(dn(8.0/5),up(8.0/5));
I lower(I b){return L0+SLOPE*(b-B0);}
I exponent(I t,I b){I l=lower(b);return l+t*(PHI-l);}
int order=0;
Eval eval(const Box& b,bool grads){
 I u=b[0],v=b[1],x=b[2],z=b[3],T=b[4],P=b[5],p=inter(exponent(T,P),I(dn(1.3),up(8.0/5))),r=P-p,y=inter(x*z,I(0,1));
 I s1=inter((I(2)+u)/I(3),I(dn(2.0/3),1));
 I s2=inter((I(4)+u*(I(3)*v-I(1)))/I(6),I(0.5,1));
 I s3=inter((I(4)-u*(I(1)+I(3)*v))/I(6),I(0,up(2.0/3)));
 I a=I(1)+x+y,c=I(1)+x-y,d=I(1)-x+y,e=I(1)-x-y;
 a=inter(a,I(1,3));c=inter(c,I(1,2));d=inter(d,I(0,1));e=inter(e,I(-1,1));
 I F=(ap(a,p)+ap(c,p)+ap(d,p)+ap(e,p))*I(.25);
 I B=pw(s1,P)+pw(s2,P),A=I(1)-pw(s3,P);
 I b1=pw(s1,r),b2=pw(s2,r),b3=pw(s3,r);
 std::array<I,3> t{I(1),x,y}; // assign sorted amplitudes to s1,s2,s3; d1>=d2
 if(order==1)t={I(1),y,x}; if(order==2)t={x,y,I(1)};
 I t1=pw(t[0],p),t2=pw(t[1],p),t3=pw(t[2],p),C=b1*t1+b2*t2,D=b3*t3;
 I H=B*(F-D)-A*C;
 Eval out{H,{I(),I(),I(),I(),I(),I()}};
 if(!grads||H.l>0)return out;
 I pm=p-I(1),rm=r-I(1),Pm=P-I(1);
 I fa=sp(a,pm),fc=sp(c,pm),fd=sp(d,pm),fe=sp(e,pm);
 I Fx=p*(fa+fc-fd-fe)*I(.25),Fy=p*(fa-fc+fd-fe)*I(.25);
 I w1=A*b1,w2=A*b2,w3=B*b3;
 I wx=order==0?w2:order==1?w3:w1,wy=order==0?w3:order==1?w2:w2;
 I Hx=B*Fx-p*wx*pw(x,pm),Hy=B*Fy-p*wy*pw(y,pm);
 I Hs1=(F-D)*P*pw(s1,Pm)-A*r*pw(s1,rm)*t1;
 I Hs2=(F-D)*P*pw(s2,Pm)-A*r*pw(s2,rm)*t2;
 I Hs3=P*pw(s3,Pm)*C-B*r*pw(s3,rm)*t3;
 I Hp=B*((plog(ab(a),p)+plog(ab(c),p)+plog(ab(d),p)+plog(ab(e),p))*I(.25)+plog(s3,r)*t3-b3*plog(t[2],p))
      +A*(plog(s1,r)*t1+plog(s2,r)*t2-b1*plog(t[0],p)-b2*plog(t[1],p));
 I Hb=(plog(s1,P)+plog(s2,P))*(F-D)-B*plog(s3,r)*t3+plog(s3,P)*C-A*(plog(s1,r)*t1+plog(s2,r)*t2);
 out.G={Hs1/I(3)+Hs2*(I(3)*v-I(1))/I(6)-Hs3*(I(1)+I(3)*v)/I(6),u*(Hs2-Hs3)*I(.5),Hx+z*Hy,x*Hy,Hp*(PHI-lower(P)),Hb+Hp*SLOPE*(I(1)-T)};
 return out;
}
struct Node{Box b;int depth;};
uint64_t nodes=0,accepted=0,collapses=0,splits=0,centered=0,direct=0,analytic=0;
int maxdepth=0;double mincert=INF;
void report(int part,size_t pending){std::cout<<"part "<<part<<" nodes "<<nodes<<" accepted "<<accepted<<" collapse "<<collapses<<" split "<<splits<<" analytic "<<analytic<<" direct "<<direct<<" centered "<<centered<<" pending "<<pending<<" maxdepth "<<maxdepth<<" mincert "<<std::setprecision(15)<<mincert<<std::endl;}
bool run(int part,int total,uint64_t limit){
 std::vector<Node> st{{{I(double(part)/total,double(part+1)/total),I(0,1),I(0,1),I(0,1),I(0,1),UPPER},0}};
 while(!st.empty()){
  Node n=st.back();st.pop_back();Box b=n.b;++nodes;maxdepth=max(maxdepth,n.depth);
  if(nodes>limit){report(part,st.size());std::cout<<"LIMIT\n";return false;}
  if(nodes%100000==0)report(part,st.size());
  bool done=false;
  for(int pass=0;pass<6;pass++){
   if(order==0&&b[0].l>=9.0/32&&b[0].h<=3.0/8&&b[1].l>=7.0/8&&b[2].l>=63.0/64&&exponent(b[4],b[5]).h<=dn(4.0/3)){++analytic;++accepted;done=true;break;}
   Eval E=eval(b,true);
   if(E.H.l>0){++direct;++accepted;mincert=min(mincert,E.H.l);done=true;break;}
   int collapse=-1;double score=-1;bool useLo=false;
   for(int j=0;j<6;j++)if(!b[j].pt()&&(E.G[j].l>0||E.G[j].h<0)&&(j<4||(j==4&&E.G[j].h<0))){
    double s=b[j].width()*maxabs(E.G[j]);if(s>score){collapse=j;score=s;useLo=E.G[j].l>0;}}
   if(collapse>=0){b[collapse]=I(useLo?b[collapse].l:b[collapse].h);++collapses;continue;}
   Box center=b;for(int j=0;j<6;j++)center[j]=I(b[j].mid());
   I HC=eval(center,false).H,lb=HC;
   for(int j=0;j<6;j++)lb=lb+E.G[j]*(b[j]-center[j]);
   if(lb.l>0){++centered;++accepted;mincert=min(mincert,lb.l);done=true;break;}
   if(HC.h<0){std::cout<<"NEGATIVE center";for(I c:center)std::cout<<" "<<std::setprecision(17)<<c.l;std::cout<<" H "<<HC.l<<" "<<HC.h<<std::endl;return false;}
   int jbest=-1;double best=-1;
   for(int j=0;j<6;j++)if(!b[j].pt()){double s=b[j].width()*maxabs(E.G[j]);if(s>best){best=s;jbest=j;}}
   if(jbest<0||n.depth>=100){std::cout<<"FAIL part "<<part<<" depth "<<n.depth<<" Hc "<<HC.l<<" "<<HC.h<<std::endl;return false;}
   double m=b[jbest].mid();if(!(b[jbest].l<m&&m<b[jbest].h)){std::cout<<"SPLIT PRECISION\n";return false;}
   Box left=b,right=b;left[jbest].h=m;right[jbest].l=m;st.push_back({right,n.depth+1});st.push_back({left,n.depth+1});++splits;done=true;break;
  }
  if(!done)throw std::runtime_error("collapse loop");
 }
 report(part,0);return true;
}
int main(int argc,char**argv){
 assert(std::numeric_limits<double>::is_iec559&&std::fegetround()==FE_TONEAREST);
 int part=argc>1?std::atoi(argv[1]):0,total=argc>2?std::atoi(argv[2]):1;
 assert(total>0&&(total&(total-1))==0&&part>=0&&part<total);
 uint64_t limit=argc>3?std::strtoull(argv[3],nullptr,10):10000000;
 order=argc>4?std::atoi(argv[4]):0;assert(order>=0&&order<=2);
 std::cout<<"upper b in [27/10,P], p in [A(b),8/5], order "<<order<<std::endl;
 for(I b:{B0,I(dn(271.0/100),up(271.0/100))}){
  I w=I(2)*(I(1)-pw(I(15.0/32),b))-pw(I(49.0/32),lower(b));
  assert(w.l>0); std::cout<<"linear lower witness "<<std::setprecision(15)<<w.l<<std::endl;
 }
 if(!run(part,total,limit))return 1;std::cout<<"PASS\n";
}
