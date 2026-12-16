#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U=uint64_t;
int main(int argc,char**argv){
 int d=argc>1?atoi(argv[1]):11, pairs=argc>2?atoi(argv[2]):5000;
 uint32_t seed=argc>3?strtoul(argv[3],0,10):20261130;
 int n=(1<<(d+1))-1,L=(n+63)/64;
 vector<U> basis((size_t)n*L); vector<char> present(n);
 vector<uint16_t> values(n+1); vector<U> rr(16*L);
 mt19937 gen(seed); int rank=0; ofstream cert("/tmp/pi4_d"+to_string(d)+"_seed"+to_string(seed)+".csv");
 auto start=chrono::steady_clock::now();
 for(int k=0;k<pairs;k++){
  uint16_t A=gen()&65535,B=gen()&65535;
  uint16_t a[16]={},b[16]={};
  for(int i=1;i<16;i++){int bit=__builtin_ctz(i);a[i]=a[i^(1<<bit)]^((A>>(bit*4))&15);b[i]=b[i^(1<<bit)]^((B>>(bit*4))&15);}
  values[1]=0x8421;
  for(int i=1;2*i<=n;i++){
    auto z=values[i];values[2*i]=a[z&15]|(a[(z>>4)&15]<<4)|(a[(z>>8)&15]<<8)|(a[z>>12]<<12);
    values[2*i+1]=b[z&15]|(b[(z>>4)&15]<<4)|(b[(z>>8)&15]<<8)|(b[z>>12]<<12);
  }
  fill(rr.begin(),rr.end(),0);
  for(int i=1;i<=n;i++) {int z=values[i];while(z){int j=__builtin_ctz(z);z&=z-1;rr[j*L+(i-1)/64]|=U(1)<<((i-1)%64);}}
  for(int j=0;j<16;j++){
   U* row=rr.data()+j*L;
   for(int w=L-1;w>=0;w--){
     while(row[w]){
       int p=64*w+63-__builtin_clzll(row[w]);
       U* v=basis.data()+(size_t)p*L;
       if(!present[p]){present[p]=1;copy(row,row+w+1,v);rank++;cert<<A<<","<<B<<","<<j<<"\n";goto done;}
       for(int l=0;l<=w;l++)row[l]^=v[l];
     }
   }
   done:;
  }
  if(rank==n || (k+1)%100==0){cerr<<"pairs="<<k+1<<" rank="<<rank<<"/"<<n<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";cert.flush();}
  if(rank==n)break;
 }
 if(rank<n){ofstream ker("/tmp/pi4_d"+to_string(d)+"_seed"+to_string(seed)+"_kernel.txt");for(int f=0;f<n;f++)if(!present[f]){
   vector<U> v(L);v[f/64]|=U(1)<<(f%64);
   for(int p=0;p<n;p++)if(present[p]){int w=p/64,z=0;U* row=basis.data()+(size_t)p*L;for(int l=0;l<=w;l++)z^=__builtin_parityll(row[l]&v[l]);if(z)v[w]|=U(1)<<(p%64);}
   for(int p=0;p<n;p++)if((v[p/64]>>(p%64))&1)ker<<p+1<<",";ker<<"\n";
 }}
 cerr<<"FINAL "<<rank<<"/"<<n<<"\n";
}
