#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;
array<Mask,32> adj{};
int n,core,eh,aonly,bonly,common;
uint64_t leaves,configs,bad;
void edge(int u,int v){adj[u]|=1u<<v;adj[v]|=1u<<u;}
void unedge(int u,int v){adj[u]&=~(1u<<v);adj[v]&=~(1u<<u);}
int pop(Mask m){return __builtin_popcount(m);}
bool burns3(){
  Mask all=(1u<<n)-1;
  array<Mask,32> closed{};
  for(int i=0;i<n;++i)closed[i]=adj[i]|(1u<<i);
  for(int i=0;i<n;++i){Mask ball=closed[i];for(Mask m=adj[i];m;m&=m-1)ball|=closed[__builtin_ctz(m)];
    Mask r=all&~ball;
    if(pop(r)<=1)return true;
    for(int j=0;j<n;++j){Mask left=r&~closed[j];if((left&(left-1))==0)return true;}
  }return false;
}
bool canonical_forest(){
  if(n!=12||eh!=1||aonly||bonly||common!=4||core!=6)return false;
  Mask cm=(1u<<core)-1,used=0;int roots=0;
  for(int i=core;i<n;++i){Mask p=adj[i]&cm;
    if(p){if(pop(p)!=1||(p&used)||pop(adj[i])!=2)return false;
      used|=p;++roots;Mask child=adj[i]&~cm;
      if(pop(child)!=1||pop(adj[__builtin_ctz(child)])!=1)return false;
    }else if(pop(adj[i])!=1)return false;
  }return roots==3;
}
void dfs(int i){if(i==n){++leaves;if(!burns3()){++bad;assert(canonical_forest());}return;}
  // All non-hub core vertices, or earlier outside vertices, can be a parent.
  for(int p=2;p<i;++p){edge(i,p);dfs(i+1);unedge(i,p);}
}
void canonical(){n=12;adj.fill(0);edge(0,1);for(int u=0;u<2;++u)for(int v=2;v<6;++v)edge(u,v);
  for(int i=0;i<3;++i){edge(2+i,6+i);edge(6+i,9+i);}}
int main(){for(n=2;n<=12;++n){leaves=configs=bad=0;
  for(eh=0;eh<=1;++eh)for(aonly=0;aonly<=n-2;++aonly)for(bonly=aonly;bonly<=n-2-aonly;++bonly)for(common=0;common<=n-2-aonly-bonly;++common){
    int t=n-2-aonly-bonly-common;if(t>common+2*eh||(!eh&&!common))continue;
    ++configs;adj.fill(0);if(eh)edge(0,1);int v=2;
    for(int i=0;i<aonly;++i)edge(0,v++);
    for(int i=0;i<bonly;++i)edge(1,v++);
    for(int i=0;i<common;++i){edge(0,v);edge(1,v++);}core=v;
    dfs(core);
  }cout<<"n="<<n<<" configs="<<configs<<" leaves="<<leaves<<" noncovers="<<bad<<"\n";
  assert(bad==(n==12?360:0));
 }
 canonical();assert(!burns3());vector<pair<int,int>> safe;
 for(int u=2;u<n;++u)for(int v=u+1;v<n;++v)if(!(adj[u]&(1u<<v))){edge(u,v);if(!burns3())safe.emplace_back(u,v);unedge(u,v);}
 vector<pair<int,int>> expected={{2,5},{3,5},{4,5},{5,6},{5,7},{5,8}};assert(safe==expected);
 int noncovers=0;for(unsigned mask=0;mask<(1u<<safe.size());++mask){canonical();for(unsigned j=0;j<safe.size();++j)if(mask>>j&1)edge(safe[j].first,safe[j].second);
   unsigned A=mask&7,B=mask>>3;bool predicted=B==0||(pop(B)==1&&(A&~B)==0);
   bool actual=!burns3();assert(actual==predicted);noncovers+=actual;
 }
 cout<<"single safe extra edges="<<safe.size()<<"; noncover subsets="<<noncovers<<"/64\n";
 assert(noncovers==14);
}
