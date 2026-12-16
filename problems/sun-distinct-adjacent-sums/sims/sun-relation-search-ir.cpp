#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <limits>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int MAXN=13;
using V=array<long long,MAXN>;
int N;
long long maxAbs=0;
static long long checked(__int128 v){assert(v>=-((__int128)1<<50)&&v<=((__int128)1<<50));long long x=(long long)v;maxAbs=max(maxAbs,x<0?-x:x);return x;}
static void submul(long long& a,long long q,long long b){a=checked((__int128)a-(__int128)q*b);}
// Exact row Hermite reduction. Each row has positive pivot, rows in increasing
// pivot order, entries above each pivot reduced to [0,pivot).
struct Lattice {
 vector<V> a;
 static int pivot(const V& v){for(int i=0;i<N;i++)if(v[i])return i;return N;}
 void add(V v){
  int p=0;
  for(int i=0;i<(int)a.size()&&p<N;i++){
   p=pivot(v); if(p==N){normalize();return;}
   int q=pivot(a[i]);
   if(p<q){a.insert(a.begin()+i,v); normalize();return;}
   if(p>q)continue;
   while(v[p]){
    long long k=a[i][p]/v[p];
    for(int j=p;j<N;j++)submul(a[i][j],k,v[j]);
    swap(a[i],v);
   }
   if(a[i][p]<0)for(int j=p;j<N;j++)a[i][j]=-a[i][j];
  }
  if(pivot(v)<N)a.push_back(v);
  normalize();
 }
 void normalize(){
  for(int i=0;i<(int)a.size();i++){
   int p=pivot(a[i]);assert(p<N);
   if(a[i][p]<0)for(int j=p;j<N;j++)a[i][j]=-a[i][j];
   for(int k=0;k<i;k++){
    long long d=a[i][p], x=a[k][p]; long long q=x/d; if(x<0&&x%d)q--;
    if(q)for(int j=p;j<N;j++)submul(a[k][j],q,a[i][j]);
   }
  }
 }
 // Detect dependence of row residues mod 2, divide a dependent sum by 2,
 // and add it. Each addition strictly increases lattice index toward saturation.
 void sat2(){
  while(true){
   array<unsigned,MAXN> bas{},comb{}; unsigned dep=0;
   for(unsigned i=0;i<a.size();i++){
    unsigned x=0, c=1u<<i;
    for(int j=0;j<N;j++)if(a[i][j]&1)x|=1u<<j;
    for(int j=0;j<N;j++)if((x>>j)&1){if(bas[j]){x^=bas[j];c^=comb[j];}else{bas[j]=x;comb[j]=c;break;}}
    if(!x){dep=c;break;}
   }
   if(!dep)return;
   V v{};for(unsigned i=0;i<a.size();i++)if((dep>>i)&1)for(int j=0;j<N;j++)v[j]=checked((__int128)v[j]+a[i][j]);
   for(int j=0;j<N;j++){assert(v[j]%2==0);v[j]/=2;}
   assert(!contains(v));add(v);
  }
 }
 bool contains(V v)const{
  for(auto& row:a){int p=pivot(row);if(v[p]%row[p])return false;long long q=v[p]/row[p];if(q)for(int j=p;j<N;j++)submul(v[j],q,row[j]);}
  return pivot(v)==N;
 }
 bool distinct()const{for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){V v{};v[i]=1;v[j]=-1;if(contains(v))return false;}return true;}
 string key()const{string s;for(auto&r:a)for(int j=0;j<N;j++){assert(r[j]>=-32768&&r[j]<=32767);unsigned x=unsigned(r[j]+32768);s.push_back(char(x));s.push_back(char(x>>8));}return s;}
};
struct Rel{int u,v,w,x;V vec;};
vector<Rel> rels;
int rid[MAXN][MAXN][MAXN][MAXN];
vector<vector<int>> cycles;

