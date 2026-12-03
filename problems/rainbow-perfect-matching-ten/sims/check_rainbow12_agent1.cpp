// Exact pair census for 12 vertices and ten spanning edge colors.
// Compile: g++ -O3 -march=native -std=c++17 check_rainbow12_agent1.cpp -o check12
// Run: ./check12 (all missing-matching sizes) or ./check12 m (one size).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=__uint128_t;
using U64=uint64_t;
constexpr int N=12, NE=N*(N-1)/2, NV=1<<N, W=163;
struct Hash {
    size_t operator()(Mask x) const {
        return hash<U64>{}((U64)x) ^ (hash<U64>{}((U64)(x>>64))*0x9e3779b97f4a7c15ULL);
    }
};
struct Cover { Mask e; int centers; };
using Bits=array<U64,W>;
struct Events { Bits two, three; int n; };
int eid[N][N], ev[NE];
Mask ebit[NE];
vector<Mask> pms[NV];
Bits pairbit[NE][NE];

int findlow(Mask q) {
    U64 lo=q;
    return lo ? __builtin_ctzll(lo) : 64+__builtin_ctzll((U64)(q>>64));
}
vector<int> edges(Mask q) {
    vector<int> out;
    out.reserve(8);
    while(q) { int i=findlow(q); out.push_back(i); q^=ebit[i]; }
    return out;
}
int pop(Bits const& b) {
    int n=0;
    for(U64 x:b) n+=__builtin_popcountll(x);
    return n;
}
void setup() {
    int k=0;
    for(int i=0;i<N;i++) for(int j=i+1;j<N;j++) {
        eid[i][j]=eid[j][i]=k; ev[k]=(1<<i)|(1<<j); ebit[k]=(Mask)1<<k; k++;
    }
    assert(k==NE);
    // All perfect matchings on each even vertex subset, without duplication.
    pms[0]={0};
    for(int m=1;m<NV;m++) {
        if(__builtin_popcount(m)%2) continue;
        int i=__builtin_ctz(m), r=m^(1<<i);
        for(int t=r;t;t&=t-1) {
            int j=__builtin_ctz(t);
            for(Mask p:pms[r^(1<<j)]) pms[m].push_back(p|ebit[eid[i][j]]);
        }
    }
    assert(pms[NV-1].size()==10395);
    for(int k=0;k<(int)pms[NV-1].size();k++) {
        auto e=edges(pms[NV-1][k]);
        for(int i:e) for(int j:e) if(i<j) pairbit[i][j][k>>6]|=1ULL<<(k&63);
    }
}
Events events(Mask q, Bits const& valid) {
    Events a={}; auto e=edges(q);
    // Two-event and three-event masks for one cover (at least 2 or 3 edges).
    for(int i:e) for(int j:e) if(i<j && !(ev[i]&ev[j])) {
        for(int k=0;k<W;k++) a.two[k]|=pairbit[i][j][k];
        for(int l:e) if(j<l && !(ev[l]&(ev[i]|ev[j])))
            for(int k=0;k<W;k++) a.three[k]|=pairbit[i][j][k]&pairbit[i][l][k];
    }
    for(int k=0;k<W;k++) { a.two[k]&=valid[k]; a.three[k]&=valid[k]; }
    a.n=pop(a.two);
    return a;
}
int weight(Events const& a, Events const& b) {
    int n=0;
    for(int k=0;k<W;k++) {
        U64 x=a.two[k]&b.two[k];
        n+=2*__builtin_popcountll(x)+__builtin_popcountll(x&(a.three[k]|b.three[k]));
    }
    return 9*n-3*(a.n+b.n);
}
// t=number of P3 centers (0,2,4). F is the fixed missing matching.
vector<Cover> generate(int m,int t,Mask F) {
    vector<Cover> out;
    int free=(NV-1)^((1<<(2*m))-1);
    for(int centers=free;;centers=(centers-1)&free) {
        if(__builtin_popcount(centers)==t) {
            function<void(int,int,Mask)> rec=[&](int c,int v,Mask q) {
                if(!c) {
                    for(Mask p:pms[v]) if(!(p&F)) out.push_back({q|p,centers});
                    return;
                }
                int a=__builtin_ctz(c);
                for(int x=v;x;x&=x-1) {
                    int b=__builtin_ctz(x); Mask e1=ebit[eid[a][b]];
                    if(e1&F) continue;
                    for(int y=x&(x-1);y;y&=y-1) {
                        int d=__builtin_ctz(y); Mask e2=ebit[eid[a][d]];
                        if(e2&F) continue;
                        rec(c^(1<<a),v^(1<<b)^(1<<d),q|e1|e2);
                    }
                }
            };
            rec(centers,(NV-1)^centers,0);
        }
        if(!centers) break;
    }
    return out;
}
vector<array<Mask,NE>> generators(int m) {
    vector<array<Mask,NE>> gs;
    auto add=[&](vector<pair<int,int>> swaps) {
        int p[N]; iota(p,p+N,0);
        for(auto [a,b]:swaps) swap(p[a],p[b]);
        array<Mask,NE> g;
        for(int i=0;i<N;i++) for(int j=i+1;j<N;j++) g[eid[i][j]]=ebit[eid[p[i]][p[j]]];
        gs.push_back(g);
    };
    for(int i=0;i<m;i++) add({{2*i,2*i+1}});
    for(int i=0;i+1<m;i++) add({{2*i,2*i+2},{2*i+1,2*i+3}});
    for(int i=2*m;i+1<N;i++) add({{i,i+1}});
    return gs;
}
vector<Cover> reps(vector<Cover> const& cs, vector<array<Mask,NE>> const& gs) {
    unordered_set<Mask,Hash> unseen; unseen.reserve(cs.size());
    for(auto c:cs) assert(unseen.insert(c.e).second);
    vector<Cover> out; vector<Mask> todo;
    for(auto c:cs) {
        if(!unseen.erase(c.e)) continue;
        out.push_back(c); todo.clear(); todo.push_back(c.e);
        for(size_t i=0;i<todo.size();i++) {
            auto ee=edges(todo[i]);
            for(auto const& g:gs) {
                Mask x=0;
                for(int j:ee) x|=g[j];
                if(unseen.erase(x)) todo.push_back(x);
            }
        }
    }
    assert(unseen.empty());
    return out;
}
struct Stat {
    int minv=INT32_MAX;
    long long n=0;
    void add(int x) { minv=min(minv,x); n++; }
};
constexpr int expectedP[7]={10395,9450,8610,7860,7188,6584,6040};
// Order: 00,01,02,11,12,22. Zero means an impossible type pair.
constexpr int expectedL[7][6]={
    {-5412,-6096,-6657,-6537,-6936,-7011},
    {-5052,-5655,-6135,-6114,-6360,-6390},
    {-4740,-5259,-5685,-5628,-5847,-5790},
    {-4440,-4890,-5247,-5208,-5328,0},
    {-4137,-4524,-4818,-4764,0,0},
    {-3849,-4197,0,0,0,0},
    {-3594,0,0,0,0,0}
};
int main(int argc,char**argv) {
    setup(); int m0=argc>1?atoi(argv[1]):0, m1=argc>1?m0:6;
    assert(0<=m0 && m1<=6);
    for(int m=m0;m<=m1;m++) {
        Mask F=0;
        for(int i=0;i<m;i++) F|=ebit[eid[2*i][2*i+1]];
        Bits valid={};
        for(int k=0;k<(int)pms[NV-1].size();k++) if(!(pms[NV-1][k]&F)) valid[k>>6]|=1ULL<<(k&63);
        int P=pop(valid); assert(P==expectedP[m]);
        printf("m=%d P=%d\n",m,P); fflush(stdout);
        auto gs=generators(m);
        vector<Cover> C[3],R[3]; vector<Events> RE[3]; Stat S[3][3];
        for(int t=0;t<3;t++) {
            C[t]=generate(m,2*t,F); R[t]=reps(C[t],gs);
            for(auto r:R[t]) RE[t].push_back(events(r.e,valid));
            printf("type%d covers=%zu reps=%zu\n",t,C[t].size(),R[t].size()); fflush(stdout);
        }
        // Scan all second covers against one representative of each first-cover orbit.
        for(int j=0;j<3;j++) for(auto q:C[j]) {
            bool done=false; Events b;
            for(int i=0;i<=j;i++) {
                if(i+j>6-m) continue;
                for(size_t k=0;k<R[i].size();k++) {
                    auto p=R[i][k];
                    if((p.e&q.e)||(p.centers&q.centers)) continue;
                    if(!done) { b=events(q.e,valid); done=true; }
                    S[i][j].add(weight(b,RE[i][k]));
                }
            }
        }
        int k=0;
        for(int i=0;i<3;i++) for(int j=i;j<3;j++,k++) {
            int L=expectedL[m][k];
            if(!L) { assert(i+j>6-m); continue; }
            assert(S[i][j].n>0 && S[i][j].minv==L);
            printf("pair %d%d min=%d representative pairs=%lld\n",i,j,L,S[i][j].n);
        }
        for(int c=0;c<=3;c++) {
            int b=6-m-2*c, a=10-b-c;
            if(b<0||a<0) continue;
            int v[3]={a,b,c}, lower=27*P;
            for(int i=0;i<3;i++) {
                if(v[i]>=2) { assert(S[i][i].n); lower+=v[i]*(v[i]-1)/2*S[i][i].minv; }
                for(int j=i+1;j<3;j++) if(v[i]&&v[j]) {
                    assert(S[i][j].n); lower+=v[i]*v[j]*S[i][j].minv;
                }
            }
            assert(lower>0);
            printf("case %d %d %d: 27R >= %d\n",a,b,c,lower);
        }
        fflush(stdout);
    }
    puts("PASS: all regimes have a rainbow perfect matching.");
}
