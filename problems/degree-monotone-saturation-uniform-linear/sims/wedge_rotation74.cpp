// A74: arbitrary-slack cubic terminal-saturation necessary search.
// A path has L vertices in a fixed universe of L+1 labels. Explore rotations
// and replacements of an endpoint by the omitted vertex via its path neighbor.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <vector>
using namespace std; using U=uint64_t;
int N,L,girth=7,ci,cj; bool diagonal=false,canonical=true,exchange=true;
array<U,64> adj{}; uint64_t nodes=0,dead=0,bad=0,canon=0,leaves=0,paths=0,maxpaths=0,budget=0;
using P=array<unsigned char,64>; // entry L is omitted vertex; endpoints at 0,L-1
struct Closure {bool reject=false,noncanon=false,infeasible=false;U endpoints=0;array<U,64> forbidden{};array<int,64> frequency{};vector<P> Q;};
void add(int a,int b){assert(a!=b&&!(adj[a]>>b&1));adj[a]|=U(1)<<b;adj[b]|=U(1)<<a;}
void del(int a,int b){adj[a]&=~(U(1)<<b);adj[b]&=~(U(1)<<a);}
U near(int x){U vis=U(1)<<x,fr=vis;for(int d=0;d<girth-2&&fr;++d){U next=0;while(fr){int i=countr_zero(fr);fr&=fr-1;next|=adj[i];}fr=next&~vis;vis|=fr;}return vis;}
void push(vector<P>&Q,P p){if(p[0]>p[L-1])reverse(p.begin(),p.begin()+L);if(find(Q.begin(),Q.end(),p)==Q.end())Q.push_back(p);}
// All three neighbors of the omitted vertex must be known before comparing
// wedge positions. Any actual wedge witness has three such neighbors on path.
pair<int,int> leftpair(const P& p, bool reverse_path){
 int x=reverse_path?p[L-1]:p[0];assert(popcount(adj[x])==3);int i=-1,j=-1;
 for(int z=2;z<L-1;z++){int y=reverse_path?p[L-1-z]:p[z];if(adj[x]>>y&1){if(i<0)i=z;else j=z;}}
 assert(i>=0&&j>=0);return {i,j};
}
bool smaller_wedge(const P& p){
 int o=p[L]; if(popcount(adj[o])!=3)return false;
 if(!(adj[o]>>p[1]&1))return false;
 int i=-1,j=-1;for(int z=2;z<L-1;z++)if(adj[o]>>p[z]&1){if(i<0)i=z;else j=z;}
 if(j<0)return false;
 if(pair{i,j}!=pair{ci,cj})return pair{i,j}<pair{ci,cj};
 // The initial and candidate endpoint tuples are compared only when all
 // three incident edges are present. They then equal the final graph tuples.
 P orig{};for(int z=0;z<N;z++)orig[z]=z;
 for(bool rev:{false,true}){
  int x=rev?p[L-1]:p[0],y=rev?L-1:0;
  if(popcount(adj[x])!=3||popcount(adj[y])!=3)return false;
  auto a=leftpair(p,rev),b=leftpair(orig,rev);if(a!=b)return a<b;
 }
 return false;
}
Closure close_paths(){
 Closure c; array<U,64> available{}; U spare=0;
 for(int x=0;x<N;x++)if(popcount(adj[x])<3)spare|=U(1)<<x;
 for(int x=0;x<N;x++)if(spare>>x&1)available[x]=spare&~near(x);
 P p{};for(int i=0;i<N;i++)p[i]=i;c.Q.push_back(p);
 for(size_t qi=0;qi<c.Q.size();++qi){
  p=c.Q[qi];int a=p[0],b=p[L-1],o=p[L];U ep=(U(1)<<a)|(U(1)<<b);
  c.endpoints|=ep;++c.frequency[a];++c.frequency[b];c.forbidden[a]|=(U(1)<<b)|(U(1)<<o);c.forbidden[b]|=(U(1)<<a)|(U(1)<<o);c.forbidden[o]|=ep;
  if((adj[o]&ep)||(adj[a]>>b&1)){c.reject=true;break;}
  // Necessary degree feasibility can be checked as soon as a new pair is
  // discovered; no need to finish a closure already impossible to complete.
  for(int x:{a,b,o})if((c.endpoints>>x&1)&&popcount(available[x]&~c.forbidden[x])<3-popcount(adj[x])){c.infeasible=true;break;}
  if(c.infeasible)break;
  for(int d=0;d<2;d++){
   if(canonical&&smaller_wedge(p)){c.noncanon=true;break;}
   int x=p[0];U ax=adj[x];
   // Only the two extra edges at the endpoint can induce a rotation.
   ax&=~(U(1)<<p[1]);
   for(int j=2;j<L-1&&ax;j++)if(ax>>p[j]&1){P q=p;reverse(q.begin(),q.begin()+j);push(c.Q,q);ax&=~(U(1)<<p[j]);}
   if(adj[o]>>p[1]&1){P q=p;swap(q[0],q[L]);push(c.Q,q);}
   if(exchange){
    // Delete the first endpoint x. Rotate the (L-1)-path once at
    // either endpoint, then append o at the new endpoint if possible.
    for(int j=3;j<L-1;j++)if((adj[p[1]]>>p[j]&1)&&(adj[o]>>p[j-1]&1)){
     P q=p;reverse(q.begin()+1,q.begin()+j);swap(q[0],q[L]);push(c.Q,q);
    }
    for(int j=2;j<L-2;j++)if((adj[p[L-1]]>>p[j]&1)&&(adj[o]>>p[j+1]&1)){
     P q=p;reverse(q.begin()+j+1,q.begin()+L);int old=q[0];
     for(int z=0;z<L-1;z++)q[z]=q[z+1];
     q[L-1]=o;q[L]=old;push(c.Q,q);
    }
    // If the truncated path closes to a cycle, start at any omitted-
    // vertex neighbor and traverse the entire cycle in either direction.
    if(adj[p[1]]>>p[L-1]&1){
     for(int j=1;j<L;j++)if(adj[o]>>p[j]&1)for(int e:{-1,1}){
      P q{};q[0]=o;q[L]=p[0];for(int z=0;z<L-1;z++)q[z+1]=p[1+((j-1+e*z+2*(L-1))%(L-1))];push(c.Q,q);
     }
    }
   }
   reverse(p.begin(),p.begin()+L);
  }
  if(c.noncanon)break;
 }
 paths+=c.Q.size();maxpaths=max<uint64_t>(maxpaths,c.Q.size());return c;
}
void printGraph(const Closure&c){cout<<"LEAF N="<<N<<" L="<<L<<" i="<<ci<<" j="<<cj<<" ep="<<popcount(c.endpoints)<<" paths="<<c.Q.size()<<" chords=";for(int a=0;a<N;a++)for(int b=a+2;b<N;b++)if(adj[a]>>b&1)cout<<a<<'-'<<b<<',';cout<<"\n";}
bool dfs(){
 ++nodes;if(budget&&nodes>budget){cerr<<"BUDGET "<<nodes<<"\n";exit(3);}auto c=close_paths();if(c.reject){++bad;return false;}if(c.infeasible){++dead;return false;}if(c.noncanon){++canon;return false;}
 int best=-1,bscore=100000,bfreq=-1;vector<int> choices;
 // A reached endpoint has all three neighbors within its known L-path. For
 // exact diagonal N=L+1, every vertex must eventually have full degree.
 U must=diagonal?((U(1)<<N)-1):c.endpoints;
 while(must){int x=countr_zero(must);must&=must-1;if(popcount(adj[x])==3)continue;
  int need=3-popcount(adj[x]);assert(need==1||need==2);U forbidden=near(x)|c.forbidden[x];vector<int>A;
  for(int y=0;y<N;y++)if(!(forbidden>>y&1)&&popcount(adj[y])<3)A.push_back(y);
  if((int)A.size()<need){++dead;return false;}
  int score=(need==1?A.size():A.size()*(A.size()-1)/2)*2+!(c.endpoints>>x&1);
  if(score<bscore||(score==bscore&&c.frequency[x]>bfreq)){best=x;bscore=score;bfreq=c.frequency[x];choices=move(A);}
 }
 if(best<0){++leaves;if(leaves<=3)printGraph(c);return true;}
 int need=3-popcount(adj[best]);
 if(need==1){for(int y:choices){add(best,y);bool found=dfs();del(best,y);if(found)return true;}}
 else{for(size_t i=0;i<choices.size();i++){int y=choices[i];add(best,y);U forbidden=near(best);for(size_t j=i+1;j<choices.size();j++){int z=choices[j];if(forbidden>>z&1)continue;add(best,z);bool found=dfs();del(best,z);if(found){del(best,y);return true;}}del(best,y);}}
 return false;
}
int main(int argc,char**argv){
 // lo hi are L (longest-path order); mode=0 arbitrary slack, 1 exact diagonal.
 // optional canonical=0 for noncanonical cross-check, budget (0 unlimited).
 assert(argc>=3);int lo=atoi(argv[1]),hi=atoi(argv[2]);if(argc>3)diagonal=atoi(argv[3]);if(argc>4)canonical=atoi(argv[4]);if(argc>5)budget=strtoull(argv[5],nullptr,10);if(argc>6)exchange=atoi(argv[6]);int shard=argc>7?atoi(argv[7]):0,nshards=argc>8?atoi(argv[8]):1;assert(lo>=3&&hi<63&&nshards>0&&shard>=0&&shard<nshards);
 for(L=lo;L<=hi;L++){
  N=L+1;if(diagonal&&(N%2))continue;nodes=dead=bad=canon=leaves=paths=maxpaths=0;uint64_t patterns=0,allpatterns=0;bool found=false;
  for(ci=6;ci<L-1&&!found;ci++)for(cj=ci+5;cj<L-1&&!found;cj++){
   if(allpatterns++%nshards!=(uint64_t)shard)continue;
   adj.fill(0);for(int p=0;p+1<L;p++)add(p,p+1);add(1,L);add(ci,L);add(cj,L);++patterns;found=dfs();
  }
  cout<<"TOTAL L="<<L<<" N="<<N<<" diagonal="<<diagonal<<" exchange="<<exchange<<" canonical="<<canonical<<" shard="<<shard<<"/"<<nshards<<" found="<<found<<" patterns="<<patterns<<" nodes="<<nodes<<" dead="<<dead<<" bad="<<bad<<" canon="<<canon<<" leaves="<<leaves<<" paths="<<paths<<" maxpaths="<<maxpaths<<endl;
 }
}
