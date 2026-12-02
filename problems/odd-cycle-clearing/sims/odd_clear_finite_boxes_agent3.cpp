#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
constexpr int MAX=20, INF=100000000;
int N,n,T,B; int idx[MAX][MAX];
using A=array<int,MAX>;
struct Box {A l,h;};
long long nodes=0,prune=0,empty_boxes=0,leaves=0,failed=0, maxnodes=0;
int F(int s){return s<=1?2*s-3:s/2-(s%2);}
int I(int z){return 2*z+3*max(0,(2-z)/2);}
int fmin(int l,int h){assert(l<=h);return l<=1?F(l):min(F(l),l<h?F(l+1):INF);}
int fmax(int l,int h){assert(l<=h);return h<=1?F(h):max(F(h),h>l?F(h-1):-INF);}
int imin(int l,int h){assert(l<=h);if(l>=1)return I(l);return min(I(l),l<h?I(l+1):INF);}
int imax(int l,int h){assert(l<=h);if(h>=2)return I(h);return max(I(h),h>l?I(h-1):-INF);}
int mod(int x){x%=3;return x<0?x+3:x;}
int divceil(int a,int b){return a>=0?(a+b-1)/b:a/b;}
struct Interval {int l,h;};
// Sum ranges tightened using exact total T.
int sumlo,sumhi;
Interval mass(const Box &b,int start,int d,int step){int l=0,h=0;for(int j=0;j<d;j++){int i=idx[start][(j*step+N)%N];l+=b.l[i];h+=b.h[i];}return {max(l,T-(sumhi-h)),min(h,T-(sumlo-l))};}
int mlb(int m,int d){if(!d)return 0;int b=1<<d;int u=min(2*b-3,2*b-2-m);if(u>0){int k=min(u,2*b-1-2*m);if(k>=4)return -k;return -min(3,u);}return max(0,divceil(m+3,b)-3);}
// inward interval from start (near), d vertices in direction step, last-tip shift forced if seam virtual moves.
Interval inward(const Box &b,int start,int d,int step,int shift=0,bool force=false){
 if(!d)return {0,0};
 int l=0,h=0;bool inactive=!force,active=force;
 for(int j=d-1;j>=0;j--){int i=idx[start][(j*step+N)%N];int a=b.l[i],z=b.h[i];if(j==d-1){a+=shift;z+=shift;}
   int nl=INF,nh=-INF;bool na=false;
   if(active){nl=fmin(l+a,h+z);nh=fmax(l+a,h+z);na=true;}
   if(inactive&&z>=1){int aa=max(a,1);nl=min(nl,fmin(aa,z));nh=max(nh,fmax(aa,z));na=true;}
   inactive=inactive&&a==0;active=na;l=nl;h=nh;
 }
 if(inactive){l=min(l,0);h=max(h,0);}assert(l<=h);
 if(!force){int m=mass(b,start,d,step).l;l=max(l,mlb(m,d));}
 return {l,h};
}
Interval outward(const Box&b,int start,int d,int step,int z){ // d edges, start source, target at d, interiors 1..d-1
 int l=I(z),h=l;for(int j=d-1;j>=1;j--){int i=idx[start][(j*step+N)%N];int a=l-b.h[i],c=h-b.l[i];l=imin(a,c);h=imax(a,c);}
 return {l,h};
}
// GF(3) reduced echelon system. Variables c_i mod 3.
struct GF {
 array<A,MAX> a{}; A rhs{}; bool present[MAX]{}; bool bad=false;
 void add(A v,int r){r=mod(r);for(int i=0;i<N;i++){v[i]=mod(v[i]);if(!v[i])continue;if(present[i]){int k=v[i];for(int j=i;j<N;j++)v[j]=mod(v[j]-k*a[i][j]);r=mod(r-k*rhs[i]);}else{int k=v[i];if(k==2){for(int j=i;j<N;j++)v[j]=mod(2*v[j]);r=mod(2*r);}a[i]=v;rhs[i]=r;present[i]=true;return;}}if(r)bad=true;}
 // return constant when linear form fixed; -1 if variable.
 int fixed(A v){int r=0;for(int i=0;i<N;i++){v[i]=mod(v[i]);if(v[i]){if(!present[i])return -1;int k=v[i];for(int j=i;j<N;j++)v[j]=mod(v[j]-k*a[i][j]);r=mod(r+k*rhs[i]);}}return r;}
};
A signs[MAX],splitform[MAX];
void init(){for(int i=0;i<N;i++)for(int j=0;j<N;j++)idx[i][j]=(i+j)%N;for(int e=0;e<N;e++)for(int j=0;j<N;j++)signs[e][(e+1+j)%N]=j%2?-1:1;for(int t=0;t<N;t++){for(int j=1;j<=n;j++){splitform[t][(t+j)%N]=(n-j)%2?-1:1;splitform[t][(t-j+N)%N]=(n-j)%2?1:-1;}}}
// lower residual of an outward path, using exact interval and mass envelope
int residual(const Box&b,int source,int step,int z){
 int upper=outward(b,source,n,step,z).h;
 int ab=(z==0?3*B/2:z==2?2*B:B),k=(z==0?3:z==2?2:4);
 int m=mass(b,idx[source][(step+N)%N],n-1,step).l;
 int ub=ab-m>=4?ab-m:min(3,6-divceil(2*(m+k),B));
 upper=min(upper,ub);
 int r=b.l[source]-upper;
 // If C>=4, r>=path mass-ab. If C<=3, r>=source-3; take min.
 int r2=min(mass(b,source,n,step).l-ab,b.l[source]-3);
 if(upper<=3)r2=b.l[source]-upper;
 return max(r,r2);
}
bool reduce(Box &b){
 for(int iter=0;iter<3;iter++){
  int sl=0,sh=0;for(int i=0;i<N;i++){if(b.l[i]>b.h[i])return false;sl+=b.l[i];sh+=b.h[i];}
  if(sl>T||sh<T)return false;bool changed=false;
  for(int i=0;i<N;i++){
   int l=max(b.l[i],T-sh+b.h[i]),h=min(b.h[i],T-sl+b.l[i]);
   if(i){h=min(h,b.h[0]);}else{for(int j=1;j<N;j++)l=max(l,b.l[j]);l=max(l,divceil(T,N));}
   if(l>h)return false;changed|=(l!=b.l[i]||h!=b.h[i]);b.l[i]=l;b.h[i]=h;
  }
  if(!changed)break;
 }
 sumlo=sumhi=0;for(int i=0;i<N;i++){sumlo+=b.l[i];sumhi+=b.h[i];}return sumlo<=T&&sumhi>=T;
}
// test all possible parity residues via GF constraints implied by positive inward score.
bool cover(const Box &b){
 GF gf;A ones{};for(int i=0;i<N;i++)ones[i]=1;gf.add(ones,T);for(int i=0;i<N;i++)if(b.l[i]==b.h[i]){A u{};u[i]=1;gf.add(u,b.l[i]);}if(gf.bad)return true;
 // Prioritize roots with large lower pile. Balanced inward cuts first.
 int order[MAX];for(int i=0;i<N;i++)order[i]=i;sort(order,order+N,[&](int i,int j){return b.l[i]>b.l[j];});
 for(int k=0;k<N;k++){
  int r=order[k],e=idx[r][n]; // cut from r+n to r+n+1
  int aa=idx[r][1],bb=idx[r][N-1],x=b.l[r];
  int m1=inward(b,aa,n,1).l,m2=inward(b,bb,n,-1).l;
  // Ordinary inward certificate.
  if(x+m1+m2>0){gf.add(signs[e],0);if(gf.bad)return true;}
  // Seam move multiset: both arms forced active, net signed tip shift.
  for(int p=0;p<=2;p++)for(int q=0;q<=2;q++){
   if(p+q==0||p+q>=3)continue;
   if(x+inward(b,aa,n,1,-2*p+q,true).l+inward(b,bb,n,-1,p-2*q,true).l>0){gf.add(signs[e],p+q);if(gf.bad)return true;}
  }
 }
 // General cuts. Only do this after balanced cuts; can substantially improve near sparse corner.
 for(int k=0;k<N;k++){
  int r=order[k],x=b.l[r];if(!x)continue;
  for(int d=0;d<N;d++){if(d==n)continue;int e=idx[r][d];int m1=inward(b,idx[r][1],d,1).l,m2=inward(b,idx[r][N-1],N-1-d,-1).l;
   if(x+m1+m2>0){gf.add(signs[e],0);if(gf.bad)return true;}
  }
 }
 // Split cert, six possible signed deliveries. Need consider all t residues and congruence values remaining in GF.
 constexpr int Z=6;int zs[Z]={-3,-2,-1,0,1,2};
 for(int t=0;t<N;t++){
  int sl=idx[t][n],sr=idx[t][N-n],ra[Z],rb[Z];
  for(int j=0;j<Z;j++){ra[j]=residual(b,sl,-1,zs[j]);rb[j]=residual(b,sr,1,zs[j]);}
  bool can[3][3]{}; // c_t mod3, split linear form mod3
  for(int i=0;i<Z;i++)for(int j=0;j<Z;j++){
   if(min(ra[i]+2*rb[j],2*ra[i]+rb[j])<0)continue;int d=mod((n%2?-1:1)*(zs[i]-zs[j]));
   for(int a=0;a<3;a++){
    int tmin=b.l[t]+mod(a-b.l[t]);if(tmin>b.h[t])continue;
    if(tmin+zs[i]+zs[j]>0&&mod(a+zs[i]+zs[j]))can[a][d]=true;
   }
  }
  A unit{};unit[t]=1;int tv=gf.fixed(unit);bool all=true;
  for(int a=0;a<3&&all;a++){
   if(tv>=0&&a!=tv)continue;if(b.l[t]+mod(a-b.l[t])>b.h[t])continue;
   GF g=gf;g.add(unit,a);if(g.bad)continue;int fv=g.fixed(splitform[t]);
   for(int d=0;d<3;d++)if((fv<0||fv==d)&&!can[a][d]){all=false;break;}
  }
  if(all)return true;
 }
 return false;
}
void printbox(const Box&b){printf("box ");for(int i=0;i<N;i++)printf("[%d,%d] ",b.l[i],b.h[i]);puts("");fflush(stdout);}
bool rec(Box b){
 nodes++;if(maxnodes&&nodes>maxnodes)return false;
 if(!reduce(b)){empty_boxes++;return true;}
 if(cover(b)){prune++;return true;}
 int i0=-1,best=0;for(int i=0;i<N;i++){int w=b.h[i]-b.l[i];if(w>best){best=w;i0=i;}}
 if(i0<0){failed++;printbox(b);return false;}
 if(nodes%100000==0){printf("n%d nodes %lld prune %lld empty_boxes %lld\n",n,nodes,prune,empty_boxes);fflush(stdout);}
 // Split zero from positive to resolve inactive suffix quickly; otherwise midpoint.
 int m=(b.l[i0]+b.h[i0])/2;Box a=b,c=b;a.h[i0]=m;c.l[i0]=m+1;
 return rec(a)&&rec(c);
}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):3;N=2*n+1;B=1<<n;T=3*B-2;maxnodes=argc>2?atoll(argv[2]):0;init();Box b;for(int i=0;i<N;i++){b.l[i]=0;b.h[i]=T;}b.l[0]=divceil(T,N);if(argc>3)b.l[0]=max(b.l[0],atoi(argv[3]));if(argc>4)b.h[0]=min(b.h[0],atoi(argv[4]));bool ok=rec(b);printf("RESULT n%d %s nodes %lld prune %lld empty_boxes %lld fail %lld\n",n,ok?"PASS":"UNRESOLVED",nodes,prune,empty_boxes,failed);}
