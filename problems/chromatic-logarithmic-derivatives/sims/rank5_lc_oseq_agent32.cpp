// Agent32: joint log-concavity / normalized O-sequence ratio envelope.
#include <bits/stdc++.h>
using namespace std;using I=long long;using Z=__int128_t;
constexpr int Q=4096,QT=1024,T=1<<20;constexpr I W=1LL<<32;
struct Rat{I n,d;};struct M{I l,h,s;};
I nodes=0;int maxDepth=0;int D,K;
M mom(int p,Rat q){Z lo=W,hi=W,dl=W,dh=W,ml=0,mh=0,sh=0;for(int j=1;j<D;j++){
 I n=j+4,d=j;if(j>K&&Z(q.n)*d<Z(n)*q.d){n=q.n;d=q.d;}n*=p;d*=Q;
 lo=Z(lo)*n/d;hi=(Z(hi)*n+d-1)/d;dl+=lo;dh+=hi;ml+=lo*j;mh+=hi*j;sh+=hi*j*(j+1);
 }return {I(Z(T)*ml/dh),I((Z(T)*mh+dl-1)/dl),I((Z(T)*sh+dl-1)/dl)};}
Rat interpolate(Rat q0,Rat q1,int u){I n=q0.n*q1.d*(QT-u)+q1.n*q0.d*u,d=q0.d*q1.d*QT,g=gcd(n,d);return {n/g,d/g};}
bool bound(int a,int b,const M&A,const M&B,const M&C,const M&E){I t=(min({A.l,B.l,C.l,E.l})+max({A.h,B.h,C.h,E.h}))/2;Z dd=Z(Q-a)*(Q-a),rhs=Z(T)*T*(Z(D)*dd+Z(Q)*Q);for(M m:{A,B,C,E})if((Z(T)*m.s-2*Z(t)*m.l+Z(t)*t)*dd>=rhs)return false;return true;}
bool qcell(int a,int b,Rat q0,Rat q1,int u,int v,M A,M B,M C,M E,int depth=0){nodes++;maxDepth=max(maxDepth,depth);if(bound(a,b,A,B,C,E))return true;if(v-u<=1)return false;int m=(u+v)/2;Rat q=interpolate(q0,q1,m);M F=mom(a,q),G=mom(b,q);return qcell(a,b,q0,q1,u,m,A,B,F,G,depth+1)&&qcell(a,b,q0,q1,m,v,F,G,C,E,depth+1);}
bool zcell(int a,int b){if(K>=D-1){M A=mom(a,{5,1}),B=mom(b,{5,1});return bound(a,b,A,B,A,B);}Rat q0={0,1};M A=mom(a,q0),B=mom(b,q0);for(int j=D-1;j>K;j--){Rat q1={j+4,j};M C=mom(a,q1),E=mom(b,q1);if(!qcell(a,b,q0,q1,0,QT,A,B,C,E))return false;q0=q1;A=C;B=E;}return true;}
int main(int argc,char**argv){int maxK=argc>1?atoi(argv[1]):6;ifstream f("oseq-bounds.txt");int d,a,b;while(f>>d>>a>>b){D=d;for(K=1;K<=min(maxK,D-1);K++){I start=nodes;while(a<b&&zcell(a,min(b,a+16)))a=min(b,a+16);while(a<b&&zcell(a,a+1))a++;while(b>a&&zcell(max(a,b-16),b))b=max(a,b-16);while(b>a&&zcell(b-1,b))b--;cout<<D<<' '<<K<<' '<<a<<' '<<b<<' '<<nodes-start<<'\n';}if(D==1)cout<<D<<" 1 "<<a<<' '<<b<<" 0\n";}cerr<<"nodes "<<nodes<<" max-depth "<<maxDepth<<"\n";}
