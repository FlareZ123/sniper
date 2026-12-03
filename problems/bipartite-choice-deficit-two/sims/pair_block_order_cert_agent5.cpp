#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <stdexcept>
#include <limits>
#include <vector>
using I=int64_t; using J=__int128_t;
constexpr I Q=I(1)<<52;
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
constexpr int N=5;
using Box=std::array<R,N>;
struct AD {R v;std::array<R,N> d;};
AD C(int k){AD r{};r.v=c(k);return r;}
AD var(R x,int i){AD r{};r.v=x;r.d[i]=c(1);return r;}
AD operator+(const AD&a,const AD&b){AD r;r.v=a.v+b.v;for(int i=0;i<N;i++)r.d[i]=a.d[i]+b.d[i];return r;}
AD operator-(const AD&a,const AD&b){AD r;r.v=a.v-b.v;for(int i=0;i<N;i++)r.d[i]=a.d[i]-b.d[i];return r;}
AD operator*(const AD&a,const AD&b){AD r;r.v=a.v*b.v;for(int i=0;i<N;i++)r.d[i]=a.d[i]*b.v+a.v*b.d[i];return r;}
AD factor(const AD&x,const AD&a,const AD&b,const AD&e,const AD&f){AD A=a+e,B=b+f,pa=(C(1)-a)*(C(1)-e),pb=(C(1)-b)*(C(1)-f);AD qa=C(1)-A*pa,qb=C(1)-B*pb;qa.v.l=std::max(qa.v.l,ratio(19,27).l);qa.v.h=std::min(qa.v.h,Q);qb.v.l=std::max(qb.v.l,ratio(19,27).l);qb.v.h=std::min(qb.v.h,Q);return qa*qb+x*pa*pb*(A+B-C(1)+x);}
struct Term {int k,m,j,l,w;};
std::vector<Term> terms(int shared){std::vector<Term> ts;int w4[5]={12,3,2,3,12},w3[4]={3,1,1,3},w2[3]={2,1,2};for(int k=0;k<2;k++)for(int m=0;m<2;m++)for(int j=0;j<2;j++)for(int l=0;l<2;l++){if(shared>=1&&k!=m)continue;if(shared>=2&&j!=l)continue;int w=shared==0?w4[k+m+j+l]:shared==1?w3[k+j+l]:w2[k+j];ts.push_back({k,m,j,l,w});}return ts;}
struct Eval {R prod;std::array<R,N> lg;};
Eval eval(const Box& box,const std::vector<Term>& ts,bool grad){std::array<AD,N> v;for(int i=0;i<N;i++)v[i]=var(box[i],i);AD zero=C(0);Eval a{};a.prod=c(1);for(auto t:ts){auto p=factor(v[0],t.k?v[1]:zero,t.m?v[2]:zero,t.j?v[3]:zero,t.l?v[4]:zero); // R>= (19/27)^2-1/4>0
p.v.l=std::max(p.v.l,ratio(715,2916).l);p.v.h=std::min(p.v.h,Q);a.prod=a.prod*powr(p.v,t.w);if(grad)for(int i=0;i<N;i++)a.lg[i]=a.lg[i]+c(t.w)*(p.d[i]/p.v);}return a;}
struct Stats {uint64_t nodes=0,accepted=0,deriv=0,taylor=0;int depth=0;};
I threshold=0;
void verify(Box box,const std::vector<Term>&ts,Stats& st,int depth=0){++st.nodes;st.depth=std::max(depth,st.depth);auto v=eval(box,ts,true);if(v.prod.l>=threshold){++st.accepted;return;}
// Monotonicity reduction: a sign-definite partial derivative puts the minimum on a face.
for(int i=0;i<N;i++)if(box[i].l<box[i].h&&(v.lg[i].l>=0||v.lg[i].h<=0)){if(v.lg[i].l>=0)box[i].h=box[i].l;else box[i].l=box[i].h;++st.deriv;verify(box,ts,st,depth+1);return;}
// Mean-value bound on log F. e^{-S}>=1-S.
Box mid;R S=c(0);I score=-1;int split=-1;for(int i=0;i<N;i++){I m=(box[i].l+box[i].h)/2;mid[i]={m,m};I h=std::max(m-box[i].l,box[i].h-m);I d=std::max(-v.lg[i].l,v.lg[i].h);I z=cei(J(h)*d,Q);S=S+R{0,z};if(h>0&&z>score){score=z;split=i;}}
if(S.h<Q){auto pm=eval(mid,ts,false).prod;R f=pm*(c(1)-S);if(f.l>=threshold){++st.taylor;return;}}
if(split<0||box[split].h-box[split].l<=1) throw std::runtime_error("unresolved box");
I m=mid[split].l;Box other=box;box[split].h=m;other[split].l=m;verify(box,ts,st,depth+1);verify(other,ts,st,depth+1);
}
int main(){const int den[3]={60,12,6},nums[3]={6380,6340,6305};for(int shared=0;shared<3;shared++){threshold=powr(ratio(nums[shared],10000),den[shared]).h;Box b;for(auto&r:b)r={0,Q/2};Stats s;auto t=terms(shared);int sum=0;for(auto a:t)sum+=a.w;if(sum!=den[shared])throw std::runtime_error("term sum");verify(b,t,s);printf("shared=%d nodes %llu direct %llu monotone %llu taylor %llu maxdepth %d threshold %lld PASS\n",shared,(unsigned long long)s.nodes,(unsigned long long)s.accepted,(unsigned long long)s.deriv,(unsigned long long)s.taylor,s.depth,(long long)threshold);}}
