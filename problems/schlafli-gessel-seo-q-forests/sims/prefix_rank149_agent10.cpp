#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <limits>
using namespace std;
using I64=int64_t; using I128=__int128_t;
constexpr I64 D=I64(1)<<36;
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
J pos(J x){return mx(c(0),x);}
J p4(J x){return sq(sq(x));}
J ip(J u,J v,J y){J w=pos(u-v);return w*(w+y)*(c(4)*u+c(2)*v-y)*c(1,6);}
J s2(J x,J y){return x*(sq(x)*c(1,3)+y*x*c(1,2)+sq(y)*c(1,6));}
J s4(J x,J y){return x*(p4(x)*c(1,5)+y*cube(x)*c(1,2)+sq(y)*sq(x)*c(1,3)-p4(y)*c(1,30));}
J gf(J r,J y,J A,J L2){return r*(A*(c(2)*sq(r)+c(3)*y*r-c(5)*sq(y))*c(1,72)-(p4(r)*c(1,5)+y*cube(r)*c(1,2)+c(11,3)*sq(y)*sq(r)+c(5)*cube(y)*r-c(281,30)*p4(y))/(c(720)*L2));}
J gd(J a,J b,J width,J y,J A,J L2){
    J a2=sq(a),b2=sq(b),y2=sq(y),ab=a*b,T=a2+ab+b2;
    J t4=(a+b)*(a2+b2),t5=sq(a2)+a2*ab+sq(ab)+b2*ab+sq(b2);
    return width*(A*(c(2)*T+c(3)*y*(a+b)-c(5)*y2)*c(1,72)-(t5*c(1,5)+y*t4*c(1,2)+c(11,3)*y2*T+c(5)*cube(y)*(a+b)-c(281,30)*sq(y2))/(c(720)*L2));
}
J gg(J a,J b,J y,J A,J L2){
    J a2=sq(a),b2=sq(b),y2=sq(y),ab=a*b,T=a+b;
    return pos(ab*(A*(T+y)*c(1,12)-(T*(a2+ab+b2)+y*(c(2)*(a2+b2)+c(3)*ab)+c(11)*y2*T+c(10)*cube(y))/(c(720)*L2)));
}
J go(J r,J y,J A,J L2){return pos(r*(A*(sq(r)-sq(y))*c(1,9)-(c(16,5)*p4(r)+c(32,3)*sq(y)*sq(r)-c(208,15)*p4(y))/(c(720)*L2)));}
using Box=array<I,N>;
int H0=1000,N0=149;
J eval(const Box& box,int which,int mode){
 array<J,N> z;for(int i=0;i<N;i++){z[i]=J(box[i]);z[i].g[i]=I(1);}
 J a=c(3,4)+c(1,4)*z[0],x=z[1],v=z[2],y=z[3]*c(1,H0),n=c(N0,100)+c(200-N0,100)*z[4];
 J L=c(8,25)*a+y*c(1,2)+sq(y)/(c(5)*a),C=L+y;
 J d=c(3,2)+y/L,A=(c(2)+y/L)/sq(d),L2=sq(L*d);
 J g0=n*(c(1)+v)*c(1,2)+c(3,8)*x*sq(c(1)-v)-c(3,8)*y-C*(c(3)-v);
 J b=(c(1)+v)*c(1,2),rm=x*b,yy=y*c(3,2);
 J pj=b*(sq(rm)+c(3)*rm*yy+c(3)*sq(yy))*c(1,6)
      -gd(n-x,n+x*v,c(1)+v,y,A,L2)+A*y*v*(c(2)*n+x*v-y)*c(1,6);
 J M=c(6)*(n-y)*L;
 J lam=(c(1)-c(2)*y*(c(3)+L)/(n-y))*(L/C)*M/(M+sq(n)+n*y+c(1,3));
 return g0-(mode==0?pj:lam*pj)/L;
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
int main(int argc,char** argv){if(argc>1)H0=atoi(argv[1]);if(argc>2)N0=atoi(argv[2]);for(int mode=0;mode<2;mode++){
 nodes=terminal=mono=maxdepth=0;mincert=numeric_limits<I64>::max();Box b;for(auto& x:b)x=I(0,D);verify(b,0,mode,0);cout<<"score "<<mode<<": nodes="<<nodes<<" leaves="<<terminal<<" monotone="<<mono<<" depth="<<maxdepth<<" min lower="<<mincert<<"/"<<D<<"\n";
}}
