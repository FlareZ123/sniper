// g++ -O3 -std=c++17 grid3.cpp -o grid3 && ./grid3
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using V=std::array<int,3>;
using M=uint32_t;
int main(){
  std::vector<V> p;
  for(int x=0;x<3;++x)for(int y=0;y<3;++y)for(int z=0;z<3;++z)p.push_back({x,y,z});
  std::set<V> ds;
  for(int i=0;i<27;++i)for(int j=0;j<i;++j){
    V d; int g=0;
    for(int k=0;k<3;++k){d[k]=p[i][k]-p[j][k];g=std::gcd(g,std::abs(d[k]));}
    for(int &v:d)v/=g;
    for(int v:d)if(v){if(v<0)for(int &w:d)w=-w;break;}
    ds.insert(d);
  }
  assert(ds.size()==49);
  std::vector<std::vector<M>> lines;
  for(V d:ds){
    std::map<V,M> mp;
    for(int i=0;i<27;++i){
      auto q=p[i];
      V key={q[1]*d[2]-q[2]*d[1],q[2]*d[0]-q[0]*d[2],q[0]*d[1]-q[1]*d[0]};
      mp[key]|=M(1)<<i;
    }
    std::vector<M> row;
    for(auto kv:mp)if(__builtin_popcount(kv.second)>=2)row.push_back(kv.second);
    lines.push_back(row);
  }
  uint64_t checked=0,passed=0;
  for(M s=1;s<(M(1)<<27);++s){
    int w=__builtin_popcount(s);
    if(w<4 || (w&1))continue;
    ++checked; bool ok=true;
    for(auto const& row:lines){
      int parity=0;
      for(M m:row){
        int k=__builtin_popcount(s&m);
        parity^=(k>0 && !(k&1));
      }
      if(parity){ok=false;break;}
    }
    if(ok){++passed;std::cout<<"witness "<<s<<" size "<<w<<"\n";}
  }
  std::cout<<"directions "<<ds.size()<<" checked "<<checked<<" passed "<<passed<<"\n";
  assert(checked==((uint64_t(1)<<26)-1-351));
  assert(passed==0);
}
