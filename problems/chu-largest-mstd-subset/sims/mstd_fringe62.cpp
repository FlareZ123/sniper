#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using U=uint32_t;using I=uint64_t;
static int pop(U x){return __builtin_popcount(x);}
static U sums(U a,U b,U mask){U z=0;while(a){int i=__builtin_ctz(a);a&=a-1;z|=b<<i;}return z&mask;}
struct Stat { I tested=0, mstd=0; std::map<std::pair<int,int>,I> hist;};
// Enumerate ordered 2h-fringe hole patterns with <= h holes and a
// missing difference. Choose the least missing difference offset k.
Stat solve(int h){
 int f=2*h-1; U holespace=(1u<<f)-1, full=(1u<<(2*h))-1, low=(1u<<h)-1;
 U small=(1u<<(h-1))-1;int N=1<<f,Ns=1<<(h-1);
 std::vector<uint8_t> pc(N),self(N),cross(Ns*Ns),first(Ns*Ns,h);
 for(U x=0;x<U(N);++x){pc[x]=pop(x);U A=full^(x<<1);self[x]=pop(sums(A,A,full));}
 for(U l=0;l<U(Ns);l++)for(U r=0;r<U(Ns);r++){
  U z=sums(low^(l<<1),low^(r<<1),low);auto id=l*Ns+r;cross[id]=pop(z);if(z!=low)first[id]=__builtin_ctz(low^z);
 }
 Stat st;
 for(U l=0;l<U(N);++l){
  int t=pc[l];if(t>h-1)continue;int budget=h-t;
  U lo=l&small, L=low^(lo<<1);
  for(U possible=lo;possible;possible&=possible-1){
   int k=1+__builtin_ctz(possible);U req=0;
   for(int i=0;i<k;++i)if((L>>i)&1)req|=1u<<(k-i-1);
   int q=pc[req];if(q>budget)continue;
   U avail=holespace^req;
   auto visit=[&](U r){
    auto id=lo*Ns+(r&small);if(first[id]!=k)return;
    st.tested++;
    int E=int(self[l])+int(self[r])-2*int(cross[id])-2*h;
    if(E>0){st.mstd++;st.hist[{t+pc[r],E}]++;}
   };
   auto dfs=[&](auto&& rec,U free,U r,int rem)->void{
    visit(r);if(rem==0)return;
    while(free){U bit=free&-free;free^=bit;rec(rec,free,r|bit,rem-1);}
   };
   dfs(dfs,avail,req,budget-q);
  }
 }
 return st;
}
// Independent direct enumeration: full integer sum/difference cardinalities.
int full_excess(U holes,int n){
 uint64_t A=((uint64_t(1)<<n)-1)^holes,s=0,d=0;
 for(int i=0;i<n;++i)if((A>>i)&1){s|=A<<i;d|=A>>i;}
 return __builtin_popcountll(s)-2*__builtin_popcountll(d)+1;
}
void short_checks(){
 I total=0;
 for(U l=0;l<32;++l)for(U r=0;r<32;++r){
  U a=1|(l<<1),b=1|(r<<1);
  assert(pop(sums(a,a,63))+pop(sums(b,b,63))<=2*pop(sums(a,b,63)));
 }
 for(int n=16;n<=18;n++){
  std::map<int,I> hist;
  for(U h=0;h<(1u<<n);++h)if(pop(h)<=7){int e=full_excess(h,n);if(e>0){assert(pop(h)==7);hist[e]++;}total++;}
  I cnt=0;for(auto [e,c]:hist){cnt+=c;std::cout<<"short n="<<n<<" excess="<<e<<" count="<<c<<"\n";}
  assert(cnt==I(n==16?6:n==17?10:8));
 }
 for(U h=0;h<(1u<<15);++h)if(pop(h)<=5){assert(full_excess(h,15)<=0);total++;}
 for(int n=19;n<=27;n++){
  std::map<U,int> observed;
  auto go=[&](auto&& rec,int i,int rem,U h)->void{
   if(!rem){int e=full_excess(h,n);if(e>0)observed[h]=e;total++;return;}
   for(int j=i;j<=n-rem;j++)rec(rec,j+1,rem-1,h|(1u<<j));
  };
  go(go,0,7,0);
  std::map<U,int> expected;
  for(auto [l,r]:std::array<std::pair<U,U>,2>{{{(1u<<3)|(1u<<4)|(1u<<6),(1u<<1)|(1u<<4)|(1u<<5)|(1u<<6)},{(1u<<3)|(1u<<5)|(1u<<6),(1u<<2)|(1u<<4)|(1u<<5)|(1u<<6)}}}){
   U h=l;for(int j=0;j<=6;j++)if((r>>j)&1)h|=1u<<(n-1-j);
   expected[h]=1;U reflected=0;for(int j=0;j<n;j++)if((h>>j)&1)reflected|=1u<<(n-1-j);
   expected[reflected]=1;
  }
  assert(observed==expected);
 }
 std::cout<<"direct short checks "<<total<<"\n";
}
int main(int argc,char**argv){
 short_checks();int maxh=argc>1?std::stoi(argv[1]):10;assert(maxh>=7&&maxh<=10);
 for(int h=7;h<=maxh;h++){
  auto st=solve(h);std::cout<<"h="<<h<<" candidates="<<st.tested<<" positive="<<st.mstd<<"\n";
  for(auto [q,c]:st.hist)std::cout<<"  q="<<q.first<<" E="<<q.second<<" count="<<c<<"\n";
  std::map<std::pair<int,int>,I> expected={{{7,1},4}};
  if(h>=8){expected[{8,1}]=64+16*(h-8);expected[{8,2}]=2;}
  if(h>=9){expected[{9,1}]=h==9?774:1118;expected[{9,2}]=h==9?40:48;}
  if(h==10){expected[{10,1}]=8394;expected[{10,2}]=552;}
  assert(st.hist==expected);
 }
}
