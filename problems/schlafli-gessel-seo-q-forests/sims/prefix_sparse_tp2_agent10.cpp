#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <limits>
using namespace std;
using I64=int64_t; using I128=__int128_t;
constexpr I64 D=I64(1)<<44;
I64 flo(I128 a,I128 b){assert(b>0); I128 q=a/b; if(a<0&&a%b)--q; assert(q>=numeric_limits<I64>::min()&&q<=numeric_limits<I64>::max());return (I64)q;}
I64 cei(I128 a,I128 b){return -flo(-a,b);}
I64 checked(I128 a){assert(a>=numeric_limits<I64>::min()&&a<=numeric_limits<I64>::max());return (I64)a;}
struct I{I64 l,h; I():l(0),h(0){} I(I64 a,I64 b):l(a),h(b){assert(a<=b);} explicit I(int a):l(a*D),h(a*D){} };
I rat(int n,int d){return I(flo(I128(n)*D,d),cei(I128(n)*D,d));}
I operator+(I a,I b){return I(checked(I128(a.l)+b.l),checked(I128(a.h)+b.h));} I operator-(I a){return I(checked(-I128(a.h)),checked(-I128(a.l)));} I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){I128 p[4]={I128(a.l)*b.l,I128(a.l)*b.h,I128(a.h)*b.l,I128(a.h)*b.h};return I(flo(*min_element(p,p+4),D),cei(*max_element(p,p+4),D));}
I operator/(I a,I b){assert(b.l>0);I128 x=I128(a.l)*D,y=I128(a.h)*D;return I(min(flo(x,b.l),flo(x,b.h)),max(cei(y,b.l),cei(y,b.h)));}
I sq(I a){if(a.l>=0)return a*a;if(a.h<=0)return (-a)*(-a);return I(0,cei(max(I128(a.l)*a.l,I128(a.h)*a.h),D));}
I cube(I a){return sq(a)*a;} I hull(I a,I b){return I(min(a.l,b.l),max(a.h,b.h));}
I mx(I a,I b){return I(max(a.l,b.l),max(a.h,b.h));} I mn(I a,I b){return I(min(a.l,b.l),min(a.h,b.h));}
constexpr int N=5;
struct J{I v;array<I,N> g; J(){} explicit J(I x):v(x){} explicit J(int x):v(I(x)){} };
J operator+(J a,J b){J r(a.v+b.v);for(int i=0;i<N;i++)r.g[i]=a.g[i]+b.g[i];return r;}
J operator-(J a,J b){J r(a.v-b.v);for(int i=0;i<N;i++)r.g[i]=a.g[i]-b.g[i];return r;}
J operator*(J a,J b){J r(a.v*b.v);for(int i=0;i<N;i++)r.g[i]=a.g[i]*b.v+a.v*b.g[i];return r;}
J operator/(J a,J b){J r(a.v/b.v);I bb=sq(b.v);for(int i=0;i<N;i++)r.g[i]=(a.g[i]*b.v-a.v*b.g[i])/bb;return r;}
J sq(J a){J r(sq(a.v));for(int i=0;i<N;i++)r.g[i]=I(2)*a.v*a.g[i];return r;}
J cube(J a){return sq(a)*a;}
J mx(J a,J b){if(a.v.l>=b.v.h)return a;if(b.v.l>=a.v.h)return b;J r(mx(a.v,b.v));for(int i=0;i<N;i++)r.g[i]=hull(a.g[i],b.g[i]);return r;}
J mn(J a,J b){if(a.v.h<=b.v.l)return a;if(b.v.h<=a.v.l)return b;J r(mn(a.v,b.v));for(int i=0;i<N;i++)r.g[i]=hull(a.g[i],b.g[i]);return r;}
J c(int n,int d=1){return J(rat(n,d));}
J ip(J u,J v){return sq(mx(c(0),u-v))*(c(2)*u+v)*c(1,3);}
J score(J x,J v,J u,J a,int mode){
    J L=c(8,25)*a;
    J g0=(x+v)*c(1,2)+c(3,8)*sq(x-v)-L*(c(3)*x-v);
    if(mode==0)return g0;
    J Q=sq(u)*(x+v-u)-ip(u,v)-ip(u,x-v);
    // u/a <=1 by construction; interval clamp does not change mathematical value.
    J ua=mn(c(1),u/a);
    J W=cube(u)*(c(5,36)-c(17,3600)*sq(ua)*c(625,64));
    return g0-(c(1,4)*Q-W)/L;
}
using Box=array<I,N>;
J eval(const Box& box,int which,int mode){
    array<J,N> z;for(int i=0;i<N;i++){z[i]=J(box[i]);z[i].g[i]=I(1);}
    J a=c(1,4)+c(3,4)*z[0],x,y;
    if(which==0){x=c(1);y=z[1];}else{x=a+(c(1)-a)*z[1];y=c(1);}
    J lo=mx(c(0),c(2)*a-x);
    J v=lo+(x-lo)*z[2],w=y*z[3];
    J u=mn(a,(y+w)*c(1,2))*z[4];
    return score(x,v,a,a,mode)+score(y,w,u,a,mode)-c(1,100);
}
long long nodes=0,terminal=0,mono=0;int maxdepth=0;I64 mincert=numeric_limits<I64>::max();
void verify(Box box,int which,int mode,int depth){
    ++nodes;maxdepth=max(maxdepth,depth); if(nodes%1000000==0)cerr<<"nodes "<<nodes<<" terminals "<<terminal<<" depth "<<depth<<"\n";
    J f=eval(box,which,mode);
    if(f.v.l>0){++terminal;mincert=min(mincert,f.v.l);return;}
    // Monotonicity valid also for piecewise functions: derivative intervals are hulls of one-sided derivatives.
    for(int i=0;i<N;i++)if(box[i].h>box[i].l&&(f.g[i].l>=0||f.g[i].h<=0)){
        I64 a=(f.g[i].l>=0?box[i].l:box[i].h);box[i]=I(a,a);++mono;verify(box,which,mode,depth+1);return;
    }
    Box mid=box;for(int i=0;i<N;i++){I64 m=box[i].l+(box[i].h-box[i].l)/2;mid[i]=I(m,m);}
    I bound=eval(mid,which,mode).v;
    for(int i=0;i<N;i++)bound=bound+f.g[i]*(box[i]-mid[i]);
    if(bound.l>0){++terminal;mincert=min(mincert,bound.l);return;}
    if(bound.h<0){cerr<<"negative box\n";for(int i=0;i<N;i++)cerr<<(double)mid[i].l/D<<" ";cerr<<" value "<<(double)eval(mid,which,mode).v.h/D<<"\n";abort();}
    int idx=-1;I128 best=-1;
    for(int i=0;i<N;i++)if(box[i].h-box[i].l>1){I128 s=I128(box[i].h-box[i].l)*max(abs(f.g[i].l),abs(f.g[i].h));if(s>best){best=s;idx=i;}}
    if(idx<0||depth>120){cerr<<"unresolved "<<depth<<"\n";abort();}
    I64 a=box[idx].l,b=box[idx].h,m=mid[idx].l;
    box[idx]=I(a,m);verify(box,which,mode,depth+1);box[idx]=I(m,b);verify(box,which,mode,depth+1);
}
int main(){for(int which=0;which<2;which++)for(int mode=0;mode<2;mode++){
    nodes=terminal=mono=maxdepth=0;mincert=numeric_limits<I64>::max();Box b;for(auto &x:b)x=I(0,D);verify(b,which,mode,0);cout<<"case "<<which<<" margin "<<mode<<": nodes="<<nodes<<" leaves="<<terminal<<" monotone="<<mono<<" depth="<<maxdepth<<" min lower="<<mincert<<"/"<<D<<"\n"<<flush;
}}
