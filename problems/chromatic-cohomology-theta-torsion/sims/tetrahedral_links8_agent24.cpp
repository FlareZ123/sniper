// Exhaustive classification of closed triangle links with <=8 faces.
// n=8 is handled analytically: all vertex incidences are three.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
int n,m,tri[40],ed[40][3],deg[64],vd[10];vector<int> chosen;
map<pair<int,int>,long long> counts;set<vector<int>> known[8];
int mask(initializer_list<int>L){int z=0;for(int x:L)z|=1<<x;return z;}
vector<int> tet(int a,int b,int c,int d){return {mask({a,b,c}),mask({a,b,d}),mask({a,c,d}),mask({b,c,d})};}
void add_type(int k,vector<int> F){vector<int> p(k);iota(p.begin(),p.end(),0);do{vector<int> G;for(int t:F){int u=0;for(int i=0;i<k;i++)if(t>>i&1)u|=1<<p[i];G.push_back(u);}sort(G.begin(),G.end());G.erase(unique(G.begin(),G.end()),G.end());known[k].insert(G);}while(next_permutation(p.begin(),p.end()));}
void join_type(int k,vector<int>A,vector<int>B){A.insert(A.end(),B.begin(),B.end());add_type(k,A);}
void dfs(int i,int rem){if(rem==0){for(int j=0;j<n;j++)if(vd[j]<3)return;for(int j=0;j<n*n;j++)if(deg[j]==1)return;vector<int>S=chosen;sort(S.begin(),S.end());assert(known[n].count(S));counts[{n,(int)S.size()}]++;return;}if(m-i<rem)return;for(int j=i;j<=m-rem;j++){int t=tri[j];for(int k=0;k<3;k++)deg[ed[j][k]]++;for(int k=0;k<n;k++)if(t>>k&1)vd[k]++;chosen.push_back(t);dfs(j+1,rem-1);chosen.pop_back();for(int k=0;k<3;k++)deg[ed[j][k]]--;for(int k=0;k<n;k++)if(t>>k&1)vd[k]--;}}
int main(){add_type(4,tet(0,1,2,3));vector<int>B={mask({0,1,3}),mask({0,2,3}),mask({1,2,3}),mask({0,1,4}),mask({0,2,4}),mask({1,2,4})};add_type(5,B);B.push_back(mask({0,1,2}));add_type(5,B);vector<int>C=tet(0,1,2,3);for(int a:{0,1})for(int b:{2,3})C.push_back(mask({a,b,4}));add_type(5,C);
 vector<int>O;for(int a:{0,1})for(int b:{2,3})for(int c:{4,5})O.push_back(mask({a,b,c}));add_type(6,O);
 add_type(6,{mask({0,1,2}),mask({0,1,3}),mask({0,2,3}),mask({1,2,4}),mask({1,3,4}),mask({2,3,5}),mask({2,4,5}),mask({3,4,5})});
 join_type(6,tet(0,1,2,3),tet(0,1,4,5));join_type(7,tet(0,1,2,3),tet(0,4,5,6));
 for(n=4;n<=7;n++){m=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){tri[m]=mask({a,b,c});ed[m][0]=a*n+b;ed[m][1]=a*n+c;ed[m][2]=b*n+c;m++;}for(int f=n;f<=8;f++)dfs(0,f);}
 for(auto [k,v]:counts)cout<<k.first<<" "<<k.second<<": "<<v<<"\n";long long t=0;for(auto[k,v]:counts)t+=v;assert(t==346);cout<<"PASS "<<t<<" labeled supports\n";
}
