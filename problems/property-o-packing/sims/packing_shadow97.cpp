// Exact four-rank projection energies for a distinct-support 5-uniform packing.
// All energies are multiplied by 10!.  No floating point arithmetic is used.
#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using P4=array<int,4>; using P5=array<int,5>;
vector<P4> perms;
vector<P5> words;
long long fac[11]; int G[120][120], maps[48][24];
int binom(int n,int k){return int(fac[n]/fac[k]/fac[n-k]);}
struct Gap{vector<int> shared; vector<int> gaps;};
Gap gaps(const P5& w,int mask){Gap g;g.gaps.push_back(0);for(int x:w){if(x<4&&(mask&(1<<x))){g.shared.push_back(x);g.gaps.push_back(0);}else ++g.gaps.back();}return g;}
void gram(){
 fac[0]=1;for(int i=1;i<=10;i++)fac[i]=fac[i-1]*i;
 P4 p={0,1,2,3};do{perms.push_back(p);for(int r=0;r<5;r++){P5 w;int j=0;for(int i=0;i<5;i++)w[i]=i==r?4:p[j++];words.push_back(w);}}while(next_permutation(p.begin(),p.end()));
 assert(perms.size()==24&&words.size()==120);
 Gap gg[120][16];for(int i=0;i<120;i++)for(int s=0;s<16;s++)gg[i][s]=gaps(words[i],s);
 for(int i=0;i<120;i++)for(int j=0;j<=i;j++){
  long long v=0;for(int s=0;s<16;s++){
   auto& a=gg[i][s];auto& b=gg[j][s];if(a.shared!=b.shared)continue;
   int t=(int)a.shared.size();long long z=fac[10]/fac[10-t];
   for(int l=0;l<=t;l++)z*=binom(a.gaps[l]+b.gaps[l],a.gaps[l]);
   v+=(t%2==0?z:-z);
  }G[i][j]=G[j][i]=int(v);
 }
 for(int h=0;h<24;h++)for(int rev=0;rev<2;rev++)for(int i=0;i<24;i++){
  P4 q;for(int j=0;j<4;j++)q[j]=perms[h][perms[i][rev?3-j:j]];
  maps[2*h+rev][i]=int(lower_bound(perms.begin(),perms.end(),q)-perms.begin());
 }
 // Verify the exact invariance used in reducing permutation sets.
 for(int h=0;h<48;h++)for(int i=0;i<120;i++)for(int j=0;j<120;j++){
  int x=5*maps[h][i/5]+(h%2?4-i%5:i%5),y=5*maps[h][j/5]+(h%2?4-j%5:j%5);
  assert(G[x][y]==G[i][j]);
 }
}
int sel[24], pg[24], best[25], witness[25][25];
unsigned long long sets[25]={}, assignments[25]={};
int r;
void gapsSearch(int j,int val){
 if(j==r){++assignments[r];if(val<best[r]){best[r]=val;copy(sel,sel+r,witness[r]);}return;}
 for(int a=0;a<5;a++){
  int x=5*pg[j]+a,d=G[x][x];for(int i=0;i<j;i++)d+=2*G[x][sel[i]];
  sel[j]=x;gapsSearch(j+1,val+d);
 }
}
bool canonical(unsigned mask){
 // The bitset of a sorted subset has a canonical smallest integer under
 // the 48 permutations induced by relabeling and reversing all four orders.
 // Enumerating every subset and keeping only its minimum is exhaustive.
 for(int h=0;h<48;h++){
  unsigned m=0;for(int j=0;j<r;j++)m|=1u<<maps[h][pg[j]];
  if(m<mask)return false;
 }
 return true;
}
void setsSearch(int j,int start,unsigned mask){
 if(j==r){if(canonical(mask)){++sets[r];gapsSearch(0,0);}return;}
 for(int i=start;i<=24-r+j;i++){pg[j]=i;setsSearch(j+1,i+1,mask|(1u<<i));}
}
int main(int argc,char**argv){
 gram();int limit=argc>1?atoi(argv[1]):8;assert(limit>=1&&limit<=9);
 printf("scale=%lld, diagonal=%d,%d,%d,%d,%d\n",fac[10],G[0][0],G[1][1],G[2][2],G[3][3],G[4][4]);
 for(r=1;r<=limit;r++){
  best[r]=INT_MAX;setsSearch(0,0,0);
  printf("r=%d canonical_sets=%llu assignments=%llu min=%d witness:",r,sets[r],assignments[r],best[r]);
  for(int j=0;j<r;j++)printf(" %d",witness[r][j]);puts("");fflush(stdout);
  if(r<=8)assert(2*best[r]>=423*(9-r));
 }
 return 0;
}
