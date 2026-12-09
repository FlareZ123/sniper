// Exhaustive labelled graph certificate: positive target total <= 7.
// g++ -O3 -std=c++17 minimum-demand-agent27.cpp -o check && ./check
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
int n; array<unsigned,7> adj; int wt[7][7],D[7];
unsigned simps(unsigned V){unsigned out=0;for(unsigned x=V;x;x&=x-1){int v=__builtin_ctz(x);unsigned N=adj[v]&V;bool ok=true;for(unsigned y=N;y;y&=y-1){int u=__builtin_ctz(y);if(N&~(adj[u]|(1u<<u))){ok=false;break;}}if(ok)out|=1u<<v;}return out;}
bool chordal(unsigned V){while(V){unsigned s=simps(V);if(!s)return false;V^=s&-s;}return true;}
ll nassign;bool checkD(int v,int extra,unsigned S){if(v==n){if(extra)return true;++nassign;int all=0,simp=0;for(int u=0;u<n;u++){int a=0;for(int j=0;j<n;j++)a+=wt[u][j]*D[j];if(a>all)all=a;if((S>>u&1)&&a>simp)simp=a;}if(all>simp){cerr<<"COUNTERSTACK n="<<n<<" D=";for(int j=0;j<n;j++)cerr<<D[j]<<",";cerr<<" weights="<<all<<","<<simp<<"\n";return false;}return true;}for(int k=0;k<=extra;k++){D[v]=k+1;if(!checkD(v+1,extra-k,S))return false;}return true;}
int main(){for(n=1;n<=7;n++){vector<pair<int,int>> E;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)E.emplace_back(u,v);unsigned full=(1u<<n)-1;ll connected=0,cc=0;nassign=0;uint64_t total=uint64_t(1)<<E.size();for(uint64_t mask=0;mask<total;mask++){adj.fill(0);for(uint64_t x=mask;x;x&=x-1){auto [u,v]=E[__builtin_ctzll(x)];adj[u]|=1u<<v;adj[v]|=1u<<u;}unsigned reached=1,front=1;while(front){unsigned nxt=0;for(unsigned y=front;y;y&=y-1)nxt|=adj[__builtin_ctz(y)];front=nxt&~reached;reached|=front;}if(reached!=full)continue;++connected;if(!chordal(full))continue;++cc;unsigned S=simps(full);assert(S);for(int u=0;u<n;u++){unsigned seen=1u<<u,f=seen;int d=0;while(f){unsigned next=0;for(unsigned x=f;x;x&=x-1){int v=__builtin_ctz(x);wt[u][v]=1<<d;next|=adj[v];}f=next&~seen;seen|=f;++d;}}for(int e=0;e<=7-n;e++)assert(checkD(0,e,S));}cout<<"n="<<n<<" all="<<total<<" connected="<<connected<<" chordal_connected="<<cc<<" positive_demands_checked="<<nassign<<" PASS\n";}}
