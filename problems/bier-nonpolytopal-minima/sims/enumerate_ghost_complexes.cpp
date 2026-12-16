#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using U=uint64_t;
std::vector<U> ideals(int n){if(n==0)return {0,1}; auto a=ideals(n-1);std::vector<U> b; int shift=1<<(n-1); for(U i:a)for(U j:a)if((j&~i)==0)b.push_back(i|(j<<shift));return b;}
int main(){auto a=ideals(6);std::cerr<<"ideals "<<a.size()<<"\n";std::array<int,6> p{0,1,2,3,4,5};std::vector<std::array<std::array<U,256>,8>> transforms;do{std::array<U,64> q{};for(int s=0;s<64;s++){int t=0;for(int i=0;i<6;i++)if(s>>i&1)t|=1<<p[i];q[s]=U(1)<<t;}std::array<std::array<U,256>,8> tr{};for(int i=0;i<8;i++)for(int x=0;x<256;x++)for(int j=0;j<8;j++)if(x>>j&1)tr[i][x]|=q[8*i+j];transforms.push_back(tr);}while(std::next_permutation(p.begin(),p.end()));std::unordered_set<U> seen;seen.reserve(a.size());int count=0;for(auto k:a){bool ok=(k!=~U(0));for(int i=0;i<6;i++)if(!(k>>(1<<i)&1)){ok=false;break;}if(!ok)continue;if(seen.count(k))continue;U min=k;for(const auto&t:transforms){U v=0;for(int i=0;i<8;i++)v|=t[i][k>>(8*i)&255];min=std::min(min,v);seen.insert(v);}std::cout<<min<<'\n';count++;}std::cerr<<"representatives "<<count<<", labeled "<<seen.size()<<"\n";}
