// Exact p=17 top-band decision via complete cyclic row transfer.
#include <algorithm>
#include <bit>
#include <cassert>
#include <iostream>
#include <vector>
#include <utility>
using namespace std;
constexpr int p=17,goal=90,limit=(1<<p)-1;
int N,first,maxrow;
vector<int>M,sz,rows;
vector<vector<int>> E,dp;
long long total=0,all=0;
void check(){
 total++;
 vector<pair<int,int>> A;
 for(int y=0;y<p;y++)for(int x=0;x<p;x++)if(M[rows[y]]>>x&1)A.emplace_back(x,y);
 assert((int)A.size()==goal);
 vector<char>D(p*p);
 for(auto a:A)for(auto b:A)D[((a.second-b.second+p)%p)*p+(a.first-b.first+p)%p]=1;
 vector<int> missing;
 for(int i=1;i<p*p;i++)if(!D[i])missing.push_back(i);
 for(int v:missing){
  bool maximal=true;
  for(int w:missing){int z=(v%p+w%p)%p+p*((v/p+w/p)%p);if(!D[z]){maximal=false;break;}}
  assert(!maximal);
 }
}
void dfs(int y,int last,int s){
 if(y==p){if(s==goal)check();return;}
 for(int n:E[last])if(sz[n]<=maxrow&&s+sz[n]<=goal&&s+sz[n]+dp[p-y-1][n]>=goal){
  rows.push_back(n);dfs(y+1,n,s+sz[n]);rows.pop_back();
 }
}
int main(){
 for(int m=0;m<=limit;m++)if(!(m&((m<<1&limit)|(m>>(p-1))))){M.push_back(m);sz.push_back(popcount((unsigned)m));}
 N=M.size();E.resize(N);
 for(int i=0;i<N;i++){
  int forbidden=M[i]|(M[i]>>1)|((M[i]&1)<<(p-1));
  int allowed=limit^forbidden;
  for(int t=allowed;;t=(t-1)&allowed){
   if(!(t&((t<<1&limit)|(t>>(p-1))))){int j=lower_bound(M.begin(),M.end(),t)-M.begin();E[i].push_back(j);}
   if(!t)break;
  }
  sort(E[i].begin(),E[i].end());
 }
 long long reps=0;
 for(first=0;first<N;first++){
  maxrow=sz[first];if(p*maxrow<goal)continue;
  int a=M[first],b=a,least=a;
  do{b=(b<<1&limit)|(b>>(p-1));least=min(least,b);}while(b!=a);
  if(least!=a)continue;
  dp.assign(p,vector<int>(N,-10000));
  for(int i=0;i<N;i++)if(sz[i]<=maxrow&&binary_search(E[i].begin(),E[i].end(),first))dp[0][i]=0;
  for(int l=1;l<p;l++)for(int i=0;i<N;i++)if(sz[i]<=maxrow)for(int j:E[i])if(sz[j]<=maxrow)dp[l][i]=max(dp[l][i],sz[j]+dp[l-1][j]);
  if(sz[first]+dp[p-1][first]<goal)continue;
  total=0;rows={first};dfs(1,first,sz[first]);all+=total;if(total)reps++;
 }
 cout<<"EXHAUSTED p="<<p<<" k="<<goal<<" canonical first rows="<<reps<<" sets="<<all<<endl;
 assert(reps==5&&all==1753);
}
