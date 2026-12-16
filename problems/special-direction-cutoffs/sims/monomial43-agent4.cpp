// Exhaustive projective direction scan for monomial-profile endpoint sets.
#include <array>
#include <vector>
#include <cstdio>
#include <cstdint>
#include <cassert>
#include <algorithm>
using namespace std;
constexpr int P=43,K=9,INF=P;
using A=array<int,K>;
int cls[P], inv[P], prod[P][P];
vector<int> reps;
// Histogram code (base 10 digits) is unique because there are nine entries.
int pow10[7]={1,10,100,1000,10000,100000,1000000};
// Eligible histogram masks indexed by their decimal code. Bit n represents n.
uint32_t eligible[10000000];
uint64_t dirs=0,cases=0,hits=0;
void check(const A &D){
 ++dirs;
 A w{}; w[0]=P-1; // a_inf=-L
 for(int i=1;i<K;i++){
  int x=1;for(int j=1;j<K;j++)if(i!=j)x=prod[x][(D[i]-D[j]+P)%P];
  w[i]=inv[x];
 }
 for(int l:reps){
  ++cases; int h=0;A a;
  for(int i=0;i<K;i++){a[i]=prod[l][w[i]];h+=pow10[cls[a[i]]];}
  uint32_t mask=eligible[h];if(mask){++hits;printf("HIT %u",mask);for(int d:D)printf(" %d",d);for(int b:a)printf(" %d",b);printf("\n");}
 }
}
void rec(A&D,int i,int next){
 if(i==K){check(D);return;}
 for(int t=next;t<P-(K-1-i);t++){D[i]=t;rec(D,i+1,t+1);}
}
int main(){
 fill(cls,cls+P,-1);
 for(int a=1;a<P;a++)for(int b=1;b<P;b++){prod[a][b]=a*b%P;if(prod[a][b]==1)inv[a]=b;}
 for(int a=1;a<P;a++)if(cls[a]<0){int k=reps.size();reps.push_back(a);for(int x=1;x<P;x++){int y=a;for(int j=0;j<7;j++)y=prod[y][x];assert(cls[y]==-1||cls[y]==k);cls[y]=k;}}
 assert(reps.size()==7);
 int h;uint32_t mask;while(scanf("%d %u",&h,&mask)==2){assert(0<h&&h<10000000&&eligible[h]==0&&mask);eligible[h]=mask;}
 A D{P,0,1};rec(D,3,2);
 assert(dirs==4496388&&cases==7*dirs);printf("TOTAL %llu %llu %llu\n",(unsigned long long)dirs,(unsigned long long)cases,(unsigned long long)hits);
}
