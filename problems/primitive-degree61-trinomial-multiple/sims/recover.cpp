#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
using U=uint64_t;
int main(int argc,char**argv){
 assert(argc>=3); U bound=strtoull(argv[1],nullptr,10),x=1;
 std::map<U,U> t;
 for(int j=2;j<argc;j++)t.emplace(strtoull(argv[j],nullptr,10),0);
 for(U i=1;i<=bound;i++){
 x=((x<<1)&((U(1)<<61)-1))^((U(0)-(x>>60))&((U(1)<<45)|(U(1)<<32)|5));
 auto it=t.find(x);if(it!=t.end()){assert(it->second==0);it->second=i;std::cout<<x<<" "<<i<<"\n";}
 }
 for(auto p:t)assert(p.second);
}
