// Exact independent finite replay for the proof and extremal classification.
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <vector>
#include <set>
#include <utility>
#include <functional>
using U=uint64_t;
U full(int n){return (1ULL<<n)-1;}
U bits(std::initializer_list<int> x){U a=0;for(int i:x)a|=1ULL<<i;return a;}
int pc(U a){return __builtin_popcountll(a);}
U rev(U a,int n){U b=0;while(a){int i=__builtin_ctzll(a);a&=a-1;b|=1ULL<<(n-1-i);}return b;}
U sums(U a,U b){U s=0;while(a){int i=__builtin_ctzll(a);a&=a-1;s|=b<<i;}return s;}
int excess(U a,int n){return pc(sums(a,a))-pc(sums(a,rev(a,n)));}
void choose(int n,int k,int lo,U h,const std::function<void(U)>& f){
 if(!k){f(h);return;}for(int i=lo;i<=n-k;++i)choose(n,k-1,i+1,h|(1ULL<<i),f);
}
int main(){
 int short_count=0;for(U a=0;a<=full(15);++a)if(pc(a)>=10){assert(excess(a,15)<=0);++short_count;}
 assert(short_count==4944);
 for(U l=1;l<64;l+=2)for(U r=1;r<64;r+=2)assert(pc(sums(l,l)&63)+pc(sums(r,r)&63)<=2*pc(sums(l,r)&63));
 for(int N=15;N<=17;++N)for(int d=1;d<=6;++d){int q=(N+1)/d,r=(N+1)%d,c=(d-r)*(q/2)+r*((q+1)/2);
  assert(c>6 || (N==15&&(d==5||d==6)) || (N==16&&d==6) || (N==17&&d==6));}
 std::vector<std::pair<int,U>> special={
 {16,bits({5,6,7,8,9,10})},{16,bits({4,5,6,7,8,9})},{16,bits({4,6,7,8,9,11})},
 {16,bits({5,6,7,8,9,10})},{16,bits({6,7,8,9,10,11})},
 {17,bits({5,6,7,8,9,10})},{17,bits({6,7,8,9,10,11})},{18,bits({6,7,8,9,10,11})}};
 for(auto [n,h]:special)assert(excess(full(n)^h,n)<=0);
 U w=bits({0,1,2,4,7,8,12,14,15});assert(pc(sums(w,w))==30&&pc(sums(w,rev(w,16)))==29);
 std::printf("PASS: %d short sets, 1024 fringe pairs, 18 cover checks, 8 exceptional entries, length-16 witness\n",short_count);
 std::set<std::pair<U,U>> want={{bits({3,4,6}),bits({1,4,5,6})},{bits({3,5,6}),bits({2,4,5,6})},
 {bits({1,4,5,6}),bits({3,4,6})},{bits({2,4,5,6}),bits({3,5,6})}};
 long long pairs=0;std::set<std::pair<U,U>> got;
 std::vector<U> v[8];for(U h=0;h<8192;++h)if(pc(h)<=7)v[pc(h)].push_back(h<<1);
 for(int j=0;j<=7;++j)for(U hl:v[j])for(U hr:v[7-j]){
  ++pairs;U l=full(14)^hl,r=full(14)^hr;int e=pc(sums(l,l)&full(14))+pc(sums(r,r)&full(14))-2*pc(sums(l,r)&127)-14;
  if(e>0){assert(e==1);got.insert({hl,hr});}
 }
 assert(pairs==657800&&got==want);std::printf("PASS: %lld exact fringe-hole pairs, four ordered extremal patterns\n",pairs);
 for(int n=16;n<=27;++n){
  std::set<U> actual,expected;long long cnt=0;int max_e=0;
  choose(n,7,0,0,[&](U h){++cnt;int e=excess(full(n)^h,n);if(e>0){actual.insert(h);if(e>max_e)max_e=e;}});
  if(n>=19){for(auto [l,r]:want)expected.insert(l|rev(r,n));assert(actual==expected&&max_e==1);}
  else assert(actual.size()==(n==16?6:n==17?10:8) && max_e==(n==18?2:1));
  std::printf("PASS length %d: %lld seven-hole sets, %zu extremizers, max excess %d\n",n,cnt,actual.size(),max_e);
 }
}
