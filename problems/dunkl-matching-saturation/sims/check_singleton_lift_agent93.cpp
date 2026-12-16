#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
constexpr int C=6, ALL=63;
int pi[C][C]; vector<pair<int,int>> pairs;
struct DSU { array<int,15> p; DSU(){iota(p.begin(),p.end(),0);} int root(int i){while(i!=p[i])i=p[i];return i;} void join(int i,int j){i=root(i);j=root(j);if(i!=j)p[j]=i;} };
bool connected(const array<unsigned,7>& adj,unsigned kept){if(!kept)return true;unsigned seen=kept&-kept;while(1){unsigned nxt=seen;for(int i=0;i<7;i++)if(seen>>i&1)nxt|=adj[i]&kept;if(nxt==seen)return seen==kept;seen=nxt;}}
bool mixed3(unsigned x){return (x&7)&&(x&56);}
bool balanced4(unsigned x){return __builtin_popcount(x&7)==2 && __builtin_popcount(x&56)==2;}
int main(){for(int i=0;i<C;i++)for(int j=i+1;j<C;j++){pi[i][j]=pi[j][i]=pairs.size();pairs.push_back({i,j});}
long long tested=0,eligible=0,fail=0;map<int,long long> classes,finalranks;int maxcoef=0;
for(unsigned G=0;G<(1u<<15);G++){
 array<unsigned,7> adj{};vector<pair<int,int>> edges;for(int e=0;e<15;e++)if(G>>e&1){auto [i,j]=pairs[e];adj[i]|=1u<<j;adj[j]|=1u<<i;edges.push_back({i,j});}
 bool bicon=true;for(int i=0;i<C;i++)if(!connected(adj,ALL^(1u<<i))){bicon=false;break;}if(!bicon)continue;
 for(unsigned N=0;N<=ALL;N++)if(__builtin_popcount(N)>=4){tested++;auto h=adj;h[6]=N;for(int i=0;i<C;i++)if(N>>i&1)h[i]|=64;
 bool good=true;for(int i=0;i<C;i++)for(int j=i+1;j<C;j++)if(!connected(h,127u^(1u<<i)^(1u<<j)))good=false;if(!good)continue;eligible++;
 DSU d;for(auto [i,j]:edges)for(int k=0;k<C;k++)if((N>>k&1)&&k!=i&&k!=j&&mixed3((1u<<i)|(1u<<j)|(1u<<k)))d.join(pi[i][k],pi[j][k]);
 array<int,15> cid{};cid.fill(-1);int nc=0;for(int i=0;i<15;i++){int x=d.root(i);if(cid[x]<0)cid[x]=nc++;}classes[nc]++;
 vector<vector<int>> rows;for(int e=0;e<(int)edges.size();e++){auto [i,j]=edges[e];for(int f=e+1;f<(int)edges.size();f++){auto [k,l]=edges[f];unsigned S=(1u<<i)|(1u<<j)|(1u<<k)|(1u<<l);if(!balanced4(S))continue;vector<int> row(nc);row[cid[d.root(pi[i][k])]]++;row[cid[d.root(pi[i][l])]]--;row[cid[d.root(pi[j][k])]]--;row[cid[d.root(pi[j][l])]]++;rows.push_back(row);}}
 // Eliminate with unit integer pivots; every row has sum zero. Rank nc-1 certifies all fields.
 int rank=0;for(int col=0;col<nc && rank<(int)rows.size();col++){int pivot=-1;for(int j=rank;j<(int)rows.size();j++)if(abs(rows[j][col])==1){pivot=j;break;}if(pivot<0)continue;swap(rows[rank],rows[pivot]);if(rows[rank][col]<0)for(int &x:rows[rank])x=-x;for(int j=rank+1;j<(int)rows.size();j++){int a=rows[j][col];if(a)for(int k=0;k<nc;k++){rows[j][k]-=a*rows[rank][k];maxcoef=max(maxcoef,abs(rows[j][k]));}}rank++;}
 finalranks[nc-1-rank]++;if(rank!=nc-1){fail++;if(fail<=10)cerr<<"FAIL G="<<G<<" N="<<N<<" nc="<<nc<<" rank="<<rank<<"\n";}
 }
}
cout<<"tested="<<tested<<" eligible="<<eligible<<" failed="<<fail<<" maxcoef="<<maxcoef<<"\n";for(auto [a,b]:classes)cout<<"classes "<<a<<": "<<b<<"\n";for(auto [a,b]:finalranks)cout<<"defect "<<a<<": "<<b<<"\n";return fail!=0;}
