#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
using namespace std;
int F(int k,int e){if(!k)return 1;int l=1;while(l<k&&(l+1)*l/2<=e)++l;int a=e-l*(l-1)/2;return (1<<l)+(1<<a)-1+k-l;}
int mx(int q,int r,int d,int M){if(d==r){int n=q,best=0;if(M<=n*(n+1)/2)best=F(n,n*(n+1)/2-M);for(int k=1;k<n;k++){int s=n-k,B=k*(k+1)/2+s*(k+1)+s*s;for(int a=0;a<k;a++)if(2*n-a<=M&&M<=B-(s+1)*a){int e=min((k-1)*(k-2)/2,B-M-(s+1)*a);best=max(best,F(k-1,e)+F(a,min(e,a*(a-1)/2)));}}return best;}int best=0;for(int k=0;k<=d;k++){int B=(d-k)*r+k*(k+1)/2;if(2*d-k<=M&&M<=B)best=max(best,F(k,min(k*(k-1)/2,B-M)));}return best;}
int mn(int q,int r,int d,int M){if(d<r)return 1<<max(0,2*d-M);int x=M-d;if(!x)return 1<<d;if(x==1)return 3*(1<<(d-2));return 1<<max(1,d-x+1);}
int main(){uint64_t total=0;for(int q=1;q<=4;q++)for(int r=q;r<=5;r++){
 int n=q*r;int lo[6][26],hi[6][26]{};for(auto&row:lo)fill(begin(row),end(row),1000000000);for(uint64_t a=0;a<(1ull<<n);a++){
  int rows[5]{};for(int i=0;i<q;i++)rows[i]=(a>>(i*r))&((1<<r)-1);int N[32]{},best=-1,T=0;
  for(int S=0;S<(1<<q);S++){if(S){int b=__builtin_ctz(S);N[S]=N[S&(S-1)]|rows[b];}int sz=__builtin_popcount(S)+r-__builtin_popcount(N[S]);if(sz>best){best=sz;T=1;}else if(sz==best)++T;}
  int d=q+r-best,M=__builtin_popcountll(a);lo[d][M]=min(lo[d][M],T);hi[d][M]=max(hi[d][M],T);++total;
 }
 for(int d=0;d<=q;d++)for(int M=d;M<=d*r;M++)if(lo[d][M]!=mn(q,r,d,M)||hi[d][M]!=mx(q,r,d,M)){printf("FAIL q=%d r=%d d=%d M=%d actual %d %d pred %d %d\n",q,r,d,M,lo[d][M],hi[d][M],mn(q,r,d,M),mx(q,r,d,M));return 1;}
 printf("q=%d r=%d graphs=%llu PASS\n",q,r,(unsigned long long)(1ull<<n));
 }printf("TOTAL %llu PASS\n",(unsigned long long)total);}
