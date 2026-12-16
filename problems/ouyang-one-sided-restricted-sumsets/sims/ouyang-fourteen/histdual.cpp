#include <bits/stdc++.h>
using namespace std;
#ifndef SIZE
#define SIZE 14
#endif
constexpr int N=SIZE, T=N*(N-1)/2;
int p,m,r,x,c,LA,LX,KA,KX,loA,loX;
int za[32],zx[32],wp[32],up[32],vp[32],w[32];
long long total,pass1,pass2,pass3,pass4;
int minw;
int cost(int w){int z=0;for(int t=1;t<=w;t++)z=max(z,w+2-t-2*w/t);return z;}
int b2(int a){return a*(a-1)/2;}
int minb2(int s,int k){return k*b2(s/k)+(s%k)*(s/k);}
bool env(int t,int l,int cap,int *out){int half=p/2,ss=min(t,p-t),base=t-ss,pre=0,prev=0;l=max(l,base);if(b2(t)<r*l+(half-r)*base)return false;for(int i=1;i<=r;i++){pre+=base+max(0,ss-i);int u=min(pre,b2(t)-(r-i)*l-(half-r)*base);if(cap)u=min(u,i*cap);if(u<prev)return false;out[i]=u-prev;prev=u;}return true;}
int dot(int *a,int*b){int z=0;for(int i=1;i<=r;i++)z+=a[i]*b[i];return z;}
void leaf(){++total;
 if(dot(w,za)<loA||dot(w,zx)<loX)return;++pass1;
 int sum=0,sump=0;
 for(int i=1;i<=r;i++){int q=b2(w[i]);sum+=q;sump+=q*(za[i]+zx[i]);}
 if(sump<(2*m-4)*sum)return;++pass2;
 // Shape-independent lower bounds on u,v. Each vertex degree >= w-1.
 int ma=0,mx=0,aa[32],xx[32];
 for(int i=1;i<=r;i++){int d=w[i]-1;aa[i]=max(cost(w[i]),d?max(0,N-4-vp[d]/d):0);xx[i]=cost(w[i]);if(d)xx[i]=max(xx[i],N-4-up[d]/d);ma+=aa[i];mx+=xx[i];}
 if(ma>KA||mx>KX)return;
 int E=0,F=0,ba=KA-ma,bx=KX-mx;for(int i=1;i<=r;i++){E+=w[i]*aa[i];F+=w[i]*xx[i];int u=min(ba,za[1]-LA-aa[i]),v=min(bx,zx[1]-LX-xx[i]);if(u<0||v<0)return;ba-=u;bx-=v;E+=u*w[i];F+=v*w[i];}
 if(E<loA-LA*T||F<loX-LX*T)return;++pass3;
 // Konig cover size at most floor((KA+KX)/(N-4)). Enumerate counts only.
 // Given cover left/right intersection i, left-only a,right-only b,
 // every other class has multiplicity <=i+1. Sort the resulting caps.
 int s=(KA+KX)/(N-4);bool ok=false;
 for(int i=0;2*i<=s&&i<=r&&!ok;i++)for(int a=0;2*i+a<=s&&i+a<=r&&!ok;a++)for(int b=0;2*i+a+b<=s&&i+a+b<=r&&!ok;b++){
  // caps: i classes unrestricted, larger only side next, other side, rest
  int a1=max(a,b),b1=min(a,b);bool good=true;
  for(int j=i+1;j<=r;j++){int cap=j<=i+a1?i+a1+1:j<=i+a+b?i+b1+1:i+1;if(w[j]>cap){good=false;break;}}
  ok=good;
 }
 if(!ok)return;++pass4;minw=min(minw,w[1]);
}
void rec(int i,int rem,int last,int pre){if(i>r){if(!rem)leaf();return;}int k=r-i+1;for(int q=min({last,rem-(k-1),wp[i]-pre});q>=max(1,(rem+k-1)/k);q--){w[i]=q;rec(i+1,rem-q,q,pre+q);}}
int main(int argc,char**argv){assert(argc>=3);int p0=atoi(argv[1]),p1=atoi(argv[2]);for(p=p0;p<=p1;p++){if(p!=1009){bool ok=p>=2;for(int j=2;j*j<=p;j++)if(p%j==0)ok=false;if(!ok)continue;}for(r=N-1;r<=min(p/2,2*N-6);r++)for(m=N;m<=2*N-4;m++){x=m+N-4;c=p-x;if(m>c||c<N+4||m+2*N>p)continue;
 bool noF=(m-N+1)*(c-N+1)<=(N-1)*(N-3),F=minb2(N*(m-1),x)<=(N-1)*T&&c>m;if(!noF&&!F)continue;
 LA=m-N+2;LX=m-2;KA=b2(m)-r*LA-(p/2-r)*max(0,2*m-p);KX=b2(x)-r*LX-(p/2-r)*max(0,2*x-p);if(KA<0||KX<0)continue;
 loA=minb2(N*(m-1),x)+minb2(N,c);loX=minb2(N*(m-1),m)+minb2(N*(N-3),p-m);
 if(!env(m,LA,noF?0:N-1,za)||!env(x,LX,noF?0:2*N-5,zx))continue;
 int pre=0;up[0]=vp[0]=0;for(int i=1;i<=r;i++){pre+=max(0,N-i);wp[i]=min(pre,T-(r-i));up[i]=up[i-1]+za[i]-LA;vp[i]=vp[i-1]+zx[i]-LX;}
 total=pass1=pass2=pass3=pass4=0;minw=N;rec(1,T,N-1,0);cout<<p<<','<<r<<','<<m<<','<<total<<','<<pass1<<','<<pass2<<','<<pass3<<','<<pass4<<','<<minw<<'\n'<<flush;
 }} }
