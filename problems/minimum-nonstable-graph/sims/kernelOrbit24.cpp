// Independent coverage check: generate labelled cubic multigraphs, mark entire
// degree-preserving permutation orbits, then contract every nonloop edge.
// Every connected minimum-degree-three multigraph is a contraction of a
// connected cubic multigraph of the same cycle rank, by splitting high-degree
// vertices into trivalent trees.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using Key=__uint128_t;
struct Hash{size_t operator()(Key x)const{return uint64_t(x)^(uint64_t(x>>64)*0x9e3779b185ebca87ULL);}};
struct M{int n=0;array<array<int,8>,8>a{};};
array<unordered_set<Key,Hash>,9> orbits;
array<vector<M>,9> representatives;
int degree(const M&m,int i){return accumulate(m.a[i].begin(),m.a[i].begin()+m.n,m.a[i][i]);}
M permute(const M&m,const vector<int>&p){M r;r.n=m.n;for(int i=0;i<m.n;i++)for(int j=0;j<m.n;j++)r.a[i][j]=m.a[p[i]][p[j]];return r;}
Key key(const M&m){Key x=0;for(int i=0;i<m.n;i++)for(int j=i;j<m.n;j++){assert(m.a[i][j]>=0&&m.a[i][j]<8);x=(x<<3)|m.a[i][j];}return x;}
bool connected(const M&m){unsigned s=1;for(int k=0;k<m.n;k++)for(int i=0;i<m.n;i++)if(s>>i&1)for(int j=0;j<m.n;j++)if(m.a[i][j])s|=1u<<j;return s==((1u<<m.n)-1);}
M contract(const M&m,int u,int v){assert(u<v&&m.a[u][v]>0);M r;r.n=m.n-1;vector<int> idx(m.n);for(int i=0;i<m.n;i++)idx[i]=i<v?i:i-1;idx[v]=idx[u];for(int i=0;i<m.n;i++)for(int j=i;j<m.n;j++){int x=idx[i],y=idx[j],c=m.a[i][j]-(i==u&&j==v);r.a[x][y]+=c;if(x!=y)r.a[y][x]+=c;}return r;}
uint64_t labelled=0;
void add(M m){vector<int> p(m.n);iota(p.begin(),p.end(),0);stable_sort(p.begin(),p.end(),[&](int i,int j){return degree(m,i)<degree(m,j);});m=permute(m,p);iota(p.begin(),p.end(),0);if(orbits[m.n].count(key(m)))return;
 vector<int>d(m.n);for(int i=0;i<m.n;i++)d[i]=degree(m,i);Key mn=key(m);M best=m;
 function<void(int)>rec=[&](int i){if(i==m.n){M q=permute(m,p);Key k=key(q);orbits[m.n].insert(k);if(k<mn){mn=k;best=q;}return;}for(int j=i;j<m.n&&d[j]==d[i];j++){swap(p[i],p[j]);rec(i+1);swap(p[i],p[j]);}};rec(0);
 representatives[m.n].push_back(best);for(int i=0;i<m.n;i++)for(int j=i+1;j<m.n;j++)if(m.a[i][j])add(contract(m,i,j));
}
void cubic(int n){M m;m.n=n;vector<int> r(n,3);function<void(int)>rows;function<void(int,int,int)>row;
 row=[&](int i,int j,int left){if(j==n){if(!left)rows(i+1);return;}for(int c=0;c<=min(left,r[j]);c++){m.a[i][j]=m.a[j][i]=c;r[j]-=c;row(i,j+1,left-c);r[j]+=c;}m.a[i][j]=m.a[j][i]=0;};
 rows=[&](int i){if(i==n){if(connected(m)){++labelled;add(m);}return;}for(int l=0;l<=r[i]/2;l++){m.a[i][i]=l;row(i,i+1,r[i]-2*l);}m.a[i][i]=0;};rows(0);
}
int main(int argc,char**argv){assert(argc==2);int k=atoi(argv[1]);assert(2<=k&&k<=5);cubic(2*(k-1));int total=0;for(int n=1;n<=2*(k-1);n++){for(auto&m:representatives[n]){int minsize=n;for(int i=0;i<n;i++)for(int j=i;j<n;j++)if(m.a[i][j])minsize+=i==j?2*m.a[i][j]:m.a[i][j]-1;cout<<"kernel n="<<n<<" min="<<minsize<<" adj=";for(int i=0;i<n;i++)for(int j=i;j<n;j++)cout<<m.a[i][j]<<",";cout<<"\n";}cerr<<"V="<<n<<" orbits="<<representatives[n].size()<<" degree_sorted_labelings="<<orbits[n].size()<<"\n";total+=representatives[n].size();}cerr<<"rank="<<k<<" labelled_cubic="<<labelled<<" total_orbits="<<total<<"\n";}
