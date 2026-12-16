// Exact outward-rounded interval certificate for the rank-one nontriangle gap.
// C++17, GNU/Clang __int128. No floating-point arithmetic.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using i64=std::int64_t; using i128=__int128_t;
constexpr i64 Q=1000000000000LL, LIM=100000000000000000LL;
struct I { i64 l,h; };
i64 checked(i128 a) { if(a < -i128(LIM) || a > i128(LIM)) { std::cerr<<"range overflow\n";std::abort(); } return (i64)a; }
i64 down(i128 a,i128 b) { assert(b>0); i128 q=a/b,r=a%b; return checked(q-(r<0)); }
i64 up(i128 a,i128 b) { assert(b>0); i128 q=a/b,r=a%b; return checked(q+(r>0)); }
I rat(i64 a,i64 b=1) { return {down(i128(a)*Q,b),up(i128(a)*Q,b)}; }
I operator+(I a,I b){return {checked(i128(a.l)+b.l),checked(i128(a.h)+b.h)};}
I operator-(I a,I b){return {checked(i128(a.l)-b.h),checked(i128(a.h)-b.l)};}
I operator*(I a,I b){std::array<i128,4> v={i128(a.l)*b.l,i128(a.l)*b.h,i128(a.h)*b.l,i128(a.h)*b.h};return {down(*std::min_element(v.begin(),v.end()),Q),up(*std::max_element(v.begin(),v.end()),Q)};}
I operator/(I a,I b){assert(b.l>0);std::array<i64,4> L={down(i128(a.l)*Q,b.l),down(i128(a.l)*Q,b.h),down(i128(a.h)*Q,b.l),down(i128(a.h)*Q,b.h)};std::array<i64,4> H={up(i128(a.l)*Q,b.l),up(i128(a.l)*Q,b.h),up(i128(a.h)*Q,b.l),up(i128(a.h)*Q,b.h)};return {*std::min_element(L.begin(),L.end()),*std::max_element(H.begin(),H.end())};}
I sq(I a){i128 l=i128(a.l)*a.l,h=i128(a.h)*a.h;return {a.l<=0 && a.h>=0?0:down(std::min(l,h),Q),up(std::max(l,h),Q)};}
i64 isqrt(i128 a){assert(a>=0);i128 l=0,h=1;while(h*h<=a)h*=2;while(h-l>1){i128 m=(l+h)/2;if(m*m<=a)l=m;else h=m;}return checked(l);}
I root(I a){assert(a.l>=0);i128 l=i128(a.l)*Q,h=i128(a.h)*Q; i64 L=isqrt(l),H=isqrt(h);return {L,H+(i128(H)*H<h)};}
I nonneg(I a){return {std::max<i64>(0,a.l),std::max<i64>(0,a.h)};}
I mn(I a,I b){return {std::min(a.l,b.l),std::min(a.h,b.h)};}
I pt(i64 a){return {a,a};}
struct Box {std::array<I,3> a; int depth;};
// 0=split, 1=domain, 2=squared-mass, 3=row, 4=triangle,
// 5=three-label Gaussian, 6=two-label diffuse extension.
int classify(Box &box,I D){
 auto &x=box.a[0],&y=box.a[1],&z=box.a[2];
 const I one=rat(1), two=rat(2);
 for(int k=0;k<2;k++){
  x.l=std::max(x.l,y.l);y.l=std::max(y.l,z.l);
  y.h=std::min(y.h,x.h);z.h=std::min(z.h,y.h);
  x.h=std::min(x.h,D.h-y.l-z.l);y.h=std::min(y.h,D.h-x.l-z.l);z.h=std::min(z.h,D.h-x.l-y.l);
  if(x.h<x.l||y.h<y.l||z.h<z.l)return 1;
 }
 I t=nonneg(D-x-y-z), P=sq(x)+sq(y)+sq(z);
 i64 qlo=std::max<i64>(0,(D-sq(D)-P).l),qhi=(mn(z,t)*t).h;
 if(qlo>qhi)return 2;
 i64 Rhi=std::min(sq(D).h,D.h-P.l-qlo);
 if(Rhi<0)return 2;
 I S=pt((t+I{qlo,qhi}/(one-z)).h);
 auto b2=[&](I v){return v/(one-v);};
 I X=b2(x),Y=b2(y),Z=b2(z),rr=sq(pt(Rhi));
 auto row=[&](I v,I others){I lhs=two*v*(one-v)*sq(one-v);I rhs=rr*(others+S);return lhs.l>rhs.h;};
 if(row(x,Y+Z)||row(y,X+Z)||row(z,X+Y))return 3;
 I a=root(X),b=root(Y),c=root(Z),ab=a*b;
 if((ab+a*c+b*c).l>=Q)return 4;
 if(ab.h<Q){I G=(a+b)/(one-ab);I U=(rat(8,5)+rat(5,2)*sq(G))*S;if(U.h<Q)return 5;}
 I u=x+y;
 if(u.h<Q){
  I g=nonneg((a-b)/(one+ab)),g2=sq(g),H=one+one/(one-u),lambda=H+g2;
  I A=lambda+g2-one;
  if(A.l>0){I den=one-g2/A;
   if(den.l>0){I K=lambda/den;
    I denf=sq(root(one-z)-g*root(z))+lambda*z;
    if(denf.l>0){I fz=lambda*z/denf;I V=two*fz+K*t;if(V.h<Q)return 6;}
   }
  }
 }
 return 0;
}
int main(int argc,char**argv){
 I D=rat(153,200); if(argc==2 && std::string(argv[1])=="--77")D=rat(77,100); else if(argc==2 && std::string(argv[1])=="--771")D=rat(771,1000); else if(argc!=1){std::cerr<<"usage: checker [--77|--771]\n";return 2;}
 std::vector<Box> todo; todo.push_back({{I{Q-D.h,D.h},I{0,D.h},I{0,D.h}},0});
 std::array<std::uint64_t,7> counts{};int depth=0;std::uint64_t total=0;
 while(!todo.empty()){
  Box B=todo.back();todo.pop_back();total++;depth=std::max(depth,B.depth);int r=classify(B,D);counts[r]++;
  if(r)continue;
  int k=0;for(int j=1;j<3;j++)if(B.a[j].h-B.a[j].l>B.a[k].h-B.a[k].l)k=j;
  i64 l=B.a[k].l,h=B.a[k].h;
  if(h-l<=1||B.depth>100){std::cerr<<"UNCERTIFIED depth="<<B.depth<<" boxes="<<total<<"\n";for(I a:B.a)std::cerr<<a.l<<" "<<a.h<<"\n";return 1;}
  i64 m=l+(h-l)/2;Box C=B;C.a[k].h=m;B.a[k].l=m;C.depth++;B.depth++;todo.push_back(B);todo.push_back(C);
 }
 std::cout<<"PASS scale="<<Q<<" D="<<D.l<<"/"<<Q<<" boxes="<<total<<" max_depth="<<depth<<"\n";
 for(int j=0;j<7;j++)std::cout<<j<<" "<<counts[j]<<"\n";
 return 0;
}
