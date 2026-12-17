#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=17,H=N-4,T=N*(N-1)/2,MAXR=37;
using V=array<int,MAXR+1>;
int r, minW,maxW,modep;
V w,sw,deg,wp,sp,lo;
uint64_t leaves=0,metricpass=0;
int ch(int x){return x*(x-1)/2;}
int M(int a,int k){assert(a>=0&&k>0);return k*ch(a/k)+(a%k)*(a/k);}
int f(int w){int z=0;for(int t=1;t<=w;++t)z=max(z,w+2-t-2*w/t);return z;}
struct Row{
 int p,m,U,reqA,reqX,baseA,baseX;
 V P,Q;
 uint64_t base=0,degree=0,split=0;
 int minw=99,maxw=0,minE=99999;
};
vector<Row> rows;
V prefix(int p,int y,int L,int cap){
 V P{};
 int base=max(0,2*y-p),s=min(y,p-y),q=max(L,base);
 for(int j=0;j<=r;++j){
  int poll=j*base+(j<=s?j*s-ch(j+1):ch(s));
  P[j]=min({poll,ch(y)-(r-j)*q-(p/2-r)*base,j*cap})-j*L;
 }
 return P;
}
bool addrow(int p,int m,bool noF){
 int x=m+H,c=p-x;
 if(m>c||c<N+4||m+2*N>p||r>p/2)return false;
 Row a{};a.p=p;a.m=m;a.U=noF?N-3:2*N-3-m;
 int capA=noF?m-1:N-1,capX=noF?x-1:2*N-5;
 int L=m-N+2,LX=m-2;
 if(!noF&&M(N*(m-1),x)>(N-1)*T)return false;
 // Some parallelogram exists because T>r; both slacks capped at U.
 if(2*a.U<H)return false;
 a.P=prefix(p,m,L,capA);a.Q=prefix(p,x,LX,capX);
 if(*min_element(a.P.begin(),a.P.begin()+r+1)<0||
    *min_element(a.Q.begin(),a.Q.begin()+r+1)<0)return false;
 a.reqA=M(N*(m-1),x)-T*L;
 a.reqX=M(N*(N-3),p-m);
 a.baseA=max(0,max(0,2*m-p)-L);
 a.baseX=max(0,max(0,2*x-p)-LX);
 rows.push_back(a);return true;
}
int weighted(const V& q,const V& P){
 int z=0;for(int i=0;i<r;++i)z+=q[i]*(P[i+1]-P[i]);return z;
}
int bound(const V& q,V lower,V P){
 // Order statistics dominate sorted mandatory pointwise lower bounds.
 sort(lower.begin(),lower.begin()+r,greater<int>());
 int z=0;for(int i=0;i<r;++i){z+=lower[i];if(z>P[i+1])return -1000000;}
 for(int j=r-1;j>=0;--j)P[j]=min(P[j],P[j+1]-lower[j]);
 return weighted(q,P);
}
int degree(int i){
 int need=sw[i],acc=0,k=0;
 while(acc<need&&k<r)acc+=min(w[i]-1,w[k++]-1);
 return acc<need?r+1:max(k,w[i]-1);
}
bool metric(){
 V c{};for(int i=0;i<r;++i)++c[w[i]];
 for(int i=N-1;i>=1;--i)c[i]+=c[i+1];
 // When r<p/2, saturation of Cauchy-Davenport is impossible.
 int ceiling=modep?modep/2:10000;
 for(int a=2;a<N;++a)for(int b=max(a,N+1-a);b<N;++b)
  if(min(c[a]+c[b],ceiling)>c[a+b-N])return false;
 return true;
}
struct Limits{V l{},h{};bool ok=true;};
Limits limits(V low,const V&P,int U){
 Limits z;sort(low.begin(),low.begin()+r,greater<int>());
 if(low[0]>U){z.ok=false;return z;}
 V pref{},suf{};
 for(int i=0;i<r;++i){pref[i+1]=pref[i]+low[i];if(pref[i+1]>P[i+1]){z.ok=false;return z;}}
 suf[r]=P[r]-pref[r];
 for(int i=r-1;i>=0;--i)suf[i]=min(P[i]-pref[i],suf[i+1]);
 for(int t=1;t<=U;++t){
  int l=0;while(l<r&&low[l]>=t)++l;
  z.l[t]=z.h[t]=l;
  for(int k=l+1;k<=r;++k){
   int extra=(k-l)*t-(pref[k]-pref[l]);
   if(extra>suf[k])break;
   z.h[t]=k;
  }
 }
 return z;
}
bool allowed(int a,int b){
 return (a==r||deg[a]<=b)&&(b==r||deg[b]<=a)&&sp[a]+sp[b]>=sp[r];
}
bool split(const Row& R,const V& la,const V& lx){
 auto A=limits(la,R.P,R.U),X=limits(lx,R.Q,R.U);
 if(!A.ok||!X.ok)return false;
 V mb{};int j=r;
 for(int a=0;a<=r;++a){
  while(j>0&&allowed(a,j-1))--j;
  mb[a]=allowed(a,j)?j:r+1;
 }
 struct Level{int al,ah,bl,bh;};vector<Level> levels;
 int au=0,bv=0;int K=R.P[r],L=R.Q[r];
 for(int t=1;t<=H;++t){
  int s=H+1-t;
  int al=t<=R.U?A.l[t]:0,ah=t<=R.U?A.h[t]:0;
  int bl=s<=R.U?X.l[s]:0,bh=s<=R.U?X.h[s]:0;
  if(mb[ah]>bh)return false;
  while(mb[al]>bh)++al;
  au+=al;bv+=max(bl,mb[ah]);levels.push_back({al,ah,bl,bh});
 }
 for(int t=H+1;t<=R.U;++t){au+=A.l[t];bv+=X.l[t];}
 if(au>K||bv>L)return false;
 auto eval=[&](int a,int b,int g,int pa,int pb){
  int z=pa*K+pb*L;
  int peak=0;while(peak<r&&b*w[peak]+g*sw[peak]>=pb)++peak;
  auto val=[&](int u,int v){return a*wp[u]+b*wp[v]+g*(sp[u]+sp[v])-pa*u-pb*v;};
  for(auto q:levels){
   int best=-1000000;
   for(int u=q.al;u<=q.ah;++u){
    int vl=max(q.bl,mb[u]);if(vl>q.bh)continue;
    int v=clamp(peak,vl,q.bh);best=max(best,val(u,v));
   }
   z+=best;
  }
  for(int t=H+1;t<=R.U;++t){
   int best=-1000000;
   for(int u=A.l[t];u<=A.h[t];++u)best=max(best,val(u,0));
   z+=best;best=-1000000;
   for(int v=X.l[t];v<=X.h[t];++v)best=max(best,val(0,v));
   z+=best;
  }
  return z;
 };
 for(int pa=0;pa<=2;++pa)for(int pb=0;pb<=2;++pb)
  if((pa||pb)&&eval(0,0,0,pa,pb)<0)return false;
 // Nonnegative prices give certified upper bounds, irrespective of optimality.
 static const int prices[]={0,1,2,4,6,8,12,16,24,32,48,64,96,120};
 static const int modes[7][3]={{1,0,0},{0,1,0},{0,0,1},{1,1,0},{1,0,1},{0,1,1},{1,1,1}};
 for(auto &c:modes){
  int a=c[0],b=c[1],g=c[2];
  int target=a*R.reqA+b*R.reqX+g*H*sp[r];
  for(int pa:prices)for(int pb:prices){
   if(pa>a*w[0]+g*sw[0]||pb>b*w[0]+g*sw[0])continue;
   if(eval(a,b,g,pa,pb)<target)return false;
  }
 }
 return true;
}
void test(){
 ++leaves;if(!metric())return;++metricpass;
 sp[0]=wp[0]=0;
 for(int i=0;i<r;++i){sw[i]=ch(w[i]);lo[i]=f(w[i]);sp[i+1]=sp[i]+sw[i];wp[i+1]=wp[i]+w[i];}
 bool initialized=false;
 for(auto &R:rows){
  if(weighted(w,R.P)<R.reqA||weighted(w,R.Q)<R.reqX)continue;
  V a{},b{};
  for(int i=0;i<r;++i){a[i]=max(lo[i],R.baseA);b[i]=max(lo[i],R.baseX);}
  if(bound(w,a,R.P)<R.reqA||bound(w,b,R.Q)<R.reqX)continue;
  if(bound(sw,a,R.P)+bound(sw,b,R.Q)<H*sp[r])continue;
  ++R.base;
  if(!initialized){
   for(int i=0;i<r;++i)deg[i]=degree(i);
   initialized=true;
   for(int i=1;i<r;++i)assert(deg[i-1]>=deg[i]);
  }
  if(deg[0]>r)continue;
  bool ok=true;
  for(int i=0;i<r;++i){
   int d=deg[i];
   if(d){a[i]=max(a[i],H-R.Q[d]/d);b[i]=max(b[i],H-R.P[d]/d);}
   if(a[i]>R.U||b[i]>R.U){ok=false;break;}
  }
  if(!ok||bound(w,a,R.P)<R.reqA||bound(w,b,R.Q)<R.reqX||
     bound(sw,a,R.P)+bound(sw,b,R.Q)<H*sp[r])continue;
  V both{},P{};for(int i=0;i<r;++i)both[i]=max(a[i]+b[i],w[i]>N/2?H:0);
  for(int i=0;i<=r;++i)P[i]=R.P[i]+R.Q[i];
  if(bound(sw,both,P)<H*sp[r]||bound(w,both,P)<R.reqA+R.reqX)continue;
  ++R.degree;
  if(!split(R,a,b))continue;
  ++R.split;R.minw=min(R.minw,w[0]);R.maxw=max(R.maxw,w[0]);
  int E=N*N+2*(2*sp[r]+T);R.minE=min(R.minE,E);
 }
}
void enumerate(int i,int rem,int top){
 int left=r-i;
 if(!left){if(!rem)test();return;}
 int l=(rem+left-1)/left;if(i==0)l=max(l,minW);
 int j=i+1,cap=j<=N?j*N-ch(j+1):T;
 int h=min({top,rem-left+1,cap-(T-rem)});
 for(int x=h;x>=l;--x){w[i]=x;enumerate(i+1,rem-x,x);}
}
int main(int argc,char**argv){
 if(argc!=5)return 2;
 modep=atoi(argv[1]);r=atoi(argv[2]);minW=atoi(argv[3]);maxW=atoi(argv[4]);
 assert(16<=r&&r<=MAXR&&1<=minW&&minW<=maxW&&maxW<=16);
 if(modep==0){
  // Sparse p>=79 no-full-inclusion branch, m>=18. Each is largest eligible prime.
  int pmax[]={157,113,103,89,83,83,79};
  for(int m=18;m<=24;++m)if((m-16)*(pmax[m-18]-m-29)<=224)
   addrow(pmax[m-18],m,true);
 }else{
  int p=modep;assert(p>=53&&p<=251&&r<=p/2);
  for(int m=N;m<=2*N-4;++m){
   int c=p-m-H;bool noF=(m-N+1)*(c-N+1)<=(N-1)*(N-3);
   addrow(p,m,noF);
  }
 }
 if(!rows.empty())enumerate(0,T,maxW);
 cout<<modep<<","<<r<<","<<minW<<","<<maxW<<","<<leaves<<","<<metricpass<<"\n";
 for(auto &R:rows)cout<<R.p<<","<<R.m<<","<<R.base<<","<<R.degree<<","<<R.split<<","<<R.minw<<","<<R.maxw<<","<<R.minE<<"\n";
}
