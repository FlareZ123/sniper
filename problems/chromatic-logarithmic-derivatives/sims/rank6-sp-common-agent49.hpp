#pragma once
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <map>
#include <vector>
using namespace std; using i64=int64_t;using i128=__int128_t;using u64=uint64_t;
constexpr i64 W=1LL<<32;constexpr int Q=4096,HI=3926,MAX=55;
i64 chk(i128 x){assert(x>=numeric_limits<i64>::min()&&x<=numeric_limits<i64>::max());return (i64)x;}
i64 fl(i128 a,i128 b){assert(b>0);i128 q=a/b;if(a%b<0)--q;return chk(q);}
i64 ce(i128 a,i128 b){return -fl(-a,b);}
struct I{i64 l=0,h=0;I()=default;I(i64 a,i64 b):l(a),h(b){assert(a<=b);}};
I n(i64 a){return {chk((i128)a*W),chk((i128)a*W)};}
I operator+(I a,I b){return {chk((i128)a.l+b.l),chk((i128)a.h+b.h)};}
I operator-(I a,I b){return {chk((i128)a.l-b.h),chk((i128)a.h-b.l)};}
I operator*(I a,I b){if(a.l>=0&&b.l>=0)return {fl((i128)a.l*b.l,W),ce((i128)a.h*b.h,W)};array<i128,4> v={(i128)a.l*b.l,(i128)a.l*b.h,(i128)a.h*b.l,(i128)a.h*b.h};auto [l,h]=minmax_element(v.begin(),v.end());return {fl(*l,W),ce(*h,W)};}
I operator/(I a,I b){assert(b.l>0);return {fl((i128)a.l*W,a.l>=0?b.h:b.l),ce((i128)a.h*W,a.h>=0?b.l:b.h)};}
I sq(I a){i128 x=(i128)a.l*a.l,y=(i128)a.h*a.h;return {a.l<=0&&a.h>=0?0:fl(min(x,y),W),ce(max(x,y),W)};}
I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
I nn(I a){assert(a.h>=0);return {max<i64>(0,a.l),a.h};}
I unit(I a){assert(a.l<=W&&a.h>=0);return {max<i64>(0,a.l),min<i64>(W,a.h)};}
I rat(i64 a,i64 b){return {fl((i128)a*W,b),ce((i128)a*W,b)};}
i64 mid(I x){return chk(((i128)x.l+x.h)/2);}
// Shifted Euler jets: actual W(z)=z^s F(z), with v=F, g=Euler F, h=Euler^2 F.
// A zero polynomial is represented by s=-1. Factoring its initial monomial
// keeps the denominator of every local tilted law at least one, even at z=0.
struct J{int s=-1;I v,g,h;};
J one(){return {0,n(1),n(0),n(0)};}
J shift(J a,int s){if(a.s>=0)a.s+=s;return a;}
struct Ep{int p;I z,g,inv;array<I,MAX+1> pow;array<J,MAX+1> geom;};
map<int,Ep> eps;
J alignJ(J a,int s,const Ep&e){assert(a.s>=s);int k=a.s-s;I w=e.pow[k];return {s,w*a.v,w*(a.g+n(k)*a.v),w*(a.h+n(2*k)*a.g+n(k*k)*a.v)};}
J add(J a,J b,const Ep&e){if(a.s<0)return b;if(b.s<0)return a;int s=min(a.s,b.s);a=alignJ(a,s,e);b=alignJ(b,s,e);return {s,a.v+b.v,a.g+b.g,a.h+b.h};}
J mul(J a,J b){if(a.s<0||b.s<0)return {};return {a.s+b.s,a.v*b.v,a.g*b.v+a.v*b.g,a.h*b.v+n(2)*a.g*b.g+a.v*b.h};}
Ep& ep(int p){auto it=eps.find(p);if(it!=eps.end())return it->second;auto&e=eps[p];e.p=p;e.z=rat(p,Q);e.g=rat(p,Q-p);e.inv=rat(Q*Q,(Q-p)*(Q-p));e.pow[0]=n(1);for(int k=1;k<=MAX;k++){e.pow[k]=unit(e.pow[k-1]*e.z);e.geom[k]=add(e.geom[k-1],shift(one(),k-1),e);}return e;}
