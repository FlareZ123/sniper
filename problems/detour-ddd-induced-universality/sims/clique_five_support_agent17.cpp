#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;using Edge=pair<int,int>;using Row=array<int,5>;using Bits=bitset<512>;
const int M=5;
struct Solver{
 int n; vector<int> g,s,out; Mask sm=0,full;vector<Edge> opt;vector<int> active; array<int,32> idx,center;
 vector<vector<int>> adj,edg; vector<int8_t> dp;unordered_map<uint64_t,int> sparse;Row f;array<Bits,M> fs;Bits badSupport;bool bad=false;uint64_t states=0,calls=0;
 vector<Bits> pairbad,conflicts; vector<vector<int>> cfindex; Bits all; vector<Mask> baseAdj,optionalAdj; int eno[32][32];
 uint64_t searchNodes=0,oracleCalls=0,oracleNodes=0,memoHits=0,conflictHits=0; bool report=false;
 Solver(vector<int> g0):g(g0){n=M+accumulate(g.begin(),g.end(),0);int p=0;for(int a:g){s.push_back(p);sm|=1u<<p;p++;while(a--)out.push_back(p++);}assert(p==n&&n<=30);full=(1u<<n)-1;}
 static bool valid(Row r){sort(r.begin(),r.end());for(int j=0;j<M;j++)if(r[j]<j)return false;return true;}
 void build(int w,const vector<Edge>& E,const vector<int>* ids=nullptr){Mask a=sm|(1u<<w);for(auto [x,y]:E)a|=(1u<<x)|(1u<<y);active.clear();idx.fill(-1);center.fill(-1);for(int i=0;i<n;i++)if(a>>i&1u){idx[i]=active.size();active.push_back(i);}int k=active.size();adj.assign(k,vector<int>(k));edg.assign(k,vector<int>(k,-1));auto add=[&](int x,int y,int z,int id=-1){if(z>adj[x][y]){adj[x][y]=adj[y][x]=z;edg[x][y]=edg[y][x]=id;}};for(int i=0;i<k;i++){int j=(i+1)%k;add(i,j,(active[j]-active[i]+n)%n);}for(int i=0;i<M;i++){center[idx[s[i]]]=i;for(int j=0;j<i;j++)add(idx[s[i]],idx[s[j]],1);}for(int i=0;i<(int)E.size();i++){auto[x,y]=E[i];add(idx[x],idx[y],1,ids?(*ids)[i]:-1);}if(k<=17)dp.assign((size_t(1)<<k)*k,-1);else sparse.clear();}
 void dfs(Mask mask,int u,int len,Bits supp){int k=active.size();size_t key=size_t(mask)*k+u;if(k<=17){auto &v=dp[key];if(v>=len)return;v=len;}else{auto it=sparse.find(key);if(it!=sparse.end()&&it->second>=len)return;sparse[key]=len;}++states;int j=center[u];if(j>=0&&n-1-len<f[j]){f[j]=n-1-len;fs[j]=supp;if(!valid(f)){bad=true;badSupport.reset();for(int d=0;d<M-1;d++){int count=0;Bits b;for(int t=0;t<M;t++)if(f[t]<=d){count++;b|=fs[t];}if(count>d+1){badSupport=b;break;}}return;}}for(int v=0;v<k;v++)if(!(mask>>v&1u)&&adj[u][v]){Bits b=supp;if(edg[u][v]>=0)b.set(edg[u][v]);dfs(mask|(1u<<v),v,len+adj[u][v],b);if(bad)return;}}
 bool rows(const vector<Edge>&E,vector<Row>&rs,const vector<Row>* upper=nullptr,const vector<int>* ids=nullptr){rs.resize(n);for(int w:out){++calls;build(w,E,ids);bad=false;if(upper)f=(*upper)[w];else f.fill(n);for(auto& x:fs)x.reset();int i=idx[w];dfs(1u<<i,i,0,Bits{});if(bad)return false;rs[w]=f;}return true;}
 vector<Edge> allowed(const vector<Row>&base){vector<Edge> E;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)if(y!=x+1&&!(x==0&&y==n-1)&&!((sm>>x&1u)&&(sm>>y&1u))){vector<Row> rs;if(rows({{x,y}},rs,&base))E.emplace_back(x,y);}return E;}
 void setup(vector<Row>&base){opt=allowed(base);int p=opt.size();assert(p<=512);pairbad.assign(p,Bits{});cfindex.assign(p,{});baseAdj.assign(n,0);optionalAdj.assign(n,0);for(int i=0;i<n;i++)for(int j=0;j<n;j++)eno[i][j]=-1;auto add=[&](int x,int y){baseAdj[x]|=1u<<y;baseAdj[y]|=1u<<x;};for(int i=0;i<n;i++)add(i,(i+1)%n);for(int i=0;i<M;i++)for(int j=0;j<i;j++)add(s[i],s[j]);all.reset();for(int i=0;i<p;i++){all.set(i);auto[x,y]=opt[i];eno[x][y]=eno[y][x]=i;optionalAdj[x]|=1u<<y;optionalAdj[y]|=1u<<x;}for(int i=0;i<p;i++)for(int j=0;j<i;j++){vector<Row> rs;if(!rows({opt[i],opt[j]},rs,&base)){pairbad[i].set(j);pairbad[j].set(i);}}}
 bool subset(const Bits&a,const Bits&b){return (a&b)==a;}
 void learn(const Bits& C){for(auto &x:conflicts)if(subset(x,C))return;int k=conflicts.size();conflicts.push_back(C);for(int i=0;i<(int)opt.size();i++)if(C[i])cfindex[i].push_back(k);if(C.count()==2){int a=-1,b=-1;for(int i=0;i<(int)opt.size();i++)if(C[i]){if(a<0)a=i;else b=i;}pairbad[a].set(b);pairbad[b].set(a);}}
 bool reduce(const Bits&C,Bits& avail){avail=all;for(int i=0;i<(int)opt.size();i++)if(C[i]){if((C&pairbad[i]).any())return false;avail&=~pairbad[i];}for(auto &x:conflicts){Bits miss=x&~C;if(miss.none())return false;if(miss.count()==1)avail&=~miss;}return true;}
 bool addEdge(Bits& C,Bits& avail,int e){if(C[e])return true;if(!avail[e])return false;C.set(e);avail&=~pairbad[e];for(int j:cfindex[e]){Bits miss=conflicts[j]&~C;if(miss.none())return false;if(miss.count()==1)avail&=~miss;}return true;}
 struct Key{uint64_t q;Bits C;bool operator==(const Key&o)const{return q==o.q&&C==o.C;}};struct KH{size_t operator()(const Key&k)const{return hash<Bits>{}(k.C)^(k.q*0x9e3779b97f4a7c15ULL);}};
 unordered_set<Key,KH> memo;Bits found;int need,targ;int path[32];int start;Bits initial;
 Mask neigh(int v,Mask allowedVertices,const Bits& avail){Mask a=baseAdj[v]&allowedVertices;Mask b=optionalAdj[v]&allowedVertices;while(b){int u=__builtin_ctz(b);b&=b-1;if(avail[eno[v][u]])a|=1u<<u;}return a;}
 bool feasible(Mask mask,int v,int depth,const Bits& avail){Mask keep=(full&~mask)|(1u<<v);int must=need-depth+1; if(__builtin_popcount(keep)<must)return false;
   // Iterative deletion of vertices which cannot be internal on a v-targ path.
   bool changed=true;while(changed){changed=false;Mask x=keep&~((1u<<v)|(1u<<targ));while(x){int u=__builtin_ctz(x);x&=x-1;if(__builtin_popcount(neigh(u,keep,avail))<2){keep&=~(1u<<u);changed=true;}}if(__builtin_popcount(keep)<must)return false;}
   if(!(neigh(v,keep,avail))||!(neigh(targ,keep,avail)))return false;
   Mask reach=1u<<v,q=reach;while(q){int u=__builtin_ctz(q);q&=q-1;Mask a=neigh(u,keep,avail)&~reach;reach|=a;q|=a;}return (reach>>targ&1u)&&__builtin_popcount(reach)>=must;
 }
 bool walk(Mask mask,int v,int depth,Bits C,Bits avail){++oracleNodes;path[depth-1]=v;if(v==targ){if(depth<need)return false;found=C;return true;}Mask rem=full&~mask;Mask nb=neigh(v,rem,avail);if(depth+1<need)nb&=~(1u<<targ);if(!nb)return false;
   Key key{(uint64_t(mask)<<5)|uint64_t(v),C};if(memo.find(key)!=memo.end()){memoHits++;return false;}
   if((depth>n/3 || __builtin_popcount(nb)<=2)&&!feasible(mask,v,depth,avail)){if(memo.size()<200000)memo.insert(key);return false;}
   // Base edges first, then already-chosen optional, then new optional.
   Mask b=nb&baseAdj[v];for(int phase=0;phase<3;phase++){Mask q=phase==0?b:nb&~b;while(q){int u=__builtin_ctz(q);q&=q-1;int e=eno[v][u];if(phase>0&&((phase==1)!=bool(C[e])))continue;Bits c=C,a=avail;if(e>=0&&!addEdge(c,a,e))continue;if(walk(mask|(1u<<u),u,depth+1,c,a))return true;}}
   if(memo.size()<200000)memo.insert(key);return false;
 }
 bool oracle(const Bits&C,const Bits& avail,int w,int t,int d,Bits& supp){++oracleCalls;targ=t;need=n-d;start=w;initial=C;memo.clear();if(!walk(1u<<w,w,1,C,avail))return false;supp=found;return true;}
 bool exactRows(const Bits& C,vector<Row>& rs){vector<Edge>E;vector<int> ids;for(int i=0;i<(int)opt.size();i++)if(C[i]){E.push_back(opt[i]);ids.push_back(i);}return rows(E,rs,nullptr,&ids);}
 bool solve(const Bits&C,vector<Row>* parent,Bits& solution){++searchNodes;Bits avail;if(!reduce(C,avail)){conflictHits++;return false;}vector<Row> rs;if(parent)rs=*parent;else if(!exactRows(C,rs)){assert(subset(badSupport,C));learn(badSupport);return false;}
   vector<array<int,4>> ties;for(int w:out)for(int a=0;a<M;a++)for(int b=a+1;b<M;b++)if(rs[w][a]==rs[w][b])ties.push_back({rs[w][a]-1,w,a,b});if(ties.empty()){solution=C;return true;}sort(ties.begin(),ties.end());
   // The first tied row has the smallest permitted omission count. Every
   // valid completion must contain some improvement support for this tie.
   auto [d,w,a,b]=ties.front();assert(d>=0);
   while(reduce(C,avail)){
     Bits X;if(!oracle(C,avail,w,s[a],d,X)&&!oracle(C,avail,w,s[b],d,X)){learn(C);return false;}
     assert(subset(C,X)&&X!=C);
     if(solve(X,nullptr,solution))return true;
     // Failed recursive search learned a conflict contained in X, or
     // detected an existing one. The next oracle cannot return X again.
     bool blocked=false;for(auto& f:conflicts)if(subset(f,X)){blocked=true;break;}if(!blocked){for(int i=0;i<(int)opt.size();i++)if(X[i]&&(X&pairbad[i]).any()){blocked=true;break;}}assert(blocked);
     if(report&&searchNodes%1000==0)cerr<<"progress nodes="<<searchNodes<<" conflicts="<<conflicts.size()<<" oracle="<<oracleCalls<<" pathnodes="<<oracleNodes<<endl;
   }
   return false;
 }
};
vector<int> canon(vector<int>g){auto b=g;for(int d=0;d<2;d++){for(int k=0;k<M;k++){b=min(b,g);rotate(g.begin(),g.begin()+1,g.end());}reverse(g.begin(),g.end());}return b;}
set<vector<int>> patterns(int n){set<vector<int>>ans;vector<int>g(M);int G=n-M;function<void(int,int)> rec=[&](int i,int rem){if(i==M){if(rem)return;if(G<M*(M-1)/2+*max_element(g.begin(),g.end())+1)return;ans.insert(canon(g));return;}for(int x=2;x<=rem-2*(M-i-1);x++){g[i]=x;rec(i+1,rem-x);}};rec(0,G);return ans;}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):25,lo=argc>2?atoi(argv[2]):1,hi=argc>3?atoi(argv[3]):lo;int idx=0;for(auto g:patterns(n)){++idx;if(idx<lo||idx>hi)continue;Solver s(g);s.report=true;vector<Row> base;cout<<"n="<<n<<" pattern="<<idx<<" g=";for(int a:g)cout<<a<<",";cout<<flush;if(!s.rows({},base)){cout<<" BASE EXCLUDED\n";continue;}s.setup(base);cout<<" allowed="<<s.opt.size()<<flush;Bits sol;if(s.solve(Bits{},&base,sol)){cout<<" FOUND edges=";for(int i=0;i<(int)s.opt.size();i++)if(sol[i]){auto[x,y]=s.opt[i];cout<<x<<","<<y<<";";}cout<<endl;return 0;}cout<<" EXCLUDED nodes="<<s.searchNodes<<" conflicts="<<s.conflicts.size()<<" oracle="<<s.oracleCalls<<" pathnodes="<<s.oracleNodes<<" states="<<s.states<<endl;}}
