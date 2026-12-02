#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using U=uint32_t;
struct Pair {int x,y,type;};
struct Graph {int n=0,c=0; array<U,32> a{};vector<Pair> p; void edge(int x,int y){a[x]|=1u<<y;a[y]|=1u<<x;}};
struct Case {int h,adj;array<int,5> cnt;}; // h=0 B,1 C0,2 C1
Graph make(Case z){Graph g; g.c=z.h==0?5:7;g.n=g.c;
 // u=0,v=1, hub=2; B leaves=3,4; C hubs=2,3, leaf=4, common=5,6
 g.edge(0,1);
 if(z.h==0){g.edge(2,3);g.edge(2,4);}else{g.edge(2,4);for(int i=5;i<=6;++i){g.edge(2,i);g.edge(3,i);}if(z.h==2)g.edge(2,3);}
 for(int i=2;i<g.c;++i)if(z.adj&(1<<(i-2)))g.edge(1,i);
 for(int k=0;k<5;++k)for(int j=0;j<z.cnt[k];++j){int x=g.n++,y=g.n++;g.p.push_back({x,y,k});g.edge(x,y);if(k<3){g.edge(x,2);g.edge(y,2);if(z.h){g.edge(x,3);g.edge(y,3);}}if(k==1||k==2||k==4)g.edge(x,1);if(k==2||k==4)g.edge(y,1);}
 return g;
}
long long tested=0; U last_seed=0; vector<pair<int,int>> last_moves;
bool force(const Graph&g,int d,U seed,int req){++tested;U w=((1u<<g.n)-1)&~(seed|(1u<<d));int used=0; vector<pair<int,int>> moves;
 while(w){bool change=false;
  for(auto p:g.p){if(p.x==d||p.y==d)continue; U x=1u<<p.x,y=1u<<p.y;if(!(w&x)&&(w&y)&&(g.a[p.x]&w)==y){w^=y;used|=1<<p.type;change=true;moves.emplace_back(p.x,p.y);}else if(!(w&y)&&(w&x)&&(g.a[p.y]&w)==x){w^=x;used|=1<<p.type;change=true;moves.emplace_back(p.y,p.x);}}
  if(change)continue;
  U blue=((1u<<g.n)-1)&~(w|(1u<<d));
  while(blue){int x=__builtin_ctz(blue);blue&=blue-1;U v=g.a[x]&w;if(v&&!(v&(v-1))){w^=v;change=true;moves.emplace_back(x,__builtin_ctz(v));break;}}
  if(!change)return false;
 }
 if((used&req)!=req)return false;last_seed=seed;last_moves=std::move(moves);return true;
}
bool search_core(const Graph&g,int d,int req,U seed,const vector<int>&core,int k,int i=0){if(!k)return force(g,d,seed,req);if(int(core.size())-i<k)return false;return search_core(g,d,req,seed|(1u<<core[i]),core,k-1,i+1)||search_core(g,d,req,seed,core,k,i+1);}
bool search_pairs(const Graph&g,int d,int req,int s,const vector<int>&core,const vector<Pair>&p,int i=0,U seed=0){if(i==int(p.size()))return search_core(g,d,req,seed,core,s-i);if(search_pairs(g,d,req,s,core,p,i+1,seed|(1u<<p[i].x)))return true;return p[i].type==1&&search_pairs(g,d,req,s,core,p,i+1,seed|(1u<<p[i].y));}
bool search_easy(const Graph&g,int d,int req,int s){vector<int> core;vector<Pair> pairs;for(int i=0;i<g.c;++i)if(i!=d)core.push_back(i);for(auto p:g.p){if(p.x==d)core.push_back(p.y);else if(p.y==d)core.push_back(p.x);else pairs.push_back(p);}return search_pairs(g,d,req,s,core,pairs);}
bool allowed(Case z){bool disconnected=z.adj==0&&z.cnt[1]==0&&z.cnt[2]==0&&z.cnt[4]==0;if(disconnected)return true;return z.h==0&&((z.adj&6)==6)&&z.cnt[0]==0&&z.cnt[1]==0&&z.cnt[4]==0&&((z.adj&1)||z.cnt[2]>0);}
int main(){int total=0,ok=0,fail=0,good=0;for(int h=0;h<3;++h)for(int code=0;code<243;++code){array<int,5> cnt{};int val=code,m=0,req=0;for(int i=0;i<5;++i){cnt[i]=val%3;val/=3;m+=cnt[i];if(cnt[i]==2)req|=1<<i;}if(h==1&&cnt[0]+cnt[1]+cnt[2]==0)continue;for(int adj=0;adj<(h==0?8:32);++adj){Case z{h,adj,cnt};++total;if(allowed(z)){++good;continue;}Graph g=make(z);int s=m+(h==0?1:2);bool found=false;int deletion=-1;for(int d=0;d<g.n&&!found;++d){ // symmetry: only first pair of each type, both orientations if split
 if(d>=g.c){auto p=g.p[(d-g.c)/2];if(d==p.y&&p.type!=1)continue;if((d-g.c)/2&&g.p[(d-g.c)/2-1].type==p.type)continue;}
 found=search_easy(g,d,req,s);if(found)deletion=d;
 }
 if(found){++ok;cout<<h<<" "<<adj<<" "<<code<<" "<<deletion<<" "<<last_seed;for(auto [x,y]:last_moves)cout<<" "<<x<<" "<<y;cout<<"\n";}else{++fail;cerr<<"FAIL h="<<h<<" adj="<<adj<<" cnt=";for(int x:cnt)cerr<<x;cerr<<"\n";}
 }}cerr<<"total="<<total<<" good="<<good<<" ok="<<ok<<" fail="<<fail<<" seeds="<<tested<<"\n";return fail?1:0;}
