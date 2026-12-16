// Exact fast scalar norm prefilter for finite-corank chromatic roots.
// Rank 8, R=373/100; no floating-point certificate decisions.
// Generate complete loopless 2-connected min-degree-3 cores by inverse ears.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
#include <utility>
#include <omp.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using u128=__uint128_t;
using i64=int64_t;
using u64=uint64_t;
static constexpr int MAXV=14, MAXM=21;
static constexpr int QS=30, WS=50;
static constexpr u64 Q=(1ULL<<QS), W=(1ULL<<WS);
using Mat=array<array<uint8_t,MAXV>,MAXV>;
struct Part {uint16_t cell[MAXV];int n;};
static inline int pop(uint32_t x){return __builtin_popcount(x);}
static inline int low(uint32_t x){return __builtin_ctz(x);}
static inline int vertex_count(const string& s){return int(s[0]-'A');}
static string encode(const Mat& a, const Part& p,int v){
 int order[MAXV];for(int i=0;i<v;i++)order[i]=low(p.cell[i]);
 string s(1+v*(v-1)/2,'0');s[0]=char('A'+v);int pos=1;
 for(int i=0;i<v;i++)for(int j=i+1;j<v;j++)s[pos++]=char('0'+a[order[i]][order[j]]);
 return s;
}
static Part refine(const Mat& a,Part p){
 while(true){
  Part next;next.n=0;
  for(int z=0;z<p.n;z++){
   uint16_t cell=p.cell[z];
   if(!(cell&(cell-1))){next.cell[next.n++]=cell;continue;}
   int ids[MAXV],n=0;u64 sig[MAXV][MAXV]{};
   for(uint32_t m=cell;m;m&=m-1){int i=low(m);ids[n++]=i;
    for(int t=0;t<p.n;t++){
     u64 val=0;for(uint32_t b=p.cell[t];b;b&=b-1){int j=low(b);assert(a[i][j]<16);val+=1ULL<<(4*a[i][j]);}
     sig[i][t]=val;
    }
   }
   auto cmp=[&](int i,int j){for(int t=0;t<p.n;t++)if(sig[i][t]!=sig[j][t])return sig[i][t]<sig[j][t];return false;};
   sort(ids,ids+n,cmp);uint16_t curr=1u<<ids[0];
   for(int t=1;t<n;t++)if(cmp(ids[t-1],ids[t])){next.cell[next.n++]=curr;curr=1u<<ids[t];}else curr|=1u<<ids[t];
   next.cell[next.n++]=curr;
  }
  if(next.n==p.n)return next;
  p=next;
 }
}
static void canon_rec(const Mat& a,Part p,int v,string& best){
 p=refine(a,p);if(p.n==v){string s=encode(a,p,v);if(best.empty()||s<best)best=move(s);return;}
 int ix=-1,sz=MAXV+1;for(int z=0;z<p.n;z++){int c=pop(p.cell[z]);if(c>1&&c<sz){ix=z;sz=c;}}
 uint32_t choices=p.cell[ix],seen=0;
 for(uint32_t b=choices;b;b&=b-1){int j=low(b);bool twin=false;
  for(uint32_t h=seen;h;h&=h-1){int k=low(h);bool same=true;for(int l=0;l<v;l++)if(l!=j&&l!=k&&a[j][l]!=a[k][l]){same=false;break;}if(same){twin=true;break;}}
  if(twin)continue;seen|=1u<<j;
  Part q=p;q.n=p.n+1;for(int z=p.n-1;z>ix;z--)q.cell[z+1]=p.cell[z];q.cell[ix]=1u<<j;q.cell[ix+1]=choices^(1u<<j);canon_rec(a,q,v,best);
 }
}
static string canon(const Mat& a,int v){
 uint16_t deg[2*MAXM+1]{};for(int i=0;i<v;i++){int d=0;for(int j=0;j<v;j++)d+=a[i][j];assert(d<=2*MAXM);deg[d]|=1u<<i;}
 Part p;p.n=0;for(uint16_t c:deg)if(c)p.cell[p.n++]=c;string best;canon_rec(a,p,v,best);return best;
}
static Mat decode(const string& s){Mat a{};int v=vertex_count(s),pos=1;for(int i=0;i<v;i++)for(int j=i+1;j<v;j++){a[i][j]=a[j][i]=s[pos++]-'0';}return a;}
static inline void add(Mat& a,int x,int y,int d=1){assert(x!=y);if(d<0)assert(a[x][y]);a[x][y]+=d;a[y][x]+=d;}
static void expand(const string& s,unordered_set<string>& out){
 int v=vertex_count(s);Mat a=decode(s);vector<pair<int,int>> pairs;
 for(int i=0;i<v;i++)for(int j=i+1;j<v;j++){
  if(a[i][j])pairs.emplace_back(i,j);
  add(a,i,j);out.insert(canon(a,v));add(a,i,j,-1);
 }
 for(auto [i,j]:pairs){
  add(a,i,j,-1);add(a,i,v);add(a,j,v);
  for(int z=0;z<v;z++){add(a,v,z);out.insert(canon(a,v+1));add(a,v,z,-1);}
  add(a,j,v,-1);add(a,j,v+1);add(a,v,v+1,2);
  out.insert(canon(a,v+2));
  add(a,v,v+1,-2);add(a,j,v+1,-1);add(a,i,v,-1);add(a,i,j);
 }
 for(size_t p=0;p<pairs.size();p++)for(size_t q=p;q<pairs.size();q++){
  auto [i,j]=pairs[p];auto [u,w]=pairs[q];if(p==q&&a[i][j]<2)continue;
  add(a,i,j,-1);add(a,u,w,-1);add(a,i,v);add(a,j,v);add(a,u,v+1);add(a,w,v+1);add(a,v,v+1);
  out.insert(canon(a,v+2));
  add(a,v,v+1,-1);add(a,u,v+1,-1);add(a,w,v+1,-1);add(a,i,v,-1);add(a,j,v,-1);add(a,i,j);add(a,u,w);
 }
}
static vector<string> generate(int k,const string& prefix){
 vector<string> cores={"C3"};
 for(int t=3;t<=k;t++){
  string filename=prefix+"cores"+to_string(t)+".txt";
  // Deliberately never trust external cache for the actual proof run.
  int nthreads=omp_get_max_threads();vector<unordered_set<string>> local(nthreads);
  auto start=chrono::steady_clock::now();
  #pragma omp parallel for schedule(dynamic,32)
  for(size_t i=0;i<cores.size();i++)expand(cores[i],local[omp_get_thread_num()]);
  unordered_set<string>& all=local[0];for(int i=1;i<nthreads;i++)all.merge(local[i]);
  cores.assign(all.begin(),all.end());sort(cores.begin(),cores.end());
  ofstream file(filename);for(auto& x:cores)file<<x<<'\n';
  cerr<<"CORES "<<t<<" "<<cores.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  static const int expected[8]={0,0,1,4,17,118,1198,17133};if(t<=7)assert(cores.size()==size_t(expected[t]));
 }
 return cores;
}
struct Code {int k,m;vector<uint32_t> cycles;vector<int> weight;};
static int findpath(const vector<vector<pair<int,int>>>& g,int x,int y,int prev){if(x==y)return 0;for(auto [z,e]:g[x])if(z!=prev){int r=findpath(g,z,y,x);if(r>=0)return r|(1<<e);}return -1;}
static Code cycle_code(const string& s){
 int v=vertex_count(s);Mat a=decode(s);int m=0;vector<int> w;vector<uint32_t> basis;vector<vector<pair<int,int>>> g(v);int ds[MAXV];iota(ds,ds+v,0);
 auto find=[&](int x){while(ds[x]!=x)x=ds[x];return x;};
 for(int i=0;i<v;i++)for(int j=i+1;j<v;j++)for(int l=0;l<a[i][j];l++){
  w.push_back(l?2:1);int x=find(i),y=find(j);
  if(x==y){int p=findpath(g,i,j,-1);assert(p>=0);basis.push_back(uint32_t(p)|(1u<<m));}
  else{ds[x]=y;g[i].emplace_back(j,m);g[j].emplace_back(i,m);}m++;
 }
 int k=basis.size();assert(k==m-v+1);assert(m<=MAXM&&k<=8);
 // Collapse all identical nonzero cycle-coordinate columns (series classes).
 int cls[256];fill(cls,cls+256,-1);vector<int> weights;vector<uint32_t> compressed(k);
 for(int e=0;e<m;e++){
  unsigned col=0;for(int i=0;i<k;i++)if(basis[i]>>e&1)col|=1u<<i;
  assert(col);int c=cls[col];if(c<0){c=weights.size();cls[col]=c;weights.push_back(0);for(int i=0;i<k;i++)if(col>>i&1)compressed[i]|=1u<<c;}
  weights[c]+=w[e];
 }
 vector<uint32_t> cyc{0};for(auto b:compressed){size_t z=cyc.size();for(size_t j=0;j<z;j++)cyc.push_back(cyc[j]^b);}
 // The compression is injective on the cycle space.
 assert(unordered_set<uint32_t>(cyc.begin(),cyc.end()).size()==cyc.size());
 return {k,(int)weights.size(),move(cyc),move(weights)};
}
static cpp_int powi(cpp_int a,int n){cpp_int p=1;for(int i=0;i<n;i++)p*=a;return p;}
static u128 to128(cpp_int x){assert(x>=0&&x<(cpp_int(1)<<128));u64 lo=(x&((cpp_int(1)<<64)-1)).convert_to<u64>();u64 hi=(x>>64).convert_to<u64>();return (u128(hi)<<64)|lo;}
struct Constants {
 array<i64,9> v{};array<u64,2*MAXM+1> weight{};array<u128,MAXM+1> error{};
 int num,den;
 Constants(int n,int d):num(n),den(d){
  for(int k=0;k<=8;k++){
   // Truncate toward zero, absolute error < 1.
   cpp_int a=powi(d-n,k)*Q/powi(d,k);v[k]=a.convert_to<i64>();assert(cpp_int(v[k])==a);
  }
  i64 ma=0;for(i64 z:v)ma=max(ma,abs(z));
  assert(cpp_int(ma)*(cpp_int(1)<<MAXM)<=INT64_MAX);
  assert(cpp_int(ma+2)*powi(3,MAXM)*W<(cpp_int(1)<<128));
  for(int l=0;l<=2*MAXM;l++){
   cpp_int a=powi(d,l)*W,b=powi(n,l);weight[l]=((a+b-1)/b).convert_to<u64>();
  }
  for(int m=0;m<=MAXM;m++){
   // Sum_{F ne empty} 2^|F| ceil(W*r^length(F))
   // <= ceil(W*((1+2r)^m-1)) + (3^m-1), since every class length >=1.
   cpp_int b=powi(n,m),a=(powi(n+2*d,m)-b)*W;
   error[m]=to128((a+b-1)/b+powi(3,m)-1);
  }
 }
};
struct Scratch{vector<uint16_t> cnt;vector<i64> p;vector<uint8_t> lo,hi;};
static bool prune(const Code& c,const Constants& K,Scratch& b){
 int m=c.m;size_t N=1u<<m;b.cnt.assign(N,0);b.p.resize(N);
 for(auto x:c.cycles)b.cnt[x]=1;
 for(size_t step=1;step<N;step*=2)for(size_t i=0;i<N;i+=2*step){
  uint16_t* a=b.cnt.data()+i;
  #pragma omp simd
  for(size_t j=0;j<step;j++)a[step+j]+=a[j];
 }
 // cnt is power of two by the F_2 cycle-space property.
 i64 lookup[257]{};for(int d=0;d<=c.k;d++)lookup[1<<d]=K.v[d];
 for(size_t i=0;i<N;i++){assert(b.cnt[i]>0&&(b.cnt[i]&(b.cnt[i]-1))==0);b.p[i]=lookup[b.cnt[i]];}
 for(size_t step=1;step<N;step*=2)for(size_t i=0;i<N;i+=2*step){
  i64* a=b.p.data()+i;
  #pragma omp simd
  for(size_t j=0;j<step;j++)a[step+j]-=a[j];
 }
 int h=m/2;uint32_t cut=(1u<<h)-1;b.lo.resize(1u<<h);b.hi.resize(1u<<(m-h));b.lo[0]=b.hi[0]=0;
 for(uint32_t s=1;s<b.lo.size();s++)b.lo[s]=b.lo[s&(s-1)]+c.weight[low(s)];
 for(uint32_t s=1;s<b.hi.size();s++)b.hi[s]=b.hi[s&(s-1)]+c.weight[h+low(s)];
 const u128 limit=u128(Q)*W;u128 sum=K.error[m];
 for(uint32_t s=1;s<N;s++)if(b.p[s]){
  int l=b.lo[s&cut]+b.hi[s>>h];assert(l<=2*MAXM);u64 p=b.p[s]<0?u64(-b.p[s]):u64(b.p[s]);
  sum+=u128(p)*K.weight[l];if(sum>=limit)return false;
 }
 return sum<limit;
}
int main(int argc,char**argv){
 // Usage: rank N/D prefix [--resume-census] [--start first --end end]
 // Resume is an optional convenience; full proof reproduces fresh generation.
 assert(argc>=5);int k=stoi(argv[1]),n=stoi(argv[2]),d=stoi(argv[3]);string prefix=argv[4];assert(3<=k&&k<=8&&n>d);
 bool resume=false;size_t first=0,last=SIZE_MAX;
 for(int i=5;i<argc;i++){string opt=argv[i];if(opt=="--resume-census")resume=true;else if(opt=="--start")first=stoull(argv[++i]);else if(opt=="--end")last=stoull(argv[++i]);else assert(false);}
 vector<string> cores;
 if(resume){ifstream f(prefix+"cores"+to_string(k)+".txt");string s;while(f>>s)cores.push_back(s);assert(!cores.empty());}
 else cores=generate(k,prefix);
 last=min(last,cores.size());assert(first<last);Constants K(n,d);
 vector<uint8_t> status(cores.size());vector<uint8_t> mc(cores.size());size_t done=0,passed=0,failed=0,theta=0;auto t0=chrono::steady_clock::now();
 #pragma omp parallel
 {
  Scratch b;
  #pragma omp for schedule(dynamic,8)
  for(size_t i=first;i<last;i++){
   int v=vertex_count(cores[i]);bool ok=false;
   if(v==2){status[i]=3;}
   else{auto c=cycle_code(cores[i]);mc[i]=c.m;ok=prune(c,K,b);status[i]=ok?1:2;}
   #pragma omp critical
   {done++;if(status[i]==1)passed++;else if(status[i]==2)failed++;else theta++;
    if(done%1000==0||done==last-first)cerr<<"PROGRESS "<<done<<"/"<<(last-first)<<" pruned "<<passed<<" residual "<<failed<<" theta "<<theta<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<endl;
   }
  }
 }
 ofstream out(prefix+"residual"+to_string(k)+"-"+to_string(first)+"-"+to_string(last)+".txt");array<size_t,MAXM+1> hist{},rh{};
 for(size_t i=first;i<last;i++){if(status[i]==2)out<<i<<' '<<cores[i]<<'\n';if(status[i]!=3){hist[mc[i]]++;if(status[i]==2)rh[mc[i]]++;}}
 for(int j=1;j<=MAXM;j++)if(hist[j])cerr<<"CLASSES "<<j<<" "<<hist[j]<<" residual "<<rh[j]<<'\n';
 cerr<<"RESULT rank "<<k<<" start "<<first<<" end "<<last<<" pruned "<<passed<<" residual "<<failed<<" theta "<<theta<<endl;
 return 0;
}
