#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
int pc(U u){return __builtin_popcountll(u);}
int excess(U S){U sum=0,diff=0; for(U v=S;v;v&=v-1){int i=__builtin_ctzll(v);sum|=S<<i;diff|=S>>i;}return pc(sum)-(2*pc(diff)-1);}
U mask(int n,const std::vector<int>& l,const std::vector<int>& r){U S=(1ull<<n)-1;for(int x:l)S&=~(1ull<<x);for(int x:r)S&=~(1ull<<(n-1-x));return S;}
void eachHoles(int n,int k,void(*visit)(int,U)){
 U h=(1ull<<k)-1,lim=1ull<<n;
 if(!k){visit(n,lim-1);return;}
 while(h<lim){visit(n,(lim-1)^h);U lo=h&-h, next=h+lo;h=next|(((h^next)>>2)/lo);}
}
void no_mstd(int n,U S){if(excess(S)>0){std::cerr<<"unexpected MSTD "<<n<<" "<<S<<"\n";std::abort();}}
std::vector<U> good;
void collect(int,U S){if(excess(S)>0)good.push_back(S);}
int main(){
 int shortCount=0;for(U S=0;S<(1ull<<15);S++)if(pc(S)>=10){no_mstd(15,S);shortCount++;}assert(shortCount==4944);
 std::cout<<"short 4944 pass\n";
 for(int n=16;n<=27;n++){
  for(int k=0;k<=6;k++)eachHoles(n,k,no_mstd);
  good.clear();eachHoles(n,7,collect);
  int exp=n==16?6:n==17?10:n==18?8:4;assert((int)good.size()==exp);
  if(n>=19){for(auto S:good){assert(S==mask(n,{1,4,5,6},{3,4,6})||S==mask(n,{3,4,6},{1,4,5,6})||S==mask(n,{2,4,5,6},{3,5,6})||S==mask(n,{3,5,6},{2,4,5,6}));assert(excess(S)==1);}}
  std::cout<<n<<" "<<good.size()<<"\n";
 }
}
