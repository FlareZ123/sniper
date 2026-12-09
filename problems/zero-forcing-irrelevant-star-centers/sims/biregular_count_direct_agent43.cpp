#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;
std::pair<uint64_t,uint64_t> count(int n,const std::vector<U>& rows){
 std::vector<U> mins;
 uint64_t wt=0;
 for(U s=1;s<(1u<<n);++s){
  bool ok=true;for(U r:rows)if(__builtin_popcount(s&r)==1){ok=false;break;}if(!ok)continue;
  for(U t:mins)if((s&t)==t){ok=false;break;}if(!ok)continue;
  mins.push_back(s);wt+=1ull<<__builtin_popcount(s);
 }
 return {mins.size(),wt};
}
int main(){
 // Each of three logical columns becomes 3 ports + two twin pairs; each of
 // the two equality hubs contributes 3 ternary rows. Original K3,3.
 int n=21;std::vector<U> rows(3);
 for(int c=0;c<3;c++){
  int t=7*c;
  for(int j=0;j<3;j++)rows[j]|=1u<<(t+j);
  for(int h=0;h<2;h++)for(int j=0;j<3;j++)rows.push_back((1u<<(t+j))|(1u<<(t+3+2*h))|(1u<<(t+4+2*h)));
 }
 std::vector<U> tr(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(rows[i]>>j&1)tr[j]|=1u<<i;
 auto [p,pw]=count(n,rows);auto [q,qw]=count(n,tr);
 assert(p==54);assert(q==201);assert(qw==768144);
 std::cout<<"PASS direct 2^21 column and row subset enumerations: col="<<p<<" row="<<q<<" weighted_row="<<qw<<" all_forts="<<p+n+qw<<"\n";
}
