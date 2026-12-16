#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
extern "C" {void* ccadical_init();void ccadical_add(void*,int);int ccadical_solve(void*);int ccadical_val(void*,int);void ccadical_release(void*);}
using Mask=uint32_t;
int pc(Mask m){return __builtin_popcount(m);} int low(Mask m){return __builtin_ctz(m);} 
const int n=19,K=18;const Mask full=(1u<<n)-1,core=(1u<<K)-1;
struct Work{
 int d,q,X,vars=0,basevars=0,baseclauses=0;string base,stem;void*sat=ccadical_init();vector<vector<int>>extra;
 int E[n][n]{};Mask adj[n]{};vector<Mask> uni;vector<Mask> red[2];Mask T;ofstream wit;unordered_map<uint64_t,int> misses;mt19937 rng;
 Work(int D,int Q,string Base,string S):d(D),q(Q),X(K-d),base(Base),stem(S),uni(1u<<n),T(core^((1u<<X)-1)),wit(stem+".wit"),rng(17391+D*11+Q){
  int x=0;for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)E[u][v]=E[v][u]=++x;
  ifstream f(base);string p,cnf;f>>p>>cnf>>basevars>>baseclauses;assert(p=="p"&&cnf=="cnf");vars=basevars;int z,count=0;while(f>>z){ccadical_add(sat,z);if(!z)++count;}assert(count==baseclauses);
  for(int kind=0;kind<2;++kind){Mask U=kind==0?core:full;int k=kind==0?9:10;for(Mask s=1;s<=U;++s)if(pc(s)<=k/2)red[kind].push_back(s);shuffle(red[kind].begin(),red[kind].end(),rng);}
 }
 void clause(vector<int>cl){for(int z:cl){assert(z&&abs(z)<=vars);ccadical_add(sat,z);}ccadical_add(sat,0);extra.push_back(move(cl));}
 int miss(int v,Mask C){assert(C&&!(C>>v&1));uint64_t key=(uint64_t(v)<<n)|C;auto it=misses.find(key);if(it!=misses.end())return it->second;int m=++vars;misses[key]=m;vector<int>cl{m};for(Mask z=C;z;z&=z-1){int e=E[v][low(z)];clause({-m,-e});cl.push_back(e);}clause(move(cl));return m;}
 void failure(int kind,Mask R,Mask B){assert(R&&B&&!(R&B));if(R>B)swap(R,B);Mask U=kind==0?core:full;assert(!((R|B)&~U)&&pc(R|B)==(kind==0?9:10));vector<int>cl;for(Mask z=U^(R|B);z;z&=z-1){int v=low(z);cl.push_back(miss(v,R));cl.push_back(miss(v,B));}clause(move(cl));wit<<kind<<' '<<R<<' '<<B<<'\n';}
 void dump(){ofstream f(stem+".cnf");f<<"p cnf "<<vars<<' '<<baseclauses+extra.size()<<'\n';ifstream b(base);string line;getline(b,line);f<<b.rdbuf();for(auto&cl:extra){for(int z:cl)f<<z<<' ';f<<"0\n";}wit.flush();}
 // Enumerate all B choices extending the mandatory missing-red whites.
 void enumerate(int kind,Mask R,Mask U,int k,int limit,int&added){Mask need=(U^R)&~uni[R];int rem=k-pc(R)-pc(need);if(rem<0)return;Mask opt=U^(R|need);if(pc(opt)<rem)return;
  function<void(Mask,Mask,int)> dfs=[&](Mask a,Mask B,int t){if(added>=limit)return;if(t==0){if((pc(R)<pc(B)||R<B) && !( (U^(R|B)) & ~uni[B])){failure(kind,R,B);++added;}return;}while(pc(a)>=t){Mask b=a&-a;a^=b;dfs(a,B|b,t-1);if(added>=limit)return;}};
  dfs(opt,need,rem);
 }
 int find(int kind,int limit){Mask U=kind==0?core:full;int k=kind==0?9:10;int a=0;auto &rs=red[kind];size_t offset=rng()%rs.size();for(size_t i=0;i<rs.size()&&a<limit;++i){Mask R=rs[(i+offset)%rs.size()];enumerate(kind,R,U,k,limit,a);}return a;}
 int run(int cap){int it=0,total=0;while(1){int st=ccadical_solve(sat);if(st!=10){cerr<<"solve="<<st<<" iter="<<it<<" vars="<<vars<<" clauses="<<baseclauses+extra.size()<<" witnesses="<<total<<'\n';dump();return st;}
   for(int v=0;v<n;++v){adj[v]=0;for(int w=0;w<n;++w)if(v!=w&&ccadical_val(sat,E[v][w])>0)adj[v]|=1u<<w;}for(Mask s=1;s<=full;++s)uni[s]=uni[s&(s-1)]|adj[low(s)];
   int a=find(0,cap);if(a<cap)a+=find(1,cap-a);if(!a){cerr<<"NO COLORING core<=9 or full<=10, candidate edges=";for(int v=0;v<n;++v)for(int w=v+1;w<n;++w)if(adj[v]>>w&1)cerr<<v<<'-'<<w<<',';cerr<<" iter="<<it<<'\n';dump();return 10;}total+=a;if(++it%100==0){cerr<<"iter="<<it<<" vars="<<vars<<" clauses="<<baseclauses+extra.size()<<" witnesses="<<total<<'\n';wit.flush();}
  }}
};
int main(int argc,char**argv){if(argc!=6){cerr<<"d q base prefix max_witnesses\n";return 2;}Work w(stoi(argv[1]),stoi(argv[2]),argv[3],argv[4]);return w.run(stoi(argv[5]));}
