// Rigorous outward-rounded four-ball shell checker at q=log_2(3).
// Weight shell: k0 <= max(3*x+2*y+z,x+2*y+3*z) <= k1, sorted differences.
// g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math file.cpp -lmpfr -lgmp
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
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
inline double maxabs(I a){return max(-a.l,a.h);}
struct MP {
 mpfr_t x,a,z;
 MP(){mpfr_init2(x,96);mpfr_init2(a,96);mpfr_init2(z,96);}
 ~MP(){mpfr_clear(x);mpfr_clear(a);mpfr_clear(z);}
 double pow(double v,double e,mpfr_rnd_t r){if(v==0&&e>0)return 0;if(v==1||e==0)return 1;if(v<=0)throw std::runtime_error("power domain");mpfr_set_d(x,v,MPFR_RNDN);mpfr_set_d(a,e,MPFR_RNDN);mpfr_pow(z,x,a,r);return mpfr_get_d(z,r);}
 I log(double v){mpfr_set_d(x,v,MPFR_RNDN);mpfr_log(z,x,MPFR_RNDD);double l=mpfr_get_d(z,MPFR_RNDD);mpfr_log(z,x,MPFR_RNDU);return {l,mpfr_get_d(z,MPFR_RNDU)};}
} mp;
I Q,QM;double q;
// Exact base-two scaling: 2^q=3, 2^(q-1)=3/2. Taylor on dyadic mantissas.
// For 0<=z<=1/4096 and 0<=a<=2, fourth-order remainder of (1+z)^a
// after cubic Taylor is <= z^4 (derivative factor <= 12/24).
static constexpr int NG=4096, KLO=-1074,KHI=16;
struct FastPower {
 I exponent,c2,c3;std::array<I,NG> tab;std::array<I,KHI-KLO+1> factor;
 void init(I a,double scale){exponent=a;c2=a*(a-I(1))/I(2);c3=a*(a-I(1))*(a-I(2))/I(6);
  for(int j=0;j<NG;j++){double b=1.+double(j)/NG;tab[j]=I(mp.pow(b,a.l,MPFR_RNDD),mp.pow(b,a.h,MPFR_RNDU));}
  for(int k=KLO;k<=KHI;k++)factor[k-KLO]=I(mp.pow(scale,k,MPFR_RNDD),mp.pow(scale,k,MPFR_RNDU));
 }
 I endpoint(double x) const {
  if(x==0)return I(0);if(x==1)return I(1);if(x<0||!std::isfinite(x))throw std::runtime_error("nonpositive power base");
  int k;double m=std::frexp(x,&k)*2;--k;
  if(k<KLO||k>KHI){return I(mp.pow(x,x<=1?exponent.h:exponent.l,MPFR_RNDD),mp.pow(x,x<=1?exponent.l:exponent.h,MPFR_RNDU));}
  int j=int((m-1)*NG);assert(0<=j&&j<NG);double b=1.+double(j)/NG;
  double z0=(m-b)/b;I z(max(0.,dn(z0)),up(z0));
  I poly=I(1)+z*(exponent+z*(c2+z*c3));
  I z2=z*z;double rem=(z2*z2).h;
  I res=factor[k-KLO]*tab[j]*(poly+I(-rem,rem));res.l=max(0.,res.l);return res;
 }
 I eval(I x)const{if(x.l<0)throw std::runtime_error("negative power base");I lo=endpoint(x.l);if(x.l==x.h)return lo;return {lo.l,endpoint(x.h).h};}
} FQ,FR;
I ap(I x){return FQ.eval(ab(x));}
I sp(I x){if(x.l>=0)return FR.eval(x);if(x.h<=0)return -FR.eval(-x);return {-FR.endpoint(-x.l).h,FR.endpoint(x.h).h};}
// All untrusted center and coefficient proposals are ordinary binary64. Only enclosures certify.
using V=std::array<int64_t,4>;using Tet=std::array<V,4>;using Row=std::array<I,2>;
const int64_t D=1200LL*(1LL<<32),Aden=1LL<<44;
constexpr int signs[4][3]={{1,1,1},{1,-1,-1},{-1,1,-1},{-1,-1,1}};
struct Vertex{std::array<I,4> l;std::array<I,3> a;std::array<double,4> ld;std::array<double,3> ad;};
Vertex makev(V v){
 Vertex o;int64_t sum=0;for(int j=0;j<4;j++){assert(v[j]>=0);sum+=v[j];o.l[j]=I(double(v[j]))/I(double(D));o.ld[j]=double(v[j])/D;}assert(sum==D);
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
 std::array<double,4> target;for(int i=0;i<4;i++){target[i]=0;for(int j=0;j<3;j++)target[i]+=c.v[i].ad[j]*std::pow(std::abs(u[j]),q);}
 auto worst=[&](double h){double r=-INF;for(int i=0;i<4;i++){double g=-target[i];for(int j=0;j<4;j++)g+=c.v[i].ld[j]*std::pow(std::abs(s[j]-h),q);r=max(r,g);}return r;};
 if(worst(h)>-1e-10){lo=*std::min_element(s.begin(),s.end());hi=*std::max_element(s.begin(),s.end());for(int k=0;k<35;k++){double l=lo+(hi-lo)/3,r=hi-(hi-lo)/3;if(worst(l)<worst(r))hi=r;else lo=l;}h=(lo+hi)*.5;}
 double sum=0,dz=0,dw=0;for(int i=0;i<4;i++){double a=c.center[i]*std::pow(max(1e-15,std::abs(s[i]-h)),q-2);sum+=a;dz+=a*signs[i][jz]*.5;dw+=a*signs[i][jw]*.5;}
 return {h,dz/sum,dw/sum};
}
struct RNode{Row b;int depth;};
uint64_t total_rows=0,passed_cells=0,failed_cells=0,split_cells=0,cells=0;double mincert=INF;int maxrdepth=0,maxtdepth=0;
bool rowcheck(const Cell& c,int chart,uint64_t limit){
 int jz=(chart+1)%3,jw=(chart+2)%3;std::vector<RNode> st{{{I(-1,1),I(-1,1)},0}};uint64_t rows=0;
 while(!st.empty()){
  RNode n=st.back();st.pop_back();Row b=n.b;++total_rows;++rows;maxrdepth=max(maxrdepth,n.depth);if(rows>limit||n.depth>42)return false;
  double z=b[0].mid(),w=b[1].mid();std::array<double,3> uc;uc[chart]=1;uc[jz]=z;uc[jw]=w;
  std::array<double,4> sc;for(int i=0;i<4;i++)sc[i]=.5*(signs[i][0]*uc[0]+signs[i][1]*uc[1]+signs[i][2]*uc[2]);
  auto hp=center_proposal(c,sc,uc,jz,jw);I h(hp[0]),hz(hp[1]),hw(hp[2]);
  I dz=b[0]-I(z),dw=b[1]-I(w);std::array<I,3> u;u[chart]=I(1);u[jz]=b[0];u[jw]=b[1];
  std::array<I,3> upow,ucpow;for(int j=0;j<3;j++){upow[j]=ap(u[j]);ucpow[j]=ap(I(uc[j]));}
  I uzgrad=Q*sp(b[0]),uwgrad=Q*sp(b[1]);
  std::array<I,4> rp,rcp,rz,rw;
  for(int i=0;i<4;i++){
   I rc=(I(signs[i][0])*I(uc[0])+I(signs[i][1])*I(uc[1])+I(signs[i][2])*I(uc[2]))*I(.5)-h;
   I gz=I(signs[i][jz]*.5)-hz,gw=I(signs[i][jw]*.5)-hw;
   I r=rc+gz*dz+gw*dw;rp[i]=ap(r);rcp[i]=ap(rc);I dp=Q*sp(r);rz[i]=dp*gz;rw[i]=dp*gw;
  }
  bool all=true;double widthscore[2]={0,0};double cert=INF;
  for(int v=0;v<4;v++){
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
V weights(std::array<int64_t,3> a){auto [x,y,z]=a;int64_t n=D-x-2*y-3*z;if(n%4)throw std::runtime_error("root denominator");int64_t d=n/4;V v={d+x+y+z,d+y+z,d+z,d};assert(v[0]+v[1]+v[2]+v[3]==D);return v;}
std::vector<Tet> roots(int kin,int kout){std::vector<Tet> out;int64_t k=D*kout/100,s=D*kin/100;assert(0<kin&&kin<kout&&kout<100&&k%12==0&&s%12==0);for(int flip=0;flip<2;flip++){
 std::array<std::array<int64_t,3>,3> V0={{{k/3,0,0},{0,k/2,0},{k/4,0,k/4}}},W0={{{s/3,0,0},{0,s/2,0},{s/4,0,s/4}}};
 std::array<V,3> v,w;for(int j=0;j<3;j++){if(flip){std::swap(V0[j][0],V0[j][2]);std::swap(W0[j][0],W0[j][2]);}v[j]=weights(V0[j]);w[j]=weights(W0[j]);}
 out.push_back({w[0],w[1],w[2],v[2]});out.push_back({w[0],w[1],v[1],v[2]});out.push_back({w[0],v[0],v[1],v[2]});
 }return out;}
bool split(Tet t,Tet& l,Tet& r){int a=0,b=1;__int128 best=-1;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){__int128 s=0;for(int k=0;k<4;k++){__int128 z=t[i][k]-t[j][k];s+=z*z;}if(s>best){best=s;a=i;b=j;}}V m;for(int k=0;k<4;k++){if((t[a][k]+t[b][k])%2)return false;m[k]=(t[a][k]+t[b][k])/2;}l=r=t;l[a]=m;r[b]=m;return true;}
struct TNode{Tet t;int depth;};
void stats(const char* type,int root,size_t pending){std::cout<<type<<" root "<<root<<" cells "<<cells<<" passed "<<passed_cells<<" split "<<split_cells<<" rows "<<total_rows<<" pending "<<pending<<" maxrd "<<maxrdepth<<" maxtd "<<maxtdepth<<" mincert "<<std::setprecision(17)<<mincert<<std::endl;}
bool run(int kin,int kout,int root,uint64_t maxcells,uint64_t rowlimit,int sec,const std::string& checkpoint){
 std::vector<TNode> st{{roots(kin,kout).at(root),0}};
 if(!checkpoint.empty()){
  std::ifstream in(checkpoint);if(in){int a,b,c;size_t n;std::string magic;in>>magic>>a>>b>>c>>cells>>passed_cells>>failed_cells>>split_cells>>total_rows>>maxrdepth>>maxtdepth>>mincert>>n;
   if(!in||magic!="HLW1"||a!=kin||b!=kout||c!=root)throw std::runtime_error("checkpoint mismatch");st.resize(n);for(auto& t:st){in>>t.depth;for(auto& v:t.t)for(auto& z:v)in>>z;}if(!in)throw std::runtime_error("truncated checkpoint");}
 }
 auto start=std::chrono::steady_clock::now();
 while(!st.empty()){
  if(cells>=maxcells) {stats("LIMIT",root,st.size());return false;}
  if(sec>0&&std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()>=sec){
   if(checkpoint.empty())throw std::runtime_error("time limit requires checkpoint");std::ofstream out(checkpoint);out<<"HLW1 "<<kin<<' '<<kout<<' '<<root<<' '<<cells<<' '<<passed_cells<<' '<<failed_cells<<' '<<split_cells<<' '<<total_rows<<' '<<maxrdepth<<' '<<maxtdepth<<' '<<std::setprecision(17)<<mincert<<' '<<st.size()<<'\n';for(auto& t:st){out<<t.depth;for(auto& v:t.t)for(auto& z:v)out<<' '<<z;out<<'\n';}if(!out)throw std::runtime_error("checkpoint write failed");stats("PAUSE",root,st.size());return false;
  }
  TNode n=st.back();st.pop_back();++cells;maxtdepth=max(maxtdepth,n.depth);
  Cell c=makecell(n.t);bool ok=true;for(int i=0;i<3;i++)if(!rowcheck(c,i,rowlimit)){ok=false;break;}
  if(ok)++passed_cells;else{++failed_cells;Tet l,r;if(n.depth>=90||!split(n.t,l,r)){std::cout<<"FAIL weight depth "<<n.depth<<" center ";for(double x:c.center)std::cout<<x<<" ";std::cout<<std::endl;return false;}st.push_back({r,n.depth+1});st.push_back({l,n.depth+1});++split_cells;}
  if(cells%500==0)stats("PROGRESS",root,st.size());
 }
 stats("PASS",root,0);if(!checkpoint.empty())std::remove(checkpoint.c_str());return true;
}
int main(int argc,char**argv){assert(std::numeric_limits<double>::is_iec559&&std::fegetround()==FE_TONEAREST);Q=mp.log(3)/mp.log(2);QM=Q-I(1);q=Q.mid();FQ.init(Q,3);FR.init(QM,1.5);
 if(argc<4){std::cerr<<"usage: checker INNER OUTER ROOT [maxcells=1000000] [rowlimit=20000] [seconds=0] [checkpoint]\n";return 2;}
 int ki=std::atoi(argv[1]),ko=std::atoi(argv[2]),root=std::atoi(argv[3]);uint64_t maxcells=argc>4?std::strtoull(argv[4],nullptr,10):1000000,rowlimit=argc>5?std::strtoull(argv[5],nullptr,10):20000;int sec=argc>6?std::atoi(argv[6]):0;std::string cp=argc>7?argv[7]:"";return run(ki,ko,root,maxcells,rowlimit,sec,cp)?0:1;}
