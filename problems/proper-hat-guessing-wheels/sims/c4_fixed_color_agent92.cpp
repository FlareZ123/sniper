#include <bits/stdc++.h>
using namespace std;
using A7=array<int,7>;
int rm(int r,int e){for(int k=0;k<=7;k++)if(4*r+e<=14+max(0,r-2)*k-max(0,k-(7-r+e)))return k;abort();}
vector<A7> profiles(int lim){vector<A7> P;A7 r;function<void(int,int,int)> go=[&](int i,int s,int cost){if(i==7){if(s==33&&cost<=lim)P.push_back(r);return;}int e=i>=2;int lo=i==0||i==2?e:r[i-1];for(int j=lo;j<=6+e;j++){if(s+j>33||cost+rm(j,e)>lim)continue;r[i]=j;go(i+1,s+j,cost+rm(j,e));}};go(0,0,0);return P;}
int hits[256][256],pop[256],base3[256],pw[8],mask0[6561],mask2[6561];
long long tested=0,passed=0,exact=0,states=0;int limit=13;A7 R; bool found=false;int best=100;int choice[7];
struct Opt{int b,omit,cost;};
vector<Opt> ops[7];int dp[8][15][3];int memo[8][6561];
void process(){
 tested++;int costs[256]={};for(int m:R)for(int b=0;b<256;b++)costs[b]+=hits[m][b];
 // columnwise lower bound for each omission count and indicator of omitted a.
 int mini[7][7][2];for(int d=0;d<7;d++)for(int k=0;k<7;k++)for(int e=0;e<2;e++)mini[d][k][e]=99;
 for(int d=0;d<7;d++)for(int b=0;b<256;b++)if(!(b>>d&1)){
  int omit=(255^(1<<d))^b;int k=pop[omit&127],e=omit>>7;
  mini[d][k][e]=min(mini[d][k][e],costs[b]);}
 // aggregate omission budget 14 and special budget 2.
 for(int j=0;j<=7;j++)for(int k=0;k<=14;k++)for(int e=0;e<=2;e++)dp[j][k][e]=99;
 dp[7][0][0]=0;
 for(int d=6;d>=0;d--)for(int k=0;k<=14;k++)for(int e=0;e<=2;e++)for(int t=0;t<=min(6,k);t++)for(int s=0;s<=min(1,e);s++)dp[d][k][e]=min(dp[d][k][e],mini[d][t][s]+dp[d+1][k-t][e-s]);
 if(dp[0][14][2]>limit)return;passed++;
 // Exact search of per-label omission quotas. State counts in base 3.
 for(int d=0;d<7;d++){ops[d].clear();for(int b=0;b<256;b++)if(!(b>>d&1)&&costs[b]<=limit){int omit=(255^(1<<d))^b;ops[d].push_back({b,omit,costs[b]});}sort(ops[d].begin(),ops[d].end(),[](Opt a,Opt b){return a.cost<b.cost;});}
 // sparse memo initialized once per R
 for(int j=0;j<8;j++)fill(memo[j],memo[j]+6561,-1);
 function<bool(int,int,int,int,int)> go=[&](int d,int state,int k,int e,int budget){
  if(d==7)return state==6560;
  if(k<0||e<0||dp[d][k][e]>budget)return false;
  if(memo[d][state]>=budget)return false;memo[d][state]=budget;states++;
  int forced=0; // a label still lacking two omissions when exactly two eligible positions remain, etc.
  for(int c=0;c<8;c++){int remaining=2-(state/pw[c])%3;int eligible=7-d-(c<7&&c>=d);if(remaining>eligible)return false;if(remaining==eligible&&remaining>0&&c!=d)forced|=1<<c;}
  for(auto o:ops[d]){if(o.cost>budget)break;if(o.omit&mask2[state])continue;if((o.omit&forced)!=forced)continue;int t=pop[o.omit&127],s=o.omit>>7;if(t>k||s>e||dp[d+1][k-t][e-s]>budget-o.cost)continue;choice[d]=o.b;if(go(d+1,state+base3[o.omit],k-t,e-s,budget-o.cost))return true;}
  return false;
 };
 exact++;if(go(0,0,14,2,limit)){found=true;int score=0;for(int d=0;d<7;d++)score+=costs[choice[d]];cerr<<"FOUND "<<score<<" R ";for(int x:R)cerr<<x<<" ";cerr<<" S ";for(int x:choice)cerr<<x<<" ";cerr<<"\n";}
}
int main(int argc,char**argv){limit=argc>1?atoi(argv[1]):13;int skip=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):10000;for(int a=0;a<256;a++){pop[a]=__builtin_popcount(a);for(int b=0;b<256;b++)hits[a][b]=__builtin_popcount(a&b)>=3;}pw[0]=1;for(int i=1;i<8;i++)pw[i]=3*pw[i-1];for(int a=0;a<256;a++)for(int i=0;i<8;i++)if(a>>i&1)base3[a]+=pw[i];for(int s=0;s<6561;s++)for(int i=0;i<8;i++){if((s/pw[i])%3==0)mask0[s]|=1<<i;if((s/pw[i])%3==2)mask2[s]|=1<<i;}
 auto P=profiles(limit);cerr<<"profiles "<<P.size()<<"\n";int idx=0;for(auto p:P){if(idx<skip||idx>=end){idx++;continue;}int cnt=0,occ[7]={};vector<int> options[7];for(int i=0;i<7;i++)for(int x=0;x<128;x++)if(!(x>>i&1)&&pop[x]==6-p[i]+(i>=2))options[i].push_back(x);vector<int> order{0,1,2,3,4,5,6};sort(order.begin(),order.end(),[&](int a,int b){return options[a].size()<options[b].size();});function<void(int)> go=[&](int k){if(found)return;if(k==7){cnt++;process();return;}int i=order[k];for(int x:options[i]){bool ok=true;for(int z=x;z;z&=z-1)if(occ[__builtin_ctz(z)]==2){ok=false;break;}if(!ok)continue;R[i]=((127^(1<<i))^x)|(i>=2?128:0);for(int z=x;z;z&=z-1)occ[__builtin_ctz(z)]++;go(k+1);for(int z=x;z;z&=z-1)occ[__builtin_ctz(z)]--;if(found)return;}};go(0);cerr<<idx<<" ";for(int x:p)cerr<<x;cerr<<" count "<<cnt<<" cumulative "<<tested<<" aggregate-pass "<<passed<<" exact-states "<<states<<"\n";if(found)return 10;idx++;}cerr<<"NO WITNESS tested="<<tested<<" passed="<<passed<<" states="<<states<<"\n";}
