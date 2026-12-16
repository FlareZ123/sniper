// Exact binary projected-Segre diagnostics for separated rank-three relations.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <set>
#include <array>
#include <algorithm>
using U=uint64_t;
U bit(int r,int a,int b){return U(1)<<(r*a+b);}
U pure(int r,int a,int b){U v=0; for(int i=0;i<r;i++)if(a>>i&1)v|=U(b)<<(r*i);return v;}
void check(int r,const std::vector<int>& u){
  int k=u.size();
  std::vector<U> rel,pivot;
  for(int i=0;i<k;i++){
    int z=r-k+i;
    pivot.push_back(bit(r,0,z));
    rel.push_back(pivot.back()|bit(r,u[i],2*i)|bit(r,r-1,2*i+1));
  }
  auto reduce=[&](U x){for(int i=0;i<k;i++)if(x&pivot[i])x^=rel[i];return x;};
  std::unordered_map<U,std::pair<int,int>> map;
  std::vector<U> points;
  for(int a=1;a<(1<<r);a++)for(int b=1;b<(1<<r);b++){
    U v=reduce(pure(r,a,b)); assert(v && !map.count(v));
    map[v]={a,b}; points.push_back(v);
  }
  std::set<std::array<U,3>> mixed;
  U pairs=0;
  for(size_t i=0;i<points.size();i++)for(size_t j=0;j<i;j++){
    U a=points[i],b=points[j],c=a^b;
    auto fa=map.at(a),fb=map.at(b);
    bool compatible=fa.first==fb.first||fa.second==fb.second;
    if(compatible)assert(map.count(c));
    else if(map.count(c)){
      std::array<U,3> line={a,b,c}; std::sort(line.begin(),line.end()); mixed.insert(line);
    }
    pairs++;
  }
  unsigned rank3=0;
  std::unordered_map<int,int> groups;for(int a:u)groups[a]++;
  for(auto [a,c]:groups)rank3+=(1u<<c)-1;
  assert(mixed.size()==28u*rank3);
  U checks=0;
  for(auto line:mixed)for(U d:points){
    if(std::find(line.begin(),line.end(),d)!=line.end())continue;
    bool all=true;for(U x:line)all&=map.count(d^x)>0;
    assert(!all); checks++;
  }
  std::cout<<"r="<<r<<" k="<<k<<" groups="<<groups.size()<<" points="<<points.size()<<" pairs="<<pairs<<" mixed_lines="<<mixed.size()<<" extensions="<<checks<<" PASS\n";
}
int main(){check(3,{1});check(6,{1,2});check(6,{1,1});check(7,{1,2});}
