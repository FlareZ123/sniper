// Exact outward-rounded dyadic interval certificates for correlated pair orders.
// g++ -O3 -std=c++17 correlated_pair_order_agent32.cpp -o check && ./check
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
using I64=int64_t; using I128=__int128_t;
constexpr I64 S=I64(1)<<44;
I64 cast(I128 x){if(x<std::numeric_limits<I64>::min() || x>std::numeric_limits<I64>::max()) throw std::runtime_error("overflow"); return (I64)x;}
I64 fl(I128 x){ I128 q=x/S,r=x%S; return cast(q-(r<0)); }
I64 ce(I128 x){ I128 q=x/S,r=x%S; return cast(q+(r>0)); }
struct I { I64 l,h; I(I64 l_=0,I64 h_=0):l(l_),h(h_){if(l>h)throw std::runtime_error("bad interval");} };
I operator+(I a,I b){return {cast((I128)a.l+b.l),cast((I128)a.h+b.h)};}
I operator-(I a,I b){return {cast((I128)a.l-b.h),cast((I128)a.h-b.l)};}
I operator*(I a,I b){std::array<I128,4> t={(I128)a.l*b.l,(I128)a.l*b.h,(I128)a.h*b.l,(I128)a.h*b.h};auto p=std::minmax_element(t.begin(),t.end());return {fl(*p.first),ce(*p.second)};}
I64 mag(I a){return std::max(cast(-(I128)a.l),a.h);}
using Box=std::array<I,5>;
struct AD { I v; std::array<I,5> d{}; AD(I val=I()):v(val){} };
AD operator+(AD a,AD b){AD r(a.v+b.v);for(int i=0;i<5;++i)r.d[i]=a.d[i]+b.d[i];return r;}
AD operator-(AD a,AD b){AD r(a.v-b.v);for(int i=0;i<5;++i)r.d[i]=a.d[i]-b.d[i];return r;}
AD operator*(AD a,AD b){AD r(a.v*b.v);for(int i=0;i<5;++i)r.d[i]=a.d[i]*b.v+a.v*b.d[i];return r;}
AD R(const Box &box,int mask){std::array<AD,5> v; for(int i=0;i<5;++i){if(i==0||(mask&(1<<(i-1)))) {v[i]=AD(box[i]);v[i].d[i]=I(S,S);}} const AD one(I(S,S));auto [x,a,b,e,f]=v;AD A=a+e,B=b+f,P=(one-a)*(one-e),Q=(one-b)*(one-f);AD r=(one-A*P)*(one-B*Q)+x*P*Q*(A+B-one+x);
 // On the entire half-cube, 1-A P>=19/27 and similarly for B.
 // x*P*Q*(A+B-1+x)>=-1/4, so R>=715/2916; also R<=1.
 r.v.l=std::max(r.v.l,cast((I128)715*S/2916));r.v.h=std::min(r.v.h,S);if(r.v.l>r.v.h)throw std::runtime_error("range clip");return r;}
struct Term{int mask,power;};
struct Cert {std::vector<Term> terms;I64 target;uint64_t nodes=0,direct=0,monotone=0,taylor=0;int depth=0;
 AD F(const Box &b){AD r(I(S,S));for(auto t:terms){AD z=R(b,t.mask);for(int k=0;k<t.power;++k)r=r*z;}return r;}
 void solve(Box b,int dep=0){++nodes;depth=std::max(depth,dep);if(dep>250||nodes>100000000)throw std::runtime_error("unresolved");AD r=F(b);if(r.v.l>=target){++direct;return;}
 for(int i=0;i<5;++i)if(b[i].l<b[i].h && (r.d[i].l>=0||r.d[i].h<=0)){I64 end=r.d[i].l>=0?b[i].l:b[i].h;b[i]=I(end,end);++monotone;solve(b,dep+1);return;}
 Box mid=b;I128 err=0;int split=-1;I64 width=0;for(int i=0;i<5;++i){I64 m=b[i].l+(b[i].h-b[i].l)/2;mid[i]=I(m,m);I64 radius=std::max(m-b[i].l,b[i].h-m);err+=ce((I128)mag(r.d[i])*radius);if(b[i].h-b[i].l>width){width=b[i].h-b[i].l;split=i;}}
 if((I128)F(mid).v.l-err>=target){++taylor;return;}if(split<0||width<2)throw std::runtime_error("point unresolved");I64 m=mid[split].l;Box c=b;c[split].h=m;b[split].l=m;solve(c,dep+1);solve(b,dep+1);
 }
};
I64 ceilpow(I64 a,I64 b,int n){I128 p=1,q=1;for(int i=0;i<n;++i){p*=a;q*=b;}return cast(((I128)S*p+q-1)/q);}
int main(){Box b;for(auto &i:b)i=I(0,S/2);std::vector<Cert> cs={{{{0,1},{15,1}},ceilpow(646,1000,2)},{{{0,2},{7,1},{8,1},{15,2}},ceilpow(641,1000,6)}};for(size_t i=0;i<cs.size();++i){auto &c=cs[i];c.solve(b);std::cout<<"case "<<i<<" nodes "<<c.nodes<<" direct "<<c.direct<<" monotone "<<c.monotone<<" taylor "<<c.taylor<<" depth "<<c.depth<<" threshold "<<c.target<<" PASS\n";}}
