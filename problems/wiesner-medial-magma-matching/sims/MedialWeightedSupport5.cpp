// Exact bounded weighted union-closed obstruction (Agent 5, 2026-12-13).
// Build: g++ -O3 -std=c++17 MedialWeightedSupport5.cpp -o check
// Run: ./check        (all 20 cases; any survivor is a failure)
// Only integer necessary conditions are used. See accompanying proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;

struct Check {
    int k, R, N, full;
    array<int, 12> ms{};
    array<uint64_t, 13> nodes{};
    uint64_t leaves=0, survivors=0;
    int pop(int x) const { return __builtin_popcount(static_cast<unsigned>(x)); }
    void dfs(int d, const vector<int>& C) {
        ++nodes[d];
        array<int, 12> f{};
        int excess=0;
        for (int a : C) {
            if (a) excess += pop(a)-3;
            for (int t=0; t<k; ++t) if ((a>>t)&1) ++f[t];
        }
        // Future M_i (i>=d) are distinct from C and contain every t>i.
        for (int t=0; t<k; ++t)
            if (f[t]+max(0,t-d)>R) return;
        for (int i=d; i<k-1; ++i) excess += max(0,k-1-i-3);
        if (excess>k*R-3*(N-1)) return;
        if (int(C.size())+k-d>N) return;
        if (d==k) {
            ++leaves;
            // Subtract one mandatory copy of every C member and allow an
            // additional empty copy if not mandatory. Every remaining
            // nonempty member must avoid saturated coordinates and obey
            // A subset M_i whenever i is absent from A.
            int empty=(!C.empty() && C.front()==0);
            int need=N-int(C.size())-(1-empty);
            if (need<=0) { ++survivors; return; }
            int forbidden=0, cap=0;
            for (int i=0; i<k; ++i) {
                cap += R-f[i];
                if (f[i]==R) forbidden |= 1<<i;
            }
            if (cap<3*need) return;
            vector<int> possible;
            int minsize=k+1;
            for (int a=1; a<=full; ++a) {
                if (pop(a)<3 || (a&forbidden)) continue;
                bool ok=true;
                for (int i=0; i<k; ++i)
                    if (!((a>>i)&1) && (a&~ms[i])) { ok=false; break; }
                if (ok) { possible.push_back(a); minsize=min(minsize,pop(a)); }
            }
            if (possible.empty() || cap<need*minsize) return;
            // Exact subset capacity test: every possible extra support
            // costs at least q incidences in T, with total budget b.
            for (int T=1; T<=full; ++T) {
                int b=0, q=k+1;
                for (int i=0; i<k; ++i) if ((T>>i)&1) b+=R-f[i];
                for (int a:possible) {
                    q=min(q,pop(a&T));
                    if (!q) break;
                }
                if (b<need*q) return;
            }
            ++survivors;
            cerr << "UNEXCLUDED k=" << k << " R=" << R << " N=" << N << " M=";
            for (int i=0; i<k; ++i) cerr << ' ' << ms[i];
            cerr << '\n';
            return;
        }
        // M_d excludes d and contains all later coordinates; earlier
        // coordinates are freely enumerated subject to earlier maxima.
        int later=full^((1<<(d+1))-1);
        for (int prior=0; prior<(1<<d); ++prior) {
            int a=later|prior;
            if (a && pop(a)<3) continue;
            bool ok=true;
            for (int j=0; j<d; ++j)
                if (!((a>>j)&1) && (a&~ms[j])) { ok=false; break; }
            if (!ok) continue;
            vector<int> D=C;
            D.push_back(a);
            for (int b:C) D.push_back(a|b);
            sort(D.begin(),D.end());
            D.erase(unique(D.begin(),D.end()),D.end());
            ms[d]=a;
            dfs(d+1,D);
        }
    }
    Check(int kk,int rr,int nn):k(kk),R(rr),N(nn),full((1<<kk)-1) {}
    bool run() {
        dfs(0,{full});
        cout << "k=" << k << " R=" << R << " N=" << N
             << " leaves=" << leaves << " survivors=" << survivors << " nodes:";
        for (int i=0; i<=k; ++i) cout << ' ' << nodes[i];
        cout << '\n';
        return survivors==0;
    }
};
int main(int argc,char** argv) {
    if (argc==4) {
        int k=atoi(argv[1]), r=atoi(argv[2]), n=atoi(argv[3]);
        assert(1<=k && k<=12 && k<=r && n>=2*r+1 && n<=2*r+2);
        return Check(k,r,n).run()?0:1;
    }
    if (argc!=1) return 2;
    bool ok=true;
    int cases=0;
    for (int r=7; r<=10; ++r)
        for (int k=7; k<=r; ++k)
            for (int n=2*r+1; n<=2*r+2; ++n) {
                ok=Check(k,r,n).run() && ok;
                ++cases;
            }
    cout << (ok?"PASS":"FAIL") << " cases=" << cases << '\n';
    return ok?0:1;
}
