// Exact conditional density blocks for product uniform parity holes.
// Included after the A36 data declarations. No floating-point arithmetic.
#include <array>
#include <queue>
#include <string>
#include <unordered_map>
#include <climits>
namespace hd27 {
using Block=pair<int,int>;
struct Edge{int i,j,h,k;};
struct Arc{int v,rev,c;};
struct Flow{
 vector<vector<Arc>>g;vector<int>d,it;
 Flow(int n):g(n),d(n),it(n){}
 void add(int u,int v,int c){Arc a{v,(int)g[v].size(),c},b{u,(int)g[u].size(),0};g[u].push_back(a);g[v].push_back(b);}
 bool bfs(int s,int t){fill(d.begin(),d.end(),-1);queue<int>q;q.push(s);d[s]=0;while(!q.empty()){int u=q.front();q.pop();for(auto a:g[u])if(a.c&&d[a.v]<0)d[a.v]=d[u]+1,q.push(a.v);}return d[t]>=0;}
 int dfs(int u,int t,int w){if(u==t)return w;for(int &i=it[u];i<(int)g[u].size();i++){auto&a=g[u][i];if(a.c&&d[a.v]==d[u]+1){int z=dfs(a.v,t,min(a.c,w));if(z){a.c-=z;g[a.v][a.rev].c+=z;return z;}}}return 0;}
 int maxflow(int s,int t){int z=0;while(bfs(s,t)){fill(it.begin(),it.end(),0);while(int k=dfs(s,t,INT_MAX))z+=k;}return z;}
};
vector<vector<int>> tuples(const vector<int>&dims){int n=accumulate(dims.begin(),dims.end(),1,multiplies<int>());vector<vector<int>>r(n,vector<int>(dims.size()));for(int i=0;i<n;i++){int j=i;for(int k=0;k<(int)dims.size();k++){r[i][k]=j%dims[k];j/=dims[k];}}return r;}
vector<vector<int>> relation(const vector<int>&a,const vector<int>&b,const vector<Edge>&edges){auto A=tuples(a),B=tuples(b);vector<vector<int>>g(A.size());for(int i=0;i<(int)A.size();i++)for(int j=0;j<(int)B.size();j++){bool ok=true;for(auto e:edges)if(A[i][e.i]>=e.h&&B[j][e.j]>=e.k){ok=false;break;}if(ok)g[i].push_back(j);}return g;}
// Greedy maximum-density decomposition, via exact Dinkelbach cuts.
vector<Block> denseBlocks(const vector<vector<int>>&g,int nb){int na=g.size();vector<char>al(na,1),bl(nb,1);vector<Block>out;int sa=na,sb=nb;
 while(sa){
  vector<int>isolated;for(int i=0;i<na;i++)if(al[i]){bool ok=false;for(int j:g[i])if(bl[j]){ok=true;break;}if(!ok)isolated.push_back(i);}
  if(!isolated.empty()){out.push_back({(int)isolated.size(),0});for(int i:isolated)al[i]=0;sa-=isolated.size();continue;}
  vector<int>x,y;int p=0,q=1;
  for(;;){int s=na+nb,t=s+1;Flow f(t+1);int inf=q*sa+p*sb+1;
   for(int i=0;i<na;i++)if(al[i]){f.add(s,i,q);for(int j:g[i])if(bl[j])f.add(i,na+j,inf);}
   for(int j=0;j<nb;j++)if(bl[j])f.add(na+j,t,p);
   int z=f.maxflow(s,t);if(z==q*sa){assert(!x.empty()&&!y.empty());break;}
   x.clear();y.clear();for(int i=0;i<na;i++)if(al[i]&&f.d[i]>=0)x.push_back(i);
   for(int j=0;j<nb;j++)if(bl[j]&&f.d[na+j]>=0)y.push_back(j);
   assert(!x.empty()&&!y.empty()&&q*(int)x.size()>p*(int)y.size());int gg=gcd(x.size(),y.size());p=x.size()/gg;q=y.size()/gg;
  }
  out.push_back({(int)x.size(),(int)y.size()});for(int i:x)al[i]=0;for(int j:y)bl[j]=0;sa-=x.size();sb-=y.size();
 }
 if(sb)out.push_back({0,sb});return out;
}
vector<Block> component(const vector<int>&a,const vector<int>&b,const vector<Edge>&edges){
 if(edges.empty())return {{accumulate(a.begin(),a.end(),1,multiplies<int>()),accumulate(b.begin(),b.end(),1,multiplies<int>())}};
 if(edges.size()==1&&a.size()==1&&b.size()==1){auto e=edges[0];int A=a[0],B=b[0];if((A-e.h)*B<=e.k*A)return {{A,B}};return {{A-e.h,e.k},{e.h,B-e.k}};}
 // Key uses only run lengths and clause thresholds; local components recur.
 string key;key.push_back(char(a.size()));for(int x:a)key.push_back(char(x));key.push_back(char(b.size()));for(int x:b)key.push_back(char(x));for(auto e:edges){key.push_back(char(e.i));key.push_back(char(e.j));key.push_back(char(e.h));key.push_back(char(e.k));}
 static thread_local unordered_map<string,vector<Block>>cache;auto i=cache.find(key);if(i!=cache.end())return i->second;
 auto g=relation(a,b,edges);auto z=denseBlocks(g,accumulate(b.begin(),b.end(),1,multiplies<int>()));if(cache.size()<100000)cache.emplace(move(key),z);return z;
}
vector<Block> tensor(const vector<Block>&x,const vector<Block>&y){map<pair<int,int>,Block>z;for(auto [a,b]:x)for(auto [c,d]:y){int p=a*c,q=b*d;if(!p||!q)continue;int g=gcd(p,q);auto&v=z[{p/g,q/g}];v.first+=p;v.second+=q;}vector<Block>r;for(auto [k,v]:z)r.push_back(v);return r;}
vector<Block> components(array<int,12> a,array<int,12> b,const vector<Edge>&edges){
 int par[24];iota(par,par+24,0);auto root=[&](int i){while(i!=par[i])i=par[i];return i;};for(auto e:edges){int x=root(e.i),y=root(12+e.j);par[x]=y;}
 vector<Block>r={{1,1}};for(int k=0;k<24;k++)if(root(k)==k){vector<int>A,B;int ai[12],bi[12];fill(ai,ai+12,-1);fill(bi,bi+12,-1);for(int i=0;i<12;i++){if(root(i)==k){ai[i]=A.size();A.push_back(a[i]);}if(root(12+i)==k){bi[i]=B.size();B.push_back(b[i]);}}
  vector<Edge>E;for(auto e:edges)if(ai[e.i]>=0){assert(bi[e.j]>=0);E.push_back({ai[e.i],bi[e.j],e.h,e.k});}if(E.empty()&&A.size()+B.size()==1){int p=A.empty()?1:A[0],q=B.empty()?1:B[0];if(p!=1||q!=1)r=tensor(r,{{p,q}});continue;}r=tensor(r,component(A,B,E));
 }
 return r;
}
// Returns all nonzero density blocks; the full unnormalized marginal
// cardinalities are weight[a], weight[b]. Missing isolated mass contributes 0.
vector<Block> conditionalInfo(U e,const TI&A,const TI&B){array<int,12>ca{},cb{};ca.fill(1);cb.fill(1);for(int t=0;t<M;t++){if(A.run[t]!=255)ca[A.run[t]]=A.len[t];if(B.run[t]!=255)cb[B.run[t]]=B.len[t];}
 vector<Edge>edges;int pe=0;for(int t=0;t<M;t++){pe+=e>>t&1;int ex=pe+A.pref[t]+B.pref[t]-t-1;if(ex<=0)continue;int i=A.run[t],j=B.run[t];if(ex>2)return {};
  if(ex==2||j==255){if(i==255)return {};ca[i]=min(ca[i],(int)A.before[t]);}
  if(ex==2||i==255){if(j==255)return {};cb[j]=min(cb[j],(int)B.before[t]);}
  if(ex==1&&i!=255&&j!=255){if(!edges.empty()&&edges.back().i==i&&edges.back().j==j){assert(edges.back().h<=A.before[t]&&edges.back().k<=B.before[t]);}else edges.push_back({i,j,A.before[t],B.before[t]});}
 }
 vector<Edge>active;for(auto x:edges)if(x.h<ca[x.i]&&x.k<cb[x.j])active.push_back(x);
 return components(ca,cb,active);
}
vector<Block> conditional(U e,int a,int b){return conditionalInfo(e,info[a],info[b]);}
// Integer-rounded upper coefficient pairs for each nonzero breakpoint.
vector<Block> prices(const vector<Block>&blocks,int wa,int wb,int Q){vector<Block>r;for(auto [p,q]:blocks){if(!p||!q)continue;int F=0;for(auto [u,v]:blocks)F+=min(q*u,p*v);assert(F>0);int a=(Q*q*wa+F-1)/F,b=(Q*p*wb+F-1)/F;r.push_back({a,b});}return r;}
}
