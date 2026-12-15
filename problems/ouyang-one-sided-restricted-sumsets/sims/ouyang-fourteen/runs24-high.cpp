// Exact modular run-support enumeration for B, n=15, p>=103.
#include <bits/stdc++.h>
using namespace std;
using Mask=__uint128_t;
constexpr int N=15,P=257;
Mask support[N+1][N+1][P];
int p,rcap,wtarget,k,L[N],starts[N],b[N],inv[P];
uint64_t nodes[N+1],tries[N+1],leaves,exactMax,nonrect,partitions;
int cls(int d){d%=p;if(d<0)d+=p;return min(d,p-d);}
int pc(Mask z){return __builtin_popcountll(uint64_t(z))+__builtin_popcountll(uint64_t(z>>64));}
void prep(){assert(p<257);for(int d=1;d<p;d++)for(int x=1;x<p;x++)if(d*x%p==1){inv[d]=x;break;}for(int l=1;l<=N;l++)for(int m=1;m<=N;m++)for(int d=l+1;d<=p-m-1;d++){Mask z=0;for(int u=d-l+1;u<=d+m-1;u++)z|=Mask(1)<<(cls(u)-1);support[l][m][d]=z;}}
// Span <=26 is tested in every direction having at least two pairs.
bool rectifies(int *cnt){int z[N];for(int d=1;d<=p/2;d++)if(cnt[d]>=2){for(int i=0;i<N;i++)z[i]=b[i]*inv[d]%p;sort(z,z+N);if(z[N-1]-z[0]<=26)return true;for(int i=1;i<N;i++)if(z[i]-z[i-1]>=p-26)return true;}return false;}
#include "gapfilter24.hpp"
uint64_t gapSurv=0;
void leaf(Mask mask){leaves++;int nb=0;for(int i=0;i<k;i++)for(int j=0;j<L[i];j++)b[nb++]=(starts[i]+j)%p;assert(nb==N);int cnt[P]={},mx=0;for(int i=0;i<N;i++)for(int j=0;j<i;j++){int d=cls(b[i]-b[j]);assert(d);mx=max(mx,++cnt[d]);if(mx>wtarget)return;}assert(cnt[1]==wtarget&&mx==wtarget);int r=0;for(int d=1;d<=p/2;d++)r+=cnt[d]>0;assert(r==pc(mask));exactMax++;if(rectifies(cnt))return;nonrect++;int live=gapfilter(cnt,3);if(live){gapSurv++;cout<<"NONRECT "<<p<<' '<<wtarget<<' '<<r;for(int i=0;i<N;i++)cout<<' '<<b[i];cout<<'\n'<<flush;}}
void dfs(int i,Mask mask){nodes[i]++;if(i==k){leaf(mask);return;}int a=(L[i]==L[i-1]?starts[i-1]+1:L[0]+1),end=p-L[i]-1;for(int s=a;s<=end;s++){tries[i]++;Mask z=mask;bool ok=true;for(int j=0;j<i;j++){int d=s-starts[j];if(d<0)d+=p;Mask add=support[L[j]][L[i]][d];if(!add){ok=false;break;}z|=add;if(pc(z)>rcap){ok=false;break;}}if(!ok)continue;starts[i]=s;dfs(i+1,z);}}
void part(int i,int rem,int last){if(i==k){if(rem)return;partitions++;uint64_t old=leaves,nr=nonrect;starts[0]=0;dfs(1,(Mask(1)<<(L[0]-1))-1);cerr<<"PART "<<p<<' '<<wtarget<<' '<<partitions<<" lengths";for(int j=0;j<k;j++)cerr<<' '<<L[j];cerr<<" leaves="<<leaves-old<<" nonrect="<<nonrect-nr<<" total="<<leaves<<'\n';return;}int t=k-i;for(int l=min(last,rem-t+1);l>=(rem+t-1)/t;l--){L[i]=l;part(i+1,rem-l,l);}}
int main(int argc,char**argv){assert(argc>=4);p=atoi(argv[1]);wtarget=atoi(argv[2]);rcap=atoi(argv[3]);k=N-wtarget;assert(p>=103&&p<=251&&wtarget<=14&&((rcap==20&&wtarget>=6)||(rcap==21&&wtarget>=12)));for(int q=2;q*q<=p;q++)assert(p%q);prep();part(0,N,N);assert((rcap!=20||nonrect==0)&&gapSurv==0);cout<<"DONE "<<p<<' '<<wtarget<<' '<<rcap<<" parts="<<partitions<<" leaves="<<leaves<<" exactMax="<<exactMax<<" nonrect="<<nonrect<<" gapSurv="<<gapSurv<<'\n';for(int i=1;i<=k;i++)cout<<"depth "<<i<<" nodes="<<nodes[i]<<" tries="<<tries[i]<<'\n';}
