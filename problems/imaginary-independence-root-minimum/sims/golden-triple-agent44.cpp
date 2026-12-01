// Exact triple-independent replacement obstruction, Agent 44.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <unordered_set>
#include <vector>
#include <omp.h>
using U=uint32_t;using R=std::array<int16_t,4>;using V=std::array<int,4>;using D=std::array<int,12>;
const U FULL=(1u<<27)-1;
const U A[27]={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
V widen(R a){return {a[0],a[1],a[2],a[3]};}
V target(R a){return {-a[1],3*a[0]-a[2],-a[3],a[0]};}
D proj(V v){int a=v[0]*89-v[2]*34,b=v[1]*89-v[3]*34,c=v[0]*34-v[2]*89,d=v[1]*34-v[3]*89;return {a,b,c,d,a+b,a-b,2*a+b,a+2*b,2*a-b,a-2*b,c+d,c-d};}
uint64_t pack(V a){uint64_t z=0;for(int i=0;i<4;i++){assert(a[i]>=-32768&&a[i]<=32767);z|=uint64_t(uint16_t(a[i]))<<(16*i);}return z;}
uint64_t pack(R a){return pack(widen(a));}
R unpack(uint64_t a){return {int16_t(a),int16_t(a>>16),int16_t(a>>32),int16_t(a>>48)};}
extern "C" void build_table(R *f){
 for(int i=0;i<27;i++){assert(A[i]<=FULL&&!(A[i]>>i&1));for(int j=0;j<27;j++)assert((A[i]>>j&1)==(A[j]>>i&1));}
 f[0]={1,0,0,0};for(U s=1;s<=FULL;s++){auto v=__builtin_ctz(s);U p=s&(s-1);V a=widen(f[p]),b=widen(f[p&A[v]]);a[0]-=b[3];a[1]+=b[0];a[2]+=b[1]-3*b[3];a[3]+=b[2];for(int j=0;j<4;j++){assert(-32768<=a[j]&&a[j]<=32767);f[s][j]=a[j];}}assert(f[FULL]==R{});
}
extern "C" uint32_t global_filter(const R *f,U *bases,uint32_t n,const int32_t *dirs,uint32_t nd){
 using I=std::array<int,2>; std::vector<I> bounds(1u<<27);
 for(U h=0;h<nd;h++){
  const int32_t*d=dirs+4*h;
#pragma omp parallel for schedule(static)
  for(U s=0;s<=FULL;s++){int64_t z=0;for(int j=0;j<4;j++)z+=int64_t(d[j])*f[s][j];assert(z>=INT32_MIN&&z<=INT32_MAX);bounds[s]={int(z),int(z)};}
  for(U bit=1;bit<=FULL;bit<<=1){
#pragma omp parallel for schedule(static)
   for(U j=0;j<(1u<<26);j++){U lo=(j&(bit-1))|((j&~(bit-1))<<1),hi=lo|bit;bounds[hi][0]=std::min(bounds[hi][0],bounds[lo][0]);bounds[hi][1]=std::max(bounds[hi][1],bounds[lo][1]);}
  }
  U k=0;for(U i=0;i<n;i++){U B=bases[i];V t=target(f[B]);int64_t z=0;for(int j=0;j<4;j++)z+=int64_t(d[j])*t[j];if(z>=3LL*bounds[B][0]&&z<=3LL*bounds[B][1])bases[k++]=B;}n=k;
  std::printf("direction %u: %u survivors\n",h,n);std::fflush(stdout);if(!n)break;
 }
 return n;
}
extern "C" int16_t * candidates(const R*f,U B,uint32_t *count){assert((B&~FULL)==0);V T=target(f[B]);D tp=proj(T),lo,hi;lo.fill(INT32_MAX);hi.fill(INT32_MIN);*count=0;
 for(U S=B;;S=(S-1)&B){auto p=proj(widen(f[S]));for(int i=0;i<12;i++){lo[i]=std::min(lo[i],p[i]);hi[i]=std::max(hi[i],p[i]);}if(!S)break;}
 for(int i=0;i<12;i++)if(tp[i]<3*lo[i]||tp[i]>3*hi[i])return nullptr;
 std::vector<uint64_t> v;for(U S=B;;S=(S-1)&B){auto p=proj(widen(f[S]));bool ok=true;for(int i=0;i<12;i++)if(tp[i]-p[i]<2*lo[i]||tp[i]-p[i]>2*hi[i]){ok=false;break;}if(ok)v.push_back(pack(f[S]));if(!S)break;}
 std::sort(v.begin(),v.end());v.erase(std::unique(v.begin(),v.end()),v.end());
 while(!v.empty()){lo.fill(INT32_MAX);hi.fill(INT32_MIN);for(auto a:v){auto p=proj(widen(unpack(a)));for(int i=0;i<12;i++){lo[i]=std::min(lo[i],p[i]);hi[i]=std::max(hi[i],p[i]);}}size_t n=v.size();v.erase(std::remove_if(v.begin(),v.end(),[&](auto a){auto p=proj(widen(unpack(a)));for(int i=0;i<12;i++)if(tp[i]-p[i]<2*lo[i]||tp[i]-p[i]>2*hi[i])return true;return false;}),v.end());if(v.size()==n)break;}
 if(v.empty())return nullptr;*count=v.size();R *p=(R*)malloc(sizeof(R)*v.size());assert(p);for(size_t i=0;i<v.size();i++)p[i]=unpack(v[i]);return (int16_t*)p;
}
extern "C" void release(void *p){free(p);}
extern "C" uint64_t triple_exact(const int16_t *data,uint32_t n,const int32_t *t,int32_t *witness){
 const R*p=(const R*)data;std::unordered_set<uint64_t> keys;keys.reserve(n*2);for(U i=0;i<n;i++)keys.insert(pack(p[i]));uint64_t pairs=0;
 for(U i=0;i<n;i++)for(U j=i;j<n;j++){++pairs;V c;bool valid=true;for(int k=0;k<4;k++){c[k]=t[k]-p[i][k]-p[j][k];if(c[k]<-32768||c[k]>32767)valid=false;}if(valid&&keys.count(pack(c))){for(int k=0;k<4;k++){witness[k]=p[i][k];witness[4+k]=p[j][k];witness[8+k]=c[k];}return 0;}}
 return pairs+1;
}
