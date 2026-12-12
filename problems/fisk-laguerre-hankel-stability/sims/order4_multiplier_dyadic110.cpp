// Alternate positive-real polynomial multiplier for Fisk order four.
// All acceptance bounds are integer arithmetic. Floating sqrt/reciprocal
// estimates only select centers or integer square-root seeds, which are
// subsequently verified exactly. Compile g++ -O3 -std=c++17 (no fast-math).
#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cassert>
#include <chrono>
#include <string>
using I=int64_t;using W=__int128_t;using UW=__uint128_t;
constexpr I S=I(1)<<48,LIM=I(1)<<61;
struct Bad{};
I narrow(W a){if(a<=-W(LIM)||a>=W(LIM))throw Bad{};return I(a);}
W absw(W a){return a<0?-a:a;}
I ceilq(W a,W b){if(a<0||b<=0)throw Bad{};return narrow(a/b+(a%b!=0));}
// Exact floor square root; floating estimate has no authority.
I isqrt(UW q){
  long double seed=std::sqrt((long double)q);
  if(!(seed>=0&&seed<(long double)(I(1)<<62)))throw Bad{};
  I r=I(seed);
  while(UW(r)*r>q)--r;
  while(UW(r+1)*(r+1)<=q)++r;
  return r;
}
struct B{I x,y,r;B(I n=0):x(narrow(W(n)*S)),y(0),r(0){} B(I a,I b,I c):x(narrow(a)),y(narrow(b)),r(narrow(c)){if(c<0)throw Bad{};} };
I floormag(B a){return isqrt(UW(W(a.x)*a.x+W(a.y)*a.y));}
I ceilmag(B a){I f=floormag(a);return f+(W(f)*f<W(a.x)*a.x+W(a.y)*a.y);}
B operator+(B a,B b){return B(narrow(W(a.x)+b.x),narrow(W(a.y)+b.y),narrow(W(a.r)+b.r));}
B operator-(B a){return B(-a.x,-a.y,a.r);}
B operator-(B a,B b){return a+(-b);}
B operator*(B a,B b){
 I x=narrow((W(a.x)*b.x-W(a.y)*b.y)/S),y=narrow((W(a.x)*b.y+W(a.y)*b.x)/S);
 I u=ceilmag(a),v=ceilmag(b);
 // Truncation error of the two integer center coordinates < sqrt(2)/S.
 I r=narrow(W(ceilq(W(u)*b.r+W(v)*a.r+W(a.r)*b.r,S))+2);
 return B(x,y,r);
}
B inverse(B a){
 I l=floormag(a),m=l-a.r;if(l<=0||m<=0)throw Bad{};
 // A floating estimate only picks the inverse center. Verify exact residual.
 long double d=(long double)a.x*a.x+(long double)a.y*a.y;
 long double x=(long double)S*S*a.x/d,y=-(long double)S*S*a.y/d;
 if(!(std::abs(x)<(long double)LIM&&std::abs(y)<(long double)LIM))throw Bad{};
 I u=I(x),v=I(y);
 W re=W(a.x)*u-W(a.y)*v-W(S)*S,im=W(a.x)*v+W(a.y)*u;
 I err=ceilq(absw(re)+absw(im),l);
 // Radius r*S^2/[l(l-r)], rounded outward in two integer divisions.
 I rr=ceilq(W(ceilq(W(a.r)*S,l))*S,m);
 return B(u,v,narrow(W(rr)+err));
}
B operator/(B a,B b){return a*inverse(b);}
B realinterval(I l,I h){if(l>h)throw Bad{};I m=narrow((W(l)+h)/2);return B(m,0,std::max(m-l,h-m));}
B clip(B a){if(a.y!=0)throw Bad{};I l=std::clamp<I>(a.x-a.r,0,S),h=std::clamp<I>(a.x+a.r,0,S);return realinterval(l,h);}
B rot(B a){return B(-a.y,a.x,a.r);}
using J=std::array<B,4>;
J plus(J a,J b){for(int k=0;k<4;k++)a[k]=a[k]+b[k];return a;}
J prod(J a,J b){J c;for(int k=0;k<4;k++){c[k]=a[0]*b[k];for(int j=1;j<=k;j++)c[k]=c[k]+a[j]*b[k-j];}return c;}
J scale(B a,J b){for(B &v:b)v=a*v;return b;}
J quotient(J p,J q){J c;B qi=inverse(q[0]);for(int k=0;k<4;k++){B v=p[k];for(int j=1;j<=k;j++)v=v-q[j]*c[k-j];c[k]=v*qi;}return c;}
J one(B a,J d){return quotient(J{a,a,B(0),B(0)},d);}
J twostep(B a,B b,J Bj,J d,J w){
 J wc,err;for(int k=0;k<4;k++){wc[k]=B(w[k].x,w[k].y,0);err[k]=B(0,0,w[k].r);}
 J U=plus(d,wc),T=prod(Bj,U);T[0]=T[0]+b;
 J base=quotient(scale(a,U),T);
 J Tfull=plus(T,prod(Bj,err));
 J correction=prod(quotient(J{a*b,B(0),B(0),B(0)},prod(T,Tfull)),err);
 return plus(base,correction);
}
struct Box{I sl,sh,tl,th;int dep;};
bool small(Box p,I &margin){try{
 B z=rot(realinterval(p.sl,p.sh)),eps=realinterval(p.tl,p.th);constexpr int K=32;
 J w{B(0,0,ceilq(p.sh,4+K)),B(0,0,ceilq(S,4+K)),B(0,0,ceilq(S,(4+K)*(4+K))),B(0,0,ceilq(S,(4+K)*(4+K)*(4+K)))};
 for(int j=K-1;j>=0;j--){B a=clip(B(1)-B(j)*eps);J d=w;d[0]=d[0]+B(j+4)+eps*z;d[1]=d[1]+eps;w=quotient(J{a*z,a,B(0),B(0)},d);}
 B fac=B(1)+B(3)*eps, m1=B(6)+fac*z,m2=B(20)*fac+eps*eps*z;
 B v=m1*m1*m1*m2*((eps+w[1])*w[3]-w[2]*w[2]);margin=v.x-v.r;return margin>0;
 }catch(Bad const&){return false;}}
