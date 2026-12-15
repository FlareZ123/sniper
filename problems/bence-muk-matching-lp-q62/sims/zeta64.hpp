#pragma once
#include <cassert>
#include <cstdint>
#include <vector>
#include <algorithm>
#include <type_traits>
namespace zeta64 {
using u32=uint32_t;using u64=uint64_t;using u128=__uint128_t;
inline u32 next(u32 a){u32 u=a&-a,v=a+u;return v+(((v^a)/u)>>2);}
inline int digitbits(int k){u64 b=1;for(int i=1;i<=k;i++)b=b*(k+i)/i;int w=0;while(b){w++;b>>=1;}return w;}
// All f,g costs are nonnegative integers. Only total costs < K are required.
// A and B have cardinality k, and queries are exclusively |C|=2k.
// Unsigned overflow is intentional arithmetic modulo 2^width.
template<class W,class F,class G>
std::vector<W> all(int l,int k,int K,F fc,G gc){
  int w=digitbits(k);assert(K>=1&&w*K<=(int)(8*sizeof(W))&&l<31&&2*k<=l);
  u32 n=1u<<l;std::vector<W>a(n),b(n);
  for(u32 m=(1u<<k)-1;m<n;m=next(m)){int f=fc(m),g=gc(m);assert(f>=0&&g>=0);if(f<K)a[m]=W(1)<<(w*f);if(g<K)b[m]=W(1)<<(w*g);}
  for(int j=0;j<l;j++){u32 h=1u<<j;
    #pragma omp parallel for schedule(static)
    for(u32 i=0;i<n/2;i++){u32 p=(i/h)*(h*2)+(i%h);a[p+h]+=a[p];b[p+h]+=b[p];}
  }
  #pragma omp parallel for schedule(static)
  for(u32 i=0;i<n;i++)a[i]*=b[i];
  std::vector<W>().swap(b);
  for(int j=0;j<l;j++){u32 h=1u<<j;
    #pragma omp parallel for schedule(static)
    for(u32 i=0;i<n/2;i++){u32 p=(i/h)*(h*2)+(i%h);a[p+h]-=a[p];}
  }
  return a;
}
template<class W> int cost(W a,int k,int K){int w=digitbits(k);W mask=(W(1)<<w)-1;for(int j=0;j<K;j++)if((a>>(j*w))&mask)return j;return K;}
template<class W> u64 count(W a,int k,int j){int w=digitbits(k);return (u64)((a>>(j*w))&((W(1)<<w)-1));}
}
