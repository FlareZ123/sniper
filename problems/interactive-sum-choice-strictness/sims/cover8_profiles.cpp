#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <immintrin.h>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
// Exact enumeration of positive rational full-rank incidence profiles with 8 columns.
// A primitive integral weight vector w and denominator d<=56 is sorted.
// Dropping the largest weight b yields two equal-sum buckets d-b and d.
// Both are nonempty (otherwise the 8th column is zero, or equals all ones
// and the unique solution is e_8), hence gcd of first seven weights is one.
constexpr int M=56,N=8;
__m512i shift_index[57];uint64_t smask[57];int w[8],inv[61];
long long prefixes=0,large=0,pairs=0,rankfull=0;
int rows[57][128],rn[57];bool built;
uint64_t mask_range(int a,int b){if(a>b||b<0||a>63)return 0;a=max(a,0);b=min(b,63);return (~0ull<<a)&(b==63?~0ull:((1ull<<(b+1))-1));}
void build(){fill(rn,rn+57,0);int ss[128]={0};for(int m=0;m<128;m++){if(m)ss[m]=ss[m&(m-1)]+w[__builtin_ctz((unsigned)m)];if(ss[m]<=M)rows[ss[m]][rn[ss[m]]++]=m;}built=true;}
int rank61(int d,int s){int b[8][8]={},r=0;for(int z=0;z<2;z++){int t=z?s:d;for(int i=0;i<rn[t];i++){int m=rows[t][i]|(z?128:0);int a[8];for(int j=0;j<8;j++)a[j]=m>>j&1;for(int j=0;j<8;j++){if(!a[j])continue;if(b[j][j]){int f=a[j];for(int h=j;h<8;h++)a[h]=(a[h]-f*b[j][h]%61+61)%61;}else{int f=inv[a[j]];for(int h=j;h<8;h++)b[j][h]=a[h]*f%61;if(++r==8)return 8;break;}}}}return r;}
int rank2(int d,int s){unsigned b[8]={};int r=0;for(int z=0;z<2;z++){int t=z?s:d;for(int i=0;i<rn[t];i++){unsigned m=rows[t][i]|(z?128:0);while(m){int j=__builtin_ctz(m);if(!b[j]){b[j]=m;if(++r==8)return 8;break;}m^=b[j];}}}return r;}
void inspect(int d,int s){++pairs;if(!built)build();if(rank2(d,s)<8&&rank61(d,s)<8)return;w[7]=d-s;++rankfull;cout<<d;for(int i=0;i<8;i++)cout<<' '<<w[i];cout<<'\n';}
void last(__m512i hist,int g,int lo){
 // The first six weights are fixed. Add seventh by byte permutation (sum convolution).
 const uint64_t valid=mask_range(0,M);
 for(int x=lo;x<=M;x++){
  ++prefixes;if(gcd(g,x)!=1)continue;w[6]=x;
  __m512i c=_mm512_add_epi8(hist,_mm512_maskz_permutexvar_epi8(smask[x],shift_index[x],hist));
  uint64_t big=_mm512_cmpge_epu8_mask(c,_mm512_set1_epi8(4))&valid;
  if(!big)continue;++large;built=false;
  alignas(64) uint8_t cnt[64];_mm512_store_si512(cnt,c);
  while(big){int h=__builtin_ctzll(big);big&=big-1;int need=max(1,8-(int)cnt[h]);uint64_t others=_mm512_cmpge_epu8_mask(c,_mm512_set1_epi8(need));
   uint64_t hi=others&mask_range(h+x,M);while(hi){int d=__builtin_ctzll(hi);hi&=hi-1;inspect(d,h);}
   // If both buckets have >=4 rows, the pair was covered by its smaller index.
   uint64_t low=others&mask_range(0,h-x)&_mm512_cmplt_epu8_mask(c,_mm512_set1_epi8(4));while(low){int s=__builtin_ctzll(low);low&=low-1;inspect(h,s);}
  }
 }
}
void gen(int i,int lo,int g,__m512i hist){if(i==6){last(hist,g,lo);return;}for(int x=lo;x<=M;x++){w[i]=x;gen(i+1,x,gcd(g,x),_mm512_add_epi8(hist,_mm512_maskz_permutexvar_epi8(smask[x],shift_index[x],hist)));}}
int main(int argc,char**argv){for(int i=1;i<61;i++)for(int j=1;j<61;j++)if(i*j%61==1)inv[i]=j;for(int x=1;x<=M;x++){alignas(64)uint8_t a[64];for(int j=0;j<64;j++)a[j]=(j-x)&63;shift_index[x]=_mm512_load_si512(a);smask[x]=~0ull<<x;}int first=argc>1?atoi(argv[1]):1,last=argc>2?atoi(argv[2]):M;int sfirst=argc>3?atoi(argv[3]):1,slast=argc>4?atoi(argv[4]):M;assert(1<=first&&last<=M&&first<=last);for(int x=first;x<=last;x++){w[0]=x;for(int y=max(x,sfirst);y<=slast;y++){w[1]=y;__m512i h=_mm512_setzero_si512();h=_mm512_mask_set1_epi8(h,1,1);h=_mm512_add_epi8(h,_mm512_maskz_permutexvar_epi8(smask[x],shift_index[x],h));h=_mm512_add_epi8(h,_mm512_maskz_permutexvar_epi8(smask[y],shift_index[y],h));gen(2,y,gcd(x,y),h);}cerr<<"first="<<x<<" prefixes="<<prefixes<<" rich="<<large<<" pairs="<<pairs<<" rankfull="<<rankfull<<endl;}return 0;}
