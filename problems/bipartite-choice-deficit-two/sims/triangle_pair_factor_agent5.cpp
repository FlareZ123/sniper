#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <stdexcept>
#include <limits>
using I=int64_t;using J=__int128_t;
constexpr I Q=I(1)<<42;
struct R{I l,h;};
I narrow(J a){if(a<std::numeric_limits<I>::min()||a>std::numeric_limits<I>::max())throw std::runtime_error("overflow");return I(a);}
I fl(J a,J b){J v=a/b;if(a<0&&a%b)--v;return narrow(v);}
I ce(J a,J b){return narrow(-J(fl(-a,b)));}
R c(I x){return {x*Q,x*Q};}
R ratio(I a,I b){return {fl(J(a)*Q,b),ce(J(a)*Q,b)};}
R operator+(R a,R b){return {narrow(J(a.l)+b.l),narrow(J(a.h)+b.h)};}
R operator-(R a,R b){return {narrow(J(a.l)-b.h),narrow(J(a.h)-b.l)};}
R operator*(R a,R b){J z[]={J(a.l)*b.l,J(a.l)*b.h,J(a.h)*b.l,J(a.h)*b.h};return {fl(*std::min_element(z,z+4),Q),ce(*std::max_element(z,z+4),Q)};}
constexpr int N=5;using Box=std::array<R,N>;
struct AD{R v;std::array<R,N>d;};
AD C(int k){AD r{};r.v=c(k);return r;}
AD var(R x,int i){AD r{};r.v=x;r.d[i]=c(1);return r;}
AD operator+(const AD&a,const AD&b){AD r;r.v=a.v+b.v;for(int i=0;i<N;i++)r.d[i]=a.d[i]+b.d[i];return r;}
AD operator-(const AD&a,const AD&b){AD r;r.v=a.v-b.v;for(int i=0;i<N;i++)r.d[i]=a.d[i]-b.d[i];return r;}
AD operator*(const AD&a,const AD&b){AD r;r.v=a.v*b.v;for(int i=0;i<N;i++)r.d[i]=a.d[i]*b.v+a.v*b.d[i];return r;}
AD partial(const AD&x,const AD&a,const AD&e){return C(1)-(x+a+e)*(C(1)-a)*(C(1)-e);}
AD eval(const Box&box){std::array<AD,N>v;for(int i=0;i<N;i++)v[i]=var(box[i],i);auto x=v[0],a=v[1],b=v[2],e=v[3],f=v[4];return partial(x,a,e)*partial(x,b,f)+x*(C(1)-a*f-b*e-e*f);}
struct Stats{uint64_t nodes=0,direct=0,face=0,zero=0,taylor=0;int depth=0;};
void verify(Box box,I threshold,Stats&s,int depth=0){++s.nodes;s.depth=std::max(s.depth,depth);
// At x=0, the factor is Q(a,e)Q(b,f) >= q_h q_k exactly by AM-GM.
if(box[0].h==0){++s.zero;return;}
auto v=eval(box);if(v.v.l>=threshold){++s.direct;return;}
for(int i=0;i<N;i++)if(box[i].l<box[i].h&&(v.d[i].l>=0||v.d[i].h<=0)){if(v.d[i].l>=0)box[i].h=box[i].l;else box[i].l=box[i].h;++s.face;verify(box,threshold,s,depth+1);return;}
Box mid;I score=-1;int split=-1;I error=0;for(int i=0;i<N;i++){I m=(box[i].l+box[i].h)/2;mid[i]={m,m};I h=std::max(m-box[i].l,box[i].h-m),d=std::max(-v.d[i].l,v.d[i].h);I z=ce(J(h)*d,Q);error=narrow(J(error)+z);if(h>0&&z>score){score=z;split=i;}}
if(narrow(J(eval(mid).v.l)-error)>=threshold){++s.taylor;return;}
if(split<0||box[split].h-box[split].l<=1)throw std::runtime_error("unresolved");
I m=mid[split].l;Box other=box;box[split].h=m;other[split].l=m;verify(box,threshold,s,depth+1);verify(other,threshold,s,depth+1);}
int main(){for(int h=1;h<=2;h++)for(int k=h;k<=2;k++){Box b;for(auto&r:b)r={0,Q/2};if(h==1)b[3]=c(0);if(k==1)b[4]=c(0);I qn[3]={1,3,19},qd[3]={1,4,27};I th=ratio(qn[h]*qn[k],qd[h]*qd[k]).h;Stats s;verify(b,th,s);printf("h=%d k=%d nodes %llu direct %llu face %llu zero %llu taylor %llu depth %d PASS\n",h,k,(unsigned long long)s.nodes,(unsigned long long)s.direct,(unsigned long long)s.face,(unsigned long long)s.zero,(unsigned long long)s.taylor,s.depth);}}
