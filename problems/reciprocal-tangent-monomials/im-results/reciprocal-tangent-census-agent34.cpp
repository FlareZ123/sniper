// Exact arbitrary-precision reciprocal tangent polynomial coefficient census.
// C++17, Boost multiprecision (header only). Run: ./census 60
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <string>
#include <unordered_map>
#include <vector>
using boost::multiprecision::cpp_int;
using P=std::string; // sorted ascending list of parts, each a byte
using Map=std::unordered_map<P,cpp_int>;
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):60;
 assert(0<=N && N<=127);
 std::vector<cpp_int> pcount(N+1);pcount[0]=1;
 for(int k=1;k<=N;k++)for(int n=k;n<=N;n++)pcount[n]+=pcount[n-k];
 Map a{{P{},cpp_int(1)}};
 for(int n=0;n<N;n++){
  Map b;b.reserve(a.size()*1.3+4);
  for(auto const&[p,c]:a){
   int ell=p.size();int q=n-ell-1;
   // Insert even zero contributions so every partition is represented.
   P next(1,char(1));next+=p;
   b[next]+=q*c;
   for(int i=0;i<ell;){
    int j=i+1;while(j<ell&&p[j]==p[i])j++;
    next=p;next[j-1]++;b[next]+=(j-i)*c;i=j;
   }
  }
  a.swap(b);assert(cpp_int(a.size())==pcount[n+1]);
  int zeros=0;
  for(auto const&[p,c]:a)if(c==0){
   ++zeros;std::cout<<n+1<<":";
   for(unsigned char x:p)std::cout<<' '<<int(x);
   std::cout<<'\n';
  }
  std::cout.flush();std::cerr<<n+1<<" partitions="<<a.size()<<" zeros="<<zeros<<'\n';
 }
}
