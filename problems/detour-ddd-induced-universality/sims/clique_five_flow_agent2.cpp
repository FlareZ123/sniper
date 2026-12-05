#include <algorithm>
#include <array>
#include <bitset>
#include <unordered_map>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_set>
#include <map>
#include <tuple>
#include <utility>
#include <vector>
#include <chrono>
#include "z3mini.h"
using namespace std;
using Mask=uint32_t;
static constexpr int M=5;
static uint64_t rowcalls=0,states=0,witnessStates=0;
using Row=array<int,M>;
struct Solver {
  int n; vector<int> s,out,g; vector<Mask> adj; Mask sm=0,full;
  vector<Mask> seen,touched; array<int,32> center;
  Row f; int failedW=-1; bool failed=false; bool early=true;
  vector<pair<int,int>> allowed;
  int eno[32][32]; vector<Mask> baseAdj;
  using Bits=bitset<512>;
  struct Key {Bits chosen,avail;bool operator==(const Key&b)const{return chosen==b.chosen&&avail==b.avail;}};
  struct KH {size_t operator()(const Key&k)const{return hash<Bits>{}(k.chosen)^(hash<Bits>{}(k.avail)*size_t(0x9e3779b97f4a7c15ULL));}};
  unordered_set<Key,KH> searched;
  vector<Bits> conflicts; vector<Bits> incompat; vector<vector<Row>> singleton; vector<tuple<int,int,vector<Row>>> pairrows; vector<Bits> pairOnly; uint64_t pairTests=0;
  vector<Mask> oracleAdj; int path[32]; Bits found;
  uint64_t oracleCalls=0,searchNodes=0;
  Solver(vector<int> g0):g(g0) {
    n=M+accumulate(g.begin(),g.end(),0); assert(n<31); full=(Mask(1)<<n)-1;
    adj.resize(n); seen.resize(size_t(1)<<n); center.fill(-1);
    int v=0; for(int i=0;i<M;i++){center[v]=i;s.push_back(v);sm|=Mask(1)<<v; ++v;for(int j=0;j<g[i];j++)out.push_back(v++);}
    for(int i=0;i<n;i++)add(i,(i+1)%n);
    for(int a:s)for(int b:s)if(a<b)add(a,b);
  }
  void add(int a,int b){adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}
  void del(int a,int b){adj[a]&=~(Mask(1)<<b);adj[b]&=~(Mask(1)<<a);}
  bool edge(int a,int b){return adj[a]>>b&1u;}
  bool valid(const Row &r){auto a=r;sort(a.begin(),a.end());for(int j=0;j<M;j++)if(a[j]<j)return false;return true;}
  void walk(Mask mask,int v,int depth) {
    Mask vb=Mask(1)<<v;
    Mask &at=seen[mask];if(at&vb)return;
    if(!at)touched.push_back(mask);at|=vb;++states;
    if(center[v]>=0 && n-depth<f[center[v]]){
      f[center[v]]=n-depth;
      if(early && !valid(f)){failed=true;return;}
    }
    Mask nb=adj[v]&~mask;
    int preferred=(v+1)%n;Mask p=Mask(1)<<preferred;
    if(nb&p){nb^=p;walk(mask|p,preferred,depth+1);if(failed)return;}
    while(nb){Mask b=nb&-nb;nb-=b;walk(mask|b,__builtin_ctz(b),depth+1);if(failed)return;}
  }
  pair<Row,bool> row(int w,const Row* upper=nullptr){
    ++rowcalls;failed=false;if(upper)f=*upper;else f.fill(n);
    walk(Mask(1)<<w,w,1);
    for(auto mask:touched)seen[mask]=0;touched.clear();
    return {f,!failed};
  }
  int status(vector<Row>&rows,const vector<Row>*parent=nullptr){
    rows.resize(n);int ties=0;
    vector<int> order;
    for(int i=0;i<M;i++){order.push_back((s[i]+1)%n);order.push_back((s[(i+1)%M]+n-1)%n);}
    for(int w:out)if(find(order.begin(),order.end(),w)==order.end())order.push_back(w);
    for(int w:order){auto [r,ok]=row(w,parent?&(*parent)[w]:nullptr);if(!ok){failedW=w;rows[w]=r;return -1;}rows[w]=r;auto z=r;sort(z.begin(),z.end());for(int j=1;j<M;j++)ties+=z[j]==z[j-1];}
    return ties;
  }
  bool contains(const Bits &a,const Bits&b){return (a&b)==b;}
  bool conflict(const Bits& mask){
    if(!incompat.empty())for(int i=0;i<(int)allowed.size();i++)if(mask[i]&&(incompat[i]&mask).any())return true;
    for(auto &x:conflicts)if(contains(mask,x))return true;return false;}
  Bits propagate(Bits c,Bits a){
    for(int i=0;i<(int)allowed.size();i++)if(c[i])a&=~incompat[i];
    for(auto &x:conflicts){Bits left=x&~c;if(left.count()==1)a&=~left;}
    return a;
  }
  void buildPairs(const vector<Row>&base){
    int E=allowed.size();incompat.resize(E); singleton.resize(E);
    for(int i=0;i<E;i++){Bits x;x.set(i);adj=graphOf(x);assert(status(singleton[i],&base)>=0);}
    for(int i=0;i<E;i++)for(int j=i+1;j<E;j++){
      Bits x;x.set(i);x.set(j);adj=graphOf(x);vector<Row> upper=singleton[i],rows;
      for(int w:out)for(int a=0;a<M;a++)upper[w][a]=min(upper[w][a],singleton[j][w][a]);
      bool ok=true;for(int w:out)if(!valid(upper[w])){ok=false;break;}
      if(!ok||status(rows,&upper)<0){incompat[i].set(j);incompat[j].set(i);}else pairrows.emplace_back(i,j,move(rows));++pairTests;
    }
    adj=baseAdj;int total=0;for(auto& x:incompat)total+=x.count();cout<<" pairConf="<<total/2<<flush;
  }
  void insert_min(vector<Bits>& a,const Bits&x){for(auto &y:a)if(contains(x,y))return;a.erase(remove_if(a.begin(),a.end(),[&](auto &y){return contains(y,x);}),a.end());a.push_back(x);}
  Bits setup(){assert(allowed.size()<512);baseAdj=adj;for(int a=0;a<32;a++)for(int b=0;b<32;b++)eno[a][b]=-1;Bits all;
    for(int j=0;j<(int)allowed.size();j++){auto[a,b]=allowed[j];eno[a][b]=eno[b][a]=j;all.set(j);}return all;}
  vector<Mask> graphOf(const Bits&bits){auto a=baseAdj;for(int j=0;j<(int)allowed.size();j++)if(bits[j]){auto[v,w]=allowed[j];a[v]|=Mask(1)<<w;a[w]|=Mask(1)<<v;}return a;}
  bool reachpath(Mask mask,int v,int depth,int t,int need){
    ++witnessStates;path[depth-1]=v;
    if(v==t){if(depth<need)return false;found.reset();for(int i=1;i<depth;i++){int j=eno[path[i-1]][path[i]];if(j>=0)found.set(j);}return true;}
    Mask vb=Mask(1)<<v, &at=seen[mask];if(at&vb)return false;if(!at)touched.push_back(mask);at|=vb;
    Mask nb=oracleAdj[v]&~mask;
    if(depth+1<need)nb&=~(Mask(1)<<t);
    if(depth<need && (__builtin_popcount(nb)<=2 || depth>n/2)){
      Mask reach=vb,front=reach,avail=(full&~mask)|reach;
      while(front){int a=__builtin_ctz(front);front&=front-1;Mask x=oracleAdj[a]&avail&~reach;reach|=x;front|=x;}
      if(!(reach>>t&1u)||depth+__builtin_popcount(reach)-1<need)return false;}
    Mask base=nb&baseAdj[v];
    for(int phase=0;phase<2;phase++){Mask q=phase?(nb&~base):base;while(q){Mask b=q&-q;q-=b;int u=__builtin_ctz(b);if(reachpath(mask|b,u,depth+1,t,need))return true;}}
    return false;
  }
  bool possible(const Bits &avail,int w,int t,int d,Bits&support){
    ++oracleCalls;oracleAdj=graphOf(avail);bool ok=reachpath(Mask(1)<<w,w,1,t,n-d);
    for(auto mask:touched)seen[mask]=0;touched.clear();if(ok)support=found;return ok;
  }
  bool improvement(const Bits&avail,int w,int a,int b,int d,Bits&support){
    return possible(avail,w,s[a],d,support)||possible(avail,w,s[b],d,support);
  }
  bool solve(Bits chosen,Bits avail,vector<Row>&rows,Bits&solution){
    ++searchNodes;if(conflict(chosen))return false;avail=propagate(chosen,avail);if(!searched.insert({chosen,avail}).second)return false;
    Bits best;int bw=-1,ba=-1,bb=-1,bd=-1;vector<tuple<int,int,int,int>> ties;
    for(int w:out)for(int a=0;a<M;a++)for(int b=a+1;b<M;b++)if(rows[w][a]==rows[w][b])ties.emplace_back(rows[w][a]-1,w,a,b);
    if(ties.empty()){solution=chosen;return true;}
    sort(ties.begin(),ties.end());
    for(auto [d,w,a,b]:ties){Bits supp;if(!improvement(avail,w,a,b,d,supp))return false;
      Bits x=supp&~chosen;assert(x.any());if(bw<0||x.count()<best.count()){best=x;bw=w;ba=a;bb=b;bd=d;}
      if(best.count()==1)break; }
    for(int j=0;j<(int)allowed.size();j++)if(best[j]){Bits x=best;x.reset(j);Bits y;
      if(improvement(chosen|x,bw,ba,bb,bd,y))best=y&~chosen;}
    assert(best.any());
    auto attempt=[&](Bits c,Bits a)->bool{if(conflict(c))return false;if(c==chosen)return solve(c,a,rows,solution);
      auto old=adj;adj=graphOf(c);vector<Row> child;int z=status(child,&rows);bool ret=false;
      if(z<0)insert_min(conflicts,c);else ret=solve(c,a,child,solution);adj=move(old);return ret;};
    if(attempt(chosen|best,avail))return true;
    Bits c=chosen;
    for(int j=0;j<(int)allowed.size();j++)if(best[j]){Bits a=avail;a.reset(j);if(attempt(c,a))return true;c.set(j);if(conflict(c))break;}
    return false;
  }
  bool satSolve(const vector<Row>&base,Bits&solution,int maxIter=1000000){
    struct SAT{
      Z3_context c;Z3_solver solver;Z3_sort bs,rs;int name=0;uint64_t clauses=0;Z3_ast TT,FF;
      SAT(){auto cfg=Z3_mk_config();Z3_set_param_value(cfg,"model","true");c=Z3_mk_context(cfg);Z3_del_config(cfg);solver=Z3_mk_solver(c);Z3_solver_inc_ref(c,solver);bs=Z3_mk_bool_sort(c);rs=Z3_mk_bv_sort(c,5);TT=Z3_mk_true(c);FF=Z3_mk_false(c);}
      ~SAT(){Z3_solver_dec_ref(c,solver);Z3_del_context(c);}
      Z3_ast var(Z3_sort sort=nullptr){return Z3_mk_const(c,Z3_mk_string_symbol(c,("v"+to_string(++name)).c_str()),sort?sort:bs);}
      Z3_ast neg(Z3_ast a){return Z3_mk_not(c,a);}Z3_ast eq(Z3_ast a,Z3_ast b){return Z3_mk_eq(c,a,b);}
      Z3_ast either(const vector<Z3_ast>&a){return a.empty()?FF:a.size()==1?a[0]:Z3_mk_or(c,a.size(),a.data());}
      void add(Z3_ast a){Z3_solver_assert(c,solver,a);++clauses;}
      void clause(vector<Z3_ast> a){add(either(a));}
      void imply(Z3_ast a,Z3_ast b){clause({neg(a),b});}
      void atMostOne(const vector<Z3_ast>&a){if(a.size()>1)add(Z3_mk_atmost(c,a.size(),a.data(),1));}
      Z3_ast num(int a){return Z3_mk_unsigned_int64(c,a,rs);}
      bool value(Z3_model m,Z3_ast a){Z3_ast val;assert(Z3_model_eval(c,m,a,true,&val));int v=Z3_get_bool_value(c,val);assert(v!=0);return v==1;}
    } sat;
    int E=allowed.size();vector<Z3_ast> xs(E);for(auto& x:xs)x=sat.var();
    vector<vector<vector<Z3_ast>>> ys(n,vector<vector<Z3_ast>>(M));
    auto y=[&](int w,int a,int d)->Z3_ast{if(d<0)return sat.FF;if(d>=base[w][a])return sat.TT;return ys[w][a][d];};
    for(int w:out)for(int a=0;a<M;a++){auto &v=ys[w][a];v.resize(base[w][a]);for(auto& z:v)z=sat.var();for(int d=0;d+1<(int)v.size();d++)sat.imply(v[d],v[d+1]);}
    for(int w:out)for(int a=0;a<M;a++)for(int b=a+1;b<M;b++)for(int d=0;d<=min(base[w][a],base[w][b]);d++)sat.clause({sat.neg(y(w,a,d)),y(w,a,d-1),sat.neg(y(w,b,d)),y(w,b,d-1)});
    for(int i=0;i<E;i++)for(int j=i+1;j<E;j++)if(incompat[i][j])sat.clause({sat.neg(xs[i]),sat.neg(xs[j])});
    for(int i=0;i<E;i++)for(int w:out)for(int a=0;a<M;a++)if(singleton[i][w][a]<base[w][a])sat.clause({sat.neg(xs[i]),y(w,a,singleton[i][w][a])});
    for(auto&[i,j,rr]:pairrows)for(int w:out)for(int a=0;a<M;a++)if(rr[w][a]<min(singleton[i][w][a],singleton[j][w][a]))sat.clause({sat.neg(xs[i]),sat.neg(xs[j]),y(w,a,rr[w][a])});
    struct Arc{int u,v;Z3_ast z;};struct Witness{bool built=false;vector<Arc> arcs;vector<Z3_ast> used;};
    vector<vector<Witness>> witnesses(n,vector<Witness>(M));int builtCount=0;vector<Mask> maximal=graphOf([&](){Bits a;for(int e=0;e<E;e++)a.set(e);return a;}());
    auto buildWitness=[&](int w,int a){
      auto& wit=witnesses[w][a];assert(!wit.built);wit.built=true;++builtCount;int t=s[a];
      vector<vector<Z3_ast>> in(n),outgoing(n);vector<vector<Z3_ast>> arc(n,vector<Z3_ast>(n,nullptr));
      for(int u=0;u<n;u++)if(u!=t){Mask nb=maximal[u]&~(Mask(1)<<w);while(nb){Mask b=nb&-nb;nb-=b;int v=__builtin_ctz(b);Z3_ast z=sat.var();arc[u][v]=z;wit.arcs.push_back({u,v,z});outgoing[u].push_back(z);in[v].push_back(z);int e=eno[u][v];if(e>=0)sat.imply(z,xs[e]);}}
      wit.used.resize(n);
      for(int v=0;v<n;v++){sat.atMostOne(in[v]);sat.atMostOne(outgoing[v]);if(v==w){sat.add(sat.either(outgoing[v]));wit.used[v]=sat.TT;}else if(v==t){sat.add(sat.either(in[v]));wit.used[v]=sat.TT;}else{wit.used[v]=sat.either(in[v]);sat.add(sat.eq(wit.used[v],sat.either(outgoing[v])));}}
      for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(arc[u][v]&&arc[v][u])sat.clause({sat.neg(arc[u][v]),sat.neg(arc[v][u])});
      for(int d=0;d<base[w][a];d++)sat.imply(y(w,a,d),Z3_mk_atleast(sat.c,n,wit.used.data(),n-d));
    };
    auto cutCycles=[&](int w,int a,Z3_model mod){
      auto& wit=witnesses[w][a];assert(wit.built);int t=s[a];vector<int> next(n,-1);for(auto arc:wit.arcs)if(sat.value(mod,arc.z)){assert(next[arc.u]<0);next[arc.u]=arc.v;}
      Mask visited=0;int x=w;while(x!=t){assert(x>=0&&next[x]>=0&&!(visited>>x&1));visited|=Mask(1)<<x;x=next[x];}visited|=Mask(1)<<t;
      bool progress=false;
      for(int u=0;u<n;u++)if(next[u]>=0&&!(visited>>u&1)){
        Mask cyc=0;int v=u;do{assert(v>=0&&next[v]>=0&&!(visited>>v&1)&&!(cyc>>v&1));cyc|=Mask(1)<<v;v=next[v];}while(v!=u);visited|=cyc;
        vector<Z3_ast> exits;for(auto arc:wit.arcs)if((cyc>>arc.u&1)&&!(cyc>>arc.v&1))exits.push_back(arc.z);
        // If a valid w-t path visits any vertex of this cycle set, it must leave the set.
        for(int v=0;v<n;v++)if(cyc>>v&1){auto c=exits;c.push_back(sat.neg(wit.used[v]));sat.clause(move(c));}progress=true;
      }
      return progress;
    };
    auto learnPath=[&](const Bits& chosen,int w,int a,int d){Bits sup;assert(possible(chosen,w,s[a],d,sup));vector<Z3_ast> c;for(int e=0;e<E;e++)if(sup[e])c.push_back(sat.neg(xs[e]));c.push_back(y(w,a,d));sat.clause(c);};
    cout<<" satInitialClauses="<<sat.clauses<<flush;
    for(int iter=1;iter<=maxIter;iter++){
      int check=Z3_solver_check(sat.c,sat.solver);if(check==-1){cout<<" satUNSAT iterations="<<iter<<" built="<<builtCount<<" clauses="<<sat.clauses<<flush;return false;}if(check==0){cerr<<"unknown: "<<Z3_solver_get_reason_unknown(sat.c,sat.solver)<<endl;exit(3);}assert(check==1);
      auto mod=Z3_solver_get_model(sat.c,sat.solver);Z3_model_inc_ref(sat.c,mod);Bits chosen;for(int e=0;e<E;e++)if(sat.value(mod,xs[e]))chosen.set(e);vector<Row> claimed(n);
      for(int w:out)for(int a=0;a<M;a++){int d=0;while(d<base[w][a]&&!sat.value(mod,y(w,a,d)))++d;claimed[w][a]=d;}
      if(iter%20==1)cerr<<"iter "<<iter<<" edges "<<chosen.count()<<" witnesses "<<builtCount<<" clauses "<<sat.clauses<<endl;
      adj=graphOf(chosen);vector<Row> rr;int z=status(rr,&base);if(z==0){Z3_model_dec_ref(sat.c,mod);solution=chosen;return true;}
      bool progress=false;
      if(z<0){int w=failedW;for(int a=0;a<M;a++)if(rr[w][a]<claimed[w][a]){learnPath(chosen,w,a,rr[w][a]);progress=true;}assert(progress);}
      else{
        // A tie in the exact row forces a mismatch with the model's distinct claims.
        for(int w:out)for(int a=0;a<M;a++)if(rr[w][a]<claimed[w][a]){learnPath(chosen,w,a,rr[w][a]);progress=true;}
        if(!progress){vector<tuple<int,int,int>> need;for(int w:out)for(int a=0;a<M;a++)if(rr[w][a]>claimed[w][a])need.emplace_back(claimed[w][a],w,a);sort(need.begin(),need.end());int newCount=0;for(auto [d,w,a]:need){if(witnesses[w][a].built){assert(cutCycles(w,a,mod));progress=true;}else if(newCount<2){buildWitness(w,a);++newCount;progress=true;}}}
      }
      Z3_model_dec_ref(sat.c,mod);assert(progress);
    }
    cerr<<"iteration limit reached, no exclusion"<<endl;exit(4);
  }

};
vector<int> canon(vector<int>g){auto b=g;for(int d=0;d<2;d++){for(int k=0;k<M;k++){b=min(b,g);rotate(g.begin(),g.begin()+1,g.end());}reverse(g.begin(),g.end());}return b;}
set<vector<int>> patterns(int n){set<vector<int>>ans;vector<int>g(M);int G=n-M;
  function<void(int,int)> rec=[&](int i,int rem){if(i==M){if(rem)return;
    if(G<M*(M-1)/2+*max_element(g.begin(),g.end())+1)return;
    ans.insert(canon(g));return;}
    for(int x=2;x<=rem-2*(M-i-1);x++){g[i]=x;rec(i+1,rem-x);}};
  rec(0,G);return ans;}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):25;int end=argc>2?atoi(argv[2]):n;int only=argc>3?atoi(argv[3]):0;int mode=argc>4?atoi(argv[4]):0;
  for(;n<=end;n++){
    auto ps=patterns(n);cout<<"n="<<n<<" patterns="<<ps.size()<<endl;
    int idx=0;for(auto g:ps){++idx;if(only&&idx!=only)continue;cout<<"pattern "<<idx<<":";for(int x:g)cout<<" "<<x;cout<<flush;
      Solver s(g);vector<Row> base;int z=s.status(base);cout<<" base="<<z<<flush;
      if(z<0){cout<<endl;continue;}
      if(!z){cout<<" FOUND base"<<endl;return 0;}
      for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(!s.edge(a,b)){
        s.add(a,b);vector<Row> c;if(s.status(c,&base)>=0)s.allowed.emplace_back(a,b);s.del(a,b);
      }
      cout<<" allowed="<<s.allowed.size()<<" states="<<states<<" rows="<<rowcalls<<flush;
      if(mode==1){cout<<" edges:";for(auto [a,b]:s.allowed)cout<<" "<<a<<","<<b;cout<<endl;continue;}
      auto all=s.setup();s.buildPairs(base);Solver::Bits sol;
      if(s.satSolve(base,sol)){
        cout<<" FOUND nodes="<<s.searched.size()<<" edges:";for(int j=0;j<(int)s.allowed.size();j++)if(sol[j]){auto[a,b]=s.allowed[j];cout<<" "<<a<<","<<b;}cout<<endl;return 0;
      }
      cout<<" excluded searched="<<s.searched.size()<<" conflicts="<<s.conflicts.size()<<" oracleCalls="<<s.oracleCalls<<" witnessStates="<<witnessStates<<endl;
    }
    if(!only)cout<<"EXCLUDED n="<<n<<" states="<<states<<" rows="<<rowcalls<<" witnessStates="<<witnessStates<<endl;
  }
}
