#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using I=int64_t; using W=__int128_t;
constexpr I B=I(1)<<40;
I flo(W n,W d){assert(d>0);W q=n>=0?n/d:-((-n+d-1)/d);assert(q>std::numeric_limits<I>::min() && q<=std::numeric_limits<I>::max());return I(q);} I cei(W n,W d){return -flo(-n,d);}
struct R{I l,h;};
R rat(I n,I d=1){return{flo(W(n)*B,d),cei(W(n)*B,d)};}
R operator+(R a,R b){return{a.l+b.l,a.h+b.h};} R operator-(R a,R b){return{a.l-b.h,a.h-b.l};}
R operator*(R a,R b){W x[4]={W(a.l)*b.l,W(a.l)*b.h,W(a.h)*b.l,W(a.h)*b.h};return{flo(*std::min_element(x,x+4),B),cei(*std::max_element(x,x+4),B)};}
R operator/(R a,R b){assert(b.l>0); W n[2]={W(a.l)*B,W(a.h)*B};return{std::min(flo(n[0],b.l),flo(n[0],b.h)),std::max(cei(n[1],b.l),cei(n[1],b.h))};}
R pos(R a){return{std::max(I(0),a.l),std::max(I(0),a.h)};} R cap(R a,I lo,I hi){return{std::max(a.l,lo),std::min(a.h,hi)};}
R one=rat(1), L=rat(1024,343);
struct CD{R c,d;};
CD cd(R p,R c,R g,R h){
 R K=L*(p+c)-one-g*h; R C;
 if(K.h<=0)C=rat(0);
 else {
  // g/(g+h) increases with g and decreases with h. Bound it in [0,1]
  // directly, never dividing by an arbitrarily small independent denominator.
  I dl=g.l+h.h, du=g.h+h.l;
  R ratio{dl?flo(W(g.l)*B,dl):0,du?cei(W(g.h)*B,du):B};
  C=pos(K)*ratio;
 }
 C=cap(C,0,g.h);R D=cap(p-C*(one-p),0,p.h);return{C,D};
}
struct Box1{std::array<R,3>a;int dep;};
bool cert1(Box1 box){auto [p,q,c]=box.a;
 // restrict by sum; also p<=q ordering
 if(p.l+q.l+c.l>B || p.l>q.h)return true;
 p.h=std::min({p.h,B-q.l-c.l,q.h});q.h=std::min(q.h,B-p.l-c.l);c.h=std::min(c.h,B-p.l-q.l);q.l=std::max(q.l,p.l);
 if(p.h<p.l||q.h<q.l||c.h<c.l)return true;
 R g=p/(one-p),j=q/(one-q),h=c/(one-c);
 auto [cp,dp]=cd(p,c,g,h);auto [cq,dq]=cd(q,c,j,h);
 R Q=one+h+h*(g+j)-(L-one)*(p+q)-L*c+cp*p+cq*q;
 // use simplex to sharpen negative linear term: -(L-1)*(p+q)-L*c >= -(L-1)-c
 Q.l=std::max(Q.l,(one+h+h*(g+j)-(L-one)-c+cp*p+cq*q).l);
 if(Q.l>=0)return true;
 return W(4)*dp.l*dq.l>=W(Q.l)*Q.l;
}
struct Box2{std::array<R,4>a;int dep;};
bool cert2(Box2 box){auto [p,q,w,c]=box.a;
 if(p.l+q.l+w.l+c.l>B || p.l>q.h)return true;
 p.h=std::min({p.h,B-q.l-w.l-c.l,q.h});q.h=std::min(q.h,B-p.l-w.l-c.l);w.h=std::min(w.h,B-p.l-q.l-c.l);c.h=std::min(c.h,B-p.l-q.l-w.l);q.l=std::max(q.l,p.l);
 if(p.h<p.l||q.h<q.l||w.h<w.l||c.h<c.l)return true;
 R a[3]={p,q,w},b[3]={one-p,one-q,one-w},g[3]={p/(one-p),q/(one-q),w/(one-w)},h=c/(one-c),K[3],x[3],y[3];
 R half=rat(1,2),A=p*q*w;
 for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;K[i]=one+h+h*(g[j]+g[k])-L*cap(a[j]+a[k]+c,0,B);x[i]=cap((one+a[i]-a[j]-a[k])*half,0,B);}
 y[0]=rat(0);y[1]=cap(q-p,0,B);y[2]=b[1];
 auto cw=cd(w,c,g[2],h).c;
 R V0=A,V1=A*(one-x[0]/(rat(3)*b[2]));
 for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;V0=V0+a[i]*x[i]+K[i]*x[j]*x[k];V1=V1+a[i]*(x[i]+y[i])*half+K[i]*(x[j]*y[k]+y[j]*x[k])*half;}
 V1=V1-cw*x[2]*x[0];
 return V0.l>=0&&V1.l>=0;
}

// Start from the dyadic enclosure of [0,9/10]^N. Each split is exact,
// with a common midpoint (no gap); simplex clipping is conservative.
template<class Box,int N,class Test> bool replay(Test cert,const char* label){
 I cap9=rat(9,10).h;Box start{};for(auto &a:start.a)a={0,cap9};
 std::vector<Box>todo{start};uint64_t nodes=0,leaves=0;int depth=0;
 while(!todo.empty()){
  auto b=todo.back();todo.pop_back();nodes++;depth=std::max(depth,b.dep);
  if(cert(b)){leaves++;continue;}
  int k=0;for(int j=1;j<N;j++)if(b.a[j].h-b.a[j].l>b.a[k].h-b.a[k].l)k=j;
  auto r=b.a[k];if(r.h-r.l<=1||b.dep>100){std::cerr<<label<<" FAIL depth="<<b.dep<<"\n";return false;}
  I m=(r.l+r.h)/2;Box t=b;t.dep=b.dep+1;b.dep=t.dep;t.a[k].h=m;b.a[k].l=m;
  todo.push_back(b);todo.push_back(t);
 }
 std::cout<<label<<" PASS nodes="<<nodes<<" leaves="<<leaves<<" depth="<<depth<<"\n";
 return true;
}
int main(){return !(replay<Box1,3>(cert1,"one-row face")&&replay<Box2,4>(cert2,"two-row face"));}
