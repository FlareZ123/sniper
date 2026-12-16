// Exact small-component audit of the generator's C++ block-cut bound.
// Include the production translation unit so the tested function is the
// actual block_component_bound implementation, not a second port.
#define main seed_graph33_program_main
#include "seed_graph33.cpp"
#undef main
#include <random>
#include <unordered_map>

static int exact_longest(W comp, int start, int q) {
  std::vector<int> vertices;
  for (int v=0; v<(1<<q); ++v)
    if (comp & (W(1)<<v)) vertices.push_back(v);
  int index[128]; std::fill(index,index+128,-1);
  for (int i=0;i<(int)vertices.size();++i) index[vertices[i]]=i;
  std::vector<unsigned> adj(vertices.size());
  for (int i=0;i<(int)vertices.size();++i)
    for (int k=0;k<q;++k) {
      int j=index[vertices[i]^(1<<k)];
      if(j>=0) adj[i] |= 1u<<j;
    }
  std::unordered_map<uint64_t,int> memo;
  auto go=[&](auto&& self,int u,unsigned seen)->int {
    uint64_t key=(uint64_t(seen)<<5)|unsigned(u);
    auto it=memo.find(key); if(it!=memo.end()) return it->second;
    int best=1;
    unsigned choices=adj[u]&~seen;
    while(choices) {
      int v=__builtin_ctz(choices); choices&=choices-1;
      best=std::max(best,1+self(self,v,seen|(1u<<v)));
    }
    memo.emplace(key,best); return best;
  };
  return go(go,index[start],1u<<index[start]);
}

static W random_connected(std::mt19937& rng,int q,int size) {
  W comp=W(1)<<std::uniform_int_distribution<int>(0,(1<<q)-1)(rng);
  while(pop(comp)<size) {
    std::vector<int> frontier;
    for(int v=0;v<(1<<q);++v) if(comp&(W(1)<<v))
      for(int k=0;k<q;++k) {
        int w=v^(1<<k);
        if(!(comp&(W(1)<<w))) frontier.push_back(w);
      }
    std::sort(frontier.begin(),frontier.end());
    frontier.erase(std::unique(frontier.begin(),frontier.end()),frontier.end());
    int w=frontier[std::uniform_int_distribution<int>(0,(int)frontier.size()-1)(rng)];
    comp|=W(1)<<w;
  }
  return comp;
}

static void check(W comp,int q) {
  for(int j=0;j<q;++j) {
    int start=1<<j;
    if(!(comp&(W(1)<<start))) continue;
    int actual=exact_longest(comp,start,q);
    int upper=block_component_bound(comp,1<<j,q);
    int pair=pair_component_bound(comp,1<<j,q,1000);
    if(upper<actual+1 || pair<actual+1 || pair>upper) {
      std::cerr<<"FAIL q="<<q<<" start="<<start<<" actual+1="<<actual+1
               <<" scalar="<<upper<<" pair="<<pair<<" component="<<uint64_t(comp)<<"\n";
      std::exit(1);
    }
  }
}

int main() {
  std::mt19937 rng(74117); int cases=0;
  for(int q=1;q<=4;++q) {
    check((W(1)<<(1<<q))-1,q); ++cases;
    for(int i=0;i<240;++i) {
      int size=std::uniform_int_distribution<int>(1,std::min(13,1<<q))(rng);
      check(random_connected(rng,q,size),q); ++cases;
    }
  }
  for(int q=4;q<=5;++q)
    for(int i=0;i<100;++i) {
      int size=std::uniform_int_distribution<int>(2,12)(rng);
      check(random_connected(rng,q,size),q); ++cases;
    }
  std::cout<<"PASS: production C++ scalar and pair-specific block bounds dominate exact "
           <<"longest paths on "<<cases<<" connected induced-cube components\n";
}
