#include <iostream>
#include <vector>
using namespace std;
// Exact enumeration of literal S4 score coordinates. Recursion tests a row
// as soon as all its nonzero coordinates are assigned.
int main(){int k;cin>>k;vector<vector<int>>A(24,vector<int>(k));vector<int>b(24),x(k),h(7),h0={1,3,5,6,5,3,1};vector<vector<int>>end(k+1);for(auto&r:A)for(int&v:r)cin>>v;for(int&v:b)cin>>v;for(int i=0;i<24;i++){int j=k;while(j>0&&!A[i][j-1])--j;end[j].push_back(i);}long long count=0;
 auto dfs=[&](auto&&self,int d)->void{int used=0;vector<int> scores;for(int i:end[d]){int f=b[i];for(int j=0;j<d;j++)f+=A[i][j]*x[j];if(f<0||f>6||h[f]>=h0[f]){for(int z:scores)--h[z];return;}++h[f];scores.push_back(f);}if(d==k){++count;for(int v:x)cout<<v<<' ';cout<<'\n';}else for(int v=0;v<=6;v++){x[d]=v;self(self,d+1);}for(int z:scores)--h[z];};dfs(dfs,0);cerr<<"S4 survivors "<<count<<'\n';}