vector<vector<int>> sym;
vector<vector<int>> relMap;
using Bits=array<uint64_t,24>;
struct Hash { size_t operator()(const Bits& a) const {size_t h=0;for(auto x:a)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
unordered_set<Bits,Hash> canonMemo;
long long nodes=0, leaves=0, infeas=0, memoHits=0, maxDepth=0;
unordered_set<string> memo;
long long lim=0;
void init(){
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=0;k<N;k++)for(int l=k+1;l<N;l++)if(i<k&&i!=l&&j!=k&&j!=l){
  V v{};v[i]=v[j]=1;v[k]=v[l]=-1;int id=rels.size();rels.push_back({i,j,k,l,v});
  rid[i][j][k][l]=rid[j][i][k][l]=rid[i][j][l][k]=rid[j][i][l][k]=id;
  rid[k][l][i][j]=rid[l][k][i][j]=rid[k][l][j][i]=rid[l][k][j][i]=id;
 }
 vector<int> p(N);iota(p.begin(),p.end(),0);
 auto makecycle=[&](const vector<int>&p){vector<int> c;
  for(int i=0;i<N;i++)for(int j=i+2;j<N;j++)if(i||j!=N-1)c.push_back(rid[p[i]][p[(i+1)%N]][p[j]][p[(j+1)%N]]);
  return c;
 };
 // A deterministic sample of cycles; if no sample works, exhaust all cycles.
 mt19937 gen(20261213);
 const int sampleCount=8192;
 for(int q=0;q<sampleCount;q++){shuffle(p.begin()+1,p.end(),gen);cycles.push_back(makecycle(p));}
 cerr<<"N="<<N<<" rels="<<rels.size()<<" sampled cycles="<<cycles.size()<<"\n";
}
vector<int> makeCycle(const vector<int>&p){vector<int>c;for(int i=0;i<N;i++)for(int j=i+2;j<N;j++)if(i||j!=N-1)c.push_back(rid[p[i]][p[(i+1)%N]][p[j]][p[(j+1)%N]]);return c;}
// Individualization-refinement of the pair-incidence colored graph.
// Leaf keys are the full forced-relation hypergraph, not just pair counts.
struct Canon {
 const vector<int>& f; int same[MAXN][MAXN]{},opp[MAXN][MAXN]{}; Bits best;
 array<int,MAXN> twin{};
 using Colors=array<int,MAXN>;
 Canon(const vector<int>& forced):f(forced){best.fill(UINT64_MAX);
  for(int id:f){auto&r=rels[id];same[r.u][r.v]++;same[r.v][r.u]++;same[r.w][r.x]++;same[r.x][r.w]++;
   for(int u:{r.u,r.v})for(int v:{r.w,r.x}){opp[u][v]++;opp[v][u]++;}}
  vector<char> present(rels.size(),0);for(int i:f)present[i]=1;
  iota(twin.begin(),twin.end(),0);
  auto root=[&](int i){while(i!=twin[i])i=twin[i];return i;};
  for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(root(i)!=root(j)){
   bool ok=true;auto sw=[&](int x){return x==i?j:x==j?i:x;};
   // A quick necessary test before the full relation permutation test.
   for(int v=0;v<N;v++)if(v!=i&&v!=j&&(same[i][v]!=same[j][v]||opp[i][v]!=opp[j][v])){ok=false;break;}
   if(ok)for(int id:f){auto&r=rels[id];if(!present[rid[sw(r.u)][sw(r.v)][sw(r.w)][sw(r.x)]]){ok=false;break;}}
   if(ok)twin[root(j)]=root(i);
  }
  for(int i=0;i<N;i++)twin[i]=root(i);
 }
 int refine(Colors& col,int num){
  while(true){
   array<array<uint32_t,MAXN>,MAXN> sig{};array<int,MAXN> order{};iota(order.begin(),order.end(),0);
   for(int i=0;i<N;i++){
    sig[i][0]=col[i];int z=1;
    for(int j=0;j<N;j++)if(j!=i)sig[i][z++]=(uint32_t(col[j])<<20)|(uint32_t(same[i][j])<<10)|uint32_t(opp[i][j]);
    sort(sig[i].begin()+1,sig[i].begin()+N);
   }
   sort(order.begin(),order.begin()+N,[&](int i,int j){return sig[i]<sig[j];});
   int nc=0;for(int z=0;z<N;z++){if(z==0||sig[order[z]]!=sig[order[z-1]])nc++;col[order[z]]=nc-1;}
   if(nc==num)return num;
   num=nc;
  }
 }
 void go(Colors col,int num){
  num=refine(col,num);
  if(num==N){Bits b{};for(int id:f){auto&r=rels[id];int j=rid[col[r.u]][col[r.v]][col[r.w]][col[r.x]];b[j>>6]|=1ULL<<(j&63);}if(b<best)best=b;return;}
  array<int,MAXN> sz{};for(int i=0;i<N;i++)sz[col[i]]++;
  int t=-1;for(int j=0;j<num;j++)if(sz[j]>1&&(t<0||sz[j]<sz[t]))t=j;
  assert(t>=0);array<bool,MAXN> seen{};
  for(int v=0;v<N;v++)if(col[v]==t&&!seen[twin[v]]){seen[twin[v]]=true;
   Colors c=col;for(int j=0;j<N;j++)if(c[j]>t||(c[j]==t&&j!=v))c[j]++;
   go(c,num+1);
  }
 }
 Bits run(){Colors c{};go(c,1);return best;}
};
// Returns true if all possible extensions of L admit a rainbow cycle.
bool prove(const Lattice& L, int depth){
 nodes++;maxDepth=max(maxDepth,(long long)depth);
 if(nodes%10000==0)cerr<<"nodes="<<nodes<<" leaves="<<leaves<<" infeas="<<infeas<<" memo="<<canonMemo.size()<<" hits="<<memoHits<<" depth="<<maxDepth<<"\n";
 if(lim&&nodes>=lim){cerr<<"node limit\n";exit(2);}
 vector<int8_t> st(rels.size(),-1); // -1 unknown, 0 impossible, 1 forced, 2 possible
 vector<int> forced;
 for(unsigned i=0;i<rels.size();i++)if(L.contains(rels[i].vec)){st[i]=1;forced.push_back(i);}
 // The entire forced-relation hypergraph determines this saturated lattice.
 Bits key=Canon(forced).run();
 if(canonMemo.count(key)){memoHits++;return true;}
 // Check possible only as needed. Searching for the fewest-branching cycle;
 // sample up to 256 currently rainbow cycles, expanding if needed.
 int best=1000, bestc=-1;vector<int> opts;
 int samples=0; const int budget=256;
 auto visit=[&](const vector<int>&c){bool good=true;for(int i:c)if(st[i]==1){good=false;break;}if(!good)return false;
  vector<int> o;
  for(int i:c){if(st[i]<0){Lattice M=L;M.add(rels[i].vec);M.sat2();if(!M.distinct()){st[i]=0;infeas++;}else st[i]=2;}
   if(st[i]==2)o.push_back(i);
   if((int)o.size()>=best)break;}
  if((int)o.size()<best){best=o.size();bestc=1;opts=move(o);}
  return true;
 };
 for(auto&c:cycles){if(visit(c))samples++;if(best<=1||samples>=budget)break;}
 if(bestc<0){vector<int>p(N);iota(p.begin(),p.end(),0);do{if(p[1]>p[N-1])continue;if(visit(makeCycle(p)))break;}while(next_permutation(p.begin()+1,p.end()));}
 if(best==0){leaves++;canonMemo.insert(key);return true;}
 if(bestc<0){cerr<<"COUNTEREXAMPLE RELATION LATTICE\n";for(auto&r:L.a){for(int i=0;i<N;i++)cerr<<r[i]<<' ';cerr<<'\n';}return false;}
 // Full canonical memoization removes equivalent children.
 for(int id:opts){Lattice M=L;M.add(rels[id].vec);M.sat2();assert(M.distinct());if(!prove(M,depth+1))return false;}
 canonMemo.insert(key);return true;
}
int main(int argc,char**argv){N=argc>1?atoi(argv[1]):9;lim=argc>2?atoll(argv[2]):0;assert(5<=N&&N<=12);init();Lattice L;L.add(rels[rid[0][1][2][3]].vec);L.sat2();bool ok=prove(L,1);cerr<<"RESULT="<<ok<<" nodes="<<nodes<<" leaves="<<leaves<<" infeas="<<infeas<<" memo="<<canonMemo.size()<<" hits="<<memoHits<<" depth="<<maxDepth<<" maxAbs="<<maxAbs<<"\n";return !ok;}
