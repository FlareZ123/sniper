#include <algorithm>
#include <cassert>
#include <climits>
#include <cstdio>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
int N,M,R;vector<pair<int,int>> pairs;int G[16],D[16][16];long long tested,connected;int best;vector<vector<int>> winners;
void eval(){++tested;for(int u=0;u<N;u++){int seen=1<<u,q=seen,d=0;D[u][u]=0;while(q){int nxt=0;while(q){int v=__builtin_ctz(q);q&=q-1;nxt|=G[v];}q=nxt&~seen;seen|=q;d++;for(int s=q;s;s&=s-1)D[u][__builtin_ctz(s)]=d;}if(seen!=(1<<N)-1)return;}++connected;int spi=0;for(auto [u,v]:pairs)if(G[u]>>v&1){int x=0,y=0;for(int i=0;i<N;i++){x+=D[u][i]<D[v][i];y+=D[u][i]>D[v][i];}spi+=x*x+y*y;}
 if(spi>best){best=spi;winners.clear();}if(spi==best)winners.emplace_back(G,G+N);
}
void rec(int i,int rem){if(rem==0){eval();return;}if(i+rem>(int)pairs.size())return;auto [u,v]=pairs[i];G[u]|=1<<v;G[v]|=1<<u;rec(i+1,rem-1);G[u]^=1<<v;G[v]^=1<<u;rec(i+1,rem);}
unsigned long long can(const vector<int>&g){vector<int> p(N);iota(p.begin(),p.end(),0);unsigned long long k=ULLONG_MAX;do{unsigned long long s=0;for(auto[u,v]:pairs)s=s*2+((g[p[u]]>>p[v])&1);k=min(k,s);}while(next_permutation(p.begin(),p.end()));return k;}
int main(int argc,char**argv){for(R=3;R<=5;R++)for(N=2;N<R+3;N++){M=N+R-1;if(M>N*(N-1)/2)continue;pairs.clear();for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)pairs.emplace_back(i,j);tested=connected=0;best=-1;winners.clear();rec(0,M);set<unsigned long long> keys;for(auto&g:winners)keys.insert(can(g));cout<<"r="<<R<<" n="<<N<<" tested="<<tested<<" conn="<<connected<<" max="<<best<<" labeled_winners="<<winners.size()<<" iso="<<keys.size()<<"\n";for(auto key:keys){cout<<" edges=";for(int i=0;i<(int)pairs.size();i++)if(key>>(pairs.size()-i-1)&1)cout<<pairs[i].first<<"-"<<pairs[i].second<<",";cout<<"\n";}}}
