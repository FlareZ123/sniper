// Exact row-transfer exhaustive maximum-set census for p=5,11,17.
// Independent corroboration of the geometric rigidity theorem.
#include <algorithm>
#include <cassert>
#include <bit>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <utility>
using namespace std;
int p,limit,goal,N,first;
vector<int>M,sz,rows;
vector<vector<int>> E,dp;
long long total=0,bad=0;
void check(){
 total++;
 vector<pair<int,int>> A;
 for(int y=0;y<p;y++)for(int x=0;x<p;x++)if(M[rows[y]]>>x&1)A.emplace_back(x,y);
 assert((int)A.size()==goal);
 vector<char>D(p*p);
 for(auto a:A)for(auto b:A)D[((a.second-b.second+p)%p)*p+(a.first-b.first+p)%p]=1;
 vector<int> roots={1,p-1,p,(p-1)*p,1+(p-1)*p,p-1+p};
 for(int x:roots)assert(!D[x]);
 if(count(D.begin(),D.end(),0)!=6)bad++;
}
void dfs(int y,int last,int s){
 if(y==p){if(s==goal)check();return;}
 for(int n:E[last])if(s+sz[n]+dp[p-y-1][n]>=goal){
  rows.push_back(n);dfs(y+1,n,s+sz[n]);rows.pop_back();
 }
}
int main(int argc,char**argv){
 assert(argc==2);p=atoi(argv[1]);assert(p==5||p==11||p==17);
 goal=(p*p-p+1)/3;limit=(1<<p)-1;
 for(int m=0;m<=limit;m++)if(!(m&((m<<1&limit)|(m>>(p-1))))){M.push_back(m);sz.push_back(popcount((unsigned)m));}
 N=M.size();E.resize(N);
 for(int i=0;i<N;i++){
  int forbidden=M[i]|(M[i]>>1)|((M[i]&1)<<(p-1));
  for(int j=0;j<N;j++)if(!(forbidden&M[j]))E[i].push_back(j);
 }
 long long all=0,allbad=0;
 // Rotate row zero horizontally; every omitted orbit member has the same counts.
 for(first=0;first<N;first++){
  int a=M[first],b=a,least=a,orb=0;
  do{b=(b<<1&limit)|(b>>(p-1));least=min(least,b);orb++;}while(b!=a);
  if(least!=a)continue;
  dp.assign(p,vector<int>(N,-10000));
  for(int i=0;i<N;i++)if(binary_search(E[i].begin(),E[i].end(),first))dp[0][i]=0;
  for(int l=1;l<p;l++)for(int i=0;i<N;i++)for(int j:E[i])dp[l][i]=max(dp[l][i],sz[j]+dp[l-1][j]);
  int best=sz[first]+dp[p-1][first];assert(best<=goal);
  if(best!=goal)continue;
  total=bad=0;rows={first};dfs(1,first,sz[first]);all+=total*orb;allbad+=bad*orb;
 }
 cout<<"p="<<p<<" alpha="<<goal<<" maximum sets="<<all<<" extra-difference failures="<<allbad<<endl;
 assert(all==(long long)p*p&&allbad==0);
}
