// Exact fixed-point interval checker for all-degree rank-three boundary stability.
// GMP is used solely for exact Sturm counts at proposed Laguerre root brackets.
// Build: g++ -O3 -std=c++17 compact_exact.cpp -lgmpxx -lgmp -o compact_exact
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
using I=int64_t; using W=__int128_t;
constexpr I S=I(1)<<32, ZS=1000000;
I checked(W v){if(v<std::numeric_limits<I>::min()||v>std::numeric_limits<I>::max())throw std::runtime_error("int64 overflow");return I(v);}
I fl(W a,W b){if(b<=0)throw std::runtime_error("nonpositive divisor");W q=a/b;if(a<0&&a%b)--q;return checked(q);}
I ce(W a,W b){if(b<=0)throw std::runtime_error("nonpositive divisor");W q=a/b;if(a>0&&a%b)++q;return checked(q);}
struct IV{I l,h;};
IV add(IV a,IV b){return {checked(W(a.l)+b.l),checked(W(a.h)+b.h)};}
IV sub(IV a,IV b){return {checked(W(a.l)-b.h),checked(W(a.h)-b.l)};}
IV mul(IV a,IV b){W v[]={W(a.l)*b.l,W(a.l)*b.h,W(a.h)*b.l,W(a.h)*b.h};return {fl(*std::min_element(v,v+4),S),ce(*std::max_element(v,v+4),S)};}
IV divide(IV a,IV b){if(a.l<0||b.l<=0)throw std::runtime_error("bad positive division");return {fl(W(a.l)*S,b.h),ce(W(a.h)*S,b.l)};}
IV sq(IV a){if(a.l<0)throw std::runtime_error("negative square argument");return {fl(W(a.l)*a.l,S),ce(W(a.h)*a.h,S)};}
IV inv1(IV a){if(a.l<0)throw std::runtime_error("negative inv argument");return {fl(W(S)*S*S,W(S)*S+W(a.h)*a.h),ce(W(S)*S*S,W(S)*S+W(a.l)*a.l)};}
IV bellpoint(I a){if(a<0)throw std::runtime_error("negative bell argument");W d=W(S)*S+W(a)*a,n=W(S)*S*a;return {fl(n,d),ce(n,d)};}
IV bell(IV a){IV l=bellpoint(a.l),h=bellpoint(a.h);return {std::min(l.l,h.l),(a.l<=S&&a.h>=S)?S/2:std::max(l.h,h.h)};}
constexpr IV one{S,S};
struct Root{I l,h;};
struct Group{int lo,hi,c0n,c0d,c1n,c1d;std::vector<Root> z;};
// For the monic positive-argument Laguerre recurrence, sign changes in
// P_0(t),...,P_N(t) equal the number of eigenvalues above t.
// Use exact scaled P_j, with zero intermediate signs omitted.
struct Sturm{
 int n,cn,cd;mpz_class D;std::vector<mpz_class> a,b;
 Sturm(int n_,int cn_,int cd_):n(n_),cn(cn_),cd(cd_),a(n),b(n){
  // z=A/ZS, C=4n+2c, t=z^2/C=T/D; extra cd ensures cD integral.
  D=mpz_class(long(ZS))*long(ZS)*(4*n*cd+2*cn)*cd;
  for(int j=0;j<n;++j){a[j]=D*(2*j*cd+cn)/cd;b[j]=D*D*j*(j*cd+cn-cd)/cd;}
 }
 int count(I Z){mpz_class T=mpz_class(long(Z))*long(Z)*cd*cd;
  mpz_class p0=1,p1=T-a[0],p2;int prev=1,changes=0;
  auto take=[&](const mpz_class &p){int s=mpz_sgn(p.get_mpz_t());if(s){changes+=(s!=prev);prev=s;}};
  take(p1);for(int j=1;j<n;++j){p2=(T-a[j])*p1-b[j]*p0;take(p2);p0.swap(p1);p1.swap(p2);}
  if(p1==0)throw std::runtime_error("bracket hits exact eigenvalue");return changes;
 }
};
// The normalized Bessel series has coefficients (-z^2/4)^k/(k! (c)_k).
// Exact fixed-point interval accumulation, followed by alternating tail bound.
int bessel_sign(int cn,int cd,I Z){
 mpz_class scale;mpz_ui_pow_ui(scale.get_mpz_t(),10,200);
 mpz_class stop;mpz_ui_pow_ui(stop.get_mpz_t(),10,150);
 mpz_class lo=scale,hi=scale,sl=scale,sh=scale;
 mpz_class num=mpz_class(long(Z))*long(Z)*cd;
 for(int k=0;k<10000;++k){
  mpz_class den=mpz_class(4)*long(ZS)*long(ZS)*(k+1)*(cn+k*cd);
  lo=lo*num/den;hi=(hi*num+den-1)/den;
  if(num<=den&&hi<=stop){
   if(k%2==0)sl-=hi;else sh+=hi;
   if(sl>0)return 1;if(sh<0)return -1;throw std::runtime_error("Bessel endpoint sign unresolved");
  }
  if(k%2==0){sl-=hi;sh-=lo;}else{sl+=lo;sh+=hi;}
 }
 throw std::runtime_error("Bessel series cap");
}
constexpr int KB=16;
// Exact pi enclosure 3.14159265358979 < pi < 3.14159265358980, proved in continuum companion.
void verify_bessel(const Group& g,const std::vector<Root>& bs){
 if(int(bs.size())!=KB)throw std::runtime_error("wrong Bessel count");
 for(int j=1;j<=KB;++j){I l=bs[j-1].l,h=bs[j-1].h;
  if(l<=0||h<=l||h-l>10||h>60*ZS)throw std::runtime_error("bad Bessel bracket");
  if(2*g.c0n==g.c0d||2*g.c0n==3*g.c0d){
   int m=(2*g.c0n==g.c0d)?2*j-1:2*j;
   if(W(l)*200000000000000LL>=W(m)*314159265358979LL*ZS||W(h)*200000000000000LL<=W(m)*314159265358980LL*ZS)throw std::runtime_error("exact sine/cosine bracket");
  }else{
   int a,b;if(2*g.c0n<g.c0d){a=std::max(0,2*j-3);b=2*j-1;}else if(2*g.c0n<3*g.c0d){a=2*j-1;b=2*j;}else{a=2*j;b=2*j+1;}
   if(W(l)*200000000000000LL<=W(a)*314159265358980LL*ZS||W(h)*200000000000000LL>=W(b)*314159265358979LL*ZS)throw std::runtime_error("Bessel bracket outside indexed interval");
   if(bessel_sign(g.c0n,g.c0d,l)*bessel_sign(g.c0n,g.c0d,h)!=-1)throw std::runtime_error("Bessel sign bracket failed");
  }
 }
}
void verify_roots(const Group& g,const std::vector<Root>& bs){
 Sturm upper(g.lo,g.c1n,g.c1d);
 if(g.hi){Sturm lower(g.hi,g.c0n,g.c0d);for(int j=0;j<int(g.z.size());++j){if(lower.count(g.z[j].l)<g.hi-j||upper.count(g.z[j].h)>g.lo-j-1)throw std::runtime_error("root bracket failed");}}
 else {verify_bessel(g,bs);for(int j=0;j<int(g.z.size());++j){I a=j<KB?bs[j].l:bs.back().l+I(j+1-KB)*3140000-10000;if(g.z[j].l!=a||upper.count(g.z[j].h)>g.lo-j-1)throw std::runtime_error("infinite-degree root bracket failed");}}
}
struct Box{std::array<IV,3> a;int d;};
std::pair<I,I> upper(const Group& g,const Box& box){
 IV t=box.a[0],u=box.a[1],v=box.a[2];
 int k=std::min(int(g.z.size()),std::max(24,int(ce(W(4)*t.h,S))));
 if(k<=0)throw std::runtime_error("empty root list");
 IV uv=mul(u,v),A=add(add(one,u),uv),B=add(add(one,v),uv);I R=0,J=0;
 for(int j=0;j<k;++j){
  IV z{fl(W(g.z[j].l)*S,ZS),ce(W(g.z[j].h)*S,ZS)};
  IV x=sq(divide(z,t)),a=divide(u,x),alpha=inv1(a),aa=bell(a),b0=inv1(x),b1=sub(one,b0),b2=bell(x),cc=inv1(mul(v,x));
  IV rr=mul(mul(alpha,cc),sub(mul(v,b1),mul(A,b0)));
  IV ii=mul(cc,sub(mul(aa,b0),mul(mul(alpha,B),b2)));
  R=checked(W(R)+rr.h);J=checked(W(J)+ii.h);
 }
 if(!g.hi||k<g.hi){
  // Re K <= 1/(2x) everywhere, pi>157/50.
  // Lower z_i >= (i-d)*pi, d=3/2,1/2,0 in the respective c bands.
  int shift=2*g.c0n<g.c0d?3:(2*g.c0n<3*g.c0d?1:0);
  I L=2*k-shift,U=2*g.hi-shift;
  if(L<=0)throw std::runtime_error("invalid tail index");
  W num=W(t.h)*t.h*2500,den=W(157)*157*L*S;
  if(g.hi){num*=U-L;den*=U;}
  I tail=ce(num,den);
  if(g.hi)tail=std::min(tail,checked(W(g.hi-k)*v.h));
  if(v.l>0){
   I f=ce(W(t.h)*t.h*5000,W(157)*157*L*S);
   I h=ce(W(t.h)*t.h*10000,W(157)*157*L*L*S);
   W n4=W(f)*h,d4=W(3)*v.l;
   if(n4<W(tail)*d4)tail=std::min(tail,ce(n4,d4));
  }
  R=checked(W(R)+tail);
  if(W(2*(k+1)-shift)*157*S<W(100)*t.h)throw std::runtime_error("uncovered imaginary tail");
 }
 return {R,J};
}
void verify_boxes(const Group& g){
 I maxT=64*S;if(g.hi)maxT=std::min(maxT,I(4*g.hi+4)*S);
 std::vector<I> cuts;for(I t:{1,2,3,4,6,8,12,16,24,32,48,64})if(t*S<maxT)cuts.push_back(t*S);cuts.push_back(maxT);
 std::vector<Box> todo;for(int j=0;j+1<int(cuts.size());++j)todo.push_back({{{{cuts[j],cuts[j+1]},{0,S},{0,S}}},0});
 int nodes=0,depth=0,leaves=0;I margin=std::numeric_limits<I>::max();
 while(!todo.empty()){
  Box b=todo.back();todo.pop_back();++nodes;depth=std::max(depth,b.d);
  auto [r,i]=upper(g,b);I m=std::min(r,i);
  if(m<0){++leaves;margin=std::min(margin,-m);continue;}
  if(nodes>=2000000||b.d>=76){std::cerr<<"UNRESOLVED N "<<g.lo<<" "<<g.hi<<" depth "<<b.d<<" upper "<<r<<" "<<i<<" box ";for(auto a:b.a)std::cerr<<double(a.l)/S<<","<<double(a.h)/S<<" ";std::cerr<<"\n";throw std::runtime_error("unresolved box");}
  int axis=0;I best=b.a[0].h-b.a[0].l; // relative width T; other axes have denominator 1
  for(int j=1;j<3;++j)if(W(b.a[j].h-b.a[j].l)*b.a[0].l>W(best)*(axis==0?S:b.a[0].l)){axis=j;best=b.a[j].h-b.a[j].l;}
  I mid=b.a[axis].l+(b.a[axis].h-b.a[axis].l)/2;if(mid==b.a[axis].l||mid==b.a[axis].h)throw std::runtime_error("integer resolution exhausted");
  Box l=b,h=b;l.a[axis].h=mid;h.a[axis].l=mid;l.d=h.d=b.d+1;todo.push_back(h);todo.push_back(l);
 }
 std::cout<<"PASS c "<<g.c0n<<"/"<<g.c0d<<".."<<g.c1n<<"/"<<g.c1d<<" N "<<g.lo<<" "<<g.hi<<" nodes "<<nodes<<" leaves "<<leaves<<" depth "<<depth<<" min strict margin "<<margin<<"/"<<S<<std::endl;
}
int main(int argc,char**argv){
 int bands;if(!(std::cin>>bands)||bands<=0||bands>100)throw std::runtime_error("missing band count");
 int first=argc>1?std::stoi(argv[1]):1,last=argc>2?std::stoi(argv[2]):bands;
 int first_group=argc>3?std::stoi(argv[3]):1,last_group=argc>4?std::stoi(argv[4]):1000;
 int prevn=0,prevd=1;
 for(int band=1;band<=bands;++band){int cn,cd,dn,dd,G;std::cin>>cn>>cd>>dn>>dd>>G;
  if(!std::cin||cn<=0||cd<=0||dn<=0||dd<=0||cn>100000||cd>100000||dn>100000||dd>100000||10*cn<3*cd||dn>2*dd||W(cn)*dd>=W(dn)*cd||G<=0||G>512||(band>1&&W(cn)*prevd!=W(prevn)*cd))throw std::runtime_error("bad parameter band");
  if(band==1)std::cout<<"LOWER c "<<cn<<"/"<<cd<<std::endl;
  prevn=dn;prevd=dd;int next=1;
  for(int q=1;q<=G;++q){Group g;int k;g.c0n=cn;g.c0d=cd;g.c1n=dn;g.c1d=dd;std::cin>>g.lo>>g.hi>>k;
   if(!std::cin||g.lo!=next||g.lo>512||g.hi>511||k!=std::min(g.lo,256)||((g.hi==0)!=(q==G))||(g.hi&&g.hi<g.lo))throw std::runtime_error("bad degree group coverage");
   std::vector<Root> bs;if(!g.hi){bs.resize(KB);for(auto&z:bs)std::cin>>z.l>>z.h;}
   g.z.resize(k);for(auto&z:g.z){std::cin>>z.l>>z.h;if(!std::cin||z.l<ZS||z.h<z.l||z.h>2500*ZS)throw std::runtime_error("bad root interval");}
   next=g.hi+1;
   if(band<first||band>last||q<first_group||q>last_group)continue;
   verify_roots(g,bs);verify_boxes(g);
  }
 }
 std::cout<<"UPPER c "<<prevn<<"/"<<prevd<<"; ALL REQUESTED BANDS PASS "<<first<<".."<<last<<" of "<<bands<<std::endl;
}
