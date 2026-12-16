#include <array>
#include <iostream>
#include <algorithm>
#include <cstdint>
using namespace std;
constexpr int P=11,H=10,N=22,ALL=(1<<P)-1;array<int,P> m{};long long profiles=0,zerosum=0,nonzeroq=0,survivors=0;int A,B;
uint16_t rot(uint16_t x,int t){return ((x<<t)|(x>>(P-t)))&ALL;}
void test(int xsum,int qsum){++profiles;if(xsum%P)return;++zerosum;int Q=qsum%P;if(!Q)return;++nonzeroq;uint16_t dp[P+1][P]{};dp[0][0]=1;int n=0;for(int x=0;x<P;x++)for(int j=0;j<m[x];j++){++n;for(int k=min(P,n);k>=1;k--)for(int s=0;s<P;s++)dp[k][(s+x)%P]|=rot(dp[k-1][s],x*x%P);}
 if(dp[P][0]!=(1<<(Q*6%P)))return;++survivors;for(int x:m)cout<<x<<",";cout<<"\n";}
void rec(int x,int left,int xs,int qs){if(x==P){if(!left)test(xs,qs);return;}for(int c=max(0,left-(P-x-1)*B);c<=min(B,left);c++){m[x]=c;rec(x+1,left-c,xs+x*c,qs+x*x*c);}}
int main(){for(A=1;A<=H;A++)for(B=1;B<=A;B++){m[0]=A;m[1]=B;rec(2,N-A-B,B,B);}cerr<<"profiles "<<profiles<<" sum0 "<<zerosum<<" nonzeroq "<<nonzeroq<<" survivors "<<survivors<<"\n";}
