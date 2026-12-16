// Directed certificate for a two-class boundary-state potential.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <limits>
#include <vector>
using u64=std::uint64_t;using u128=__uint128_t;using i128=__int128_t;
constexpr u64 Q=1ull<<30,L=1ull<<60,W=390,P=10000,C=1ull<<24;
constexpr int SHELL=14,SUB=64,N=(SHELL+1)*SUB;
constexpr u64 GRID=SUB*(1ull<<SHELL);
constexpr u64 Wd[2]={468,507},Wu[2]={325,300}; // 6/5,13/10; 5/6,10/13
constexpr u64 Rec[5]={0,325,300,468,507}; // dead, D0,D1,U0,U1
constexpr int F[5][5]={{0,117,0,1212,1572},{117,222,117,1310,1648},{0,117,0,1212,1572},{1212,1310,1212,2223,2546},{1572,1648,1572,2546,2883}};
#ifndef LAM_NUM
#define LAM_NUM 439
#endif
#ifndef LAM_DEN
#define LAM_DEN 500
#endif
constexpr u64 LN=LAM_NUM,LD=LAM_DEN;
static std::vector<u64> g;
static u128 ce(u128 n,u128 d){assert(d);return n/d+(n%d!=0);}
static i128 sce(i128 n,i128 d){assert(d>0);return n>=0?(n+d-1)/d:n/d;}
static u64 ceilprod(u64 n,u64 scale,u64 d){assert(d);if(n<=std::numeric_limits<u64>::max()/scale)return n*scale/d+(n*scale%d!=0);return (u64)ce((u128)n*scale,d);}
struct IV{u64 lo,hi;};
static IV unit_log(u64 n,u64 d){assert(d<=n&&n<=2*d);u64 yl=(u128)(n-d)*L/(n+d),yh=ce((u128)(n-d)*L,n+d);u64 l2=(u128)yl*yl/L,h2=ce((u128)yh*yh,L),pl=yl,ph=yh,sl=0,sh=0;for(int k=0;k<64;k++){sl+=pl/(2*k+1);sh+=ce(ph,2*k+1);pl=(u128)pl*l2/L;ph=ce((u128)ph*h2,L);}return{2*sl,2*sh+1};}
static IV logiv(u64 n,u64 d){assert(n>=d&&d);u64 lo=0,hi=0;IV a=unit_log(2,1);while(n>=2*d){d*=2;lo+=a.lo;hi+=a.hi;}a=unit_log(n,d);return{lo+a.lo,hi+a.hi};}
static u64 phi_lo(u64 A,u64 B){return logiv(A+B,B).lo+(u128)A*logiv(A+B,A).lo/B;}
static int didx(u64 u){assert(u==468||u==507);return u==468?0:1;}
static int vidx(u64 v){assert(v==325||v==468||v==507);return v==325?0:v==468?1:2;}
static std::array<u64,6> small_path(u64 A,u64 B){
 std::vector<std::array<u64,6>>d(N+1);std::vector<u64> fprev(N+1);
 for(int i=0;i<=N;i++){u64 glast=0;for(int j=0;j<=N;j++){
  u64 x=g[std::min(i+1,N)],y=g[std::min(j+1,N)];
  u64 f=ceilprod(A*y,Q,A*y+B*(GRID-g[i]));
  u64 gg=ceilprod(A*x,Q,B*x+A*(GRID-g[j]));
  u64 h=i?(u64)ce((u128)(g[i]-g[i-1])*(f+fprev[j]),2*GRID):0;
  u64 v=j?(u64)ce((u128)(g[j]-g[j-1])*(gg+glast),2*GRID):0;
  constexpr u64 us[6]={468,468,468,507,507,507},vs[6]={325,468,507,325,468,507};
  if(i||j)for(int z=0;z<6;z++)d[j][z]=std::max(i?d[j][z]+us[z]*h:0,j?d[j-1][z]+vs[z]*v:0);
  fprev[j]=f;glast=gg;
 }}return d[N];
}
// Sign-certified rational bracket around the optimizer from the exact large-ratio theorem.
static i128 derivative_scaled(u64 A,u64 B,u64 c,u64 u,u64 v,bool upper){
 auto ln=logiv(c+C,c);u64 denom=(A+B)*C-B*c;
 i128 a=upper?(i128)ln.hi-(u128)L*C/(c+C):(i128)ln.lo-(i128)ce((u128)L*C,c+C);
 i128 t=upper?(u128)L*B*C/denom:ce((u128)L*B*C,denom);
 return (i128)u*a-(i128)v*t;
}
static u64 plateau_upper(u64 A,u64 B,u64 u,u64 v){
 assert(A>=5*B&&u>=v&&u<=4*v);
 long double R=(long double)A/B,lo=0,hi=R;
 for(int j=0;j<70;j++){long double m=(lo+hi)/2,der=u*(log1pl(1/m)-1/(1+m))-v/(1+R-m);if(der>0)lo=m;else hi=m;}
 u64 c=(u64)(((lo+hi)/2)*C),a=c-2,b=c+3;
 for(int j=0;!(derivative_scaled(A,B,a,u,v,false)>0&&derivative_scaled(A,B,b,u,v,true)<0);j++){
   assert(j<12&&a>1ull<<(j+2)&&b+(1ull<<(j+2))<(u128)A*C/B);a-=1ull<<(j+2);b+=1ull<<(j+2);
 }
 auto h=logiv(b+C,b);auto k=logiv((A+B)*C-B*a,B*C);
 return (u64)ce((u128)u*b*h.hi+(u128)v*C*k.hi,W*C);
}
static int leaves=0,calls=0,maxdepth=0,smallcalls=0,largecalls=0;
static i128 margin=(i128)1<<120;
static bool check(u64 a,u64 b,u64 d,int k,int depth){
 ++calls;u64 phi=phi_lo(a,d);i128 target=(u128)LN*phi/LD;std::array<u64,6> paths{};std::array<u64,5> large{};
 if(!k){++smallcalls;paths=small_path(b,d);}else{++largecalls;for(int i=0;i<5;i++)large[i]=plateau_upper(b,d,Wd[1],std::max(Wu[1],Rec[i]));}
 i128 worst=(i128)1<<120;int wi=-1,wj=-1;
 for(int i=0;i<5;i++)for(int j=0;j<5;j++){
  u64 u=std::max(Wd[k],Rec[j]),v=std::max(Wu[k],Rec[i]);
  i128 path=!k?(i128)ce((u128)paths[3*didx(u)+vidx(v)]*(L/Q),W):large[i];
  int x=F[i][3+k]-F[i][j],y=F[j][1+k]-F[i][j];
  i128 pot=sce(((i128)x*d+(i128)y*(y>0?b:a))*L,(i128)d*P);
  i128 gap=target-path-pot;if(gap<worst){worst=gap;wi=i;wj=j;}
 }
 if(worst>=0){++leaves;maxdepth=std::max(maxdepth,depth);margin=std::min(margin,worst);return true;}
 if(depth==13){fprintf(stderr,"FAIL class %d [%llu/%llu,%llu/%llu] state %d %d gap %.12g\n",k,(unsigned long long)a,(unsigned long long)d,(unsigned long long)b,(unsigned long long)d,wi,wj,(double)worst/L);return false;}
 return check(2*a,a+b,2*d,k,depth+1)&&check(a+b,2*b,2*d,k,depth+1);
}
static void tail(){
 constexpr u64 R=512;u64 phi=phi_lo(R,1);
 for(int i=0;i<5;i++)for(int j=0;j<5;j++){
  i128 u=std::max(Wd[1],Rec[j]),v=std::max(Wu[1],Rec[i]);
  i128 x=F[i][4]-F[i][j],a=F[i][j]-F[j][2];assert(a>=0);
  // Multiply by W*LD*P*L; (u-v)_+ + x/P + (v/W-LN/LD)*Phi <= a R/P.
  i128 delta=v*LD-(i128)LN*W;
  i128 base=((std::max((i128)0,u-v)*LD*P+x*W*LD)-a*R*W*LD)*L;
  if(delta<=0){assert(base+delta*P*phi<=0);}else{
    // Phi(1,512)<8, derivative <=1/512 on the tail.
    assert(base+delta*P*8*L<=0);assert(delta*P<=a*R*W*LD);
  }
 }
}
int main(){
 for(int i=0;i<5;i++)for(int j=0;j<5;j++){assert(F[i][j]>=0&&F[i][j]==F[j][i]);}assert(!F[0][0]);
 g.push_back(0);for(int k=0;k<SHELL;k++){u64 hi=GRID-(GRID>>(k+1)),lo=GRID-(GRID>>k);assert((hi-lo)%SUB==0);for(int j=1;j<=SUB;j++)g.push_back(lo+(hi-lo)*j/SUB);}
 u64 lo=GRID-(GRID>>SHELL);for(int j=1;j<=SUB;j++)g.push_back(lo+(GRID-lo)*j/SUB);assert(g.size()==N+1&&g.back()==GRID);for(int i=1;i<=N;i++)assert(g[i]>g[i-1]);
 for(int a=1;a<5;a++){if(!check(a,a+1,1,0,0))return 1;printf("small %d-%d passed, leaves %d tests %d\n",a,a+1,leaves,calls);fflush(stdout);}
 for(int a=5;a<512;a*=2){if(!check(a,std::min(512,2*a),1,1,0))return 1;printf("large %d-%d passed, leaves %d tests %d\n",a,std::min(512,2*a),leaves,calls);fflush(stdout);}
 tail();printf("PASS lambda %llu/%llu leaves %d calls %d small DP %d analytic %d maxdepth %d margin*2^60 %lld\n",(unsigned long long)LN,(unsigned long long)LD,leaves,calls,smallcalls,largecalls,maxdepth,(long long)margin);
}
