#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using Key=uint64_t;
constexpr int K=4,B=10;
constexpr Key MASK=(1ULL<<B)-1;
vector<int> unpack(Key q){vector<int>a;while(q){a.push_back(q&MASK);q>>=B;}return a;}
Key ins(Key q,int v){auto a=unpack(q);if(find(a.begin(),a.end(),v)!=a.end())return 0;assert(a.size()<K);a.push_back(v);sort(a.begin(),a.end());Key r=0;for(auto it=a.rbegin();it!=a.rend();++it)r=(r<<B)|*it;return r;}
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):123; if(N<1||N>=1024)return 2;
 long long covered=0,polynomial=0,gapfree=0,negative=0;
 vector<vector<int>> divs(N+1);for(int d=2;d<=N;d++)for(int x=d;x<=N;x+=d)divs[x].push_back(d);
 for(int m=1;m<=N;m++){
  vector<vector<int>> E(m+1),R(m+1);
  for(int i=1;i<=m;i++)for(int n=((m/i)+1)*i;n<=2*m;n+=i){int j=n-m;E[i].push_back(j);R[j].push_back(i);}
  vector<unordered_set<Key>> sets(K+1),cyc(K+1);vector<bool> vis(m+1);
  function<void(int,int,Key,int)> dfs=[&](int s,int x,Key q,int k){for(int y:E[x])if(y==s)cyc[k].insert(q);else if(k<K&&y>s&&!vis[y]){vis[y]=true;dfs(s,y,ins(q,y),k+1);vis[y]=false;}};
  for(int s=1;s<=m;s++){vis[s]=true;dfs(s,s,s,1);vis[s]=false;}
  for(int k=1;k<=K;k++)for(Key q:cyc[k])sets[k].insert(q);
  for(int k=1;k<K;k++)for(Key q:sets[k]){
   auto w=unpack(q);
   for(int v:w)for(int j:R[v]){Key r=ins(q,j);if(r)sets[k+1].insert(r);}
   for(int l=1;k+l<=K;l++)for(Key c:cyc[l]){Key r=q;for(int v:unpack(c)){r=ins(r,v);if(!r)break;}if(r)sets[k+l].insert(r);}
  }
  for(Key q:sets[K]){
   auto w=unpack(q);int g=m;for(int i:w)g=gcd(g,i);if(g!=1)continue;++covered;
   bool ok=true;
   for(int a:w){for(int d:divs[a]){int e=0;for(int i:w)e+=((m+i)%d==0)-(i%d==0);if(e<0){ok=false;break;}}if(!ok)break;}
   if(!ok)continue;++polynomial;
   vector<long long> dp(2*m+1);dp[0]=1;
   for(int wj:w)for(int t=wj;t<=2*m;t++)dp[t]+=dp[t-wj];
   for(int wj:w)if(dp[m+wj]==0)ok=false;
   if(!ok)continue;++gapfree;
   for(int wj:w)for(int t=2*m;t>=m+wj;t--)dp[t]-=dp[t-m-wj];
   if(*min_element(dp.begin(),dp.end())<0){++negative;cout<<"NEG "<<m<<" W=";for(int x:w)cout<<x<<",";cout<<" coefficients:";for(int t=0;t<=2*m;t++)if(dp[t]<0)cout<<" "<<t<<":"<<dp[t];cout<<"\n";}
  }
 }
 cout<<"TOTAL "<<covered<<","<<polynomial<<","<<gapfree<<","<<negative<<"\n";
}
