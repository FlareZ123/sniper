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

// A local shape deformation in mean-frequency coordinates.  If W=3-p and
// V=1-q=theta W, H=3 Re G+Im G, G=1/(x^2-3+W+i(3x-(1-V)/x)).
// Certify the strict sign of H at W=0, then of its directional derivative.
IV neg(IV a){return {-a.h,-a.l};}
IV sqsigned(IV a){I l=(a.l<=0&&a.h>=0)?0:std::min(std::abs(a.l),std::abs(a.h));I h=std::max(std::abs(a.l),std::abs(a.h));return sq({l,h});}
IV divsigned(IV a,IV b){if(b.l<=0)throw std::runtime_error("bad signed division");W n1=W(a.l)*S,n2=W(a.h)*S;return {fl(n1,a.l>=0?b.h:b.l),ce(n2,a.h>=0?b.l:b.h)};}
IV rat(I n,I d){return {fl(W(n)*S,d),ce(W(n)*S,d)};}
IV times(IV a,I n){if(n<0)return times(neg(a),-n);return {checked(W(a.l)*n),checked(W(a.h)*n)};}
I derivative_upper(const Group& g,const Box& box){
 IV t=box.a[0],w=box.a[1],theta=box.a[2];I U=0;
 int k=std::min(4,int(g.z.size()));
 for(int j=0;j<k;j++){
  IV z{fl(W(g.z[j].l)*S,ZS),ce(W(g.z[j].h)*S,ZS)};
  IV x=sq(divide(z,t)),a=add(sub(sq(x),times(one,3)),w),b=sub(times(x,3),divide(sub(one,mul(theta,w)),x));
  IV d=add(sqsigned(a),sqsigned(b));if(d.l<=0)return S;
  IV re=divsigned(a,d),im=divsigned(neg(b),d),X=sub(sqsigned(re),sqsigned(im)),Y=times(mul(re,im),2);
  IV D=add(neg(add(times(X,3),Y)),mul(divide(theta,x),sub(times(Y,3),X)));
  U=checked(W(U)+D.h);
 }
 // Omitted x >= ((j-3/2)*pi/T)^2, T <= 3.1+2^-32,
 // hence x^2>=6 and theta/x<1.  |3Re+Im|<=32/x^4.  The
 // integral tail after root 4 is < 1/100 using pi>3.14.
 if(!g.hi||g.hi>k){if(k<4)throw std::runtime_error("local derivative tail");U=checked(W(U)+ce(S,100));}
 return U;
}
// Monotonicity-enhanced scalar projection h(x)=(3x^4-3x^3-9x^2+x)/(1+x^2)^3.
// Direct h on point intervals, derivative sign by Horner interval; if uncertain,
// fall back to the existing full factored interval expression.
IV scalar_h(IV x){IV a=inv1(x),b=bell(x),d=sub(one,a);return mul(a,add(times(mul(d,sub(d,times(a,3))),3),mul(b,sub(a,times(d,3)))));}
// Correct expression: a[3 d(d-3a) + b(a-3d)] would add one factor a too many.
// h=3*d*(d-3a)*a + b*(a-3d)*a. This is the displayed identity.
I scalar_upper(const Group& g,IV t){
 int k=std::min(int(g.z.size()),std::max(32,int(ce(W(4)*t.h,S))));I U=0;
 for(int j=0;j<k;j++){
  IV z{fl(W(g.z[j].l)*S,ZS),ce(W(g.z[j].h)*S,ZS)},x=sq(divide(z,t));
  // h derivative sign = -(6x^5-9x^4-48x^3+14x^2+18x-1).
  IV H=scalar_h(x);if(x.h<8*S){
   IV P=sub(times(x,6),times(one,9));P=sub(mul(P,x),times(one,48));P=add(mul(P,x),times(one,14));P=add(mul(P,x),times(one,18));P=sub(mul(P,x),one);
   if(P.l>=0)H=scalar_h({x.l,x.l});else if(P.h<=0)H=scalar_h({x.h,x.h});
  }else if(x.l>=8*S){
   // At x>=8, 6x^5-9x^4-48x^3>0 and remaining terms positive.
   H=scalar_h({x.l,x.l});
  }
  U=checked(W(U)+H.h);
 }
 if(!g.hi||g.hi>k){if(k<32)throw std::runtime_error("local scalar tail");
  // h(x)<=3/x^2; sum <=3*(3.101/3.14)^4/[3*(32-1.5)^3]<1/28000.
  U=checked(W(U)+ce(S,28000));
 }
 return U;
}
bool local_certificate(const Group& g){
 if(g.lo<2||3*g.c1n>g.c1d)return false;
 IV t{fl(W(5)*S,2),ce(W(31)*S,10)};
 std::vector<IV> todo{t};int n=0;
 while(!todo.empty()){IV a=todo.back();todo.pop_back();++n;
  if(scalar_upper(g,a)<0)continue;
  if(n>20000||a.h-a.l<=S/1000000)return false;
  I m=a.l+(a.h-a.l)/2;todo.push_back({m,a.h});todo.push_back({a.l,m});
 }
 std::vector<Box> st{{{{t,{0,ce(S,25)},{fl(W(9)*S,10),ce(W(11)*S,10)}}},0}};int m=0;
 while(!st.empty()){Box b=st.back();st.pop_back();++m;
  if(derivative_upper(g,b)<0)continue;
  if(m>100000||b.d>=40)return false;
  // Scaled widths of T,W,theta.
  I scales[3]={2,25,5};int axis=0;for(int j=1;j<3;j++)if(W(b.a[j].h-b.a[j].l)*scales[j]>W(b.a[axis].h-b.a[axis].l)*scales[axis])axis=j;
  I mid=b.a[axis].l+(b.a[axis].h-b.a[axis].l)/2;if(mid==b.a[axis].l||mid==b.a[axis].h)return false;
  Box l=b,h=b;l.a[axis].h=mid;h.a[axis].l=mid;l.d=h.d=b.d+1;st.push_back(h);st.push_back(l);
 }
 std::cout<<"LOCAL "<<g.lo<<" "<<g.hi<<" scalar "<<n<<" derivative "<<m<<std::endl;return true;
}
bool inside_local(const Box& b){
 IV t=b.a[0],u=b.a[1],v=b.a[2];if(W(u.l)*100<86*W(S)||W(v.l)*100<86*W(S))return false;
 IV mean=divide(add(add(one,u),divide(one,v)),times(one,3)),t2=mul(sq(t),mean);
 return W(t2.l)*4>=25*W(S)&&W(t2.h)*100<=961*W(S);
}


