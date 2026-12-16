#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask = uint32_t;

// Exact endpoint DP, plus the maximum traceable subset size in each mask.
// A cover of h labelled vertices is followed by independent-side vertices
// with nondecreasing nonempty h-bit neighborhood masks.
struct Search {
    int h, r, limit, maxn;
    vector<Mask> adj, endpoint;
    vector<uint8_t> longest, size;
    vector<vector<vector<Mask>>> level;
    uint64_t nodes=0, pruned=0, tests=0;
    bool counterexample=false;
    Search(int cover,int rank): h(cover), r(rank),
        limit(r==2*h+1 ? 2*h : 2*((r+1)/2)), maxn(h+limit),
        adj(maxn), endpoint(1u<<maxn), longest(1u<<maxn),
        size(1u<<maxn), level(maxn+1) {
        for(Mask s=0;s<(1u<<maxn);++s) size[s]=__builtin_popcount(s);
        for(int n=h;n<=maxn;++n) {
            level[n].resize(n+1);
            for(Mask s=0;s<(1u<<n);++s) level[n][size[s]].push_back(s);
        }
    }
    void fill(Mask low,Mask high) {
        for(Mask s=low;s<high;++s) {
            if(!(s&(s-1))) { endpoint[s]=s; longest[s]=1; continue; }
            Mask e=0,q=s; int best=0;
            while(q) {
                Mask b=q&-q; q^=b;
                int i=__builtin_ctz(b); Mask z=s^b;
                if(endpoint[z]&adj[i]) e|=b;
                best=max(best,(int)longest[z]);
            }
            endpoint[s]=e; longest[s]=e ? size[s] : best;
        }
    }
    // Empty families cause no obstruction. At nonempty rank t this tests
    // exact basis exchange via the outside extension set of every (t-1)-set.
    bool good(int n,int t) {
        Mask all=(1u<<n)-1;
        if(t>=n-1 || longest[all]<t) return true;
        ++tests;
        for(Mask u:level[n][t-1]) {
            Mask ext=0,q=all^u;
            while(q) { Mask b=q&-q; q^=b; if(endpoint[u|b]) ext|=b; }
            if(ext && longest[all^ext]>=t) return false;
        }
        return true;
    }
    void witness(int n) {
        cout<<"COUNTEREXAMPLE h="<<h<<" rank="<<r<<" n="<<n<<" edges=";
        for(int i=0;i<n;++i) for(int j=i+1;j<n;++j)
            if(adj[i]>>j&1) cout<<i<<","<<j<<";";
        cout<<"\n";
    }
    void dfs(int n,int lo) {
        if(counterexample) return;
        ++nodes;
        // Badness persists in every induced supergraph. A descendant cannot
        // have two preceding good ranks if either is already bad here.
        if(!good(n,r-2) || !good(n,r-1)) { ++pruned; return; }
        if(!good(n,r)) { counterexample=true; witness(n); return; }
        if(n==maxn) return;
        for(int z=lo;z<(1<<h);++z) {
            adj[n]=z;
            for(int j=0;j<h;++j) if(z>>j&1) adj[j]|=1u<<n;
            // Old masks induce the same graph as the parent. Compute only
            // masks containing the new highest-numbered vertex.
            fill(1u<<n,1u<<(n+1));
            dfs(n+1,z);
            for(int j=0;j<h;++j) adj[j]&=~(1u<<n);
            if(counterexample) return;
        }
    }
    void run(int edges,const vector<pair<int,int>>& pairs) {
        for(int e=0;e<(int)pairs.size();++e) if(edges>>e&1) {
            auto [u,v]=pairs[e]; adj[u]|=1u<<v; adj[v]|=1u<<u;
        }
        fill(1,1u<<h); dfs(h,1);
    }
};

int main(int argc,char**argv) {
    if(argc!=3) { cerr<<"usage: checker h r\n"; return 2; }
    int h=stoi(argv[1]),r=stoi(argv[2]);
    if(h<2 || h>5 || r<5 || r>2*h+1) return 2;
    vector<int> p(h); iota(p.begin(),p.end(),0);
    vector<vector<int>> perms;
    do { perms.push_back(p); } while(next_permutation(p.begin(),p.end()));
    vector<pair<int,int>> pairs; int eid[5][5]={};
    for(int i=0;i<h;++i) for(int j=i+1;j<h;++j) {
        eid[i][j]=eid[j][i]=pairs.size(); pairs.push_back({i,j});
    }
    uint64_t total=0,pruned=0,tests=0; int cores=0;
    for(int E=0;E<(1<<(int)pairs.size());++E) {
        bool canonical=true;
        for(const auto& perm:perms) {
            int F=0;
            for(int e=0;e<(int)pairs.size();++e) if(E>>e&1) {
                auto [u,v]=pairs[e]; F|=1<<eid[perm[u]][perm[v]];
            }
            if(F<E) { canonical=false; break; }
        }
        if(!canonical) continue;
        ++cores;
        Search s(h,r); s.run(E,pairs);
        total+=s.nodes; pruned+=s.pruned; tests+=s.tests;
        cout<<"core="<<E<<" nodes="<<s.nodes<<" pruned="<<s.pruned
            <<" tests="<<s.tests<<" found="<<s.counterexample<<"\n";
        if(s.counterexample) return 1;
    }
    cout<<"TOTAL h="<<h<<" rank="<<r<<" cores="<<cores<<" nodes="<<total
        <<" pruned="<<pruned<<" tests="<<tests<<"\nPASS\n";
}
