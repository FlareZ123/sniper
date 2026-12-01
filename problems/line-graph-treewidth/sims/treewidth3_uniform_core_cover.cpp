#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;
constexpr I M=I(1)<<30,CAP=13*M+M/40000;
using P=array<I,3>; using Triangle=array<P,3>; using Cell=array<Triangle,4>;
struct Split {int a,b,mask;};
vector<Split> splits[128]; int leafmask[8];
I mx[4][8],cost[4096];int coststamp[4096],stamp=0;
int memo[128],memostamp[128];
long long cells=0,passed=0;int deepest=0;
int crossmask(int a,int b,int c){int k=0,mask=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){int x=1<<i,y=1<<(4+j);if(!((a&x)&&(a&y))&&!((b&x)&&(b&y))&&!((c&x)&&(c&y)))mask|=1<<k;k++;}return mask;}
I val(int b){if(coststamp[b]!=stamp){coststamp[b]=stamp;cost[b]=mx[0][b&7]+mx[1][(b>>3)&7]+mx[2][(b>>6)&7]+mx[3][(b>>9)&7];}return cost[b];}
bool feasible(int s){
 if(memostamp[s]==stamp)return memo[s];memostamp[s]=stamp;
 if(!(s&(s-1)))return memo[s]=(val(leafmask[__builtin_ctz((unsigned)s)])<=CAP);
 for(auto x:splits[s])if(val(x.mask)<=CAP&&feasible(x.a)&&feasible(x.b))return memo[s]=1;
 return memo[s]=0;
}
bool cover(const Cell &c,int depth){
 ++cells;deepest=max(deepest,depth);if(cells>100000000||depth>200)return false;
 for(int r=0;r<4;r++){
  for(auto p:c[r]){assert(p[0]+p[1]+p[2]==6*M);for(I x:p)assert(x>=0&&x<=3*M);}
  for(int b=0;b<8;b++){mx[r][b]=0;for(auto p:c[r]){I v=0;for(int j=0;j<3;j++)if(b>>j&1)v+=p[j];mx[r][b]=max(mx[r][b],v);}}
 }
 ++stamp;if(val(leafmask[7])<=CAP&&feasible(127)){++passed;return true;}
 int r0=-1,i0=-1,j0=-1;I diam=-1;for(int r=0;r<4;r++)for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){
  I d=0;for(int k=0;k<3;k++)d+=llabs(c[r][i][k]-c[r][j][k]);if(d>diam){diam=d;r0=r;i0=i;j0=j;}}
 if(diam<=0)return false;P mid;for(int k=0;k<3;k++){I x=c[r0][i0][k]+c[r0][j0][k];if(x%2)return false;mid[k]=x/2;}
 Cell a=c,b=c;a[r0][i0]=mid;b[r0][j0]=mid;return cover(a,depth+1)&&cover(b,depth+1);
}
int main(){
 int n=0;for(int i=0;i<8;i++){leafmask[i]=crossmask(1<<i,255^(1<<i),0);assert(__builtin_popcount((unsigned)leafmask[i])==3);}
 for(int s=1;s<128;s++)if(s&(s-1))for(int a=(s-1)&s;a;a=(a-1)&s){int b=s^a;if(a>b)continue;int m=crossmask(a,b,255^s);if(__builtin_popcount((unsigned)m)<=6){splits[s].push_back({a,b,m});++n;}}
 Cell c;for(auto &t:c)t={P{0,3*M,3*M},P{3*M,0,3*M},P{3*M,3*M,0}};
 bool ok=cover(c,0);cout<<"unweighted_limit=6 threshold=520001/40000 splits="<<n<<" ok="<<ok<<" cells="<<cells<<" leaves="<<passed<<" depth="<<deepest<<endl;
 if(!ok||n!=112||cells!=1631455||passed!=815728||deepest!=142)return 1;
 static_assert(40000>19683,"rational separation");
 return 0;
}
