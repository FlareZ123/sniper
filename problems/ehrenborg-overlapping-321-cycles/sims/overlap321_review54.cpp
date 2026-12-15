// Independent verification of the overlapping 321 permutation walk counts.
// Build the literal directed multigraph from avoiding permutations via
// insertion of their largest entry; compare with a direct periodic-bit
// tournament enumeration. No use of the author's composition or diagonal DP.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>

using U = uint64_t;
using Perm = std::vector<unsigned>;
using Perms = std::vector<Perm>;

Perms avoiding(unsigned n) {
    if (n==0) return {Perm{}};
    Perms out;
    for (auto const& p: avoiding(n-1)) {
        // A new largest entry can participate in 321 only as its first entry.
        // Thus its following suffix must be increasing.
        for (unsigned j=n; j-- > 0;) {
            Perm q=p;
            q.insert(q.begin()+j,n-1);
            out.push_back(std::move(q));
            if (j>0 && j<n-1 && p[j-1]>p[j]) break;
        }
    }
    return out;
}

U key(const Perm& p, unsigned start, unsigned n) {
    U x=0;
    for (unsigned i=start; i<start+n; ++i) {
        unsigned rank=0;
        for (unsigned j=start; j<start+n; ++j) rank += p[j]<p[i];
        x=(x<<4)|rank;
    }
    return x;
}

// Trace of the adjacency matrix power. Keep each edge individually,
// including parallel edges. Only integer path counts are used.
std::vector<U> graph_trace(unsigned n,unsigned maxd) {
    auto V=avoiding(n), E=avoiding(n+1);
    std::unordered_map<U,unsigned> id;
    for (unsigned j=0;j<V.size();++j) assert(id.emplace(key(V[j],0,n),j).second);
    std::vector<std::vector<unsigned>> adj(V.size());
    for (auto const& p:E) adj[id.at(key(p,0,n))].push_back(id.at(key(p,1,n)));
    std::vector<U> result(maxd+1), cur(V.size()), next(V.size());
    for (unsigned root=0;root<V.size();++root) {
        std::fill(cur.begin(),cur.end(),0);
        cur[root]=1;
        for(unsigned d=1;d<=maxd;++d){
            std::fill(next.begin(),next.end(),0);
            for(unsigned i=0;i<V.size();++i) if(cur[i])
                for(auto j:adj[i]) next[j]+=cur[i];
            cur.swap(next);
            result[d]+=cur[root];
        }
    }
    return result;
}

U binom(unsigned n,unsigned k) {
    if(k>n)return 0;
    k=std::min(k,n-k);
    U x=1;
    for(unsigned j=1;j<=k;++j)x=x*(n-k+j)/j;
    return x;
}

// A completely separate representation: boolean inversions by distance.
// For d-periodic layer bits, rotating the second part by a positions
// expresses I(i+a,i+a+b). A long inversion requires at least one of the
// two shorter inversions; they cannot both be present.
struct Periodic {
    unsigned d, maxn;
    unsigned mask;
    std::vector<unsigned> layer;
    std::vector<U> counts;
    Periodic(unsigned d_,unsigned n_)
      :d(d_),maxn(n_),mask((1u<<d)-1),layer(n_+1),counts(n_+1){}
    unsigned shifted(unsigned m,unsigned a) const {
        a%=d;
        if(!a)return m;
        return ((m>>a)|(m<<(d-a)))&mask;
    }
    void visit(unsigned n) {
        if(n)++counts[n];
        if(n==maxn)return;
        unsigned k=n+1, permit=mask;
        for(unsigned a=1;a<k;++a) {
            unsigned x=layer[a], y=shifted(layer[k-a],a);
            if(x&y)return;
            permit&=x|y;
        }
        // Every allowed submask is a distinct rooted comparison array.
        for(unsigned z=permit;;z=(z-1)&permit){
            layer[k]=z; visit(k);
            if(!z)break;
        }
    }
};

int main() {
    // Sanity-check the independent graph construction and all small traces.
    std::vector<std::vector<U>> G(9);
    for(unsigned n=1;n<=8;++n){
        assert(avoiding(n).size()==binom(2*n,n)/(n+1));
        G[n]=graph_trace(n,10);
    }
    const U diagonal[]={0,2,9,40,173,726,2980,12062,48433,193678,773166};
    unsigned graph_checks=0, increment_checks=0;
    for(unsigned d=1;d<=10;++d){
        Periodic p(d,3*d+1);
        p.visit(0);
        assert(p.counts[d]==diagonal[d]);
        for(unsigned n=1;n<=8 && n<=p.maxn;++n) {
            assert(G[n][d]==p.counts[n]);
            ++graph_checks;
        }
        U inc=(d-1)*binom(2*d-2,d-1);
        for(unsigned n=d+1;n+d<=p.maxn;++n){
            assert(p.counts[n+d]-p.counts[n]==inc);
            ++increment_checks;
        }
        std::cout<<"d="<<d<<" W(d,d)="<<p.counts[d]
                 <<" W(3d+1,d)="<<p.counts[p.maxn]
                 <<" increment="<<inc<<"\n";
    }
    std::cout<<"PASS "<<graph_checks<<" independent graph/bit counts, "
             <<increment_checks<<" stable increments, 10 diagonal counts\n";
}
