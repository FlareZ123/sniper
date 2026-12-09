#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using Mask=uint64_t;
struct Graph{int n=0;vector<pair<int,int>> fixed,bridges;int add(){return n++;}};
struct Skeleton{int L,n;vector<pair<int,int>> E;};
vector<Skeleton> skeletons={
 {2,2,{{0,1}}}, {3,4,{{3,0},{3,1},{3,2}}},
 {4,5,{{4,0},{4,1},{4,2},{4,3}}}, {4,6,{{4,0},{4,1},{4,5},{5,2},{5,3}}},
 {5,6,{{5,0},{5,1},{5,2},{5,3},{5,4}}}, {5,7,{{5,0},{5,1},{5,2},{5,6},{6,3},{6,4}}},
 {5,8,{{5,0},{5,1},{5,6},{6,2},{6,7},{7,3},{7,4}}}
};
vector<vector<pair<int,int>>> blockopts[6];
void genblocks(){for(int d=3;d<=5;d++){
 vector<pair<int,int>> E;for(int u=0;u<d;u++)for(int v=u+1;v<d;v++)E.emplace_back(u,v);
 for(unsigned m=0;m<(1u<<E.size());m++){
  vector<int> adj(d,0);vector<pair<int,int>> edges;
  for(int j=0;j<(int)E.size();j++)if(m>>j&1){auto [u,v]=E[j];adj[u]|=1<<v;adj[v]|=1<<u;edges.emplace_back(u,v);}
  bool ok=true;for(int u=0;u<d;u++)if(__builtin_popcount((unsigned)adj[u])<2)ok=false;
  for(int del=0;ok&&del<d;del++){
   int rest=((1<<d)-1)^(1<<del);int seen=0,todo=rest&-rest;
   while(todo){int u=__builtin_ctz((unsigned)todo);todo^=1<<u;seen|=1<<u;todo|=adj[u]&rest&~seen;}
   if(seen!=rest)ok=false;
  }
  for(int u=0;ok&&u<d;u++)for(int v=u+1;v<d;v++)for(int w=v+1;w<d;w++)for(int x=w+1;x<d;x++)if((adj[u]&(1<<v))&&(adj[u]&(1<<w))&&(adj[u]&(1<<x))&&(adj[v]&(1<<w))&&(adj[v]&(1<<x))&&(adj[w]&(1<<x)))ok=false;
  if(ok)blockopts[d].push_back(edges);
 }
 cerr<<"blockopts "<<d<<" "<<blockopts[d].size()<<"\n";
}}
// Expanded anchor cores; IDs 0..L-1 always leaves of block incidence tree.
void genbase(const Skeleton&S,const function<void(const Graph&)>&emit){
 int B=S.n-S.L;
 for(int type=0;type<(1<<B);type++){
  vector<int> id(S.n,-1);Graph H;vector<vector<int>> ports(S.n);
  for(int i=0;i<S.n;i++)if(i<S.L||!(type>>(i-S.L)&1))id[i]=H.add();
  function<void(int,Graph,vector<vector<int>>)> edgeRec;
  edgeRec=[&](int k,Graph G,vector<vector<int>> P){
   if(k==(int)S.E.size()){
    function<void(int,Graph)> blocks=[&](int i,Graph F){
     if(i==S.n){emit(F);return;}if(id[i]>=0){blocks(i+1,F);return;}
     for(auto& E:blockopts[P[i].size()]){Graph R=F;for(auto [u,v]:E)R.fixed.emplace_back(P[i][u],P[i][v]);blocks(i+1,R);}
    };blocks(S.L,G);return;
   }
   auto [u,v]=S.E[k];int a=id[u],b=id[v];
   if(a>=0&&b>=0){G.bridges.emplace_back(a,b);edgeRec(k+1,G,P);return;}
   if(a<0&&b>=0){swap(u,v);swap(a,b);}
   if(a>=0){auto PP=P;PP[v].push_back(a);edgeRec(k+1,G,PP);int z=G.add();G.bridges.emplace_back(a,z);P[v].push_back(z);edgeRec(k+1,G,P);return;}
   {Graph F=G;auto PP=P;int z=F.add();PP[u].push_back(z);PP[v].push_back(z);edgeRec(k+1,F,PP);}
   int z=G.add(),w=G.add();P[u].push_back(z);P[v].push_back(w);G.bridges.emplace_back(z,w);edgeRec(k+1,G,P);
  };
  edgeRec(0,H,ports);
 }
}
void insertmarks(const Graph&G,int maxExtra,const function<void(const Graph&,int)>&emit){
 // The new vertices are consecutive IDs >= original anchor count; all must be attached.
 Graph H=G;H.bridges.clear();
 function<void(int,int,Graph)> rec=[&](int j,int remaining,Graph F){
  if(j==(int)G.bridges.size()){emit(F,G.n);return;}
  auto [u,v]=G.bridges[j];for(int k=0;k<=remaining;k++){
   Graph R=F;int a=u;for(int i=0;i<k;i++){int b=R.add();R.bridges.emplace_back(a,b);a=b;}R.bridges.emplace_back(a,v);rec(j+1,remaining-k,R);
  }
 };rec(0,maxExtra,H);
}
// All possible rim attachments at the anchors, modulo cyclic rotations fixing a private rim 0 at leaf 0.
void markpatterns(const Graph&G,int L,int originalN,const function<void(const array<Mask,5>&)>&emit){
 vector<int> deg(G.n,0),cap(G.n,0),used(G.n,0),priv(L,0);
 for(auto [u,v]:G.fixed){deg[u]++;deg[v]++;}for(auto [u,v]:G.bridges){deg[u]++;deg[v]++;}
 for(int v=0;v<G.n;v++){if(deg[v]>5)return;cap[v]=min(2,5-deg[v]);}
 if(cap[0]<1)return;
 array<Mask,5>A{};A[0]=1;used[0]=priv[0]=1;
 function<void(int,int)> nonpriv;
 nonpriv=[&](int j,int remaining){
  if(j==5){for(int v=originalN;v<G.n;v++)if(!used[v])return;emit(A);return;}
  if(A[j]){nonpriv(j+1,remaining);return;}
  int missing=0;for(int v=originalN;v<G.n;v++)if(!used[v])missing++;
  if(missing>2*remaining)return;
  for(int v=L;v<G.n;v++)if(used[v]<cap[v]){A[j]=1ull<<v;used[v]++;nonpriv(j+1,remaining-1);used[v]--;A[j]=0;}
  for(int u=0;u<G.n;u++)if(used[u]<cap[u])for(int v=u+1;v<G.n;v++)if(used[v]<cap[v]){A[j]=(1ull<<u)|(1ull<<v);used[u]++;used[v]++;nonpriv(j+1,remaining-1);used[u]--;used[v]--;A[j]=0;}
 };
 function<void(int,int)> privateRec=[&](int j,int nOther){
  int missing=0;for(int v=0;v<L;v++)if(!priv[v])missing++;
  if(missing>5-j)return;
  if(j==5){if(missing||G.n-originalN>2*nOther)return;nonpriv(1,nOther);return;}
  for(int v=0;v<L;v++)if(used[v]<cap[v]){A[j]=1ull<<v;used[v]++;priv[v]++;privateRec(j+1,nOther);priv[v]--;used[v]--;A[j]=0;}
  privateRec(j+1,nOther+1);
 };privateRec(1,0);
}
struct Edge{int u,v;};
struct Inc{array<vector<Edge>,3> horizontal,vertical; vector<array<bool,3>> extra;};
struct Prep{int n,K,B;vector<pair<int,int>> bridges;array<Inc,5> R;};
// Compute bitmasks of attachments in components of H-D.
vector<int> compMasks(const vector<Mask>& adj,const array<Mask,5>&A,Mask D){
 Mask left=((1ull<<adj.size())-1)&~D;vector<int>ret;
 while(left){Mask todo=left&-left,seen=0;while(todo){int u=__builtin_ctzll(todo);todo^=1ull<<u;seen|=1ull<<u;todo|=adj[u]&left&~seen;}left&=~seen;int m=0;for(int r=0;r<5;r++)if(A[r]&seen)m|=1<<r;ret.push_back(m);}
 return ret;
}
array<bool,3> horiz(const vector<int>&C,int rot){array<bool,3>ans{};if(C.empty())return ans;int OR=0;for(int m:C)OR|=m;
 int a=rot,b=(rot+1)%5;int P[3]={(rot+2)%5,(rot+3)%5,(rot+4)%5};
 for(int i=0;i<3;i++){int D=0;for(int j=0;j<3;j++)if(i!=j)D|=1<<P[j];bool all=true,both=false;for(int m:C){if(!(m&D))all=false;if((m&D)==D)both=true;}
 ans[i]=all&&(i!=1||both)&&(i!=0||(OR&(1<<b)))&&(i!=2||(OR&(1<<a)));}
 return ans;
}
array<bool,3> vert(const vector<int>&C,int rot){array<bool,3>ans{};if(C.empty())return ans;int OR=0;for(int m:C)OR|=m;int a=rot,b=(rot+1)%5;int P[3]={(rot+2)%5,(rot+3)%5,(rot+4)%5};
 for(int k=0;k<3;k++){bool ok=true;for(int m:C)if(!(m&(1<<P[k])))ok=false;ans[k]=ok&&((OR&(1<<a))||k==2)&&((OR&(1<<b))||k==0);}return ans;
}
Prep prepare(const Graph&G,const array<Mask,5>&A){
 int K=G.n,B=G.bridges.size(),n=K+2*B;assert(n<64);Prep out{n,K,B,G.bridges,{}};vector<Mask>adj(n,0),base(K,0);auto add=[](vector<Mask>&adj,int u,int v){adj[u]|=1ull<<v;adj[v]|=1ull<<u;};
 for(auto [u,v]:G.fixed){add(adj,u,v);add(base,u,v);}for(int j=0;j<B;j++){auto [u,v]=G.bridges[j];int x=K+2*j,y=x+1;add(adj,u,x);add(adj,x,y);add(adj,y,v);add(base,u,v);}
 for(int u=0;u<n;u++){
  auto C=compMasks(adj,A,1ull<<u);for(int r=0;r<5;r++){auto V=vert(C,r);for(int k=0;k<3;k++)if(V[k]){int i=(k+1)%3,j=(k+2)%3;out.R[r].vertical[k].push_back({i*n+u,j*n+u});}}
  for(int v=u+1;v<n;v++){auto D=compMasks(adj,A,(1ull<<u)|(1ull<<v));for(int r=0;r<5;r++){auto X=horiz(D,r);for(int i=0;i<3;i++)if(X[i])out.R[r].horizontal[i].push_back({i*n+u,i*n+v});}}
 }
 // New edges when zero interior vertices, computed in anchor graph. (All other lengths irrelevant.)
 for(int r=0;r<5;r++)out.R[r].extra.resize(B);
 for(int j=0;j<B;j++){auto [u,v]=G.bridges[j];auto C=compMasks(base,A,(1ull<<u)|(1ull<<v));for(int r=0;r<5;r++)out.R[r].extra[j]=horiz(C,r);}
 return out;
}
struct DSU{vector<int>p;DSU(int n):p(n){iota(p.begin(),p.end(),0);}int find(int a){while(a!=p[a]){p[a]=p[p[a]];a=p[a];}return a;}void join(int a,int b){a=find(a);b=find(b);if(a!=b)p[a]=b;}};
enum Result{MISSING=0,DISCONN=1,LINK=2,SEED=3,WIND0=4,POSSIBLE=5};
// Exact tests of all three colors; before vertical contraction, horizontal components are fibers.
Result evaluate(const Prep&P,int r,const vector<int>&lengths,bool anchorsOnly=false){
 int n=P.n,K=P.K,B=P.B,N=3*n;auto&I=P.R[r];vector<int> map(N,-1),active(N,0);for(int i=0;i<3;i++){
  for(int u=0;u<K;u++)map[i*n+u]=i*n+u;
  if(!anchorsOnly)for(int j=0;j<B;j++){int x=i*n+K+2*j,y=x+1;if(lengths[j]){map[x]=x;map[y]=lengths[j]==1?x:y;}}
 }
 DSU H(N);int nh=0;auto addH=[&](int a,int b){if(a<0||b<0||a==b)return;active[a]=active[b]=1;H.join(a,b);nh++;};
 for(int i=0;i<3;i++){for(auto [u,v]:I.horizontal[i])addH(map[u],map[v]);if(!anchorsOnly)for(int j=0;j<B;j++)if(!lengths[j]&&I.extra[j][i]){auto [u,v]=P.bridges[j];addH(i*n+u,i*n+v);}}
 array<vector<Edge>,3> V;for(int k=0;k<3;k++)for(auto [u,v]:I.vertical[k])if(map[u]>=0&&map[v]>=0){int a=map[u],b=map[v];active[a]=active[b]=1;V[k].push_back({H.find(a),H.find(b)});}
 if(anchorsOnly){ // only a seed in this fixed subgraph is a universal certificate
  for(int k=0;k<3;k++){DSU D(N);for(int l=0;l<3;l++)if(l!=k)for(auto [a,b]:V[l])D.join(a,b);for(auto [a,b]:V[k])if(D.find(a)==D.find(b))return SEED;}return POSSIBLE;
 }
 for(int k=0;k<3;k++)if(V[k].empty())return MISSING;
 if(!nh)return DISCONN;
 vector<int> comps;for(int u=0;u<N;u++)if(active[u]&&H.find(u)==u)comps.push_back(u);
 DSU C(N);vector<int> contact(N,0);for(int k=0;k<3;k++)for(auto [a,b]:V[k]){C.join(a,b);contact[a]|=1<<(b/n);contact[b]|=1<<(a/n);}
 for(int a:comps)if(C.find(a)!=C.find(comps[0]))return DISCONN;
 bool both[3]={};for(int a:comps){if(!contact[a])return LINK;if(__builtin_popcount((unsigned)contact[a])==2)both[a/n]=true;}for(bool t:both)if(!t)return LINK;
 for(int k=0;k<3;k++){DSU D(N);for(int l=0;l<3;l++)if(l!=k)for(auto [a,b]:V[l])D.join(a,b);for(auto [a,b]:V[k])if(D.find(a)==D.find(b))return SEED;}
 // Winding obstruction: graph cycle with nonzero signed root changes is necessary for CM over any field.
 vector<vector<pair<int,int>>> adj(N);for(int k=0;k<3;k++)for(auto [a,b]:V[k]){int da=((b/n-a/n+3)%3==1?1:-1);adj[a].emplace_back(b,da);adj[b].emplace_back(a,-da);}
 vector<int>h(N,1000000),todo{comps[0]};h[comps[0]]=0;for(int j=0;j<(int)todo.size();j++){int a=todo[j];for(auto [b,d]:adj[a])if(h[b]==1000000){h[b]=h[a]+d;todo.push_back(b);}else if(h[b]!=h[a]+d)return POSSIBLE;}
 return WIND0;
}
// Independent direct graph check of the optimized edge-mask replay.
// This compares every colored incidence edge on deterministic sample kernels.
void audit(const Graph&G,const array<Mask,5>&A,const Prep&P,const vector<int>&len){
 int n=P.n,K=P.K,B=P.B;Mask active=(1ull<<K)-1;vector<Mask> h(n+3);auto add=[](vector<Mask>&g,int u,int v){g[u]|=1ull<<v;g[v]|=1ull<<u;};
 for(auto [u,v]:G.fixed)add(h,u,v);
 for(int j=0;j<B;j++){auto [u,v]=G.bridges[j];int x=K+2*j,y=x+1;if(!len[j])add(h,u,v);else{active|=1ull<<x;add(h,u,x);if(len[j]==1)add(h,x,v);else{active|=1ull<<y;add(h,x,y);add(h,y,v);}}}
 using Key=tuple<int,int,int>; // color (-1 for horizontal), two ordered states
 for(int r=0;r<5;r++){
  vector<Mask> g=h;add(g,n,n+1);add(g,n+1,n+2);for(int i=0;i<3;i++)for(int u=0;u<K;u++)if(A[(r+2+i)%5]>>u&1)add(g,n+i,u);
  Mask q0=A[r]|(1ull<<(n+2)),q1=A[(r+1)%5]|(1ull<<n);
  auto good=[&](Mask S){if(!(S&q0)||!(S&q1))return false;Mask todo=S&-S,seen=0;while(todo){int u=__builtin_ctzll(todo);todo^=1ull<<u;seen|=1ull<<u;todo|=g[u]&S&~seen;}return seen==S;};
  set<Key> direct,optimized;auto ins=[](set<Key>&X,int k,int a,int b){if(a<0||b<0||a==b)return;if(a>b)swap(a,b);X.emplace(k,a,b);};
  for(int u=0;u<n;u++)if(active>>u&1){for(int k=0;k<3;k++)if(good((active^(1ull<<u))|(1ull<<(n+k))))ins(direct,k,((k+1)%3)*n+u,((k+2)%3)*n+u);
   for(int v=u+1;v<n;v++)if(active>>v&1)for(int i=0;i<3;i++)if(good((active^(1ull<<u)^(1ull<<v))|(((1ull<<3)-1-(1ull<<i))<<n)))ins(direct,-1,i*n+u,i*n+v);
  }
  auto map=[&](int a){int i=a/n,u=a%n;if(u<K)return a;int j=(u-K)/2;if(!len[j])return -1;return len[j]==1?i*n+K+2*j:a;};
  for(int i=0;i<3;i++){for(auto [u,v]:P.R[r].horizontal[i])ins(optimized,-1,map(u),map(v));for(int j=0;j<B;j++)if(!len[j]&&P.R[r].extra[j][i]){auto [u,v]=G.bridges[j];ins(optimized,-1,i*n+u,i*n+v);}}
  for(int k=0;k<3;k++)for(auto [u,v]:P.R[r].vertical[k])ins(optimized,k,map(u),map(v));
  assert(direct==optimized);
 }
}
bool aligned(const Graph&G,const array<Mask,5>&A){
 if(G.n!=5||!G.bridges.empty()||G.fixed.size()!=5)return false;
 set<pair<int,int>>actual,want;Mask seen=0;for(int i=0;i<5;i++){if(__builtin_popcountll(A[i])!=1||seen&A[i])return false;seen|=A[i];}
 auto add=[](set<pair<int,int>>&X,int u,int v){if(u>v)swap(u,v);X.emplace(u,v);};for(auto[u,v]:G.fixed)add(actual,u,v);for(int i=0;i<5;i++)add(want,__builtin_ctzll(A[i]),__builtin_ctzll(A[(i+1)%5]));return actual==want;
}
struct Counts{uint64_t bases=0,cores=0,patterns=0,anchorSeed=0,expansions=0,audits=0,rejected[6]={},possible=0;};
void printGraph(const Graph&G,const array<Mask,5>&A,const vector<int>&len){cerr<<"RESIDUAL n="<<G.n<<" fixed";for(auto [u,v]:G.fixed)cerr<<" "<<u<<","<<v;cerr<<" bridges";for(int j=0;j<(int)G.bridges.size();j++){auto [u,v]=G.bridges[j];cerr<<" "<<u<<","<<v<<":"<<len[j];}cerr<<" masks";for(auto a:A)cerr<<" "<<a;cerr<<"\n";}
void printCounts(int si,const Counts&C){cout<<"skeleton "<<si<<" L="<<skeletons[si].L<<" bases="<<C.bases<<" cores="<<C.cores<<" patterns="<<C.patterns<<" anchorSeed="<<C.anchorSeed<<" expansions="<<C.expansions<<" reject=";for(auto v:C.rejected)cout<<v<<",";cout<<" audits="<<C.audits<<" possible="<<C.possible<<"\n";}
int main(int argc,char**argv){genblocks();int start=argc>1?stoi(argv[1]):0,end=argc>2?stoi(argv[2]):(int)skeletons.size();for(int si=start;si<end;si++){
 auto&S=skeletons[si];Counts C;auto t0=chrono::steady_clock::now();
 genbase(S,[&](const Graph&G0){C.bases++;insertmarks(G0,10-2*S.L,[&](const Graph&G,int originalN){C.cores++;markpatterns(G,S.L,originalN,[&](const array<Mask,5>&A){C.patterns++;
  Prep P=prepare(G,A);vector<int>len(P.B,0);
  if(C.patterns%97==1){uint64_t t=C.patterns*0x9e3779b97f4a7c15ull;int n=P.K;for(int j=0;j<P.B;j++){t=t*6364136223846793005ull+1;len[j]=(t>>32)%3;n+=len[j];}if(n>=3){audit(G,A,P,len);C.audits++;}}
  for(int r=0;r<5;r++)if(evaluate(P,r,len,true)==SEED){C.anchorSeed++;return;}
  function<void(int,int)> rec=[&](int j,int n){if(j==P.B){if(n<3)return;C.expansions++;for(int r=0;r<5;r++){auto e=evaluate(P,r,len);if(e!=POSSIBLE){C.rejected[e]++;return;}}C.possible++;assert(aligned(G,A));audit(G,A,P,len);C.audits++;if(C.possible<=100)printGraph(G,A,len);return;}
  for(int k=0;k<3;k++){len[j]=k;rec(j+1,n+k);}};rec(0,P.K);
 });});});printCounts(si,C);cerr<<"elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<" sec\n";
 }}
