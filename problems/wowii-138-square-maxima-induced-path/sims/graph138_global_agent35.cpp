#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
using Mask=uint32_t;
int n,s,metric,r,limit;
Mask adj[20],all,bb[20],bb2[20];
vector<Mask> pat;
vector<pair<int,int>> remaining;
uint64_t total,valid,uniqueis,violations;
int pc(Mask b){return __builtin_popcount(b);}
int first(Mask b){return __builtin_ctz(b);}
Mask reach(Mask b){Mask z=0;while(b){int v=first(b);b&=b-1;z|=adj[v];}return z;}
bool haspath(int end,Mask used,Mask forbid,int len,int goal){
  if(len>=goal)return true;
  Mask choices=adj[end]&~used&~forbid;
  while(choices){int v=first(choices);choices&=choices-1;if(haspath(v,used|(1u<<v),forbid|adj[end],len+1,goal))return true;}
  return false;
}
bool pathatleast(int goal){if(goal>n)return false;for(int u=0;u<n;u++)if(haspath(u,1u<<u,0,1,goal))return true;return false;}
void maxis(Mask free,int chosen,int &best,int &cnt){if(chosen+pc(free)<best)return;if(!free){if(chosen>best){best=chosen;cnt=1;}else if(chosen==best)cnt=min(2,cnt+1);return;}int v=first(free);Mask rest=free&~(1u<<v);maxis(rest&~adj[v],chosen+1,best,cnt);maxis(rest,chosen,best,cnt);}
void inspect(){++total;
  // Both geodesic endpoints must be square maxima, and no internal vertex is one.
  int mx=pc((1u|adj[0]|reach(adj[0])));Mask M=1;
  if(pc((1u<<s)|adj[s]|reach(adj[s]))!=mx)return;
  M|=1u<<s;
  for(int v=1;v<s;v++)if(pc((1u<<v)|adj[v]|reach(adj[v]))>=mx)return;
  for(int v=s+1;v<n;v++){int a=pc((1u<<v)|adj[v]|reach(adj[v]));if(a>mx)return;if(a==mx)M|=1u<<v;}
  // The chosen 0..s path must remain geodesic; the graph must be connected.
  Mask seen=1,step=1;int d=0;
  while(seen!=all){step=reach(step)&~seen;if(!step)return;++d;seen|=step;if((step&(1u<<s))&&d!=s)return;}
  // s is the minimum distance among distinct square maxima, not merely a selected pair.
  for(Mask z=M;z;z&=z-1){int v=first(z);Mask ball=1u<<v,fr=ball;for(int j=1;j<s;j++){fr=reach(fr)&~ball;ball|=fr;}if(ball&(M&~(1u<<v)))return;}
  ++valid;
  int best=-1,cnt=0;maxis(all,0,best,cnt);bool u=cnt==1;if(u)++uniqueis;
  int gap=metric==1?s:(s+1)/2;
  int goal=(2+u)*gap;
  if(pathatleast(goal))return;
  ++violations;
  int path=goal-1;while(!pathatleast(path))--path;
  printf("W n=%d s=%d metric=%d u=%d path=%d alpha=%d M=%u edges=",n,s,metric,u,path,best,M);
  for(int v=0;v<n;v++)for(int w=v+1;w<n;w++)if(adj[v]&(1u<<w))printf("%d,%d;",v,w);
  puts("");
}
void inner(size_t i){if(i==remaining.size()){inspect();return;}auto [u,v]=remaining[i];inner(i+1);adj[u]|=1u<<v;adj[v]|=1u<<u;inner(i+1);adj[u]&=~(1u<<v);adj[v]&=~(1u<<u);}
void outer(int i,int lower){if(i==n){inner(0);return;}for(int k=lower;k<(int)pat.size();k++){Mask a=pat[k];adj[i]=a;for(Mask b=a;b;b&=b-1)adj[first(b)]|=1u<<i;outer(i+1,k);for(Mask b=a;b;b&=b-1)adj[first(b)]&=~(1u<<i);adj[i]=0;}}
int main(int argc,char**argv){metric=argc>1?atoi(argv[1]):2;limit=argc>2?atoi(argv[2]):9;for(n=2;n<=limit;n++){uint64_t found=0;for(s=metric==1?2:3;s<n;s++){
 all=(1u<<n)-1;r=n-s-1;fill(adj,adj+n,0);for(int i=0;i<s;i++){adj[i]|=1u<<(i+1);adj[i+1]|=1u<<i;}
 pat.clear();for(Mask b=0;b<(1u<<(s+1));b++)if(!b||(31-__builtin_clz(b))-first(b)<=2)pat.push_back(b);
 remaining.clear();for(int i=s+1;i<n;i++)for(int j=i+1;j<n;j++)remaining.emplace_back(i,j);
 total=valid=uniqueis=violations=0;outer(s+1,0);found+=violations;
 printf("STAT n=%d s=%d metric=%d patterns=%zu diagrams=%llu valid=%llu unique=%llu violations=%llu\n",n,s,metric,pat.size(),(unsigned long long)total,(unsigned long long)valid,(unsigned long long)uniqueis,(unsigned long long)violations);fflush(stdout);
 }if(found)break;}}
