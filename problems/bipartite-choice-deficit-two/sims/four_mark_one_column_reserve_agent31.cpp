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
R one=rat(1), L=rat(1024,343);
struct Box1{std::array<R,3>a;int dep;};
bool cert1(Box1 box){auto [t,v,w]=box.a;
 R s=t*v,u=t*(one-v),p=s*s*w*rat(1,4),A=one-s+p,C=rat(2)-rat(3)*s+rat(4)*p;
 R bb=(one-u*rat(1,2));R BB=bb*bb;
 R P=rat(5,4)*p*C*BB-L*t*A*BB+(one-p);
 return P.l>=0;
}
struct Box2{std::array<R,1>a;int dep;};
bool cert2(Box2 box){R s=box.a[0],x=s*rat(1,3),y=one-x;
 R P=rat(4)*(one-x*x*x)-L*(one+s)*(one+s)*y*y*y;
 return P.l>=0;
}
// Exact exhaustive dyadic cover of the unit cube.
template<class Box,int N,class Test> bool replay(Test cert,const char* label){
 Box start{};for(auto &a:start.a)a={0,B};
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
int main(){return !(replay<Box1,3>(cert1,"reserve cap")&&replay<Box2,1>(cert2,"triple-leaf charge"));}
