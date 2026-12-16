#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
int main(int argc,char**argv){
 if(argc!=3){cerr<<"usage: indicated_residual_game EDGEFILE FIRST_SELECTED\n";return 2;}
 ifstream in(argv[1]);int n,m;in>>n>>m;if(n>32||n<1)return 2;
 vector<vector<int>> adj(n);vector<Mask>N(n);for(int v=0;v<n;v++){adj[v].push_back(v);N[v]=1u<<v;}
 for(int e=0;e<m;e++){int a,b;in>>a>>b;adj[a].push_back(b);adj[b].push_back(a);N[a]|=1u<<b;N[b]|=1u<<a;}
 int first=atoi(argv[2]);Mask full=n==32?~Mask(0):(1u<<n)-1,undom=full&~N[first];
 vector<int>active;for(int u=0;u<n;u++)if(undom>>u&1)active.push_back(u);
 int k=active.size();if(k>=31)return 2;Mask FULL=(1u<<k)-1;
 vector<Mask>hit(n);for(int x=0;x<n;x++)for(int j=0;j<k;j++)if(N[x]>>active[j]&1)hit[x]|=1u<<j;
 vector<uint8_t>dp(size_t(FULL)+1);vector<int>value(n);auto begin=chrono::steady_clock::now();
 for(Mask U=1;U<=FULL;U++){
  for(int x=0;x<n;x++)value[x]=1+dp[U&~hit[x]];
  int best=k;
  for(Mask A=U;A;A&=A-1){int u=active[__builtin_ctz(A)],worst=0;
   for(int x:adj[u])worst=max(worst,value[x]);best=min(best,worst);
  }
  dp[U]=best;
 }
 auto seconds=chrono::duration<double>(chrono::steady_clock::now()-begin).count();
 cout<<"{\"first_selected\":"<<first<<",\"active_vertices\":"<<k<<",\"states\":"<<size_t(FULL)+1<<",\"remaining_game_value\":"<<int(dp[FULL])<<",\"seconds\":"<<seconds<<"}\n";
}
