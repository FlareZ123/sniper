// Exhaustive binary gap-free shifted quotients of degree <= 210.
// Shift m>=max(D), support D subset {1,...,m}; deg=m*|D|.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using Mask=__uint128_t;
using Coef=int64_t;
constexpr int MAXM=105,MAXK=14,MAXDEG=210;
struct Counts{uint64_t leaves=0,covered=0,poly=0,gapfree=0,negative=0;};
array<Counts,MAXK+1> counts{};
array<Mask,MAXM+2> divN{},divD{},rev{},possible{};
array<int,MAXK> ds{};
int m, degreeBound, best=MAXDEG+1;
int pop(Mask x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
Mask bit(int i){return Mask(1)<<(i-1);}
void check(Mask D,int k){
 auto &C=counts[k];C.covered++;
 // Cyclotomic multiplicities; d>m cannot divide any denominator, d=1 cancels.
 for(int d=2;d<=m;d++)if(pop(D&divN[d])<pop(D&divD[d]))return;
 C.poly++;
 int lim=m+ds[k-1];array<bool,2*MAXM+1> reach{};reach[0]=true;
 for(int j=0;j<k;j++)for(int h=ds[j];h<=lim;h++)reach[h]=reach[h]||reach[h-ds[j]];
 for(int j=0;j<k;j++)if(!reach[m+ds[j]])return;
 C.gapfree++;
 // Exact truncated formal power series. Reciprocity checks the other half.
 const int deg=m*k,L=deg/2;
 array<Coef,MAXDEG/2+1> a{};a[0]=1;
 for(int j=0;j<k;j++)for(int h=ds[j];h<=L;h++)a[h]+=a[h-ds[j]];
 for(int j=0;j<k;j++)for(int h=L;h>=m+ds[j];h--)a[h]-=a[h-m-ds[j]];
 for(int h=0;h<=L;h++)if(a[h]<0){
  ++C.negative;best=min(best,deg);
  cout<<"NEG degree="<<deg<<" m="<<m<<" D=";
  for(int j=0;j<k;j++)cout<<(j?",":"")<<ds[j];
  cout<<" q^"<<h<<'='<<a[h]<<'\n';break;
 }
}
void dfs(int lo,int depth,Mask D,Mask covered,int k){
 if(depth==k){counts[k].leaves++;if(!(D&~covered))check(D,k);return;}
 if(m-lo+1<k-depth)return;
 // Every denominator i requires at least one selected numerator divisible by i.
 // Already uncovered i cannot be rescued if no possible future numerator covers i.
 if(D&~(covered|possible[lo]))return;
 for(int i=lo;i<=m-(k-depth)+1;i++){
  ds[depth]=i;dfs(i+1,depth+1,D|bit(i),covered|rev[i],k);
 }
}
int main(int argc,char**argv){
 degreeBound=argc>1?atoi(argv[1]):MAXDEG;assert(1<=degreeBound&&degreeBound<=MAXDEG);
 // Absolute coefficients are bounded by 2^k times p(floor(deg/2));
 // each denominator is distinct, so each denominator coefficient <= ordinary partition count.
 array<uint64_t,MAXDEG/2+1> p{};p[0]=1;
 for(int i=1;i<=MAXDEG/2;i++)for(int h=i;h<=MAXDEG/2;h++)p[h]+=p[h-i];
 assert(p[MAXDEG/2]<=uint64_t(numeric_limits<Coef>::max())/(uint64_t(1)<<MAXK));
 cout<<"p(105)="<<p[MAXDEG/2]<<"; coefficient bound="<<(p[MAXDEG/2]<<MAXK)<<'\n';
 // k=0 trivial; k=1 polynomial iff i divides m, then geometric series >=0.
 for(m=2;m<=degreeBound/2;m++){
  divD.fill(0);divN.fill(0);rev.fill(0);possible.fill(0);
  for(int d=1;d<=m;d++)for(int i=1;i<=m;i++){
   if(i%d==0)divD[d]|=bit(i);
   if((m+i)%d==0){divN[d]|=bit(i);rev[i]|=bit(d);}
  }
  for(int i=m;i>=1;i--)possible[i]=possible[i+1]|rev[i];
  for(int k=2;k<=min({MAXK,m,degreeBound/m});k++)dfs(1,0,0,0,k);
 }
 cout<<"degree bound="<<degreeBound<<"\nk leaves covered polynomial gapfree negative\n";
 for(int k=2;k<=MAXK;k++){auto C=counts[k];cout<<k<<' '<<C.leaves<<' '<<C.covered<<' '<<C.poly<<' '<<C.gapfree<<' '<<C.negative<<'\n';}
 cout<<"best degree="<<(best<=degreeBound?best:0)<<'\n';
}
