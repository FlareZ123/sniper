// Exact bounded tag search; no floating point.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using U=uint32_t;
using A=std::array<U,4>;
int m,B; U mask;
long long completeR;
U sm(U a,U b){U s=0;while(a){int i=__builtin_ctz(a);a&=a-1;s|=b<<i;}return s&mask;}
int pc(U x){return __builtin_popcount(x);}
int cost(const A& l,U p,U q){
 return pc(sm(l[0]|l[2],p))+pc(sm(l[1]|l[3],p))
      +pc(sm(l[0]|l[1],q))+pc(sm(l[2]|l[3],q));
}
struct Hash{size_t operator()(const A&x)const{size_t h=0;for(U u:x)h=h*1000003+u;return h;}};
std::unordered_set<A,Hash> seenL;
bool left(A l,U p,U q){
 if(cost(l,p,q)>=B||!seenL.insert(l).second)return false;
 U z=sm(l[0],l[3])|sm(l[1],l[2]);
 if(z==mask)return true;
 int i=__builtin_ctz(mask^z);
 for(int x=0;x<=i;++x)for(int t=0;t<2;++t){
   A k=l;k[t]|=U(1)<<x;k[3-t]|=U(1)<<(i-x);
   if(left(k,p,q))return true;
 }
 return false;
}
std::unordered_set<uint64_t> seenR;
bool right(U p,U q){
 if(p>q)std::swap(p,q);
 uint64_t k=(uint64_t(p)<<32)|q;
 if(!seenR.insert(k).second||2*(pc(p)+pc(q))>=B)return false;
 U z=sm(p,q);
 if(z==mask){++completeR;seenL.clear();return left({1,0,0,1},p,q);}
 int i=__builtin_ctz(mask^z);
 for(int x=0;x<=i;++x)if(right(p|(U(1)<<x),q|(U(1)<<(i-x))))return true;
 return false;
}
int main(){
 for(m=1;m<=16;++m){
   mask=(U(1)<<m)-1;B=0;
   while(1LL*B*B*B*B<256LL*m*m*m)++B;
   completeR=0;seenR.clear();
   if(right(1,1)){std::cerr<<"IMPROVEMENT at m="<<m<<"\n";return 1;}
   std::cout<<"m="<<m<<" bound="<<B<<" right_states="<<seenR.size()<<" complete_right="<<completeR<<" PASS\n";
 }
}
