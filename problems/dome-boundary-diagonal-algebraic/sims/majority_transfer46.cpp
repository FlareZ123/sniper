// Exact outward-rounded interval certificate for the majority transfer lemma.
// C++17, GNU/Clang __int128. No floating-point arithmetic.
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <algorithm>
#include <limits>
using i64 = int64_t;
using i128 = __int128_t;
using u128 = __uint128_t;
constexpr i64 Q = i64(1)<<30;
struct I { i64 l,h; };
I point(i64 x){return {x*Q,x*Q};}
i64 fl(i128 n,i128 d){assert(d>0);i128 q=n/d,r=n%d;if(r<0)--q;assert(q>=std::numeric_limits<i64>::min()&&q<=std::numeric_limits<i64>::max());return (i64)q;}
i64 ce(i128 n,i128 d){return -fl(-n,d);}
I add(I a,I b){return {a.l+b.l,a.h+b.h};}
I neg(I a){return {-a.h,-a.l};}
I sub(I a,I b){return add(a,neg(b));}
I mul(I a,I b){i128 x[4]={(i128)a.l*b.l,(i128)a.l*b.h,(i128)a.h*b.l,(i128)a.h*b.h};auto p=std::minmax_element(x,x+4);return {fl(*p.first,Q),ce(*p.second,Q)};}
I scale(I a,i64 d){return {fl(a.l,d),ce(a.h,d)};}
I sq(I a){i128 x=(i128)a.l*a.l,y=(i128)a.h*a.h;return {a.l<=0&&a.h>=0?0:fl(std::min(x,y),Q),ce(std::max(x,y),Q)};}
I inv(I a){assert(a.l>0);return {fl((i128)Q*Q,a.h),ce((i128)Q*Q,a.l)};}
I meet(I a,I b){return {std::max(a.l,b.l),std::min(a.h,b.h)};}
bool empty(I a){return a.l>a.h;}
// Restoring binary square root: exact floor sqrt(n), with n < 2^128.
u128 isqrt(u128 n){u128 r=0,b=u128(1)<<126;while(b>n)b>>=2;while(b){if(n>=r+b){n-=r+b;r=(r>>1)+b;}else r>>=1;b>>=2;}return r;}
I rt(I a){assert(a.l>=0&&a.h>=a.l);u128 x=(u128)a.l*Q,y=(u128)a.h*Q;u128 l=isqrt(x),h=isqrt(y);if(h*h!=y)++h;assert(h<(u128)std::numeric_limits<i64>::max());return {(i64)l,(i64)h};}
#ifndef NN
#ifdef SHORT
#define NN 96
#else
#define NN 384
#endif
#endif
constexpr int N=NN,W=2*N/3;
std::array<I,N> cs,sn,cc,ss;
I hull(I a,I b){return {std::min(a.l,b.l),std::max(a.h,b.h)};}
I cosgrid(int k,int n){
 k%=n;if(k<0)k+=n;k=std::min(k,n-k);
 if(k>n/4)return neg(cosgrid(n/2-k,n));
 if(n==24){I a[7]={point(1),scale(add(rt(point(6)),rt(point(2))),4),scale(rt(point(3)),2),scale(rt(point(2)),2),scale(point(1),2),scale(sub(rt(point(6)),rt(point(2))),4),point(0)};return a[k];}
 if(k==0)return point(1);if(k==n/4)return point(0);
 return rt(scale(add(point(1),cosgrid(k,n/2)),2));
}
void trig(){
 for(int k=0;k<N;k++)cs[k]=cosgrid(k,N);
 for(int k=0;k<N;k++)sn[k]=cs[(k+3*N/4)%N];
 for(int k=0;k<N;k++){cc[k]=hull(cs[k],cs[(k+1)%N]);ss[k]=hull(sn[k],sn[(k+1)%N]);}
}
bool check(I A,I B,I C,I D,I E){
  std::bitset<N> pos[N],negm[N];
  for(int i=0;i<N;i++){
    I a=add(A,mul(B,cs[i])),b=add(C,mul(D,cs[i])),c=mul(E,sn[i]);
    for(int j=0;j<N;j++){
    I z=add(a,add(mul(b,cc[j]),mul(c,ss[j])));
    if(z.l>Q/2)pos[i].set(j);
    if(z.h<Q/2)negm[i].set(j);
  }}
  for(int i=0;i<N;i++){
    std::bitset<N> p,m;for(int k=0;k<W;k++){p|=pos[(i+k)%N];m|=negm[(i+k)%N];}
    if((p&m).count()<=N/2)return false;
  }
  return true;
}
struct Stats{uint64_t nodes=0,pruned=0,passed=0,split=0;int depth=0;};
// q=r/s, v=tan(alpha/2) for cos(alpha)>=0 or cot(alpha/2) otherwise.
// All valid parameters satisfy w=1+q^2-2q*c >= 1/3.
void visit(I q,I v,int sign,int depth,Stats& st,int swap){
  ++st.nodes;st.depth=std::max(st.depth,depth);
  I t=sq(v),den=add(point(1),t);
  I c=mul(sub(point(1),t),inv(den));if(sign<0)c=neg(c);
  c=meet(c,{ -Q,Q });
  I d=meet(mul(add(v,v),inv(den)),{0,Q});
  I w=sub(add(point(1),sq(q)),mul(add(q,q),c));
  // 1/3 is rounded DOWN: no feasible point can be discarded.
  w=meet(w,{Q/3,4*Q});
  if(empty(w)){++st.pruned;return;}
  I s=rt(inv(w));I r=mul(q,s);
  I bound={0,rt(point(3)).h};r=meet(r,bound);s=meet(s,bound);
  if(swap)std::swap(r,s);
  #ifdef SHORT
  s=meet(s,{0,rt(scale(point(1),2)).h});
#else
  r=meet(r,{Q/4,rt(point(3)).h});
#endif
  if(empty(r)||empty(s)){++st.pruned;return;}
  I R=rt(sub(point(1),scale(sq(r),4))),S=rt(sub(point(1),scale(sq(s),4)));
  I A=meet(scale(mul(mul(r,s),c),4),scale(sub(add(sq(r),sq(s)),point(1)),8));
  if(empty(A)){++st.pruned;return;}
  I B=scale(mul(mul(s,R),d),2),C=scale(mul(mul(r,S),d),2),E=mul(R,S),D=neg(mul(E,c));
  if(check(A,B,C,D,E)){++st.passed;return;}
  if(depth>=36){std::cerr<<"UNRESOLVED sign="<<sign<<" q="<<q.l<<","<<q.h<<" v="<<v.l<<","<<v.h<<"\n";std::exit(2);}
  ++st.split;
  // Closed dyadic children cover their parent (both include the midpoint).
  if(q.h-q.l>=v.h-v.l){i64 m=(q.l+q.h)/2;assert(q.l<m&&m<q.h);visit({q.l,m},v,sign,depth+1,st,swap);visit({m,q.h},v,sign,depth+1,st,swap);}
  else{i64 m=(v.l+v.h)/2;assert(v.l<m&&m<v.h);visit(q,{v.l,m},sign,depth+1,st,swap);visit(q,{m,v.h},sign,depth+1,st,swap);}
}
int main(){trig();for(int swap:{0,1})for(int sign:{-1,1}){Stats st;visit({0,Q},{0,Q},sign,0,st,swap);assert(st.nodes==st.passed+st.pruned+st.split);assert(st.nodes==2*st.split+1);std::cout<<"swap="<<swap<<" sign="<<sign<<" nodes="<<st.nodes<<" passed="<<st.passed<<" pruned="<<st.pruned<<" split="<<st.split<<" max_depth="<<st.depth<<"\n";}std::cout<<"PASS majority transfer certificate\n";}
