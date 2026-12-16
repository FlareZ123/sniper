#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int U=8191,N=13,D=360360;
vector<int> nb[U+1];
int C[16],mark[U+1],stamp=0,depth_limit=7;
long long counts[17];int best[17][17],wit[17][17][16];
int choose(int n,int k){int c=1;for(int i=1;i<=k;i++)c=c*(n-i+1)/i;return c;}
int pop(int x){return __builtin_popcount((unsigned)x);}
int cost(int m){
 ++stamp; int s=0;
 for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(!(C[i]&C[j])){
 int f=U^(C[i]|C[j]);for(int t=f;;t=(t-1)&f){int z=C[i]|t;if(mark[z]!=stamp){mark[z]=stamp;int a=z;for(int l=0;l<m;l++)if((C[l]&z)==C[l])a&=C[l];int r=pop(z);assert(D%(r*choose(N,r))==0);s+=pop(a)*(D/(r*choose(N,r)));}if(!t)break;}}
 return s;
}
int cover(int m){int adj[16]={};for(int i=0;i<m;i++)for(int j=0;j<i;j++)if(!(C[i]&C[j])){adj[i]|=1<<j;adj[j]|=1<<i;}int maxis=0;for(int mask=1;mask<(1<<m);mask++){int p=pop(mask);if(p<=maxis)continue;int z=mask;bool ok=true;while(z){int i=__builtin_ctz((unsigned)z);z&=z-1;if(adj[i]&z){ok=false;break;}}if(ok)maxis=p;}return m-maxis;}
void rec(int m){
 if(m>=4){counts[m]++;int t=cover(m),v=cost(m);if(v<best[m][t]){best[m][t]=v;copy(C,C+m,wit[m][t]);}}
 if(m==depth_limit)return;
 int sig[13]={};for(int j=0;j<13;j++)for(int i=0;i<m;i++)if(C[i]>>j&1)sig[j]|=1<<i;
 int prev[13];for(int j=0;j<13;j++){prev[j]=-1;for(int k=j-1;k>=0;k--)if(sig[k]==sig[j]){prev[j]=k;break;}}
 int cand[16*56],n=0;
 for(int i=(m<4?m-1:0);i<m;i++)for(int x:nb[C[i]]){
 bool ok=true;for(int j=0;j<m;j++)if(C[j]==x){ok=false;break;}if(!ok)continue;
 for(int j=0;j<13;j++)if((x>>j&1)&&prev[j]>=0&&!(x>>prev[j]&1)){ok=false;break;}if(ok)cand[n++]=x;}
 sort(cand,cand+n);n=unique(cand,cand+n)-cand;
 for(int j=0;j<n;j++){C[m]=cand[j];rec(m+1);}
}
int main(int argc,char**argv){if(argc>1)depth_limit=stoi(argv[1]);assert(depth_limit>=4&&depth_limit<=8);vector<int> V;for(int x=0;x<=U;x++)if(pop(x)==5)V.push_back(x);for(int x:V)for(int y:V)if(!(x&y))nb[x].push_back(y);for(auto &row:best)fill(row,row+17,INT32_MAX);C[0]=31;C[1]=992;rec(2);for(int m=4;m<=depth_limit;m++){cout<<m<<" "<<counts[m]<<"\n";for(int t=1;t<=m;t++)if(best[m][t]!=INT32_MAX){cout<<t<<" "<<best[m][t]<<"/"<<D<<" witness";for(int i=0;i<m;i++)cout<<" "<<wit[m][t][i];cout<<"\n";}}}
