// Exact indexed reverse recurrence for the order-16 Stirling lucky polynomial.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <numeric>
#include <vector>
#include <chrono>
#include <string>
#include <functional>
using namespace std;
using u32=uint32_t;using u64=uint64_t;using u128=__uint128_t;
u64 C[34][34],B[34][34];
u32 lo[65536],hi[17][65536];
unsigned char pc[65536];
void init(){
 for(int n=0;n<34;n++){C[n][0]=1;for(int k=1;k<=n;k++) C[n][k]=(n?C[n-1][k-1]+C[n-1][k]:0);}
 for(int n=0;n<34;n++)for(int k=0;k<34;k++)B[n][k]=(k<=n&&C[n][k]>=(k?C[n][k-1]:0))?C[n][k]-(k?C[n][k-1]:0):0;
 for(unsigned x=0;x<65536;x++){unsigned a=x;int j=0;while(a){int p=__builtin_ctz(a);a&=a-1;lo[x]+=B[p][++j];}pc[x]=j;
  for(int z=0;z<=16;z++){a=x;j=z;while(a){int p=16+__builtin_ctz(a);a&=a-1;hi[z][x]+=B[p][++j];}}
 }
}
inline u32 rankmask(u32 x){return lo[x&65535]+hi[pc[x&65535]][x>>16];}
inline u64 catalan(int n){return B[2*n][n];}
inline u32 lowmask(int k){return k==32?~u32(0):(u32(1)<<k)-1;}
template<class Fn> void gen(int i,int limit,u32 x,Fn &fn){
 if(!i){fn(x);return;}
 for(int p=2*i;p<=limit;p++)gen(i-1,p-1,x|(u32(1)<<(p-1)),fn);
}
int main(int argc,char**argv){
 int M=argc>1?atoi(argv[1]):16;string dest=argc>2?argv[2]:"/tmp/seed";
 assert(M>=1&&M<=16);init();vector<u64> prev={1};
 for(int m=1;m<=M;m++){
  u64 count=catalan(m);bool last=m==M;vector<u64> cur;
  FILE *f=nullptr,*fm=nullptr;
  if(last){f=fopen((dest+".rows").c_str(),"wb");fm=fopen((dest+".masks").c_str(),"wb");assert(f&&fm);setvbuf(f,nullptr,_IOFBF,1<<20);setvbuf(fm,nullptr,_IOFBF,1<<20);}
  else cur.resize(count*m);
  vector<u64> totals(m);u64 seen=0;
  auto fn=[&](u32 x){
   assert(rankmask(x)==seen);u64 a[16]={};
   if(m==1)a[0]=1;
   else{
    u32 p=(x&(x-1))>>2;auto *v=&prev[u64(rankmask(p))*(m-1)];
    for(int d=0;d<m-1;d++)a[d]=v[d];
    int h=__builtin_ctz(x)+1;int height=h-1;
    // Before each candidate pair t,t+1, every prefix from restored zero through t-1 must have height >=2.
    for(int t=h;t<2*m && height>=2;t++){
      if(((x>>(t-1))&3)==3){
       u32 w=(x&lowmask(t-1)) | ((t+1==32?u32(0):x>>(t+1))<<(t-1));
       for(int z=2;z<h;z++){
        u32 parent=w|(u32(1)<<(z-1));
        auto *v=&prev[u64(rankmask(parent))*(m-1)];
        for(int d=0;d<m-1;d++)a[d+1]+=v[d];
       }
      }
      height+=((x>>(t-1))&1)?-1:1;
    }
   }
   for(int d=0;d<m;d++)totals[d]+=a[d];
   if(last){assert(fwrite(a,sizeof(u64),m,f)==size_t(m));assert(fwrite(&x,sizeof(x),1,fm)==1);}
   else memcpy(&cur[seen*m],a,m*sizeof(u64));
   seen++;
  };
  auto start=chrono::steady_clock::now();gen(m,2*m,0,fn);assert(seen==count);
  u64 sum=accumulate(totals.begin(),totals.end(),u64(0)),expected=1;for(int j=1;j<=m;j++)expected*=2*j-1;assert(sum==expected);assert(totals[0]==count);
  cerr<<"m="<<m<<" states="<<count<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" row=";for(int d=m-1;d>=0;d--)cerr<<totals[d]<<",";cerr<<"\n";
  if(last){fclose(f);fclose(fm);}else prev.swap(cur);
 }
 return 0;
}
