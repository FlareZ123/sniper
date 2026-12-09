#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <immintrin.h>
using namespace std;
using U64=uint64_t;
struct Slot { U64 lo=0, hi=0; };
static constexpr U64 OCC=1ULL<<63;
static constexpr U64 KMASK=(1ULL<<32)-1;
static inline U64 mix(U64 x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
int p,h,n,half,generator; U64 capacity,maskTable;
vector<Slot> tab;
array<int,65> bits{};
array<__m128i,64> pos,neg;
__m128i pv,pm;
U64 leaves=0,stored=0,duplicate=0,matches=0;
static inline __m128i addmod(__m128i a,__m128i b){auto x=_mm_add_epi8(a,b);return _mm_sub_epi8(x,_mm_and_si128(_mm_cmpgt_epi8(x,pm),pv));}
static inline void unpack(__m128i x,U64 &lo,U64 &hi,int &z){alignas(16) unsigned char vals[16];_mm_store_si128((__m128i*)vals,x);lo=0;hi=0;z=vals[h-1];for(int j=0;j<h-1;++j){if(j<8)lo|=U64(vals[j])<<(8*j);else hi|=U64(vals[j])<<(8*(j-8));}}
static inline U64 hashkey(U64 lo,U64 hi){return mix(lo^(hi*0x9e3779b97f4a7c15ULL))&maskTable;}
void insert(__m128i x){U64 lo,hi;int z;unpack(x,lo,hi,z);U64 word=OCC|hi|(U64(z)<<32);U64 i=hashkey(lo,hi);while(tab[i].hi){if(tab[i].lo==lo&&tab[i].hi==word){++duplicate;return;}i=(i+1)&maskTable;}tab[i]={lo,word};++stored;}
void gen(int i,int period,__m128i x){if(i>half){++leaves;insert(x);return;}int a=bits[i-period];bits[i]=a;gen(i+1,period,a?addmod(x,pos[i-1]):x);if(a==0){bits[i]=1;gen(i+1,i,addmod(x,pos[i-1]));}}
static inline int modpow(int a,int e){int r=1;while(e){if(e&1)r=r*a%p;a=a*a%p;e>>=1;}return r;}
int main(int argc,char**argv){if(argc!=4){cerr<<"usage: p h table_log2\n";return 2;}p=atoi(argv[1]);h=atoi(argv[2]);int log=atoi(argv[3]);n=p-1;half=n/2;if(p>61||h>13||n%2||half>=63)return 2;for(int a=2;a<p;++a){bool ok=true;int x=1;for(int i=1;i<n;++i){x=x*a%p;if(x==1){ok=false;break;}}if(ok&&x*a%p==1){generator=a;break;}}assert(generator);capacity=1ULL<<log;maskTable=capacity-1;tab.resize(capacity);pv=_mm_set1_epi8(p);pm=_mm_set1_epi8(p-1);int x=1;for(int i=0;i<n;++i){alignas(16) unsigned char a[16]={},b[16]={};for(int j=0;j<h;++j){a[j]=modpow(x,j+1);b[j]=(p-a[j])%p;}pos[i]=_mm_load_si128((__m128i*)a);neg[i]=_mm_load_si128((__m128i*)b);x=x*generator%p;}cout<<"p="<<p<<" h="<<h<<" g="<<generator<<" half="<<half<<"\n"<<flush;gen(1,1,_mm_setzero_si128());cout<<"prefix leaves="<<leaves<<" unique key/z="<<stored<<" duplicate key/z="<<duplicate<<"\n"<<flush;assert(stored<capacity*9/10);U64 limit=1ULL<<half;__m128i cur=_mm_setzero_si128();U64 prev=0;for(U64 i=0;i<limit;++i){U64 gray=i^(i>>1);if(i){U64 d=gray^prev;int j=__builtin_ctzll(d);cur=addmod(cur,gray&d?neg[half+j]:pos[half+j]);}prev=gray;U64 lo,hi;int z;unpack(cur,lo,hi,z);U64 k=hashkey(lo,hi);while(tab[k].hi){if(tab[k].lo==lo&&(tab[k].hi&KMASK)==hi){++matches;int zz=(tab[k].hi>>32)&255;if(zz!=z){cout<<"WITNESS key="<<lo<<","<<hi<<" left_h="<<zz<<" negative_right_h="<<z<<" right_mask="<<gray<<"\n";return 1;}}k=(k+1)&maskTable;}if(i&&i%(1ULL<<26)==0)cout<<"scan "<<i<<"/"<<limit<<" matches="<<matches<<"\n"<<flush;}cout<<"EXACT NO WITNESS; checked "<<limit<<" right masks; matched key/z="<<matches<<"\n";return 0;}
