// Residual d=6, three strict children with distinct singleton parents.
// Exact minimization of weighted closed-family scores on at most seven labels.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using W=__uint128_t;
int pc(int x){return __builtin_popcount((unsigned)x);}
int sb(W x){assert(x);uint64_t lo=x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(x>>64));}
W bit(int x){return W(1)<<x;}
struct Minimum{
 int co[128]{};vector<int> neg;int best;uint64_t nodes=0;
 void go(size_t i,W F,int score,int rem){
  ++nodes;if(score+rem>=best)return;
  if(i==neg.size()){assert(rem==0);best=score;return;}
  int x=neg[i],c=co[x];
  if(F&bit(x)){go(i+1,F,score,rem);return;}
  W add=bit(x);for(W m=F;m;m&=m-1)add|=bit(x&sb(m));add&=~F;
  int change=0,del=0;for(W m=add;m;m&=m-1){int y=sb(m);change+=co[y];if(co[y]<0)del+=co[y];}
  go(i+1,F|add,score+change,rem-del);go(i+1,F,score,rem-c);
 }
 int solve(W M,W allowed){
  assert((M&~allowed)==0);int score=0,rem=0;
  for(W m=M;m;m&=m-1)score+=co[sb(m)];
  for(W m=allowed&~M;m;m&=m-1)if(co[sb(m)]<0)neg.push_back(sb(m));
  reverse(neg.begin(),neg.end());for(int x:neg)rem+=co[x];
  best=score;go(0,M,score,rem);return best;
 }
};
// cross=true: four roots and three children; sum of three scores on two-child sections.
// cross=false: three roots and three children; score excluding a specified parent.
int run(int pm,bool cross,int excluded,uint64_t &nodes){
 int nr=cross?4:3,N=nr+3,r[3]={-1,-1,-1},n=0;
 for(int j=0;j<3;j++)if(pm>>j&1)r[j]=n++;
 W M=1,A=0;for(int i=0;i<nr;i++)M|=bit(1<<i);
 for(int j=0;j<3;j++)if(r[j]>=0)M|=bit((1<<r[j])|(1<<(nr+j)));
 Minimum v;
 for(int x=0;x<(1<<N);x++){
  bool ok=!cross||(x>>nr)!=7;
  for(int j=0;j<3;j++)if(x>>(nr+j)&1&&(r[j]<0||!(x>>r[j]&1)))ok=false;
  if(!ok)continue;A|=bit(x);
  if(cross){for(int k=0;k<3;k++)if(!(x>>(nr+k)&1)){
   int mask=((1<<N)-1)^(1<<(nr+k));if(r[k]>=0)mask^=1<<r[k];
   v.co[x]+=pc(mask)-2*pc(mask&x);
  }}else{int mask=(1<<N)-1;if(r[excluded]>=0)mask^=1<<r[excluded];v.co[x]=pc(mask)-2*pc(mask&x);}
 }
 int z=v.solve(M,A);nodes+=v.nodes;return z;
}
int main(){uint64_t nodes=0;int cross_expected[8]={60,47,47,31,47,31,31,0};
 for(int pm=0;pm<8;pm++){int z=run(pm,true,0,nodes);assert(z==cross_expected[pm]);cout<<"cross pm="<<pm<<" min="<<z<<"\n";}
 int m=1000000;for(int pm=0;pm<8;pm++)for(int e=0;e<3;e++){int z=run(pm,false,e,nodes);assert(z>=0);m=min(m,z);}
 cout<<"three-child states=24 min="<<m<<" total nodes="<<nodes<<" PASS\n";
}
