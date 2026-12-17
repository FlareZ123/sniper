#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <queue>
#include <random>
#include <vector>
using namespace std;
using Mask=uint32_t;
// Enumerate complements of possible final leaves, all of rank >= d.
template<class F> void subsets_bounded(Mask m,int r,F&& f){
 if(__builtin_popcount(m)<=r){for(Mask s=m;;s=(s-1)&m){f(s);if(!s)break;}return;}
 auto go=[&](auto&&self,Mask rest,Mask s,int b)->void{f(s);if(!b)return;while(rest){Mask x=rest&-rest;rest^=x;self(self,rest,s|x,b-1);}};
 go(go,m,0,r);
}
int main(int argc,char**argv){
 if(argc!=7){cerr<<"usage: spread n d seed sweeps exponent last_max_jump\n";return 2;}
 int n=atoi(argv[1]),d=atoi(argv[2]),S=atoi(argv[4]),E=atoi(argv[5]),J=atoi(argv[6]);
 if(n<1||n>28||d<1||d>=n||J<1||J>n||S<0||E<1||E>3)return 2;
 mt19937 rng(stoul(argv[3]));
 Mask full=(Mask(1)<<n)-1;
 vector<int> owner(size_t(1)<<n,-1),cover(size_t(1)<<n,0);vector<uint64_t> reward(1<<20);
 for(size_t i=0;i<reward.size();i++){uint64_t t=i+1,v=1000000000ull;for(int e=0;e<E;e++)v/=t;reward[i]=v;}
 auto add=[&](Mask v,int delta){subsets_bounded(full^v,n-d,[&](Mask s){cover[s]+=delta;assert(cover[s]>=0);});};
 auto score=[&](Mask v){uint64_t z=0;subsets_bounded(full^v,n-d,[&](Mask s){z+=reward[min<size_t>(cover[s],reward.size()-1)];});return z;};
 vector<Mask> layer{0},all{0};int used=0;
 for(int k=1;k<=d;k++){
  const int m=layer.size(),L=2*m; vector<vector<Mask>> adj(m);
  vector<Mask> match(L,0);vector<int> order(L),dist(L),cursor(L);iota(order.begin(),order.end(),0);shuffle(order.begin(),order.end(),rng);
  if(k<d&&used+L<=n){for(int u=0;u<L;u++)match[u]=layer[u/2]|(Mask(1)<<(used++));}
  else{
   for(int i=0;i<m;i++){
    Mask rest=full^layer[i];
    if(k<d||J==1){for(Mask s=rest;s;s&=s-1)adj[i].push_back(layer[i]|(s&-s));}
    else{for(Mask s=rest;s;s=(s-1)&rest)if(__builtin_popcount(s)<=J)adj[i].push_back(layer[i]|s);}
    shuffle(adj[i].begin(),adj[i].end(),rng);
   }
   int count=0;
   if(k<d){
    auto best=[&](int u){Mask b=0;uint64_t bv=0;for(Mask v:adj[u/2])if(owner[v]<0){uint64_t val=score(v);if(!b||val>bv){b=v;bv=val;}}return b;};
    for(int u:order){Mask v=best(u);if(v){match[u]=v;owner[v]=u;add(v,1);count++;}}
   }else{for(int u:order)for(Mask v:adj[u/2])if(owner[v]<0){owner[v]=u;match[u]=v;count++;break;}}
   // HK, with a NIL-layer distance cutoff.
   bool repaired=count<L;
   while(count<L){
    fill(dist.begin(),dist.end(),-1);queue<int> q;
    for(int u=0;u<L;u++)if(!match[u]){dist[u]=0;q.push(u);}
    int shortest=L+1;
    while(!q.empty()){
     int u=q.front();q.pop();if(dist[u]>=shortest)continue;
     for(Mask v:adj[u/2]){int w=owner[v];if(w<0)shortest=min(shortest,dist[u]+1);else if(dist[w]<0){dist[w]=dist[u]+1;q.push(w);}}
    }
    if(shortest>L)break;
    fill(cursor.begin(),cursor.end(),0);
    auto dfs=[&](auto&&self,int u)->bool{
     auto& a=adj[u/2];for(int&i=cursor[u];i<(int)a.size();i++){
      Mask v=a[i];int w=owner[v];
      if((w<0&&dist[u]+1==shortest)||(w>=0&&dist[w]==dist[u]+1&&dist[w]<shortest&&self(self,w))){owner[v]=u;match[u]=v;return true;}
     }dist[u]=-1;return false;
    };
    int delta=0;for(int u:order)if(!match[u]&&dfs(dfs,u))delta++;
    if(!delta)break;count+=delta;
   }
   if(count<L){cerr<<"FAIL level "<<k<<" matched "<<count<<"/"<<L<<"\n";return 1;}
   if(k<d){
    if(repaired){fill(cover.begin(),cover.end(),0);for(Mask v:match)add(v,1);}
    for(int sweep=0;sweep<S;sweep++){
     shuffle(order.begin(),order.end(),rng);int changed=0;
     for(int u:order){Mask old=match[u];owner[old]=-1;add(old,-1);Mask b=old;uint64_t bv=score(old);
      for(Mask v:adj[u/2])if(owner[v]<0&&v!=old){uint64_t val=score(v);if(val>bv){b=v;bv=val;}}
      match[u]=b;owner[b]=u;add(b,1);changed+=(b!=old);
     }
     if(!changed)break;
    }
    size_t reached=0;uint64_t sq=0;subsets_bounded(full,n-d,[&](Mask s){reached+=(cover[s]>0);sq+=uint64_t(cover[s])*cover[s];});
    cerr<<"level "<<k<<" leaf-union "<<reached<<" sum-square "<<sq<<"\n";
    for(Mask v:match)add(v,-1);
   }
   for(int u=0;u<L;u++){assert(owner[match[u]]==u);owner[match[u]]=-1;}
  }
  layer=move(match);all.insert(all.end(),layer.begin(),layer.end());
 }
 vector<Mask> sorted=all;sort(sorted.begin(),sorted.end());assert(adjacent_find(sorted.begin(),sorted.end())==sorted.end());
 for(size_t i=1;i<all.size();i++){Mask p=all[(i-1)/2];assert((all[i]&p)==p&&all[i]!=p&&all[i]<=full);}
 cout<<"PASS n="<<n<<" d="<<d<<" seed="<<argv[3]<<" S="<<S<<" E="<<E<<" J="<<J<<" vertices="<<all.size()<<"\n";
 uint64_t hash=14695981039346656037ull;for(auto v:all)for(int j=0;j<4;j++){hash^=(v>>(8*j))&255;hash*=1099511628211ull;}
 cout<<"FNV64 "<<hex<<hash<<"\n";
}
