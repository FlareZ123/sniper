#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <numeric>
#include <vector>
#include <sstream>
using namespace std;
constexpr int MAXS=12, MAXN=32;
#include "triangle-exact.inc"
struct Comp {int x,y; bool paired; int port;};
struct Scenario {array<int,MAXS> same{}, budget{};};
struct Index {
 int s=0; vector<Scenario> cases; vector<uint64_t> lut[MAXS]; int words=0;
 void build(int n,const array<int,MAXS>& inc){s=n;words=(cases.size()+63)/64;for(int v=0;v<s;v++){lut[v].assign((1<<s)*words,0);for(int a=0;a<(1<<s);a++)if(!(a>>v&1)&&__builtin_popcount((unsigned)a)+inc[v]<=4){for(size_t i=0;i<cases.size();i++){auto &c=cases[i];int diff=__builtin_popcount((unsigned)(a&~c.same[v]))-__builtin_popcount((unsigned)(a&c.same[v]));if(diff<=c.budget[v])lut[v][a*words+i/64]|=1ull<<(i%64);}}}cases.clear();cases.shrink_to_fit();}
 bool feasible(const array<int,MAXS>& a,int prefix=-1) const {if(prefix<0)prefix=s;if(!words)return false;array<const uint64_t*,MAXS> ptr;for(int v=0;v<prefix;v++)ptr[v]=lut[v].data()+a[v]*words;for(int i=0;i<words;i++){uint64_t x=~0ull;for(int v=0;v<prefix&&x;v++)x&=ptr[v][i];if(x)return true;}return false;}
};
struct Search {
 int s,p,q,full,maxM; vector<int> masks; vector<Comp> comps; array<int,MAXS> inc{},adj{},d{},col{},same{}; Index original[MAXS],bad[MAXS],improved[MAXS][6];
 long long graphs=0,structural=0,portpass=0,critical=0,pruned=0; array<array<int,6>,MAXS> order{};
 Search(int n,int np,vector<int> a):s(n),p(np),q(6-p),full((1<<s)-1),maxM((s+1)/2),masks(move(a)){
  while((int)masks.size()<s)masks.push_back(0);
  sort(masks.begin(),masks.end(),[](int a,int b){int x=__builtin_popcount((unsigned)a),y=__builtin_popcount((unsigned)b);return x!=y?x>y:a<b;});
  for(int v=0;v<s;v++)inc[v]=d[v]=__builtin_popcount((unsigned)masks[v]);
  int t=0;for(int g=0;g<3;g++)for(int j=0;j<(g<p?1:2);j++){vector<int>x;for(int v=0;v<s;v++)if(masks[v]>>t&1)x.push_back(v);assert(x.size()==2);comps.push_back({x[0],x[1],g<p,2*g+j});t++;}
  partitions(0,0);
  for(int m=0;m<=s/2+1;m++){iota(order[m].begin(),order[m].end(),0);sort(order[m].begin(),order[m].end(),[&](int a,int b){return improved[m][a].cases.size()<improved[m][b].cases.size();});original[m].build(s,inc);bad[m].build(s,inc);for(int w=0;w<6;w++)improved[m][w].build(s,inc);}
 }
 void put(Index &idx,array<int,MAXS> sup){Scenario sc;sc.same=same;for(int v=0;v<s;v++)sc.budget[v]=2*sup[v]-inc[v];idx.cases.push_back(sc);}
 void partitions(int v,int k){if(k>max(maxM,s/2))return;if(v<s){for(int c=0;c<=k+1;c++){col[v]=c;partitions(v+1,max(k,c));}return;}
  int cnt[MAXS+1]={};for(int w=0;w<s;w++)cnt[col[w]]++;int singles=0;for(int c=1;c<=k;c++)singles+=(cnt[c]==1);if(singles>1)return;
  for(int v=0;v<s;v++){same[v]=0;for(int w=0;w<s;w++)if(col[v]==col[w])same[v]|=1<<w;}
  array<int,MAXS> sup{};array<pair<int,int>,6> support{};int forced=0,invalid=0;vector<int> optional;
  for(int j=0;j<q;j++){auto e=comps[j];int x=col[e.x],y=col[e.y];int u=0,v=0;if(x==y)u=v=1;else if(!x)u=1;else if(!y)v=1;else if(!e.paired)invalid|=1<<j;support[j]={u,v};sup[e.x]+=u;sup[e.y]+=v;if(x==y&&x){if(e.paired)optional.push_back(j);}else forced|=1<<(e.port/2);}
  if(!singles&&!invalid&&k+1<=s/2+1){put(original[k+1],sup);if(__builtin_popcount((unsigned)forced)>=2)put(bad[k+1],sup);else if(forced){for(int j:optional){auto e=comps[j];auto t=sup;t[e.x]--;t[e.y]--;put(bad[k+1],t);}}else for(int i=0;i<(int)optional.size();i++)for(int j=i+1;j<(int)optional.size();j++){auto a=comps[optional[i]],b=comps[optional[j]];auto t=sup;t[a.x]--;t[a.y]--;t[b.x]--;t[b.y]--;put(bad[k+1],t);}}
  if(k<2)return;
  for(int j=0;j<q;j++){auto e=comps[j];int x=e.x,y=e.y,cx=col[x],cy=col[y];if(cx==cy||invalid&~(1<<j))continue;auto [ox,oy]=support[j];auto check=[&](int w,int B,int nx,int ny){if(!B)return;for(int h=0;h<q;h++)if(comps[h].port/2!=e.port/2){auto f=comps[h];if(!col[f.x]||col[f.x]==B||col[f.x]!=col[f.y])return;}auto t=sup;t[x]+=nx-ox;t[y]+=ny-oy;put(improved[k][w],t);};
   if(!e.paired){check(e.port,cx,1,0);check(e.port,cy,0,1);}else{check(e.port,cy,0,1);if(!cy)check(e.port,cx,1,1);check(e.port+1,cx,1,0);if(!cx)check(e.port+1,cy,1,1);}
  }
 }
 bool structure(){for(int v=0;v<s;v++)if(!d[v])return false;
  int reach=0;for(int v=0;v<s;v++)if(inc[v])reach|=1<<v;
  for(int i=0;i<s;i++)for(int v=0;v<s;v++)if(reach>>v&1)reach|=adj[v];if(reach!=full)return false;
  int even=0,leaf=0;for(int v=0;v<s;v++){if(d[v]%2==0)even|=1<<v;if(d[v]==1)leaf|=1<<v;}
  for(int v=0;v<s;v++)if(even>>v&1){int h=adj[v]&even;if(!h)continue;if(d[v]!=4||__builtin_popcount((unsigned)(h|(adj[v]&leaf)))>2)return false;for(int t=h;t;t&=t-1){int w=__builtin_ctz(t);if((adj[v]&adj[w]&~even)||(masks[v]&masks[w]&~((1<<p)-1)))return false;}}
  for(int v=0;v+1<s;v++)if(masks[v]==masks[v+1]){int x=adj[v]&~((1<<v)|(1<<(v+1))),y=adj[v+1]&~((1<<v)|(1<<(v+1)));if(x>y)return false;}
  return true;}
 void test(){++graphs;if(!structure())return;++structural;int m=0;for(int k=maxM;k>=2;k--){bool ok=true;for(int w=0;w<6;w++)if(!improved[k][w].feasible(adj)){ok=false;break;}if(!ok)continue;if(!original[k].feasible(adj)||bad[k].feasible(adj))continue;bool larger=false;for(int l=k+1;l<=s/2+1;l++)if(original[l].feasible(adj)){larger=true;break;}if(larger)continue;m=k;break;}if(!m)return;++portpass;
  vector<pair<int,int>> E={{0,1},{1,2},{2,0}};for(int i=0;i<6;i++)E.emplace_back(i/2,3+i);for(int u=0;u<s;u++)for(int v=u+1;v<s;v++)if(adj[u]>>v&1)E.emplace_back(9+u,9+v);for(auto e:comps){int u=3+e.port;if(e.paired){E.emplace_back(u,u+1);E.emplace_back(u,9+e.x);E.emplace_back(u+1,9+e.y);}else{E.emplace_back(u,9+e.x);E.emplace_back(u,9+e.y);}}
  Exact ex(s+9,E);ex.go(0,0);if(!ex.critical())return;++critical;cout<<"WITNESS n="<<s+9<<" M="<<ex.M<<" E=";for(auto [u,v]:E)cout<<u<<","<<v<<";";cout<<" values=";for(int v:ex.best)cout<<v<<",";cout<<endl;
 }
 bool rowok(int u){
  if(!d[u])return false;
  if(u>0&&masks[u-1]==masks[u]&&(adj[u-1]&~((1<<u)|(1<<(u-1))))>(adj[u]&~((1<<u)|(1<<(u-1)))))return false;
  if(d[u]%2==0){int h=0,l=0;for(int v=0;v<u;v++)if(adj[u]>>v&1){if(d[v]%2==0){if(d[u]!=4||d[v]!=4||(masks[u]&masks[v]&~((1<<p)-1)))return false;h++;for(int w=0;w<=u;w++)if(d[w]%2&&(adj[u]&adj[v]&(1<<w)))return false;}if(d[v]==1)l++;}if(h&&h+l>2)return false;}
  return true;
 }
 int feasible_prefix(int u,int mm){
  int result=0;
  for(int m=2;m<=maxM;m++)if(mm>>m&1){bool ok=original[m].feasible(adj,u);if(ok)for(int w:order[m])if(!improved[m][w].feasible(adj,u)){ok=false;break;}if(ok)result|=1<<m;}
  return result;
 }
 void row(int u,int v,int mm=-1){if(u==s){test();return;}if(v==s||d[u]==4){if(rowok(u)){int next=mm;if(u>=1&&u+1<s)next=feasible_prefix(u+1,mm);if(next)row(u+1,u+2,next);else pruned++;}return;}row(u,v+1,mm);if(d[v]<4){d[u]++;d[v]++;adj[u]|=1<<v;adj[v]|=1<<u;row(u,v+1,mm);adj[u]^=1<<v;adj[v]^=1<<u;d[u]--;d[v]--;}}
};
int main(int argc,char**argv){int s=atoi(argv[1]);assert(s>=6&&s<=MAXS);string line;long long G=0,S=0,P=0,C=0;int t=0;while(getline(cin,line)){if(line.empty())continue;vector<int>a;int p,x;stringstream in(line);in>>p;while(in>>x)a.push_back(x);Search z(s,p,a);z.row(0,1);G+=z.graphs;S+=z.structural;P+=z.portpass;C+=z.critical;cerr<<"pattern="<<++t<<" p="<<p<<" masks="<<a.size()<<" graphs="<<z.graphs<<" structural="<<z.structural<<" pruned="<<z.pruned<<" survivors="<<z.portpass<<" critical="<<z.critical<<endl;}cerr<<"TOTAL s="<<s<<" patterns="<<t<<" graphs="<<G<<" structural="<<S<<" survivors="<<P<<" critical="<<C<<endl;}
