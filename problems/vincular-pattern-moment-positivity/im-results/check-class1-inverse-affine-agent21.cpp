// Exact affine interval certificate: Class 1, 2/3 <= q <= 9/10.
// Compile g++ -O3 -std=c++17; do not disable assertions.
// Default checks all bands. Optional end/start band labels for independent replay.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <array>
#include <vector>
#include <cstdlib>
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
V operator*(V a,V b){if(a.l>=0&&b.l>=0)return V(fl(I(a.l)*b.l,S),ce(I(a.h)*b.h,S));if(a.h<=0&&b.l>=0)return V(fl(I(a.l)*b.h,S),ce(I(a.h)*b.l,S));if(a.l>=0&&b.h<=0)return V(fl(I(a.h)*b.l,S),ce(I(a.l)*b.h,S));std::array<I,4> v={I(a.l)*b.l,I(a.l)*b.h,I(a.h)*b.l,I(a.h)*b.h};return V(fl(*std::min_element(v.begin(),v.end()),S),ce(*std::max_element(v.begin(),v.end()),S));}
V operator/(V a,V b){assert(b.l>0);if(a.l>=0)return V(fl(I(a.l)*S,b.h),ce(I(a.h)*S,b.l));if(a.h<=0)return V(fl(I(a.l)*S,b.l),ce(I(a.h)*S,b.h));return V(fl(I(a.l)*S,b.l),ce(I(a.h)*S,b.l));}
V absI(V a){return V(a.l>=0?a.l:a.h<=0?-a.h:0,std::max(a.h,-a.l));}
V nonnegative(V a){assert(a.h>=0);return V(std::max(0LL,a.l),a.h);}
// First-order affine interval model with rigorously enclosed quadratic remainder.
ll ma(V a){return std::max(a.h,-a.l);}
V point(ll a){return V(a,a);}
V neg(V a){return V(-a.h,-a.l);}
struct BadBox{};
struct F{
  V c,u,v;ll r;
  F(ll a=0):c(a),u(0),v(0),r(0){}
  F(V a,V b,V d,ll rr):c(a),u(b),v(d),r(rr){assert(r>=0);}
  ll rad()const{return narrow(I(ma(u))+ma(v)+r);}
  V range()const{ll d=rad();return V(narrow(I(c.l)-d),narrow(I(c.h)+d));}
};
F var(V x,bool first){ll mid=(x.l+x.h)/2,rad=std::max(mid-x.l,x.h-mid);return F(point(mid),first?point(rad):V(0),first?V(0):point(rad),0);}
F operator+(F a,F b){return F(a.c+b.c,a.u+b.u,a.v+b.v,narrow(I(a.r)+b.r));}
F operator-(F a,F b){return F(a.c-b.c,a.u-b.u,a.v-b.v,narrow(I(a.r)+b.r));}
F operator*(F a,F b){
  ll r=ce(I(ma(a.c))*b.r+I(ma(b.c))*a.r+I(a.rad())*b.rad(),S);
  return F(a.c*b.c,a.c*b.u+a.u*b.c,a.c*b.v+a.v*b.c,r);
}
F invF(F a){
  ll low=a.range().l;if(low<=0||a.c.l<=0)throw BadBox{};
  V ic=V(1)/a.c,ic2=ic*ic;ll rad=a.rad();
  V rem=(point(a.r)+point(rad)*point(rad)/point(low))*ic2;
  return F(ic,neg(a.u*ic2),neg(a.v*ic2),rem.h);
}
F operator/(F a,F b){return a*invF(b);}
// Reciprocal of truncated h; normalized coefficients are E_j times this upper factor.
constexpr int JMAX=220;
ll bound(V q,V x,bool g_needed, int J){
  F qf=var(q,true),xf=var(x,false);
  std::array<F,JMAX+2> Q;Q[0]=F(1);for(int j=1;j<=J+1;j++)Q[j]=Q[j-1]*qf;
  F rh=F(1)/(F(1)+xf);for(int k=1;k<=J;k++)rh=rh/(F(1)+Q[k]/xf);
  std::array<F,JMAX+1> E;E[0]=rh;
  for(int j=1;j<=J;j++)E[j]=E[j-1]*qf/((F(1)-Q[j])*(F(1)+Q[j]*xf));
  V bj=nonnegative(E[J].range());
  for(int i=0;i<J;i++){
    F u=xf*Q[i],a=u/(F(1)+u),L=a,au=a*u;
    for(int k=1;i+k<=J;k++){
      L=L*qf/(F(1)+au*Q[k]*(F(1)-Q[k]));
      E[i+k]=E[i+k]-E[i]*L;
    }
  }
  V A(0);for(int j=0;j<=J;j++)A=A+absI(E[j].range());
  V qpowJ=nonnegative(Q[J+1].range()),rho=q/(V(1)-qpowJ);
  V tail=(bj*rho/(V(1)-rho)*(V(1)-q)+x*qpowJ*A)/(V(1)-q-x*qpowJ*q);
  V g(1);
  if(g_needed){
    V xH(x.h,x.h),qH(q.h,q.h),qpow(1),t(1);
    for(int k=0;k<J;k++){t=t*qH*nonnegative(V(1)-(V(1)-qpow)/xH);g=g+t;qpow=qpow*qH;}
    g=g+t*qH/(V(1)-qH);
  }
  return ((A+tail)*g).h;
}
struct Box{V q,x;int depth;bool g_needed;};
int main(int argc,char**argv){
  int end=argc>1?atoi(argv[1]):90;assert(end>=70&&end<=90);
  int start=argc>2?atoi(argv[2]):70;
  // Explicit rational witness, q=89/100, m=26.
  V qr=rat(89,100),xr=V(27)-qr;
  assert((V(1)+(V(1)-qr*qr)*xr-qr*qr*(V(1)-qr)*(V(1)-qr)*xr*xr).h<0);
  assert(89>26+3);
  // Partition q bands, each with a certified integer bound on sum b_j.
  std::vector<std::pair<int,ll>> bands={{70,24},{75,65},{80,298},{85,4000},{90,800000}};
  int prev=0;
  long long total=0;ll maxb=0;
  for(auto [top,CB]:bands){
    if(top>end)break;
    if(top<start){prev=top;continue;}
    V q=rat(top,100),p(1),z(1);
    // Certify product lower with exact integer arithmetic at scale 2^48.
    for(int k=1;k<=150;k++){z=z*q;p=p*(V(1)-z);}p=p*(V(1)-z*q/(V(1)-q));assert(I(p.l)*CB>S);
    // Small u<=1/32: h lower from first 16 factors at q=2/3.
    V r(1),t(1),qlo=rat(2,3);for(int k=1;k<=16;k++){t=t*qlo;r=r/(V(1)+V(32)*t);}assert(I(r.h)*2*CB<S);
    // x>=40: F<=1 propagates via K_j, with stronger F*g<.99.
    V r0=q/(V(1)-q)/V(40);
    assert(((V(1)/V(41)+r0/((V(1)-r0)*(V(1)+(V(1)-q)*V(40))))/(V(1)-q)).h<rat(99,100).l);
    int J=top<=70?34:top<=75?40:top<=80?48:top<=85?62:94;
    std::vector<Box> todo;
    V qi(prev?rat(prev,100).l:rat(2,3).l,q.h);
    todo.push_back({qi,V(S/32,S),0,false});todo.push_back({qi,V(S,40*S),0,true});
    long long passed=0,split=0;int maxd=0;
    while(!todo.empty()){
      Box b=todo.back();todo.pop_back();
      ll ub=S;
      if(b.q.h-b.q.l<=S/64 && b.x.h-b.x.l<=b.x.l/8)
        try{ub=bound(b.q,b.x,b.g_needed,J);}catch(BadBox const&){}
      if(ub<rat(99,100).l){passed++;maxb=std::max(maxb,ub);maxd=std::max(maxd,b.depth);continue;}
      if(b.depth>=50){std::cerr<<"failed band "<<top<<" at "<<double(b.q.l)/S<<","<<double(b.q.h)/S<<" x "<<double(b.x.l)/S<<","<<double(b.x.h)/S<<" bound "<<double(ub)/S<<"\n";return 1;}
      if(I(b.q.h-b.q.l)*8*b.x.l>=I(b.x.h-b.x.l)*S){ll mid=(b.q.l+b.q.h)/2;todo.push_back({V(b.q.l,mid),b.x,b.depth+1,b.g_needed});todo.push_back({V(mid,b.q.h),b.x,b.depth+1,b.g_needed});}
      else{ll mid=(b.x.l+b.x.h)/2;todo.push_back({b.q,V(b.x.l,mid),b.depth+1,b.g_needed});todo.push_back({b.q,V(mid,b.x.h),b.depth+1,b.g_needed});}
      split++;
      if(split%100000==0)std::cerr<<"band "<<top<<" splits "<<split<<"\n";
    }
    total+=passed;std::cout<<"band="<<top<<" boxes="<<passed<<" splits="<<split<<" depth="<<maxd<<" max_scaled="<<maxb<<" scale="<<S<<std::endl;prev=top;
  }
  std::cout<<"total="<<total<<std::endl;
}
