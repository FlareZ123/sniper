#include <cassert>
#include <cmath>
#include <complex>
#include <array>
#include <algorithm>
#include <cstdio>
#include <cstdint>
#include <vector>
#include <stdexcept>
#include <limits>
#include <chrono>
#include <cfenv>
#include <cstdlib>
// Complex disks with conservative IEEE binary64 roundoff bounds.
// A disk represents {c+e: |e|<=r}; invalid disks propagate failure.
// Build without fast-math or contraction. Every asserted enclosure uses
// the explicit component operations below, ETA=512 unit roundoffs, and
// an absolute underflow allowance. See the accompanying proof.
using C=std::complex<double>;
const double ETA=0x1p-44,TINY=1e-180;
struct B { C c; double r; B(double a=0):c(a,0),r(0){} B(C z,double a=0):c(z),r(a){} };
struct Bad{};
inline double norm(C z){
 double a=std::abs(z.real()),b=std::abs(z.imag()),m=std::max(a,b);
 if(!(m<1e20))throw Bad{};
 if(m==0)return 0;
 if(m<1e-100){double q=std::min(a,b)/m;return m*std::sqrt(1+q*q);}
 return std::sqrt(a*a+b*b);
}
inline double hi(double x){if(!(x>=0&&x<1e20))throw Bad{};return x*(1+ETA)+TINY;}
inline double low(double x){return x*(1-ETA)-TINY;}
inline double mag(C z){return hi(norm(z));}
inline B operator+(B a,B b){return B(a.c+b.c,hi(a.r+b.r+ETA*(mag(a.c)+mag(b.c))));}
inline B operator-(B a,B b){return B(a.c-b.c,hi(a.r+b.r+ETA*(mag(a.c)+mag(b.c))));}
inline B operator-(B a){return B(-a.c,a.r);}
inline B operator*(B a,B b){double u=mag(a.c),v=mag(b.c);C z(a.c.real()*b.c.real()-a.c.imag()*b.c.imag(),a.c.real()*b.c.imag()+a.c.imag()*b.c.real());return B(z,hi(u*b.r+v*a.r+a.r*b.r+ETA*u*v));}
inline B inv(B a){double u=low(norm(a.c)),v=low(u-a.r);if(!(u>1e-20&&v>1e-20))throw Bad{};double d=a.c.real()*a.c.real()+a.c.imag()*a.c.imag();C z(a.c.real()/d,-a.c.imag()/d);return B(z,hi(a.r/(u*v)+ETA*mag(z)));}
inline B operator/(B a,B b){return a*inv(b);}
inline B realball(double l,double h){assert(l<=h);double m=(l+h)*0.5;return B(C(m,0),hi((h-l)*.5+ETA*(std::abs(l)+std::abs(h))));}
inline B clip01(B a){assert(a.c.imag()==0);double l=std::max(0.,low(a.c.real()-a.r)),h=std::min(1.,hi(std::max(0.,a.c.real()+a.r)));if(h<=0)return B(0);if(l>h)throw Bad{};return realball(l,h);}
inline B rotI(B a){return B(C(-a.c.imag(),a.c.real()),a.r);}
using J=std::array<B,4>;
// Taylor quotient numerator (p0+p1 tau) / denominator d(tau), to order 3.
inline J quot(B p0,B p1,J d){B q=inv(d[0]);J w;w[0]=p0*q;w[1]=(p1-d[1]*w[0])*q;w[2]=(-d[1]*w[1]-d[2]*w[0])*q;w[3]=(-d[1]*w[2]-d[2]*w[1]-d[3]*w[0])*q;return w;}
inline J jadd(J a,J b){for(int k=0;k<4;k++)a[k]=a[k]+b[k];return a;}
inline J jmul(J a,J b){J c;for(int k=0;k<4;k++){c[k]=a[0]*b[k];for(int j=1;j<=k;j++)c[k]=c[k]+a[j]*b[k-j];}return c;}
inline J jscale(B a,J b){for(int k=0;k<4;k++)b[k]=a*b[k];return b;}
inline J jdiv(J a,J b){B q=inv(b[0]);J c;for(int k=0;k<4;k++){B v=a[k];for(int j=1;j<=k;j++)v=v-b[j]*c[k-j];c[k]=v*q;}return c;}
inline J pairmap(B a,B b,J Bj,J d,J w){
 J wc,err;for(int k=0;k<4;k++){wc[k]=B(w[k].c);err[k]=B(C(0,0),w[k].r);}
 J Uc=jadd(d,wc),Vc=jmul(Bj,Uc);Vc[0]=Vc[0]+b;
 J base=jdiv(jscale(a,Uc),Vc);
 J V=jadd(Vc,jmul(Bj,err));J den=jmul(Vc,V);J num={a*b,B(0),B(0),B(0)};
 J tr=jdiv(num,den);return jadd(base,jmul(tr,err));
}
// Evaluate the normalized derivative ratio in small z=Ny region.
bool small(double zl,double zh,double el,double eh,double& margin){
 try{
 B Z=rotI(realball(zl,zh)),eps=realball(el,eh);J w;int K=32;
 w[0]=B(C(0,0),hi(zh/(4.+K)));double rr=1.;for(int k=1;k<4;k++){rr=hi(rr/(4.+K));w[k]=B(C(0,0),rr);}
 for(int j=K-1;j>=0;j--){B a=clip01(B(1)-B(j)*eps);J d=w;d[0]=d[0]+B(j+4)+eps*Z;d[1]=d[1]+eps;w=quot(a*Z,a,d);}
 B a=w[1],b=-w[2],c=w[3];B q=a*c/(b*b);B v=eps*q+a*(q-B(1));margin=low(v.c.real()-v.r);return margin>0;
 }catch(Bad const&){return false;}
}
// s=sqrt(Ny), t=sqrt(y/N). Taylor variable tau scales x by 1+tau.
// normalized w_j/s = i*(1-j*t/s)*(1+tau)/((4+j)/s+i*t*(1+tau)+w_(j+1)/s).
bool large(double sl,double sh,double tl,double th,double& margin){
 try{
 B u=inv(realball(sl,sh)),t=realball(tl,th),eps=t*u,it=rotI(t);J w;int K=(int)std::ceil(4*sh)+4;
 // A finite tail is exactly zero if K>=N for all actual parameter points.
 bool exact=false;if(tl>0&&sh/tl<K){int k=(int)std::ceil(hi(sh/tl))+1;if(k<=K){K=k;exact=true;}}
 if(exact){w={B(0),B(0),B(0),B(0)};}else{double rr=hi(sh/(4.+K));for(int k=0;k<4;k++)w[k]=B(C(0,0),rr);}
 int j=K-1;
 // Use cheap one-step enclosures while diagonal scale is large.
 for(;j>=0 && (j%2==0 || (j+4)>1.5*sl);j--){B a=clip01(B(1)-B(j)*eps);B ia=rotI(a);J d=w;d[0]=d[0]+B(j+4)*u+it;d[1]=d[1]+it;w=quot(ia,ia,d);}
 // j odd: pair indices j-1 and j. Exact Mobius difference retains the
 // numerator/denominator dependence on the common uncertain tail.
 for(;j>=1;j-=2){int k=j-1;B a=clip01(B(1)-B(k)*eps),b=clip01(B(1)-B(j)*eps),di=rotI(B(k+4)*u);J Bj={t-di,di,-di,di};J d={B(j+4)*u+it,it,B(0),B(0)};w=pairmap(a,b,Bj,d,w);}
 if(j==0){B a=B(1);J d=w;d[0]=d[0]+B(4)*u+it;d[1]=d[1]+it;B ia=rotI(a);w=quot(ia,ia,d);}
 B q=w[1]*w[3]/(w[2]*w[2]);B v=t*q-rotI(w[1])*(q-B(1));margin=low(v.c.real()-v.r);return margin>0;
 }catch(Bad const&){return false;}
}
struct Box {double l,h,a,b;int dep;};
void certify(bool big,double l,double h,double a,double b){
 std::vector<Box> todo{{l,h,a,b,0}};uint64_t ok=0,bad=0,skip=0;int depth=0;double worst=1e100;auto start=std::chrono::steady_clock::now();
 while(!todo.empty()){
  Box x=todo.back();todo.pop_back();if(big&&low(x.a*51)>x.h){skip++;continue;}double margin=0;
  if((big?large:small)(x.l,x.h,x.a,x.b,margin)){ok++;worst=std::min(worst,margin);depth=std::max(depth,x.dep);}else{
   bad++;if(x.dep>=60){fprintf(stderr,"FAIL box %.17g %.17g %.17g %.17g, margin %.17g\n",x.l,x.h,x.a,x.b,margin);exit(1);}
   double v1=big?(x.h-x.l)/x.l:(x.h-x.l),v2=big?(x.b-x.a)/(1+x.a):10*(x.b-x.a);
   if(v1>=v2){double m=(x.l+x.h)*.5;todo.push_back({m,x.h,x.a,x.b,x.dep+1});todo.push_back({x.l,m,x.a,x.b,x.dep+1});}
   else{double m=(x.a+x.b)*.5;todo.push_back({x.l,x.h,m,x.b,x.dep+1});todo.push_back({x.l,x.h,x.a,m,x.dep+1});}
  }
  if((ok+bad)%100000==0)fprintf(stderr,"range %g..%g processed %llu pass %llu skip %llu depth %d remaining %zu sec %.2f\n",l,h,(unsigned long long)(ok+bad),(unsigned long long)ok,(unsigned long long)skip,depth,todo.size(),std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count());
 }
 printf("PASS %s [%g,%g] [%g,%g] boxes %llu splits %llu skip %llu depth %d margin %.17g sec %.3f\n",big?"large":"small",l,h,a,b,(unsigned long long)ok,(unsigned long long)bad,(unsigned long long)skip,depth,worst,std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count());fflush(stdout);
}
int main(int argc,char**argv){
 assert(std::numeric_limits<double>::is_iec559 && std::numeric_limits<double>::digits==53);
 assert(std::fegetround()==FE_TONEAREST);
 if(argc==3){certify(true,atof(argv[1]),atof(argv[2]),0,3.25);return 0;}
 if(argc==5){double m=0;bool ok=large(atof(argv[1]),atof(argv[2]),atof(argv[3]),atof(argv[4]),m);printf("one %d margin %.17g\n",ok,m);return 0;}
 certify(false,0,1,0,0.02);for(double s=1;s<250;s*=2)certify(true,s,std::min(2*s,250.),0,3.25);
}
