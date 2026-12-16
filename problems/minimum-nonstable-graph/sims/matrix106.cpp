// Independent exact cover-matrix replay of the n=17, r=10,11 cases.
// g++ -O3 -std=c++17 -mavx2 matrix106.cpp -lgmpxx -lgmp -o matrix106
// ./matrix106 17 10 4 4  (n,r,exterior-edge-count,max-column-degree)
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
#include <immintrin.h>
#include <gmpxx.h>
using U=uint64_t; using I=__int128_t; using UI=__uint128_t;
using Mask=uint32_t;
constexpr int MAXT=7, MAXR=11, MAXS=1<<MAXT;
int n,r,t,e,D,cross,C[18][18];
int pc(Mask x){return __builtin_popcount(x);}
int pc64(U x){return __builtin_popcountll(x);}
U rot(U x,int a){return (x<<a)|(x>>(64-a));}
U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Poly { U a,b,c; bool operator==(const Poly& x)const{return a==x.a&&b==x.b&&c==x.c;} };
struct Set {
 std::vector<Poly> slots; size_t count=0;
 Set(){slots.resize(1<<15);}
 size_t pos(Poly p)const{return mix(p.a^rot(p.b,23)^rot(p.c,47))&(slots.size()-1);}
 bool addNoGrow(Poly p){assert(p.a);size_t i=pos(p);while(slots[i].a){if(slots[i]==p)return false;i=(i+1)&(slots.size()-1);}slots[i]=p;++count;return true;}
 bool insert(Poly p){if((count+1)*10>slots.size()*7){auto old=std::move(slots);slots.assign(old.size()*2,Poly{});count=0;for(auto x:old)if(x.a)assert(addNoGrow(x));}return addNoGrow(p);}
};
Set seen;
U nodes=0,matrices=0,accepted=0,unique=0,gmp=0,certified=0;
UI abs128(I x){return x<0?UI(-(x+1))+1:UI(x);}
UI gcd128(UI a,UI b){while(b){UI c=a%b;a=b;b=c;}return a;}
// Returns -1 on failed/inconclusive pivot, 0 on arithmetic overflow, +1 pass.
int stable128(const uint16_t *p){
 I a[8]{},b[8]{},c[8]{};int cols=(r+2)/2;
 for(int j=0;j<cols;j++){if(r-2*j>=0)a[j]=p[r-2*j];if(r-1-2*j>=0)b[j]=p[r-1-2*j];}
 if(a[0]<=0||b[0]<=0)return -1;
 for(int i=2;i<=r;i++){
  UI g=0;
  for(int j=0;j<cols-1;j++){
   I x,y;if(__builtin_mul_overflow(b[0],a[j+1],&x)||__builtin_mul_overflow(a[0],b[j+1],&y)||__builtin_sub_overflow(x,y,&c[j]))return 0;
   if(j==0&&c[j]<=0)return -1;
   g=gcd128(g,abs128(c[j]));
  }
  assert(g>0&&g<=UI(c[0]));c[cols-1]=0;
  for(int j=0;j<cols;j++){a[j]=b[j];b[j]=c[j]/I(g);}
 }
 return 1;
}
bool stableGmp(const uint16_t *p){
 mpz_class a[8],b[8],c[8];int cols=(r+2)/2;
 for(int j=0;j<cols;j++){if(r-2*j>=0)a[j]=p[r-2*j];if(r-1-2*j>=0)b[j]=p[r-1-2*j];}
 if(a[0]<=0||b[0]<=0)return false;
 for(int i=2;i<=r;i++){
  mpz_class g=0;
  for(int j=0;j<cols-1;j++){c[j]=b[0]*a[j+1]-a[0]*b[j+1];if(j==0&&c[j]<=0)return false;mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),c[j].get_mpz_t());}
  c[cols-1]=0;assert(g>0);
  for(int j=0;j<cols;j++){a[j]=b[j];mpz_divexact(b[j].get_mpz_t(),c[j].get_mpz_t(),g.get_mpz_t());}
 }
 return true;
}
struct Bits {U a=0,b=0;void set(int s){if(s<64)a|=U(1)<<s;else b|=U(1)<<(s-64);}bool test(int s)const{return s<64?((a>>s)&1):((b>>(s-64))&1);} };
struct F { Bits indep; U crossed; };
std::vector<F> fs;
std::vector<std::pair<int,int>> pairs;
// One representative per nontrivial cut: side containing vertex zero omitted.
U edgeCuts[MAXT][MAXT];
void genF(int j,int left,std::array<Mask,MAXT>& adj,U crossed){
 if(!left){F f{};f.crossed=crossed;bool ok[MAXS]{};ok[0]=true;
  for(int s=1;s<(1<<t);s++){int v=__builtin_ctz(unsigned(s));int u=s&(s-1);ok[s]=ok[u]&&!(adj[v]&u);if(ok[s]&&pc(s)>=2)f.indep.set(s);}
  fs.push_back(f);return;
 }
 for(int k=j;k<=int(pairs.size())-left;k++){auto [v,w]=pairs[k];adj[v]|=1u<<w;adj[w]|=1u<<v;genF(k+1,left-1,adj,crossed|edgeCuts[v][w]);adj[v]^=1u<<w;adj[w]^=1u<<v;}
}
Mask cols[MAXT];
int sizes[MAXS];
__m256i contrib[MAXS];
// For each block of 8 exterior subsets, precompute only masks that occur
// in some exterior graph's independent-set family (plus their prefixes).
std::array<std::array<bool,256>,16> needed{};
std::array<std::vector<unsigned>,16> build;
struct alignas(32) Vec{__m256i v;};
Vec table[16][256];
bool useTable=false;
int blocks;
void initTables(){blocks=((1<<t)+7)/8;useTable=fs.size()>64;
 if(!useTable)return;
 for(auto f:fs){for(int j=0;j<blocks;j++){unsigned z=((j<8?f.indep.a:f.indep.b)>>(8*(j%8)))&255;while(z){needed[j][z]=true;z&=z-1;}}}
 for(int j=0;j<blocks;j++)for(unsigned z=1;z<256;z++)if(needed[j][z])build[j].push_back(z);
}
void testPoly(__m256i p){
 alignas(32) uint16_t a[16];_mm256_store_si256(reinterpret_cast<__m256i*>(a),p);
 assert(a[0]==1&&a[1]==n&&a[2]==C[n][2]-20&&a[r]>0);
 for(int k=r+1;k<16;k++)assert(a[k]==0);
 for(int k=0;k<=r;k++)assert(a[k]<=C[n][k]);
 Poly q{};q.a=U(a[0])|(U(a[1])<<16)|(U(a[2])<<32)|(U(a[3])<<48);
 q.b=U(a[4])|(U(a[5])<<16)|(U(a[6])<<32)|(U(a[7])<<48);
 q.c=U(a[8])|(U(a[9])<<16)|(U(a[10])<<32)|(U(a[11])<<48);
 if(!seen.insert(q))return;
 ++unique;
 int z=stable128(a);if(!z){++gmp;z=stableGmp(a)?1:-1;}
 if(z<0){std::cerr<<"BAD";for(int k=0;k<=r;k++)std::cerr<<' '<<a[k];std::cerr<<" columns";for(int j=0;j<t;j++)std::cerr<<' '<<cols[j];std::cerr<<'\n';exit(2);}++certified;
}
void leaf(){++matrices;
 const int lim=1<<t;Mask cover[MAXS]{};Bits bad{};U crossCuts=0;
 __m256i base=_mm256_setzero_si256();
 for(int s=0;s<lim;s++){
  if(s){int j=__builtin_ctz(unsigned(s));cover[s]=cover[s&(s-1)]|cols[j];}
  int h=r-pc(cover[s]),k=sizes[s];alignas(32) uint16_t a[16]{};
  if(h+k>r){bad.set(s);contrib[s]=_mm256_setzero_si256();if(k<2)return;}
  else{for(int j=0;j<=h;j++)a[j+k]=C[h][j];contrib[s]=_mm256_load_si256(reinterpret_cast<__m256i*>(a));}
  if(k<2)base=_mm256_add_epi16(base,contrib[s]);
 }
 for(int v=0;v<t;v++)for(int w=v+1;w<t;w++)if(cols[v]&cols[w])crossCuts|=edgeCuts[v][w];
 U cutAll=(U(1)<<((1<<(t-1))-1))-1;
 U req=cutAll&~crossCuts;
 if(useTable){for(int j=0;j<blocks;j++){table[j][0].v=_mm256_setzero_si256();for(unsigned z:build[j])table[j][z].v=_mm256_add_epi16(table[j][z&(z-1)].v,contrib[8*j+__builtin_ctz(z)]);}}
 for(const F& f:fs){
  if((bad.a&f.indep.a)||(bad.b&f.indep.b)||(f.crossed&req)!=req)continue;
  ++accepted;__m256i p=base;
  if(useTable){for(int j=0;j<blocks;j++){unsigned z=((j<8?f.indep.a:f.indep.b)>>(8*(j%8)))&255;if(z)p=_mm256_add_epi16(p,table[j][z].v);}}
  else{U z=f.indep.a;while(z){int j=__builtin_ctzll(z);p=_mm256_add_epi16(p,contrib[j]);z&=z-1;}z=f.indep.b;while(z){int j=__builtin_ctzll(z);p=_mm256_add_epi16(p,contrib[64+j]);z&=z-1;}}
  testPoly(p);
 }
}
// Prefix groups of equal row words are contiguous; only choose the highest q
// rows of a group.  This is a row-permutation quotient, not a graph pruning.
void columns(int j,int left,int prev,Mask covered,const std::vector<int>& groups);
void split(int j,int left,int d,Mask covered,const std::vector<int>& groups,int g,int off,int remain,Mask mask,std::vector<int>& next){
 if(g==int(groups.size())){
  if(remain)return;
  if(j&&d==pc(cols[j-1])&&mask>cols[j-1])return;
  if(r-pc(covered|mask)>left-d)return;
  cols[j]=mask;
  if(!e){ // The independent exterior graph must satisfy Hall's condition.
   Mask unions[MAXS]{};
   for(int s=0;s<(1<<j);s++){if(s)unions[s]=unions[s&(s-1)]|cols[__builtin_ctz(unsigned(s))];if(pc(unions[s]|mask)<pc(s)+1)return;}
  }
  columns(j+1,left-d,d,covered|mask,next);return;
 }
 int len=groups[g],after=r-off-len;
 for(int q=std::max(0,remain-after);q<=std::min(len,remain);q++){
  size_t old=next.size();if(q)next.push_back(q);if(len-q)next.push_back(len-q);
  Mask add=q?((Mask(1)<<q)-1)<<(r-off-q):0;
  split(j,left,d,covered,groups,g+1,off+len,remain-q,mask|add,next);next.resize(old);
 }
}
void columns(int j,int left,int prev,Mask covered,const std::vector<int>& groups){
 ++nodes;if(j==t){if(!left&&pc(covered)==r)leaf();return;}
 int slots=t-j,lo=std::max(1,(left+slots-1)/slots),hi=std::min(prev,left-(slots-1));
 // A is a maximum independent set: every exterior vertex has a neighbor.
 // Author allowed degree zero for e>0 and then filtered it at the leaf.
 if(!j){lo=std::max(lo,D);hi=std::min(hi,D);}
 for(int d=lo;d<=hi;d++){
  std::vector<int> next;next.reserve(r);
  split(j,left,d,covered,groups,0,0,d,0,next);
 }
}
int main(int argc,char**argv){
 assert(argc==5);n=atoi(argv[1]);r=atoi(argv[2]);e=atoi(argv[3]);D=atoi(argv[4]);t=n-r;cross=20-e;
 assert(n<=17&&r<=MAXR&&r>=1&&t>=2&&t<=MAXT&&e>=0&&e<=std::min(t*(t-1)/2,20-r));
 assert(D>0&&D<=r);
 for(int i=0;i<=n;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 for(int s=0;s<(1<<t);s++)sizes[s]=pc(s);
 for(int v=0;v<t;v++)for(int w=v+1;w<t;w++){pairs.push_back({v,w});int k=0;for(int s=2;s<(1<<t);s+=2,k++)if(((s>>v)^(s>>w))&1)edgeCuts[v][w]|=U(1)<<k;}
 std::array<Mask,MAXT> adj{};genF(0,e,adj,0);initTables();columns(0,cross,r,0,{r});
 assert(certified==unique&&seen.count==unique);
 std::cout<<n<<' '<<r<<' '<<e<<' '<<D<<" nodes="<<nodes<<" matrices="<<matrices<<" accepted="<<accepted<<" distinct="<<unique<<" gmp="<<gmp<<" ext="<<fs.size()<<" bad=0 complete=1\n";
}
