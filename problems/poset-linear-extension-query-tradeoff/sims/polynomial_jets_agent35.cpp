#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;vector<int>E,W;int pc(int x){return __builtin_popcount(x);}int pos[8],sgn[8];array<int,40> best;array<long long,40> ties;long long configs=0;int K[9][9][40];
void test(int k){++configs;int hist[9][9]{};for(int ei=0;ei<(int)E.size();++ei){int p=0,m=0;for(int j=0;j<8;++j)if(E[ei]>>j&1){if(sgn[j])p|=1<<pos[j];else m|=1<<pos[j];}if(p&m)continue;int n=pc(p|m),v=0;int s=-1;for(int i=0;i<k;++i)if((p|m)>>i&1){int z=(p>>i)&1;if(s!=-1&&s!=z)++v;s=z;}hist[n][v]+=W[ei];}
 for(int d=1;d<40;++d){int cost=0;for(int n=1;n<=8;++n)for(int v=0;v<n;++v)cost+=hist[n][v]*K[n][v][d];if(cost<best[d]){best[d]=cost;ties[d]=0;if(cost<19*d){cout<<"DEFICIT d="<<d<<" cost="<<cost<<" config=";for(int j=0;j<8;++j)cout<<pos[j]<<":"<<sgn[j]<<",";cout<<endl;}}if(cost==best[d])++ties[d];}}
// Groups ordered by evaluation node; canonicalize labels within A and B by group then sign.
void rec(int a,int b,int k){if(a==3&&b==5){test(k);return;}for(int na=0;na<=3-a;++na)for(int nb=0;nb<=5-b;++nb){if(!na&&!nb)continue;for(int pa=0;pa<=na;++pa)for(int pb=0;pb<=nb;++pb){if(k==0&&pa+pb<1)continue; // global reversal can place a plus in first group
 for(int j=0;j<na;++j){pos[a+j]=k;sgn[a+j]=j<pa;}
 for(int j=0;j<nb;++j){pos[3+b+j]=k;sgn[3+b+j]=j<pb;}
 rec(a+na,b+nb,k+1);
 }}}
int main(){for(int s=0;s<256;++s){int a=pc(s&7),b=pc(s&248);int w=(a==0&&b==3)?4:(a==1&&b==2)||(a==3&&b==1)?3:0;if(w){E.push_back(s);W.push_back(w);}}for(int n=1;n<=8;++n)for(int v=0;v<n;++v)for(int d=1;d<40;++d){int k=0;while(n*k+(k%2?n-1-v:v)<d)++k;K[n][v][d]=k;}best.fill(100000);rec(0,0,0);cout<<"configs "<<configs<<"\n";for(int d=1;d<40;++d)cout<<"d="<<d<<" cost="<<best[d]<<" target="<<19*d<<" ties="<<ties[d]<<"\n";}
