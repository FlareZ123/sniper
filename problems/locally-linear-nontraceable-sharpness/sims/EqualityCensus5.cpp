// Exhaustive equality-class traceability census. Agent 5, 2026-12-07.
// g++ -O3 -std=c++17 EqualityCensus5.cpp -o equality5
// See equality-census-agent5.md for completeness proof and commands.
#include <bits/stdc++.h>
using namespace std;
using Mask=uint32_t;
struct G {
 vector<Mask>a;
 int n() const{return a.size();}
 G(int n=0):a(n){}
 void add(int u,int v){if(u==v)return;a[u]|=1u<<v;a[v]|=1u<<u;}
 bool adj(int u,int v)const{return (a[u]>>v)&1u;}
 int m()const{int r=0;for(auto x:a)r+=__builtin_popcount(x);return r/2;}
 bool local()const{for(int u=0;u<n();++u){Mask p=a[u];if(!p)return false;int l=0,d1=0;for(Mask q=p;q;q&=q-1){int v=__builtin_ctz(q),d=__builtin_popcount(a[v]&p);if(d>2||(!d&&__builtin_popcount(p)>1))return false;d1+=d==1;if(!l)l=v+1;}if(__builtin_popcount(p)>1&&d1!=2)return false;Mask seen=0,todo=1u<<(l-1);while(todo){int v=__builtin_ctz(todo);todo&=todo-1;if(seen>>v&1u)continue;seen|=1u<<v;todo|=a[v]&p&~seen;}if(seen!=p)return false;}return true;}
 bool conn()const{Mask seen=0,todo=1;while(todo){int u=__builtin_ctz(todo);todo&=todo-1;if(seen>>u&1u)continue;seen|=1u<<u;todo|=a[u]&~seen;}return seen==(1u<<n())-1;}
 vector<pair<int,int>> boundary()const{vector<pair<int,int>> r;for(int u=0;u<n();++u)for(int v=u+1;v<n();++v)if(adj(u,v)&&__builtin_popcount(a[u]&a[v])==1)r.push_back({u,v});return r;}
 void ear(int u,int v){int w=n();a.push_back(0);add(u,w);add(v,w);}
 bool hamilton()const{int N=n();vector<Mask> dp(1u<<N);for(int i=0;i<N;++i)dp[1u<<i]=1u<<i;for(Mask m=1;m<(1u<<N);++m){for(Mask w=dp[m];w;w&=w-1){int v=__builtin_ctz(w);for(Mask x=a[v]&~m;x;x&=x-1){Mask b=x&-x;dp[m|b]|=b;}}}return dp.back();}
 void print()const{cerr<<"G n="<<n()<<" m="<<m()<<"\n";for(int u=0;u<n();++u)for(int v=u+1;v<n();++v)if(adj(u,v))cerr<<u<<","<<v<<" ";cerr<<"\n";}
};

struct DUAL {
 int t=2; vector<pair<int,int>> edges; vector<vector<pair<int,int>>> inc;
 int vertex(){return t++;}
 void add(int u,int v){edges.push_back({u,v});}
 void path(int u,int v,int l){for(int i=1;i<l;i++){int w=vertex();add(u,w);u=w;}add(u,v);}
 void init(){inc.assign(t,{});for(int e=0;e<(int)edges.size();e++){auto[u,v]=edges[e];inc[u].push_back({e,0});inc[v].push_back({e,1});}}
};
struct DSU{int p[100];DSU(int n){iota(p,p+n,0);}int f(int x){while(p[x]!=x)x=p[x]=p[p[x]];return x;}void un(int a,int b){a=f(a);b=f(b);if(a!=b)p[b]=a;}};
struct Candidate{G g;vector<pair<int,int>> bd;};
// Returns all local-path graph hypotheses, including complete induced links and exact triangle count.
optional<Candidate> realize(const DUAL &D,uint32_t mask,int rev){
 int t=D.t;int n=t-2;int side[40][2];int q=0;
 for(int v=0;v<t;v++){
  const auto& l=D.inc[v];
  for(int j=0;j<(int)l.size();j++){
   auto [e,a]=l[j];int s=j;
   if(l.size()==2&&j==1&&((mask>>q)&1u))s=2;
   if(l.size()==3&&v==1&&rev&&j>0)s=3-j;
   side[e][a]=s;
  }
  if(l.size()==2)q++;
 }
 DSU ds(3*t);
 for(int e=0;e<(int)D.edges.size();e++){
  auto[u,v]=D.edges[e];int a=side[e][0],b=side[e][1];
  ds.un(3*u+a,3*v+(b+1)%3);ds.un(3*u+(a+1)%3,3*v+b);
 }
 int lab[100];fill(lab,lab+3*t,-1);int nv=0;
 for(int i=0;i<3*t;i++){int r=ds.f(i);if(lab[r]<0)lab[r]=nv++;lab[i]=lab[r];}
 if(nv!=n)return nullopt;
 G g(n);vector<uint32_t> faces;faces.reserve(t);
 for(int v=0;v<t;v++){
  int a=lab[3*v],b=lab[3*v+1],c=lab[3*v+2];if(a==b||b==c||a==c)return nullopt;
  g.add(a,b);g.add(b,c);g.add(c,a);faces.push_back((1u<<a)|(1u<<b)|(1u<<c));
 }
 if(g.m()!=2*n+3)return nullopt;
 sort(faces.begin(),faces.end());if(adjacent_find(faces.begin(),faces.end())!=faces.end())return nullopt;
 if(!g.local()||!g.conn())return nullopt;
 vector<pair<int,int>> bd=g.boundary();
 if((int)bd.size()!=n)return nullopt;
 vector<uint32_t> B(n);for(auto[u,v]:bd){B[u]|=1u<<v;B[v]|=1u<<u;}
 uint32_t rem=(1u<<n)-1;int bcnt=0;
 while(rem){uint32_t todo=rem&-rem;int cnt=0;while(todo){int u=__builtin_ctz(todo);todo&=todo-1;if(!(rem>>u&1))continue;rem^=1u<<u;cnt++;todo|=B[u]&rem;}if(cnt<4)return nullopt;++bcnt;}
 if(bcnt!=3)return nullopt;
 for(auto a:g.a)if(__builtin_popcount(a)<3)return nullopt;
 return Candidate{move(g),move(bd)};
}

