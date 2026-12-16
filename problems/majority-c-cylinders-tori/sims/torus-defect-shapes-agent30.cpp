#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(unsigned x){return __builtin_popcount(x);}
int pc64(U x){return __builtin_popcountll(x);}
int width,height,allmask,rows[8],cc[8];
vector<int> masks;
uint64_t nodes=0,accepted=0;
map<pair<int,int>,uint64_t> counts;
map<array<int,4>,uint64_t> dimensions;
int defect(int area,int R,int C){int b=3*(area-4)-3*C-2*R;assert(b%2==0);return b/2;}
int degree(int above,int current,int below){int one=current&((current<<1)|(current>>1));int two=current&((current<<1)&(current>>1));return (two|(one&(above|below))|(above&below))&current;}
int timer,disc[64],lo[64];bool bridge;
U adj[64],vis;
void visit(int x,int parent){vis|=1ULL<<x;disc[x]=lo[x]=++timer;for(U y=adj[x];y;y&=y-1){int v=__builtin_ctzll(y);if(v==parent)continue;if(!disc[v]){visit(v,x);if(lo[v]>disc[x])bridge=true;lo[x]=min(lo[x],lo[v]);}else lo[x]=min(lo[x],disc[v]);}}
void check(int n,int R){int C=0;for(int j=0;j<width;j++){if(cc[j]<2)return;C+=cc[j]%2;}int d=defect(n,R,C);if(d>5)return;assert(d>=0);U cells=0;for(int i=0;i<height;i++)cells|=U(rows[i])<<(8*i);fill(disc,disc+64,0);fill(adj,adj+64,0);timer=0;bridge=false;vis=0;for(U x=cells;x;x&=x-1){int i=__builtin_ctzll(x),r=i/8,c=i%8;U a=0;if(r)a|=1ULL<<(i-8);if(r+1<height)a|=1ULL<<(i+8);if(c)a|=1ULL<<(i-1);if(c+1<width)a|=1ULL<<(i+1);adj[i]=a&cells;}visit(__builtin_ctzll(cells),-1);if(vis!=cells||bridge)return;accepted++;counts[{d,n}]++;dimensions[{d,n,height,width}]++;cout<<d<<' '<<n<<' '<<height<<' '<<width<<' ';for(int i=0;i<height;i++)cout<<hex<<rows[i]<<',';cout<<dec<<'\n';}
void dfs(int i,int n,int R){nodes++;int remaining=height-i;if(n+2*remaining>16)return;if(i==height){if(degree(i>=2?rows[i-2]:0,rows[i-1],0)!=rows[i-1])return;check(n,R);return;}
 // Every odd occupied row/column consumes >=3 points. If final area a, then R<=R_sofar+remaining and C<=min(width,a/3).
 bool feasible=false;for(int a=n+2*remaining;a<=16&&a<=n+width*remaining;a++){int mr=min({height,a/3,R+remaining});int mc=min(width,a/3);if(3*(a-4)-3*mc-2*mr<=10){feasible=true;break;}}if(!feasible)return;
 for(int j=0;j<width;j++)if(cc[j]+remaining<2)return;
 int above=i>=2?rows[i-2]:0,previous=i?rows[i-1]:0;
 for(int m:masks){int z=pc(m);if(n+z+2*(remaining-1)>16)continue;if(i&&(!(m&previous)||degree(above,previous,m)!=previous))continue;rows[i]=m;for(int j=0;j<width;j++)cc[j]+=m>>j&1;dfs(i+1,n+z,R+z%2);for(int j=0;j<width;j++)cc[j]-=m>>j&1;}
}
int main(){for(height=2;height<=8;height++)for(width=2;width<=8;width++){allmask=(1<<width)-1;masks.clear();for(int m=0;m<=allmask;m++)if(pc(m)>=2)masks.push_back(m);fill(cc,cc+8,0);dfs(0,0,0);cerr<<height<<'x'<<width<<" nodes "<<nodes<<" accepted "<<accepted<<'\n';}for(auto [k,v]:counts)cerr<<"d="<<k.first<<" size="<<k.second<<": "<<v<<'\n';cerr<<"TOTAL "<<accepted<<" nodes "<<nodes<<'\n';}
