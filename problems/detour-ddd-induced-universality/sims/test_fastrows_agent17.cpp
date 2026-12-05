#include "fastrows.hpp"
#include <iostream>
#include <random>
#include <functional>
using namespace std;
using R=array<int,3>;using E=pair<int,int>;
int main(){mt19937 rng(17011);uint64_t count=0;
 for(int n=6;n<=13;n++)for(int z=0;z<200;z++){
  vector<int>s={0,n/3,2*n/3};vector<E>e;vector<vector<int>> adj(n,vector<int>(n));
  auto add=[&](int a,int b){adj[a][b]=adj[b][a]=1;};for(int i=0;i<n;i++)add(i,(i+1)%n);for(int i=0;i<3;i++)for(int j=0;j<i;j++)add(s[i],s[j]);
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(!adj[a][b]&&rng()%100<15){e.emplace_back(a,b);add(a,b);}
  vector<R>r;assert(a17::rows<3>(n,s,e,r,nullptr,nullptr,false));
  for(int w=0;w<n;w++)if(find(s.begin(),s.end(),w)==s.end()){
    R want;want.fill(n);vector<int8_t> dp((1<<n)*n,-1);dp[(1<<w)*n+w]=0;
    for(int mask=1;mask<(1<<n);mask++)if(mask>>w&1)for(int u=0;u<n;u++)if(dp[mask*n+u]>=0){int l=dp[mask*n+u];auto it=find(s.begin(),s.end(),u);if(it!=s.end())want[it-s.begin()]=min(want[it-s.begin()],n-1-l);for(int v=0;v<n;v++)if(!(mask>>v&1)&&adj[u][v])dp[(mask|(1<<v))*n+v]=max(int(dp[(mask|(1<<v))*n+v]),l+1);}
    if(want!=r[w]){cerr<<"mismatch n="<<n<<" z="<<z<<" w="<<w<<endl;return 1;}count++;
  }
 }
 cout<<"PASS "<<count<<" exact original-vertex rows across 1600 graphs\n";
}