bool large(Box p,I &margin){try{
 B u=realinterval(narrow(W(S)*S/p.sh),ceilq(W(S)*S,p.sl)),t=realinterval(p.tl,p.th),eps=t*u,it=rot(t);
 int K=int(ceilq(W(4)*p.sh,S))+4;bool exact=false;
 if(p.tl>0){W kn=W(p.sh)/p.tl+(p.sh%p.tl!=0);if(kn<=K){K=int(kn);exact=true;}}
 J w;if(exact)w={B(0),B(0),B(0),B(0)};else for(B &v:w)v=B(0,0,ceilq(p.sh,K+4));
 int j=K-1;
 // Independent split: first use a single step when j is even or its
 // diagonal is at least 3/2 the smallest s, then pair adjacent indices.
 for(;j>=0 && (j%2==0 || W(2)*(j+4)*S>W(3)*p.sl);--j){B a=rot(clip(B(1)-B(j)*eps));J d=w;d[0]=d[0]+B(j+4)*u+it;d[1]=d[1]+it;w=one(a,d);}
 for(;j>=1;j-=2){int k=j-1;B a=clip(B(1)-B(k)*eps),b=clip(B(1)-B(j)*eps),di=rot(B(k+4)*u);J Bj{t-di,di,-di,di};J d{B(j+4)*u+it,it,B(0),B(0)};w=twostep(a,b,Bj,d,w);}
 if(j==0){J d=w;d[0]=d[0]+B(4)*u+it;d[1]=d[1]+it;w=one(rot(B(1)),d);}
 B fac=B(1)+B(3)*eps,m1=B(6)*u*u+rot(fac),m2=B(20)*fac+rot(t*t);
 B v=m1*m1*m1*m2*((t-rot(w[1]))*rot(w[3])-w[2]*w[2]);margin=v.x-v.r;return margin>0;
 }catch(Bad const&){return false;}}
void certify(bool big,I sl,I sh,I tl,I th){
 std::vector<Box> todo{{sl,sh,tl,th,0}};uint64_t pass=0,skip=0,split=0;I minmargin=LIM-1;int maxdep=0;auto begin=std::chrono::steady_clock::now();
 while(!todo.empty()){
  Box p=todo.back();todo.pop_back();if(big&&W(101)*p.tl>p.sh){skip++;continue;}I margin=0;
  if((big?large:small)(p,margin)){pass++;minmargin=std::min(minmargin,margin);maxdep=std::max(maxdep,p.dep);}
  else{split++;if(p.dep>=60){fprintf(stderr,"FAIL depth %d %lld %lld %lld %lld\n",p.dep,(long long)p.sl,(long long)p.sh,(long long)p.tl,(long long)p.th);exit(1);}
   bool along_s=big?W(p.sh-p.sl)*(S+p.tl)>=W(p.th-p.tl)*p.sl:W(p.sh-p.sl)>=W(10)*(p.th-p.tl);
   if(along_s){I m=(p.sl+p.sh)/2;if(m==p.sl||m==p.sh)throw Bad{};todo.push_back({m,p.sh,p.tl,p.th,p.dep+1});todo.push_back({p.sl,m,p.tl,p.th,p.dep+1});}
   else{I m=(p.tl+p.th)/2;if(m==p.tl||m==p.th)throw Bad{};todo.push_back({p.sl,p.sh,m,p.th,p.dep+1});todo.push_back({p.sl,p.sh,p.tl,m,p.dep+1});}
  }
  if((pass+split)%100000==0)fprintf(stderr,"range %.0f..%.0f pass %llu split %llu skip %llu depth %d sec %.1f\n",double(sl)/S,double(sh)/S,(unsigned long long)pass,(unsigned long long)split,(unsigned long long)skip,maxdep,std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count());
 }
 assert(pass+skip==split+1);printf("PASS %s %.0f..%.0f pass=%llu skip=%llu split=%llu depth=%d min_margin_units=%lld (scale=2^48) seconds=%.2f\n",big?"large":"small",double(sl)/S,double(sh)/S,(unsigned long long)pass,(unsigned long long)skip,(unsigned long long)split,maxdep,(long long)minmargin,std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count());fflush(stdout);
}
int main(int argc,char**argv){
 if(argc==2&&std::string(argv[1])=="small"){certify(false,0,S,0,ceilq(S,100));return 0;}
 if(argc==3){I l=atoll(argv[1]),h=atoll(argv[2]);certify(true,l*S,h*S,0,13*S/4);return 0;}
 certify(false,0,S,0,ceilq(S,100));for(I s=1;s<250;s*=2)certify(true,s*S,std::min<I>(2*s,250)*S,0,13*S/4);
}