// Exact graph invariant via canonical relabeling using one directed triangle (dual orientation irrelevant).
// Since every edge has at most two incident triangles, a chosen oriented root triangle determines
// the relabeling by expanding across its three edges and every subsequently encountered triangle.
// This is an isomorphism-invariant complete canonical key, not only a hash invariant.
string canon(const G &g){int n=g.n();string best;
 for(int a=0;a<n;a++)for(uint32_t q=g.a[a];q;q&=q-1){int b=__builtin_ctz(q);for(uint32_t p=g.a[a]&g.a[b];p;p&=p-1){int c=__builtin_ctz(p);
  int order[32],label[32];fill(label,label+n,-1);order[0]=a;order[1]=b;order[2]=c;label[a]=0;label[b]=1;label[c]=2;int k=3;
  // Deterministic discovery by lexicographic edges in already labeled vertices; if a common neighbor is unseen,
  // there can be at most one unseen common neighbor on an edge belonging to an already discovered triangle.
  for(int j=1;j<k;j++)for(int i=0;i<j;i++)if(g.adj(order[i],order[j])){
   uint32_t x=g.a[order[i]]&g.a[order[j]];int unseen=-1,count=0,known=0;
   for(;x;x&=x-1){int z=__builtin_ctz(x);if(label[z]<0){unseen=z;count++;}else known++;}
   if(known&&count==1){label[unseen]=k;order[k++]=unseen;}
  }
  // One scan may skip an edge until a third known corner arrives; iterate deterministic passes.
  bool changed=true;while(changed&&k<n){int old=k;for(int j=1;j<k;j++)for(int i=0;i<j;i++)if(g.adj(order[i],order[j])){uint32_t x=g.a[order[i]]&g.a[order[j]];int z=-1,u=0,kk=0;for(;x;x&=x-1){int v=__builtin_ctz(x);if(label[v]<0)z=v,u++;else kk++;}if(kk&&u==1){label[z]=k;order[k++]=z;}}changed=k>old;}
  if(k!=n)throw runtime_error("triangle dual not connected");
  string s;for(int j=1;j<n;j++)for(int i=0;i<j;i++)s+=g.adj(order[i],order[j])?'1':'0';if(best.empty()||s<best)best=move(s);
 }}
 return best;
}

