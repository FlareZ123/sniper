// A98: exact size-eight census by four-sum residue buckets modulo P.
// g++ -O3 -march=native -fopenmp -std=c++17 scan-eight-agent98.cpp -o scan8
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <vector>
#include <omp.h>
using namespace std;
using u64=uint64_t;using u32=uint32_t;using u16=uint16_t;
constexpr int N=629,BASE=3697,P=10567;constexpr u64 M=u64(P)*P*P;
constexpr u64 HS=1ull<<21,MASK=HS-1;
using Edge=array<u16,8>;
struct Pair { u64 sum;u16 i,j; };
vector<Pair> G[P];u64 a[N];
long long egcd(long long x,long long y,long long &s,long long &t){if(!y){s=1;t=0;return x;}long long u,v,d=egcd(y,x%y,u,v);s=v;t=u-x/y*v;return d;}
inline u64 add(u64 x,u64 y){u64 z=x+y;return z>=M?z-M:z;}
inline u64 code(int i,int j,int k,int l){return (u64(i)<<30)|(u64(j)<<20)|(u64(k)<<10)|l;}
inline u64 hashkey(u32 k){return (u64(k)*0x9e3779b97f4a7c15ull)>>(64-21);}
inline array<u16,4> dec(u64 x){return {u16(x>>30),u16((x>>20)&1023),u16((x>>10)&1023),u16(x&1023)};}
void init(){u64 total=0;for(int i=0;i<N;i++){long long x,y;assert(egcd(BASE+i,M,x,y)==1);a[i]=(x+(long long)M)%(long long)M;assert((__uint128_t)a[i]*(BASE+i)%M==1);total=add(total,a[i]);}assert(total==0);for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){u64 s=add(a[i],a[j]);G[s%P].push_back({s,u16(i),u16(j)});}}
template<class F> void quads(int r,F f){for(int g=0;g<P;g++){int h=r-g;if(h<0)h+=P;for(const auto &x:G[g])for(const auto &y:G[h])if(x.j<y.i)f(add(x.sum,y.sum),code(x.i,x.j,y.i,y.j));}}
int main(int argc,char **argv){init();int lo=0,hi=(P+1)/2;if(argc==3){lo=atoi(argv[1]);hi=atoi(argv[2]);}assert(0<=lo&&lo<=hi&&hi<=(P+1)/2);vector<vector<Edge>> out(hi-lo);vector<u64> cnt(hi-lo),cnt2(hi-lo);u64 finished=0;
#pragma omp parallel
 {vector<u64> tab(HS);vector<u32> key(HS);
#pragma omp for schedule(dynamic,1)
 for(int r=lo;r<hi;r++){
  fill(tab.begin(),tab.end(),0);u64 c=0,d=0;
  quads(r,[&](u64 s,u64 t){assert(s%P==u64(r));u32 k=s/P;u64 j=hashkey(k);while(tab[j])j=(j+1)&MASK;tab[j]=t;key[j]=k;c++;assert(c<HS);});
  int rr=r?P-r:0;
  quads(rr,[&](u64 s,u64 t){d++;assert(s%P==u64(rr));u32 k=(s?M-s:0)/P;for(u64 j=hashkey(k);tab[j];j=(j+1)&MASK){if(key[j]!=k)continue;u64 u=tab[j];auto A=dec(u),B=dec(t);if(A[3]<B[0]||(r&&B[3]<A[0])){if(B[3]<A[0])swap(A,B);Edge e;copy(A.begin(),A.end(),e.begin());copy(B.begin(),B.end(),e.begin()+4);u64 z=0;for(int i:e)z=add(z,a[i]);assert(z==0);out[r-lo].push_back(e);}}});
  cnt[r-lo]=c;cnt2[r-lo]=d;
#pragma omp critical
  {finished++;if(finished%128==0)cerr<<"buckets "<<finished<<" / "<<hi-lo<<endl;}
 }}
 ofstream file("eight-"+to_string(lo)+"-"+to_string(hi)+".txt");u64 total=0,quad=0;for(int r=lo;r<hi;r++){quad+=cnt[r-lo]+(r?cnt2[r-lo]:0);for(auto &e:out[r-lo]){file<<8;for(int i:e)file<<' '<<i+BASE;file<<'\n';total++;}}
 cout<<"buckets="<<hi-lo<<" quads="<<quad<<" eight="<<total<<endl;
 if(lo==0&&hi==(P+1)/2){u64 expected=u64(N)*(N-1)*(N-2)*(N-3)/24;assert(quad==expected);}
}
