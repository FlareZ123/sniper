// Independent P3744 exact enumeration: grow vertices; then bottom-up mask DP.
// g++ -O3 -std=c++17 vertex_extension_dp.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;
constexpr unsigned N=8, M=N*(N-1)/2;
constexpr U cap=U(1)<<M;
unsigned edge(unsigned a,unsigned b){if(a>b)std::swap(a,b);assert(a<b);return b*(b-1)/2+a;}
std::vector<U> positions{0};
// Growing v=old number of vertices. For each old C4-free graph, a new
// C4 exists iff two selected neighbors share an old common neighbor.
void extend(unsigned v){
  std::vector<U> next;
  for(U old:positions){
    std::array<unsigned,N> nb{};
    for(unsigned b=1;b<v;b++)for(unsigned a=0;a<b;a++)
      if(old&(U(1)<<edge(a,b))){nb[a]|=1u<<b;nb[b]|=1u<<a;}
    std::array<unsigned,N> bad{};
    for(unsigned a=0;a<v;a++)for(unsigned b=a+1;b<v;b++)if(nb[a]&nb[b])
      {bad[a]|=1u<<b;bad[b]|=1u<<a;}
    for(unsigned s=0;s<(1u<<v);s++){
      bool ok=true;
      for(unsigned a=0;a<v;a++)if((s>>a&1)&&(s&bad[a])){ok=false;break;}
      if(ok)next.push_back(old|(U(s)<<(v*(v-1)/2)));
    }
  }
  positions.swap(next);
  std::cout<<"vertices "<<v+1<<" valid "<<positions.size()<<'\n';
}
int main(){
  for(unsigned v=1;v<N;v++)extend(v);
  std::sort(positions.begin(),positions.end(),std::greater<U>());
  assert(std::adjacent_find(positions.begin(),positions.end())==positions.end());
  assert(positions.back()==0);
  // 255 means invalid or not yet processed; distinguish the two using 254
  // as the unprocessed valid marker. Every extension has larger mask.
  std::vector<uint8_t> value(cap,255);
  for(U s:positions)value[s]=254;
  std::array<uint64_t,M+1> byEdges{},byNimber{},terminalByEdges{};
  uint64_t moves=0;
  std::array<std::array<uint64_t,M+1>,M+1> joint{};
  for(U s:positions){
    U avail=(cap-1)^s;U seen=0;unsigned degree=0;
    while(avail){U e=avail&(-avail);avail^=e;unsigned g=value[s|e];
      if(g==255)continue;
      assert(g<254 && g<=M);
      seen|=U(1)<<g; ++degree;
    }
    unsigned mex=0;while(seen&(U(1)<<mex))++mex;
    value[s]=mex;unsigned k=__builtin_popcount(s);
    byEdges[k]++;byNimber[mex]++;joint[k][mex]++;moves+=degree;
    if(degree==0)terminalByEdges[k]++;
  }
  std::cout<<"initial "<<unsigned(value[0])<<" first "<<unsigned(value[1])<<"\n";
  std::cout<<"total "<<positions.size()<<" moves "<<moves<<"\n";
  for(unsigned k=0;k<=M;k++)if(byEdges[k]){
    std::cout<<"edges "<<k<<" count "<<byEdges[k]<<" terminal "<<terminalByEdges[k]<<" by_nimber";
    for(unsigned g=0;g<=5;g++)std::cout<<' '<<joint[k][g];
    std::cout<<'\n';
  }
  for(unsigned g=0;g<=M;g++)if(byNimber[g])std::cout<<"nimber "<<g<<' '<<byNimber[g]<<'\n';
  assert(value[0]==1 && value[1]==0 && positions.size()==4599908);
  // Every legal nonempty mask has exactly k legal parents, as deleting an edge
  // cannot create a C4. This independently checks the total transition count.
  uint64_t parents=0;for(unsigned k=0;k<=M;k++)parents+=k*byEdges[k];assert(moves==parents);
}