uint64_t raw=0, valid=0, uniqueG=0, tests=0, masksCovered=0;
int maxn=19;bool found=false;int currentn=0;int shard=0, nshards=1, shape=0;bool dedup=true;
unordered_set<string> seen;
vector<int> maxmasks;
// Exact depth-first path finder, with residual endpoint-degree pruning.
bool findPath(const G&g, vector<int>&path){
 int N=g.n();uint32_t all=(1u<<N)-1;int p[32];
 function<bool(int,uint32_t,int)> f=[&](int v,uint32_t rem,int k){
   p[k]=v;if(!rem)return true;
   uint32_t choices=g.a[v]&rem;if(!choices)return false;
   int d1=0;uint32_t rr=rem|1u<<v;
   for(uint32_t q=rem;q;q&=q-1){int w=__builtin_ctz(q),d=__builtin_popcount(g.a[w]&rr);if(!d||(d==1&&++d1>1))return false;}
   while(choices){int w=-1,mind=100;for(uint32_t q=choices;q;q&=q-1){int x=__builtin_ctz(q),d=__builtin_popcount(g.a[x]&rem);if(d<mind)mind=d,w=x;}choices^=1u<<w;if(f(w,rem^(1u<<w),k+1))return true;}
   return false;
 };
 // A low-degree endpoint is frequently advantageous; exhaust all starts if needed.
 uint32_t starts=all;while(starts){int v=-1,md=100;for(uint32_t q=starts;q;q&=q-1){int x=__builtin_ctz(q),d=__builtin_popcount(g.a[x]);if(d<md)md=d,v=x;}starts^=1u<<v;if(f(v,all^(1u<<v),0)){path.assign(p,p+N);uint32_t seen=0;for(int i=0;i<N;i++){int x=path[i];if(x<0||x>=N||seen>>x&1u||(i&&!g.adj(path[i-1],x)))throw runtime_error("invalid returned path");seen|=1u<<x;}return true;}}
 return false;
}
void test(const Candidate &C){
 int n=C.g.n();int kmax=maxn-n;vector<int> pending=maxmasks;
 int edge[32][32]{};uint32_t endmask[32]{};
 for(int j=0;j<n;j++){auto[u,v]=C.bd[j];edge[u][v]=edge[v][u]=1u<<j;endmask[u]|=1u<<j;endmask[v]|=1u<<j;}
 while(!pending.empty()){
  uint32_t mask=pending.back();G g=C.g;
  for(uint32_t q=mask;q;q&=q-1){int j=__builtin_ctz(q);auto[u,v]=C.bd[j];g.ear(u,v);}
  vector<int> p;tests++;
  if(!findPath(g,p)){
    if(g.hamilton())throw runtime_error("DFS false rejection");
    cerr<<"NONTRACEABLE core="<<n<<" ears="<<kmax<<" tests="<<tests<<"\n";g.print();found=true;return;
  }
  vector<int> core;for(int v:p)if(v<n)core.push_back(v);
  if(core.size()!=n)throw runtime_error("bad compressed path");
  uint32_t used=0;for(int j=1;j<n;j++){if(!C.g.adj(core[j-1],core[j]))throw runtime_error("ear compression broke path");used|=edge[core[j-1]][core[j]];}
  uint32_t left=endmask[core.front()],right=endmask[core.back()];
  size_t before=pending.size(),w=0;
  for(uint32_t m:pending){uint32_t miss=m&~used;int k=__builtin_popcount(miss);bool ok=k==0||(k==1&&(miss&(left|right)))||(k==2&&(miss&left)&&(miss&right)&&__builtin_popcount(miss&(left|right))==2);if(!ok)pending[w++]=m;}
  pending.resize(w);if(w==before)throw runtime_error("path failed to certify own mask");masksCovered+=before-w;
 }
}
void run(DUAL D){int index=shape++;if(index%nshards!=shard)return;D.init();int n=D.t-2;if(n!=currentn)throw runtime_error("bad n");if(D.edges.size()!=D.t+1)throw runtime_error("bad rank");
 // At one branch vertex fix the cyclic order by overall orientation reversal.
 // All 2^n choices at degree-two vertices and both orders at the second branch are enumerated.
 for(int rev=0;rev<2&&!found;rev++)for(uint32_t m=0;m<(1u<<n)&&!found;m++){
  raw++;auto C=realize(D,m,rev);if(!C)continue;valid++;if(dedup){string k=canon(C->g);if(!seen.insert(k).second)continue;}uniqueG++;test(*C);
 }
}
int main(int argc,char**argv){int lo=12,hi=19;if(argc>1)lo=atoi(argv[1]);if(argc>2)hi=atoi(argv[2]);if(argc>3)maxn=atoi(argv[3]);if(argc>4)shard=atoi(argv[4]);if(argc>5)nshards=atoi(argv[5]);if(argc>6)dedup=atoi(argv[6]);if(lo<12||hi<lo||hi>maxn||maxn>19||nshards<1||shard<0||shard>=nshards)throw runtime_error("invalid shard");for(int n=lo;n<=hi&&!found;n++){currentn=n;shape=0;seen.clear();maxmasks.clear();for(int x=0;x<(1<<n);x++)if(__builtin_popcount((unsigned)x)==maxn-n)maxmasks.push_back(x);uint64_t r0=raw,v0=valid,u0=uniqueG,t0=tests,m0=masksCovered;auto start=chrono::steady_clock::now();int s=n+3;
 // theta: lengths of its three paths in nondecreasing order; at most one can be a single edge.
 for(int a=1;a<=s&&!found;a++)for(int b=a;b<=s&&!found;b++){int c=s-a-b;if(c<b||b==1)continue;DUAL d;d.path(0,1,a);d.path(0,1,b);d.path(0,1,c);run(move(d));}
 // dumbbell: two cycle lengths >=3, in nondecreasing order, linked by a positive path length.
 for(int a=3;a<=s&&!found;a++)for(int b=a;b<=s&&!found;b++){int c=s-a-b;if(c<1)continue;DUAL d;d.path(0,0,a);d.path(1,1,b);d.path(0,1,c);run(move(d));}
 cerr<<"core n="<<n<<" shard="<<shard<<"/"<<nshards<<" shapes="<<shape<<" raw="<<raw-r0<<" valid="<<valid-v0<<" tested cores="<<uniqueG-u0<<" path searches="<<tests-t0<<" masks covered="<<masksCovered-m0<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 }
 cerr<<"DONE raw="<<raw<<" valid="<<valid<<" distinct="<<uniqueG<<" path searches="<<tests<<" masks covered="<<masksCovered<<" found="<<found<<"\n";return found?2:0;
}
