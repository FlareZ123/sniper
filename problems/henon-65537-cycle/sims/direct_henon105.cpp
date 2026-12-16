// Independent direct cycle enumeration, no involution path machinery.
// Usage: direct_henon105 p checkpoint_directory [seconds_per_slice]
// Empty directory starts a new run. Resume only from a completed slice.
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>
using U = std::uint64_t;
using I = std::uint32_t;
namespace fs = std::filesystem;
static void require(bool b, const char* message) {
    if (!b) throw std::runtime_error(message);
}
int main(int argc, char** argv) {
    require(argc == 3 || argc == 4, "usage: direct_henon105 p directory [seconds]");
    const U arg = std::stoull(argv[1]);
    require(arg >= 3 && arg <= 65537 && arg % 2, "unsupported modulus");
    const I p = I(arg);
    const U N = U(p)*p, words=(N+63)/64, bytes=words*sizeof(U);
    const double seconds = argc==4 ? std::stod(argv[3]) : 0;
    const fs::path dir=argv[2], bitmap=dir/"visited.bin", state=dir/"state.txt", busy=dir/"in_progress";
    fs::create_directories(dir);
    require(!fs::exists(busy), "previous slice interrupted; restart in empty directory");
    bool resume=fs::exists(state);
    require(fs::exists(bitmap)==resume,"inconsistent checkpoint files");
    std::map<U,U> hist;
    std::vector<std::pair<I,I>> maxreps;
    U total=0, cycles=0, best=0, w=0;
    double elapsed=0;
    if(resume) {
        std::ifstream in(state);
        U savedp=0, nh=0, nr=0;
        in>>savedp>>w>>total>>cycles>>best>>elapsed>>nh>>nr;
        require(bool(in) && savedp==p && w<=words && total<=N,"invalid checkpoint header");
        for(U j=0;j<nh;++j){U l,k;in>>l>>k;require(bool(in)&&l&&k,"bad histogram");hist[l]=k;}
        for(U j=0;j<nr;++j){I x,y;in>>x>>y;require(bool(in)&&x<p&&y<p,"bad representative");maxreps.emplace_back(x,y);}
    }
    { std::ofstream mark(busy); require(bool(mark),"cannot create interruption guard"); mark<<"Do not resume after interruption.\n"; }
    int fd=open(bitmap.c_str(), O_RDWR | (resume ? 0 : O_CREAT|O_EXCL), 0600);
    require(fd>=0,"open bitmap failed");
    if(!resume) require(ftruncate(fd,off_t(bytes))==0,"size bitmap failed");
    struct stat st{}; require(fstat(fd,&st)==0 && U(st.st_size)==bytes,"bad bitmap size");
    void* raw=mmap(nullptr,bytes,PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);
    require(raw!=MAP_FAILED,"mmap failed");
    U* seen=static_cast<U*>(raw);
    if(!resume && N%64) seen[words-1] = ~U(0) << (N%64);
    std::vector<I> c(p);
    for (U j=0; j<p; ++j) c[j] = I((j*j+1)%p);
    auto t0=std::chrono::steady_clock::now();
    auto spent=[&]{return std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count();};
    bool pause=false;
    for(; w<words && !pause; ) {
        while(~seen[w]) {
            U start=w*64+unsigned(__builtin_ctzll(~seen[w]));
            require(start<N,"invalid start");
            I x=I(start/p), y=I(start%p);
            const I sx=x, sy=y;
            U len=0, id=start;
            do {
                U& v=seen[id>>6];
                U mask=U(1)<<(id&63);
                require(!(v&mask),"orbit met previously visited state before returning");
                v|=mask;
                ++len;
                I z=c[y]+p-x;
                if(z>=p) z-=p;
                x=y; y=z;
                id=U(x)*p+y;
            } while(id!=start);
            require(x==sx && y==sy,"state encoding failure");
            require(len<=N-total,"total overflow");
            total+=len; ++cycles; ++hist[len];
            if(len>best) { best=len; maxreps.clear(); }
            if(len==best) maxreps.emplace_back(sx,sy);
            if(seconds>0 && spent()>=seconds) {pause=true;break;}
        }
        if(!pause) ++w;
        if((w&0xffff)==0 && seconds>0 && spent()>=seconds) pause=true;
    }
    elapsed+=spent();
    require(msync(seen,bytes,MS_SYNC)==0,"bitmap flush failed");
    require(munmap(seen,bytes)==0 && close(fd)==0,"bitmap close failed");
    { std::ofstream out(dir/"state.tmp");
      require(bool(out),"open checkpoint failed");
      out.precision(17);
      out<<p<<' '<<w<<' '<<total<<' '<<cycles<<' '<<best<<' '<<elapsed<<' '<<hist.size()<<' '<<maxreps.size()<<'\n';
      for(auto [l,k]:hist) out<<l<<' '<<k<<'\n';
      for(auto [x,y]:maxreps) out<<x<<' '<<y<<'\n';
      out.close();require(bool(out),"write checkpoint failed"); }
    fs::rename(dir/"state.tmp",state);
    fs::remove(busy);
    if(w<words) {
        std::cerr<<"CHECKPOINT p="<<p<<" words="<<w<<"/"<<words<<" visited="<<total<<" cycles="<<cycles<<" elapsed_seconds="<<elapsed<<"\n";
        return 0;
    }
    require(total==N,"incomplete coverage");
    U ht=0,hc=0;
    for(auto [l,k]:hist) { ht+=l*k; hc+=k; std::cout<<l<<":"<<k<<"\n"; }
    require(ht==N && hc==cycles && hist.rbegin()->first==best && hist.at(best)==maxreps.size(),"histogram inconsistency");
    std::cerr<<"COMPLETE p="<<p<<" states="<<total<<" cycles="<<cycles<<" distinct_periods="<<hist.size()<<" maximum="<<best<<" multiplicity="<<maxreps.size()<<"\n";
    for(auto [x,y]:maxreps) std::cerr<<"lexicographic maximum-cycle representative=("<<x<<","<<y<<")\n";
    std::cerr<<"elapsed_seconds="<<elapsed<<"\n";
}
