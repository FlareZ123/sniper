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
using namespace std;
using Mask=uint32_t;
static constexpr int M=5;
static uint64_t rowcalls=0,states=0,witnessStates=0;
using Row=array<int,M>;
struct Solver {
  int n; vector<int> s,out,g; vector<Mask> adj; Mask sm=0,full;
  vector<Mask> seen,touched; array<int,32> center;
  Row f; bool failed=false; bool early=true;
  vector<pair<int,int>> allowed;
  int eno[32][32]; vector<Mask> baseAdj;
  using Bits=bitset<512>;
  struct Key {Bits chosen,avail;bool operator==(const Key&b)const{return chosen==b.chosen&&avail==b.avail;}};
  struct KH {size_t operator()(const Key&k)const{return hash<Bits>{}(k.chosen)^(hash<Bits>{}(k.avail)*size_t(0x9e3779b97f4a7c15ULL));}};
  unordered_set<Key,KH> searched;
  vector<Bits> conflicts; vector<Bits> incompat; vector<vector<Row>> singleton; vector<Bits> pairOnly; uint64_t pairTests=0;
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
    for(int w:order){auto [r,ok]=row(w,parent?&(*parent)[w]:nullptr);if(!ok)return -1;rows[w]=r;auto z=r;sort(z.begin(),z.end());for(int j=1;j<M;j++)ties+=z[j]==z[j-1];}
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
      if(!ok||status(rows,&upper)<0){incompat[i].set(j);incompat[j].set(i);}++pairTests;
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
      if(s.solve(Solver::Bits{},all,base,sol)){
        cout<<" FOUND nodes="<<s.searched.size()<<" edges:";for(int j=0;j<(int)s.allowed.size();j++)if(sol[j]){auto[a,b]=s.allowed[j];cout<<" "<<a<<","<<b;}cout<<endl;return 0;
      }
      cout<<" excluded searched="<<s.searched.size()<<" conflicts="<<s.conflicts.size()<<" oracleCalls="<<s.oracleCalls<<" witnessStates="<<witnessStates<<endl;
    }
    if(!only)cout<<"EXCLUDED n="<<n<<" states="<<states<<" rows="<<rowcalls<<" witnessStates="<<witnessStates<<endl;
  }
}
