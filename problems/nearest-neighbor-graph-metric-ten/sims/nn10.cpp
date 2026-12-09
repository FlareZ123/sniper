#include <algorithm>
#include <array>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <map>
using namespace std;
using U=uint64_t;
constexpr int N=10,F=(1<<N)-1;
int a[N],d[N][N],layer[N][N],far[N][N],twin[N],D;
void distances(){D=0;memset(layer,0,sizeof(layer));memset(far,0,sizeof(far));
 for(int v=0;v<N;++v){int seen=1<<v,fr=seen,ell=0;layer[v][0]=seen;d[v][v]=0;while(seen!=F){int next=0;for(int w=fr;w;w&=w-1)next|=a[__builtin_ctz(w)];fr=next&~seen;if(!fr)abort();++ell;far[ell][v]=F^seen;layer[v][ell]=fr;for(int w=fr;w;w&=w-1)d[v][__builtin_ctz(w)]=ell;seen|=fr;}D=max(D,ell);}
 for(int v=0;v<N;++v){twin[v]=0;for(int w=0;w<N;++w)if(v!=w&&((a[v]^a[w])&~((1<<v)|(1<<w)))==0)twin[v]|=1<<w;}}
int clique_best;const int* adj;
void clique(int avail,int size){clique_best=max(clique_best,size);while(avail&&size+__builtin_popcount((unsigned)avail)>clique_best){int v=__builtin_ctz(avail);avail&=avail-1;clique(avail&adj[v],size+1);}}
pair<int,int> bounds(){int upper=N,lower=N;for(int k=2;k<=D;++k){clique_best=0;adj=far[k];clique(F,0);upper+=clique_best;if(clique_best>=2)lower=max(lower,k*clique_best);}return {upper,lower};}
unsigned char memo[N][1<<N];int root;
int worst(int v,int S){if(!S)return d[v][root];auto &r=memo[v][S];if(r)return r;int k=1,W=0;while(!(W=layer[v][k]&S))++k;int done=0,best=0;while(W){int w=__builtin_ctz(W);W&=W-1;if(twin[w]&done)continue;done|=1<<w;best=max(best,k+worst(w,S^(1<<w)));}return r=best;}
int nn(){int ans=0,done=0;for(root=0;root<N;++root){if(twin[root]&done)continue;done|=1<<root;memset(memo,0,sizeof(memo));ans=max(ans,worst(root,F^(1<<root)));}return ans;}
int tour(){int dp[1<<N]={};dp[1]=1;for(int s=1;s<=F;s+=2){int ends=dp[s];while(ends){int v=__builtin_ctz(ends);ends&=ends-1;for(int w=a[v]&~s;w;w&=w-1){int j=__builtin_ctz(w);dp[s|1<<j]|=1<<j;}}}if(dp[F]&a[0])return N;
 unsigned char dist[N*(1<<N)]={};int q[N*(1<<N)],lo=0,hi=0;q[hi++]=1;dist[1]=1;while(lo<hi){int t=q[lo++],v=t>>N,s=t&F;if(v==0&&s==F)return dist[t]-1;for(int w=a[v];w;w&=w-1){int j=__builtin_ctz(w),k=(j<<N)|(s|1<<j);if(!dist[k]){dist[k]=dist[t]+1;q[hi++]=k;}}}return -1;}
int main(int argc,char**argv){int num=atoi(argv[1]),den=atoi(argv[2]),bestN=num,bestD=den;U m;long long count=0,p1=0,p2=0,full=0;while(cin>>m){++count;fill(a,a+N,0);for(int j=1;j<N;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}distances();auto [up,low]=bounds();if(up*bestD<bestN*low){++p1;continue;}int W=nn();if(W*bestD<bestN*low){++p2;continue;}int T=tour();++full;if(W*bestD>=bestN*T){bestN=W;bestD=T;cout<<m<<' '<<W<<' '<<T<<'\n';cout.flush();}}
 cerr<<"count "<<count<<" packing-pruned "<<p1<<" NN-pruned "<<p2<<" exact-tour "<<full<<" best "<<bestN<<'/'<<bestD<<'\n';}
