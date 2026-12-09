// Exact dyadic certificate for the safe sequential vertex-disjoint square averaging inequality.
// g++ -O3 -std=c++17 disjoint_square_safe_agent32.cpp -o check && ./check
#include <array>
#include <boost/multiprecision/cpp_int.hpp>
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
I inv(I a){if(a.l<=0)throw std::runtime_error("bad reciprocal");I128 ss=(I128)S*S;return {cast(ss/a.h),cast((ss+a.l-1)/a.l)};}
AD operator/(AD a,AD b){I i=inv(b.v);AD r(a.v*i);for(int j=0;j<5;++j)r.d[j]=(a.d[j]-r.v*b.d[j])*i;return r;}
AD mx(AD a,AD b){if(a.v.l>=b.v.h)return a;if(b.v.l>=a.v.h)return b;AD r(I(std::max(a.v.l,b.v.l),std::max(a.v.h,b.v.h)));for(int j=0;j<5;++j)r.d[j]=I(std::min(a.d[j].l,b.d[j].l),std::max(a.d[j].h,b.d[j].h));return r;}
AD C(AD t,AD a,AD b){
 const AD one(I(S,S)),two(I(2*S,2*S)),three(I(3*S,3*S));
 AD z=a+b,u=t+z,ca=t+a,cb=t+b,wa=one-two*a,wb=one-two*b;
 AD r=mx(t,ca*(one-a));r=mx(r,cb*(one-b));r=mx(r,u*(one-a)*(one-b));
 r=mx(r,u/(one+two*z));r=mx(r,(u+wa*ca)/(two+two*b));r=mx(r,(u+wb*cb)/(two+two*a));r=mx(r,(u+wa*ca+wb*cb)/three);
 return r;
}
AD Q1(AD a,AD b,AD e){const AD one(I(S,S)),zero(I(0,0));return one-mx(C(zero,a,b),(one-e)*C(e,a,b));}
AD R(const Box &box,int mask){std::array<AD,5> v; for(int i=0;i<5;++i){if(i==0||(mask&(1<<(i-1)))) {v[i]=AD(box[i]);v[i].d[i]=I(S,S);}} const AD one(I(S,S));auto [x,a,b,e,f]=v;AD A=a+e,B=b+f,P=(one-a)*(one-e),Q=(one-b)*(one-f);AD r=(one-A*P)*(one-B*Q)+x*P*Q*(A+B-one+x);
 // On the entire half-cube, 1-A P>=19/27 and similarly for B.
 // x*P*Q*(A+B-1+x)>=-1/4, so R>=715/2916; also R<=1.
 r.v.l=std::max(r.v.l,cast((I128)715*S/2916));r.v.h=std::min(r.v.h,S);if(r.v.l>r.v.h)throw std::runtime_error("range clip");return r;}
// The edge inequality has 2 endpoint types: type 0 port targets the unused
// square color, type 1 port targets the opposite square color.
AD Q0(AD x,AD a,AD e){const AD one(I(S,S));AD q=one-(x+a+e)*(one-x)*(one-a)*(one-e);q.v.l=std::max(q.v.l,cast((I128)175*S/256));q.v.h=std::min(q.v.h,S);return q;}
struct Term {AD f;int power;};
void factors(std::vector<Term>& terms,AD x,AD a,AD e,int type){
 const AD zero(I(0,0));
 if(type==0){terms.push_back({Q0(x,a,e),2});terms.push_back({Q0(x,a,zero),2});terms.push_back({Q1(x,a,e),4});terms.push_back({Q1(x,a,zero),2});terms.push_back({Q0(x,zero,e),2});}
 else {terms.push_back({Q0(x,a,e),4});terms.push_back({Q1(x,a,e),5});terms.push_back({Q1(x,a,zero),1});terms.push_back({Q0(x,zero,e),1});terms.push_back({Q0(x,zero,zero),1});}
}
struct Val {I f;std::array<I,5> logd{};bool valid=true;};
Val F(const Box &b,int typeA,int typeB){
 std::array<AD,5> v; for(int i=0;i<5;++i){v[i]=AD(b[i]);v[i].d[i]=I(S,S);}
 auto [x,a,b1,e,f]=v;
 std::vector<Term> terms={{R(b,12),4}};
 factors(terms,x,a,e,typeA);factors(terms,x,b1,f,typeB);
 Val r{I(S,S),{},true};
 for(auto t:terms){
  // Require a strictly positive interval before computing log derivatives.
  if(t.f.v.l<=0){r.valid=false;return r;}
  for(int k=0;k<t.power;++k)r.f=r.f*t.f.v;
  I fac=I(t.power*S,t.power*S)*inv(t.f.v);
  for(int j=0;j<5;++j)r.logd[j]=r.logd[j]+fac*t.f.d[j];
 }
 return r;
}
struct Cert {int tA,tB;I64 target;uint64_t nodes=0,direct=0,monotone=0,taylor=0;int depth=0;
 void solve(Box b,int dep=0){++nodes;depth=std::max(depth,dep);if(dep>250||nodes>100000000)throw std::runtime_error("unresolved");Val r=F(b,tA,tB);if(r.valid&&r.f.l>=target){++direct;return;}
 if(r.valid)for(int i=0;i<5;++i)if(b[i].l<b[i].h && (r.logd[i].l>=0||r.logd[i].h<=0)){I64 end=r.logd[i].l>=0?b[i].l:b[i].h;b[i]=I(end,end);++monotone;solve(b,dep+1);return;}
 Box mid=b;I128 err=0;int split=-1;I64 width=0;for(int i=0;i<5;++i){I64 m=b[i].l+(b[i].h-b[i].l)/2;mid[i]=I(m,m);I64 radius=std::max(m-b[i].l,b[i].h-m);if(r.valid)err+=ce((I128)mag(r.logd[i])*radius);if(b[i].h-b[i].l>width){width=b[i].h-b[i].l;split=i;}}
 if(r.valid&&err<S){Val vm=F(mid,tA,tB);if(vm.valid&&fl((I128)vm.f.l*(S-err))>=target){++taylor;return;}}
 if(split<0||width<2)throw std::runtime_error("point unresolved");I64 m=mid[split].l;Box c=b;c[split].h=m;b[split].l=m;solve(c,dep+1);solve(b,dep+1);
 }
};
I64 threshold(){using boost::multiprecision::cpp_int;cpp_int p=1,q=1;for(int i=0;i<12;++i){p*=407;q*=1000;}return ((S*p+q-1)/q).convert_to<I64>();}
int main(){Box b;for(auto &i:b)i=I(0,S/2);for(auto [a,c]:std::array<std::pair<int,int>,3>{{{0,0},{0,1},{1,1}}}){Cert cert{a,c,threshold()};cert.solve(b);std::cout<<"types "<<a<<c<<" nodes "<<cert.nodes<<" direct "<<cert.direct<<" monotone "<<cert.monotone<<" taylor "<<cert.taylor<<" depth "<<cert.depth<<" threshold "<<cert.target<<" PASS"<<std::endl;}}
