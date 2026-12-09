#include <array>
#include <atomic>
#include <cassert>
#include <cstdint>
#include <immintrin.h>
#include <iostream>
using namespace std;
using U=uint32_t;using L=uint64_t;
constexpr U Q=1u<<14,N=Q-1,M=65535;
// In GF(2)[X]/(X^14+X^5+X^3+X+1), use coefficient-bit representation.
inline U mul(U a,U b){L p=(L)_mm_cvtsi128_si64(_mm_clmulepi64_si128(_mm_cvtsi64_si128(a),_mm_cvtsi64_si128(b),0));L h=p>>14;p=(p&N)^h^(h<<1)^(h<<3)^(h<<5);h=p>>14;return (p&N)^h^(h<<1)^(h<<3)^(h<<5);}
U pw(U a,U e){U z=1;while(e){if(e&1)z=mul(z,a);a=mul(a,a);e>>=1;}return z;}
// Check the field by the full multiplicative-order criterion.
void field(){assert(pw(2,N)==1);for(U p:{3,43,127})assert(pw(2,N/p)!=1);}
constexpr U p[8]={8648,1605,4951,6007,12241,9457,7306,13318};
U G[8][16];int pc[65536];
// Fraction-free elimination.  Only the trailing submatrix is needed.
template<int n> bool fullrank(U (&a)[n][n]){for(int j=0;j<n;j++){int r=j;while(r<n&&!a[r][j])r++;if(r==n)return false;if(r!=j)for(int k=j;k<n;k++)swap(a[r][k],a[j][k]);U p=a[j][j];for(r=j+1;r<n;r++)if(a[r][j]){U x=a[r][j];for(int k=j+1;k<n;k++)a[r][k]=mul(p,a[r][k])^mul(x,a[j][k]);}}return true;}
int main(){field();for(int i=0;i<8;i++)for(int j=0;j<16;j++)G[i][j]=(j<8)?(i==j):p[i^(j-8)];
long long minors=0;for(int m=0;m<=M;m++){pc[m]=__builtin_popcount((unsigned)m);if(pc[m]!=8)continue;U A[8][8];int j=0;for(int s=m;s;s&=s-1){int c=__builtin_ctz((unsigned)s);for(int i=0;i<8;i++)A[i][j]=G[i][c];j++;}assert(fullrank(A));minors++;}
assert(minors==12870);long long parts=0;atomic<bool> bad(false);
#pragma omp parallel for schedule(dynamic,8) reduction(+:parts)
for(int a=1;a<=M;a+=2){if(pc[a]>7||bad.load())continue;int R=M^a,lo=R&-R;for(int b=R;b;b=(b-1)&R){if(!(b&lo)||pc[b]>7)continue;int c=R^b;if(!c||pc[c]>7)continue;int masks[]={a,b,c},col[16];for(int h=0;h<3;h++)for(int s=masks[h];s;s&=s-1)col[__builtin_ctz((unsigned)s)]=h;
 // Direct 16x16 color system, no symmetry quotient or systematic reduction.
 U A[16][16];for(int i=0;i<16;i++)for(int j=0;j<8;j++){A[i][j]=col[i]!=1?G[j][i]:0;A[i][j+8]=col[i]!=0?G[j][i]:0;}
 if(!fullrank(A))bad=true;parts++;
}}
assert(parts==4458168);cout<<"q2 k14 minors="<<minors<<" unordered color partitions="<<parts<<" "<<(bad?"FAIL":"PASS")<<"\n";return bad?1:0;}
