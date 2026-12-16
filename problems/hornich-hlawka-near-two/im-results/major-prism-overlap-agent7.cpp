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
} FR,FS,FQ,FQM;
I fr(I x){return FR.eval(ab(x));}
I fs(I x){return FS.eval(ab(x));}
I fp(I x){return ab(x)*fr(x);}
I phi(I x){if(x.l>=0)return FR.eval(x);if(x.h<=0)return -FR.eval(-x);return {-FR.endpoint(-x.l).h,FR.endpoint(x.h).h};}

// Rigorous major-side prism cover. The only heuristic calculations propose centers and diagonals.
using W=std::array<int64_t,3>;using Tri=std::array<W,3>;using Row=std::array<I,2>;
const int64_t DW=123LL*(1LL<<32),DD=4000LL*(1LL<<30),Aden=1LL<<44;
constexpr int signs[4][3]={{1,1,1},{1,-1,-1},{-1,1,-1},{-1,-1,1}};
struct Prism{int64_t dl,dh;Tri w;};
struct Vertex{std::array<I,4> l;std::array<I,3> a;std::array<double,4> ld;std::array<double,3> ad;};
struct Cell{std::array<Vertex,6> v;std::array<double,4> center;};
I qp(I x){return FQ.eval(ab(x));}
I qsp(I x){if(x.l>=0)return FQM.eval(x);if(x.h<=0)return -FQM.eval(-x);return {-FQM.endpoint(-x.l).h,FQM.endpoint(x.h).h};}
double q;
Vertex makev(int64_t dd,W ww){
 Vertex o;I d=I(double(dd))/I(double(DD));I B=I(.5)+d;o.l[0]=I(.5)-d;
 int64_t sum=0;for(int j=0;j<3;j++){assert(ww[j]>0);sum+=ww[j];o.l[j+1]=B*(I(double(ww[j]))/I(double(DW)));}assert(sum==DW);
 for(int j=0;j<4;j++)o.ld[j]=o.l[j].mid();
 double L=o.ld[2]+o.ld[3],xi=(o.ld[0]-o.ld[1])/L,eta=(o.ld[2]-o.ld[3])/L,r=1/(q-1);
 double M=L*std::pow(1+std::pow(L/(1-L),r),-1/r);
 double sig=(L-M)*(1-xi*xi)*(1-eta*eta)*(1-.05*(1-2*L)*(1-2*L));
 double a1=L-sig,a2=(1-L+sig-L*xi*eta)/2;
 int64_t n1=std::llround(Aden*a1),n2=std::llround(Aden*a2),n3=Aden-n1-n2;
 if(min(n1,min(n2,n3))<0)throw std::runtime_error("negative proposal alpha");
 std::array<int64_t,3> n={n1,n2,n3};for(int j=0;j<3;j++){o.ad[j]=std::ldexp(double(n[j]),-44);o.a[j]=I(o.ad[j]);}
 return o;
}
Cell makecell(Prism t){Cell c;c.center.fill(0);for(int k=0;k<2;k++)for(int j=0;j<3;j++){int n=3*k+j;c.v[n]=makev(k?t.dh:t.dl,t.w[j]);for(int i=0;i<4;i++)c.center[i]+=c.v[n].ld[i]/6;}return c;}
// Skip only if a rigorous analytic collar applies to the whole prism.
int analytic(const Prism& t){
 I d=I(double(t.dh))/I(double(DD));I A=I(.5)-d,B=I(.5)+d;
 int64_t amin=DW,bmin=DW,smin=DW,smax=0;
 for(auto w:t.w){amin=min(amin,w[2]);bmin=min(bmin,w[1]);smin=min(smin,w[1]+w[2]);smax=max(smax,w[1]+w[2]);}
 if((B*(I(double(smax))/I(double(DW)))).h<=.0625)return 1;
 I a=I(double(amin))/I(double(DW)),s=I(double(smin))/I(double(DW));
 I rho=I(2)*a/(I(2)-s),eta=s/(I(2)-s);
 I fac=rho*FS.eval(eta),def=I(1)-I(2)/(I(1)+FR.eval(B/A));
 if(def.h<=fac.l)return 2;
 return 0;
}
inline double spd(double x){return std::copysign(std::pow(std::abs(x),q-1),x);}
std::array<double,3> center_proposal(const Cell& c,std::array<double,4> s,const std::array<double,3>& u,int jz,int jw){
 double lo=*std::min_element(s.begin(),s.end()),hi=*std::max_element(s.begin(),s.end());
 for(int k=0;k<28;k++){double m=(lo+hi)*.5,g=0;for(int j=0;j<4;j++)g+=c.center[j]*spd(m-s[j]);if(g>0)hi=m;else lo=m;}
 double h=(lo+hi)*.5;
 std::array<double,6> target;for(int i=0;i<6;i++){target[i]=0;for(int j=0;j<3;j++)target[i]+=c.v[i].ad[j]*std::pow(std::abs(u[j]),q);}
 auto worst=[&](double h){double r=-INF;std::array<double,4> pp;for(int j=0;j<4;j++)pp[j]=std::pow(std::abs(s[j]-h),q);for(int i=0;i<6;i++){double g=-target[i];for(int j=0;j<4;j++)g+=c.v[i].ld[j]*pp[j];r=max(r,g);}return r;};
 if(worst(h)>-1e-10){lo=*std::min_element(s.begin(),s.end());hi=*std::max_element(s.begin(),s.end());for(int k=0;k<38;k++){double l=lo+(hi-lo)/3,r=hi-(hi-lo)/3;if(worst(l)<worst(r))hi=r;else lo=l;}h=(lo+hi)*.5;}
 double sum=0,dz=0,dw=0;for(int i=0;i<4;i++){double a=c.center[i]*std::pow(max(1e-15,std::abs(s[i]-h)),q-2);sum+=a;dz+=a*signs[i][jz]*.5;dw+=a*signs[i][jw]*.5;}
 return {h,dz/sum,dw/sum};
}
struct RNode{Row b;int depth;};
uint64_t total_rows=0,passed_cells=0,failed_cells=0,split_cells=0,cells=0,vertex_cells=0,major_cells=0;double mincert=INF;int maxrdepth=0,maxtdepth=0;
bool rowcheck(const Cell& c,int chart,uint64_t limit){
 int jz=(chart+1)%3,jw=(chart+2)%3;std::vector<RNode> st{{{I(-1,1),I(-1,1)},0}};uint64_t rows=0;
 while(!st.empty()){
  RNode n=st.back();st.pop_back();Row b=n.b;++total_rows;++rows;maxrdepth=max(maxrdepth,n.depth);if(rows>limit||n.depth>48)return false;
  double z=b[0].mid(),w=b[1].mid();std::array<double,3> uc;uc[chart]=1;uc[jz]=z;uc[jw]=w;
  std::array<double,4> sc;for(int i=0;i<4;i++)sc[i]=.5*(signs[i][0]*uc[0]+signs[i][1]*uc[1]+signs[i][2]*uc[2]);
  auto hp=center_proposal(c,sc,uc,jz,jw);I h(hp[0]),hz(hp[1]),hw(hp[2]);
  I dz=b[0]-I(z),dw=b[1]-I(w);std::array<I,3> u;u[chart]=I(1);u[jz]=b[0];u[jw]=b[1];
  std::array<I,3> upow,ucpow;for(int j=0;j<3;j++){upow[j]=qp(u[j]);ucpow[j]=qp(I(uc[j]));}
  I uzgrad=Q*qsp(b[0]),uwgrad=Q*qsp(b[1]);
  std::array<I,4> rp,rcp,rz,rw;
  for(int i=0;i<4;i++){
   I rc=(I(signs[i][0])*I(uc[0])+I(signs[i][1])*I(uc[1])+I(signs[i][2])*I(uc[2]))*I(.5)-h;
   I gz=I(signs[i][jz]*.5)-hz,gw=I(signs[i][jw]*.5)-hw;
   I rr=rc+gz*dz+gw*dw;rp[i]=qp(rr);rcp[i]=qp(rc);I dp=Q*qsp(rr);rz[i]=dp*gz;rw[i]=dp*gw;
  }
  bool all=true;double widthscore[2]={0,0};double cert=INF;
  for(int v=0;v<6;v++){
   const Vertex& a=c.v[v];I K(0),KC(0),Gz=a.a[jz]*uzgrad,Gw=a.a[jw]*uwgrad;
   for(int j=0;j<3;j++){K=K+a.a[j]*upow[j];KC=KC+a.a[j]*ucpow[j];}
   for(int i=0;i<4;i++){K=K-a.l[i]*rp[i];KC=KC-a.l[i]*rcp[i];Gz=Gz-a.l[i]*rz[i];Gw=Gw-a.l[i]*rw[i];}
   if(KC.h<0)return false;
   I MV=KC+Gz*dz+Gw*dw;double lb=max(K.l,MV.l);
   if(lb<=0){all=false;widthscore[0]=max(widthscore[0],b[0].width()*maxabs(Gz));widthscore[1]=max(widthscore[1],b[1].width()*maxabs(Gw));}
   else cert=min(cert,lb);
  }
  if(all){mincert=min(mincert,cert);continue;}
  int j=widthscore[0]>=widthscore[1]?0:1;double mid=b[j].mid();if(!(b[j].l<mid&&mid<b[j].h))return false;
  Row l=b,r=b;l[j].h=mid;r[j].l=mid;st.push_back({r,n.depth+1});st.push_back({l,n.depth+1});
 }return true;
}
Prism root(int dl,int dh){
 assert(0<dl&&dl<dh&&dh<=50);int64_t z=DW/123;return {DD*dl/4000,DD*dh/4000,{{{{117*z,3*z,3*z}},{{60*z,60*z,3*z}},{{41*z,41*z,41*z}}}}};
}
bool split(Prism t,Prism& l,Prism& r){
 int a=0,b=1;__int128 best=-1;
 for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){__int128 s=0;for(int k=0;k<3;k++){__int128 z=t.w[i][k]-t.w[j][k];s+=z*z;}if(s>best){best=s;a=i;b=j;}}
 double wlen=std::sqrt((double)best)/DW,ds=.1*double(t.dh-t.dl)/t.dl;
 l=r=t;
 if(ds>=wlen&&((t.dl+t.dh)%2)==0&&t.dh-t.dl>1){l.dh=r.dl=(t.dl+t.dh)/2;return true;}
 W m;for(int k=0;k<3;k++){if((t.w[a][k]+t.w[b][k])%2)return false;m[k]=(t.w[a][k]+t.w[b][k])/2;}
 l.w[a]=m;r.w[b]=m;return true;
}
struct TNode{Prism t;int depth;};
void stats(const char* type,size_t pending){std::cout<<type<<" cells "<<cells<<" passed "<<passed_cells<<" vertex "<<vertex_cells<<" major "<<major_cells<<" split "<<split_cells<<" rows "<<total_rows<<" pending "<<pending<<" maxrd "<<maxrdepth<<" maxtd "<<maxtdepth<<" mincert "<<std::setprecision(17)<<mincert<<std::endl;}
bool run(int dl,int dh,uint64_t maxcells,uint64_t rowlimit){
 std::vector<TNode> st{{root(dl,dh),0}};
 while(!st.empty()){
  if(cells>=maxcells){stats("LIMIT",st.size());return false;}
  TNode n=st.back();st.pop_back();++cells;maxtdepth=max(maxtdepth,n.depth);
  int an=analytic(n.t);if(an==1){++vertex_cells;continue;}if(an==2){++major_cells;continue;}
  Cell c=makecell(n.t);bool ok=true;for(int i=0;i<3;i++)if(!rowcheck(c,i,rowlimit)){ok=false;break;}
  if(ok)++passed_cells;else{++failed_cells;Prism l,r;if(n.depth>=90||!split(n.t,l,r)){std::cout<<"FAIL weight depth "<<n.depth<<" center ";for(double x:c.center)std::cout<<x<<" ";std::cout<<std::endl;return false;}st.push_back({r,n.depth+1});st.push_back({l,n.depth+1});++split_cells;}
  if(cells%500==0)stats("PROGRESS",st.size());
 }
 stats("PASS",0);return true;
}
int main(int argc,char**argv){assert(std::numeric_limits<double>::is_iec559&&std::fegetround()==FE_TONEAREST);Q=mp.log(3)/mp.log(2);R=I(1)/(Q-I(1));P=R+I(1);S=R-I(1);q=Q.mid();FQ.init(Q);FQM.init(Q-I(1));FR.init(R);FS.init(S);assert(argc>=3);int dl=std::atoi(argv[1]),dh=std::atoi(argv[2]);uint64_t maxcells=argc>3?std::strtoull(argv[3],nullptr,10):1000000,rowlimit=argc>4?std::strtoull(argv[4],nullptr,10):20000;return run(dl,dh,maxcells,rowlimit)?0:1;}
