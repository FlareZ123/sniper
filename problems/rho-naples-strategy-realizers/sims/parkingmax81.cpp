#include <cstdio>
#include <cstdint>
#include <vector>
#include <algorithm>
using namespace std;
int n,N, maxT; long long cnt; int a[20], best[20]; vector<int> C[20]; int choose1[1<<16][16],choose2[1<<16][16];
void rec(int i){if(i==n-1){int T=0;for(int z:C[i]) T+=z; if(T>maxT){maxT=T;copy(a,a+i,best);}cnt++;return;}
for(int p=0;p<n;p++){a[i]=p;fill(C[i+1].begin(),C[i+1].end(),0);for(int H=1;H<N;H++) if(C[i][H]){C[i+1][choose1[H][p]]+=C[i][H];if(choose2[H][p]>=0) C[i+1][choose2[H][p]]+=C[i][H];}rec(i+1);}}
int main(int argc,char**argv){n=atoi(argv[1]);N=1<<n; for(int H=1;H<N;H++) for(int p=0;p<n;p++){int lo=H&((1<<p)-1), hi=H&~((1<<p)-1);choose2[H][p]=-1;if(H&(1<<p)) choose1[H][p]=H^(1<<p);else if(!lo)choose1[H][p]=H^(hi&-hi);else if(!hi)choose1[H][p]=H^(1<<(31-__builtin_clz(lo)));else {choose1[H][p]=H^(hi&-hi);choose2[H][p]=H^(1<<(31-__builtin_clz(lo)));}}for(int i=0;i<n;i++)C[i].resize(N);C[0][N-1]=1;rec(0);printf("n=%d max=%d count=%lld best=",n,maxT,cnt);for(int i=0;i<n-1;i++)printf(" %d",best[i]+1);puts("");}
