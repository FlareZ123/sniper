// Exact small-signature DP for iterated K4/K3,3 sums, Petersen terminal factors.
// g++ -std=c++17 -O3 -Wall -Wextra -Werror nested_caps81.cpp -o nested && ./nested 102
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using Sig=array<int,14>;
const int INF=1000;
struct State{int mask;vector<int> blocks;};
const array<State,14> S={{{1,{1}},{2,{2}},{3,{3}},{3,{1,2}}, {4,{4}},{5,{5}},{5,{1,4}}, {6,{6}},{6,{2,4}},{7,{7}}, {7,{1,6}},{7,{2,5}},{7,{3,4}},{7,{1,2,4}}}};
const Sig O={1,1,0,INF,1,0,INF,0,INF,0,INF,INF,INF,INF};
const Sig P={1,1,1,2,1,1,2,1,2,0,1,1,1,3};
int index(int a,vector<int> b){sort(b.begin(),b.end());for(int i=0;i<14;i++)if(S[i].mask==a&&S[i].blocks==b)return i;assert(false);return -1;}
vector<array<int,14>> permutations(){vector<array<int,14>> out;array<int,3> p={0,1,2};do{auto f=[&](int a){int r=0;for(int j=0;j<3;j++)if(a>>j&1)r|=1<<p[j];return r;};array<int,14> q;for(int i=0;i<14;i++){vector<int>b;for(int x:S[i].blocks)b.push_back(f(x));q[i]=index(f(S[i].mask),b);}out.push_back(q);}while(next_permutation(p.begin(),p.end()));return out;}
const auto perms=permutations();
vector<Sig> orient(const Sig&s){set<Sig> out;for(auto p:perms){Sig a;for(int i=0;i<14;i++)a[i]=s[p[i]];out.insert(a);}return vector<Sig>(out.begin(),out.end());}
Sig canon(const Sig&s){Sig b=s;for(auto&p:perms){Sig a;for(int i=0;i<14;i++)a[i]=s[p[i]];b=min(b,a);}return b;}
bool dom(const Sig&a,const Sig&b){for(int i=0;i<14;i++)if(a[i]<b[i])return false;return true;}
struct Cap{int n;Sig s;vector<Sig> orientations;};
vector<Cap> caps;
bool dominates(const Cap&a,const Sig&b){for(auto&p:a.orientations)if(dom(p,b))return true;return false;}
void insert(int n,const Sig&raw){Sig s=canon(raw);for(auto&a:caps)if(a.n<=n&&dominates(a,s))return;Cap b{n,s,orient(s)};caps.erase(remove_if(caps.begin(),caps.end(),[&](const Cap&a){return a.n==n&&dominates(b,a.s);}),caps.end());caps.push_back(b);}
using Edge=pair<int,int>;
vector<Edge> k4(){vector<Edge> e;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)e.emplace_back(i,j);return e;}
vector<Edge> k33(){vector<Edge> e;for(int i=0;i<3;i++)for(int j=3;j<6;j++)e.emplace_back(i,j);return e;}
vector<Edge> petersen(){vector<Edge> e;for(int i=0;i<5;i++){e.emplace_back(i,(i+1)%5);e.emplace_back(i,i+5);e.emplace_back(i+5,(i+2)%5+5);}return e;}
// All quotient forests for a root-deleted cubic factor. A local block is one
// vertex of the quotient; selected internal edges join the specified blocks.
// The external block partition is read from the DSU after rejecting all cycles.
template<size_t K> using Configs=vector<vector<array<int,K>>>;
template<size_t K> Configs<K> configs(const vector<Edge>&edges,bool ordinaryOnly=false){
 array<vector<int>,K+1> adj;for(auto[u,v]:edges){adj[u].push_back(v);adj[v].push_back(u);}for(auto&v:adj){assert(v.size()==3);sort(v.begin(),v.end());}
 auto port=[&](int u,int v){return int(find(adj[u].begin(),adj[u].end(),v)-adj[u].begin());};
 vector<array<int,4>> inner;for(auto[u,v]:edges)if(u&&v)inner.push_back({u-1,port(u,v),v-1,port(v,u)});
 array<Edge,3> ext;for(int i=0;i<3;i++)ext[i]={adj[0][i]-1,port(adj[0][i],0)};
 Configs<K> out(14);array<int,K> st{};
 for(int a=1;a<8;a++)for(unsigned b=0;b<(1u<<inner.size());b++){
  array<int,K> active{};for(int i=0;i<3;i++)if(a>>i&1)active[ext[i].first]|=1<<ext[i].second;
  for(size_t i=0;i<inner.size();i++)if(b>>i&1){auto[u,p,v,q]=inner[i];active[u]|=1<<p;active[v]|=1<<q;}
  if(find(active.begin(),active.end(),0)!=active.end())continue;
  function<void(size_t)> go=[&](size_t k){if(k<K){for(int i=0;i<14;i++)if(S[i].mask==active[k]&&(!ordinaryOnly||S[i].blocks.size()==1)){st[k]=i;go(k+1);}return;}
   array<array<int,3>,K> loc{};array<int,3*K> ds{};int m=0;
   for(size_t i=0;i<K;i++)for(int x:S[st[i]].blocks){ds[m]=m;for(int j=0;j<3;j++)if(x>>j&1)loc[i][j]=m;m++;}
   auto root=[&](int x){while(ds[x]!=x)x=ds[x];return x;};
   for(size_t i=0;i<inner.size();i++)if(b>>i&1){auto[u,p,v,q]=inner[i];int x=root(loc[u][p]),y=root(loc[v][q]);if(x==y)return;ds[x]=y;}
   array<int,3*K> part{};for(int i=0;i<3;i++)if(a>>i&1)part[root(loc[ext[i].first][ext[i].second])]|=1<<i;
   vector<int> blocks;for(int i=0;i<m;i++)if(root(i)==i){if(!part[i])return;blocks.push_back(part[i]);}
   out[index(a,blocks)].push_back(st);
  };go(0);
 }
 for(auto&v:out){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());assert(!v.empty());}return out;
}
// Quotient configurations are reduced exactly for ordinary-child masks:
// eliminate infeasible splits and keep the least ordinary-leaf contribution.
template<size_t K> struct Evaluator{
 struct Row{array<uint8_t,K> st;uint8_t c;};
 array<vector<vector<Row>>,1<<K> reduced;
 Evaluator(const Configs<K>&cfg){for(int m=0;m<(1<<K);m++){reduced[m].resize(14);for(int a=0;a<14;a++){
  map<array<uint8_t,K>,int> q;
  for(auto&st:cfg[a]){array<uint8_t,K> p{};int c=0;bool ok=true;for(size_t j=0;j<K;j++)if(m>>j&1){if(O[st[j]]>=INF){ok=false;break;}c+=O[st[j]];}else p[j]=st[j];if(!ok)continue;auto it=q.find(p);if(it==q.end()||c<it->second)q[p]=c;}
  for(auto&[p,c]:q)reduced[m][a].push_back({p,(uint8_t)c});
 }}}
 Sig eval(const array<const Sig*,K>&sigs,int mask)const{Sig o{};array<int,K> idx{};int n=0;for(size_t j=0;j<K;j++)if(!(mask>>j&1))idx[n++]=j;
  for(int i=0;i<14;i++){int best=INF;for(auto&r:reduced[mask][i]){int cost=r.c;for(int k=0;k<n;k++){int j=idx[k];cost+=(*sigs[j])[r.st[j]];}best=min(best,cost);}o[i]=best;assert(best<INF);}return o;
 }
};
template<size_t K,class Callback> void assignments(const vector<Cap>&old,const array<int,K>&blockStarts,int total,Callback cb){array<int,K>x{};int z=int(old.size());function<void(int,int,int)> go=[&](int k,int sum,int mask){if(k==int(K)){if(sum==total)cb(x,mask);return;}int lo=blockStarts[k]?0:x[k-1];for(int i=lo;i<z;i++){int t=sum+old[i].n;if(t+(int(K)-k-1)>total)break;x[k]=i;go(k+1,t,mask|(old[i].n==1?(1<<k):0));}};go(0,0,0);}
template<size_t K,class Callback> long long orientation_assignments(const vector<Cap>&old,const array<int,K>&x,Callback cb){array<const Sig*,K>sigs{};long long count=0;function<void(size_t)>go=[&](size_t k){if(k==K){count++;cb(sigs);return;}for(auto&s:old[x[k]].orientations){sigs[k]=&s;go(k+1);}};go(0);return count;}
const vector<pair<int,int>> glue={{0,0},{1,1},{4,4},{2,3},{3,2},{5,6},{6,5},{7,8},{8,7},{9,13},{13,9},{10,11},{10,12},{11,10},{11,12},{12,10},{12,11}};
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):102;assert(limit>=14&&limit<=200);
 auto C4=configs<3>(k4());auto C33=configs<5>(k33());auto CP=configs<9>(petersen(),true);
 auto cnt=[](const auto&c){size_t n=0;for(auto&a:c)n+=a.size();return n;};
 assert(cnt(C4)==216&&cnt(C33)==3027);Sig p{};for(int i=0;i<14;i++){int m=INF;for(auto&st:CP[i]){int c=0;for(int j:st)c+=O[j];m=min(m,c);}p[i]=m;}assert(p==P);cout<<"configurations "<<cnt(C4)<<" "<<cnt(C33)<<" Petersen ordinary "<<cnt(CP)<<"\n";
 Evaluator<3> k4eval(C4);Evaluator<5> k33eval(C33);insert(1,O);long long sum4=0,sum33=0;
 for(int n=3;n<=limit-3;n+=2){if(n==9)insert(n,p);vector<Cap> old;for(auto&c:caps)if(c.n<n)old.push_back(c);sort(old.begin(),old.end(),[](auto&a,auto&b){return tie(a.n,a.s)<tie(b.n,b.s);});long long c4=0,c33=0;set<Sig> seen;
  auto accept=[&](const Sig&raw){Sig s=canon(raw);if(seen.insert(s).second)insert(n,s);};
  assignments<3>(old,{1,0,0},n,[&](auto&x,int mask){c4+=orientation_assignments<3>(old,x,[&](auto&s){accept(k4eval.eval(s,mask));});});
  assignments<5>(old,{1,0,1,0,0},n,[&](auto&x,int mask){c33+=orientation_assignments<5>(old,x,[&](auto&s){accept(k33eval.eval(s,mask));});});
  sum4+=c4;sum33+=c33;int m=0;for(auto&c:caps)m+=c.n==n;cerr<<n<<" caps "<<m<<" total "<<caps.size()<<" triangle "<<c4<<" K33 "<<c33<<" unique "<<seen.size()<<endl;
 }
 sort(caps.begin(),caps.end(),[](auto&a,auto&b){return tie(a.n,a.s)<tie(b.n,b.s);});
 long long count=0,fail=0;map<int,int> maxleaf;
 for(size_t i=0;i<caps.size();i++)for(size_t j=i;j<caps.size();j++){
  int n=caps[i].n+caps[j].n;if(n>limit)continue;
  for(auto&a:caps[i].orientations)for(auto&b:caps[j].orientations){count++;int cost=INF;for(auto[u,v]:glue)cost=min(cost,a[u]+b[v]);maxleaf[n]=max(maxleaf[n],cost);int bound=max(2,(n+23)/16);if(cost>bound&&fail++<20)cout<<"FAIL "<<n<<" "<<cost<<" > "<<bound<<"\n";}
 }
 for(auto[n,m]:maxleaf)cout<<n<<" "<<m<<" "<<max(2,(n+23)/16)<<"\n";
 cout<<"TOTAL triangle "<<sum4<<" K33 "<<sum33<<" pair "<<count<<" FAIL "<<fail<<" caps "<<caps.size()<<endl;
 for(auto&a:caps){cout<<"CAP "<<a.n<<" ";for(int x:a.s)cout<<x<<",";cout<<"\n";}
 return fail?1:0;
}
