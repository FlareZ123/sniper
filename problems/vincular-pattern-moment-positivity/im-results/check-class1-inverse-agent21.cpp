// Exact directed-rounding interval certificate for Class 1, q in [1/3,2/3].
// Compile with g++ -O3 -std=c++17 (do not disable assertions).
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <array>
#include <vector>
using I=__int128_t;
using ll=long long;
constexpr ll S=1LL<<48;
ll narrow(I q){assert(q>=-(I(1)<<62)&&q<(I(1)<<62));return ll(q);}
ll fl(I a,I b){assert(b>0);I q=a/b,r=a%b;if(r<0)--q;return narrow(q);}
ll ce(I a,I b){return -fl(-a,b);}
struct V{ll l,h; V(ll v=0):l(narrow(I(v)*S)),h(l){} V(ll a,ll b):l(a),h(b){assert(a<=b);} };
V rat(ll a,ll b){return V(fl(I(a)*S,b),ce(I(a)*S,b));}
V operator+(V a,V b){return V(narrow(I(a.l)+b.l),narrow(I(a.h)+b.h));}
V operator-(V a,V b){return V(narrow(I(a.l)-b.h),narrow(I(a.h)-b.l));}
V operator*(V a,V b){std::array<I,4> v={I(a.l)*b.l,I(a.l)*b.h,I(a.h)*b.l,I(a.h)*b.h};return V(fl(*std::min_element(v.begin(),v.end()),S),ce(*std::max_element(v.begin(),v.end()),S));}
V operator/(V a,V b){assert(b.l>0);std::array<I,4> x={I(a.l)*S,I(a.l)*S,I(a.h)*S,I(a.h)*S};std::array<ll,4> lo={fl(x[0],b.l),fl(x[1],b.h),fl(x[2],b.l),fl(x[3],b.h)},hi={ce(x[0],b.l),ce(x[1],b.h),ce(x[2],b.l),ce(x[3],b.h)};return V(*std::min_element(lo.begin(),lo.end()),*std::max_element(hi.begin(),hi.end()));}
V absI(V a){return V(a.l>=0?a.l:a.h<=0?-a.h:0,std::max(a.h,-a.l));}
V nonnegative(V a){assert(a.h>=0);return V(std::max(0LL,a.l),a.h);}
constexpr int J=30;
ll bound(V q,V x){
  std::array<V,J+2> Q;Q[0]=V(1);for(int j=1;j<=J+1;j++)Q[j]=Q[j-1]*q;
  std::array<V,J+1> E,B;
  E[0]=B[0]=V(1);
  for(int j=1;j<=J;j++)B[j]=B[j-1]*q/((V(1)-Q[j])*(V(1)+Q[j]*x));
  for(int j=1;j<=J;j++)E[j]=B[j];
  for(int i=0;i<J;i++){
    V u=x*Q[i],a=u/(V(1)+u),L=a,au=a*u;
    for(int k=1;i+k<=J;k++){
      L=L*q/(V(1)+au*Q[k]*(V(1)-Q[k]));
      E[i+k]=E[i+k]-E[i]*L;
    }
  }
  V A(0);for(auto e:E)A=A+absI(e);
  V tail=V(48)*Q[J+1]*(V(15)+x*A);
  // g increases in both variables (on x>=1); use monotonicity at upper endpoints.
  V xH(x.h,x.h),qH(q.h,q.h),qpow(1),t(1),g(1);
  for(int k=0;k<J;k++){
    t=t*qH*nonnegative(V(1)-(V(1)-qpow)/xH);g=g+t;qpow=qpow*qH;
  }
  g=g+t*qH/(V(1)-qH);
  // h>= (x+1) product_{k=1}^J (1+q^k/x).
  V h=V(1)+x;for(int k=1;k<=J;k++)h=h*(V(1)+Q[k]/x);
  return ((A+tail)*g/h).h;
}
struct Box{V q,x;int depth;};
int main(){
  // (q;q)_infty>1/15 at q=2/3; finite product times union bound.
  V q=rat(2,3),p(1),z(1);for(int k=1;k<=12;k++){z=z*q;p=p*(V(1)-z);}p=p*(V(1)-z*q/(V(1)-q));assert(p.l>rat(1,15).h);
  // sum b_j = 1/(q;q)_infty <15. sum c_j = product(1+q^k) <6
  // Bound exp(sum tail) by 1/(1-sum tail) for sum tail<1.
  p=V(1);z=V(1);for(int k=1;k<=12;k++){z=z*q;p=p*(V(1)+z);}p=p/(V(1)-z*q/(V(1)-q));assert(p.h<V(6).l);
  // x>=40: [1+240*5/(1+x/3)^2] *3/(1+x) < 1.
  assert(((V(1)+V(1200)/((V(1)+rat(40,3))*(V(1)+rat(40,3))))*V(3)/V(41)).h<rat(99,100).l);
  // Explicit rational witness q=17/26, m=13, x=m+1-q.
  V qr=rat(17,26),xr=V(14)-qr;
  assert((V(1)+(V(1)-qr*qr)*xr-qr*qr*(V(1)-qr)*(V(1)-qr)*xr*xr).h<0);
  assert(17>13+3);
  std::vector<Box> todo;
  todo.push_back({V(rat(1,3).l,rat(2,3).h),V(S,40*S),0});
  ll maxb=0;long long passed=0,split=0;int maxd=0;
  while(!todo.empty()){
    Box b=todo.back();todo.pop_back();ll ub=(b.q.h-b.q.l>S/32 || b.x.h-b.x.l>b.x.l/8) ? S : bound(b.q,b.x);
    if(ub<rat(99,100).l){passed++;maxb=std::max(maxb,ub);maxd=std::max(maxd,b.depth);continue;}
    if(b.depth>=40){std::cerr<<"failed at "<<double(b.q.l)/S<<","<<double(b.q.h)/S<<" x "<<double(b.x.l)/S<<","<<double(b.x.h)/S<<" bound "<<double(ub)/S<<"\n";return 1;}
    // Split on relative width; no floating-point decision.
    if(I(b.q.h-b.q.l)*4*b.x.l>=I(b.x.h-b.x.l)*S){ll mid=(b.q.l+b.q.h)/2;todo.push_back({V(b.q.l,mid),b.x,b.depth+1});todo.push_back({V(mid,b.q.h),b.x,b.depth+1});}
    else{ll mid=(b.x.l+b.x.h)/2;todo.push_back({b.q,V(b.x.l,mid),b.depth+1});todo.push_back({b.q,V(mid,b.x.h),b.depth+1});}
    split++;
  }
  std::cout<<"certified boxes="<<passed<<" splits="<<split<<" depth="<<maxd<<" max_scaled_bound="<<maxb<<" scale="<<S<<"\n";
}
