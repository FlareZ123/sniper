// Exact binary evaluation rank, batched block Gaussian elimination.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <random>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint64_t;using M=uint64_t;
static inline void xorrow(U* __restrict a,const U* __restrict b,int len){for(int i=0;i<len;i++)a[i]^=b[i];}
int main(int argc,char**argv){
 int dim=argc>1?atoi(argv[1]):5,d=argc>2?atoi(argv[2]):14,pairs=argc>3?atoi(argv[3]):2000;
 unsigned seed=argc>4?strtoul(argv[4],0,10):20261130;
 int n=(1<<(d+1))-1,L=(n+63)/64,rr=dim*dim,NR=pairs*rr;
 assert(dim<=8 && dim>0 && d<22 && NR>=n);
 const M mask=(dim==8?~M(0):(M(1)<<(dim*dim))-1),rm=(M(1)<<dim)-1;
 vector<U> data((size_t)NR*L); vector<U*> rows(NR);
 for(int i=0;i<NR;i++)rows[i]=data.data()+(size_t)i*L;
 vector<M> values(n+1);
 mt19937_64 gen(seed); M I=0;for(int j=0;j<dim;j++)I|=M(1)<<(j*(dim+1));
 auto start=chrono::steady_clock::now();
 for(int k=0;k<pairs;k++){
  M A=gen()&mask,B=gen()&mask;M a[256]={},b[256]={};
  for(int i=1;i<(1<<dim);i++){int bit=__builtin_ctz(i);a[i]=a[i^(1<<bit)]^((A>>(bit*dim))&rm);b[i]=b[i^(1<<bit)]^((B>>(bit*dim))&rm);}
  values[1]=I;
  for(int i=1;2*i<=n;i++){
    M z=values[i],u=0,v=0;
    for(int j=0;j<dim;j++){u|=a[z&rm]<<(j*dim);v|=b[z&rm]<<(j*dim);z>>=dim;}
    values[2*i]=u;values[2*i+1]=v;
  }
  for(int i=1;i<=n;i++) {M z=values[i];while(z){int j=__builtin_ctzll(z);z&=z-1;rows[k*rr+j][(i-1)/64]|=U(1)<<((i-1)%64);}}
 }
 auto sec=[&]{return chrono::duration<double>(chrono::steady_clock::now()-start).count();};
 cerr<<"generated "<<NR<<"x"<<n<<" sec="<<sec()<<"\n";
 vector<U> table(256*L);int rank=0;
 for(int w=L-1;w>=0;w--){
   for(int shift=56;shift>=0;shift-=8){
     int width=min(8,n-(64*w+shift));if(width<=0)continue;
     int bmask=(1<<width)-1,pr=0, small[8]={},inds[8];
     for(int i=rank;i<NR && pr<width;i++){
       int z=(rows[i][w]>>shift)&bmask;
       while(z){int p=31-__builtin_clz(z);if(!small[p]){small[p]=z;inds[pr++]=i;break;}z^=small[p];}
     }
     for(int j=0;j<pr;j++)swap(rows[rank+j],rows[inds[j]]);
     U* basis[8]={};int pv[8],pcount=0;
     for(int j=0;j<pr;j++){
       U* row=rows[rank+j];int z=(row[w]>>shift)&bmask;
       while(z){int p=31-__builtin_clz(z);if(!basis[p]){basis[p]=row;pv[pcount++]=p;break;}xorrow(row,basis[p],w+1);z=(row[w]>>shift)&bmask;}
       assert(z);
     }
     assert(pcount==pr);
     memset(table.data(),0,(w+1)*sizeof(U));int keys[256]={0},nkeys=1;
     for(int j=0;j<pr;j++){
       U* row=basis[pv[j]];int z=(row[w]>>shift)&bmask;
       for(int k=0;k<nkeys;k++){int u=keys[k],v=u^z;U* out=table.data()+(size_t)v*L;U* in=table.data()+(size_t)u*L;for(int l=0;l<=w;l++)out[l]=in[l]^row[l];keys[nkeys+k]=v;}
       nkeys*=2;
     }
     bool good[256]={};for(int k=0;k<nkeys;k++)good[keys[k]]=true;
     rank+=pr;
     #pragma omp parallel for schedule(static) if((NR-rank)*(w+1)>500000)
     for(int i=rank;i<NR;i++){
       U* row=rows[i];int z=(row[w]>>shift)&bmask;
       if(z){assert(good[z]);xorrow(row,table.data()+(size_t)z*L,w+1);assert(((row[w]>>shift)&bmask)==0);}
     }
   }
   if(w%32==0 || w==L-1)cerr<<"word "<<w<<" rank "<<rank<<" sec="<<sec()<<"\n";
 }
 cerr<<"FINAL rank="<<rank<<"/"<<n<<" sec="<<sec()<<"\n";
}
