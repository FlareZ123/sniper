// Exact integer interval cover for the two-opposite-orientation half-area theorem.
// All endpoints are dyadic; all pruning comparisons use integer arithmetic.
// See im-results/opposite-both-orientations-agent102.md for the analytic reduction.
// No floating-point arithmetic, external solver, or heuristic proof comparison.
#include <array>
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
using namespace std;
using Z=__int128_t;
constexpr long long M=1024;
constexpr Z S=Z(1)<<40; // fixed-point scale for rational interval bounds
struct Box {array<long long,4> lo,hi;};
long long nodes=0,local=0,strict=0,infeasible=0;
int maxdepth=0;
// J(a,b)=a+b-ab/(a+b) in real coordinates. Monotone increasing.
Z Jlower(long long a,long long b){
  Z l=Z(a)+b;
  if(l==0)return 0;
  return S*(l*l-Z(a)*b)/(M*l); // exact floor
}
// R(b,c)=bc(2-b-c)/(1-bc), with R(1,1)=1. Monotone increasing.
Z Rupper(long long b,long long c){
  Z p=Z(b)*c;
  if(p==Z(M)*M)return S;
  Z num=S*p*(2*M-b-c),den=M*(Z(M)*M-p);
  return (num+den-1)/den; // exact ceil, nonnegative
}
bool localbox(const Box& b,int i,int j,int k,int l){
  return 20*b.lo[i]>=11*M&&20*b.lo[j]>=11*M
      &&20*b.hi[i]<=13*M&&20*b.hi[j]<=13*M
      &&10*(b.hi[k]+b.hi[l])<=M;
}
Z cube(Z x){return x*x*x;}
bool dfs(Box b,int depth){
  ++nodes;maxdepth=max(maxdepth,depth);
  if(nodes>5000000){fprintf(stderr,"node cap exceeded\n");return false;}
  if(localbox(b,0,1,2,3)||localbox(b,2,3,0,1)){++local;return true;}
  // Upper enclosure for 2B = 1-J(a,b)-J(c,d)+R(b,c).
  Z T=S-Jlower(b.lo[0],b.lo[1])-Jlower(b.lo[2],b.lo[3])
       +Rupper(b.hi[1],b.hi[2]);
  if(T<0){++infeasible;return true;}
  Z Q=Z(b.hi[0])*b.hi[1]+Z(b.hi[2])*b.hi[3];
  Z gap=3*Z(M)*M-5*Q; // 3/5-Q_upper = gap/(5*M^2)
  Z C=cube(Z(b.hi[0])+b.hi[1])+cube(Z(b.hi[2])+b.hi[3]);
  // (3/5-Q_upper)^2 > (2/3)*B_upper*(L_upper^3+M_upper^3).
  // Cross multiplication of strictly positive denominators, no rounding.
  if(gap>0&&3*S*gap*gap>25*Z(M)*T*C){++strict;return true;}
  int j=0;
  for(int i=1;i<4;i++)if(b.hi[i]-b.lo[i]>b.hi[j]-b.lo[j])j=i;
  if(b.hi[j]-b.lo[j]<=1){
    fprintf(stderr,"unproved box at depth %d:",depth);
    for(int i=0;i<4;i++)fprintf(stderr," [%lld,%lld]",b.lo[i],b.hi[i]);
    fprintf(stderr," / %lld\n",M);return false;
  }
  long long mid=(b.hi[j]+b.lo[j])/2;
  Box left=b,right=b;left.hi[j]=mid;right.lo[j]=mid;
  return dfs(left,depth+1)&&dfs(right,depth+1);
}
int main(){
  Box root;root.lo.fill(0);root.hi.fill(M);
  // All integer intermediates are bounded in magnitude by 2^100,
  // well within signed 128-bit range (see accompanying proof).
  if(!dfs(root,0))return 1;
  if(nodes!=2*(local+strict+infeasible)-1)return 2;
  printf("exact integer cover: nodes=%lld strict=%lld infeasible=%lld local=%lld maxdepth=%d\n",
    nodes,strict,infeasible,local,maxdepth);
  puts("PASS two-opposite-orientation half-area certificate");
  return 0;
}
