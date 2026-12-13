#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
constexpr int MAXN=512;
int girth=7,diam=6,nmax=500,evmin=12; long long cutoffs=0; int depthmax=40;
struct G {
 int n=0; int a[MAXN][3]{}; int deg[MAXN]{};
 void add(int u,int v){assert(u!=v&&deg[u]<3&&deg[v]<3); a[u][deg[u]++]=v;a[v][deg[v]++]=u;}
 bool edge(int u,int v)const{for(int i=0;i<deg[u];++i)if(a[u][i]==v)return 1;return 0;}
 void rem(int u,int v){assert(deg[u]&&deg[v]&&a[u][deg[u]-1]==v&&a[v][deg[v]-1]==u);--deg[u];--deg[v];}
 bool pathForbidden(int u,int v,int dep,int prev,bool*seen)const{
  if(u==v)return dep<girth-1||((dep+1)%2==0&&dep+1<evmin);
  if(dep>=max(girth-2,evmin-2))return false;
  seen[u]=1;
  for(int i=0;i<deg[u];++i){int w=a[u][i];if(w!=prev&&!seen[w]&&pathForbidden(w,v,dep+1,u,seen)){seen[u]=0;return true;}}
  seen[u]=0;return false;
 }
 bool canadd(int u,int v)const{if(u==v||deg[u]>=3||deg[v]>=3||edge(u,v))return false; if(v>=n||u>=n)return true;bool seen[MAXN]{};return !pathForbidden(u,v,0,-1,seen);}
};
using Edges=vector<pair<int,int>>;
long long nodes=0,dead=0,leaves=0,gen=0; int maxdepth=0,maxn=0; int currentSkel=0; int minN=1;
struct Demand{int x,y,L;int heuristic;int parity=-1;};
struct Generator{
 G &g; int x,y,base,L,cap,parity; bool seen[MAXN]{}; Edges changes; set<Edges> paths; bool overflow=false;
 Generator(G& g,int x,int y,int L,int cap,int parity=-1):g(g),x(x),y(y),base(g.n),L(L),cap(cap),parity(parity){}
 void save(int len){if(changes.empty()||(parity>=0&&len%2!=parity))return;Edges ed=changes;for(auto &[a,b]:ed)if(a>b)swap(a,b);sort(ed.begin(),ed.end());paths.insert(ed);if((int)paths.size()>=cap)overflow=true;}
 int lower(int u,int maxl){
  int ds[MAXN];fill(ds,ds+g.n,100);int q[MAXN],h=0,t=0;ds[y]=0;q[t++]=y;int nearest=100;
  while(h<t){int v=q[h++];if(g.deg[v]<3)nearest=min(nearest,ds[v]);if(ds[v]>=maxl)continue;
   for(int i=0;i<g.deg[v];++i){int w=g.a[v][i];if(!seen[w]||w==u)if(ds[w]==100){ds[w]=ds[v]+1;q[t++]=w;}}
  }
  if(ds[u]<=maxl)return min(ds[u],nearest+1);
  return nearest+1;
 }
 void dfs(int u,int rem){
  if(overflow)return;
  if(u==y){save(L-rem);return;}
  if(!rem)return;
  if(rem==1){
   if(parity>=0&&L%2!=parity)return;
   if(g.edge(u,y)){save(L);return;}
   if(g.canadd(u,y)){g.add(u,y);changes.push_back({u,y});save(L);changes.pop_back();g.rem(u,y);}return;
  }
  if(lower(u,rem)>rem)return;
  int ud=g.deg[u];
  for(int i=0;i<ud&&!overflow;++i){int w=g.a[u][i];if(!seen[w]){seen[w]=1;dfs(w,rem-1);seen[w]=0;}}
  if(overflow||g.deg[u]==3)return;
  for(int w=0;w<g.n&&!overflow;++w)if(!seen[w]&&g.canadd(u,w)){
   g.add(u,w);changes.push_back({u,w});seen[w]=1;dfs(w,rem-1);seen[w]=0;changes.pop_back();g.rem(u,w);
  }
  if(!overflow&&g.n<nmax){int w=g.n++;g.deg[w]=0;g.add(u,w);changes.push_back({u,w});seen[w]=1;dfs(w,rem-1);seen[w]=0;changes.pop_back();g.rem(u,w);--g.n;}
 }
 void run(){seen[x]=1;dfs(x,L);}
};
void nbpaths(const G&g,int u,int prev,int l,int*od,int*ev){
 if(l%2)od[u]=l;else ++ev[u];
 if(l==6)return;
 for(int i=0;i<g.deg[u];++i){int v=g.a[u][i];if(v!=prev)nbpaths(g,v,u,l+1,od,ev);}
}
bool demands(G&g,vector<Demand>&out){
 int n=g.n;
 for(int x=0;x<n;++x){int d[MAXN],c[MAXN],q[MAXN],h=0,t=0;fill(d,d+n,100);fill(c,c+n,0);d[x]=0;c[x]=1;q[t++]=x;
  while(h<t){int v=q[h++];if(d[v]>=diam)continue;for(int i=0;i<g.deg[v];++i){int w=g.a[v][i];if(d[w]==100){d[w]=d[v]+1;q[t++]=w;}if(d[w]==d[v]+1)c[w]=min(2,c[w]+c[v]);}}
  for(int y=x+1;y<n;++y){
   if(d[y]<=evmin/2-1&&c[y]>1)return false;
   int deg=(3-g.deg[x])+(3-g.deg[y]);
   if(d[y]<=diam&&c[y]>1)out.push_back({x,y,d[y]-1,deg,-1});
  }
 }
 return true;
}
void printG(G&g){cerr<<"G "<<g.n<<": ";for(int u=0;u<g.n;++u)for(int i=0;i<g.deg[u];++i)if(u<g.a[u][i])cerr<<u<<'-'<<g.a[u][i]<<' ';cerr<<'\n';}
bool solve(G&g,int dep){
 ++nodes;maxdepth=max(maxdepth,dep);maxn=max(maxn,g.n); if(g.n>=nmax-diam||dep>=depthmax){++cutoffs;cerr<<"CUTOFF "<<g.n<<" "<<dep<<"\n";return false;}
 if(nodes%1000==0)cerr<<"skel "<<currentSkel<<" nodes "<<nodes<<" dead "<<dead<<" gen "<<gen<<" dep "<<dep<<" maxd "<<maxdepth<<" n "<<g.n<<" maxn "<<maxn<<" leaves "<<leaves<<'\n';
 vector<Demand> ds;if(!demands(g,ds)){++dead;return false;}
 set<Edges> best;
 if(!ds.empty()){
  sort(ds.begin(),ds.end(),[](auto a,auto b){return tie(a.heuristic,a.L,a.x,a.y)<tie(b.heuristic,b.L,b.x,b.y);});
  int cap=1000;bool got=false;int tried=0;
  for(auto d:ds){++tried;Generator genr(g,d.x,d.y,d.L,cap,d.parity);genr.run();++gen;
   if(!genr.overflow){if(genr.paths.empty()){++dead;return false;}if(!got||genr.paths.size()<best.size()){best=move(genr.paths);got=true;cap=best.size();if(cap==1)break;}}
   if(got&&tried>=30)break;
  }
  if(!got){auto d=ds[0];Generator genr(g,d.x,d.y,d.L,INT32_MAX,d.parity);genr.run();++gen;assert(!genr.overflow);best=move(genr.paths);}
 }else{
  ++leaves;printG(g);return false;
 }
 if(best.empty()){++dead;return false;}
 for(auto& ed:best){int old=g.n;int nn=old;for(auto [u,v]:ed)nn=max(nn,max(u,v)+1);for(int i=old;i<nn;++i)g.deg[i]=0;g.n=nn;
  for(auto [u,v]:ed)g.add(u,v);
  if(solve(g,dep+1))return true;
  for(auto it=ed.rbegin();it!=ed.rend();++it)g.rem(it->first,it->second);
  g.n=old;
 }
 return false;
}
using Chords=vector<tuple<int,int,int>>;
int cd(int u,int v,int n){int d=abs(u-v);return min(d,n-d);}
Chords canon(const Chords& a,int n){Chords best;bool first=true;for(int e:{-1,1})for(int t=0;t<n;++t){Chords b;for(auto [u,v,L]:a){int x=(e*u+t+n)%n,y=(e*v+t+n)%n;b.push_back({min(x,y),max(x,y),L});}sort(b.begin(),b.end());if(first||b<best)best=b;first=false;}return best;}
vector<Chords> skeletons(int s){
 int n=2*s,all=(1<<s)-1;vector<tuple<int,int,int,int>> candidates;
 for(int u=0;u<n;++u)for(int v=u+1;v<n;++v){int d=cd(u,v,n);for(int L=1;L<d;++L){if(L+d<girth||(L+d)%2==0)continue;int m=0;for(int i=0;i<s;++i)if(min(cd(i,u,n)+L+cd(i+s,v,n),cd(i,v,n)+L+cd(i+s,u,n))<=s-1)m|=1<<i;if(m)candidates.push_back({u,v,L,m});}}
 set<Chords> reps;Chords a;auto rec=[&](auto&& self,int covered,int used)->void{if(covered==all){reps.insert(canon(a,n));return;}int i=0;while(covered>>i&1)++i;for(auto[u,v,L,m]:candidates){int ends=(1<<u)|(1<<v);if((m>>i&1)&&!(covered&m)&&!(used&ends)){a.push_back({u,v,L});self(self,covered|m,used|ends);a.pop_back();}}};rec(rec,0,0);return {reps.begin(),reps.end()};
}
int main(int argc,char**argv){
 if(argc<2){cerr<<"usage: local_short_even79 EVEN [CASE=-1] [TIE-CUTOFF=6] [GIRTH=7] [DEPTH-GUARD=40]\n";return 2;}
 evmin=atoi(argv[1]);int which=argc>2?atoi(argv[2]):-1;if(argc>3)diam=atoi(argv[3]);if(argc>4)girth=atoi(argv[4]);if(argc>5)depthmax=atoi(argv[5]);if(evmin<8||evmin>30||evmin%2||girth<5||girth>evmin||evmin/2>girth||diam<evmin/2||diam>20||depthmax<1){cerr<<"unsupported parameters\n";return 2;}int cycle=evmin;vector<Chords> sk=skeletons(evmin/2);
 cerr<<"GIRTH "<<girth<<" DIAM "<<diam<<" CYCLE "<<cycle<<" SKELETONS "<<sk.size()<<'\n';if(which==-2)return 0;
 for(int k=0;k<(int)sk.size();++k){if(which>=0&&which!=k)continue;currentSkel=k;nodes=dead=leaves=gen=cutoffs=0;maxdepth=maxn=0;G g;g.n=cycle;for(int i=0;i<cycle;++i)g.add(i,(i+1)%cycle);bool valid=true;for(auto [u,v,L]:sk[k]){int cur=u;for(int l=1;l<L;++l){int w=g.n++;g.add(cur,w);cur=w;}if(!g.canadd(cur,v)){valid=false;break;}g.add(cur,v);}if(!valid){cerr<<"INVALID SEED "<<k<<'\n';continue;}cerr<<"START "<<k<<" n "<<g.n<<'\n';bool found=solve(g,0);cerr<<"DONE "<<k<<" found "<<found<<" nodes "<<nodes<<" dead "<<dead<<" gen "<<gen<<" leaves "<<leaves<<" maxn "<<maxn<<" maxdepth "<<maxdepth<<" cutoffs "<<cutoffs<<'\n';if(found)return 1;}
 return 0;
}
