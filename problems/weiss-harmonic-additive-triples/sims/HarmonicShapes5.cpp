#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <stdexcept>
#include <unordered_set>
#include <vector>
using namespace std;
using Key=vector<int>;
struct Hash { size_t operator()(const Key& k) const { size_t h=k.size();for(int i:k)h=(h^(size_t(i)+0x9e3779b9+(h<<6)+(h>>2)));return h; } };
struct Edge{array<int,3> v; int shape;};
struct Solver{
 int N, K, W; vector<Edge>E; vector<vector<int>> inc; vector<pair<int,int>> shapes; vector<char> active,used; vector<int> chosen,witness; vector<int> prefixes; unordered_set<Key,Hash> seen; vector<uint64_t> counts; uint64_t nodes=0,sets=0; chrono::steady_clock::time_point start=chrono::steady_clock::now();
 struct Core{vector<uint64_t> v; explicit Core(int W):v(W,0){} void add(int x){v[x/64]|=uint64_t(1)<<(x%64);} void join(const Core& c){for(size_t j=0;j<v.size();++j)v[j]|=c.v[j];}};
 Solver(int n,int k):N(n),K(k),W((n+64)/64),inc(n+1),used(size_t(n)*(n+1)+1,0),counts(k+1,0){
  // Enumerate coprime primitive pairs (u,v), then every positive scale k.
  // Every harmonic edge with min<=N appears exactly once, since gcd(a,b)=k(u+v).
  shapes.push_back({0,0});map<pair<int,int>,int> sid;
  for(int u=1;u*u<=N;u++)for(int v=u+1;u*v<=N;v++)if(gcd(u,v)==1){
    int lo=max(1,(4+u*v-1)/(u*v));
    for(int k=lo;k*u*v<=N;k++){
      int c=k*u*v,a=k*u*(u+v),b=k*v*(u+v);
      assert(c<a&&a<b&&1LL*a*b==1LL*c*(a+b));
      int s=0;if(a!=c+1){auto [it,new_]=sid.emplace(make_pair(u,v),shapes.size());if(new_)shapes.push_back({u,v});s=it->second;}
      int i=E.size();E.push_back({{c,a,b},s});for(int x:{c,a,b})if(x<=N)inc[x].push_back(i);
    }
  }
  active.assign(shapes.size(),0);active[0]=1;
  // Deterministic lexicographic edges, and independently sorted finite prefixes.
  for(auto &I:inc)sort(I.begin(),I.end(),[&](int a,int b){return E[a].v<E[b].v;});
  for(int p:{20,35,50,80,120,180,250,350,500,700,1000,1500,2000,3000,5000,N}){prefixes.push_back(min(p,N));}
  sort(prefixes.begin(),prefixes.end());prefixes.erase(unique(prefixes.begin(),prefixes.end()),prefixes.end());
 }
 bool available(int e){auto &x=E[e];return active[x.shape]&&!used[x.v[0]]&&!used[x.v[1]]&&!used[x.v[2]];}
 void add(int e){assert(available(e));for(int x:E[e].v)used[x]=1;chosen.push_back(e);}
 void undo(size_t s){while(chosen.size()>s){int e=chosen.back();chosen.pop_back();for(int x:E[e].v){assert(used[x]);used[x]=0;}}}
 bool rec(int P,Core& core){++nodes;size_t base=chosen.size();vector<int> opts,tmp;int best;
  while(true){
   int bv=0;best=1<<30;opts.clear();
   for(int v=4;v<=P;v++)if(!used[v]){
    tmp.clear();for(int e:inc[v])if(available(e)){tmp.push_back(e);if(int(tmp.size())>=best)break;}
    if(tmp.empty()){core.add(v);undo(base);return false;}
    if(int(tmp.size())<best){best=tmp.size();bv=v;opts=tmp;if(best==1)break;}
   }
   if(!bv){witness=chosen;undo(base);return true;}
   core.add(bv);
   if(best!=1)break;
   add(opts[0]);
  }
  size_t mark=chosen.size();
  for(int e:opts){add(e);Core branch(W);if(rec(P,branch)){undo(base);return true;}undo(mark);core.join(branch);}
  undo(base);return false;
 }
 bool run(Key& key){
  if(!seen.insert(key).second)return false;
  ++sets;++counts[key.size()];
  if(sets%100000==0)cerr<<"progress sets="<<sets<<" nodes="<<nodes<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" depth="<<key.size()<<"\n";
  Core core(W); bool sat=true;for(int p:prefixes){core=Core(W);assert(chosen.empty());if(!rec(p,core)){sat=false;break;}}
  if(sat){
   vector<int> all;for(int e:witness)for(int v:E[e].v)all.push_back(v);sort(all.begin(),all.end());assert(adjacent_find(all.begin(),all.end())==all.end());for(int v=4;v<=N;v++)assert(binary_search(all.begin(),all.end(),v));
   cout<<"SAT N="<<N<<" K="<<K<<" shapes=";for(int s:key)cout<<" ("<<shapes[s].first<<","<<shapes[s].second<<")";cout<<" edges="<<witness.size()<<"\n";
   for(int e:witness)cout<<E[e].v[0]<<" "<<E[e].v[1]<<" "<<E[e].v[2]<<"\n";
   return true;
  }
  if((int)key.size()==K)return false;
  vector<int> options;for(int v=4;v<=N;v++)if(core.v[v/64]>>(v%64)&1)for(int e:inc[v]){int s=E[e].shape;if(!active[s])options.push_back(s);}
  sort(options.begin(),options.end());options.erase(unique(options.begin(),options.end()),options.end());sort(options.begin(),options.end(),[&](int a,int b){return shapes[a]<shapes[b];});
  for(int s:options){auto it=lower_bound(key.begin(),key.end(),s);size_t pos=it-key.begin();key.insert(it,s);active[s]=1;if(run(key))return true;active[s]=0;key.erase(key.begin()+pos);}
  return false;
 }
};
int main(int argc,char**argv){if(argc!=3)throw runtime_error("N K");int n=stoi(argv[1]),k=stoi(argv[2]);if(n<4||n>15000||k<0||k>15)throw runtime_error("bounds");Solver s(n,k);cerr<<"N="<<n<<" K="<<k<<" edges="<<s.E.size()<<" shapes="<<s.shapes.size()-1<<"\n";Key key;bool sat=s.run(key);if(!sat){cout<<"UNSAT N="<<n<<" K="<<k<<" sets="<<s.sets<<" nodes="<<s.nodes<<" depth_counts=";for(auto v:s.counts)cout<<" "<<v;cout<<"\n";}return 0;}
