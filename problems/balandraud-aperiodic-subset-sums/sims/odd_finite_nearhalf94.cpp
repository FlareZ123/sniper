#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <vector>
using I=int64_t;
I root(I n){assert(n>=0);I r=sqrt((long double)n);while((r+1)*(r+1)<=n)++r;while(r*r>n)--r;return r;}
I F(I m){return 1+(m+1)*(m+1)/4;}
I T(I s){return s*(s+1)/2;}
I Q(I c,I b){assert(c>=0&&b>=1);I t=c/b,r=c%b;return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1);}
I cap(I M,I h,I m){I B=std::min(h-1,(F(m)-1)/(M/h));assert(B>=1);return root(4*B-1)-1;}
I acap(I M,I h,I l,I m){I a=cap(M,h,m);return h==l?std::min(a,(root(8*h-15)-1)/2):a;}
I bins(I h,I l){return l==3?h/3+1:h/l*root(4*l-5);}
I proj(I c,I h,I l,I m){I z=Q(c,(bins(h,l)+1)/2);if(m>=8*(l-1)){I e=std::min(c,l-2);z=std::max(z,Q(c-e,(h/l+1)/2)+e);}return z;}
I fd(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
I minquad(I A,I B,I C,I lo,I hi){auto v=[&](I s){return A*s*s+B*s+C;};I x=std::min(v(lo),v(hi));if(A>0){I r=fd(-B,2*A);for(I y:{r,r+1})if(y>=lo&&y<=hi)x=std::min(x,v(y));}return x;}
bool coarse(I h,I l,I m,I a,I lo,I hi){if(lo>hi)return true;I B=(h+1)/2;for(I mode:{0,1}){if(mode&&m<8*(l-1))continue;I e=mode?l-2:0,b=mode?(h/l+1)/2:(bins(h,l)+1)/2,d=a+e;if(d>=lo)continue;if(minquad(B-2*b,2*b*B-2*B*d-2*b,4*b*B*(1+e)+B*d*d-2*b*B*d-4*b,lo,hi)>=0)return true;}return false;}
int main(){constexpr I N=160000;std::vector<int> spf(N+1);for(I i=2;i<=N;i++)if(!spf[i]){spf[i]=i;if(i*i<=N)for(I j=i*i;j<=N;j+=i)if(!spf[j])spf[j]=i;}
I orders=0,divrows=0,coarses=0,refines=0,tri_bad=0,ep_bad=0,faith_bad=0,faithrows=0,maxbad=0;I maxtri=0,maxep=0,maxfaith=0;
for(I M=10005;M<N;M+=6){++orders;I k=root(M),m0=0,mmax=root(4*M-5);while(2*F(m0)<=M+1)++m0;assert(m0>=140);I n0=m0/5-4;assert(n0>=24);std::vector<I> ds{1};I rem=M;while(rem>1){I l=spf[rem],t=1;size_t old=ds.size();while(rem%l==0){rem/=l;t*=l;for(size_t i=0;i<old;i++)ds.push_back(ds[i]*t);}}
for(I h:ds)if(h>=5&&h<M&&M/h>=5){++divrows;I l=spf[h],q=M/h;I a0=acap(M,h,l,mmax),s0=m0/2-1;
if(proj(std::max(I(0),s0-a0),h,l,m0)<q&&!coarse(h,l,m0,a0,s0,k-1))for(I m=m0;m<=mmax;m++){I a1=acap(M,h,l,m),lo=m/2-1;if(lo>k-1)continue;++coarses;if(proj(std::max(I(0),lo-a1),h,l,m)>=q||coarse(h,l,m,a1,lo,k-1))continue;++refines;assert(false&&"Unresolved triangle row");}
I a=acap(M,h,l,std::min(2*k+1,mmax));if(proj(std::max(I(0),k-1-a),h,l,2*k-1)<q){++ep_bad;maxep=M;maxbad=std::max(maxbad,M);if(ep_bad<=5)printf("endpoint residual M=%lld h=%lld\n",(long long)M,(long long)h);}}
// Faithfulness of the projected line: n divides M/3; if nonfaithful then j*n<c.
for(I c=m0/2-2;c<=k-2;c++){I lo=std::max(m0,2*c+1),hi=std::min(mmax,2*c+5);if(lo>hi)continue;for(I n:ds)if(n>1&&n<c&&(M/3)%n==0){++faithrows;I h=3*n,j=(c-1)/n,a=cap(M,h,hi)-1;I v=a+j*n; // E3=0
if(n%3==0)v=std::min(v,a+j*(n/3)+7);
for(I l:ds)if(l>=5&&l<=n&&n%l==0&&spf[l]==l){v=std::min(v,a+j*(h/l)*root(4*l-5));if(lo>=8*(l-1))v=std::min(v,a+j*(h/l)+l-2);
// Any t selected nonorigin points lie in at most b bins. Their balanced restricted-sum weight must be <l-1, or quarter-budget extraction fills an l-line.
I b=j*(h/l),t=std::min(lo/4,c-a);assert(b>=1&&t>=0);I u=t/b,r=t%b;I weight=(b-r)*(u*u/4)+r*((u+1)*(u+1)/4);if(weight>=l-1)v=c-1;}
if(v>=c){++faith_bad;maxfaith=M;maxbad=std::max(maxbad,M);if(faith_bad<=5)printf("faith residual M=%lld c=%lld n=%lld v=%lld\n",(long long)M,(long long)c,(long long)n,(long long)v);}}}
}
assert(tri_bad==0&&ep_bad==0&&faith_bad==0&&refines==0);
printf("orders %lld divisor rows %lld coarse %lld refined %lld faith rows %lld\n",(long long)orders,(long long)divrows,(long long)coarses,(long long)refines,(long long)faithrows);printf("residual triangle %lld max %lld endpoint %lld max %lld faithfulness %lld max %lld overall max %lld\n",(long long)tri_bad,(long long)maxtri,(long long)ep_bad,(long long)maxep,(long long)faith_bad,(long long)maxfaith,(long long)maxbad);
}
