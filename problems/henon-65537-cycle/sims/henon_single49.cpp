// Independent direct orbit enumeration. No use of reversing-involution path recovery.
// Usage: ./direct49 p prefix seconds (0 = unlimited). Resume with the same arguments.
// Use a fresh prefix for an independent run. Checkpoint only at whole-cycle boundaries.
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
using U=uint64_t;using W=uint32_t;
struct Header{U magic,p,w,total,cycles,best,bestcount,rr,ss,rs,asym;};
int main(int argc,char**argv){
 assert(argc==4); W p=std::stoul(argv[1]);assert(p>=3&&p%2==1&&p<=1000000);std::string prefix=argv[2];double limit=std::stod(argv[3]);
 U N=U(p)*p, words=(N+63)/64, bytes=4096+8*words;int fd=open((prefix+".bitmap").c_str(),O_RDWR|O_CREAT,0600);assert(fd>=0);struct stat st{};assert(fstat(fd,&st)==0);bool fresh=st.st_size==0;
 if(fresh){assert(ftruncate(fd,bytes)==0);}else{assert(U(st.st_size)==bytes);}
 void* m=mmap(nullptr,bytes,PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);assert(m!=MAP_FAILED);auto &h=*static_cast<Header*>(m);U* v=(U*)((char*)m+4096);
 if(fresh){h={0x494e444550343931ULL,p,0,0,0,0,0,0,0,0,0};if(N%64)v[words-1]=~U(0)<<(N%64);}else{assert(h.magic==0x494e444550343931ULL&&h.p==p);}
 std::vector<W> sq(p);for(W i=0;i<p;i++)sq[i]=(U(i)*i+1)%p;
 std::ofstream reps(prefix+".tsv",fresh?std::ios::out:std::ios::app);assert(reps);if(fresh)reps<<"x\ty\tlength\tR_fixed\tS_fixed\n";
 auto starttime=std::chrono::steady_clock::now();
 while(h.w<words){U w=h.w;if(!~v[w]){++h.w;continue;}
  U start=64*w+__builtin_ctzll(~v[w]);assert(start<N);
  W a=start/p,b=start%p,x=a,y=b;U len=0,nr=0,ns=0;
  do{U i=U(x)*p+y;U bit=U(1)<<(i&63);assert(!(v[i>>6]&bit));v[i>>6]|=bit;++len;
   nr+=x==y;W t=y+y;if(t>=p)t-=p;ns+=t==sq[x];
   W z=sq[y]+p-x;if(z>=p)z-=p;x=y;y=z;
  }while(x!=a||y!=b);
  assert(len>0);++h.cycles;h.total+=len;assert(h.total<=N);
  if(nr==0&&ns==0)++h.asym;else if(nr==2&&ns==0)++h.rr;else if(nr==0&&ns==2)++h.ss;else{assert(nr==1&&ns==1);++h.rs;}
  assert((nr+ns==0)||((len&1)==(nr==1&&ns==1)));
  reps<<a<<'\t'<<b<<'\t'<<len<<'\t'<<nr<<'\t'<<ns<<'\n';
  if(len>h.best){h.best=len;h.bestcount=1;std::cerr<<"record "<<a<<','<<b<<" length="<<len<<" R="<<nr<<" S="<<ns<<'\n';}else if(len==h.best)++h.bestcount;
  if(limit>0&&std::chrono::duration<double>(std::chrono::steady_clock::now()-starttime).count()>=limit)break;
 }
 reps.flush();assert(reps);assert(msync(m,bytes,MS_SYNC)==0);
 std::cerr<<"p="<<p<<" states="<<h.total<<'/'<<N<<" cycles="<<h.cycles<<" max="<<h.best<<" multiplicity="<<h.bestcount<<" RR="<<h.rr<<" SS="<<h.ss<<" RS="<<h.rs<<" asym="<<h.asym<<'\n';
 bool done=h.w==words;if(done){assert(h.total==N);assert(h.rr+h.ss+h.rs+h.asym==h.cycles);assert(2*h.rr+h.rs==p&&2*h.ss+h.rs==p);std::cerr<<"COMPLETE\n";if(p==65537){assert(h.best==753614&&h.bestcount==1&&h.cycles==65545&&h.asym==8);}}
 assert(munmap(m,bytes)==0);assert(close(fd)==0);return 0;
}
