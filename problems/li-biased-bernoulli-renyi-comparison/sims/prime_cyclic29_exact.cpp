// Exact all-short-multiset certificate for every fair sum in Z/p, p<=29 prime.
// Compile: g++ -std=c++17 -O3 prime_cyclic29_exact.cpp -o prime29 && ./prime29
#include <array>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <utility>
using namespace std;
using u128=unsigned __int128;
int p,limit; unsigned long long nodes=0; bool failed=false;
void dfs(int minw,int depth,const array<unsigned long long,31>& a){
 ++nodes;
 int L=0;unsigned long long peak=0;
 for(int i=0;i<p;i++){if(a[i])L++;peak=max(peak,a[i]);}
 u128 lhs=(u128)L*peak*peak;
 u128 rhs=(u128)1<<(2*depth);
 if(lhs>rhs){
   cerr<<"FAIL p="<<p<<" depth="<<depth
       <<" L="<<L<<" peak="<<peak<<"\n";
   failed=true;return;
 }
 if(depth==limit)return;
 for(int w=minw;w<=(p-1)/2;w++){
   array<unsigned long long,31> b{};
   for(int i=0;i<p;i++) b[i]=a[i]+a[(i+p-w)%p];
   dfs(w,depth+1,b);
   if(failed)return;
 }
}
int main(){
 for(auto [pp,mm]: {pair{5,2},pair{7,3},pair{11,6},pair{13,7},
                    pair{17,10},pair{19,11},pair{23,14},pair{29,17}}){
   p=pp;limit=mm;nodes=0;
   array<unsigned long long,31> a{};a[0]=1;
   dfs(1,0,a);
   cout<<"p="<<p<<" checked="<<nodes
       <<" max-depth="<<limit<<" "<<(failed?"FAIL":"PASS")<<endl;
   if(failed)return 1;
 }
}
