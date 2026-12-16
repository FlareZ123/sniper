// degree-six signed profiles mass17, negative mass<=6, max7
#include <algorithm>
#include <array>
#include <map>
#include <vector>
#include <cstdio>
using namespace std;
int mod(int x){x%=17;return x<0?x+17:x;}
int inv[17],C[10][7],V[7],r[17];long long nodes=0,valid=0;map<vector<int>,long long> hist;long long negct[7]={};
void rec(int i,int pos,int neg){
 if(i==7){nodes++;int pp=pos,nn=neg;for(int j=0;j<10;j++){int s=0;for(int k=0;k<7;k++)s+=C[j][k]*V[k];int a=mod(s);if(a>=11)a-=17;if(a>7)return;r[7+j]=a;pp+=max(a,0);nn+=max(-a,0);if(pp>23||nn>6)return;}
 if(pp-nn!=17)return;valid++;negct[nn]++;vector<int> h;for(int j=0;j<7;j++)r[j]=V[j];for(int j=0;j<17;j++)h.push_back(r[j]);sort(h.begin(),h.end());if(!hist.count(h)){printf("new profile neg%d:",nn);for(int a:h)printf(" %d",a);printf(" example:");for(int a:r)printf(" %d",a);puts("");fflush(stdout);}hist[h]++;return;}
 for(int a=-6+neg;a<=7&&pos+max(a,0)<=23;a++){V[i]=a;rec(i+1,pos+max(a,0),neg+max(-a,0));}
}
int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int t=7;t<17;t++)for(int i=0;i<7;i++){int q=1;for(int j=0;j<7;j++)if(j!=i)q=mod(q*(t-j)*inv[mod(i-j)]);C[t-7][i]=q;}
 for(int a=-6;a<=-1;a++){V[0]=a;rec(1,0,-a);}
 printf("nodes %lld valid %lld profiles %zu\n",nodes,valid,hist.size());for(int i=1;i<=6;i++)printf("neg%d %lld\n",i,negct[i]);for(auto [h,c]:hist){int sq=0;for(int a:h){printf(" %d",a);sq+=a*a;}printf(" : %lld sq %d\n",c,sq);} }
