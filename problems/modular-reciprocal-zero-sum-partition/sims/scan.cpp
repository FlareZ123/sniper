// g++ -O3 -march=native -fopenmp -std=c++17 scan.cpp -o scan
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fcntl.h>
#include <fstream>
#include <iostream>
#include <string>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>
#include <vector>
#include <omp.h>
using namespace std;
using u64=uint64_t; using u32=uint32_t; using u16=uint16_t;
constexpr int N=629, BASE=3697; constexpr u64 P=10567,M=P*P*P;
constexpr u64 HS=1ull<<26, FS=1ull<<23, HM=HS-1, FM=FS-1, CM=(1ull<<30)-1;
u64 a[N];u64 *tab;u16 *filter;
inline u64 add(u64 x,u64 y){u64 z=x+y;return z>=M?z-M:z;}
inline u64 neg(u64 x){return x?M-x:0;}
inline u64 h(u64 s){return ((s*0x9e3779b97f4a7c15ull)>>(64-26));}
inline u32 code(int i,int j,int k){return (i<<20)|(j<<10)|k;}
inline u64 triple(u32 c){return add(add(a[c>>20],a[(c>>10)&1023]),a[c&1023]);}
void *mapfile(const char *path,size_t bytes,bool build){int fd=open(path,build?(O_CREAT|O_TRUNC|O_RDWR):O_RDONLY,0600);if(fd<0){perror(path);exit(1);} if(build&&ftruncate(fd,bytes)){perror("ftruncate");exit(1);}struct stat st{};fstat(fd,&st);if((size_t)st.st_size!=bytes){cerr<<"bad size"<<endl;exit(1);}void *p=mmap(nullptr,bytes,build?(PROT_READ|PROT_WRITE):PROT_READ,MAP_SHARED,fd,0);if(p==MAP_FAILED){perror("mmap");exit(1);}close(fd);return p;}
long long egcd(long long x,long long y,long long &s,long long &t){if(!y){s=1;t=0;return x;}long long u,v,d=egcd(y,x%y,u,v);s=v;t=u-x/y*v;return d;}
void init(){u64 total=0;for(int i=0;i<N;i++){long long x,y;assert(egcd(BASE+i,M,x,y)==1);a[i]=(x+(long long)M)%(long long)M;assert((__uint128_t)a[i]*(BASE+i)%M==1);total=add(total,a[i]);}assert(total==0);}
void build(){tab=(u64*)mapfile("hash.bin",HS*sizeof(u64),true);filter=(u16*)mapfile("filter.bin",FS*sizeof(u16),true);fill(filter,filter+FS,N);u64 cnt=0,zeros=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){u64 s=add(a[i],a[j]);for(int k=j+1;k<N;k++){u64 v=add(s,a[k]);u64 pos=h(v);while(tab[pos])pos=(pos+1)&HM;tab[pos]=((v>>7)<<30)|code(i,j,k);filter[v&FM]=min(filter[v&FM],(u16)k);cnt++;zeros+=v==0;}}msync(tab,HS*sizeof(u64),MS_SYNC);msync(filter,FS*sizeof(u16),MS_SYNC);cout<<"triples="<<cnt<<" zero="<<zeros<<endl;}
template<class F> inline void lookup(u64 s,int lim,F emit){if(filter[s&FM]>=lim)return;u64 pos=h(s),key=s>>7;for(u64 z; (z=tab[pos]);pos=(pos+1)&HM){if((z>>30)!=key)continue;u32 c=z&CM;if((c&1023)>=lim||triple(c)!=s)continue;emit(c>>20,(c>>10)&1023,c&1023);}}
void small(){ofstream out("short.txt");u64 counts[7]={};auto put=[&](initializer_list<int> v){counts[v.size()]++;out<<v.size();for(int i:v)out<<' '<<i+BASE;out<<'\n';};for(int i=0;i<N;i++){if(a[i]==0)put({i});for(int j=i+1;j<N;j++){u64 s=add(a[i],a[j]);if(!s)put({i,j});for(int k=j+1;k<N;k++){if(!add(s,a[k]))put({i,j,k});}}lookup(neg(a[i]),i,[&](int x,int y,int z){put({x,y,z,i});});for(int j=i+1;j<N;j++){u64 s=add(a[i],a[j]);lookup(neg(s),i,[&](int x,int y,int z){put({x,y,z,i,j});});for(int k=j+1;k<N;k++)lookup(neg(add(s,a[k])),i,[&](int x,int y,int z){put({x,y,z,i,j,k});});}}for(int k=1;k<=6;k++)cout<<k<<":"<<counts[k]<<" ";cout<<endl;}
void seven(int l,int r){vector<vector<array<int,7>>> res(r-l);
#pragma omp parallel for schedule(dynamic,1)
for(int i=l;i<r;i++){auto &v=res[i-l];for(int j=i+1;j<N;j++){u64 s=add(a[i],a[j]);for(int k=j+1;k<N;k++){u64 t=add(s,a[k]);for(int m=k+1;m<N;m++)lookup(neg(add(t,a[m])),i,[&](int x,int y,int z){v.push_back({x,y,z,i,j,k,m});});}}}string path="seven-"+to_string(l)+"-"+to_string(r)+".txt";ofstream out(path);size_t cnt=0;for(auto &v:res)for(auto &row:v){out<<7;for(auto i:row)out<<' '<<i+BASE;out<<'\n';cnt++;}cout<<l<<" "<<r<<" count="<<cnt<<endl;}
int main(int argc,char **argv){init();string mode=argv[1];if(mode=="build"){build();return 0;}tab=(u64*)mapfile("hash.bin",HS*sizeof(u64),false);filter=(u16*)mapfile("filter.bin",FS*sizeof(u16),false);if(mode=="small")small();else if(mode=="seven")seven(atoi(argv[2]),atoi(argv[3]));else return 2;}
