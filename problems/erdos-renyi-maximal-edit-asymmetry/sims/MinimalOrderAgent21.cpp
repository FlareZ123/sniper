// Agent 21, 2026-12-09. Exact small-order extremizer census and order-18
// witness. No external libraries or numerical tolerances. Compile C++17 -O3.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using Mask = uint32_t;
using Count = uint64_t;
int pc(Mask x) { return __builtin_popcount(x); }
bool bit(Mask x, int i) { return (x >> i) & 1u; }
int distance(Mask a, Mask b, int i, int j) {
    return pc((a ^ b) & ~((1u << i) | (1u << j)));
}
bool simple(const vector<Mask>& r) {
    int n = int(r.size());
    for (int i = 0; i < n; ++i) {
        if (bit(r[i], i) || r[i] >= (1u << n)) return false;
        for (int j = 0; j < n; ++j)
            if (bit(r[i], j) != bit(r[j], i)) return false;
    }
    return true;
}
bool automorphism(const vector<Mask>& r) {
    int n = int(r.size());
    vector<int> p(n, -1), degree(n);
    for (int i = 0; i < n; ++i) degree[i] = pc(r[i]);
    function<bool(Mask, int, bool)> rec = [&](Mask used, int k, bool moved) {
        if (k == n) return moved;
        int v = -1;
        vector<int> best;
        for (int i = 0; i < n; ++i) if (p[i] < 0) {
            vector<int> candidates;
            for (int j = 0; j < n; ++j) if (!bit(used,j) && degree[i] == degree[j]) {
                bool ok = true;
                for (int a = 0; a < n; ++a) if (p[a] >= 0)
                    if (bit(r[i],a) != bit(r[j],p[a])) { ok = false; break; }
                if (ok) candidates.push_back(j);
            }
            if (candidates.empty()) return false;
            if (v < 0 || candidates.size() < best.size()) {
                v = i; best = move(candidates);
            }
        }
        for (int j : best) {
            p[v] = j;
            if (rec(used | (1u << j), k+1, moved || v != j)) return true;
            p[v] = -1;
        }
        return false;
    };
    if (!rec(0,0,false)) return false;
    Mask used = 0;
    bool moved = false;
    for (int i = 0; i < n; ++i) {
        assert(p[i] >= 0 && p[i] < n && !bit(used,p[i]));
        used |= 1u << p[i]; moved |= p[i] != i;
        for (int j = 0; j < n; ++j) assert(bit(r[i],j) == bit(r[p[i]],p[j]));
    }
    assert(moved);
    return true;
}
struct Census {
    using Domains = array<vector<Mask>,18>;
    int n, t, d0;
    Mask all;
    vector<Mask> r;
    Count leaves = 0;
    array<Count,19> nodes{};
    explicit Census(int order): n(order), t((n-1)/2), d0(0), all((1u<<n)-1), r(n) {}
    // Sum of distances over pairs of Q. A vertex v contributes a(h-a),
    // where h=|Q minus {v}| and a is the number of its neighbors there.
    bool capacity(Mask Q, Mask todo, const Domains& dom, bool exactDomains) const {
        int s = pc(Q), upper = 0;
        if (s < 2) return true;
        for (int v = 0; v < n; ++v) {
            int h = s - int(bit(Q,v));
            if (!bit(todo,v)) {
                int a = pc(r[v] & Q); upper += a*(h-a);
            } else if (exactDomains) {
                int b = 0;
                for (Mask row : dom[v]) {
                    int a = pc(row & Q); b = max(b,a*(h-a));
                }
                upper += b;
            } else upper += h*h/4;
        }
        return upper >= t*s*(s-1)/2;
    }
    void dfs(Mask todo, const Domains& dom) {
        int k = n - pc(todo);
        ++nodes[k];
        if (!todo) {
            ++leaves; assert(simple(r));
            for (int i=0;i<n;++i) {
                assert(pc(r[i]) >= d0);
                for (int j=i+1;j<n;++j) assert(distance(r[i],r[j],i,j) >= t);
            }
            if (!automorphism(r)) {
                cerr << "ASYMMETRIC LOCAL EXTREMIZER, n=" << n << " rows=";
                for (Mask row:r) cerr << row << ',';
                cerr << '\n'; abort();
            }
            return;
        }
        // Signature classes of vertices outside the processed prefix.
        map<Mask,Mask> grouped;
        for (int v=0;v<n;++v) if (bit(todo,v)) grouped[r[v] & ~todo] |= 1u<<v;
        vector<Mask> groups;
        for (auto item:grouped) groups.push_back(item.second);
        if (!capacity(todo,todo,dom,true)) return;
        for (Mask g:groups) if (!capacity(g,todo,dom,false)) return;
        for (size_t a=0;a<groups.size();++a)
            for (size_t b=a+1;b<groups.size();++b)
                if (!capacity(groups[a]|groups[b],todo,dom,false)) return;
        int v = __builtin_ctz(todo);  // fixed vertex order
        Mask rem = todo ^ (1u<<v), old = r[v];
        for (Mask row:dom[v]) {
            // Modulo permutations within each old signature class, the ones
            // of this new row can occupy the first positions of the class.
            bool canonical = true;
            for (Mask g:groups) {
                g &= rem; Mask a = row & g;
                if (a) {
                    int hi = 31-__builtin_clz(a);
                    if ((g & ((1u<<hi)-1)) & ~a) { canonical=false; break; }
                }
            }
            if (!canonical) continue;
            r[v] = row;
            Domains next;
            bool possible=true;
            for (int u=0;u<n;++u) if (bit(rem,u)) {
                for (Mask b:dom[u])
                    if (bit(b,v)==bit(row,u) && distance(row,b,v,u)>=t)
                        next[u].push_back(b);
                if (next[u].empty()) { possible=false; break; }
            }
            if (!possible) continue;
            for (int u=0;u<n;++u) if (bit(rem,u)) {
                if (bit(row,u)) r[u] |= 1u<<v;
                else r[u] &= ~(1u<<v);
            }
            dfs(rem,next);
        }
        r[v]=old;
        for (int u=0;u<n;++u) if (bit(rem,u)) r[u] &= ~(1u<<v);
    }
    void run() {
        // Complement preserves every pair distance and automorphism. Choose
        // a graph or complement with min degree <= floor((n-1)/2), label a
        // minimum-degree vertex 0, and put its neighbors in positions 1..d0.
        for (d0=0;d0<=t;++d0) {
            fill(r.begin(),r.end(),0);
            r[0]=((1u<<(d0+1))-1)&~1u;
            for (int i=1;i<=d0;++i) r[i]=1;
            Domains dom; Mask todo=all^1u;
            bool possible=true;
            for (int u=1;u<n;++u) {
                Mask free=todo^(1u<<u);
                for (Mask s=free;;s=(s-1)&free) {
                    Mask row=s|r[u];
                    if (pc(row)>=d0 && distance(r[0],row,0,u)>=t) dom[u].push_back(row);
                    if (!s) break;
                }
                if (dom[u].empty()) possible=false;
            }
            if (possible) dfs(todo,dom);
        }
        cout << "n=" << n << " symmetric leaves=" << leaves << " nodes=";
        for (int k=1;k<=n;++k) cout << nodes[k] << ',';
        cout << '\n';
    }
};
// Independently recheck the A22 order-18 witness. Every discrepancy degree
// is even, so Q<=14 forces >=4 isolated vertices. Their ordered image and
// adjacency-signature groups describe all remaining permutations exactly.
void witness18() {
    const vector<Mask> r={171528,99532,20154,121431,62348,221124,260266,177782,119856,
        200893,39335,29805,110585,6352,166268,153051,4970,49889};
    constexpr int n=18, t=8;
    assert(simple(r));
    for(int i=0;i<n;++i) for(int j=i+1;j<n;++j) {
        assert(distance(r[i],r[j],i,j)==t);
        assert((pc(r[i])&1)==(pc(r[j])&1));
    }
    struct Entry { array<int,4> a; array<vector<int>,16> groups; };
    using Key=array<int,17>;
    auto make=[&](array<int,4> a) {
        Entry e; e.a=a; Key key{}; Mask A=0; int k=0;
        for (int i:a) A|=1u<<i;
        for(int i=0;i<4;++i) for(int j=i+1;j<4;++j) key[0]|=int(bit(r[a[i]],a[j]))<<k++;
        for(int v=0;v<n;++v) if(!bit(A,v)) {
            int code=0; for(int i=0;i<4;++i) code|=int(bit(r[a[i]],v))<<i;
            e.groups[code].push_back(v); ++key[code+1];
        }
        return make_pair(key,e);
    };
    map<Key,vector<Entry>> targets;
    Count tuples=0, sources=0, matches=0, leaves=0, nonid=0;
    int minQ=999;
    for(int a=0;a<n;++a)for(int b=0;b<n;++b)if(b!=a)
    for(int c=0;c<n;++c)if(c!=a&&c!=b)
    for(int d=0;d<n;++d)if(d!=a&&d!=b&&d!=c) {
        auto x=make({a,b,c,d}); targets[x.first].push_back(move(x.second)); ++tuples;
    }
    for(int a=0;a<n;++a)for(int b=a+1;b<n;++b)
    for(int c=b+1;c<n;++c)for(int d=c+1;d<n;++d) {
        auto x=make({a,b,c,d}); ++sources;
        for(const auto& y:targets.at(x.first)) {
            ++matches; array<int,n> p{};
            for(int i=0;i<4;++i)p[x.second.a[i]]=y.a[i];
            function<void(int)> rec=[&](int g) {
                if(g==16) {
                    ++leaves; bool moved=false; int q=0;
                    for(int i=0;i<n;++i) {
                        moved|=p[i]!=i;
                        for(int j=i+1;j<n;++j) q+=bit(r[i],j)!=bit(r[p[i]],p[j]);
                    }
                    if(moved) { ++nonid; minQ=min(minQ,q); assert(q>=2*t); }
                    return;
                }
                auto z=y.groups[g];
                assert(z.size()==x.second.groups[g].size());
                do {
                    for(size_t i=0;i<z.size();++i)p[x.second.groups[g][i]]=z[i];
                    rec(g+1);
                } while(next_permutation(z.begin(),z.end()));
            };
            rec(0);
        }
    }
    assert(tuples==73440 && sources==3060 && matches==7650 && leaves==90300 && minQ==16);
    cout << "n=18 witness PASS: tuples=" << tuples << " sources=" << sources << " matches=" << matches
         << " complete maps=" << leaves << " nonidentity=" << nonid << " minimum Q=" << minQ << '\n';
}
int main() {
    const array<Count,15> expected={0,1,1,4,0,2,1,57,0,8,2,591,0,32,6};
    for(int n=3;n<=17;++n) { Census c(n); c.run(); assert(c.leaves==expected[n-3]); }
    witness18();
}
