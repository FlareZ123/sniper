// All labeled seven-vertex complements. C++17; no external data.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
using Mask=unsigned;
int pc(Mask x){return __builtin_popcount(x);}int first(Mask x){return __builtin_ctz(x);}
using Graph=array<Mask,7>;
bool matching(const Graph&g,Mask s){for(Mask t=s;t;t&=t-1)if(pc(g[first(t)]&s)!=1)return false;return true;}
bool cycle(const Graph&g,Mask s){if(pc(s)<3)return false;for(Mask t=s;t;t&=t-1)if(pc(g[first(t)]&s)!=2)return false;Mask reached=s&-s,todo=reached;while(todo){int u=first(todo);todo&=todo-1;Mask more=(g[u]&s)&~reached;reached|=more;todo|=more;}return reached==s;}
bool connected(const Graph&g){Mask reached=1,todo=1;while(todo){int u=first(todo);todo&=todo-1;Mask more=g[u]&~reached;reached|=more;todo|=more;}return reached==127;}
bool good5(const Graph&g,Mask s){assert(pc(s)==5);if(cycle(g,s))return true;for(Mask t=s;t;t&=t-1)if(matching(g,s^(t&-t)))return true;return false;}
int main(){uint64_t conn=0,near=0,match=0,cyc=0;for(unsigned c=0;c<(1u<<21);c++){Graph g{};int k=0;for(int j=1;j<7;j++)for(int i=0;i<j;i++,k++)if(c&(1u<<k)){g[i]|=1u<<j;g[j]|=1u<<i;}if(!connected(g))continue;conn++;bool ok=true;for(int j=1;j<7&&ok;j++)for(int i=0;i<j;i++)if((g[i]&(1u<<j))&&!good5(g,127^((1u<<i)|(1u<<j)))){ok=false;break;}if(!ok)continue;near++;bool m=false;for(int i=0;i<7;i++)if(matching(g,127^(1u<<i))){m=true;break;}if(m){match++;continue;}if(cycle(g,127)){cyc++;continue;}cerr<<"FAIL code="<<c<<"\n";return 1;}
cout<<"All 2097152 labeled graphs tested; connected="<<conn<<", edge-deletion condition="<<near<<", near-perfect-matching="<<match<<", cycles="<<cyc<<"; PASS\n";}
