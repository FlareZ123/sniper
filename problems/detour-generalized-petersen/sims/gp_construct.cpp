// Constructive strip lifting for generalized Petersen graphs. Only positive witnesses are used.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint64_t;
int k,Q,L,p;
struct Match {array<int8_t,64> a; Match(){a.fill(-1);} void pair(int x,int y){assert(x!=y);a[x]=y;a[y]=x;} bool live(int i)const{return a[i]>=0;} };
struct PumpInfo { bool yes; Mask spokes; uint64_t nodes; };
unordered_map<Mask,PumpInfo> pumps;
uint64_t pump_nodes;
// Exact transition, no left-left components allowed in an identity strip.
bool blank(const Match &old,int sp,Match &nw){
 Match s=old;
 int iu=s.live(p),iv=s.live(p+1);
 int ou=2-iu-sp,ov=2-iv-sp;if(ou<0||ou>1||ov<0||ov>1)return false;
 int dest[64];fill(dest,dest+2*p,-1);
 for(int j=0;j<p;j++)dest[j]=j;
 for(int j=2;j<p;j++)dest[p+j]=p+j-1;
 if(!sp){dest[p]=p;dest[p+1]=2*p-1;}
 else if(iu&&iv){int a=s.a[p],b=s.a[p+1];if(a==p+1||b==p)return false;if(a<p&&b<p)return false;s.a[p]=s.a[p+1]=-1;s.pair(a,b);}
 else if(iu)dest[p]=2*p-1;
 else if(iv)dest[p+1]=p;
 for(int j=0;j<2*p;j++)if(s.live(j)&&j<s.a[j]){int a=dest[j],b=dest[s.a[j]];assert(a>=0&&b>=0);nw.pair(a,b);}
 if(sp&&!iu&&!iv)nw.pair(p,2*p-1);
 return true;
}
Mask pmask(const Match&m){Mask a=0;for(int j=0;j<p;j++)if(m.live(p+j))a|=Mask(1)<<j;return a;}
// Check positive strip witness independently by explicitly constructing its vertices and traversing paths.
bool verify_pump(Mask mask,Mask spokes){
 int N=2*Q+2*p;vector<vector<int>>adj(N);auto add=[&](int a,int b){adj[a].push_back(b);adj[b].push_back(a);};
 auto u=[&](int i){return i;};auto v=[&](int i){return Q+i;};auto le=[&](int j){return 2*Q+j;};auto ri=[&](int j){return 2*Q+p+j;};
 Mask cur=mask;
 for(int j=0;j<p;j++)if(mask>>j&1)add(le(j),j==0?u(0):v(j-1));
 for(int t=0;t<Q;t++){
  int iu=cur&1,iv=(cur>>1)&1,sp=(spokes>>t)&1,ou=2-iu-sp,ov=2-iv-sp;if(ou<0||ou>1||ov<0||ov>1)return false;
  if(sp)add(u(t),v(t));if(ou)add(u(t),t+1<Q?u(t+1):ri(0));if(ov)add(v(t),t+k<Q?v(t+k):ri(1+t+k-Q));
  cur=((cur>>1)&~Mask(1))|(Mask(ou))|(Mask(ov)<<(p-1));
 }
 if(cur!=mask)return false;
 for(int i=0;i<2*Q;i++)if(adj[i].size()!=2)return false;
 vector<bool>vis(N);for(int j=0;j<p;j++){
  int expected=(mask>>j)&1;
  if(adj[le(j)].size()!=expected||adj[ri(j)].size()!=expected)return false;
  if(!expected)continue;
  int z=le(j),prev=-1;while(z!=ri(j)){if(vis[z])return false;vis[z]=true;int next=-1;for(int a:adj[z])if(a!=prev){if(next>=0)return false;next=a;}if(next<0)return false;prev=z;z=next;}if(vis[z])return false;vis[z]=true;
 }
 for(int i=0;i<2*Q;i++)if(!vis[i])return false;return true;
}
// Search bounded only for positive witnesses. A failed search is never used as a nonexistence proof.
bool pump_dfs(const Match&s,const Match&goal,int t,Mask &word,uint64_t cap){
 if(++pump_nodes>cap)return false;
 if(t==Q)return s.a==goal.a;
 // A no-spoke straight extension first often succeeds for dense masks.
 for(int sp=0;sp<2;sp++){Match nw;if(blank(s,sp,nw)&&pump_dfs(nw,goal,t+1,word,cap)){if(sp)word|=Mask(1)<<t;return true;}if(pump_nodes>cap)break;}
 return false;
}
const PumpInfo& pump(Mask mask){auto it=pumps.find(mask);if(it!=pumps.end())return it->second;Match s;for(int j=0;j<p;j++)if(mask>>j&1)s.pair(j,p+j);Mask word=0;pump_nodes=0;bool yes=pump_dfs(s,s,0,word,100000);if(yes&&!verify_pump(mask,word)){cerr<<"pump verification error "<<mask<<"\n";exit(2);}return pumps.emplace(mask,PumpInfo{yes,word,pump_nodes}).first->second;}
struct Edge{int a,b;};
struct Graph{
 int n,N,E;vector<Edge> edges;vector<array<int,3>> inc;
 Graph(int n):n(n),N(2*n),E(3*n),inc(N){vector<int>deg(N);auto add=[&](int a,int b){int i=edges.size();edges.push_back({a,b});inc[a][deg[a]++]=i;inc[b][deg[b]++]=i;};for(int i=0;i<n;i++)add(i,(i+1)%n);for(int i=0;i<n;i++)add(i,n+i);for(int i=0;i<n;i++)add(n+i,n+(i+k)%n);for(int x:deg)assert(x==3);}
 Mask cut(const vector<int8_t>&s,int col)const{int t=col%n;Mask m=(s[(t+n-1)%n]==1);for(int j=1;j<=k;j++)if(s[2*n+(t+j-1-k+n)%n]==1)m|=Mask(1)<<j;return m;}
 bool verify(const vector<int8_t>&s,int a,int b)const{
  vector<int>deg(N);for(int e=0;e<E;e++)if(s[e]==1){deg[edges[e].a]++;deg[edges[e].b]++;}
  for(int i=0;i<N;i++)if(deg[i]!=(i==a||i==b?1:2))return false;
  vector<bool>vis(N);int z=a,prev=-1;for(int t=0;t<N;t++){if(vis[z])return false;vis[z]=true;if(t==N-1)return z==b;if(z==b)return false;int next=-1;for(int e:inc[z])if(s[e]==1){int w=edges[e].a^edges[e].b^z;if(w!=prev){if(next!=-1)return false;next=w;}}if(next<0)return false;prev=z;z=next;}return false;
 }
};
struct Solver{
 const Graph&g;int a,b,x,y;bool both;uint64_t nodes=0,cap;mt19937_64 &rng;
 vector<int8_t>s;vector<int>tar,di,du,par,sz;vector<int>trail;vector<array<int,3>>unions;vector<int>order;
 vector<int8_t>solution;int cut1=-1,cut2=-1;
 Solver(const Graph&g,int a,int b,int x,int y,uint64_t cap,mt19937_64 &rng):g(g),a(a),b(b),x(x),y(y),both(x==-1),cap(cap),rng(rng),s(g.E,-1),tar(g.N,2),di(g.N,0),du(g.N,3),par(g.N),sz(g.N,1),order(g.N){tar[a]=tar[b]=1;iota(par.begin(),par.end(),0);iota(order.begin(),order.end(),0);shuffle(order.begin(),order.end(),rng);}
 int find(int z){while(par[z]!=z)z=par[z];return z;}
 bool assign(int e,int val){if(s[e]>=0)return s[e]==val;auto [a,b]=g.edges[e];s[e]=val;trail.push_back(e);du[a]--;du[b]--;di[a]+=val;di[b]+=val;if(val){int x=find(a),y=find(b);if(x==y){unions.push_back({-1,-1,0});return false;}if(sz[x]<sz[y])swap(x,y);unions.push_back({x,y,sz[x]});par[y]=x;sz[x]+=sz[y];}return true;}
 void undo(size_t mark){while(trail.size()>mark){int e=trail.back();trail.pop_back();auto [a,b]=g.edges[e];int val=s[e];du[a]++;du[b]++;di[a]-=val;di[b]-=val;if(val){auto z=unions.back();unions.pop_back();if(z[0]>=0){par[z[1]]=z[1];sz[z[0]]=z[2];}}s[e]=-1;}}
 bool propagate(){bool changed=true;while(changed){changed=false;for(int v:order){int rem=tar[v]-di[v];if(rem<0||rem>du[v])return false;if(du[v]&&(rem==0||rem==du[v])){int val=(rem!=0);for(int e:g.inc[v])if(s[e]<0){if(!assign(e,val))return false;changed=true;}}}}return true;}
 // Arc j has the cuts before its first blank and after its final blank.
 int find_pump(int start,int len){if(len<L)return -2;for(int j=0;j<=len;j++){int t=(start+j)%g.n;if(pump(g.cut(s,t)).yes)return t;}return -1;}
 bool finish(){if(!g.verify(s,a,b))return false;int c1=-2,c2=-2;if(both)c1=find_pump(1,y);else{c1=find_pump(1,x);c2=find_pump(x+2,y);}if(c1==-1||c2==-1)return false;solution=s;cut1=c1;cut2=c2;return true;}
 bool dfs(){if(++nodes>cap)return false;size_t mark=trail.size();if(!propagate()){undo(mark);return false;}if(trail.size()==s.size()){bool ok=finish();if(!ok)undo(mark);return ok;}
  // Prefer an endpoint of a partially assembled selected path, then smallest number of choices.
  int v=-1,score=-1;for(int z:order)if(du[z]){int sc=(3-du[z])*4+(di[z]>0?2:0)+(tar[z]==1?1:0);if(sc>score){score=sc;v=z;}}
  assert(v>=0);int rem=tar[v]-di[v];assert(rem>0&&rem<du[v]);vector<int>opts;for(int e:g.inc[v])if(s[e]<0)opts.push_back(e);shuffle(opts.begin(),opts.end(),rng);int special=(rem==1?1:0);size_t after=trail.size();
  for(int e:opts){bool ok=true;for(int f:opts){if(!assign(f,f==e?special:1-special)){ok=false;break;}}if(ok&&dfs())return true;undo(after);if(nodes>cap)break;}undo(mark);return false;
 }
};
struct Record{int n,a,b,x,y;bool good;uint64_t nodes;int cut1,cut2;};
int main(int argc,char**argv){
 k=argc>1?atoi(argv[1]):7;Q=argc>2?atoi(argv[2]):2*k;L=argc>3?atoi(argv[3]):2*k+1;p=k+1;assert(k>=1&&k<=25&&Q>=k&&Q<=60&&Q%2==0&&L>=2*k+1);uint64_t cap=argc>4?strtoull(argv[4],nullptr,10):10000;int MAX=L+Q-1;mt19937_64 rng(17061205+k);int success=0,miss=0,longmiss=0;uint64_t totalnodes=0;bool witness=argc>5&&string(argv[5])=="witness";
 auto test=[&](int at,int bt,int x,int y){int n=x<0?y+1:x+y+2,d=x+1;if(n<=2*k)return;if(n%2==0&&k%2==1&&(at+bt+d)%2==0)return;Graph g(n);int a=at*n,b=bt*n+d;bool good=false;uint64_t nn=0;for(int rep=0;rep<4;rep++){
   Solver s(g,a,b,x,y,cap,rng);bool ok=s.dfs();nn+=s.nodes;if(ok){good=true;success++;if(witness){cout<<"W "<<n<<" "<<at<<" "<<bt<<" "<<x<<" "<<y<<" "<<s.cut1<<" "<<s.cut2<<" ";for(int8_t z:s.solution)cout<<int(z);cout<<"\n";}break;}
  }totalnodes+=nn;if(!good){miss++;longmiss+=(x>=L||y>=L);cout<<"MISS "<<n<<" "<<at<<" "<<bt<<" "<<d<<" "<<x<<" "<<y<<" "<<nn<<endl;}
 };
 for(int y=0;y<=MAX;y++)test(0,1,-1,y);
 for(int a=0;a<2;a++)for(int x=0;x<=MAX;x++){for(int b=a;b<2;b++)for(int y=0;y<=MAX;y++)if(a!=b||x<=y)test(a,b,x,y);cerr<<"k "<<k<<" a "<<a<<" x "<<x<<" success "<<success<<" miss "<<miss<<" pumps "<<pumps.size()<<" nodes "<<totalnodes<<"\n";}
 int pp=0;uint64_t pn=0;for(auto [m,v]:pumps){if(v.yes){pp++;if(witness)cout<<"P "<<m<<" "<<v.spokes<<"\n";}pn+=v.nodes;}
 cout<<"TOTAL k "<<k<<" Q "<<Q<<" L "<<L<<" PASS "<<success<<" MISS "<<miss<<" LONGMISS "<<longmiss<<" pump_yes "<<pp<<" pump_queries "<<pumps.size()<<" nodes "<<totalnodes<<" pump_nodes "<<pn<<endl;
}
