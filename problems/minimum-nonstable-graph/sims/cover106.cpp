// Independent direct five-cover enumeration; no maximum-core assumption.
// g++ -O3 -std=c++17 -mavx2 -Wall -Wextra -Werror cover106.cpp -lgmpxx -lgmp -o cover106
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_set>
#include <vector>
#include <immintrin.h>
#include <gmpxx.h>
using U=uint32_t;using L=uint64_t;using I=__int128_t;using UI=__uint128_t;
constexpr int T=5, S=32, K=24;
int n,r,e,m,choose[22][22],sizeS[S];U col[T],edgeCuts[T][T];
L nodes=0,matrices=0,accepted=0,unique=0,gmp=0;
int pc(U x){return __builtin_popcount(x);}
UI ab(I x){return x<0?UI(-(x+1))+1:UI(x);}
UI gcd128(UI x,UI y){while(y){UI z=x%y;x=y;y=z;}return x;}
struct Poly{std::array<U,K> a{};bool operator==(const Poly& p)const{return a==p.a;}};
struct Hash{size_t operator()(const Poly&p)const{L h=0xcbf29ce484222325ULL;for(U x:p.a){h^=x;h*=1099511628211ULL;}return h;}};
std::unordered_set<Poly,Hash> seen;
// Exact strip of stable factors (1+x). Degree <=21, signed values bounded
// by 2^(2n), and all intermediate synthetic divisions fit int64_t.
int strip(const Poly&p,int64_t*q){int d=n;while(d>0&&!p.a[d])--d;for(int k=0;k<=d;k++)q[k]=p.a[k];
 while(d>0){int64_t s=0;for(int k=d;k>=0;k--)s=q[k]-s;if(s)break;
  for(int k=1;k<d;k++){q[k]-=q[k-1];}assert(q[d]==q[d-1]);q[d--]=0;
 }return d;
}
int stable128(const int64_t*p,int d){I a[13]{},b[13]{},c[13]{};int z=(d+2)/2;
 for(int j=0;j<z;j++){if(d-2*j>=0)a[j]=p[d-2*j];if(d-1-2*j>=0)b[j]=p[d-1-2*j];}
 if(a[0]<=0||b[0]<=0)return -1;
 for(int i=2;i<=d;i++){UI g=0;for(int j=0;j<z-1;j++){I x,y;if(__builtin_mul_overflow(b[0],a[j+1],&x)||__builtin_mul_overflow(a[0],b[j+1],&y)||__builtin_sub_overflow(x,y,&c[j]))return 0;if(j==0&&c[j]<=0)return -1;g=gcd128(g,ab(c[j]));}assert(g>0&&g<=UI(c[0]));c[z-1]=0;for(int j=0;j<z;j++){a[j]=b[j];b[j]=c[j]/I(g);}}
 return 1;
}
bool stableGmp(const int64_t*p,int d){mpz_class a[13],b[13],c[13];int z=(d+2)/2;
 for(int j=0;j<z;j++){if(d-2*j>=0)a[j]=long(p[d-2*j]);if(d-1-2*j>=0)b[j]=long(p[d-1-2*j]);}
 if(a[0]<=0||b[0]<=0)return false;
 for(int i=2;i<=d;i++){mpz_class g=0;for(int j=0;j<z-1;j++){c[j]=b[0]*a[j+1]-a[0]*b[j+1];if(j==0&&c[j]<=0)return false;mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),c[j].get_mpz_t());}assert(g>0);c[z-1]=0;for(int j=0;j<z;j++){a[j]=b[j];mpz_divexact(b[j].get_mpz_t(),c[j].get_mpz_t(),g.get_mpz_t());}}
 return true;
}
struct alignas(32) Vec{__m256i a,b,c;};
Vec zero(){return {_mm256_setzero_si256(),_mm256_setzero_si256(),_mm256_setzero_si256()};}
Vec plus(Vec x,Vec y){return {_mm256_add_epi32(x.a,y.a),_mm256_add_epi32(x.b,y.b),_mm256_add_epi32(x.c,y.c)};}
Vec load(const U*p){return {_mm256_loadu_si256(reinterpret_cast<const __m256i*>(p)),_mm256_loadu_si256(reinterpret_cast<const __m256i*>(p+8)),_mm256_loadu_si256(reinterpret_cast<const __m256i*>(p+16))};}
void store(Vec v,U*p){_mm256_storeu_si256(reinterpret_cast<__m256i*>(p),v.a);_mm256_storeu_si256(reinterpret_cast<__m256i*>(p+8),v.b);_mm256_storeu_si256(reinterpret_cast<__m256i*>(p+16),v.c);}
Vec coeff[S],table[4][256];std::array<std::vector<unsigned>,4> build;
struct F{U indep,cuts;};std::vector<F> fs;
std::vector<std::pair<int,int>> pairs;
void exterior(int j,int left,std::array<U,T>&adj,U cuts){if(!left){U indep=0;bool ok[S]{};ok[0]=true;for(int s=1;s<S;s++){int v=__builtin_ctz(unsigned(s));int u=s&(s-1);ok[s]=ok[u]&&!(adj[v]&u);if(ok[s]&&sizeS[s]>=2)indep|=U(1)<<s;}fs.push_back({indep,cuts});return;}for(int k=j;k<=int(pairs.size())-left;k++){auto[v,w]=pairs[k];adj[v]|=1u<<w;adj[w]|=1u<<v;exterior(k+1,left-1,adj,cuts|edgeCuts[v][w]);adj[v]^=1u<<w;adj[w]^=1u<<v;}}
void test(Vec v){Poly p;store(v,p.a.data());assert(p.a[0]==1&&p.a[1]==U(n)&&p.a[2]==U(choose[n][2]-m));for(int k=0;k<=n;k++)assert(p.a[k]<=U(choose[n][k]));for(int k=n+1;k<K;k++)assert(!p.a[k]);if(!seen.insert(p).second)return;++unique;
 int64_t q[K]{};int d=strip(p,q);if(!d)return;int z=stable128(q,d);if(!z){++gmp;z=stableGmp(q,d)?1:-1;}if(z<0){std::cerr<<"BAD n="<<n<<" m="<<m<<" e="<<e<<" polynomial";for(U x:p.a)std::cerr<<' '<<x;std::cerr<<"\n";exit(2);}}
