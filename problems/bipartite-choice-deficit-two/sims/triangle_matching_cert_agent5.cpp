#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <stdexcept>
#include <limits>
#include <vector>
using I=int64_t; using J=__int128_t;
constexpr I Q=I(1)<<36;
struct R { I l,h; };
I narrow(J a){if(a<std::numeric_limits<I>::min()||a>std::numeric_limits<I>::max())throw std::runtime_error("fixed-point overflow");return I(a);}
I flo(J a,J b) {if(b<=0) throw std::runtime_error("bad divisor"); J v=a/b; if(a<0&&a%b) --v; return narrow(v);}
I cei(J a,J b){return narrow(-J(flo(-a,b)));}
R c(I k){return {k*Q,k*Q};}
R ratio(I a,I b){return {flo(J(a)*Q,b),cei(J(a)*Q,b)};}
R operator+(R a,R b){return {narrow(J(a.l)+b.l),narrow(J(a.h)+b.h)};}
R operator-(R a,R b){return {narrow(J(a.l)-b.h),narrow(J(a.h)-b.l)};}
R operator-(R a){return {narrow(-J(a.h)),narrow(-J(a.l))};}
R operator*(R a,R b){J z1=J(a.l)*b.l,z2=J(a.l)*b.h,z3=J(a.h)*b.l,z4=J(a.h)*b.h;return {flo(std::min({z1,z2,z3,z4}),Q),cei(std::max({z1,z2,z3,z4}),Q)};}
R operator/(R a,R b){if(b.l<=0) throw std::runtime_error("division interval");return a*R{flo(J(Q)*Q,b.h),cei(J(Q)*Q,b.l)};}
R powr(R a,int n){R y=c(1);while(n--) y=y*a;return y;}
constexpr int N=6;
using Box=std::array<R,N>;
struct AD {R v;std::array<R,N> d;};
AD C(int k){AD r{};r.v=c(k);return r;}
AD var(R x,int i){AD r{};r.v=x;r.d[i]=c(1);return r;}
AD operator+(const AD&a,const AD&b){AD r;r.v=a.v+b.v;for(int i=0;i<N;i++)r.d[i]=a.d[i]+b.d[i];return r;}
AD operator-(const AD&a,const AD&b){AD r;r.v=a.v-b.v;for(int i=0;i<N;i++)r.d[i]=a.d[i]-b.d[i];return r;}
AD operator*(const AD&a,const AD&b){AD r;r.v=a.v*b.v;for(int i=0;i<N;i++)r.d[i]=a.d[i]*b.v+a.v*b.d[i];return r;}
AD partial(const AD&x,const AD&a,const AD&e){AD r=C(1)-(x+a+e)*(C(1)-a)*(C(1)-e);r.v.l=std::max(r.v.l,ratio(91,216).l);r.v.h=std::min(r.v.h,Q);return r;}
AD factor(const AD&x,const AD&a,const AD&b,const AD&e,const AD&f){return partial(x,a,e)*partial(x,b,f)+x*(C(1)-a*f-b*e-e*f);}
struct Term {int x,a,b,e,f,k;};
int ix(int a,int b){if(a>b)std::swap(a,b);return a==0?b-1:2;}
std::vector<Term> terms(std::array<int,3> target){std::vector<Term> ts; for(int s=0;s<3;s++){int a=(s+1)%3,b=(s+2)%3;bool h=target[a]==s,k=target[b]==s;int x=ix(a,b),y=ix(a,s),z=ix(b,s);auto add=[&](int i,int j,int k){ts.push_back({x,y,z,i?a+3:-1,j?b+3:-1,k});};if(h&&k)add(1,1,6);else if(h){add(1,0,3);add(1,1,3);}else if(k){add(0,1,3);add(1,1,3);}else{add(0,0,2);add(0,1,1);add(1,0,1);add(1,1,2);}}return ts;}
struct Eval {R prod;std::array<R,N> lg;};
Eval eval(const Box& box,const std::vector<Term>& ts,bool grad){std::array<AD,N> v;for(int i=0;i<N;i++)v[i]=var(box[i],i);AD zero=C(0);Eval a{};a.prod=c(1);for(auto t:ts){auto p=factor(v[t.x],v[t.a],v[t.b],t.e>=0?v[t.e]:zero,t.f>=0?v[t.f]:zero); // x>=0 and 1-H>=1/4
p.v.l=std::max(p.v.l,ratio(91*91,216*216).l);p.v.h=std::min(p.v.h,ratio(3,2).h);a.prod=a.prod*powr(p.v,t.k);if(grad)for(int i=0;i<N;i++)a.lg[i]=a.lg[i]+c(t.k)*(p.d[i]/p.v);}return a;}
struct Stats {uint64_t nodes=0,accepted=0,deriv=0,taylor=0;int depth=0;};
const I threshold=powr(ratio(543,1000),18).h;
void verify(Box box,const std::vector<Term>&ts,Stats& st,int depth=0){++st.nodes;st.depth=std::max(depth,st.depth);auto v=eval(box,ts,true);if(v.prod.l>=threshold){++st.accepted;return;}
// Monotonicity reduction: a sign-definite partial derivative puts the minimum on a face.
for(int i=0;i<N;i++)if(box[i].l<box[i].h&&(v.lg[i].l>=0||v.lg[i].h<=0)){if(v.lg[i].l>=0)box[i].h=box[i].l;else box[i].l=box[i].h;++st.deriv;verify(box,ts,st,depth+1);return;}
// Mean-value bound on log F. e^{-S}>=1-S.
Box mid;R S=c(0);I score=-1;int split=-1;for(int i=0;i<N;i++){I m=(box[i].l+box[i].h)/2;mid[i]={m,m};I h=std::max(m-box[i].l,box[i].h-m);I d=std::max(-v.lg[i].l,v.lg[i].h);I z=cei(J(h)*d,Q);S=S+R{0,z};if(h>0&&z>score){score=z;split=i;}}
if(S.h<Q){auto pm=eval(mid,ts,false).prod;R f=pm*(c(1)-S);if(f.l>=threshold){++st.taylor;return;}}
if(split<0||box[split].h-box[split].l<=1) throw std::runtime_error("unresolved box");
I m=mid[split].l;Box other=box;box[split].h=m;other[split].l=m;verify(box,ts,st,depth+1);verify(other,ts,st,depth+1);
}
J ipow(J a,int k){J z=1;while(k--)z*=a;return z;}
void constants(){J fac=39916800,sum=0,f=1;for(int j=0;j<=10;j++){if(j)f*=j;sum+=fac/f;}if((11*sum+12)*367879>=J(1000000)*11*fac)throw std::runtime_error("p upper");if(ipow(543,2)*ipow(1000000,3)<=ipow(632121,3)*ipow(1000,2)||ipow(543,3)*ipow(1000000,4)<=ipow(632121,4)*ipow(1000,3))throw std::runtime_error("rate");puts("p upper and C^2>p^3, C^3>p^4 PASS");}
int main(){constants();for(auto target:{std::array<int,3>{1,0,0},std::array<int,3>{1,2,0}}){Box b;for(auto&r:b)r={0,Q/2};Stats s;auto t=terms(target);int sum=0;for(auto a:t)sum+=a.k;if(sum!=18)throw std::runtime_error("term sum");verify(b,t,s);printf("target %d%d%d nodes %llu direct %llu monotone %llu taylor %llu maxdepth %d threshold %lld PASS\n",target[0],target[1],target[2],(unsigned long long)s.nodes,(unsigned long long)s.accepted,(unsigned long long)s.deriv,(unsigned long long)s.taylor,s.depth,(long long)threshold);fflush(stdout);}}
