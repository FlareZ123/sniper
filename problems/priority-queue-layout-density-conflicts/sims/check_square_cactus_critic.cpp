// Exhaustive literal three-arm geometry check for the square-windmill lemma.
// c++ -O3 -std=c++17 check_square_cactus_critic.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
using A3=std::array<int,3>;
struct Edge { int l,r,w; };
static Edge edge(int x,int y,int w){return {std::min(x,y),std::max(x,y),w};}
static bool conflict(Edge e,Edge f){
  return (e.r<f.r && f.l<e.r && f.w<e.w) || (f.r<e.r && e.l<f.r && e.w<f.w);
}
int main(){
  std::array<int,10> pos{0,1,2,3,4,5,6,7,8,9};
  std::array<std::uint64_t,13> cases{};
  std::uint64_t orders=0, tests=0, compatible=0, checked=0;
  do {
    ++orders;
    int r=pos[0]; A3 a,b,c;
    for(int i=0;i<3;i++){a[i]=pos[1+3*i];b[i]=pos[2+3*i];c[i]=pos[3+3*i];}
    A3 pi{0,1,2};
    do {
      ++tests;
      std::array<std::array<Edge,3>,4> fam;
      for(int i=0;i<3;i++){
        fam[0][i]=edge(r,a[i],i);
        fam[1][i]=edge(r,b[i],5-i);
        fam[2][i]=edge(a[i],c[i],6+pi[i]);
        fam[3][i]=edge(b[i],c[i],11-pi[i]);
      }
      bool ok=true;
      for(auto &fs:fam) for(int i=0;i<3;i++) for(int j=i+1;j<3;j++)
        if(conflict(fs[i],fs[j])) ok=false;
      if(!ok) continue;
      ++compatible;
      bool allAB=true,allBA=true;
      for(int i=0;i<3;i++){
        allAB &= r<a[i]&&a[i]<b[i]&&r<c[i];
        allBA &= r<b[i]&&b[i]<a[i]&&r<c[i];
      }
      int cutAB=*std::min_element(b.begin(),b.end()),cutBA=*std::min_element(a.begin(),a.end());
      if(allAB) assert(*std::max_element(a.begin(),a.end())<cutAB);
      if(allBA) assert(*std::max_element(b.begin(),b.end())<cutBA);
      A3 cl{-1,-1,-1};
      for(int i=0;i<3;i++){
        if(c[i]<r && a[i]>r) cl[i]=0;
        else if(c[i]<r && b[i]>r) cl[i]=1;
        else if(c[i]>r && a[i]<r && b[i]<r) cl[i]=2;
        else if(c[i]>r && a[i]<r && b[i]>r) cl[i]=b[i]<c[i]?3:4;
        else if(c[i]>r && b[i]<r && a[i]>r) cl[i]=a[i]<c[i]?5:6;
        else if(allAB) cl[i]=c[i]<cutAB?7:(b[i]<c[i]?8:9);
        else if(allBA) cl[i]=c[i]<cutBA?10:(a[i]<c[i]?11:12);
      }
      if(cl[0]<0 || cl[0]!=cl[1] || cl[1]!=cl[2]) continue;
      ++checked; ++cases[cl[0]];
      switch(cl[0]){
        case 0:case 1:case 7:case 10: assert((pi==A3{0,1,2})); break;
        case 2: assert(false); break;
        case 3:case 4:case 8:case 9: assert((pi!=A3{1,0,2}));break;
        case 5:case 6:case 11:case 12: assert((pi!=A3{0,2,1}));break;
      }
    }while(std::next_permutation(pi.begin(),pi.end()));
  }while(std::next_permutation(pos.begin(),pos.end()));
  assert(orders==3628800 && tests==21772800);
  std::cout<<"PASS orders="<<orders<<" rank-permutation tests="<<tests
           <<" family-compatible="<<compatible<<" uniform bad triples="<<checked<<"\n";
  for(int i=0;i<13;i++) std::cout<<i<<":"<<cases[i]<<(i==12?'\n':' ');
}
