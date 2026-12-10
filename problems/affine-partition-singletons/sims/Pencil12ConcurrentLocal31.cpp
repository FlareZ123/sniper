// Exact normalized local unit-wing census for 12 concurrent rich lines.
#include <array>
#include <vector>
#include <iostream>
#include <map>
#include <cassert>
using namespace std;
constexpr int p=17;int pw[17][50],co[11];long long nodes=0,leaves=0;map<int,long long> hist,coverhist;
int eval(int x,int K){int y=0;for(int i=K;i>=1;i--)y=(y*x+co[i])%p;return y*x%p;}
void check(int K){leaves++;int y[17];for(int t=1;t<p;t++)y[t]=eval(t,K);
 for(int j=3;j<=4;j++)for(int a=0;a+j<=4;a++){int s=0;for(int t=1;t<p;t++)s+=pw[t][(16-(11+a)%16)%16]*pw[y[t]][j];if(s%p)return;}
 // j=2 descending constraints are exhaustive because no exponent 11,12,13 +16 can occur.
 hist[K]++;
 // A cover of 5 missing intercepts by >=7 slope directions must have a 5-set intersection.
 unsigned masks[17]={};for(int b=0;b<17;b++)for(int t=1;t<17;t++)masks[b]|=1u<<((y[t]-b*pw[t][15]%17+17)%17);
 // enumerate seven-element slope subsets, branch-and-bound on intersection popcount
 auto rec=[&](auto&&self,int at,int left,unsigned z)->bool{if(__builtin_popcount(z)<5)return false;if(!left)return true;for(int b=at;b<=17-left;b++)if(self(self,b+1,left-1,z&masks[b]))return true;return false;};
 if(!rec(rec,0,7,(1u<<17)-1))return;
 coverhist[K]++;cout<<K;for(int i=1;i<=K;i++)cout<<' '<<co[i];cout<<'\n';
}
void rec(int K,int i){nodes++;if(i==0){check(K);return;}int e=K+i;if(e>=11&&e<=13){int s=0;for(int a=i+1;a<=K;a++){int b=e-a;if(b>i&&b<=K)s=(s+co[a]*co[b])%p;}co[i]=(17-9*s%17)%17;rec(K,i-1);}else for(co[i]=0;co[i]<17;co[i]++)rec(K,i-1);co[i]=0;}
int main(){for(int t=0;t<p;t++){pw[t][0]=1;for(int i=1;i<50;i++)pw[t][i]=pw[t][i-1]*t%p;}for(int K=1;K<=10;K++){if(2*K>=11&&2*K<=13)continue;co[K]=1;rec(K,K-1);co[K]=0;}assert(nodes==100007153&&leaves==25734601);assert((hist==map<int,long long>{{1,1},{2,17},{3,17},{5,65},{7,33},{8,65},{9,800},{10,7585}}));assert((coverhist==map<int,long long>{{3,9},{5,24},{7,13},{8,65},{9,268},{10,2448}}));cerr<<"nodes "<<nodes<<" leaves "<<leaves<<" hist";for(auto [k,v]:hist)cerr<<' '<<k<<':'<<v;cerr<<" cover hist";for(auto [k,v]:coverhist)cerr<<' '<<k<<':'<<v;cerr<<endl;}
