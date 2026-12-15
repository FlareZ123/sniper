// Independent 8-vertex fixed-edge clique upper-bound checker.
// Direct position comparisons, no ordered-pair mask implementation.
#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using Edge = std::array<int,4>;
using Mask = std::bitset<752>;

bool conflict(const Edge& a, const Edge& b) {
    auto sa=a, sb=b;
    std::sort(sa.begin(),sa.end()); std::sort(sb.begin(),sb.end());
    if(sa==sb) return false;
    std::array<int,8> pos; pos.fill(-1);
    for(int i=0;i<4;i++) pos[b[i]]=i;
    for(int i=0;i<4;i++) for(int j=i+1;j<4;j++)
        if(pos[a[i]]>=0 && pos[a[j]]>=0 && pos[a[i]]>pos[a[j]]) return true;
    return false;
}
std::array<Mask,752> adj;
uint64_t nodes=0;

// Return true iff the induced graph contains a clique of size need.
// The color classes are independent sets; the prefix with color c uses at
// most c colors. On including a vertex, only remaining neighbors may follow.
bool exists(Mask p, int need) {
    ++nodes;
    if(need==0) return true;
    if(p.count()<static_cast<size_t>(need)) return false;
    std::vector<std::pair<int,int>> order;
    Mask uncolored=p;
    for(int color=1;uncolored.any();++color) {
        Mask available=uncolored;
        for(int v=0;v<752;++v) if(available[v]) {
            order.emplace_back(v,color);
            uncolored.reset(v); available.reset(v); available&=~adj[v];
        }
    }
    for(auto it=order.rbegin();it!=order.rend();++it) {
        auto [v,color]=*it;
        if(color<need) return false;
        if(exists(p&adj[v],need-1)) return true;
        p.reset(v);
    }
    return false;
}
int main() {
    const Edge fixed{0,1,2,3};
    std::vector<Edge> e;
    int enumerated=0;
    for(int a=0;a<8;++a)for(int b=0;b<8;++b)for(int c=0;c<8;++c)for(int d=0;d<8;++d) {
        if(a==b||a==c||a==d||b==c||b==d||c==d) continue;
        ++enumerated;
        Edge x{a,b,c,d}; if(conflict(fixed,x)) e.push_back(x);
    }
    if(enumerated!=1680 || e.size()!=752) throw std::runtime_error("unexpected domain size");
    // Degree order changes both search partition and traversal from author checker.
    std::vector<int> deg(e.size());
    for(size_t i=0;i<e.size();++i) for(size_t j=0;j<e.size();++j) deg[i]+=conflict(e[i],e[j]);
    std::vector<int> perm(e.size()); std::iota(perm.begin(),perm.end(),0);
    std::stable_sort(perm.begin(),perm.end(),[&](int a,int b){return deg[a]>deg[b];});
    std::vector<Edge> ordered; for(int i:perm) ordered.push_back(e[i]);
    uint64_t edges=0;
    for(int i=0;i<752;++i) for(int j=i+1;j<752;++j) {
        bool x=conflict(ordered[i],ordered[j]);
        if(x!=conflict(ordered[j],ordered[i])) throw std::runtime_error("asymmetric graph");
        if(x){adj[i].set(j);adj[j].set(i);++edges;}
    }
    Mask all; all.set();
    bool clique12=exists(all,12);
    std::cout<<"ordered_edges="<<enumerated<<" vertices="<<e.size()<<" adjacency_edges="<<edges<<" target=12 exists="<<clique12<<" nodes="<<nodes<<'\n';
    if(clique12) return 1;
    nodes=0;
    bool clique11=exists(all,11);
    std::cout<<"target=11 exists="<<clique11<<" nodes="<<nodes<<'\n';
    return clique11?0:1;
}
