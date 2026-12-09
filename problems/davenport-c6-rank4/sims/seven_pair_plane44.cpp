#include <algorithm>
#include <array>
#include <vector>
#include <cstdio>
#include <cstdint>
#include <map>
using namespace std;
using U=uint32_t;
const U full=(1u<<25)-1;
int add[25][25], line[25];
int v[8];
long long cnt[9][3]={}, prof[9][5]={};
map<vector<int>,long long> types[9]; long long missing[9][2][26]={};
U sh(U m,int a){U t=0;while(m){int i=__builtin_ctz(m);m&=m-1;t|=1u<<add[i][a];}return t;}
void go(int n,int start,U s){
 bool sat=false;int mult[25]={},lm[6]={};for(int i=0;i<n;++i){++mult[v[i]];++lm[line[v[i]]];if(mult[v[i]]==4)sat=true;}
 int maxl=0;for(int z:lm)maxl=max(maxl,z);
 if(n>=2){int rk=1;for(int i=1;i<n;i++)if(line[v[i]]!=line[v[0]])rk=2;if(rk==2){cnt[n][sat]++;prof[n][maxl]++;missing[n][sat][25-__builtin_popcount(s)]++;if(n>=6){vector<int> t;for(int z:mult)if(z)t.push_back(z);sort(t.begin(),t.end(),greater<int>());types[n][t]++;}}}
 if(n==8)return;
 for(int a=start;a<25;a++){
  if(lm[line[a]]>=2 && lm[line[a]]!=mult[a])continue;
  if(lm[line[a]]>=4)continue;
  if(sat && mult[a]==3)continue;
  U q=sh(s,a);if(q&1)continue;U t=s|q;if(t==full)continue;
  v[n]=a;go(n+1,a,t);
 }
}
int main(){for(int a=0;a<25;a++)for(int b=0;b<25;b++)add[a][b]=((a%5+b%5)%5)+5*((a/5+b/5)%5);for(int a=1;a<25;a++){if(a%5==0)line[a]=5;else{for(int j=0;j<5;j++)if((a%5*j)%5==a/5)line[a]=j;}}go(0,1,1);for(int n=2;n<=8;n++){printf("%d %lld %lld |",n,cnt[n][0],cnt[n][1]);for(int i=0;i<=4;i++)printf(" %lld",prof[n][i]);puts(""); for(int j=0;j<2;j++){printf("missing sat=%d:",j);for(int k=0;k<=25;k++)if(missing[n][j][k])printf(" %d:%lld",k,missing[n][j][k]);puts("");}for(auto &[p,c]:types[n]){for(int a:p)printf("%d",a);printf(": %lld\n",c);}}}
