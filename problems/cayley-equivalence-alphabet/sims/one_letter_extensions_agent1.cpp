#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using U=uint64_t;
// Base-16 encodings are injective at any fixed length <= 9.
U pack(const std::vector<int>& w){U r=0;for(int x:w)r=(r<<4)|x;return r;}
std::vector<int> unpack(U x,int n){std::vector<int>w(n);for(int j=n-1;j>=0;--j){w[j]=x&15;x>>=4;}return w;}
template<class F> void enumerate(int n,int k,F f){
  std::vector<int>w(n);
  auto go=[&](auto&&self,int i,unsigned mask)->void{
    if(i==n){if(mask==((1u<<k)-1))f(w);return;}
    if(__builtin_popcount(mask)+n-i<k)return;
    for(int a=1;a<=k;++a){w[i]=a;self(self,i+1,mask|(1u<<(a-1)));}
  };go(go,0,0);
}
int main(){
 for(int n=1;n<=7;++n){
  std::map<U,std::array<U,2>> actual;
  U hosts=0, pats=0;
  for(int h=1;h<=n+1;++h)enumerate(n+1,h,[&](const auto&w){
   ++hosts;std::array<int,10> freq{};for(int a:w)++freq[a];
   std::map<U,int> seen;
   for(int i=0;i<=n;++i){
    bool singleton=freq[w[i]]==1;U p=0;
    for(int j=0;j<=n;++j)if(i!=j)p=(p<<4)|(w[j]-(singleton&&w[j]>w[i]));
    int kind=singleton?1:0;
    if(auto it=seen.find(p);it!=seen.end()){assert(it->second==kind);}
    else{seen[p]=kind;++actual[p][kind];}
   }
  });
  for(int k=1;k<=n;++k)enumerate(n,k,[&](const auto&p){
    ++pats;std::array<int,10> freq{};for(int a:p)++freq[a];int s=0;for(int a=1;a<=k;++a)s+=freq[a]==1;
    auto got=actual.at(pack(p));assert(got[0]==U(k*(n+1)-n));assert(got[1]==U((k+1)*(n+1)-2*s));
    U total=got[0]+got[1];assert(total==U(2*((n+1)*k-s)+1));assert((total-1+2*n+1)/(2*(n+1))==U(k));
  });
  assert(actual.size()==pats);std::cout<<n<<" patterns="<<pats<<" hosts="<<hosts<<" PASS\n";
 }
}
