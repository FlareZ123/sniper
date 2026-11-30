// Rigorous interval certificate (MPFR directed powers, outward binary64 arithmetic).
// Build: g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math file.cpp -lmpfr -lgmp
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
// Public MPFR ABI for environments with runtime library but no development header.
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
// Exponent interval has fixed sign. All inputs are exact binary64 endpoints.
I pw(I x,I a){if(x.l<0)throw std::runtime_error("negative power base");if(a.l>0)return {mp.pow(x.l,x.l<=1?a.h:a.l,MPFR_RNDD),mp.pow(x.h,x.h<=1?a.l:a.h,MPFR_RNDU)};if(a.h<0)return {mp.pow(x.h,x.h<=1?a.h:a.l,MPFR_RNDD),mp.pow(x.l,x.l<=1?a.l:a.h,MPFR_RNDU)};throw std::runtime_error("power exponent straddles zero");}
I sp(I x,I a){if(a.l<=0)throw std::runtime_error("signed power exponent");if(x.l>=0)return pw(x,a);if(x.h<=0)return -pw(-x,a);return {-pw(I(-x.l),a).h,pw(I(x.h),a).h};}
I ap(I x,I a){return pw(ab(x),a);}
// Directed interval checker for a tetrahedral weight cover, with common affine center on each row box.
// Approximate alpha coefficients and center/gradient choices are proposals only.
using V=std::array<int64_t,4>;using Tet=std::array<V,4>;using Row=std::array<I,2>;
const int64_t D=240LL*(1LL<<24),Aden=1LL<<44;
I Q,QM;double q;
constexpr int signs[4][3]={{1,1,1},{1,-1,-1},{-1,1,-1},{-1,-1,1}};
struct Vertex{std::array<I,4> l;std::array<I,3> a;std::array<double,4> ld;std::array<double,3> ad;};
Vertex makev(V v){
 Vertex o;for(int j=0;j<4;j++){o.l[j]=I(double(v[j]))/I(double(D));o.ld[j]=double(v[j])/D;}
 double d=o.ld[2]+o.ld[3],xi=(o.ld[0]-o.ld[1])/d,eta=(o.ld[2]-o.ld[3])/d,r=1/(q-1);
 double M=d*std::pow(1+std::pow(d/(1-d),r),-1/r);
 double sig=(d-M)*(1-xi*xi)*(1-eta*eta)*(1-.05*(1-2*d)*(1-2*d));
 double a1=d-sig,a2=(1-d+sig-d*xi*eta)/2;
 int64_t n1=std::llround(Aden*a1),n2=std::llround(Aden*a2),n3=Aden-n1-n2;
 if(min(n1,min(n2,n3))<0)throw std::runtime_error("negative proposal alpha");
 std::array<int64_t,3> n={n1,n2,n3};for(int j=0;j<3;j++){o.ad[j]=std::ldexp(double(n[j]),-44);o.a[j]=I(o.ad[j]);}
 return o;
}
struct Cell{std::array<Vertex,4> v;std::array<double,4> center;};
Cell makecell(Tet t){Cell c;c.center.fill(0);for(int j=0;j<4;j++){c.v[j]=makev(t[j]);for(int i=0;i<4;i++)c.center[i]+=.25*c.v[j].ld[i];}return c;}
inline double spd(double x){return std::copysign(std::pow(std::abs(x),q-1),x);}
std::array<double,3> center_proposal(const Cell& c,std::array<double,4> s,const std::array<double,3>& u,int jz,int jw){
 double lo=*std::min_element(s.begin(),s.end()),hi=*std::max_element(s.begin(),s.end());
 for(int k=0;k<28;k++){double m=(lo+hi)*.5,g=0;for(int j=0;j<4;j++)g+=c.center[j]*spd(m-s[j]);if(g>0)hi=m;else lo=m;}
 double h=(lo+hi)*.5;
 // If average-weight center fails at midpoint, search for a common feasible center by minimizing maximum vertex deficit.
 std::array<double,4> target;for(int i=0;i<4;i++){target[i]=0;for(int j=0;j<3;j++)target[i]+=c.v[i].ad[j]*std::pow(std::abs(u[j]),q);}
 auto worst=[&](double h){double r=-INF;for(int i=0;i<4;i++){double g=-target[i];for(int j=0;j<4;j++)g+=c.v[i].ld[j]*std::pow(std::abs(s[j]-h),q);r=max(r,g);}return r;};
 if(worst(h)>-1e-10){lo=*std::min_element(s.begin(),s.end());hi=*std::max_element(s.begin(),s.end());for(int k=0;k<35;k++){double l=lo+(hi-lo)/3,r=hi-(hi-lo)/3;if(worst(l)<worst(r))hi=r;else lo=l;}h=(lo+hi)*.5;}
 double sum=0,dz=0,dw=0;for(int i=0;i<4;i++){double a=c.center[i]*std::pow(max(1e-15,std::abs(s[i]-h)),q-2);sum+=a;dz+=a*signs[i][jz]*.5;dw+=a*signs[i][jw]*.5;}
 return {h,dz/sum,dw/sum};
}
struct RNode{Row b;int depth;};
uint64_t total_rows=0,passed_cells=0,failed_cells=0,split_cells=0;double mincert=INF;int maxrdepth=0,maxtdepth=0;
bool rowcheck(const Cell& c,int chart,uint64_t limit){
 int jz=(chart+1)%3,jw=(chart+2)%3;std::vector<RNode> st{{{I(-1,1),I(-1,1)},0}};uint64_t rows=0;
 while(!st.empty()){
  RNode n=st.back();st.pop_back();Row b=n.b;++total_rows;++rows;maxrdepth=max(maxrdepth,n.depth);if(rows>limit||n.depth>42)return false;
  double z=b[0].mid(),w=b[1].mid();std::array<double,3> uc;uc[chart]=1;uc[jz]=z;uc[jw]=w;
  std::array<double,4> sc;for(int i=0;i<4;i++)sc[i]=.5*(signs[i][0]*uc[0]+signs[i][1]*uc[1]+signs[i][2]*uc[2]);
  auto hp=center_proposal(c,sc,uc,jz,jw);I h(hp[0]),hz(hp[1]),hw(hp[2]);
  // Treat proposal affine coefficients as exact binary64, recompute all residuals outward.
  I dz=b[0]-I(z),dw=b[1]-I(w);std::array<I,3> u;u[chart]=I(1);u[jz]=b[0];u[jw]=b[1];
  std::array<I,3> upow,ucpow;for(int j=0;j<3;j++){upow[j]=ap(u[j],Q);ucpow[j]=ap(I(uc[j]),Q);}
  I uzgrad=Q*sp(b[0],QM),uwgrad=Q*sp(b[1],QM);
  std::array<I,4> rp,rcp,rz,rw;
  for(int i=0;i<4;i++){
   I rc=(I(signs[i][0])*I(uc[0])+I(signs[i][1])*I(uc[1])+I(signs[i][2])*I(uc[2]))*I(.5)-h;
   I gz=I(signs[i][jz]*.5)-hz,gw=I(signs[i][jw]*.5)-hw;
   I r=rc+gz*dz+gw*dw;rp[i]=ap(r,Q);rcp[i]=ap(rc,Q);I dp=Q*sp(r,QM);rz[i]=dp*gz;rw[i]=dp*gw;
  }
  bool all=true;double widthscore[2]={0,0};double cert=INF;
  for(int v=0;v<4;v++){
   const Vertex& a=c.v[v];I K(0),KC(0),Gz=a.a[jz]*uzgrad,Gw=a.a[jw]*uwgrad;
   for(int j=0;j<3;j++){K=K+a.a[j]*upow[j];KC=KC+a.a[j]*ucpow[j];}
   for(int i=0;i<4;i++){K=K-a.l[i]*rp[i];KC=KC-a.l[i]*rcp[i];Gz=Gz-a.l[i]*rz[i];Gw=Gw-a.l[i]*rw[i];}
   // At the center a negative gap for this proposed common center triggers weight subdivision.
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
// Exact rational roots: sorted lambda, min>= (1-k)/4, max<= (1+k)/4, largest Walsh >= s.
// k=4/5, s=1/10. Use difference coordinates x,y,z scaled by D.
V weights(std::array<int64_t,3> a){auto [x,y,z]=a;int64_t n=D-x-2*y-3*z;if(n%4)throw std::runtime_error("root denominator");int64_t d=n/4;V v={d+x+y+z,d+y+z,d+z,d};assert(v[0]+v[1]+v[2]+v[3]==D);return v;}
std::vector<Tet> roots(){std::vector<Tet> out;int64_t k=D*4/5,s=D/10;for(int flip=0;flip<2;flip++){
 std::array<std::array<int64_t,3>,3> V0={{{k/3,0,0},{0,k/2,0},{k/4,0,k/4}}},W0;
 for(int j=0;j<3;j++){auto a=V0[j];int64_t den=a[0]+2*a[1]+a[2];for(int i=0;i<3;i++){__int128 num=(__int128)a[i]*s;assert(num%den==0);W0[j][i]=num/den;}}
 std::array<V,3> v,w;for(int j=0;j<3;j++){if(flip){std::swap(V0[j][0],V0[j][2]);std::swap(W0[j][0],W0[j][2]);}v[j]=weights(V0[j]);w[j]=weights(W0[j]);}
 out.push_back({w[0],w[1],w[2],v[2]});out.push_back({w[0],w[1],v[1],v[2]});out.push_back({w[0],v[0],v[1],v[2]});
 }return out;}
bool split(Tet t,Tet& l,Tet& r){int a=0,b=1;__int128 best=-1;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){__int128 s=0;for(int k=0;k<4;k++){__int128 z=t[i][k]-t[j][k];s+=z*z;}if(s>best){best=s;a=i;b=j;}}V m;for(int k=0;k<4;k++){if((t[a][k]+t[b][k])%2)return false;m[k]=(t[a][k]+t[b][k])/2;}l=r=t;l[a]=m;r[b]=m;return true;}
struct TNode{Tet t;int depth;};
bool run(int root,uint64_t maxcells,uint64_t rowlimit){std::vector<TNode> st{{roots().at(root),0}};uint64_t cells=0;while(!st.empty()){
 TNode n=st.back();st.pop_back();++cells;maxtdepth=max(maxtdepth,n.depth);if(cells>maxcells){std::cout<<"LIMIT pending "<<st.size()<<std::endl;return false;}
 Cell c=makecell(n.t);bool ok=true;for(int i=0;i<3;i++)if(!rowcheck(c,i,rowlimit)){ok=false;break;}
 if(ok)++passed_cells;else{++failed_cells;Tet l,r;if(n.depth>=50||!split(n.t,l,r)){std::cout<<"FAIL weight depth "<<n.depth<<" center ";for(double x:c.center)std::cout<<x<<" ";std::cout<<std::endl;return false;}st.push_back({r,n.depth+1});st.push_back({l,n.depth+1});++split_cells;}
 if(cells%25==0)std::cout<<"root "<<root<<" cells "<<cells<<" passed "<<passed_cells<<" split "<<split_cells<<" rows "<<total_rows<<" pending "<<st.size()<<" maxrd "<<maxrdepth<<" maxtd "<<maxtdepth<<" mincert "<<std::setprecision(15)<<mincert<<std::endl;
 }std::cout<<"PASS root "<<root<<" cells "<<cells<<" passed "<<passed_cells<<" split "<<split_cells<<" rows "<<total_rows<<" pending 0 maxrd "<<maxrdepth<<" maxtd "<<maxtdepth<<" mincert "<<std::setprecision(15)<<mincert<<std::endl;return true;}
int main(int argc,char**argv){assert(std::numeric_limits<double>::is_iec559&&std::fegetround()==FE_TONEAREST);Q=mp.log(3)/mp.log(2);QM=Q-I(1);q=Q.mid();int root=argc>1?std::atoi(argv[1]):0;uint64_t maxcells=argc>2?std::strtoull(argv[2],nullptr,10):100000,rowlimit=argc>3?std::strtoull(argv[3],nullptr,10):20000;return run(root,maxcells,rowlimit)?0:1;}
