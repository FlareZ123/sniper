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
constexpr int MAXN=11;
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
vector<vector<int>> perms;
vector<vector<int>> sym;
vector<vector<int>> relMap;
using Bits=array<uint64_t,10>;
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
 do{if(p[1]>p[N-1])continue;vector<int> c;
  for(int i=0;i<N;i++)for(int j=i+2;j<N;j++)if(i||j!=N-1)c.push_back(rid[p[i]][p[(i+1)%N]][p[j]][p[(j+1)%N]]);
  cycles.push_back(move(c));perms.push_back(p);
 }while(next_permutation(p.begin()+1,p.end()));
 // Stabilizer of initial relation 0+1=2+3. Generate relabellings on four
 // distinguished indices and on the remaining indices; memo keys use the
 // original labels, orbit pruning among immediate branches is exact.
 iota(p.begin(),p.end(),0);
 do{if(p[0]>=4||p[1]>=4||p[2]>=4||p[3]>=4)continue;int a=p[0],b=p[1],c=p[2],d=p[3];
 if(rid[a][b][c][d]!=rid[0][1][2][3])continue;
 sym.push_back(p);
 }while(next_permutation(p.begin(),p.end()));
 for(auto &p:sym){vector<int> m;for(auto&r:rels)m.push_back(rid[p[r.u]][p[r.v]][p[r.w]][p[r.x]]);relMap.push_back(move(m));}
 mt19937 gen(20261213);shuffle(cycles.begin(),cycles.end(),gen);
 cerr<<"N="<<N<<" rels="<<rels.size()<<" cycles="<<cycles.size()<<" root sym="<<sym.size()<<"\n";
}
vector<int> stabilizer(const Lattice& L, const vector<int>& parent){vector<int> s;for(int z:parent){bool ok=true;for(auto& r:L.a){V v{};for(int i=0;i<N;i++)v[sym[z][i]]=r[i];if(!L.contains(v)){ok=false;break;}}if(ok)s.push_back(z);}return s;}
// Returns true if all possible extensions of L admit a rainbow cycle.
bool prove(const Lattice& L, int depth, const vector<int>& aut){
 nodes++;maxDepth=max(maxDepth,(long long)depth);
 if(nodes%10000==0)cerr<<"nodes="<<nodes<<" leaves="<<leaves<<" infeas="<<infeas<<" memo="<<canonMemo.size()<<" hits="<<memoHits<<" depth="<<maxDepth<<"\n";
 if(lim&&nodes>=lim){cerr<<"node limit\n";exit(2);}
 vector<int8_t> st(rels.size(),-1); // -1 unknown, 0 impossible, 1 forced, 2 possible
 vector<int> forced;
 for(unsigned i=0;i<rels.size();i++)if(L.contains(rels[i].vec)){st[i]=1;forced.push_back(i);}
 // Every visited lattice is the 2-saturation of the span of its forced relations.
 // Canonicalize the relation bitset under the stabilizer of the root relation.
 Bits key;key.fill(UINT64_MAX);for(auto&m:relMap){Bits b{};for(int i:forced){int j=m[i];b[j>>6]|=1ULL<<(j&63);}if(b<key)key=b;}
 if(canonMemo.count(key)){memoHits++;return true;}
 // Check possible only as needed. Searching for the fewest-branching cycle;
 // sample up to 256 currently rainbow cycles, expanding if needed.
 int best=1000, bestc=-1;vector<int> opts;
 int samples=0; const int budget=256;
 for(unsigned ci=0;ci<cycles.size();ci++){
  auto&c=cycles[ci];bool good=true;for(int i:c)if(st[i]==1){good=false;break;}if(!good)continue;
  vector<int> o;
  for(int i:c){if(st[i]<0){Lattice M=L;M.add(rels[i].vec);M.sat2();if(!M.distinct()){st[i]=0;infeas++;}else st[i]=2;}
   if(st[i]==2)o.push_back(i);
   if((int)o.size()>=best)break;}
  if((int)o.size()<best){best=o.size();bestc=ci;opts=move(o);if(best==0){leaves++;canonMemo.insert(key);return true;}if(best==1)break;}
  if(++samples>=budget&&bestc>=0)break;
 }
 if(bestc<0){cerr<<"COUNTEREXAMPLE RELATION LATTICE\n";for(auto&r:L.a){for(int i=0;i<N;i++)cerr<<r[i]<<' ';cerr<<'\n';}return false;}
 // Branch over all possible collisions in selected cycle, pruning using
 // automorphisms of L that identify branches in this list.
 unordered_set<int> covered;
 for(int id:opts){if(covered.count(id))continue;
  auto&r=rels[id];for(int z:aut){auto&p=sym[z];covered.insert(rid[p[r.u]][p[r.v]][p[r.w]][p[r.x]]);}
  Lattice M=L;M.add(r.vec);M.sat2();assert(M.distinct());
  auto child=stabilizer(M,aut);
  if(!prove(M,depth+1,child))return false;
 }
 canonMemo.insert(key);return true;
}
int main(int argc,char**argv){N=argc>1?atoi(argv[1]):9;lim=argc>2?atoll(argv[2]):0;assert(5<=N&&N<=10);init();Lattice L;L.add(rels[rid[0][1][2][3]].vec);L.sat2();vector<int>a(sym.size());iota(a.begin(),a.end(),0);bool ok=prove(L,1,a);cerr<<"RESULT="<<ok<<" nodes="<<nodes<<" leaves="<<leaves<<" infeas="<<infeas<<" memo="<<canonMemo.size()<<" hits="<<memoHits<<" depth="<<maxDepth<<" maxAbs="<<maxAbs<<"\n";return !ok;}
