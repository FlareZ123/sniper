// Exact degree-five signed projection census for mass-seven lines.
#include <algorithm>
#include <array>
#include <map>
#include <vector>
#include <cstdio>
#include <cassert>
using namespace std;
constexpr int p=17,D=5,L=7,U=6;
int mod(int x){x%=p;return x<0?x+p:x;}
int inv[p],C[p-D-1][D+1],V[D+1],r[p];long long nodes=0,valid=0;map<vector<int>,long long> hist;long long negct[L+1]={};
void rec(int i,int pos,int neg){
 if(i==D+1){nodes++;int pp=pos,nn=neg;for(int j=0;j<p-D-1;j++){int s=0;for(int k=0;k<D+1;k++)s+=C[j][k]*V[k];int a=mod(s);if(a>=p-L)a-=p;if(a>U)return;r[D+1+j]=a;pp+=max(a,0);nn+=max(-a,0);if(pp>p+L||nn>L)return;}
 if(pp-nn!=p)return;valid++;negct[nn]++;vector<int> h;for(int j=0;j<D+1;j++)r[j]=V[j];for(int j=0;j<p;j++)h.push_back(r[j]);sort(h.begin(),h.end());hist[h]++;return;}
 for(int a=-L+neg;a<=U&&pos+max(a,0)<=p+L;a++){V[i]=a;rec(i+1,pos+max(a,0),neg+max(-a,0));}
}
int main(){for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;for(int t=D+1;t<p;t++)for(int i=0;i<D+1;i++){int q=1;for(int j=0;j<D+1;j++)if(j!=i)q=mod(q*(t-j)*inv[mod(i-j)]);C[t-D-1][i]=q;}
 for(int a=-L;a<=-1;a++){V[0]=a;rec(1,0,-a);}
 printf("nodes %lld valid %lld profiles %zu\n",nodes,valid,hist.size());for(int i=1;i<=L;i++)printf("neg%d %lld\n",i,negct[i]);assert(nodes==505932&&valid==0&&hist.empty());}
