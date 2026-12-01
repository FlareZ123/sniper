// Dependency-free exhaustive certificate, Agent 9, 2026-12-01.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
int edge(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
struct Tri{int v;Mask e;};
vector<pair<Mask,Mask>> disjoint_triangle_masks(int n){
 vector<Tri> ts;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)ts.push_back({(1<<a)|(1<<b)|(1<<c),(1u<<edge(a,b))|(1u<<edge(a,c))|(1u<<edge(b,c))});
 vector<pair<Mask,Mask>> ds;for(size_t i=0;i<ts.size();i++)for(size_t j=i+1;j<ts.size();j++)if(!(ts[i].v&ts[j].v))ds.emplace_back(ts[i].e,ts[j].e);return ds;
}
bool avoids(Mask m,const vector<pair<Mask,Mask>>& ds){for(auto [a,b]:ds)if(__builtin_popcount(m&a)==__builtin_popcount(m&b))return false;return true;}
int main(){auto ds7=disjoint_triangle_masks(7),ds8=disjoint_triangle_masks(8);array<int,4> good{};int extensions=0;vector<int> R={1,1,1,3,3,3,6},C={0,3,3,3,5,5,5};
 for(int d=0;d<=3;d++){
  Mask star=0;for(int j=1;j<=d;j++)star|=1u<<edge(0,j);
  for(Mask z=0;z<(1u<<15);z++){
   Mask m=star;int bit=0;for(int j=2;j<7;j++)for(int i=1;i<j;i++)if(z&(1u<<bit++))m|=1u<<edge(i,j);
   if(!avoids(m,ds7))continue;good[d]++;
   vector<int> deg(7);for(int i=0;i<7;i++)for(int j=i+1;j<7;j++)if(m&(1u<<edge(i,j))){deg[i]++;deg[j]++;}sort(deg.begin(),deg.end());assert(deg==R||deg==C);
   for(Mask w=0;w<128;w++){Mask mm=m|(w<<21);if(avoids(mm,ds8))extensions++;}
  }
 }
 for(int d=0;d<=3;d++)cout<<"degree "<<d<<": "<<good[d]<<" surviving normalized colorings\n";
 cout<<"surviving K8 extensions: "<<extensions<<"\n";assert(extensions==0);
}
