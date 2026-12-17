// Exact dyadic interval exclusion of the edge-to-edge four-quad equilateral system.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using Z=std::int64_t; using W=__int128_t;
constexpr Z S=Z(1)<<32;
Z checked(W x){assert(x>=std::numeric_limits<Z>::min()&&x<=std::numeric_limits<Z>::max());return Z(x);}
Z fl(W a,W b){assert(b>0);return checked(a/b-(a<0&&a%b!=0));}
Z ce(W a,W b){return -fl(-a,b);}
struct I{Z l,h; I():l(0),h(0){} I(Z a,Z b):l(a),h(b){} bool zero()const{return l<=0&&h>=0;} Z width()const{return h-l;}};
I k(Z n,Z d=1){assert(S%d==0);return I(n*(S/d),n*(S/d));}
I operator+(I a,I b){return I(checked(W(a.l)+b.l),checked(W(a.h)+b.h));}
I operator-(I a,I b){return I(checked(W(a.l)-b.h),checked(W(a.h)-b.l));}
I operator*(I a,I b){W x=W(a.l)*b.l,y=W(a.l)*b.h,z=W(a.h)*b.l,t=W(a.h)*b.h;return I(fl(std::min({x,y,z,t}),S),ce(std::max({x,y,z,t}),S));}
bool safe_div(I b){return b.l>=S/1048576||b.h<=-S/1048576;}
I operator/(I a,I b){assert(safe_div(b));if(b.h<0)return (k(0)-a)/(k(0)-b); W x=W(a.l)*S,y=W(a.h)*S;return I(std::min(fl(x,b.l),fl(x,b.h)),std::max(ce(y,b.l),ce(y,b.h)));}
I sq(I a){W x=W(a.l)*a.l,y=W(a.h)*a.h;return I(a.zero()?0:fl(std::min(x,y),S),ce(std::max(x,y),S));}
Z isqrt(W a){assert(a>=0);W lo=0,hi=W(1)<<38;assert(hi*hi>a);while(hi-lo>1){W m=(lo+hi)/2;if(m*m<=a)lo=m;else hi=m;}return Z(lo);}
I rt(I a){assert(a.h>=0);Z l=isqrt(W(std::max<Z>(a.l,0))*S),h=isqrt(W(a.h)*S);if(W(h)*h<W(a.h)*S)h++;return I(l,h);}
bool meet(I &a,I b){a.l=std::max(a.l,b.l);a.h=std::min(a.h,b.h);return a.l<=a.h;}
bool overlap(I a,I b){return std::max(a.l,b.l)<=std::min(a.h,b.h);}
using P=std::array<I,2>;
I det(P a,P b,P c){return (b[0]-a[0])*(c[1]-b[1])-(b[1]-a[1])*(c[0]-b[0]);}
I dist(P a,P b){I dx=a[0]-b[0],dy=a[1]-b[1];return rt(sq(dx+k(1,2)*dy)+k(3,4)*sq(dy));}
using Box=std::array<I,7>;
const I unit{0,S};
// v=(x,y,r,g,z,h,w); P=(1-x,x), U=(0,y), R=(0,r), O=(g,z), T=(h,w).
// Variables are affine equilateral coordinates B=(0,0), C=(1,0), A=(0,1).
bool prune(Box &b){
 I &x=b[0],&y=b[1],&r=b[2],&g=b[3],&z=b[4],&h=b[5],&w=b[6];
 const I one=k(1),quarter=k(1,4),half=k(1,2),zero=k(0);
 for(int it=0;it<4;++it){
  Z old=0;for(auto a:b)old+=a.width();
  if(!meet(y,I(r.l,S))||!meet(r,I(0,y.h))||!meet(g,I(0,S-z.l))||!meet(z,I(0,S-g.l))||!meet(h,I(0,S-w.l))||!meet(w,I(0,S-h.l)))return false;
  if(!meet(w,quarter-r*h))return false;
  if(safe_div(h)&&!meet(r,(quarter-w)/h))return false;
  if(safe_div(r)&&!meet(h,(quarter-w)/r))return false;
  I beta=one-g-z;if(!meet(beta,unit))return false;
  if(!overlap((one-y)*g+(one-x)*beta,quarter))return false;
  if(safe_div(beta)&&!meet(x,one-(quarter-(one-y)*g)/beta))return false;
  if(safe_div(g)&&!meet(y,one-(quarter-(one-x)*beta)/g))return false;
  if(safe_div(one-x)&&!meet(z,one-g-(quarter-(one-y)*g)/(one-x)))return false;
  if(safe_div(x-y)&&!meet(g,(quarter-(one-x)*(one-z))/(x-y)))return false;
  if(!overlap(h*(z-r)+g*(y-w),quarter))return false;
  if(safe_div(g)&&!meet(y,w+(quarter-h*(z-r))/g))return false;
  if(safe_div(h)){if(!meet(z,r+(quarter-g*(y-w))/h)||!meet(r,z-(quarter-g*(y-w))/h))return false;}
  if(safe_div(y-w)&&!meet(g,(quarter-h*(z-r))/(y-w)))return false;
  if(safe_div(z-r)&&!meet(h,(quarter-g*(y-w))/(z-r)))return false;
  P A{zero,one},B{zero,zero},C{one,zero},Pp{one-x,x},U{zero,y},R{zero,r},O{g,z},T{h,w};
  std::array<std::array<P,4>,4> cells{{{{A,U,O,Pp}},{{U,R,T,O}},{{R,B,C,T}},{{C,Pp,O,T}}}};
  for(auto &cell:cells)for(int j=0;j<4;++j)if(det(cell[j],cell[(j+1)%4],cell[(j+2)%4]).h<0)return false;
  I u=dist(U,O),v=dist(Pp,O),j=dist(O,T),s=dist(R,T),t=dist(C,T);
  I j0=k(3,2)-x-y+r;
  if(!overlap(j,j0)||!overlap(v,s+y-half)||!overlap(u,t+x+r-half))return false;
  if(!meet(y,v-s+half)||!meet(x,u-t-r+half)||!meet(r,u-t-x+half))return false;
  if(!meet(x,k(3,2)-y+r-j)||!meet(y,k(3,2)-x+r-j)||!meet(r,j-k(3,2)+x+y))return false;
  // Metric squared OT equation provides an additional interval constraint.
  I dx=g-h,dy=z-w;
  if(!overlap(sq(k(3,2)-x-y+r),sq(dx+half*dy)+k(3,4)*sq(dy)))return false;
  Z now=0;for(auto a:b)now+=a.width();if(old-now<S/1024)break;
 }
 return true;
}
int main(){
 Box root;root.fill(unit);std::vector<std::pair<Box,int>> todo;todo.push_back({root,0});std::uint64_t nodes=0,split=0;int depth=0;
 while(!todo.empty()){
  auto [b,d]=todo.back();todo.pop_back();nodes++;depth=std::max(depth,d);
  if(!prune(b))continue;
  int ix=0;for(int j=1;j<7;++j)if(b[j].width()>b[ix].width())ix=j;
  if(b[ix].width()<=1){std::cout<<"INCONCLUSIVE dyadic resolution at node "<<nodes<<"\n";return 2;}
  Z mid=b[ix].l+b[ix].width()/2;Box right=b;b[ix].h=mid;right[ix].l=mid;todo.push_back({right,d+1});todo.push_back({b,d+1});split++;
  if(nodes%1000000==0)std::cerr<<nodes<<" nodes, depth "<<depth<<" stack "<<todo.size()<<"\n";
  if(nodes>50000000){std::cout<<"INCONCLUSIVE node budget\n";return 2;}
 }
 std::cout<<"PASS: exact dyadic interval exclusion, nodes="<<nodes<<", splits="<<split<<", maxdepth="<<depth<<"\n";return 0;
}
