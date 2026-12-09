// Independent width-three verification. C++17; no external headers.
#include <algorithm>
#include <array>
#include <cassert>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using P=pair<int,int>; using G=vector<vector<int>>; using ll=long long;
const int L=120,N=240;
const array<string,2> B={"303132343010242101343230313424010242313034323101424010323431303242101324101232404143424010323401323010424143404232101323","303132343010242101343230313424010242313034323101424310424101323034313242010423010232414340424101323010424341404232101323"};
char color(int a,int phase=0){char c=B.at(a/L).at(a%L);return phase&&c>='3'?char('3'+'4'-c):c;}
G grid(int n){G g(n);for(int x=0;x<n;x++){if(x>=3)g[x].push_back(x-3);if(x+3<n)g[x].push_back(x+3);if(x%3>0)g[x].push_back(x-1);if(x%3<2)g[x].push_back(x+1);}return g;}
struct A{int v,da,db;};
int id(int a,int b,int g){return 2*(N*a+b)+g;}
array<int,3> de(int z){return {z/(2*N),z/2%N,z%2};}
struct Sync{
 vector<vector<A>> g;vector<int> comp,D,X,Y,E;int exceptional=-1;
 Sync():g(2*N*N),comp(g.size(),-1),D(g.size()),X(g.size()),Y(g.size()){
  vector<vector<P>> adj(N);G base=grid(L);
  for(int x=0;x<N;x++){for(int y:base[x%L])adj[x].emplace_back(x/L*L+y,0);for(int t=0;t<2;t++){if(x%L<3)adj[x].emplace_back(t*L+L-3+x%3,-1);if(x%L>=L-3)adj[x].emplace_back(t*L+x%3,1);}}
  vector<int> states;for(int z=0;z<(int)g.size();z++){auto [a,b,r]=de(z);if(color(a)!=color(b,r))continue;states.push_back(z);for(auto [c,i]:adj[a])for(auto [d,j]:adj[b]){int s=(r+i+j+2)%2;if(color(c)==color(d,s))g[z].push_back({id(c,d,s),i,j});}}
  int nc=0,ordinary=0;for(int z:states)if(comp[z]<0){vector<int> q{z};comp[z]=nc;bool bad=false;int minx=0,maxx=0,miny=0,maxy=0;
   for(size_t k=0;k<q.size();k++){int v=q[k];for(auto [u,a,b]:g[v]){if(comp[u]<0){comp[u]=nc;D[u]=D[v]+b-a;X[u]=X[v]+a;Y[u]=Y[v]+b;q.push_back(u);}else{assert(comp[u]==nc&&D[u]==D[v]+b-a);if(X[u]!=X[v]+a||Y[u]!=Y[v]+b)bad=true;}}minx=min(minx,X[v]);maxx=max(maxx,X[v]);miny=min(miny,Y[v]);maxy=max(maxy,Y[v]);}
   if(bad){assert(exceptional<0);exceptional=nc;E=q;}else ordinary=max({ordinary,maxx-minx,maxy-miny});nc++;}
  assert(states.size()==23280&&nc==2453&&E.size()==4012&&ordinary==1);
  int p=D[id(0,0,0)];for(int a=0;a<N;a++){int z=id(a,a,0);assert(comp[z]==exceptional&&D[z]==p);}for(int z:E)D[z]-=p;
  for(int z:E){auto [a,b,r]=de(z);assert(abs(D[z])<=1&&comp[id(b,a,r)]==exceptional&&D[id(b,a,r)]==-D[z]);assert((r-D[z]+2)%2==0);}
  vector<int> pot(g.size(),9999);int cz=0,maxz=0;auto zero=[&](int z){auto [a,b,r]=de(z);return D[z]!=0?r==1:(a/L==b/L&&a!=b&&r==0);};
  for(int z:E)if(zero(z)&&pot[z]==9999){pot[z]=0;vector<int> q{z};int lo=0,hi=0;for(size_t k=0;k<q.size();k++){int v=q[k];lo=min(lo,pot[v]);hi=max(hi,pot[v]);for(auto [u,a,b]:g[v])if(zero(u)){int p=pot[v]+a;if(pot[u]==9999)pot[u]=p,q.push_back(u);else assert(pot[u]==p);}}cz++;maxz=max(maxz,hi-lo);}
  assert(cz==110&&maxz==1);cout<<"abstract states="<<states.size()<<" components="<<nc<<" E="<<E.size()<<" ordinary/zero spans="<<ordinary<<"/"<<maxz<<"; odd d impossible"<<endl;
 }
};
// Simple colored-coordinate path in undirected graph. Terminals carry no labels.
// Independent lowlink implementation: follow the DFS tree path T to S and
// identify separating ancestors by each child's low-link. Recompute after bans.
ll calls=0,visits=0;
struct Solver{
 const G& g;const vector<P>& lab;int m,S,T,n;vector<vector<int>> occ;vector<int> ban,undo,seen,pa,tin,low,dp,first;int stamp=0,clk=0;
 Solver(const G&g_,const vector<P>&l,int n_):g(g_),lab(l),m(l.size()),S(m),T(m+1),n(n_),occ(n),ban(m+2),seen(m+2),pa(m+2),tin(m+2),low(m+2),dp(m+2),first(n){for(int i=0;i<m;i++){auto [a,b]=lab[i];assert(a!=b);occ[a].push_back(i);occ[b].push_back(i);}}
 void hide(int x){if(!ban[x])ban[x]=1,undo.push_back(x);}
 void restore(size_t z){while(undo.size()>z){ban[undo.back()]=0;undo.pop_back();}}
 bool bfs(){++stamp;vector<int> q{S};seen[S]=stamp;pa[S]=-1;for(size_t k=0;k<q.size();k++){int v=q[k];visits++;for(int u:g[v])if(!ban[u]&&seen[u]!=stamp){seen[u]=stamp;pa[u]=v;if(u==T)return true;q.push_back(u);}}return false;}
 void dfs(int v,int p){dp[v]=p;tin[v]=low[v]=++clk;for(int u:g[v])if(!ban[u]&&u!=p){if(!tin[u]){dfs(u,v);low[v]=min(low[v],low[u]);}else low[v]=min(low[v],tin[u]);}}
 bool prune(){fill(tin.begin(),tin.end(),0);clk=0;dfs(S,-1);assert(tin[T]);vector<int> mandatory;for(int c=T;dp[c]!=-1;c=dp[c]){int p=dp[c];if(p!=S&&low[c]>=tin[p])mandatory.push_back(p);}fill(first.begin(),first.end(),-1);for(int v:mandatory)for(int a:{lab[v].first,lab[v].second}){if(first[a]>=0&&first[a]!=v)return false;first[a]=v;}for(int v:mandatory)for(int a:{lab[v].first,lab[v].second})for(int w:occ[a])if(w!=v)hide(w);return true;}
 int weight(int v){return occ[lab[v].first].size()+occ[lab[v].second].size();}
 bool search(){calls++;size_t mark=undo.size();if(!bfs())return false;fill(first.begin(),first.end(),-1);int conflict=-1;for(int v=pa[T];v!=S;v=pa[v])for(int a:{lab[v].first,lab[v].second}){if(first[a]<0)first[a]=v;else{int u=weight(v)>weight(first[a])?v:first[a];if(conflict<0||weight(u)>weight(conflict))conflict=u;}}if(conflict<0)return true;
  if(!prune()){restore(mark);return false;}if(undo.size()!=mark){bool ok=search();restore(mark);return ok;}
  hide(conflict);if(search()){restore(mark);return true;}restore(mark);for(int a:{lab[conflict].first,lab[conflict].second})for(int v:occ[a])if(v!=conflict)hide(v);bool ok=search();restore(mark);return ok;
 }
};
void mismatch(const Sync&s){int cases=0;for(int a=0;a<8;a++)for(int b=0;b<32;b++)if(((a>>1)^(b>>2))&1){vector<P> lab;vector<P> zz;map<P,int> ids;for(int i=0;i<3;i++)for(int z:s.E){auto [u,v,r]=de(z);int j=i+1+s.D[z];if(u/L!=((a>>i)&1)||v/L!=((b>>j)&1))continue;if((i==0&&u%L<L-3)||(i==2&&u%L>=3))continue;ids[{i,z}]=lab.size();lab.emplace_back(i*L+u%L,(3+j)*L+v%L);zz.emplace_back(i,z);}int m=lab.size();G g(m+2);auto edge=[&](int x,int y){g[x].push_back(y);g[y].push_back(x);};for(int k=0;k<m;k++){auto [i,z]=zz[k];if(i==0)edge(m,k);if(i==2)edge(m+1,k);for(auto [w,d,e]:s.g[z]){auto it=ids.find({i+d,w});if(it!=ids.end()&&k<it->second)edge(k,it->second);}}Solver sol(g,lab,8*L);assert(!sol.search());cases++;}assert(cases==128);cout<<"mismatch cases="<<cases<<" calls="<<calls<<endl;}
struct Test{
 const Sync&s;string w;int n;G base;vector<char> col;vector<P> lab;G pg;vector<int> ids;
 Test(const Sync&ss,string w_,int d=-1,int R=-1):s(ss),w(w_),n(w.size()*L),base(grid(n)),col(n),ids(n*n,-1){for(int x=0;x<n;x++)col[x]=color((w[x/L]-'0')*L+x%L,(x/L)%2);for(int x=0;x<n;x++)for(int y:base[x])assert(col[x]!=col[y]);
 for(int x=0;x<n;x++){int i=x/L;if(d>=0&&i>R)break;for(int y=0;y<n;y++)if(x!=y&&col[x]==col[y]){if(d>=0){int j=y/L;if(abs(j-i-d)>1)continue;int z=id((w[i]-'0')*L+x%L,(w[j]-'0')*L+y%L,(j-i+2*n)%2);if(s.comp[z]!=s.exceptional||j-i-s.D[z]!=d)continue;}ids[x*n+y]=lab.size();lab.emplace_back(x,y);}}
 pg.resize(lab.size());for(int t=0;t<(int)lab.size();t++){auto [x,y]=lab[t];for(int u:base[x])for(int v:base[y]){int z=ids[u*n+v];if(z>=0)pg[t].push_back(z);}}
 }
 ll run(int d=-1,int R=-1,bool compress=true){int m=lab.size();vector<int> seen(m),keep(m),local(m,-1);ll trials=0;
  for(int a=0;a<m;a++)if(!seen[a]){vector<int> q{a};seen[a]=1;set<int> left,right;for(size_t i=0;i<q.size();i++){int v=q[i];left.insert(lab[v].first);right.insert(lab[v].second);for(int u:pg[v])if(!seen[u])seen[u]=1,q.push_back(u);}vector<P> mids;for(int x:left)for(int y:base[x])if(right.count(y))mids.emplace_back(x,y);if(mids.empty())continue;
   vector<P> labs;for(int v:q){int i=lab[v].first/L;keep[v]=d<0||!compress||i<=R-d+2||i>=d-2;if(keep[v]){local[v]=labs.size();labs.push_back(lab[v]);}}
   int k=labs.size();G g(k+2);for(int v:q)if(keep[v])for(int u:pg[v])if(keep[u])g[local[v]].push_back(local[u]);
   for(int v:q)if(!keep[v]&&local[v]==-1){vector<int> t{v};local[v]=-2;set<int> boundary;for(size_t j=0;j<t.size();j++)for(int u:pg[t[j]]){if(keep[u])boundary.insert(local[u]);else if(local[u]==-1)local[u]=-2,t.push_back(u);}for(int x:boundary)for(int y:boundary)if(x!=y)g[x].push_back(y);}
   for(int j=0;j<k;j++){sort(g[j].begin(),g[j].end());g[j].erase(unique(g[j].begin(),g[j].end()),g[j].end());}
   for(auto [x,y]:mids){trials++;for(int v:q)if(lab[v].first==x||lab[v].second==y)assert(keep[v]);for(int v:g[k])g[v].pop_back();for(int v:g[k+1])g[v].pop_back();g[k].clear();g[k+1].clear();Solver sol(g,labs,n);for(int j=0;j<k;j++){auto [u,v]=labs[j];if(u==y||v==x)sol.hide(j);else if(v==y)g[j].push_back(k),g[k].push_back(j);else if(u==x)g[j].push_back(k+1),g[k+1].push_back(j);}if(sol.search()){cerr<<"BAD "<<w<<" d="<<d<<" R="<<R<<" mid="<<x<<","<<y<<endl;abort();}}
  }return trials;
 }
};
string D(string a){string r;for(char x:a)for(char y:string("0120212012102120210"))r+=char('0'+(x+y-2*'0')%3);return r;}
string h(string a){string r;for(char c:a)r+=array<string,3>{"11011001","11001001","00011000"}[c-'0'];return r;}
set<string> F(int n){set<string> r;for(char a='0';a<='2';a++)for(char b='0';b<='2';b++)if(a!=b){string w=h(D(string{a,b}));for(int i=0;i+n<=(int)w.size();i++)r.insert(w.substr(i,n));}return r;}
void jobs(const Sync&s,int begin,int end){int cnt=0;ll trials=0;for(string w:F(4)){if(cnt>=begin&&cnt<end){trials+=Test(s,w).run();cout<<"four "<<cnt<<" "<<w<<" calls="<<calls<<" visits="<<visits<<endl;}cnt++;}assert(cnt==12);vector<tuple<int,int,string>> J;for(auto w:F(5))J.emplace_back(2,1,w);for(int d=2;d<=32;d+=2)for(int R=max(2,d-2);R<=3*d/4+17;R++)for(string w:F(R+d+2))if(w.substr(1,R-1)==w.substr(d+1,R-1))J.emplace_back(d,R,w);assert(J.size()==89);for(auto [d,R,w]:J){bool dominated=false;for(auto [e,Q,v]:J)if(e==d&&Q>R&&v.find(w)!=string::npos)dominated=true;if(dominated)continue;if(cnt>=begin&&cnt<end){trials+=Test(s,w,d,R).run(d,R);cout<<"target "<<cnt<<" "<<d<<","<<R<<" "<<w<<" calls="<<calls<<" visits="<<visits<<endl;}cnt++;}assert(cnt==48);cout<<"job count="<<cnt<<", selected middle-edge trials="<<trials<<endl;}
void small(int cols,int colors){int n=3*cols;G adj=grid(n);vector<vector<vector<int>>> buckets(n);vector<int> path;function<void(int,int)> walk=[&](int x,int mask){path.push_back(x);if(path.size()%2==0&&path.front()<path.back())buckets[*max_element(path.begin(),path.end())].push_back(path);for(int y:adj[x])if(!(mask&(1<<y)))walk(y,mask|(1<<y));path.pop_back();};for(int x=0;x<n;x++)walk(x,1<<x);vector<int> c(n);ll total=0;function<void(int,int)> rec=[&](int i,int used){if(i==n){total++;return;}for(int x=0;x<min(colors,used+1);x++){c[i]=x;bool bad=false;for(auto&p:buckets[i]){int k=p.size()/2;bool eq=true;for(int j=0;j<k;j++)if(c[p[j]]!=c[p[j+k]]){eq=false;break;}if(eq){bad=true;break;}}if(!bad)rec(i+1,max(used,x+1));}};rec(0,0);cout<<"small "<<cols<<"x3, colors="<<colors<<" solutions="<<total<<endl;assert(total==(cols==3?4:0));}
int main(int argc,char**argv){Sync s;mismatch(s);small(2,3);small(3,4);small(4,4);jobs(s,argc>1?stoi(argv[1]):0,argc>2?stoi(argv[2]):48);cout<<"PASS independent reduced width-three certificate"<<endl;}