// Sharp component range of 1/(a+ib) over a rectangular enclosure.
// This also gives a correlated bound on the positive projection 3Re+Im.
I absmin(IV a){return a.l<=0&&a.h>=0?0:std::min(std::abs(a.l),std::abs(a.h));}
I absmax(IV a){return std::max(std::abs(a.l),std::abs(a.h));}
IV fracpoint(I a,I b){W D=W(a)*a+W(b)*b;if(!D)throw std::runtime_error("zero component point");return {fl(W(a)*S*S,D),ce(W(a)*S*S,D)};}
I component(IV a,IV b){
 // max a/(a^2+b^2). For positive a take |b| minimum and clamp a to |b|;
 // for negative a take |b| maximum and one of the endpoints.
 if(a.h>0){I q=absmin(b);if(q==0&&a.l<=0)return std::numeric_limits<I>::max()/1024;I p=std::max(std::max(I(0),a.l),std::min(a.h,q));return fracpoint(p,q).h;}
 if(a.h==0)return 0;I q=absmax(b);return std::max(fracpoint(a.l,q).h,fracpoint(a.h,q).h);
}
std::array<I,3> mean_term(IV x,IV w,IV v){
 // G=1/(x^2-3+w+i(3x-(1-v)/x)). For x>=2 rescale by x^2.
 IV a,b,scale=one;
 if(x.l>=2*S){IV inv=divide(one,x),i2=sq(inv);scale=i2;a=sub(one,mul(sub(times(one,3),w),i2));b=mul(inv,sub(times(one,3),mul(sub(one,v),i2)));}
 else {a=add(sub(sq(x),times(one,3)),w);b=sub(times(x,3),divide(sub(one,v),x));}
 IV d=add(sqsigned(a),sqsigned(b));if(d.l<=0){I e=divide(one,sq(x)).h;return {e,e,checked(W(4)*e)};}
 I r=component(a,b),i=component(neg(b),a);IV h=divsigned(sub(times(a,3),b),d);
 auto up=[&](I q){return q>=0?ce(W(q)*scale.h,S):ce(W(q)*scale.l,S);};
 return {up(r),up(i),std::min(up(h.h),checked(W(3)*up(r)+up(i)))};
}
std::array<I,3> mean_upper(const Group& g,const Box& box){
 IV t=box.a[0],w=box.a[1],theta=box.a[2],v=mul(w,theta);v.h=std::min(v.h,S);if(v.l>v.h)return {-S,-S,-S};
 // Discriminant of the centered shape cubic: 27(theta-1)^2<=4W.
 IV a=sub(theta,one);if(W(27)*sqsigned(a).l>W(4)*w.h)return {-S,-S,-S};
 int k=std::min(int(g.z.size()),40);std::array<I,3> U{0,0,0};
 for(int j=0;j<k;j++){
  IV z{fl(W(g.z[j].l)*S,ZS),ce(W(g.z[j].h)*S,ZS)},x=sq(divide(z,t));auto a=mean_term(x,w,v);
  for(int m=0;m<3;m++)U[m]=checked(W(U[m])+a[m]);
 }
 if(!g.hi||g.hi>k){if(k<40)throw std::runtime_error("mean tail too short");
  // x large: Re G<=2/x^2, Im G<=0; integral tail < 1/30000 for T<=4.
  // 2*(4/3.14)^4/(3*(40-1.5)^3) < 1/30000.
  I e=ce(S,30000);U[0]=checked(W(U[0])+e);U[2]=checked(W(U[2])+3*e);
 }
 return U;
}
bool mean_certificate(const Group&g,bool local){
 if(g.lo<2||3*g.c1n>g.c1d)return false;
 std::vector<Box> st{{{{{2*S,4*S},{0,3*S},{fl(S,3),ce(W(5)*S,3)}}},0}};int n=0,leaves=0,loc=0;
 while(!st.empty()){Box b=st.back();st.pop_back();++n;
  if(local&&W(b.a[0].l)*2>=5*W(S)&&W(b.a[0].h)*10<=31*W(S)&&W(b.a[1].h)*25<=S&&W(b.a[2].l)*10>=9*W(S)&&W(b.a[2].h)*10<=11*W(S)){++leaves;++loc;continue;}
  auto U=mean_upper(g,b);if(*std::min_element(U.begin(),U.end())<0){++leaves;continue;}
  if(n>200000||b.d>=70){std::cerr<<"MEAN UNRESOLVED N "<<g.lo<<" "<<g.hi<<" n "<<n<<" depth "<<b.d<<" upper "<<U[0]<<" "<<U[1]<<" "<<U[2]<<" box ";for(auto a:b.a)std::cerr<<double(a.l)/S<<","<<double(a.h)/S<<" ";std::cerr<<"\n";return false;}
  int axis=0;I scales[3]={3,2,4};for(int j=1;j<3;j++)if(W(b.a[j].h-b.a[j].l)*scales[j]>W(b.a[axis].h-b.a[axis].l)*scales[axis])axis=j;
  I mid=b.a[axis].l+(b.a[axis].h-b.a[axis].l)/2;if(mid==b.a[axis].l||mid==b.a[axis].h)return false;Box l=b,h=b;l.a[axis].h=mid;h.a[axis].l=mid;l.d=h.d=b.d+1;st.push_back(h);st.push_back(l);
 }
 std::cout<<"MEAN "<<g.lo<<" "<<g.hi<<" nodes "<<n<<" leaves "<<leaves<<" local "<<loc<<std::endl;return true;
}
bool inside_mean(const Box&b){
 IV t=b.a[0],u=b.a[1],v=b.a[2];if(v.l==0)return false;
 IV mean=divide(add(add(one,u),divide(one,v)),times(one,3)),t2=mul(sq(t),mean);return t2.l>=4*S&&t2.h<=16*S;
}

