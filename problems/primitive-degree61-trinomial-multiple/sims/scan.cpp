#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <vector>
using U=uint64_t;
constexpr U MASK=(U(1)<<61)-1;
constexpr U RED=(U(1)<<45)|(U(1)<<32)|5;
static inline U step(U x){return ((x<<1)&MASK)^((U(0)-(x>>60))&RED);}
int main(int argc,char**argv){
 if(argc!=4){std::cerr<<"usage: scan exponent_bound partition_bits bucket\n";return 2;}
 U bound=std::strtoull(argv[1],nullptr,10);unsigned bits=std::strtoul(argv[2],nullptr,10);U bucket=std::strtoull(argv[3],nullptr,10);
 assert(bound>0&&bound<(U(1)<<61)-1&&bits>=1&&bits<=30&&bucket<(U(1)<<bits));
 unsigned shift=61-bits;
 std::vector<U> v;v.reserve((bound>>bits)+(bound>>bits)/100+1024);
 U x=1,hash=0x9e3779b97f4a7c15ULL; auto t=std::chrono::steady_clock::now();
 for(U i=1;i<=bound;i++){
  x=step(x);if((x>>shift)==bucket){v.push_back(x);hash=(hash^x)*0x100000001b3ULL;}
 }
 std::cout<<"SCAN "<<bound<<" "<<bits<<" "<<bucket<<" count="<<v.size()<<" orbit_end="<<x<<" hash="<<std::hex<<hash<<std::dec<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<std::endl;
 std::sort(v.begin(),v.end());
 size_t pairs=0;for(size_t i=1;i<v.size();i++){assert(v[i-1]<v[i]);if((v[i-1]^v[i])==1){std::cout<<"PAIR "<<v[i-1]<<" "<<v[i]<<std::endl;++pairs;}}
 std::cout<<"DONE "<<bucket<<" pairs="<<pairs<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<std::endl;
}
