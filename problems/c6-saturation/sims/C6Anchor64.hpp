#pragma once
#define main rank8_main_unused
// Exact anchored extension search. No dependencies except C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t;
constexpr int MAXN=63;
constexpr int BASE=9;
using Graph=array<Mask,MAXN>;
int low(Mask x){return __builtin_ctzll(x);}
int pop(Mask x){return __builtin_popcountll(x);}
Mask bit(int u){return Mask(1)<<u;}
void add(Graph &g,int u,int v){assert(u!=v&&!(g[u]&bit(v)));g[u]|=bit(v);g[v]|=bit(u);}
void del(Graph &g,int u,int v){assert(g[u]&bit(v));g[u]&=~bit(v);g[v]&=~bit(u);}
Mask endpoints(const Graph&g,int u,Mask seen,int r){if(r==1)return g[u]&~seen;Mask ans=0,a=g[u]&~seen;while(a){int v=low(a);a&=a-1;ans|=endpoints(g,v,seen|bit(v),r-1);}return ans;}
bool sat(const Graph&g,int n){Mask all=bit(n)-1;for(int u=0;u<n;u++)if(endpoints(g,u,bit(u),5)!=(all&~(g[u]|bit(u))))return false;return true;}
Graph base(){Graph g{};int E[][2]={{0,1},{0,4},{0,5},{0,6},{1,2},{1,3},{1,8},{2,3},{2,4},{2,5},{6,7},{7,8}};for(auto &e:E)add(g,e[0],e[1]);return g;}
array<int,MAXN> depths(const Graph&g,int n){array<int,MAXN>d;d.fill(100);Mask seen=3,front=3;d[0]=d[1]=0;for(int t=1;t<=3;t++){Mask next=0;while(front){int v=low(front);front&=front-1;next|=g[v];}next&=~seen;seen|=next;front=next;while(next){d[low(next)]=t;next&=next-1;}}return d;}
bool pure(int v){return v>=6&&v<=8;}
// Graph canonical form fixes all 9 base labels, and permutes new vertices.
// Stable equitable refinement then complete individualization in a cell.
vector<int> refine(const Graph&g,int n,vector<int> c){while(true){int q=1+*max_element(c.begin(),c.end());array<Mask,MAXN> classes{};for(int i=0;i<n;i++)classes[c[i]]|=bit(i);vector<vector<int>>sig(n);for(int u=0;u<n;u++){sig[u].reserve(q+1);sig[u].push_back(c[u]);for(int i=0;i<q;i++)sig[u].push_back(pop(g[u]&classes[i]));}vector<int> p(n),z(n);iota(p.begin(),p.end(),0);sort(p.begin(),p.end(),[&](int a,int b){return sig[a]<sig[b];});for(int i=1;i<n;i++)z[p[i]]=z[p[i-1]]+(sig[p[i]]!=sig[p[i-1]]);if(z==c)return z;c=move(z);}}
string recCanon(const Graph&g,int n,vector<int> c){c=refine(g,n,move(c));int q=1+*max_element(c.begin(),c.end());if(q==n){vector<int>p(n);for(int i=0;i<n;i++)p[c[i]]=i;string s(1,char(n));for(int i=0;i<n;i++){uint64_t a=0;for(int j=0;j<n;j++)if(g[p[i]]&bit(p[j]))a|=bit(j);for(int j=0;j<(n+7)/8;j++)s.push_back(char((a>>(8*j))&255));}return s;}
vector<int>cnt(q);for(int x:c)cnt[x]++;int sel=-1;for(int i=0;i<q;i++)if(cnt[i]>1&&(sel<0||cnt[i]<cnt[sel]))sel=i;string best;vector<int>prev;for(int u=0;u<n;u++)if(c[u]==sel){bool twin=false;for(int v:prev)if((g[u]&~bit(v))==(g[v]&~bit(u))){twin=true;break;}if(twin)continue;prev.push_back(u);auto z=c;z[u]=q;auto s=recCanon(g,n,move(z));if(best.empty()||s<best)best=move(s);}return best;}
string canon(const Graph&g,int n){vector<int>c(n,BASE);iota(c.begin(),c.begin()+BASE,0);return recCanon(g,n,move(c));}
Graph decode(const string&s){int n=static_cast<unsigned char>(s[0]),k=1,b=(n+7)/8;Graph g{};for(int i=0;i<n;i++)for(int j=0;j<b;j++)g[i]|=uint64_t(static_cast<unsigned char>(s[k++]))<<(8*j);return g;}
void clique(const Graph&adj,Mask avail,Mask chosen,Mask&best){if(pop(chosen)+pop(avail)<=pop(best))return;while(avail){if(pop(chosen)+pop(avail)<=pop(best))return;int u=low(avail);avail&=avail-1;clique(adj,avail&adj[u],chosen|bit(u),best);}if(pop(chosen)>pop(best))best=chosen;}
Mask maxLeaves(const Graph&g,int n){Mask all=bit(n)-1,eligible=0;Graph adj{};for(int u=0;u<n;u++)if(!pure(u)&&u>=2&&endpoints(g,u,bit(u),4)==(all&~bit(u))){eligible|=bit(u);adj[u]=endpoints(g,u,bit(u),3);}Mask best=0;clique(adj,eligible,0,best);return best;}
void emit(const Graph&g,int n,Mask l){cout<<"core="<<n<<" leaves="<<pop(l)<<" total="<<n+pop(l)<<" edges=";for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(g[u]&bit(v))cout<<u<<'-'<<v<<',';cout<<" leaf_at=";while(l){int u=low(l);l&=l-1;cout<<u<<',';}cout<<'\n';cout.flush();}
// All extensions cost one additional cycle rank. At most six new vertices
// are needed by BFS-tree + one non-tree edge decomposition.
template<class F> void extend(Graph &g,int n,int N,F&&fn){
 auto d=depths(g,n);
 // Paths between distinct old vertices; endpoints are never pure-ear interiors.
 for(int u=0;u<n;u++)if(!pure(u)){
  array<Mask,6>P{};for(int k=1;k<=5;k++)P[k]=endpoints(g,u,bit(u),k);
  for(int v=u+1;v<n;v++)if(!pure(v)){
   for(int t=0;t<=6&&n+t<=N;t++){
    int L=t+1;if(!t&&(g[u]&bit(v)))continue;
    if(L<6&&(P[6-L]&bit(v)))continue;
    // New path has no other connections. Old vertices already within radius 3.
    bool ok=true;for(int i=1;i<L;i++)if(min(d[u]+i,d[v]+L-i)>3){ok=false;break;}
    if(!ok)continue;
    int x=u;for(int z=n;z<n+t;z++){add(g,x,z);x=z;}add(g,x,v);fn(g,n+t);del(g,x,v);for(int z=n+t-1;z>=n;z--)del(g,z==n?u:z-1,z);
   }
  }
  // Lollipop: stem of s edges (possibly zero), then a simple cycle L.
  for(int s=0;s<=3;s++)for(int L=3;L<=7;L++){
   int t=s+L-1;if(t>6||n+t>N||L==6||d[u]+s+L/2>3)continue;
   int x=u;for(int z=n;z<n+t;z++){add(g,x,z);x=z;}int v=s? n+s-1:u;add(g,x,v);fn(g,n+t);del(g,x,v);for(int z=n+t-1;z>=n;z--)del(g,z==n?u:z-1,z);
  }
 }
}
int main(int argc,char**argv){int Q=argc>1?atoi(argv[1]):4;int N=argc>2?atoi(argv[2]):27;int part=argc>3?atoi(argv[3]):0;int parts=argc>4?atoi(argv[4]):1;assert(Q>=1&&Q<=4&&N>=9&&N<=62&&part>=0&&part<parts);Graph b=base();assert(sat(b,9));unordered_set<string>prev{canon(b,9)};for(int q=1;q<=Q;q++){
 unordered_set<string>next;uint64_t attempts=0,passed=0;int best=0;vector<string>ordered(prev.begin(),prev.end());sort(ordered.begin(),ordered.end());size_t i=0;
 for(const auto&s:ordered){size_t idx=i++;if(q==Q&&idx%parts!=size_t(part))continue;int n=static_cast<unsigned char>(s[0]);Graph g=decode(s);extend(g,n,N,[&](Graph &h,int k){attempts++;if(q<Q){next.insert(canon(h,k));return;}if(!sat(h,k))return;passed++;Mask l=maxLeaves(h,k);int total=k+pop(l);if(total>best){best=total;cout<<"BEST q="<<q<<" part="<<part<<" index="<<idx<<' ';emit(h,k,l);}if(total>=3*(4+q)-1){cout<<"IMPROVING q="<<q<<' ';emit(h,k,l);}});if(q==Q&&i%10000==0)cerr<<"progress "<<i<<'/'<<ordered.size()<<" attempts="<<attempts<<" passed="<<passed<<" best="<<best<<'\n';}
 cout<<"SUMMARY q="<<q<<" parent="<<prev.size()<<" unique="<<next.size()<<" attempts="<<attempts<<" sat="<<passed<<" best="<<best<<" part="<<part<<" parts="<<parts<<'\n';cout.flush();prev=move(next);
 }
}

#undef main
