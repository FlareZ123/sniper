#include "adaptive-chain-common137.hpp"
int M=17,r=8;u64 Q=4;
int hmax(int e){return min(M,2*((M-r+e+1-r)/2)+2);}
int main(int argc,char**argv){
 assert(argc>=3);string src=argv[1],dst=argv[2];init();
 u64 n=catalan(M);auto *rows=(u64*)mapfile(src+".rows",n*M*sizeof(u64));
 u64 *out[18]={};size_t sizes[18]={};
 for(int e=1;e<=M;e++){
  int h=hmax(e);u64 num=B[M+h][h];sizes[e]=num*sizeof(u64);
  string f=dst+"-e"+to_string(e)+"-h"+to_string(h)+".bin";
  int fd=open(f.c_str(),O_RDWR|O_CREAT|O_TRUNC,0600);assert(fd>=0);assert(ftruncate(fd,sizes[e])==0);
  out[e]=(u64*)mmap(nullptr,sizes[e],PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);assert(out[e]!=MAP_FAILED);close(fd);
 }
 u64 i=0,tot[18]={};auto start=chrono::steady_clock::now();
 auto fn=[&](u64 x){
  u64 rk[18]={};
  for(int h=4;h<=16;h+=2)rk[h]=rankmask(prefix(x,h));
  rk[17]=i;
  // h=16 uniquely determines the full mask at order 17.
  assert(rk[16]==i);
  for(int e=1;e<=M;e++){
   int h=hmax(e);u64 a=rows[i*M+M-e]*Q;
   out[e][rk[h]]+=a;tot[e]+=a;
  }
  i++;
  if(i%10000000==0)cerr<<"seen "<<i<<"\n";
 };
 gen(M,2*M,0,fn);assert(i==n);
 for(int e=1;e<=M;e++){assert(msync(out[e],sizes[e],MS_SYNC)==0);munmap(out[e],sizes[e]);cerr<<"e "<<e<<" h "<<hmax(e)<<" total "<<tot[e]<<"\n";}
 cerr<<"seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 return 0;
}
