// Independent exact verification of the literal 37-vertex boundary-apex grid.
// g++ -std=c++20 -O3 apex_common13.cpp -o apex_common13 && ./apex_common13
#include <array>
#include <cassert>
#include <bit>
#include <cstdint>
#include <iostream>
#include <algorithm>
using U=std::uint64_t;
constexpr int N=37;
constexpr U ALL=(U(1)<<N)-1;
std::array<U,N> adj{};
constexpr U bit(int i){return U(1)<<i;}
void join(int a,int b){adj[a]|=bit(b);adj[b]|=bit(a);}
U spread(U a){U result=0;while(a){int v=std::countr_zero(a);a&=a-1;result|=adj[v];}return result;}
U ball(int v,int d){U a=bit(v);while(d--) a|=spread(a);return a;}
int largest(U rest){int best=0;while(rest){U seen=0,front=rest&(-rest);while(front){seen|=front;front=spread(front)&rest&~seen;}best=std::max(best,std::popcount(seen));rest&=~seen;}return best;}
std::array<std::uint64_t,7> cases{};
std::array<int,7> mins{N,N,N,N,N,N,N};
void rec(int next,int q,U s){++cases[q];int size=largest(ALL&~s);mins[q]=std::min(mins[q],size);assert(size>(N-q+1)/2);if(q==6)return;for(int u=next;u<N;++u)rec(u+1,q+1,s|bit(u));}
int main(){for(int i=0;i<6;++i)for(int j=0;j<6;++j){int v=i*6+j;if(i<5)join(v,v+6);if(j<5)join(v,v+1);if(i==0||i==5||j==0||j==5)join(v,36);}int e=0;for(auto a:adj)e+=std::popcount(a);assert(e==160);
  assert(ball(36,3)==ALL);for(int u=0;u<N;++u){assert(ball(u,2)!=ALL);for(int v=0;v<N;++v)assert((ball(u,1)|bit(v))!=ALL);}
  assert((ball(36,2)|ball(14,1)|bit(21))==ALL);
  assert(!(ball(36,1)&bit(14)));assert(!((ball(36,2)|ball(14,1))&bit(21)));
  rec(0,0,0);std::uint64_t total=0;for(int k=0;k<=6;++k){total+=cases[k];std::cout<<k<<" "<<cases[k]<<" "<<mins[k]<<"\n";}assert(total==2835200);
  U sep=bit(36);for(int i=0;i<6;++i)sep|=bit(6*i+(i<3?2:3));assert(std::popcount(sep)==7);assert(largest(ALL&~sep)==15);
  std::cout<<"s=7 radius=3 burning=3; "<<total<<" exact deletion sets below s\n";
}
