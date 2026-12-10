#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int MAXD=429;using Row=bitset<MAXD>;
int N,K,D;int ad[14],ix[1<<14];Row bas[MAXD];pair<int,int> ed[7];int rankr,leaves;
void coeff(Row&r,int d,int m){if(d==K){int i=ix[m];if(i>=0)r.flip(i);return;}coeff(r,d+1,m|(1<<ed[d].first));coeff(r,d+1,m|(1<<ed[d].second));}
void insert(Row r){for(int i=0;i<D;i++)if(r[i]){if(!bas[i][i]){bas[i]=r;rankr++;return;}r^=bas[i];}}
bool red(Row r){for(int i=0;i<D;i++)if(r[i]){if(!bas[i][i])return false;r^=bas[i];}return true;}
void dfs(int rem,int d){if(rankr==D)return;if(!rem){leaves++;Row r;coeff(r,0,0);insert(r);return;}int a=__builtin_ctz(rem),rr=rem^(1<<a),nbr=rr&ad[a];while(nbr&&rankr<D){int b=__builtin_ctz(nbr);nbr&=nbr-1;ed[d]={a,b};dfs(rr^(1<<b),d+1);}}
void add(int a,int b){ad[a]|=1<<b;ad[b]|=1<<a;}
void init(int stubs){N=10+stubs;K=N/2;D=0;fill(ix,ix+(1<<N),-1);for(int m=0;m<(1<<N);m++)if(__builtin_popcount(m)==K){int bal=0;bool ok=true;for(int i=0;i<N;i++){bal+=m>>i&1?1:-1;if(bal<0){ok=false;break;}}if(ok)ix[m]=D++;}}
void graph(int stubs,const vector<int>&prof){fill(ad,ad+N,0);for(int a=0;a<10;a++)for(int b=a+1;b<10;b++){int i=a/2,j=b/2;int s=(i==1&&j==2)||(i==2&&j==3)||(i==3&&j==4);if(i==j||((a+b)&1)==s)add(a,b);}for(int j=0;j<stubs;j++)for(int i=0;i<5;i++)add(10+j,2*i+((prof[j]>>i)&1));}
Row target(int typ,int orient=0){ed[0]={0,3};ed[1]={2,7};ed[2]={6,1};if(typ==0){ed[3]={4,5};ed[4]={8,10};ed[5]={9,11};}if(typ==1){ed[3]={8,9};ed[4]={4,10};ed[5]={5,11};}if(typ==2){ed[3]={4,10};ed[4]={8+orient,11};ed[5]={5,9-orient};}if(typ==3){ed[3]={4,10};ed[4]={5,11};ed[5]={8,12};ed[6]={9,13};}int used=0;for(int e=0;e<K;e++){auto [a,b]=ed[e];assert(a>=0&&a<N&&b>=0&&b<N&&a!=b);assert(!(used&(1<<a))&&!(used&(1<<b)));used|=(1<<a)|(1<<b);}assert(used==(1<<N)-1);Row r;coeff(r,0,0);return r;}
int main(int argc,char**argv){int typ=argc>1?atoi(argv[1]):0;if(typ<0||typ>3)return 2;int stubs=typ==3?4:2;init(stubs);assert(D==(stubs==2?132:429));int cases=0,passed=0,fails=0,full=0;long long rows=0;int t0=argc>2?atoi(argv[2]):0,t1=argc>3?atoi(argv[3]):(1<<(stubs*4));if(t0<0||t0>=t1||t1>(1<<(stubs*4)))return 2;int orients=typ==2?2:1;for(int ori=0;ori<orients;ori++)for(int code=t0;code<t1;code++){vector<int> prof(stubs);int m=code;for(int j=0;j<stubs;j++){int fix=(typ==0?4:typ==1?2:typ==2?(j==0?2:4):j<2?2:4);int bit=typ==2?(j==0?0:ori):j%2;int z=0;for(int i=0;i<5;i++)if(i==fix)z|=bit<<i;else{z|=(m&1)<<i;m>>=1;}prof[j]=z;}graph(stubs,prof);for(int i=0;i<D;i++)bas[i].reset();rankr=leaves=0;dfs((1<<N)-1,0);cases++;rows+=leaves;if(rankr==D)full++;if(red(target(typ,ori)))passed++;else{fails++;if(fails<=10){cout<<"FAIL typ "<<typ<<" ori "<<ori<<" code "<<code<<" rank "<<rankr<<" profiles";for(int p:prof)cout<<" "<<p;cout<<"\n";}}}cout<<"typ "<<typ<<" cases "<<cases<<" passed "<<passed<<" full "<<full<<" rows "<<rows<<"\n";return fails?1:0;}
