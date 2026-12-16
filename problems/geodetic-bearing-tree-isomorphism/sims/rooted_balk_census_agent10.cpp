// Independent geodetic rooted-deck census via unlabeled rooted spanning trees
// and same-tier edges. No canonical connected-graph generator or data files.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
constexpr int MAXN=16;
using Bits=uint32_t;
using Adj=array<Bits,MAXN>;
struct Rooted {int size; vector<int> child;};
vector<Rooted> rt;
vector<vector<int>> by_size(MAXN+1);
map<vector<int>,int> lookup;
int N;
uint64_t states=0, leaves=0, geo=0, rooted_min=0, iso_tests=0;
struct State {Adj a{},pending{};};
struct Rec {Adj a; array<int,MAXN> type{};};
map<vector<int>,vector<Rec>> decks;
int pop(Bits x){return __builtin_popcount(x);}
int first(Bits x){assert(x);return __builtin_ctz(x);}
Bits bit(int i){return Bits(1)<<i;}
void generate_rooted(int n){
 vector<int> cur;
 function<void(int,int)> go=[&](int left,int lo){
   if(!left){int id=rt.size();rt.push_back({n,cur});by_size[n].push_back(id);bool ok=lookup.emplace(cur,id).second;assert(ok);return;}
   for(int i=lo;i<(int)rt.size()&&rt[i].size<=left;++i){cur.push_back(i);go(left-rt[i].size,i);cur.pop_back();}
 };
 go(n-1,0);
}
void tree(int id,int p,int d,State &s,array<int,MAXN>&depth,int& k){
 int u=k++;depth[u]=d;
 if(p>=0){s.a[u]|=bit(p);s.a[p]|=bit(u);}
 for(int x:rt[id].child)tree(x,u,d+1,s,depth,k);
}
void forget(State&s,int u,int v){s.pending[u]&=~bit(v);s.pending[v]&=~bit(u);}
// Closure for the necessary distance-two condition: two distinct common
// neighbors of a nonadjacent pair would give two length-two geodesics.
// Force that pair adjacent if the edge is still allowed, otherwise reject.
bool insert(State&s,int u,int v){
 if(s.a[u]&bit(v))return true;
 if(!(s.pending[u]&bit(v)))return false;
 forget(s,u,v);s.a[u]|=bit(v);s.a[v]|=bit(u);
 Bits nv=s.a[v]&~bit(u),nu=s.a[u]&~bit(v);
 for(;nv;nv&=nv-1){int w=first(nv);if(!(s.a[u]&bit(w))&&pop(s.a[u]&s.a[w])>=2&&!insert(s,u,w))return false;}
 for(;nu;nu&=nu-1){int w=first(nu);if(!(s.a[v]&bit(w))&&pop(s.a[v]&s.a[w])>=2&&!insert(s,v,w))return false;}
 return true;
}
// Exact independent BFS, storing parents. For any successful root, recover
// the complete unlabeled rooted tree type via the pre-generated type table.
bool rooted_code(const Adj&a,int r,int &code){
 array<int,MAXN>d,p,q,ty;d.fill(-1);p.fill(-1);d[r]=0;q[0]=r;
 int tail=1;
 for(int h=0;h<tail;++h){int u=q[h];for(Bits z=a[u];z;z&=z-1){int v=first(z);
   if(d[v]<0){d[v]=d[u]+1;p[v]=u;q[tail++]=v;}
   else if(d[v]==d[u]+1&&p[v]!=u)return false;
 }}
 if(tail!=N)return false;
 array<vector<int>,MAXN> children;
 for(int k=N-1;k>=0;--k){int u=q[k];auto&c=children[u];sort(c.begin(),c.end());auto it=lookup.find(c);assert(it!=lookup.end());ty[u]=it->second;if(p[u]>=0)children[p[u]].push_back(ty[u]);}
 code=ty[r];return true;
}
// Exact adjacency-preserving bijection search. Rooted type constraints are
// necessary only; the final branch checks all adjacency pairs, not hashes.
bool iso(const Rec&A,const Rec&B){
 ++iso_tests;
 array<int,MAXN>f;f.fill(-1);Bits used=0;
 function<bool(int)> go=[&](int k){
  if(k==N)return true;
  int u=-1;Bits best=0;int sz=N+1;
  for(int x=0;x<N;++x)if(f[x]<0){Bits cand=0;
    for(int y=0;y<N;++y)if(!(used&bit(y))&&A.type[x]==B.type[y]){
      bool ok=true;for(int z=0;z<N;++z)if(f[z]>=0&&bool(A.a[x]&bit(z))!=bool(B.a[y]&bit(f[z]))){ok=false;break;}
      if(ok)cand|=bit(y);
    }
    int c=pop(cand);if(c<sz){sz=c;best=cand;u=x;if(c<=1)break;}
  }
  if(!best)return false;
  for(Bits z=best;z;z&=z-1){int y=first(z);f[u]=y;used|=bit(y);if(go(k+1))return true;used&=~bit(y);f[u]=-1;}
  return false;
 };
 return go(0);
}
void process(const Adj&a,int root_type){
 ++leaves;Rec r;r.a=a;
 for(int v=0;v<N;++v)if(!rooted_code(a,v,r.type[v]))return;
 ++geo;assert(r.type[0]==root_type);
 // Every graph has a vertex with minimum rooted type ID; retain only such
 // rootings. No isomorphism class is lost, and code IDs are exact.
 if(*min_element(r.type.begin(),r.type.begin()+N)!=root_type)return;
 ++rooted_min;
 vector<int>d(r.type.begin(),r.type.begin()+N);sort(d.begin(),d.end());
 auto& bucket=decks[d];for(const Rec&old:bucket)if(iso(old,r))return;
 bucket.push_back(r);
}
void search(const State&s,int root_type){
 ++states;
 int u=-1,v=-1;
 // Work on the first undecided edge (upper triangle). The present branch
 // may force other undecided edges; the absent branch fixes this one absent.
 for(int i=0;i<N;++i)if(s.pending[i]){u=i;v=first(s.pending[i]);break;}
 if(u<0){process(s.a,root_type);return;}
 State absent=s;forget(absent,u,v);search(absent,root_type);
 State present=s;if(insert(present,u,v))search(present,root_type);
}
string edges(const Adj&a){string out;for(int u=0;u<N;++u)for(int v=u+1;v<N;++v)if(a[u]&bit(v)){if(!out.empty())out+=",";out+=to_string(u)+"-"+to_string(v);}return out;}
int main(int argc,char**argv){
 int lo=1,hi=11;if(argc>=2)hi=atoi(argv[1]);if(argc>=3)lo=atoi(argv[2]);assert(1<=lo&&lo<=hi&&hi<=MAXN);
 for(N=1;N<=hi;++N){generate_rooted(N);if(N<lo)continue;
   decks.clear();states=leaves=geo=rooted_min=iso_tests=0;
   auto start=chrono::steady_clock::now();
   for(int id:by_size[N]){State s;array<int,MAXN>depth{};int k=0;tree(id,-1,0,s,depth,k);assert(k==N);
     for(int u=0;u<N;++u)for(int v=u+1;v<N;++v)if(depth[u]==depth[v]){assert(!(s.a[u]&bit(v)));s.pending[u]|=bit(v);s.pending[v]|=bit(u);}
     search(s,id);
   }
   size_t num=0,amb=0,largest=0;for(auto&[d,b]:decks){num+=b.size();largest=max(largest,b.size());if(b.size()>1){++amb;cout<<"collision n="<<N<<" size="<<b.size()<<"\n";for(auto&r:b)cout<<"  "<<edges(r.a)<<"\n";}}
   cout<<"n="<<N<<" trees="<<by_size[N].size()<<" states="<<states<<" local="<<leaves<<" rooted_geodetic="<<geo<<" min_root="<<rooted_min<<" iso_tests="<<iso_tests<<" geodetic="<<num<<" decks="<<decks.size()<<" ambiguous="<<amb<<" max="<<largest<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
}
