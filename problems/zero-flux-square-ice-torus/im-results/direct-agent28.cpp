// Independent direct prefix-sum transition matrix; full torus trace, no rotations.
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <thread>
#include <vector>
#include <atomic>
#include <array>
#include <algorithm>
using U=__uint128_t;
std::string str(U x){if(!x)return "0";std::string s;while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
int main(int argc,char**argv){unsigned n=argc>1?std::stoi(argv[1]):12,nt=argc>2?std::stoi(argv[2]):4;assert(n>=2&&n<=12&&n%2==0);unsigned m=n/2;
 std::vector<unsigned> masks;for(unsigned i=0;i<(1u<<n);i++)if(unsigned(__builtin_popcount(i))==m)masks.push_back(i);unsigned M=masks.size();
 struct E{unsigned v,s;};std::vector<std::vector<E>> adj(M);
 for(unsigned u=0;u<M;u++)for(unsigned v=0;v<M;v++)for(int s=0;s<2;s++){
  int h=s;bool ok=true;for(unsigned i=0;i<n;i++){h+=int((masks[u]>>i)&1)-int((masks[v]>>i)&1);if(h<0||h>1){ok=false;break;}}
  if(ok){assert(h==s);adj[u].push_back({v,unsigned(s)});}
 }
 size_t edges=0;for(auto const& a:adj)edges+=a.size();std::cout<<"n "<<n<<" masks "<<M<<" transitions "<<edges<<std::endl;
 using Vec=std::array<U,7>;std::atomic<unsigned> next{0};std::vector<U> sums(nt);std::vector<std::thread> threads;
 for(unsigned i=0;i<nt;i++)threads.emplace_back([&,i]{std::vector<Vec> p(M),q(M);U sum=0;for(;;){unsigned start=next.fetch_add(1);if(start>=M)break;std::fill(p.begin(),p.end(),Vec{});p[start][0]=1;
  for(unsigned j=0;j<n;j++){std::fill(q.begin(),q.end(),Vec{});unsigned l=j>m?j-m:0,r=std::min(j,m);for(unsigned u=0;u<M;u++)for(auto [v,s]:adj[u])for(unsigned k=l;k<=r&&k+s<=m;k++)q[v][k+s]+=p[u][k];p.swap(q);}sum+=p[start][m];
 }sums[i]=sum;});for(auto& t:threads)t.join();U total=0;for(auto x:sums)total+=x;std::cout<<"zero_flux "<<str(total)<<"\n";
}
