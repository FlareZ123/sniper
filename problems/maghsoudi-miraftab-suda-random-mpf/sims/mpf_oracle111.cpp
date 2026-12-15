// Independent exact integer matrix-product oracle for all pairs with disjoint edge sets.
// A zero diagonal of BC forces this disjointness for simple symmetric factors.
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int n; vector<pair<int,int>> edges;
array<unsigned,8> b{},c{};
vector<uint64_t> counts;
void go(size_t i) {
    if (i==edges.size()) {
        unsigned g=0;
        for (size_t j=0;j<edges.size();++j) {
            auto [x,y]=edges[j];
            int l=__builtin_popcount(b[x]&c[y]),r=__builtin_popcount(b[y]&c[x]);
            if(l>1 || l!=r)return;
            if(l)g|=1u<<j;
        }
        ++counts[g]; return;
    }
    auto [x,y]=edges[i];
    go(i+1);
    b[x]^=1u<<y; b[y]^=1u<<x; go(i+1); b[x]^=1u<<y; b[y]^=1u<<x;
    c[x]^=1u<<y; c[y]^=1u<<x; go(i+1); c[x]^=1u<<y; c[y]^=1u<<x;
}
int main(int argc,char**argv){
    n=argc==2?stoi(argv[1]):6;
    if(n<0||n>6)return 1;
    for(int x=0;x<n;++x)for(int y=x+1;y<n;++y)edges.emplace_back(x,y);
    counts.assign(1u<<edges.size(),0); go(0);
    for(unsigned i=0;i<counts.size();++i) if(counts[i])cout<<i<<' '<<counts[i]<<'\n';
}
