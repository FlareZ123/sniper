// Exact monotone grid outer count for the upper half of the previous body C.
// g++ -O3 -std=c++17 cover_grid_agent57.cpp -o cover_grid; ./cover_grid 20000
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
using I=std::int64_t;
I isqrt(I n){assert(n>=0); I t=(I)std::sqrt((long double)n);
  while((t+1)*(t+1)<=n)++t;while(t*t>n)--t;return t;}
int main(int argc,char**argv){
  I M=argc>1?std::stoll(argv[1]):20000;assert(M>0 && M<=100000);
  I B=9*M*M/32, J=M*M/4,total=0;
  for(I x=0;x*x<=J;++x){
    I Y=isqrt(J-x*x),Z=Y;
    for(I y=0;y<=Y;++y){
      I Q=B-x*x-y*y;assert(Q>=0);
      while(Z*Z>Q)--Z;
      total+=Z+1;
    }
  }
  std::cout<<M<<" "<<total<<"\n";
  if(M==20000) assert(total==582476637864LL);
  if(M==10000) assert(total==72824715713LL);
}
