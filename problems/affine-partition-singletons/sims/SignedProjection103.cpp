// Exhaustive degree-seven F17 signed projection profiles, mass 17, negative mass at most four, maximum entry eight.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <vector>
using namespace std;
constexpr int p=17;int mod(int x){x%=17;return x<0?x+17:x;}
int inv[17];int C[9][8],V[8],r[17];long long nodes=0,valid=0;map<vector<int>,long long> hist;long long negct[5]={};
void rec(int i,int pos,int neg){
 if(i==8){nodes++;int pp=pos,nn=neg;for(int j=0;j<9;j++){int s=0;for(int k=0;k<8;k++)s+=C[j][k]*V[k];int a=mod(s);if(a>=13)a-=17;if(a>8)return;r[8+j]=a;pp+=max(a,0);nn+=max(-a,0);if(pp>21||nn>4)return;}
 if(pp-nn!=17)return;valid++;negct[nn]++;vector<int> h;for(int j=0;j<8;j++)r[j]=V[j];for(int j=0;j<17;j++)h.push_back(r[j]);sort(h.begin(),h.end());if(!hist.count(h)){printf("new profile neg%d:",nn);for(int a:h)printf(" %d",a);printf(" example:");for(int a:r)printf(" %d",a);puts("");fflush(stdout);}hist[h]++;return;}
 for(int a=-4+neg;a<=8&&pos+max(a,0)<=21;a++){V[i]=a;rec(i+1,pos+max(a,0),neg+max(-a,0));}
}
int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int t=8;t<17;t++)for(int i=0;i<8;i++){int q=1;for(int j=0;j<8;j++)if(j!=i)q=mod(q*(t-j)*inv[mod(i-j)]);C[t-8][i]=q;}
 for(int a=-4;a<=-1;a++){V[0]=a;rec(1,0,-a);}
 printf("nodes %lld valid %lld profiles %zu\n",nodes,valid,hist.size());for(int i=1;i<=4;i++)printf("neg%d %lld\n",i,negct[i]);for(auto [h,c]:hist){for(int a:h)printf(" %d",a);printf(" : %lld\n",c);} }
