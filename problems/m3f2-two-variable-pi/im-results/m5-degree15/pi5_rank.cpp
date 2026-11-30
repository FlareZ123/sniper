// Exact rank of word evaluation on M_5(F_2), no probabilistic inference.
// g++ -O3 -march=native -fopenmp -std=c++17 pi5_rank.cpp -o pi5_rank
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <omp.h>
using U=uint64_t; using M=uint32_t;
static U state=0x4f19b30d6c782e51ULL;
static U next(){U z=(state+=0x9e3779b97f4a7c15ULL); z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL; z=(z^(z>>27))*0x94d049bb133111ebULL; return z^(z>>31);}
constexpr M mask=(1u<<25)-1, identity=(1u<<0)|(1u<<6)|(1u<<12)|(1u<<18)|(1u<<24);
std::array<M,32> table(M a){std::array<M,32> t{}; for(unsigned i=1;i<32;++i){unsigned b=__builtin_ctz(i);t[i]=t[i&(i-1)]^((a>>(5*b))&31);}return t;}
M mul(M a,const std::array<M,32>&t){return t[a&31]|(t[(a>>5)&31]<<5)|(t[(a>>10)&31]<<10)|(t[(a>>15)&31]<<15)|(t[a>>20]<<20);}
M naive(M a,M b){M c=0;for(int i=0;i<5;i++)for(int j=0;j<5;j++)for(int k=0;k<5;k++)c^=(((a>>(5*i+k))&(b>>(5*k+j))&1u)<<(5*i+j));return c;}
void xor_row(U* __restrict dst,const U* __restrict src,size_t first,size_t stride){for(size_t w=first;w<stride;w++)dst[w]^=src[w];}
int main(int argc,char**argv){
 if(argc<3){fprintf(stderr,"usage: %s DEGREE PAIRS [SEED] [THREADS]\n",argv[0]);return 2;}
 int d=atoi(argv[1]),pairs=atoi(argv[2]);assert(d>=0&&d<=15&&pairs>0);if(argc>3)state=strtoull(argv[3],nullptr,0);if(argc>4)omp_set_num_threads(atoi(argv[4]));
 const U seed=state; const size_t cols=(size_t(1)<<(d+1))-1, stride=(cols+63)/64, rows=size_t(pairs)*25;
 assert(rows>=cols);std::vector<U> a(rows*stride);std::vector<U*> rp(rows);for(size_t i=0;i<rows;i++)rp[i]=a.data()+i*stride;
 std::vector<M> ev(cols+1);ev[1]=identity;
 for(int p=0;p<pairs;p++){
  M x=next()&mask,y=next()&mask; auto tx=table(x),ty=table(y);assert(mul(x,ty)==naive(x,y));assert(mul(y,tx)==naive(y,x));
  for(size_t w=1;w<=cols;w++){
   M v=ev[w]; size_t c=w-1;
   if(w*2<=cols){ev[w*2]=mul(v,tx);ev[w*2+1]=mul(v,ty);}
   while(v){unsigned bit=__builtin_ctz(v);rp[size_t(p)*25+bit][c/64]|=U(1)<<(c%64);v&=v-1;}
  }
 }
 printf("degree %d pairs %d seed 0x%016llx rows %zu cols %zu\n",d,pairs,(unsigned long long)seed,rows,cols);fflush(stdout);
 // At the start of a panel, rows at/below r are zero in columns <r.
 // Select independent panel patterns; reduce selected full rows to unit patterns.
 // Eliminate remaining rows by XORing a lookup indexed by their panel pattern.
 constexpr size_t K=8;std::vector<U> lut((1u<<K)*stride);
 for(size_t r=0;r<cols;){
  size_t k=std::min(K,cols-r),word=r/64,shift=r%64;assert(shift+k<=64);
  unsigned pm=(1u<<k)-1;
  auto pattern=[&](const U* p){return unsigned(p[word]>>shift)&pm;};
  std::array<unsigned,K> basis{}; size_t got=0;
  for(size_t i=r;i<rows&&got<k;i++){
   unsigned t=pattern(rp[i]);for(size_t j=0;j<k;j++)if((t>>j)&1){if(basis[j])t^=basis[j];else{basis[j]=t;std::swap(rp[r+got],rp[i]);++got;break;}}
  }
  if(got<k){fprintf(stderr,"insufficient rank at prefix %zu: %zu pivots\n",r+k,r+got);return 1;}
  for(size_t j=0;j<k;j++){
   size_t i=j;while(i<k&&!((pattern(rp[r+i])>>j)&1))++i;assert(i<k);std::swap(rp[r+j],rp[r+i]);
   for(size_t l=0;l<k;l++)if(l!=j&&((pattern(rp[r+l])>>j)&1))xor_row(rp[r+l],rp[r+j],word,stride);
  }
  for(size_t j=0;j<k;j++)assert(pattern(rp[r+j])==(1u<<j));
  for(unsigned t=1;t<=pm;t++){unsigned j=__builtin_ctz(t);U* dst=lut.data()+size_t(t)*stride;const U* base=lut.data()+size_t(t&(t-1))*stride;const U* p=rp[r+j];for(size_t w=word;w<stride;w++)dst[w]=base[w]^p[w];}
  #pragma omp parallel for schedule(static)
  for(size_t i=r+k;i<rows;i++){unsigned t=pattern(rp[i]);if(t)xor_row(rp[i],lut.data()+size_t(t)*stride,word,stride);assert(pattern(rp[i])==0);}
  r+=k;if(r%4096==0||r==cols){printf("verified prefix rank %zu\n",r);fflush(stdout);}
 }
 printf("FULL RANK %zu: no nonzero polynomial identity of total degree <= %d\n",cols,d);
}
