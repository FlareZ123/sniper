// Exact evaluation rank on the product of two sampled/exact identity ideals.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <iostream>
#include <random>
#include <sstream>
#include <unordered_set>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint64_t;using M=uint64_t;
static inline void xorrow(U* __restrict a,const U* __restrict b,int len){for(int i=0;i<len;i++)a[i]^=b[i];}
static inline M mul(M z,const M* t){M u=0;for(int j=0;j<6;j++){u|=t[z&63]<<(j*6);z>>=6;}return u;}
static inline void maketable(M a,M* t){t[0]=0;for(int i=1;i<64;i++){int k=__builtin_ctz(i);t[i]=t[i^(1<<k)]^((a>>(k*6))&63);}}
int main(int argc,char**argv){
 int D=argc>1?atoi(argv[1]):19,pairs=argc>2?atoi(argv[2]):3000;
 unsigned seed=argc>3?strtoul(argv[3],0,10):20261130;
 const char* file=argc>4?argv[4]:"/tmp/pi3_kernel_d12.txt";
 vector<vector<int>> polys; vector<int> deg; unordered_set<int> leads;
 ifstream in(file);string line;
 while(getline(in,line)){istringstream ss(line);int w;vector<int> v;while(ss>>w)v.push_back(w);assert(v.size());int p=v[0];assert(leads.insert(p).second);assert(p==*max_element(v.begin(),v.end()));deg.push_back(31-__builtin_clz(p));polys.push_back(move(v));}
 assert(polys.size()==4148);
 vector<int> right;
 for(int i=0;i<(int)polys.size();i++){int p=polys[i][0]>>1;bool minimal=true;while(p){if(leads.count(p)){minimal=false;break;}p>>=1;}if(minimal)right.push_back(i);}
 vector<pair<int,int>> products;
 for(int j=0;j<(int)polys.size();j++)for(int i:right)if(deg[i]+deg[j]<=D)products.emplace_back(i,j);
 int n=products.size(),L=(n+63)/64,NR=36*pairs;assert(NR>=n);
 cerr<<"D="<<D<<" products="<<n<<" right basis="<<right.size()<<" rows="<<NR<<"\n";
 vector<U> data((size_t)NR*L);vector<U*> rows(NR);
 for(int i=0;i<NR;i++)rows[i]=data.data()+(size_t)i*L;
 mt19937_64 gen(seed);vector<pair<M,M>> points(pairs);for(auto &z:points)z={gen()&((M(1)<<36)-1),gen()&((M(1)<<36)-1)};
 M I=0;for(int i=0;i<6;i++)I|=M(1)<<(7*i);
 auto start=chrono::steady_clock::now();
 #pragma omp parallel for schedule(static)
 for(int k=0;k<pairs;k++){
  auto [A,B]=points[k];M a[64],b[64];maketable(A,a);maketable(B,b);
  M values[8192];values[1]=I;
  for(int i=1;i<4096;i++){values[2*i]=mul(values[i],a);values[2*i+1]=mul(values[i],b);}
  vector<M> pv(polys.size());
  for(int i=0;i<(int)polys.size();i++){M z=0;for(int w:polys[i])z^=values[w];pv[i]=z;}
  int last=-1;M t[64];
  for(int h=0;h<n;h++){auto [i,j]=products[h];if(j!=last){maketable(pv[j],t);last=j;}M z=mul(pv[i],t);while(z){int r=__builtin_ctzll(z);z&=z-1;rows[k*36+r][h/64]|=U(1)<<(h%64);}}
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
