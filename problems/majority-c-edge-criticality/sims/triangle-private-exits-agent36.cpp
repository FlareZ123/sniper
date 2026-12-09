#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <numeric>
#include <queue>
#include <vector>
using namespace std;
constexpr int MAXS=9, MAXN=32;
struct Comp {int x,y; bool paired; int port;};
struct Opt {vector<Comp> c; array<int,MAXS> inc{};};
struct Partition {array<int,MAXS> col{},base{};int k,singles;};
struct Exact {
 int n,m;vector<pair<int,int>> E;vector<int>d,cap,used,best;vector<vector<pair<int,int>>> adj;int M=-1;
 int disc[MAXN],low[MAXN],timer;uint64_t bridges;
 Exact(int n,vector<pair<int,int>> e):n(n),m(e.size()),E(move(e)),d(n),cap(n),used(n),best(m,-1),adj(n){assert(m<64);for(int i=0;i<m;i++){auto [u,v]=E[i];d[u]++;d[v]++;adj[u].push_back({v,i});adj[v].push_back({u,i});}for(int v=0;v<n;v++)cap[v]=d[v]/2;}
 void dfs(int u,int parent,uint64_t F){disc[u]=low[u]=++timer;for(auto [v,i]:adj[u])if(i!=parent&&!(F>>i&1)){if(!disc[v]){dfs(v,i,F);low[u]=min(low[u],low[v]);if(low[v]>disc[u])bridges|=1ull<<i;}else low[u]=min(low[u],disc[v]);}}
 void evaluate(uint64_t F){memset(disc,0,sizeof(disc));timer=0;bridges=0;int c=0;for(int u=0;u<n;u++)if(!disc[u]){++c;dfs(u,-1,F);}M=max(M,c);for(int i=0;i<m;i++)if(!(F>>i&1)){auto [u,v]=E[i];if(used[u]>cap[u]-(d[u]%2==0)||used[v]>cap[v]-(d[v]%2==0))continue;best[i]=max(best[i],c+int(bridges>>i&1));}}
 void go(int i,uint64_t F){if(i==m){evaluate(F);return;}auto [u,v]=E[i];go(i+1,F);if(used[u]<cap[u]&&used[v]<cap[v]){++used[u];++used[v];go(i+1,F|(1ull<<i));--used[u];--used[v];}}
 bool critical(){for(int i=0;i<m;i++){auto [u,v]=E[i];if(best[i]!=M+(d[u]%2==0&&d[v]%2==0?-1:1))return false;}return true;}
};
struct Search {
 int s; vector<pair<int,int>> S;array<int,MAXS> sd{},d{},adj{};vector<Opt> opts[2];vector<Partition> orig,improved;vector<Comp> comps;int p;
 long long graphs=0,assignments=0,structural=0,origpass=0,slackpass=0,portpass=0,exactpass=0;array<long long,MAXS> profile{};bool stop=false;
 Search(int s):s(s){vector<pair<int,int>> pairs;for(int x=0;x<s;x++)for(int y=x+1;y<s;y++)pairs.emplace_back(x,y);for(auto [x,y]:pairs){Opt o;o.c={{x,y,true,0}};o.inc[x]++;o.inc[y]++;opts[1].push_back(o);}for(int i=0;i<(int)pairs.size();i++)for(int j=i;j<(int)pairs.size();j++){Opt o;auto [x,y]=pairs[i];auto [z,w]=pairs[j];o.c={{x,y,false,0},{z,w,false,1}};for(auto e:o.c){o.inc[e.x]++;o.inc[e.y]++;}opts[0].push_back(o);}}
 void partitions(int i,int k,Partition a){if(i==s){a.k=k;array<int,MAXS+1> cnt{};for(int v=0;v<s;v++)cnt[a.col[v]]++;a.singles=0;for(int j=1;j<=k;j++)a.singles+=(cnt[j]==1);if(a.singles>1)return;for(int v=0;v<s;v++){a.base[v]=0;for(int w=0;w<s;w++)if((adj[v]>>w&1)&&a.col[v]==a.col[w])a.base[v]++;}if(!a.singles)orig.push_back(a);improved.push_back(a);return;}for(int c=0;c<=k+1;c++){a.col[i]=c;partitions(i+1,max(k,c),a);}}
 // Return the baseline port-support contribution at each exit. For a singleton
 // component with two distinct non-A colors, mark the component as infeasible.
 pair<int,int> support(const Comp &e,const Partition &a,bool &invalid){int x=a.col[e.x],y=a.col[e.y];if(x==y)return {1,1};if(x==0)return {1,0};if(y==0)return {0,1};if(!e.paired)invalid=true;return {0,0};}
 bool structural_ok(){for(int v=0;v<s;v++)if(!d[v])return false;
  // Every component of the outside graph must touch the ports.
  int reach=0;for(int v=0;v<s;v++)if(d[v]>sd[v])reach|=1<<v;for(int v=0;v<s;v++)if(reach>>v&1){} // closure below
  for(int step=0;step<s;step++)for(int v=0;v<s;v++)if(reach>>v&1)reach|=adj[v];if(reach!=(1<<s)-1)return false;
  for(int v=0;v<s;v++)if(d[v]%2==0){int h=0,leaf=0;for(int w=0;w<s;w++)if(adj[v]>>w&1){if(d[w]%2==0){h++;if(d[v]!=4||d[w]!=4)return false;for(int z=0;z<s;z++)if(d[z]%2&&(adj[v]>>z&1)&&(adj[w]>>z&1))return false;for(auto e:comps)if(!e.paired&&min(e.x,e.y)==min(v,w)&&max(e.x,e.y)==max(v,w))return false;}if(d[w]==1)leaf++;}if(h&&h+leaf>d[v]/2)return false;}
  // Private exit constraints: each triangle group needs two distinct private
  // outside vertices; a paired component needs both exits private, and a
  // singleton needs at least one private exit.
  array<int,MAXS> owner{};for(auto e:comps){int bit=1<<(e.port/2);owner[e.x]|=bit;owner[e.y]|=bit;}
  int count[3]={};for(int v=0;v<s;v++)for(int i=0;i<3;i++)if(owner[v]==(1<<i))count[i]++;
  for(int i=0;i<3;i++)if(count[i]<2)return false;
  for(auto e:comps){int b=1<<(e.port/2);bool x=owner[e.x]==b,y=owner[e.y]==b;if(e.paired?!(x&&y):!(x||y))return false;}
  return true;}
 int base_value(){int best=0;for(auto &a:orig){if(a.k<=best)continue;array<int,MAXS> count=a.base;bool invalid=false;for(auto e:comps){auto [x,y]=support(e,a,invalid);if(invalid)break;count[e.x]+=x;count[e.y]+=y;}if(invalid)continue;bool ok=true;for(int v=0;v<s;v++)if(2*count[v]<d[v]){ok=false;break;}if(ok)best=a.k;}return 1+best;}
 bool no_double_slack(int m){
  for(auto &a:orig){if(a.k!=m-1)continue;array<int,MAXS> count=a.base;bool invalid=false;int forced=0;vector<Comp> optional;
   for(auto e:comps){auto [x,y]=support(e,a,invalid);if(invalid)break;count[e.x]+=x;count[e.y]+=y;if(a.col[e.x]==a.col[e.y]&&a.col[e.x]!=0){if(e.paired)optional.push_back(e);}else forced|=1<<(e.port/2);}
   if(invalid)continue;bool ok=true;array<int,MAXS> slack{};for(int v=0;v<s;v++){slack[v]=count[v]-(d[v]+1)/2;if(slack[v]<0){ok=false;break;}}if(!ok)continue;
   if(__builtin_popcount((unsigned)forced)>=2)return false;
   if(forced){for(auto e:optional)if(slack[e.x]&&slack[e.y])return false;}
   else for(int i=0;i<(int)optional.size();i++)for(int j=i+1;j<(int)optional.size();j++){auto x=optional[i],y=optional[j];auto t=slack;if(--t[x.x]>=0&&--t[x.y]>=0&&--t[y.x]>=0&&--t[y.y]>=0)return false;}
  }return true;
 }
 bool port_improvements(int target){int found=0;for(auto &a:improved){if(a.k!=target)continue;array<int,MAXS> count=a.base;int invalid=0;array<pair<int,int>,6> old{};for(int j=0;j<(int)comps.size();j++){auto e=comps[j];bool b=false;old[j]=support(e,a,b);if(b)invalid|=1<<j;count[e.x]+=old[j].first;count[e.y]+=old[j].second;}if(__builtin_popcount((unsigned)invalid)>1)continue;int bad=0;for(int v=0;v<s;v++)if(2*count[v]<d[v])bad|=1<<v;
   for(int j=0;j<(int)comps.size();j++){auto e=comps[j];int x=e.x,y=e.y,cx=a.col[x],cy=a.col[y];if(cx==cy||invalid&~(1<<j)||bad&~((1<<x)|(1<<y)))continue;auto [ox,oy]=old[j];int bx=count[x]-ox,by=count[y]-oy;auto ok=[&](int nx,int ny){return 2*(bx+nx)>=d[x]&&2*(by+ny)>=d[y];};
    if(!e.paired){if((cx&&ok(1,0))||(cy&&ok(0,1)))found|=1<<e.port;}
    else{if((cy&&ok(0,1))||(!cy&&cx&&ok(1,1)))found|=1<<e.port;if((cx&&ok(1,0))||(!cx&&cy&&ok(1,1)))found|=1<<(e.port+1);}
   }if(found==63)return true;
  }return false;}
 vector<pair<int,int>> edges(){vector<pair<int,int>> E={{0,1},{1,2},{2,0}};for(int i=0;i<6;i++)E.emplace_back(i/2,3+i);for(auto [u,v]:S)E.emplace_back(9+u,9+v);for(auto e:comps){int u=3+e.port;if(e.paired){E.emplace_back(u,u+1);E.emplace_back(u,9+e.x);E.emplace_back(u+1,9+e.y);}else{E.emplace_back(u,9+e.x);E.emplace_back(u,9+e.y);}}return E;}
 void test(){++assignments;if(!structural_ok())return;++structural;int m=base_value();if(m<2||m>(s+1)/2)return;++origpass;profile[m]++;if(!no_double_slack(m))return;++slackpass;if(!port_improvements(m))return;++portpass;auto E=edges();Exact ex(s+9,E);ex.go(0,0);if(!ex.critical())return;++exactpass;cout<<"WITNESS n="<<s+9<<" M="<<ex.M<<" E=";for(auto [u,v]:E)cout<<u<<","<<v<<";";cout<<" values=";for(int v:ex.best)cout<<v<<",";cout<<endl;}
 void assign(int i,int start){if(i==3){test();return;}bool pair=i<p;for(int j=start;j<(int)opts[pair].size();j++){auto &o=opts[pair][j];bool ok=true;for(int v=0;v<s;v++)if(d[v]+o.inc[v]>4){ok=false;break;}if(!ok)continue;for(int v=0;v<s;v++)d[v]+=o.inc[v];for(auto c:o.c){c.port+=2*i;comps.push_back(c);}assign(i+1,(i+1<p)==pair?j:0);for(int k=0;k<(int)o.c.size();k++)comps.pop_back();for(int v=0;v<s;v++)d[v]-=o.inc[v];}}
 void graph(vector<pair<int,int>> e){S=move(e);sd.fill(0);adj.fill(0);for(auto [u,v]:S){sd[u]++;sd[v]++;adj[u]|=1<<v;adj[v]|=1<<u;}for(int v=0;v<s;v++)if(sd[v]>4)return;++graphs;orig.clear();improved.clear();partitions(0,0,Partition{});sort(orig.begin(),orig.end(),[](auto &a,auto &b){return a.k>b.k;});d=sd;for(p=0;p<=3;p++)assign(0,0);}
 void report(){cerr<<"s="<<s<<" graphs="<<graphs<<" assignments="<<assignments<<" structural="<<structural<<" basepass="<<origpass<<" slackpass="<<slackpass<<" portpass="<<portpass<<" critical="<<exactpass<<" profile=";for(int i=0;i<MAXS;i++)if(profile[i])cerr<<i<<":"<<profile[i]<<",";cerr<<endl;}
};
// Exhaust all simple labeled outside graphs, quotienting by the orbit under
// adjacent vertex transpositions. The transpositions generate S_s. This is
// deliberately independent of any graph-atlas library.
void all_outside(Search &search){
 int s=search.s;assert(s>=1&&s<=7);vector<pair<int,int>> edges;int pos[MAXS][MAXS]{};
 for(int u=0;u<s;u++)for(int v=u+1;v<s;v++){pos[u][v]=pos[v][u]=edges.size();edges.emplace_back(u,v);}
 int m=edges.size();uint32_t limit=1u<<m;vector<uint8_t> seen(limit,0);vector<vector<uint32_t>> map(s-1,vector<uint32_t>(m));
 for(int a=0;a<s-1;a++)for(int j=0;j<m;j++){auto [u,v]=edges[j];auto f=[&](int x){return x==a?a+1:x==a+1?a:x;};map[a][j]=1u<<pos[f(u)][f(v)];}
 for(uint32_t mask=0;mask<limit;mask++){
  if(seen[mask])continue;array<int,MAXS>d{};vector<pair<int,int>> e;bool valid=true;
  for(int j=0;j<m;j++)if(mask>>j&1){auto [u,v]=edges[j];if(++d[u]>4||++d[v]>4){valid=false;break;}e.push_back(edges[j]);}
  if(!valid)continue;
  vector<uint32_t> orbit{mask};seen[mask]=1;
  for(size_t h=0;h<orbit.size();h++)for(int a=0;a<s-1;a++){uint32_t y=0,x=orbit[h];while(x){int j=__builtin_ctz(x);x&=x-1;y|=map[a][j];}if(!seen[y]){seen[y]=1;orbit.push_back(y);}}
  search.graph(move(e));
 }
}
int main(int argc,char**argv){int s=argc>1?atoi(argv[1]):3;Search search(s);if(argc>2&&string(argv[2])=="--all")all_outside(search);else{int m;while(cin>>m){vector<pair<int,int>> e(m);for(auto &[u,v]:e)cin>>u>>v;search.graph(move(e));}}search.report();}
