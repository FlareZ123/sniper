// Exhaustive squarefree CRT-support certificate, Agent 100, 2026-12-10.
// g++ -std=c++20 -O3 squarefree_cross_zero100.cpp -o cert && ./cert
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using U = std::uint64_t;
template<int W> struct Census {
  static_assert(W==4 || W==5);
  static constexpr int N=1<<W, ALL=N-1;
  static constexpr U ALL_REACH=(U(1)<<N)-1;
  U sum[N][N]{};
  std::vector<int> masks;
  std::array<U,N> conflicts{};
  U nodes=0, generating=0, gapCases=0, failures=0;
  std::map<int,U> depths;
  Census(){
    // Derive transitions from the literal two-orbit support predicate.
    for(int a=0;a<N;++a)for(int b=0;b<N;++b)for(int c=0;c<N;++c)
      if((c&(a^b))==(a^b) && (c&(a|b))==c) sum[a][b]|=U(1)<<c;
    for(int m=1;m<N;++m)if(std::popcount(U(m))<=W-2)masks.push_back(m);
    for(unsigned i=0;i<masks.size();++i)for(unsigned j=0;j<masks.size();++j)
      if((masks[i]|masks[j])==ALL)conflicts[i]|=U(1)<<j;
  }
  void analyze(U f){
    ++generating;
    U trans[N]{};
    for(U bits=f;bits;bits&=bits-1){int m=masks[std::countr_zero(bits)];
      for(int a=0;a<N;++a)trans[a]|=sum[a][m];}
    std::array<int,N> l; l.fill(-1);l[0]=0;
    U reached=1,front=1;int d=0;
    while(reached!=ALL_REACH){
      U next=0;for(U bits=front;bits;bits&=bits-1)next|=trans[std::countr_zero(bits)];
      next&=~reached;
      if(!next){std::cerr<<"Generation inconsistency\n";std::exit(2);}
      ++d;for(U bits=next;bits;bits&=bits-1)l[std::countr_zero(bits)]=d;
      reached|=next;front=next;
    }
    ++depths[d]; if(d<=3)return;
    if(d>W){std::cerr<<"Unexpected depth\n";std::exit(3);}
    // edge[g][h] records which prime coordinates divide lambda_h-lambda_g.
    U edge[W+1][W+1]{};
    for(int m=0;m<N;++m)for(int i=0;i<W;++i){
      int a=l[m],b=l[m^(1<<i)];if(a>b)std::swap(a,b);
      if(a>=2&&a!=b)edge[a][b]|=U(1)<<i;
    }
    for(int i=0;i<W;++i){
      int a=l[ALL],b=l[ALL^(1<<i)];if(a>b)std::swap(a,b);
      if(a>=2&&a!=b&&std::popcount(edge[a][b])>=3){++gapCases;return;}
    }
    ++failures;std::cerr<<"Unexcluded family code "<<f<<"\n";
  }
  // Every branch adds the least next index in its chosen extension; remove
  // exactly the incompatible later indices. All valid families occur once.
  void dfs(U available,U chosen,int cover){
    ++nodes;if(cover==ALL)analyze(chosen);
    while(available){int i=std::countr_zero(available);U bit=U(1)<<i;available^=bit;
      dfs(available&~conflicts[i],chosen|bit,cover|masks[i]);}
  }
  bool run(){
    dfs((U(1)<<masks.size())-1,0,0);
    std::cout<<"W="<<W<<" masks="<<masks.size()<<" nodes="<<nodes
             <<" generating="<<generating<<" gap_cases="<<gapCases
             <<" failures="<<failures<<"\n";
    for(auto [d,c]:depths)std::cout<<"  depth "<<d<<": "<<c<<"\n";
    return failures==0;
  }
};
int main(){Census<4> a;Census<5> b;return a.run()&&b.run()?0:1;}
