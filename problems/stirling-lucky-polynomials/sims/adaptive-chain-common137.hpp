// Generic ballot ranks through order 18 (mask width 36).
#pragma once
#include <algorithm>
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
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
#include <immintrin.h>
using namespace std;
using u32=uint32_t;using u64=uint64_t;using u128=__uint128_t;
constexpr int SPLIT=18, LIM=1<<SPLIT;
u64 C[38][38],B[38][38];u32 lo[LIM],hi[SPLIT+1][LIM];unsigned char pc[LIM];
void init(){
 for(int n=0;n<38;n++){C[n][0]=1;for(int k=1;k<=n;k++) C[n][k]=(n?C[n-1][k-1]+C[n-1][k]:0);}
 for(int n=0;n<38;n++)for(int k=0;k<38;k++)B[n][k]=(k<=n&&C[n][k]>=(k?C[n][k-1]:0))?C[n][k]-(k?C[n][k-1]:0):0;
 for(unsigned x=0;x<LIM;x++){unsigned a=x;int j=0;while(a){int p=__builtin_ctz(a);a&=a-1;lo[x]+=B[p][++j];}pc[x]=j;
  for(int z=0;z<=SPLIT;z++){a=x;j=z;while(a){int p=SPLIT+__builtin_ctz(a);a&=a-1;hi[z][x]+=B[p][++j];}}
 }
}
inline u32 rankmask(u64 x){return lo[x&(LIM-1)]+hi[pc[x&(LIM-1)]][x>>SPLIT];}
inline u64 catalan(int n){return B[2*n][n];}
inline u64 lowmask(int k){return k==64?~u64(0):(u64(1)<<k)-1;}
template<class Fn> void gen(int i,int limit,u64 x,Fn &fn,bool reverse=false){
 if(!i){fn(x);return;}
 if(!reverse)for(int p=2*i;p<=limit;p++)gen(i-1,p-1,x|(u64(1)<<(p-1)),fn,reverse);
 else for(int p=limit;p>=2*i;p--)gen(i-1,p-1,x|(u64(1)<<(p-1)),fn,reverse);
}
inline u64 prefix(u64 x,int h){return _pdep_u64(lowmask(h),x);}
void *mapfile(const string &p,size_t size){
 int fd=open(p.c_str(),O_RDONLY);assert(fd>=0);struct stat st{};assert(fstat(fd,&st)==0);assert(size_t(st.st_size)==size);
 void *a=mmap(nullptr,size,PROT_READ,MAP_PRIVATE,fd,0);assert(a!=MAP_FAILED);close(fd);return a;
}
string dec(u128 x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
