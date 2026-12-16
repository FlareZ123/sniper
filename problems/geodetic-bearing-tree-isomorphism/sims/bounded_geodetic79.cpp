#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
constexpr int MAXN=4096;
int girth,diam,nmax;
struct G {
 int n=0; int a[MAXN][3]{}; int deg[MAXN]{};
 void add(int u,int v){assert(u!=v&&deg[u]<3&&deg[v]<3); a[u][deg[u]++]=v;a[v][deg[v]++]=u;}
 bool edge(int u,int v)const{for(int i=0;i<deg[u];++i)if(a[u][i]==v)return 1;return 0;}
 void rem(int u,int v){assert(deg[u]&&deg[v]&&a[u][deg[u]-1]==v&&a[v][deg[v]-1]==u);--deg[u];--deg[v];}
 bool pathForbidden(int u,int v,int dep,int prev)const{
  if(u==v)return dep<girth-1||dep==girth;
  if(dep==girth)return false;
  for(int i=0;i<deg[u];++i){int w=a[u][i];if(w!=prev&&pathForbidden(w,v,dep+1,u))return true;}
  return false;
 }
 bool canadd(int u,int v)const{return u!=v&&deg[u]<3&&deg[v]<3&&!edge(u,v)&&!pathForbidden(u,v,0,-1);}
};
using Edges=vector<pair<int,int>>;
long long nodes=0,dead=0,leaves=0,gen=0; int maxdepth=0,maxn=0; int currentSkel=0; int minN=1;
struct Demand{int x,y,L;int heuristic;};
struct Generator{
 G &g; int x,y,base,L,cap; bool seen[MAXN]{}; Edges changes; set<Edges> paths; bool overflow=false;
 Generator(G& g,int x,int y,int L,int cap):g(g),x(x),y(y),base(g.n),L(L),cap(cap){}
 void save(){if(changes.empty())return;Edges ed=changes;for(auto &[a,b]:ed)if(a>b)swap(a,b);sort(ed.begin(),ed.end());paths.insert(ed);if((int)paths.size()>=cap)overflow=true;}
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
  if(u==y){save();return;}
  if(!rem)return;
  if(rem==1){
   if(g.edge(u,y)){save();return;}
   if(g.canadd(u,y)){g.add(u,y);changes.push_back({u,y});save();changes.pop_back();g.rem(u,y);}return;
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
bool demands(G&g,vector<Demand>&out){
 int n=g.n;
 for(int x=0;x<n;++x){int d[MAXN],c[MAXN],q[MAXN],h=0,t=0;fill(d,d+n,100);fill(c,c+n,0);d[x]=0;c[x]=1;q[t++]=x;
  while(h<t){int v=q[h++];if(d[v]>=diam)continue;for(int i=0;i<g.deg[v];++i){int w=g.a[v][i];if(d[w]==100){d[w]=d[v]+1;q[t++]=w;}if(d[w]==d[v]+1)c[w]=min(2,c[w]+c[v]);}}
  for(int y=x+1;y<n;++y){if(d[y]<=(girth+1)/2&&c[y]>1)return false;if(d[y]<=diam&&c[y]>1)out.push_back({x,y,d[y]-1,(3-g.deg[x])+(3-g.deg[y])});else if(d[y]>diam)out.push_back({x,y,diam,3+(3-g.deg[x])+(3-g.deg[y])});}
 }
 return true;
}
void printG(G&g){cerr<<"G "<<g.n<<": ";for(int u=0;u<g.n;++u)for(int i=0;i<g.deg[u];++i)if(u<g.a[u][i])cerr<<u<<'-'<<g.a[u][i]<<' ';cerr<<'\n';}
bool solve(G&g,int dep){
 ++nodes;maxdepth=max(maxdepth,dep);maxn=max(maxn,g.n);
 if(nodes%1000==0)cerr<<"skel "<<currentSkel<<" nodes "<<nodes<<" dead "<<dead<<" gen "<<gen<<" dep "<<dep<<" maxd "<<maxdepth<<" n "<<g.n<<" maxn "<<maxn<<" leaves "<<leaves<<'\n';
 vector<Demand> ds;if(!demands(g,ds)){++dead;return false;}
 set<Edges> best;
 if(!ds.empty()){
  sort(ds.begin(),ds.end(),[](auto a,auto b){return tie(a.heuristic,a.L,a.x,a.y)<tie(b.heuristic,b.L,b.x,b.y);});
  int cap=1000;bool got=false;int tried=0;
  for(auto d:ds){++tried;Generator genr(g,d.x,d.y,d.L,cap);genr.run();++gen;
   if(!genr.overflow){if(genr.paths.empty()){++dead;return false;}if(!got||genr.paths.size()<best.size()){best=move(genr.paths);got=true;cap=best.size();if(cap==1)break;}}
   if(got&&tried>=30)break;
  }
  if(!got){auto d=ds[0];Generator genr(g,d.x,d.y,d.L,INT32_MAX);genr.run();++gen;best=move(genr.paths);}
 }else{
  int u=-1;for(int i=0;i<g.n;++i)if(g.deg[i]<3){u=i;break;}
  if(u<0){++leaves;if(g.n>=minN){cerr<<"FOUND "<<g.n<<'\n';printG(g);return true;}return false;}
  for(int v=0;v<g.n;++v)if(g.canadd(u,v))best.insert(Edges{{u,v}});
  if(g.n<nmax)best.insert(Edges{{u,g.n}});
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
 for(int u=0;u<n;++u)for(int v=u+1;v<n;++v){int d=cd(u,v,n);vector<int>lens;if(d==s)lens={s-3,s-1};else if(d==s-1)lens={s-2};for(int L:lens){int m=0;for(int i=0;i<s;++i)if(min(cd(i,u,n)+L+cd(i+s,v,n),cd(i,v,n)+L+cd(i+s,u,n))<=s-1)m|=1<<i;candidates.push_back({u,v,L,m});}}
 set<Chords> reps;Chords a;auto rec=[&](auto&& self,int covered,int used)->void{if(covered==all){reps.insert(canon(a,n));return;}int i=0;while(covered>>i&1)++i;for(auto[u,v,L,m]:candidates){int ends=(1<<u)|(1<<v);if((m>>i&1)&&!(covered&m)&&!(used&ends)){a.push_back({u,v,L});self(self,covered|m,used|ends);a.pop_back();}}};rec(rec,0,0);return {reps.begin(),reps.end()};
}
int main(int argc,char**argv){
 if(argc<3){cerr<<"usage: bounded_geodetic79 GIRTH DIAMETER [CASE]\n";return 2;}
 girth=atoi(argv[1]);diam=atoi(argv[2]);assert(girth>=5&&girth%2==1&&diam>=2&&diam<=10);nmax=3*(1<<diam)-2;assert(nmax<=MAXN);
 int cycle=girth;vector<Chords> sk={{}};if(girth>=7&&diam==(girth+3)/2){cycle=girth+3;sk=skeletons(cycle/2);}int which=argc>3?atoi(argv[3]):-1;
 cerr<<"GIRTH "<<girth<<" DIAM "<<diam<<" CYCLE "<<cycle<<" SKELETONS "<<sk.size()<<'\n';
 for(int k=0;k<(int)sk.size();++k){if(which>=0&&which!=k)continue;currentSkel=k;nodes=dead=leaves=gen=0;maxdepth=maxn=0;G g;g.n=cycle;for(int i=0;i<cycle;++i)g.add(i,(i+1)%cycle);for(auto [u,v,L]:sk[k]){int cur=u;for(int l=1;l<L;++l){int w=g.n++;g.add(cur,w);cur=w;}g.add(cur,v);}cerr<<"START "<<k<<" n "<<g.n<<'\n';bool found=solve(g,0);cerr<<"DONE "<<k<<" found "<<found<<" nodes "<<nodes<<" dead "<<dead<<" gen "<<gen<<" leaves "<<leaves<<" maxn "<<maxn<<" maxdepth "<<maxdepth<<'\n';if(found)return 1;}
 return 0;
}
