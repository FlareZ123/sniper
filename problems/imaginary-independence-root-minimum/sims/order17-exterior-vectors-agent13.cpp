// Enumerate exterior clique vectors by anchoring a largest clique and column types.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;using A=array<int,10>;int m,k,l,C[20][20];vector<vector<int>>cliques;vector<int>cols;int d[32],pop[32];set<A> out;long long multisets=0,models=0;
void process(){++multisets;for(int S=1;S<(1<<l);S++){d[S]=0;for(int x:cols)d[S]+=(S&x)==S;}for(auto&f:cliques){bool ok=true;for(int S:f)if(pop[S]+d[S]>k){ok=false;break;}if(!ok)continue;A v{};for(int j=0;j<=k;j++)v[j]=C[k][j];for(int S:f)for(int j=0;j<=d[S];j++)v[pop[S]+j]+=C[d[S]][j];assert(v[1]==m&&v[k]);out.insert(v);++models;}}
void rec(int i,int low){if(i==k){process();return;}for(int x=low;x<(1<<l);x++){cols[i]=x;rec(i+1,x);}}
int main(int argc,char**argv){m=atoi(argv[1]);k=atoi(argv[2]);l=m-k;assert(m<=9&&k>=4&&l<=5);for(int i=0;i<20;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}int bit[6][6],ne=0;for(int i=0;i<l;i++)for(int j=i+1;j<l;j++)bit[i][j]=ne++;for(int S=1;S<(1<<l);S++)pop[S]=__builtin_popcount((unsigned)S);for(int E=0;E<(1<<ne);E++){vector<int> f;for(int S=1;S<(1<<l);S++){bool ok=true;for(int i=0;i<l;i++)if(S>>i&1)for(int j=i+1;j<l;j++)if((S>>j&1)&&!(E>>bit[i][j]&1))ok=false;if(ok)f.push_back(S);}cliques.push_back(f);}cols.resize(k);rec(0,0);for(auto&v:out){for(int s=2;s<=k;s++)cout<<v[s]<<' ';cout<<'\n';}cerr<<"m="<<m<<" k="<<k<<" multisets="<<multisets<<" models="<<models<<" vectors="<<out.size()<<'\n';}