void leaf(){++matrices;U covered[S]{};Vec base=zero();for(int s=0;s<S;s++){if(s)covered[s]=covered[s&(s-1)]|col[__builtin_ctz(unsigned(s))];int h=r-pc(covered[s]),k=sizeS[s];U a[K]{};for(int j=0;j<=h;j++)a[j+k]=choose[h][j];coeff[s]=load(a);if(k<2)base=plus(base,coeff[s]);}
 U crossed=0;for(int v=0;v<T;v++)for(int w=v+1;w<T;w++)if(col[v]&col[w])crossed|=edgeCuts[v][w];U need=((1u<<15)-1)&~crossed;
 bool use=fs.size()>32;
 if(use)for(int b=0;b<4;b++){table[b][0]=zero();for(U z:build[b])table[b][z]=plus(table[b][z&(z-1)],coeff[8*b+__builtin_ctz(z)]);}
 for(F f:fs){if((f.cuts&need)!=need)continue;++accepted;Vec p=base;if(use){for(int b=0;b<4;b++)p=plus(p,table[b][(f.indep>>(8*b))&255]);}else{for(U z=f.indep;z;z&=z-1)p=plus(p,coeff[__builtin_ctz(z)]);}test(p);}}
void columns(int j,int left,int prev,U covered,const std::vector<int>&groups);
void split(int j,int left,int d,U covered,const std::vector<int>&groups,int g,int off,int remain,U mask,std::vector<int>&next){if(g==int(groups.size())){if(remain)return;if(j&&d==pc(col[j-1])&&mask>col[j-1])return;if(r-pc(covered|mask)>left-d)return;col[j]=mask;columns(j+1,left-d,d,covered|mask,next);return;}int len=groups[g],after=r-off-len;for(int q=std::max(0,remain-after);q<=std::min(len,remain);q++){auto old=next.size();if(q)next.push_back(q);if(len-q)next.push_back(len-q);U add=q?((U(1)<<q)-1)<<(r-off-q):0;split(j,left,d,covered,groups,g+1,off+len,remain-q,mask|add,next);next.resize(old);}}
void columns(int j,int left,int prev,U covered,const std::vector<int>&groups){++nodes;if(j==T){if(!left&&pc(covered)==r)leaf();return;}int slots=T-j;int lo=(left+slots-1)/slots,hi=std::min(prev,left);for(int d=lo;d<=hi;d++){std::vector<int> next;next.reserve(r);split(j,left,d,covered,groups,0,0,d,0,next);}}
int main(int argc,char**argv){assert(argc==3);n=atoi(argv[1]);m=atoi(argv[2]);r=n-T;assert(n>=6&&n<=21&&m>=n-1&&m<=20);for(int i=0;i<=n;i++){choose[i][0]=choose[i][i]=1;for(int j=1;j<i;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];}for(int s=0;s<S;s++)sizeS[s]=pc(s);for(int v=0;v<T;v++)for(int w=v+1;w<T;w++){pairs.push_back({v,w});int k=0;for(int s=2;s<S;s+=2,k++)if(((s>>v)^(s>>w))&1)edgeCuts[v][w]|=1u<<k;}
 for(e=0;e<=std::min(10,m-r);e++){fs.clear();std::array<U,T>adj{};exterior(0,e,adj,0);for(int b=0;b<4;b++){bool need[256]{};build[b].clear();for(F f:fs){U z=(f.indep>>(8*b))&255;while(z){need[z]=true;z&=z-1;}}for(U z=1;z<256;z++)if(need[z])build[b].push_back(z);}columns(0,m-e,r,0,{r});}
 std::cout<<n<<' '<<m<<" nodes="<<nodes<<" matrices="<<matrices<<" accepted="<<accepted<<" distinct="<<unique<<" gmp="<<gmp<<" bad=0 complete=1\n";}
