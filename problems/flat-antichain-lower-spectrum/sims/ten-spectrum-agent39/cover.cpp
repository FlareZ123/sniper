// Exact minimum triangle edge-cover number of complement graph on nine vertices.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;using M=uint64_t;constexpr int N=9,E=36;int pi[N][N];array<M,N> inc;vector<M> tri;array<vector<M>,E> through;unordered_map<M,int> fail;uint64_t nodes;
int pc(M m){return __builtin_popcountll(m);}
int lb(M u){int d=0;for(int x=0;x<N;x++)d+=(pc(u&inc[x])+1)/2;return max((pc(u)+2)/3,(d+2)/3);}
bool search(M u,int k){if(!u)return true;if(lb(u)>k)return false;auto it=fail.find(u);if(it!=fail.end()&&it->second>=k)return false;nodes++;vector<M> best;bool first=true;
 for(M m=u;m;m&=m-1){int e=__builtin_ctzll(m);vector<M> cur;for(M t:through[e]){M r=u&~t;if(lb(r)<=k-1)cur.push_back(r);}sort(cur.begin(),cur.end());cur.erase(unique(cur.begin(),cur.end()),cur.end());if(cur.empty()){fail[u]=max(fail[u],k);return false;}if(first||cur.size()<best.size()){first=false;best=move(cur);if(best.size()==1)break;}}
 sort(best.begin(),best.end(),[](M a,M b){return pc(a)<pc(b);});for(M r:best)if(search(r,k-1))return true;fail[u]=max(fail[u],k);return false;
}
int main(){int j=0;for(int x=0;x<N;x++)for(int y=x+1;y<N;y++){pi[x][y]=pi[y][x]=j;inc[x]|=M(1)<<j;inc[y]|=M(1)<<j;j++;}for(int x=0;x<N;x++)for(int y=x+1;y<N;y++)for(int z=y+1;z<N;z++)tri.push_back((M(1)<<pi[x][y])|(M(1)<<pi[x][z])|(M(1)<<pi[y][z]));M mask;while(cin>>mask){M u=((M(1)<<E)-1)^mask;for(auto &ts:through)ts.clear();for(M t:tri)if((t&u)==t)for(M m=t;m;m&=m-1)through[__builtin_ctzll(m)].push_back(t);bool impossible=false;for(M m=u;m;m&=m-1)if(through[__builtin_ctzll(m)].empty())impossible=true;if(impossible){cout<<mask<<" -1 0\n";continue;}fail.clear();nodes=0;int k=lb(u);while(!search(u,k))k++;cout<<mask<<' '<<k<<' '<<nodes<<'\n';} }
