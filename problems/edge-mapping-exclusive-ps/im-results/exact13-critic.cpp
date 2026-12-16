#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U = uint64_t;
using namespace std;
array<unsigned,28> E{};
array<unsigned,56> T{};
U bad[28][28]{};
uint64_t nodes = 0;

// One disjoint bad-triple mask per source; select any remaining source of
// minimum currently compatible domain size. No requirement of injectivity.
bool search(const array<vector<U>,13>& domains, unsigned left, U used) {
    ++nodes;
    if (!left) return true;
    int chosen = -1;
    unsigned best = 100;
    U cover = 0;
    for (unsigned i=0; i<13; ++i) if ((left>>i)&1U) {
        unsigned n=0;
        for (U v: domains[i]) if (!(v&used)) { ++n; cover |= v; }
        if (!n) return false;
        if (n<best) { best=n; chosen=int(i); }
    }
    if (popcount(cover)<4*popcount(left)) return false;
    for (U v: domains[chosen])
        if (!(v&used) && search(domains,left^(1U<<chosen),used|v)) return true;
    return false;
}

int main() {
    int k=0;
    for (int a=0;a<8;++a) for (int b=a+1;b<8;++b)
        E[k++]=(1U<<a)|(1U<<b);
    assert(k==28);
    k=0;
    for (int a=0;a<8;++a) for (int b=a+1;b<8;++b)
        for (int c=b+1;c<8;++c) T[k++]=(1U<<a)|(1U<<b)|(1U<<c);
    assert(k==56);
    for (int i=0;i<28;++i) for (int j=0;j<28;++j) if (!(E[i]&E[j])) {
        for (int t=0;t<56;++t)
            if ((E[i]&T[t])==E[i] && !(E[j]&T[t])) bad[i][j]|=1ULL<<t;
        assert(popcount(bad[i][j])==4);
    }
    for (int d: {4,5}) {
        uint64_t raw=0,degree=0,candidates=0;
        nodes=0;
        for (unsigned m=0;m<(1U<<21);++m) {
            if (popcount(m)!=13-d) continue;
            ++raw;
            // Vertex 0 has neighbors exactly 1,...,d. The other 21 edges
            // appear in the mask m, lexicographically on vertices 1,...,7.
            unsigned host=(m<<7)|((1U<<d)-1);
            array<int,8> deg{};
            vector<int> h;
            for (int i=0;i<28;++i) if ((host>>i)&1U) {
                h.push_back(i);
                for (int v=0;v<8;++v) deg[v]+=(E[i]>>v)&1U;
            }
            assert(h.size()==13 && deg[0]==d);
            bool ok=true;
            for (int v=1;v<8;++v) if (deg[v]>d) ok=false;
            if (!ok) continue;
            ++degree;
            int empty=0;
            for (auto t:T) {
                bool hit=false;
                for (int i:h) if ((E[i]&t)==E[i]) { hit=true; break; }
                empty+=!hit;
            }
            if (empty>4) continue;
            ++candidates;
            array<vector<U>,13> domains;
            for (int i=0;i<13;++i) for (int j:h)
                if (bad[h[i]][j]) domains[i].push_back(bad[h[i]][j]);
            if (search(domains,(1U<<13)-1,0)) {
                cerr<<"SAT host: "<<host<<'\n';
                return 1;
            }
        }
        cout<<"d="<<d<<" raw="<<raw<<" degree="<<degree
            <<" candidates="<<candidates<<" rejected="<<candidates
            <<" nodes="<<nodes<<'\n';
    }
}
