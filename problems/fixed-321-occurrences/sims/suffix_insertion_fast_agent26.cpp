// Independent insertion-of-maximum enumeration. Build: g++ -O3 -std=c++17
// State: cost, counts of suffix lengths with each exact inversion number
// <= R-cost. Values above the remaining budget can never become affordable.
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>
#include <limits>
using U=uint64_t; using V=__uint128_t;
#ifndef BUDGET
#define BUDGET 8
#endif
constexpr unsigned R=BUDGET,B=6,MASK=(1u<<B)-1;
std::string str(V v){std::string s; do{s.push_back('0'+v%10);v/=10;}while(v);std::reverse(s.begin(),s.end());return s;}
struct Node{U key=0,val=0;}; // key 0 impossible: every profile has empty suffix
struct Table{
 std::vector<Node> data;size_t used=0;
 Table(size_t k=16):data(k){}
 static U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
 void put(U k,U v){size_t i=mix(k)&(data.size()-1);while(data[i].key&&data[i].key!=k)i=(i+1)&(data.size()-1);if(!data[i].key){data[i].key=k;++used;}if(UINT64_MAX-data[i].val<v){std::cerr<<"count overflow\n";std::abort();}data[i].val+=v;}
 void add(U k,U v){if(used*5>=data.size()*4){Table t(data.size()*2);for(auto n:data)if(n.key)t.put(n.key,n.val);*this=std::move(t);}put(k,v);}
};
int main(int argc,char**argv){unsigned N=argc>1?std::atoi(argv[1]):25;if(N>34 || R>8){std::cerr<<"budget<=8 and N<=34 required\n";return 1;}
 Table prev;prev.add(1,1);
 for(unsigned n=0;n<=N;++n){
  std::array<V,R+1> sums{};std::array<size_t,R+1> sizes{};for(auto a:prev.data)if(a.key){auto c=a.key>>(B*(R+1));sums[c]+=a.val;++sizes[c];}
  for(V s:sums)if(s>UINT64_MAX){std::cerr<<"total count overflow guard\n";return 2;}
  std::cout<<n;for(V s:sums)std::cout<<','<<str(s);std::cout<<'\n'<<std::flush;
  std::cerr<<n<<" states "<<prev.used<<" capacity "<<prev.data.size()<<"\n";if(n==N)break;
  size_t capacity=16;while(capacity<prev.used*1.95)capacity*=2;
  Table next(capacity);
  // All insertions with old v=0 and k>remaining have new profile (k+1,0,...).
  // Range-difference accumulation avoids enumerating them for each old state.
  std::array<std::array<U,40>,R+1> range{};
  for(auto a:prev.data)if(a.key){
   U key=a.key,count=a.val;unsigned c=key>>(B*(R+1)),cap=R-c;
   std::array<unsigned,R+1> hist{};
   for(unsigned v=0;v<=cap;++v)hist[v]=(key>>(B*v))&MASK;
   if(hist[0]>cap+1){range[c][cap+2]+=count;range[c][hist[0]+1]-=count;}
   unsigned off=0;U low=0;
   for(unsigned v=0;v<=cap;++v){
    unsigned cc=c+v,rem=R-cc;
    if(v>rem){U out=(U(cc)<<(B*(R+1))) | (low & ((U(1)<<(B*(rem+1)))-1));if(hist[v]){if(count>UINT64_MAX/hist[v])std::abort();next.add(out,count*hist[v]);} }
    else{
     unsigned lim=(v==0)?std::min(hist[v],cap+1):hist[v];
     U base=(U(cc)<<(B*(R+1)))|low;
     for(unsigned j=0;j<lim;++j){
      unsigned k=off+j;U out=base+(U(j+1)<<(B*v));
      if(k<=rem && v+k<=rem){out+=U(hist[v]-j)<<(B*(v+k));for(unsigned i=v+1;i<=cap && i+k<=rem;++i)out+=U(hist[i])<<(B*(i+k));}
      next.add(out,count);
     }
    }
    off+=hist[v];low+=U(hist[v])<<(B*v);
   }
  }
  for(unsigned c=0;c<=R;++c){U count=0;for(unsigned l=0;l<=n+2;++l){count+=range[c][l];if(count)next.add((U(c)<<(B*(R+1)))|l,count);}}
  prev=std::move(next);
 }
}
