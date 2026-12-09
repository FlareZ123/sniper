// Independent exact global arc transfer, without marked clusters or Green functions.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <array>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using I=boost::multiprecision::cpp_int;
struct Choice{unsigned mask,cost;};
vector<Choice> close(unsigned h,unsigned m,unsigned R){
 assert(h);vector<Choice> out;
 unsigned old=h-__builtin_popcount(m);
 if(old)out.push_back({m,0});else out.push_back({m^(1u<<(31-__builtin_clz(m))),0});
 for(unsigned x=m;x;x&=x-1){unsigned b=x&-x,d=__builtin_ctz(b)+1;unsigned q=h-__builtin_popcount(m&(2*b-1));unsigned c=q*(q+d);if(q&&c<=R)out.push_back({m^b,c});}
 return out;
}
int main(int argc,char**argv){unsigned R=argc>1?atoi(argv[1]):8,N=argc>2?atoi(argv[2]):25;assert(R<=15&&N<=127);
 unsigned M=(1u<<R)-1;
 using Key=uint64_t;auto key=[&](unsigned h,unsigned a,unsigned b,unsigned c){if(a>b)swap(a,b);return (((Key(h)<<4)|c)<<(2*R))|(Key(a)<<R)|b;};
 unordered_map<Key,I> D,E;D[0]=1;
 for(unsigned n=0;n<=N;n++){
  cout<<n;for(unsigned r=0;r<=R;r++){auto i=D.find(key(0,0,0,r));cout<<' '<<(i==D.end()?I(0):i->second);}cout<<'\n'<<flush;
  cerr<<n<<" states "<<D.size()<<'\n';if(n==N)break;
  E.clear();
  for(auto const&[k,v]:D){unsigned b=k&M,a=(k>>R)&M,c=(k>>(2*R))&15,h=k>>(2*R+4);
   auto push=[&](unsigned h1,unsigned aa,unsigned bb,unsigned cost,bool oa,bool ob){if(cost+c>R||h1>N-n-1)return;aa=((aa<<1)&M)|oa;bb=((bb<<1)&M)|ob;E[key(h1,aa,bb,c+cost)]+=v;};
   push(h+1,a,b,0,true,true);push(h,a,b,h*h,false,false);
   if(h){auto A=close(h,a,R-c),B=close(h,b,R-c);
    for(auto x:A){push(h,x.mask,b,x.cost,true,false);for(auto y:B)push(h-1,x.mask,y.mask,x.cost+y.cost,false,false);}
    for(auto y:B)push(h,a,y.mask,y.cost,false,true);
   }
  }D.swap(E);
 }
}
