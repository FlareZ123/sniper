// Certify the cycle-loss upper bounds in c5-loss-extraction-agent33.md.
// C++17; all calculations use integer arithmetic. No external dependencies.
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
using I=__int128_t;
using A=std::array<int,5>;
constexpr int64_t S=1000000000;
constexpr int64_t SCALE=1000000;
struct Spec { int P,D; int64_t intercept,slope; };
// p=P/D; A=intercept/SCALE, B=slope/SCALE.
constexpr Spec specs[]={{9,100,30942,20420},{6,100,13968,13140}};
int main(){for(auto spec:specs){
 int P=spec.P,D=spec.D,R=D-P; int64_t intercept=spec.intercept,slope=spec.slope;
 int N=(2*SCALE-intercept+slope-1)/slope-1;
 int64_t u[200]; if(N+1>=200)return 2;
 int64_t lo=S;for(int n=0;n<=N+1;n++){u[n]=S-lo;lo=R*lo/D;}
 // Denominator 2 D^2: h=0,1,2. For no hard witness selected,
 // twice its loss bound is min(sum adjacent products, 2 sum triple bounds).
 // The two-hard intercept is p^2; single-hard coefficients are p or p(1-p).
 uint64_t checked=0;I max_diff=0; bool first=true; int max_h=-1; A max_e{};
 for(int h=0;h<=2;h++){
  A base{1,1,1,1,1}, d{};
  int c=D*D,a=0;
  if(h==1){base[0]=0;c=R*D;d[1]=d[3]=2*P*D;}
  if(h==2){base[0]=base[2]=0;c=R*R;d[0]=d[1]=2*P*R;d[3]=4*P*R+2*P*P;a=2*P*P;}
  A e{};
  for(e[0]=0;e[0]<=N;e[0]++)for(e[1]=0;e[1]<=N-e[0];e[1]++)
  for(e[2]=0;e[2]<=N-e[0]-e[1];e[2]++)for(e[3]=0;e[3]<=N-e[0]-e[1]-e[2];e[3]++)
  for(e[4]=0;e[4]<=N-e[0]-e[1]-e[2]-e[3];e[4]++){
   int sum=0;int64_t v[5],edge[5]; I expr=I(a)*S*S; int64_t pairs=0;I triple=0;
   for(int i=0;i<5;i++){sum+=e[i];v[i]=u[base[i]+e[i]];expr+=I(d[i])*v[i]*S;}
   for(int i=0;i<5;i++){edge[i]=v[i]*v[(i+1)%5];pairs+=edge[i];triple+=I(2)*v[i]*std::min(v[(i+4)%5],v[(i+1)%5]);}
   I z=std::min(I(pairs),triple);
   for(int i=0;i<5;i++)z=std::min(z,I(2)*(edge[i]+edge[(i+2)%5]+edge[(i+4)%5]));
   expr+=I(c)*z;
   I diff=expr*SCALE-I(intercept+slope*sum)*2*D*D*S*S;
   if(diff>0){printf("FAIL p=%d/%d h=%d e=",P,D,h);for(auto x:e)printf(" %d",x);puts("");return 1;}
   if(first||diff>max_diff){first=false;max_diff=diff;max_h=h;max_e=e;}
   checked++;
  }
 }
 printf("PASS p=%d/%d A=%lld/%lld B=%lld/%lld: %llu profiles with sum <= %d; larger sums have A+B*sum >= 2.\n",P,D,(long long)intercept,(long long)SCALE,(long long)slope,(long long)SCALE,(unsigned long long)checked,N);
 printf("Tightest h=%d e=",max_h);for(auto x:max_e)printf(" %d",x);puts("");
}}
