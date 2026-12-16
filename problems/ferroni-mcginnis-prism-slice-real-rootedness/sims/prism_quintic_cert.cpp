// Exact directed-rounding interval certificate for q=10,11 squared hyperbolicity.
// Floating point is used only to propose rational sign-test points, never accept a box.
#include <array>
#include <vector>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <chrono>
#include <limits>
#include <climits>
using ll=long long;using i128=__int128_t;
constexpr int BITS=40;constexpr ll S=1LL<<BITS;
static_assert((-1LL>>1)==-1);
ll checked(i128 z){if(z<LLONG_MIN||z>LLONG_MAX){fprintf(stderr,"overflow\n");abort();}return (ll)z;}
struct I{
 ll l,h;
 I():l(0),h(0){} I(int n):l((ll)n*S),h(l){} I(ll l_,ll h_):l(l_),h(h_){assert(l<=h);}
 static I raw(ll a){return I(a,a);} static I rat(ll n,ll d){assert(d>0);i128 p=(i128)n*S; i128 z=p/d;if(p<0&&p%d)z--;return I(checked(z),checked(z+(p%d!=0)));}
 double mid()const{return (double)((i128)l+h)/(2.0*S);} ll mag()const{return std::max(std::llabs(l),std::llabs(h));}
};
I operator+(I a,I b){return I(checked((i128)a.l+b.l),checked((i128)a.h+b.h));}
I operator-(I a){return I(-a.h,-a.l);} I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){i128 p=(i128)a.l*b.l,q=(i128)a.l*b.h,r=(i128)a.h*b.l,s=(i128)a.h*b.h;auto lo=std::min({p,q,r,s}),hi=std::max({p,q,r,s});return I(checked(lo>>BITS),checked((hi+S-1)>>BITS));}
I sq(I a){if(a.l>=0)return a*a;if(a.h<=0)return (-a)*(-a);return I(0,checked(((i128)a.mag()*a.mag()+S-1)>>BITS));}
I powi(I a,int n){if(n==0)return I(1);if(n==1)return a;if(n%2==0)return powi(sq(a),n/2);return a*powi(sq(a),n/2);}
I absrange(I a){return I(a.l>=0?a.l:a.h<=0?-a.h:0,a.mag());}
ll sqrtup(ll d){assert(d>=0);i128 p=(i128)d*S;ll l=0,h=std::max(S,d)+1;while(l<h){ll m=l+(h-l)/2;if((i128)m*m>=p)h=m;else l=m+1;}return l;}
struct AD{
 I v;std::array<I,4> g;
 AD():v(),g{}{} AD(int n):v(n),g{}{} AD(I a):v(a),g{}{} static AD var(I a,int j){AD z(a);z.g[j]=I(1);return z;}
};
AD operator+(AD a,AD b){AD z(a.v+b.v);for(int j=0;j<4;j++)z.g[j]=a.g[j]+b.g[j];return z;}
AD operator-(AD a){AD z(-a.v);for(int j=0;j<4;j++)z.g[j]=-a.g[j];return z;} AD operator-(AD a,AD b){return a+-b;}
AD operator*(AD a,AD b){AD z(a.v*b.v);for(int j=0;j<4;j++)z.g[j]=a.g[j]*b.v+a.v*b.g[j];return z;}
AD sq(AD a){AD z(sq(a.v));for(int j=0;j<4;j++)z.g[j]=I(2)*a.v*a.g[j];return z;}
AD powi(AD a,int n){if(n==0)return AD(1);if(n==1)return a;if(n%2==0)return powi(sq(a),n/2);return a*powi(sq(a),n/2);}
// Multiplication by an interval constant, avoiding generic AD products.
AD operator*(I a,AD b){AD z(a*b.v);for(int j=0;j<4;j++)z.g[j]=a*b.g[j];return z;}
AD operator*(AD a,I b){return b*a;}
using Box=std::array<I,4>; // chart variables (first two), then extreme a,b
// Depressed quintic coefficient polynomials in the residual atom w.
template<class T>using PW=std::array<T,4>;
template<class T>struct CF{PW<T> a,b,c,d;};
template<class T>CF<T> make_cf(int q,int chart,const std::array<T,4>& z){
 T X,m,t,a=z[2],b=z[3];
 if(chart==0){X=T(1);m=z[0];t=z[1];}
 else if(chart==1){X=z[0];m=T(1);t=z[1];}
 else {X=z[0];m=z[1];t=T(I::rat(chart==2?1:-1,4));}
 int Q=q+1;T R=sq(m)+I(Q)*sq(t),X2=sq(X),X3=X2*X,X4=sq(X2),X5=X4*X,R2=sq(R),t2=sq(t),t3=t2*t,t4=sq(t2),t5=t4*t;
 T m2=sq(m),m3=m2*m,m4=sq(m2),m5=m4*m,D=T(1)-sq(a)-sq(b);
 // rho/sigma/tau of atom distribution: extremes plus residual mass at w.
 T r0=powi(a,3)-powi(b,3),s0=powi(a,4)+powi(b,4),j0=powi(a,5)-powi(b,5);
 PW<T> U{},V{},L{};
 U[0]=I(3)*m2*t+I(2*Q)*t3-m3*r0;U[1]=-m3*D;
 V[0]=I(6)*m2*t2+I(3*Q)*t4-I(4)*m3*t*r0+m4*s0;V[1]=-I(4)*m3*t*D;V[2]=m4*D;
 L[0]=I(10)*m2*t3+I(4*Q)*t5-I(10)*m3*t2*r0+I(5)*m4*t*s0-m5*j0;L[1]=-I(10)*m3*t2*D;L[2]=I(5)*m4*t*D;L[3]=-m5*D;
 CF<T> p{};
 if(q==10){
  p.a[0]=-I::rat(7,4)*R-I::rat(12,11)*X2;
  p.b[0]=-I::rat(67,44)*R*X-I::rat(32,121)*X3;
  p.c[0]=I::rat(7,64)*R2-I::rat(5,242)*R*X2+I::rat(192,1331)*X4;
  p.d[0]=I::rat(25,352)*R2*X+I::rat(1836,14641)*R*X3+I::rat(4608,161051)*X5;
  for(int j=0;j<4;j++){p.b[j]=p.b[j]+I::rat(5,6)*U[j];p.c[j]=p.c[j]+I::rat(101,132)*X*U[j]-I::rat(3,16)*V[j];p.d[j]=p.d[j]+I::rat(1,132)*L[j]-I::rat(1,144)*R*U[j]+I::rat(689,5324)*X2*U[j]-I::rat(353,2904)*X*V[j];}
 }else{
  p.a[0]=-I::rat(11,4)*R-I::rat(187,144)*X2;
  p.b[0]=-I::rat(55,24)*R*X-I::rat(253,864)*X3;
  p.c[0]=I::rat(77,192)*R2+I::rat(143,576)*R*X2+I::rat(385,1728)*X4;
  p.d[0]=I::rat(143,576)*R2*X+I::rat(955,3456)*R*X3+I::rat(1225,31104)*X5;
  for(int j=0;j<4;j++){p.b[j]=p.b[j]+I::rat(11,6)*U[j];p.c[j]=p.c[j]+I::rat(77,48)*X*U[j]-I::rat(11,16)*V[j];p.d[j]=p.d[j]+I::rat(1,12)*L[j]-I::rat(11,144)*R*U[j]+I::rat(329,1728)*X2*U[j]-I::rat(61,144)*X*V[j];}
 }
 return p;
}
template<class T>PW<T> atx(const CF<T>&p,I x){I x2=sq(x),x3=x2*x,x5=x3*x2;PW<T> v{};for(int j=0;j<4;j++)v[j]=x3*p.a[j]+x2*p.b[j]+x*p.c[j]+p.d[j];v[0]=v[0]+T(x5);return v;}
// Bernstein enclosure of a cubic on [l,h]. Exact rational interval operations.
I peval(const PW<I>&p,I x){return ((p[3]*x+p[2])*x+p[1])*x+p[0];}
I pderiv(const PW<I>&p,I x){return (I(3)*p[3]*x+I(2)*p[2])*x+p[1];}
I range(const PW<I>&p,ll l,ll h){I a=I::raw(l),b=I::raw(h),d=I::raw(h-l)*I::rat(1,3);I B0=peval(p,a),B3=peval(p,b),B1=B0+d*pderiv(p,a),B2=B3-d*pderiv(p,b);return I(std::min({B0.l,B1.l,B2.l,B3.l}),std::max({B0.h,B1.h,B2.h,B3.h}));}
std::vector<double> coeff_atw(const CF<I>& p,double w){auto ev=[w](const PW<I>&v){return ((v[3].mid()*w+v[2].mid())*w+v[1].mid())*w+v[0].mid();};return {1,0,ev(p.a),ev(p.b),ev(p.c),ev(p.d)};}
double deval(const std::vector<double>&p,double x){double v=0;for(double a:p)v=v*x+a;return v;}
// Heuristic root isolator (only proposes test samples; no acceptance from doubles).
bool droots(const std::vector<double>&p,std::vector<double>&out){int n=(int)p.size()-1;if(n==1){out={-p[1]/p[0]};return true;}std::vector<double>d(n);for(int j=0;j<n;j++)d[j]=(n-j)*p[j];std::vector<double>c;if(!droots(d,c))return false;double R=1;for(int j=1;j<=n;j++)R=std::max(R,1+std::abs(p[j]/p[0]));c.insert(c.begin(),-R);c.push_back(R);out.clear();for(int j=0;j<n;j++){double l=c[j],h=c[j+1],fl=deval(p,l),fh=deval(p,h);if(!(fl*fh<0))return false;for(int k=0;k<34;k++){double m=(l+h)/2,f=deval(p,m);if((f>0)==(fl>0))l=m;else h=m;}out.push_back((l+h)/2);}return true;}
bool samples(const CF<I>&p,ll l,ll h,std::array<ll,4>&s,int steps){std::array<double,5>mn,mx;mn.fill(1e99);mx.fill(-1e99);for(int j=0;j<steps;j++){double w=((double)l+(double)(h-l)*j/(steps-1))/S;std::vector<double>r;if(!droots(coeff_atw(p,w),r))return false;for(int k=0;k<5;k++){mn[k]=std::min(mn[k],r[k]);mx[k]=std::max(mx[k],r[k]);}}for(int k=0;k<4;k++){if(mx[k]>=mn[k+1])return false;s[k]=llround((mx[k]+mn[k+1])/2*S);}return true;}
struct Test{PW<I> full,center;std::array<PW<I>,4>grad;std::array<I,4>delta;std::array<ll,4>cost{};};
bool checkw(Test&v,ll l,ll h,int sg,int depth){I f=range(v.full,l,h);if(sg>0?f.l>0:f.h<0)return true;I f0=range(v.center,l,h);std::array<ll,4>c{};for(int j=0;j<4;j++){I u=range(v.grad[j],l,h)*v.delta[j];f0=f0+u;c[j]=u.mag();}if(sg>0?f0.l>0:f0.h<0)return true;for(int j=0;j<4;j++)v.cost[j]=std::max(v.cost[j],c[j]);if(depth==0||h-l<=1)return false;ll m=l+(h-l)/2;return checkw(v,l,m,sg,depth-1)&&checkw(v,m,h,sg,depth-1);}
// Every accepted box has four strictly ordered rational alternating-sign samples.
// a,b are the true positive/negative extreme magnitudes, or zero if absent.
bool certify(int q,int chart,const Box&box,int&axis){
 I D=I(1)-sq(box[2])-sq(box[3]);if(D.h<0)return true; // infeasible
 ll root=sqrtup(std::max(0LL,D.h)),wl=-std::min(box[3].h,root),wh=std::min(box[2].h,root);
 std::array<I,4>center;std::array<AD,4>v;for(int j=0;j<4;j++){ll md=box[j].l+(box[j].h-box[j].l)/2;center[j]=I::raw(md);v[j]=AD::var(box[j],j);}
 // If center lies outside the disk, sample proposal may still be useful; else subdivide.
 CF<I> pc=make_cf(q,chart,center);std::array<ll,4> s;
 bool ok=samples(pc,wl,wh,s,5);if(!ok){axis=0;for(int j=1;j<4;j++)if(box[j].h-box[j].l>box[axis].h-box[axis].l)axis=j;return false;}
 CF<AD> p=make_cf(q,chart,v);std::array<ll,4> costs{};
 bool all=true;
 for(int k=0;k<4;k++){
  if(k&&s[k]<=s[k-1]){all=false;break;}
  auto val=atx(p,I::raw(s[k]));auto vc=atx(pc,I::raw(s[k]));Test test;test.center=vc;
  for(int i=0;i<4;i++){test.full[i]=val[i].v;for(int j=0;j<4;j++)test.grad[j][i]=val[i].g[j];test.delta[i]=box[i]-center[i];}
  bool good=checkw(test,wl,wh,k%2?-1:1,4);
  if(!good){all=false;for(int j=0;j<4;j++)costs[j]=std::max(costs[j],test.cost[j]);}
 }
 if(all)return true;
 // Try finer root proposal only if sign uncertainty small; otherwise split.
 axis=0;for(int j=1;j<4;j++)if(costs[j]>costs[axis])axis=j;
 if(costs[axis]==0){for(int j=1;j<4;j++)if(box[j].h-box[j].l>box[axis].h-box[axis].l)axis=j;}
 return false;
}
struct Node{Box b;int depth;};
int main(int argc,char**argv){int q=argc>1?atoi(argv[1]):10;int first=argc>2?atoi(argv[2]):0,last=argc>2?first+1:4;long long cap=argc>3?atoll(argv[3]):100000000;
 assert(q==10||q==11);for(int chart=first;chart<last;chart++){
  Box init{I(0,S),I(0,S),I(0,S),I(0,S)};if(chart<=1)init[1]=I(-S/4,S/4);
  std::vector<Node>stack{{init,0}};long long nodes=0,leaves=0;int maxd=0;auto start=std::chrono::steady_clock::now();
  while(!stack.empty()){
   Node n=stack.back();stack.pop_back();nodes++;int axis=0;
   if(certify(q,chart,n.b,axis)){leaves++;maxd=std::max(maxd,n.depth);}
   else{
    if(n.depth>=90||nodes>=cap){fprintf(stderr,"FAIL q=%d chart=%d nodes=%lld leaves=%lld depth=%d axis=%d\n",q,chart,nodes,leaves,n.depth,axis);for(auto z:n.b)fprintf(stderr,"[%.16g,%.16g] ",(double)z.l/S,(double)z.h/S);fprintf(stderr,"\n");return 2;}
    Node l=n,r=n;ll md=n.b[axis].l+(n.b[axis].h-n.b[axis].l)/2;assert(md>n.b[axis].l&&md<n.b[axis].h);l.b[axis].h=md;r.b[axis].l=md;l.depth=r.depth=n.depth+1;stack.push_back(l);stack.push_back(r);
   }
   if(nodes%100000==0)fprintf(stderr,"progress q=%d chart=%d nodes=%lld leaves=%lld maxd=%d stack=%zu seconds=%.1f\n",q,chart,nodes,leaves,maxd,stack.size(),std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count());
  }
  printf("PASS q=%d chart=%d nodes=%lld leaves=%lld maxdepth=%d seconds=%.3f\n",q,chart,nodes,leaves,maxd,std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count());fflush(stdout);
 }
}
