// Exact directed certificate for the dual spine correction.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <limits>
#include <utility>
#include <vector>
using u64=std::uint64_t; using u128=__uint128_t; using i128=__int128_t;
constexpr u64 Q=1ull<<25, L=1ull<<60;
constexpr u64 U_num=61,U_den=50, V_num=50,V_den=61;
constexpr u64 D_num=1221,D_den=3050, C_num=7,C_den=25;
constexpr u64 B_num=D_num*C_num,B_den=D_den*C_den; // (U-V)c
constexpr u64 K_num=179,K_den=200; // 2K upper
constexpr int SHELL=14,SUB=64,N=(SHELL+1)*SUB;
constexpr u64 GRID=SUB*(1ull<<SHELL);
static std::vector<u64> g;
static u64 ceildiv(u64 a,u64 b){return a/b+(a%b!=0);}
static u64 ceilprod(u64 n,u64 scale,u64 d){
  if(n<=std::numeric_limits<u64>::max()/scale)return ceildiv(n*scale,d);
  u128 v=(u128)n*scale;return (u64)(v/d+(v%d!=0));
}
static u64 mullo(u64 a,u64 b){return (u128)a*b/L;}
static u64 log_unit_lower(u64 n,u64 d){assert(d<=n&&n<=2*d);u64 y=(u128)(n-d)*L/(n+d), y2=mullo(y,y),p=y,s=0;for(int k=0;k<64;k++){s+=p/(2*k+1);p=mullo(p,y2);}return 2*s;}
static u64 log_lower(u64 n,u64 d){assert(n>=d);u64 s=0;while(n>=2*d){d*=2;s+=log_unit_lower(2,1);}return s+log_unit_lower(n,d);}
static u64 entropy_lower(u64 A,u64 B){return log_lower(A+B,B)+(u128)A*log_lower(A+B,A)/B;}
// Returns exact upward path bounds at R=A/B, for unweighted and U,V respectively.
static std::pair<u64,u64> path_upper(u64 A,u64 B){
  std::vector<u64> d(N+1), w(N+1), fprev(N+1);
  for(int i=0;i<=N;i++){
    u64 glast=0;
    for(int j=0;j<=N;j++){
      u64 x=g[std::min(i+1,N)], y=g[std::min(j+1,N)];
      u64 f=ceilprod(A*y,Q,A*y+B*(GRID-g[i]));
      u64 gg=ceilprod(A*x,Q,B*x+A*(GRID-g[j]));
      u64 h=0,v=0,hu=0,vv=0;
      if(i){u64 dh=ceildiv((g[i]-g[i-1])*(f+fprev[j]),2*GRID);h=d[j]+dh;hu=w[j]+ceildiv(U_num*dh,U_den);}
      if(j){u64 dv=ceildiv((g[j]-g[j-1])*(gg+glast),2*GRID);v=d[j-1]+dv;vv=w[j-1]+ceildiv(V_num*dv,V_den);}
      if(i||j){d[j]=std::max(h,v);w[j]=std::max(hu,vv);}
      fprev[j]=f;glast=gg;
    }
  }
  return {d[N],w[N]};
}
static int passed=0, tested=0, maxdepth=0; static i128 minmargin=(i128)1<<120;
static bool check(u64 A0,u64 A1,u64 den,int depth){
  ++tested;auto [p0,pw]=path_upper(A1,den); i128 phi=entropy_lower(A0,den),target=K_num*phi/K_den;
  i128 bw=(i128)pw*(L/Q)+((i128)B_num*L+B_den-1)/B_den;
  i128 b0=((i128)U_num*p0*(L/Q)+U_den-1)/U_den-(i128)B_num*(A0-den)*L/(B_den*den);
  i128 m=target-std::max(bw,b0);
  if(m>=0){++passed;maxdepth=std::max(maxdepth,depth);minmargin=std::min(minmargin,m);return true;}
  if(depth==11){fprintf(stderr,"FAIL [%llu/%llu,%llu/%llu] margin %.12g\n",(unsigned long long)A0,(unsigned long long)den,(unsigned long long)A1,(unsigned long long)den,(double)m/L);return false;}
  return check(2*A0,A0+A1,2*den,depth+1)&&check(A0+A1,2*A1,2*den,depth+1);
}
int main(){
  g.push_back(0);for(int k=0;k<SHELL;k++){u64 hi=GRID-(GRID>>(k+1)),lo=GRID-(GRID>>k);assert((hi-lo)%SUB==0);for(int j=1;j<=SUB;j++)g.push_back(lo+(hi-lo)*j/SUB);}
  u64 lo=GRID-(GRID>>SHELL);assert((GRID-lo)%SUB==0);for(int j=1;j<=SUB;j++)g.push_back(lo+(GRID-lo)*j/SUB);
  assert(g.size()==N+1&&g.back()==GRID);for(int i=1;i<=N;i++)assert(g[i]>g[i-1]);
  for(int k=0;k<9;k++){if(!check(1ull<<k,1ull<<(k+1),1,0))return 1;printf("shell %d passed; cumulative leaves %d tests %d\n",k,passed,tested);fflush(stdout);}
  // Tail: (K_num/K_den - V) Phi(1,512) >= (U-V)(1+c).
  i128 phi=entropy_lower(512,1);
  assert((i128)(K_num*V_den-K_den*V_num)*phi*D_den*C_den >= (i128)K_den*V_den*D_num*(C_den+C_num)*L);
  // Phi(1,R) <= R/64 at R>=512, using ln2<7/10, log513<10ln2, derivative <=1/R.
  // (U - 2Kbound)*R/64 <= (U-V)c*(R-1) for R>=512.
  assert((i128)(U_num*K_den-K_num*U_den)*512*B_den <= (i128)U_den*K_den*64*B_num*511);
  printf("PASS %d leaves, %d DP calls, grid %d, max depth %d, min margin scaled 2^60 = %lld\n",passed,tested,N,maxdepth,(long long)minmargin);
}
