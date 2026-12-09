// Exhaustive hash-partition search for x^a+x^b=1 in F_2[x]/(f).
// g++ -O3 -std=c++17 p2436_hash_agent22.cpp -o p2436hash
// Start with an EMPTY data directory. Generate disjoint exponent intervals,
// then check all 128 buckets. See the accompanying reproducibility script.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <filesystem>
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>
using U=uint64_t;
constexpr U MOD=(1ULL<<61)|(1ULL<<45)|(1ULL<<32)|5;
constexpr unsigned BITS=7, NB=1U<<BITS, SHIFT=61-BITS;
constexpr size_t CHUNK=1U<<17;
inline U next(U r){r<<=1;return r&(1ULL<<61)?r^MOD:r;}
U mul(U a,U b){U z=0;while(b){if(b&1)z^=a;b>>=1;a=next(a);}return z;}
U power(U a,U n){U z=1;while(n){if(n&1)z=mul(z,a);n>>=1;a=mul(a,a);}return z;}
inline U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
std::string path(const std::string& dir,unsigned k){return dir+"/bucket-"+std::to_string(k)+".bin";}
FILE* open(const std::string& p,const char* m){auto f=fopen(p.c_str(),m);if(!f){perror(p.c_str());exit(1);}return f;}
void generate(const std::string& dir,U lo,U hi,unsigned klo=0,unsigned khi=NB){
 assert(lo>=1&&lo<=hi&&klo<khi&&khi<=NB);std::filesystem::create_directories(dir);
 std::array<FILE*,NB> files;std::array<std::vector<U>,NB> buf;std::array<U,NB> counts{};
 for(unsigned k=klo;k<khi;k++){files[k]=open(path(dir,k),"ab");buf[k].reserve(CHUNK);}
 auto flush=[&](unsigned k){auto& b=buf[k];if(fwrite(b.data(),sizeof(U),b.size(),files[k])!=b.size()){perror("fwrite");exit(1);}b.clear();};
 U r=power(2,lo-1),start=r;
 for(U i=lo;i<=hi;i++){
   r=next(r);assert(r>0&&r<(1ULL<<61));
   unsigned k=r>>SHIFT;if(k<klo||k>=khi)continue;counts[k]++;buf[k].push_back(r);
   if(buf[k].size()==CHUNK)flush(k);
 }
 U total=0;for(unsigned k=klo;k<khi;k++){flush(k);assert(fclose(files[k])==0);total+=counts[k];}
 assert(total<=hi-lo+1);if(klo==0&&khi==NB)assert(total==hi-lo+1);assert(r==power(2,hi));
 std::cout<<"generated "<<lo<<" "<<hi<<" start "<<start<<" end "<<r<<" count "<<hi-lo+1<<" stored "<<total<<" buckets "<<klo<<" "<<khi<<"\n";
}
void check(const std::string& dir,unsigned k){
 assert(k<NB);auto bytes=std::filesystem::file_size(path(dir,k));assert(bytes%sizeof(U)==0);U count=bytes/sizeof(U);
 U cap=1;while(cap*3<count*4)cap<<=1; // load <= 3/4
 std::vector<U> tab(cap,0);std::vector<U> block(CHUNK);std::vector<std::pair<U,U>> answers;
 FILE* f=open(path(dir,k),"rb");U done=0;
 while(size_t got=fread(block.data(),sizeof(U),block.size(),f)){
   done+=got;for(size_t i=0;i<got;i++){
     U x=block[i];assert(x>0&&(x>>SHIFT)==k);U key=x>>1,j=mix(key)&(cap-1);
     while(tab[j]&&(tab[j]>>1)!=key)j=(j+1)&(cap-1);
     if(!tab[j])tab[j]=x;
     else{assert((tab[j]^x)==1);answers.emplace_back(std::min(tab[j],x),std::max(tab[j],x));}
   }
 }
 assert(!ferror(f));assert(fclose(f)==0);assert(done==count);
 std::sort(answers.begin(),answers.end());assert(std::adjacent_find(answers.begin(),answers.end())==answers.end());
 for(auto [x,y]:answers)std::cout<<"pair "<<x<<" "<<y<<"\n";
 std::cout<<"bucket "<<k<<" count "<<done<<" pairs "<<answers.size()<<"\n";
}
int main(int argc,char**argv){
 if((argc==5||argc==7)&&std::string(argv[1])=="generate")generate(argv[2],std::stoull(argv[3]),std::stoull(argv[4]),argc==7?std::stoul(argv[5]):0,argc==7?std::stoul(argv[6]):NB);
 else if(argc==4&&std::string(argv[1])=="check")check(argv[2],std::stoul(argv[3]));
 else{std::cerr<<"usage: hash generate directory lo hi [klo khi] | hash check directory k\n";return 1;}
}
