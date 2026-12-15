// Rigorous interval certificate for the unrestricted square-chord optimum.
// No transcendental libm value is trusted in any proof comparison.
// See im-results/unrestricted-switch-cycle-agent102.md for the analytic reduction.
// IEEE binary64 basic arithmetic + nextafter, with elementary function series.
// Approximate libm is used only to choose legal dyadic k values and trial points.
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <cfloat>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <stdexcept>
#include <vector>
using namespace std;
static_assert(FLT_EVAL_METHOD==0, "requires binary64 evaluation");
static_assert(numeric_limits<double>::is_iec559, "requires IEEE arithmetic");
static void req(bool b,const char* s){if(!b)throw runtime_error(s);}
static double down(double x){req(isfinite(x),"nonfinite arithmetic");return nextafter(x,-numeric_limits<double>::infinity());}
static double up(double x){req(isfinite(x),"nonfinite arithmetic");return nextafter(x,numeric_limits<double>::infinity());}
struct I {
  double l,h;
  I():l(0),h(0){}
  I(double x):l(x),h(x){req(isfinite(x),"nonfinite input");}
  I(double a,double b):l(a),h(b){req(isfinite(a)&&isfinite(b)&&a<=b,"bad interval");}
};
I operator+(I a,I b){return I(down(a.l+b.l),up(a.h+b.h));}
I operator-(I a,I b){return I(down(a.l-b.h),up(a.h-b.l));}
I operator-(I a){return I(-a.h,-a.l);}
I operator*(I a,I b){
  double x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;
  return I(down(min(min(x,y),min(z,w))),up(max(max(x,y),max(z,w))));
}
I operator/(I a,I b){
  req(b.l>0||b.h<0,"division by interval containing zero");
  return a*I(down(1/b.h),up(1/b.l));
}
I sq(I a){
  double x=a.l*a.l,y=a.h*a.h;
  return I(a.l<=0&&a.h>=0?0:max(0.,down(min(x,y))),up(max(x,y)));
}
I nn(I a){req(a.h>=0,"expected nonnegative");return I(max(0.,a.l),a.h);}
I unit(I a){req(a.h>=0&&a.l<=1,"expected unit interval");return I(max(0.,a.l),min(1.,a.h));}
I hull(I a,I b){return I(min(a.l,b.l),max(a.h,b.h));}
I rat(long long n,long long d){req(llabs(n)<(1LL<<53)&&d>0&&d<(1LL<<53),"bad rational");return I(double(n))/I(double(d));}
// sqrt is enclosed by verifying the squares; libm only supplies an initial guess.
I sqrt_point(double x){
  req(x>=0,"negative sqrt");if(x==0)return I(0);
  double a=sqrt(x),b=a;
  req(a>0&&isfinite(a),"bad sqrt guess");
  int it=0;while(sq(I(a)).h>x){a=down(a);req(++it<100,"sqrt lower enclosure");}
  it=0;while(sq(I(b)).l<x){b=up(b);req(++it<100,"sqrt upper enclosure");}
  return I(a,b);
}
I root(I a){a=nn(a);return I(sqrt_point(a.l).l,sqrt_point(a.h).h);}
// 2 atanh(z), 0<=z<=1/3, using positive series with explicit remainder.
I twice_atanh(I z){
  z=nn(z);req(z.h<.34,"log series range");
  I z2=sq(z),p=z,s(0);
  for(int n=0;n<32;n++){s=s+p/I(2*n+1);p=p*z2;}
  I tail=I(2)*p/(I(65)*(I(1)-z2));
  return I(2)*s+I(0,max(0.,tail.h));
}
I log_point(double x){
  req(x>0,"log domain");if(x==1)return I(0);
  int e=0;double m=frexp(x,&e)*2;--e; // exact binary decomposition
  I mi(m),z=nn((mi-I(1))/(mi+I(1)));
  static const I log2=twice_atanh(I(1)/I(3));
  return twice_atanh(z)+I(e)*log2;
}
I logarithm(I a){req(a.l>0,"log interval domain");return I(log_point(a.l).l,log_point(a.h).h);}
// exp(x), x>=0: x/16 in [0,1], Taylor terms 0..32, tail <=2 term33,
// then four squarings. This is an upper/lower enclosure, not a libm estimate.
I exp_pos(double x){
  req(x>=0&&x<=16,"exp series range");if(x==0)return I(1);
  I y=nn(I(x)/I(16)),term(1),sum(1);
  for(int n=1;n<=32;n++){term=term*y/I(n);sum=sum+term;}
  I tail=I(2)*term*y/I(33);
  sum=sum+I(0,max(0.,tail.h));for(int j=0;j<4;j++)sum=sq(sum);
  return sum;
}
I exp_point(double x){return x>=0?exp_pos(x):I(1)/exp_pos(-x);}
I exponential(I a){return I(exp_point(a.l).l,exp_point(a.h).h);}
struct TV {I T,V,Vp;};
// r=t^(2k); T=tanh(k log(1/t)), V=sqrt(t) sech(k log(1/t)).
TV tv_log(I k,I t,I lt){
  I r=unit(exponential(I(2)*k*lt));
  I T=unit((I(1)-r)/(I(1)+r));
  I V=nn(I(2)*root(nn(t*r))/(I(1)+r));
  I Vp=nn(V/t*(I(.5)+k*T));
  return {T,V,Vp};
}
TV tv(I k,I t){return tv_log(k,t,logarithm(t));}
I eq(I k,I t){I q=I(.25)-sq(k);return t*q-k*tv(k,t).T;}
struct DP {I D,P;};
DP area_prob(I k,I t){
  I q=I(.25)-sq(k),L=-logarithm(t);
  TV w=tv(k,t);I u=(t+q*sq(t))/I(2);
  I A=I(.75)*sq(t)+q*sq(t)*t/I(3);
  I x=I(2)*k*L;
  I sh=(exponential(x)-exponential(-x))/I(2);
  I B=sq(w.V)*(L/I(2)+sh/(I(4)*k));
  return {I(2)*u+I(4)*q*(A+B),I(8)*(t/I(2)-sq(t)/I(2)+A+B/I(2))};
}
constexpr int N=8,M=1024,KN=300;
int LOCAL_LO=160,LOCAL_HI=240;
I dlo,dhi,dstar,pstar,lstar;
double scale=1;
I target(-1e-8); // strictly negative uniform exterior margin
I tbracket(I k){
  double l=0,r=1;
  for(int i=0;i<50;i++){
    double m=(l+r)/2;I v=eq(k,I(m));
    if(v.h<0)l=m;else if(v.l>0)r=m;else break;
  }
  req(r-l<1e-9 && l>0 && r<1,"t root enclosure");
  return I(l,r);
}
void scalar_certificate(int dn,int dm,int j){
  req(j>=5&&j<=16&&dn>=8&&dm<=16&&dn<dm,"invalid dyadic slab");
  dlo=I(ldexp(double(dn),-j));dhi=I(ldexp(double(dm),-j));
  scale=ldexp(1.,5-j);target=I(-1e-12*scale*scale);
  // approximate center selection only, converted to exact dyadic k
  double d=(dlo.l+dhi.h)/2,lo=.000001,hi=.49;
  for(int z=0;z<40;z++){
    double k=(lo+hi)/2;I ki(k),t=tbracket(ki);DP a=area_prob(ki,t);
    if((a.D.l+a.D.h)/2<d)lo=k;else hi=k;
  }
  I k(double(llround((lo+hi)/2*16777216))/16777216),t=tbracket(k);
  DP p=area_prob(k,t); dstar=p.D;pstar=p.P;lstar=I(1)/(I(.25)-sq(k));
  // local cube from center t, with exact dyadic endpoints
  LOCAL_LO=max(1,int(t.l*M/scale*.79));LOCAL_HI=min(M-1,int(t.h*M/scale*1.22)+1);
  printf("slab D=[%g,%g] tangent k=%.12g D in [%.12g,%.12g] P in [%.12g,%.12g]\n",dlo.l,dhi.h,k.l,dstar.l,dstar.h,pstar.l,pstar.h);
}
I kbracket(I t){
  double l=0,r=.5;
  for(int z=0;z<50;z++){
    double m=(l+r)/2;I v=eq(I(m),t);
    if(v.l>0)l=m;else if(v.h<0)r=m;else break;
  }
  req(r-l<1e-9&&l>0&&r<.5,"k root enclosure");
  return I(l,r);
}
void local_certificate(){
  const I l(scale*LOCAL_LO/M),u(scale*LOCAL_HI/M);
  I kl=kbracket(l),ku=kbracket(u);
  double ka=kl.l,kb=ku.h;
  double margin=1e100;
  for(int j=0;j<100;j++){
    double a0=j==0?ka:ka+(kb-ka)*j/100;
    double a1=j==99?kb:ka+(kb-ka)*(j+1)/100;
    I k(a0,a1),q=I(.25)-sq(k),lam=I(1)/q;
    TV w0=tv(k,l),w1=tv(k,u);
    I aa=(I(2)+I(2)*q*u+lam/(I(2)*u))/I(8);
    I bb=lam*k*sq(w1.Vp)/(I(4)*w0.T);
    req(aa.l>0&&bb.l>0,"local weights");
    I a(aa.l),b(bb.l);
    I gap=a+b-root(sq(a)+sq(b));
    double H=0;
    for(int z=LOCAL_LO;z<LOCAL_HI;z++){
      I t(scale*z/M,scale*(z+1)/M),T=tv(k,t).T;
      I hh=I(.5)+q*t+lam*sq(k)/(I(2)*t)*nn(I(1)-sq(T))*(I(1)+I(2)*k*T);
      H=max(H,hh.h);
    }
    I d=gap-I(H)/I(2);
    req(d.l>0,"local spectral margin");
    margin=min(margin,d.l);
  }
  printf("local cube [%g,%g]^8: certified spectral margin >= %.12g\n",l.l,u.h,margin);
}
struct Param {I k,q,lam;array<I,M+1> f,T,V,Vp;};
vector<Param> P;
array<I,M+1> logs;
Param makeparam(double m){
  // Selection only; the chosen k is an exact dyadic in (0,1/2).
  double lo=0,hi=.5;
  for(int z=0;z<60;z++){double k=(lo+hi)/2;
    if(m*(.25-k*k)>k*tanh(k*log(1/m)))lo=k;else hi=k;}
  long long num=llround((lo+hi)/2*16777216);
  req(num>0&&num<8388608,"dyadic parameter range");
  Param p;p.k=I(double(num)/16777216);p.q=I(.25)-sq(p.k);p.lam=I(1)/p.q;
  p.T[0]=I(1);p.V[0]=I(0);p.Vp[0]=I(0);p.f[0]=I(0);
  for(int j=1;j<=M;j++){
    I t(scale*j/M);
    TV v=(j==M&&scale==1)?TV{I(0),I(1),I(.5)}:tv_log(p.k,t,logs[j]);
    p.T[j]=v.T;p.V[j]=v.V;p.Vp[j]=v.Vp;
    p.f[j]=(I(.5)-p.lam/I(8))*t+sq(t)/I(4)+p.q*sq(t)*t/I(6)-p.lam*p.k*t*v.T/I(2);
  }
  return p;
}
struct Box{array<int,N> l,u;};
long long nodes=0,prunes=0,local=0,empty_boxes=0;int depthmax=0;
double worst=-1e100;
double bound(const Box& box,const Param& p){
  // Exact real concave quadratic majorant, with binary64 coefficients.
  // Chord upper bounds for convex f; lower bounds for alternating penalties.
  array<double,N> l{},u{},a{},c{},w{},x{};
  for(int i=0;i<N;i++){
    l[i]=scale*box.l[i]/M;u[i]=scale*box.u[i]/M;x[i]=(l[i]+u[i])/2;
    double fl=p.f[box.l[i]].h,fu=p.f[box.u[i]].h;
    a[i]=l[i]==u[i]?0:(fu-fl)/(u[i]-l[i]); // arbitrary slope, made safe below
    c[i]=max((I(fl)-I(a[i])*I(l[i])).h,(I(fu)-I(a[i])*I(u[i])).h);
  }
  for(int i=0;i<N;i++){
    int j=(i+1)%N;double L=u[i]+u[j];I W;
    if(i%2==0){
      if(L==0){w[i]=0;continue;}
      W=(I(2)+p.q*I(L)+p.lam/I(L))/I(8);
    }else{
      if(L==0||(l[i]==1&&l[j]==1)){w[i]=0;continue;}
      I den=I(2)*(p.T[box.l[i]]+p.T[box.l[j]]);
      I sec;
      int U=max(box.u[i],box.u[j]),V=min(box.u[i],box.u[j]);
      if(U==V)sec=p.Vp[U];
      else sec=(p.V[U]-p.V[V])/I(scale*(U-V)/M);
      // V is increasing and concave; secants decrease in either endpoint.
      double low=max(0.,sec.l);
      if(den.l<=0){w[i]=0;continue;} // safe weak bound
      W=p.lam*p.k*sq(I(low))/I(den.h);
    }
    w[i]=min(1e6,max(0.,W.l));
  }
  // Trial points only; no optimization convergence assumption.
  for(int s=0;s<10;s++)for(int i=0;i<N;i++){
    int j=(i+7)%N,k=(i+1)%N;double den=2*(w[j]+w[i]);
    if(den>0)x[i]=max(l[i],min(u[i],(a[i]+2*w[j]*x[j]+2*w[i]*x[k])/den));
    else x[i]=a[i]>=0?u[i]:l[i];
  }
  I val=I(p.lam.h)/I(2);
  // A concave quadratic Q(y) <= Q(x)+grad Q(x).(y-x) on the box.
  for(int i=0;i<N;i++){
    req(x[i]>=l[i]&&x[i]<=u[i],"trial point outside box");
    int j=(i+7)%N,k=(i+1)%N;
    I dx=I(x[i])-I(x[k]),dy=I(x[i])-I(x[j]);
    val=val+I(c[i])+I(a[i])*I(x[i])-I(w[i])*sq(dx);
    I grad=I(a[i])-I(2)*I(w[j])*dy-I(2)*I(w[i])*dx;
    I gl=grad*(I(l[i])-I(x[i])),gu=grad*(I(u[i])-I(x[i]));
    val=val+I(max(gl.h,gu.h));
  }
  I diff=p.lam-lstar;
  // val >= lambda/2 + F; subtract a lower bound for P_sym(D)
  // using the tangent at k0. The remaining affine D term is checked at both endpoints.
  I intercept=lstar*(dstar-I(.5))-pstar;
  I a0=val+intercept+diff*(dlo-I(.5));
  I a1=val+intercept+diff*(dhi-I(.5));
  return max(a0.h,a1.h);
}
bool dfs(Box b,int depth){
  ++nodes;depthmax=max(depthmax,depth);req(nodes<=2000000,"node limit reached");
  // The dihedral symmetries preserving alternating edge types are transitive.
  // WLOG t0 is a largest coordinate; tightening does not remove any such point.
  for(int i=1;i<N;i++){
    b.u[i]=min(b.u[i],b.u[0]);b.l[0]=max(b.l[0],b.l[i]);
    if(b.u[i]<b.l[i]){++empty_boxes;return true;}
  }
  if(b.l[0]>b.u[0]){++empty_boxes;return true;}
  int ml=0,mu=0;bool loc=true;
  for(int i=0;i<N;i++){ml+=b.l[i];mu+=b.u[i];if(b.l[i]<LOCAL_LO||b.u[i]>LOCAL_HI)loc=false;}
  if(loc){++local;return true;}
  auto key=[](double m){return max(0,min(KN-1,int(m*KN)));};
  int k0=key((ml+mu)/(16.*M)),kl=key(ml/(8.*M)),ku=key(mu/(8.*M));
  double val=bound(b,P[k0]);
  if(val<target.l){++prunes;worst=max(worst,val);return true;}
  if(kl!=k0){val=min(val,bound(b,P[kl]));if(val<target.l){++prunes;worst=max(worst,val);return true;}}
  if(ku!=k0&&ku!=kl){val=min(val,bound(b,P[ku]));if(val<target.l){++prunes;worst=max(worst,val);return true;}}
  int j=-1,width=0;
  for(int i=0;i<N;i++)if(b.u[i]-b.l[i]>width){width=b.u[i]-b.l[i];j=i;}
  if(j<0||width<=1){
    fprintf(stderr,"unproved box at depth %d: upper %.17g\n",depth,val);
    for(int i=0;i<N;i++){fprintf(stderr,"[%d,%d] ",b.l[i],b.u[i]);}fprintf(stderr,"\n");
    return false;
  }
  int mid=(b.l[j]+b.u[j])/2;Box a=b,c=b;a.u[j]=mid;c.l[j]=mid;
  return dfs(a,depth+1)&&dfs(c,depth+1);
}
int main(int argc,char** argv){
  try{
    req(fegetround()==FE_TONEAREST,"requires round-to-nearest mode");
    req(argc==4,"arguments: lower upper D numerators, denominator exponent");
    scalar_certificate(atoi(argv[1]),atoi(argv[2]),atoi(argv[3]));local_certificate();
    for(int j=1;j<=M;j++)logs[j]=logarithm(I(scale*j/M));
    P.reserve(KN);for(int j=0;j<KN;j++)P.push_back(makeparam(scale*(j+.5)/KN));
    Box b;b.l.fill(0);b.u.fill(M);
    req(dfs(b,0),"incomplete global cover");
    req(nodes==2*(prunes+local+empty_boxes)-1,"tree count mismatch");
    printf("global cover: nodes=%lld strict-prunes=%lld local=%lld empty=%lld maxdepth=%d\n",nodes,prunes,local,empty_boxes,depthmax);
    printf("largest certified strict upper %.17g < threshold %.17g\n",worst,target.l);
    puts("PASS unrestricted switch-cycle slab certificate");
    return 0;
  }catch(const exception& e){fprintf(stderr,"CERTIFICATE FAILED: %s\n",e.what());return 1;}
}
