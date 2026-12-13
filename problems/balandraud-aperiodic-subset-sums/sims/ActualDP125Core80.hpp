#include "TernarySpan125Core.hpp"
struct ActState{int L=INF,U=-1,O=INF;};
struct ActualDP{SpanDP&dp;int m,M,nv,nd,Nmax;vector<ActState>a;long long tests=0,bt=0;
 ActualDP(SpanDP&d):dp(d),m(d.m),M(d.M),nv(m+1),nd(d.nd),Nmax(d.Nmax),a((m/2+1)*nv*nd){for(int j=0;j<nd;++j){at(0,0,j).O=1;if(j==0)at(0,0,j).L=at(0,0,j).U=1;}}
 ActState&at(int p,int u,int j){return a[(p*nv+u)*nd+j];}
 int split(int p,int u,int j,int p0,int u0){int J=dp.js[j],p1=p-p0,u1=u-u0,best=INF;for(int i=1;i<=j;++i){int I=dp.js[i];if(J%I)continue;auto&x=at(p0,u0,i);if(x.L>x.U)continue;for(int k=1;k<=j;++k){int K=dp.js[k];if(J%K||I*K%J)continue;int h=I*K/J;if(h<1||I%h||K%h)continue;auto&y=at(p1,u1,k);if(y.L>y.U)continue;int b=max(x.L+y.L-1,ceildiv(x.L*y.L,h));if(I==J&&K==J)b=max(b,x.L+y.L-1);best=min(best,b);}}return best;}
 int antisplit(int p,int u,int j,int v){int J=dp.js[j],w=u-v,best=INF;if(p+v>dp.sm||p+w>dp.sm)return 1;if(p+v==0||p+w==0)return 1;for(int i=1;i<=j;++i){int I=dp.js[i];if(J%I)continue;auto&x=dp.at(p,v,i);if(x.L>x.U)continue;for(int k=1;k<=j;++k){int K=dp.js[k];if(J%K||I*K%J)continue;int h=I*K/J;if(h<1||I%h||K%h)continue;auto&y=dp.at(p,w,k);if(y.L>y.U)continue;int P=dp.at(p,0,dp.idx[h]).origin;if(P>=INF)continue;int b=max({x.L+y.L-1,ceildiv(x.L*y.L,h),x.L+P-1,y.L+P-1,2*P-1});best=min(best,b);}}return best;}
 int del(int p,int u,int j,int b,bool dropAllowed){auto&t=at(p,u,j);int L=t.L<b&&t.L<=t.U?t.L:INF;if(dropAllowed&&b%2==0){int J=dp.js[j];for(int i=0;i<j;++i)if(J%dp.js[i]==0){auto&x=at(p,u,i);if(x.L<=b/2&&b/2<=x.U)L=min(L,b/2);}}return L;}
 int delpair(int p,int u,int j,int b){auto&t=at(p,u,j);int L=t.L<b&&t.L<=t.U?t.L:INF;int J=dp.js[j];for(int i=0;i<j;++i)if(J%dp.js[i]==0){auto&x=at(p,u,i);int q=J/dp.js[i];if(q>=3){if(b%3==0&&x.L<=b/3&&b/3<=x.U)L=min(L,b/3);}else{int low=max(x.L,ceildiv(b,3)),up=min(x.U,b/2);if(low<=up)L=min(L,low);}}return L;}
 bool boundary(int p,int u,int j,int b,int ap,int av,bool allowVosper){++bt;vector<int>ball;if(p+u<=dp.sm)ball=dp.balls(p,u,j,allowVosper);else {assert(p==0&&u==m&&j==dp.nd-1);auto C=dp.R.cosets(u);ball=dp.R.whole(u,C);}return dp.boundary(p,u,j,b,ap,av,ball);}
 void compute(){for(int n=1;n<=m;++n)for(int p=0;p<=n/2;++p){int u=n-2*p,s=p+u;for(int j=1;j<nd;++j){int J=dp.js[j],ex=u>0&&J%4==0,e=2*s+1; if(J<3||(J%2==0?(e>J/2+ex||n>J/2-1):e>J))continue;if(n==m&&J!=M)continue;int L=n<m?F(n):max((M+1)/2,F(m-1)+1);if(n==m&&u==0)continue;int U=min(J-1,Nmax-F(m-n)+1);if(J<M)U=min(U,Nmax*J/M);if(L>U)continue;
 if(s<=dp.sm){auto&half=dp.at(p,u,j);if(half.L<=half.U&&u==0){L=max(L,2*half.L-1);}else if(p==0&&half.L<=half.U)L=max(L,half.L);else if(p==0&&half.L>half.U)continue;}
 for(int v=0;v<=u/2&&L<=U;++v)if(p+v&&p+u-v&&p+u-v<=dp.sm)L=max(L,antisplit(p,u,j,v));
 for(int p0=0;p0<=p&&L<=U;++p0)for(int u0=0;u0<=u&&L<=U;++u0){int n0=2*p0+u0;if(n0<1||n0>n/2)continue;L=max(L,split(p,u,j,p0,u0));}
 if(L>U)continue;
 int b=L;for(;b<=U;++b){++tests;int ap=0,av=0;if(p){int d1=del(p-1,u+1,j,b,false),d2=delpair(p-1,u,j,b);if(d1>=INF||d2>=INF)continue;ap=min(b-d1,(b-d2)/2);if(ap<1)continue;}if(u){int d=del(p,u-1,j,b,true);if(d>=INF)continue;av=b-d;if(av<1)continue;}bool apExcluded=b<Q(s)+Q(p)+1;if(boundary(p,u,j,b,ap,av,apExcluded))break;}
 if(b<=U){auto&t=at(p,u,j);t.L=b;t.U=U;}}
 for(int j=1;j<nd;++j){auto&t=at(p,u,j);for(int i=1;i<=j;++i)if(dp.js[j]%dp.js[i]==0)t.O=min(t.O,at(p,u,i).L);}}
 }
};