void verify_boxes(const Group& g){
 bool local=local_certificate(g),mean=mean_certificate(g,local); int localleaves=0;
 I maxT=64*S;if(g.hi)maxT=std::min(maxT,I(4*g.hi+4)*S);
 std::vector<I> cuts;for(I t:{1,2,3,4,6,8,12,16,24,32,48,64})if(t*S<maxT)cuts.push_back(t*S);cuts.push_back(maxT);
 std::vector<Box> todo;for(int j=0;j+1<int(cuts.size());++j)todo.push_back({{{{cuts[j],cuts[j+1]},{0,S},{0,S}}},0});
 int nodes=0,depth=0,leaves=0;I margin=std::numeric_limits<I>::max();
 while(!todo.empty()){
  Box b=todo.back();todo.pop_back();++nodes;depth=std::max(depth,b.d);
  if((mean&&inside_mean(b))||(local&&inside_local(b))){++leaves;++localleaves;continue;} auto [r,i]=upper(g,b);I m=std::min({r,i,checked(W(3)*r+i)});
  if(m<0){++leaves;margin=std::min(margin,-m);continue;}
  if(nodes>=2000000||b.d>=76){std::cerr<<"UNRESOLVED N "<<g.lo<<" "<<g.hi<<" depth "<<b.d<<" upper "<<r<<" "<<i<<" box ";for(auto a:b.a)std::cerr<<double(a.l)/S<<","<<double(a.h)/S<<" ";std::cerr<<"\n";throw std::runtime_error("unresolved box");}
  int axis=0;I best=b.a[0].h-b.a[0].l; // relative width T; other axes have denominator 1
  for(int j=1;j<3;++j)if(W(b.a[j].h-b.a[j].l)*b.a[0].l>W(best)*(axis==0?S:b.a[0].l)){axis=j;best=b.a[j].h-b.a[j].l;}
  I mid=b.a[axis].l+(b.a[axis].h-b.a[axis].l)/2;if(mid==b.a[axis].l||mid==b.a[axis].h)throw std::runtime_error("integer resolution exhausted");
  Box l=b,h=b;l.a[axis].h=mid;h.a[axis].l=mid;l.d=h.d=b.d+1;todo.push_back(h);todo.push_back(l);
 }
 std::cout<<"PASS c "<<g.c0n<<"/"<<g.c0d<<".."<<g.c1n<<"/"<<g.c1d<<" N "<<g.lo<<" "<<g.hi<<" nodes "<<nodes<<" leaves "<<leaves<<" depth "<<depth<<" local leaves "<<localleaves<<" min strict margin "<<margin<<"/"<<S<<std::endl;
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
