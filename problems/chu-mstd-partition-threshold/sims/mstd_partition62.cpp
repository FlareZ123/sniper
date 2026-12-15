#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using U=uint64_t;using V=__uint128_t;
int pc(U x){return __builtin_popcountll(x);}
int pc(V x){return pc(U(x))+pc(U(x>>64));}
int excess(U a){assert(a);V s=0;U d=0;for(U b=a;b;b&=b-1){int i=__builtin_ctzll(b);s|=V(a)<<i;d|=a>>i;}return pc(s)-2*pc(d)+1;}
U mask(std::initializer_list<int> x){U a=0;for(int z:x){assert(z>=0&&z<64&&!(a&(1ull<<z)));a|=1ull<<z;}return a;}
void print(U a){std::cout<<'{';for(U b=a;b;b&=b-1)std::cout<<__builtin_ctzll(b)<<',';std::cout<<'}';}
void check(int n,U a,U b,U c){assert(n<64);U full=(1ull<<n)-1;assert(!(a&b)&&!(a&c)&&!(b&c)&&(a|b|c)==full);assert(excess(a)>0&&excess(b)>0&&excess(c)>0);}
std::vector<U> allsize(int n,int k){
 std::vector<U> v;U count=0;
 auto dfs=[&](auto&& rec,int i,int q,U a)->void{if(!q){count++;if(excess(a)>0)v.push_back(a);return;}for(int j=i;j<=n-q;j++)rec(rec,j+1,q-1,a|(1ull<<j));};
 dfs(dfs,0,k,0);
 U choose=1;for(int i=1;i<=k;i++)choose=choose*(n-i+1)/i;
 assert(count==choose);std::cout<<"n="<<n<<" k="<<k<<" all="<<count<<" MSTD="<<v.size()<<'\n';
 return v;
}
void small(){
 std::vector<std::vector<U>> pool(11);
 for(int k=1;k<=10;k++){pool[k]=allsize(29,k);if(k<8)assert(pool[k].empty());}
 assert(pool[8].size()==32);assert(pool[9].size()==192);assert(pool[10].size()==664);
 for(int n=24;n<=29;n++){
  U full=(1ull<<n)-1, tested=0, found=0;
  for(int i=8;i<=n/3;i++)for(U a:pool[i])if(!(a&~full)){
   for(int j=i;j<=(n-i)/2;j++)for(U b:pool[j])if(!(b&~full)&&!(a&b)&&(i<j||a<b)){
    U c=full^a^b;
    if(j==n-i-j&&b>=c)continue;
    tested++;if(excess(c)>0){found++;if(found<=4){std::cout<<"partition n="<<n<<' ';print(a);print(b);print(c);std::cout<<'\n';}}
   }
  }
  std::cout<<"n="<<n<<" pairs="<<tested<<" partitions="<<found<<'\n';
  if(n==28)assert(found==2);else assert(found==0);
 }
}
void witnesses(){
 U a=mask({0,2,3,4,7,11,12,14});
 U b=mask({13,15,16,17,20,24,25,27});
 check(28,a,b,((1ull<<28)-1)^a^b);
 b|=mask({28,29});for(int n=30;n<=31;n++)check(n,a,b,((1ull<<n)-1)^a^b);
 b=mask({15,16,18,19,20,23,27,28,30,31});check(32,a,b,((1ull<<32)-1)^a^b);b|=1ull<<32;
 for(int n=33;n<=34;n++)check(n,a,b,((1ull<<n)-1)^a^b);
 a=mask({2,4,5,6,9,13,14,16});U br=mask({3,5,6,10,13,14,15,17});
 for(int n=35;n<=63;n++){b=0;for(U x=br;x;x&=x-1)b|=1ull<<(n-1-__builtin_ctzll(x));U c=((1ull<<n)-1)^a^b;check(n,a,b,c);assert(excess(c)==1);}
 auto trunc=[](U x,U y,int k){V z=0;for(U b=x;b;b&=b-1)z|=V(y)<<__builtin_ctzll(b);return U(z)&((1ull<<(k+1))-1);};
 U L=0xffffffffull^a,R=0xffffffffull^br;
 assert(trunc(L,L,31)==(0xffffffffull^(1ull<<5)));
 assert(trunc(R,R,31)==0xffffffffull);
 assert(trunc(L,R,15)==(0xffffull^(1ull<<6)));
 std::cout<<"witnesses 28,30..63 and exact 16-hole tail fringe PASS\n";
}
int main(){small();witnesses();}
