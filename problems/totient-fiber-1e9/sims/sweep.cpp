#include <bits/stdc++.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
using namespace std;
using u64=uint64_t;using u32=uint32_t;using u16=uint16_t;
vector<u32> primes(u32 r){vector<bool> s(r+1,true);vector<u32> p;for(u32 i=2;i<=r;i++)if(s[i]){p.push_back(i);if(u64(i)*i<=r)for(u32 j=i*i;j<=r;j+=i)s[j]=false;}return p;}
vector<u32> oddphi(u32 L,u32 R,const vector<u32>&p){assert(L%2&&R%2&&L<=R);size_t len=(R-L)/2+1;vector<u32> ph(len),rem(len);for(size_t i=0;i<len;i++)ph[i]=rem[i]=L+2*i;
 for(u32 q:p){if(q==2)continue;if(u64(q)*q>R)break;u64 x=(u64(L)+q-1)/q*q;if(!(x&1))x+=q;for(u64 z=x;z<=R;z+=2*q){size_t i=(z-L)/2;ph[i]-=ph[i]/q;do{rem[i]/=q;}while(rem[i]%q==0);}}
 for(size_t i=0;i<len;i++)if(rem[i]>1)ph[i]-=ph[i]/rem[i];return ph;
}
struct Map{int fd;u16*c;size_t bytes;Map(const char*path,u32 N,bool init){bytes=(size_t(N)/2+1)*sizeof(u16);fd=open(path,init?O_RDWR|O_CREAT|O_TRUNC:O_RDWR,0600);if(fd<0)throw runtime_error("open");if(init&&ftruncate(fd,bytes))throw runtime_error("truncate");struct stat st{};fstat(fd,&st);if(st.st_size!=(off_t)bytes)throw runtime_error("size");c=(u16*)mmap(nullptr,bytes,PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);if(c==MAP_FAILED)throw runtime_error("mmap");}
 ~Map(){munmap(c,bytes);close(fd);}};
int main(int argc,char**argv){string mode=argv[1];u32 N=stoul(argv[2]);const char*path=argv[3];auto ps=primes(sqrt(N)+1);if(mode=="init"){Map c(path,N,true);cout<<"initialized "<<N<<endl;return 0;}
 if(mode=="sweep"){Map a(path,N,false);u32 L=stoul(argv[4]),R=stoul(argv[5]);assert(L%2&&R%2&&L<=R&&R<=N);const u32 B=1000000;u64 points=0,phsum=0;bool overflow=false;
 #pragma omp parallel for reduction(+:points,phsum) reduction(||:overflow) schedule(dynamic,1)
 for(u64 l=L;l<=R;l+=2*B){u32 r=min<u64>(R,l+2*(B-1));auto ph=oddphi(l,r,ps);for(size_t i=0;i<ph.size();i++){u64 u=l+2*i,m=ph[i];for(u64 v=u,f=m;v<=N;v*=2){if(v==2)f=1;else if(v!=u&&v!=2*u)f*=2;
 assert(f<=N&&(f==1||!(f&1)));size_t j=f/2;u16 old=__atomic_fetch_add(a.c+j,(u16)1,__ATOMIC_RELAXED);if(old==65535)overflow=true;points++;phsum+=f;}}}
 if(overflow){cerr<<"OVERFLOW"<<endl;return 2;}if(msync(a.c,a.bytes,MS_SYNC))throw runtime_error("msync");cout<<L<<" "<<R<<" "<<points<<" "<<phsum<<endl;return 0;}
 if(mode=="summary"){Map a(path,N,false);u64 count=0,phsum=0;u32 best=0;vector<u32> m;for(u64 j=0;j<=N/2;j++){u32 c=a.c[j];count+=c;phsum+=u64(c)*(j?2*j:1);if(c>best){best=c;m.clear();}if(c==best)m.push_back(j?2*j:1);}cout<<"N "<<N<<" count "<<count<<" phsum "<<phsum<<" max "<<best<<" maximizers "<<m.size()<<endl;for(auto v:m)cout<<v<<" ";cout<<endl;assert(count==N);return 0;}
 if(mode=="preimages"){u32 target=stoul(argv[4]),L=stoul(argv[5]),R=stoul(argv[6]);assert(L%2&&R%2&&L<=R&&R<=N);const u32 B=1000000;vector<u32> hits;
 #pragma omp parallel for schedule(dynamic,1)
 for(u64 l=L;l<=R;l+=2*B){u32 r=min<u64>(R,l+2*(B-1));auto ph=oddphi(l,r,ps);vector<u32> local;for(size_t i=0;i<ph.size();i++){u64 u=l+2*i,m=ph[i];if(target%m)continue;for(u64 v=u,f=m;v<=N&&f<=target;v*=2){if(v==2)f=1;else if(v!=u&&v!=2*u)f*=2;if(f==target)local.push_back(v);}}
 #pragma omp critical
 hits.insert(hits.end(),local.begin(),local.end());}
 sort(hits.begin(),hits.end());for(u32 v:hits)cout<<v<<"\n";return 0;}
 throw runtime_error("mode");}
