// Exhaustive certificate for every labelled 4-connected graph on eight vertices.
// g++ -O3 -std=c++17 -Wall -Wextra check_balanced_cut_order8_critic.cpp -o check8 && ./check8
// Unit pivots give a lower rank over EVERY field; the analytic cut bound gives
// the upper rank. No modular-rank inference or graph-isomorphism library.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
constexpr unsigned ALL = 255;
constexpr int N = 8, K = 4, D = 14;
struct Match { uint32_t mask; array<int,D> v; };
vector<Match> matches;
vector<unsigned> cuts, del, coords;
int edgeid[N][N], deg[N] = {};
unsigned comp[N] = {};
uint64_t total = 0, conn = 0, counts[D+1] = {}, failed = 0;
uint64_t skips = 0, ccounts[5] = {}, recovered = 0;
int low(unsigned x) { assert(x); return __builtin_ctz(x); }
int pc(unsigned x) { return __builtin_popcount(x); }

void gen(unsigned rem, uint32_t mask, array<pair<int,int>,K>& e, int d) {
    if (!rem) {
        assert(d == K);
        Match m{mask,{}};
        for (int s=0; s<D; ++s) {
            int c=1;
            for (auto [a,b]:e) {
                bool x=(coords[s]>>a)&1, y=(coords[s]>>b)&1;
                if (x==y) { c=0; break; }
                if (y) c=-c;
            }
            m.v[s]=c;
        }
        matches.push_back(m);
        return;
    }
    assert(d<K);
    int i=low(rem); rem^=1u<<i;
    for (unsigned r=rem; r; r&=r-1) {
        int j=low(r); e[d]={i,j};
        gen(rem^(1u<<j),mask|(1u<<edgeid[i][j]),e,d+1);
    }
}
unsigned reach(const unsigned *adj,unsigned rem,unsigned start) {
    unsigned seen=start,todo=start;
    while (todo) {
        int i=low(todo); todo&=todo-1;
        unsigned a=adj[i]&rem&~seen; seen|=a; todo|=a;
    }
    return seen;
}
int maxcross(const unsigned *adj) {
    int best=0;
    for (unsigned A:cuts) {
        unsigned B=ALL^A,cadj[N];
        for (int i=0;i<N;++i) cadj[i]=adj[i]&((A>>i&1)?B:A);
        unsigned rem=ALL; int c=0;
        while (rem) { rem^=reach(cadj,rem,rem&-rem); ++c; }
        best=max(best,c);
    }
    return best;
}
int unitrank(uint32_t missing,bool rev=false) {
    array<array<int,D>,D> basis{}; unsigned seen=0;
    for (size_t t=0;t<matches.size();++t) {
        auto const&m=matches[rev?matches.size()-1-t:t];
        if (m.mask&missing) continue;
        auto v=m.v;
        for (int i=0;i<D;++i) {
            int p=v[i]; if (!p) continue;
            if (!(seen>>i&1)) {
                if (p==1||p==-1) {
                    for (int j=i;j<D;++j) basis[i][j]=p*v[j];
                    seen|=1u<<i;
                    if (pc(seen)==D) return D;
                } else ++skips;
                break; // A nonunit is NOT a certificate. Try reverse order later.
            }
            for (int j=i;j<D;++j) {
                // Every stored entry is bounded by 10^6; products fit int64_t.
                int64_t next=int64_t(v[j])-int64_t(p)*basis[i][j];
                if (next < -1000000 || next > 1000000) abort();
                v[j]=int(next);
            }
        }
    }
    return pc(seen);
}
void check(uint32_t missing) {
    ++total; unsigned adj[N];
    for (int i=0;i<N;++i) adj[i]=ALL^comp[i]^(1u<<i);
    for (unsigned m:del) {
        unsigned rem=ALL^m;
        if (reach(adj,rem,rem&-rem)!=rem) return;
    }
    ++conn;
    int r=unitrank(missing);
    if (r!=D) {
        int s=unitrank(missing,true);
        if (s==D) ++recovered;
        r=max(r,s);
    }
    ++counts[r];
    if (r==D) return; // the proven obstruction implies maxcross <= 2
    int c=maxcross(adj);
    if (c<1 || c>4) abort(); // Hall for a 4-connected graph
    ++ccounts[c];
    int lower=(c-1)*(c-2)/2;
    if (c<3||r!=D-lower) {
        if (failed<10) printf("FAIL mask %u rank %d maxc %d\n",missing,r,c);
        ++failed;
    }
}
// All 28 edges of the complement are considered in lexicographic order;
// only branches that would exceed degree three are pruned.
void rec(int i,int j,uint32_t missing) {
    if (i==N) { check(missing); return; }
    if (j==N) { rec(i+1,i+2,missing); return; }
    rec(i,j+1,missing);
    if (deg[i]<3&&deg[j]<3) {
        ++deg[i]; ++deg[j]; comp[i]|=1u<<j; comp[j]|=1u<<i;
        rec(i,j+1,missing|(1u<<edgeid[i][j]));
        comp[i]^=1u<<j; comp[j]^=1u<<i; --deg[i]; --deg[j];
    }
}
int main() {
    int id=0;
    for (int i=0;i<N;++i) for (int j=i+1;j<N;++j) edgeid[i][j]=edgeid[j][i]=id++;
    for (unsigned m=0;m<=ALL;++m) {
        int pop=pc(m); if (pop==3) del.push_back(m);
        if (pop!=K) continue;
        if (m&1) cuts.push_back(m);
        int bal=0; bool ok=true;
        for (int i=0;i<N;++i) { bal+=(m>>i&1)?1:-1; if (bal<0) ok=false; }
        if (ok) coords.push_back(m);
    }
    assert(coords.size()==D&&cuts.size()==35&&del.size()==56);
    // Lexicographic order of left-endpoint sets (coordinate choice does not affect validity).
    sort(coords.begin(),coords.end(),[](unsigned a,unsigned b){return a!=b&&(a&(1u<<low(a^b)))!=0;});
    array<pair<int,int>,K> e;
    gen(ALL,0,e,0); assert(matches.size()==105);
    rec(0,1,0);
    printf("total=%llu connected=%llu failures=%llu nonunit_skips=%llu reverse_recovered=%llu\n",
        (unsigned long long)total,(unsigned long long)conn,(unsigned long long)failed,
        (unsigned long long)skips,(unsigned long long)recovered);
    for (int r=0;r<=D;++r) if (counts[r]) printf("rank %d: %llu\n",r,(unsigned long long)counts[r]);
    for (int c=0;c<=4;++c) if (ccounts[c]) printf("max cross components %d (deficient): %llu\n",c,(unsigned long long)ccounts[c]);
    return failed?1:0;
}
