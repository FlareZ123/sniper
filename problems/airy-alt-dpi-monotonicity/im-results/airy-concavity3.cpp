// Exact directed integer intervals for the finite Airy rank-concavity region.
// C++17; unsigned 128-bit arithmetic is used for intermediate products.
// No floating-point estimates enter the certificate.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <array>
#include <vector>
using U=uint64_t; using W=__uint128_t;
constexpr U S=U(1)<<40;
constexpr int N=149, STEPS=36, MAX=N+3+STEPS;
struct I { U l,h; };
U checked(W x) { assert(x<=~U(0)); return (U)x; }
U ceildiv(W a,W b) { assert(b && a<=~W(0)-(b-1)); return checked((a+b-1)/b); }
U flmul(U a,U b) { return checked(W(a)*b/S); }
U cemul(U a,U b) { return ceildiv(W(a)*b,S); }
U root(W z) {
  if(!z) return 0;
  assert(z<(W(1)<<126));
  int bits;
  U hi=(U)(z>>64);
  if(hi) bits=128-__builtin_clzll(hi); else bits=64-__builtin_clzll((U)z);
  W x=W(1)<<((bits+1)/2);
  for(;;) { W y=(x+z/x)/2; if(y>=x) { assert(x*x<=z && (x+1)*(x+1)>z); return checked(x); } x=y; }
}
I add(I a,I b) { return {checked(W(a.l)+b.l),checked(W(a.h)+b.h)}; }
I mul(I a,I b) { return {flmul(a.l,b.l),cemul(a.h,b.h)}; }
I divi(I a,I b) { assert(b.l); return {checked(W(a.l)*S/b.h),ceildiv(W(a.h)*S,b.l)}; }
I natural(U a) { return {a*S,a*S}; }
I sqrt_i(I a) { U l=root(W(a.l)*S), h=root(W(a.h)*S); return {l,h+(W(h)*h<W(a.h)*S)}; }
I fracn(U n,I b) { assert(b.l); return {checked(W(n)*S*S/b.h),ceildiv(W(n)*S*S,b.l)}; }
// A positive fixed point is contained in the initial interval for every
// coordinate 0..MAX: 1/8 < b_j < 16 on 0<=t<=25.
// Shrinking the array by one at every iteration avoids a truncation assumption.
std::array<I,MAX+1> enclose(I t) {
  std::array<I,MAX+1> x,y;
  x.fill({S/8,16*S}); y=x;
  for(int k=0;k<STEPS;k++) {
    for(int j=0;j<MAX-k;j++) {
      I a=j?fracn(j,add(x[j-1],x[j])):I{0,0};
      I b=fracn(j+1,add(x[j],x[j+1]));
      I z=sqrt_i(add(t,add(a,b)));
      y[j]={std::max(z.l,x[j].l),std::min(z.h,x[j].h)};
      assert(y[j].l<=y[j].h);
    }
    x=y;
  }
  return x;
}
// Check a sufficient strict inequality for g_n>0 using only positive
// products and the upper bound f_i <= v_i(v_i+v_{i+1}).
// v_j = b_{j+1}-b_j; h_n=n/(s_n^2*s_{n+1}).
bool certify(I t,U &minimum_relative) {
  auto b=enclose(t);
  std::array<I,N+3> v;
  for(int j=0;j<=N+2;j++) {
    if(b[j+1].l<=b[j].h) return false;
    v[j]={b[j+1].l-b[j].h,b[j+1].h-b[j].l};
  }
  U this_min=~U(0);
  for(int n=1;n<=N;n++) {
    I s=add(b[n-1],b[n]), sp=add(b[n],b[n+1]);
    I h=divi(natural(n),mul(mul(s,s),sp));
    I L=mul(v[n],add(v[n],v[n+1]));
    I A=mul(v[n+1],add(add(v[n-1],add(v[n],v[n])),v[n+1]));
    I B=mul(v[n-1],add(v[n-1],v[n]));
    I C=mul(v[n+1],add(v[n+1],v[n+2]));
    I R=mul(h,add(A,add(B,C)));
    if(L.l<=R.h) return false;
    this_min=std::min(this_min,checked(W(L.l-R.h)*S/L.l));
  }
  minimum_relative=std::min(minimum_relative,this_min);
  return true;
}
int main() {
  // Initial analytic bounds: sqrt(t)<=5; cube root(2(MAX+1)+1)<11.
  static_assert(2*(MAX+1)+1<11*11*11);
  static_assert(64>32); // (1/8)^2 < 1/32.
  U good=0,bad=0,minimum_relative=~U(0); int depth=0;
  struct B { U l,h; int d; }; std::vector<B> stack{{0,25*S,0}};
  W covered=0;
  while(!stack.empty()) {
    B x=stack.back(); stack.pop_back(); depth=std::max(depth,x.d);
    if(certify({x.l,x.h},minimum_relative)) { good++; covered+=x.h-x.l; continue; }
    bad++; U m=x.l+(x.h-x.l)/2;
    if(m==x.l) { std::cerr<<"FAILED at integer dyadic box "<<x.l<<" "<<x.h<<"\n"; return 1; }
    stack.push_back({m,x.h,x.d+1}); stack.push_back({x.l,m,x.d+1});
  }
  assert(covered==25*W(S)); assert(good==bad+1); assert(minimum_relative>0);
  std::cout<<"PASS all t in [0,25], n=1.."<<N<<"; "<<good<<" boxes, "<<bad<<" splits, maximum depth "<<depth<<"; min lower relative slack >= "<<minimum_relative<<"/"<<S<<"\n";
}
