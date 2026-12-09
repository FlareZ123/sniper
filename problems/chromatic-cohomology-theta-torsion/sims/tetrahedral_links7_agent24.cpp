// Exact corroboration of the three small closed triangle link types.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <utility>
#include <vector>
using namespace std;
int n,m,tri[40],ed[40][3],deg[64],vd[10];
vector<int> chosen;
map<pair<int,int>,long long> counts;
set<vector<int>> known[8];
void add_type(int k,vector<int> F){
 vector<int> p(k); iota(p.begin(),p.end(),0);
 do{
  vector<int> G;
  for(int t:F){int u=0;for(int i=0;i<k;i++)if(t>>i&1)u|=1<<p[i];G.push_back(u);}
  sort(G.begin(),G.end());known[k].insert(G);
 }while(next_permutation(p.begin(),p.end()));
}
int mask(initializer_list<int> L){int z=0;for(int x:L)z|=1<<x;return z;}
void dfs(int i,int rem){
 if(rem==0){
  for(int j=0;j<n;j++)if(vd[j]<3)return;
  for(int j=0;j<n*n;j++)if(deg[j]==1)return;
  vector<int> S=chosen;sort(S.begin(),S.end());
  assert(known[n].count(S));
  counts[{n,(int)S.size()}]++;
  return;
 }
 if(m-i<rem)return;
 for(int j=i;j<=m-rem;j++){
  int t=tri[j];for(int k=0;k<3;k++)deg[ed[j][k]]++;
  for(int k=0;k<n;k++)if(t>>k&1)vd[k]++;
  chosen.push_back(t);dfs(j+1,rem-1);chosen.pop_back();
  for(int k=0;k<3;k++)deg[ed[j][k]]--;
  for(int k=0;k<n;k++)if(t>>k&1)vd[k]--;
 }
}
int main(){
 add_type(4,{mask({0,1,2}),mask({0,1,3}),mask({0,2,3}),mask({1,2,3})});
 vector<int> B={mask({0,1,3}),mask({0,2,3}),mask({1,2,3}),mask({0,1,4}),mask({0,2,4}),mask({1,2,4})};
 add_type(5,B);B.push_back(mask({0,1,2}));add_type(5,B);
 for(n=4;n<=7;n++){
  m=0;
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){
   tri[m]=mask({a,b,c});ed[m][0]=a*n+b;ed[m][1]=a*n+c;ed[m][2]=b*n+c;m++;
  }
  for(int f=n;f<=7;f++)dfs(0,f);
 }
 assert(counts.size()==3);
 assert((counts[{4,4}]==1));assert((counts[{5,6}]==10));assert((counts[{5,7}]==10));
 for(auto [k,v]:counts)cout<<k.first<<" vertices, "<<k.second<<" triangles: "<<v<<" labeled supports\n";
 cout<<"PASS closed link classification\n";
}
