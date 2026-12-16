// Exact gain-cycle exclusion for bounded primitive coordinates in the Mauve
// modular-product recurrence. See ../im-results/lazy-congruence-agent27.md.
// g++ -O3 -std=c++17 -Wall -Wextra heart_lazy27.cpp -o heart_lazy27
// ./heart_lazy27 18                 # all nonempty gain-prime supports
// ./heart_lazy27 18 1               # diagnostic: support {2} only
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using U = uint64_t;
using I = __int128_t;
using UI = __uint128_t;
constexpr uint32_t INVALID = UINT32_MAX;

// The table stores the complete injectively encoded state, never just a hash.
static U splitmix(U x) {
    x += 0x9e3779b97f4a7c15ULL;
    x = (x ^ (x >> 30)) * 0xbf58476d1ce4e5b9ULL;
    x = (x ^ (x >> 27)) * 0x94d049bb133111ebULL;
    return x ^ (x >> 31);
}
struct Seen {
    vector<U> v;
    size_t n = 0;
    Seen() : v(1 << 20, 0) {}
    void rehash() {
        vector<U> w(v.size() * 2, 0);
        for (U x : v) if (x) {
            size_t i = splitmix(x) & (w.size() - 1);
            while (w[i]) i = (i+1) & (w.size()-1);
            w[i] = x;
        }
        v.swap(w);
    }
    bool insert(U x) {
        assert(x != 0);
        if (n*10 >= v.size()*8) rehash();
        size_t i = splitmix(x) & (v.size()-1);
        while (v[i] && v[i] != x) i = (i+1) & (v.size()-1);
        if (v[i]) return false;
        v[i] = x; ++n; return true;
    }
};
struct State { U r; uint32_t k, pair; }; // residue, divisor index, pair index
struct Pair { int a,b,s; };
struct Frame { State x; U key; int next_t, stride; U prefix; };
struct Merge { uint32_t k; int h,m,iv; };

struct Search {
    int M;
    U L=1;
    vector<Pair> P;
    vector<int> pid, primes;
    vector<U> K, off, prime_part;
    unordered_map<U,uint32_t> kid;
    vector<Merge> merges;
    vector<uint32_t> gaink;
    vector<int> allowed, comp, useful;
    vector<Frame> stackv;
    Seen seen;
    U visited=0, edges=0, exits=0, cycles=0, maxdepth=0, roots=0;
    bool found=false;

    static int inverse(int a,int m) {
        if (m==1) return 0;
        int b=m,x=1,y=0;
        while (b) { int q=a/b,t=a-q*b; a=b; b=t; t=x-q*y; x=y; y=t; }
        if (a!=1) throw runtime_error("CRT inverse does not exist");
        return (x%m+m)%m;
    }
    static U mulmod(U a,U b,U m) { return (UI)a*b%m; }
    static U lcm_checked(U a,U b) {
        UI z=(UI)(a/gcd(a,b))*b;
        if(z>numeric_limits<U>::max()) throw runtime_error("LCM exceeds 64-bit");
        return z;
    }
    U key(State x) const {
        assert(x.r<K[x.k] && x.pair<P.size());
        return (off[x.k]+x.r)*P.size()+x.pair+1;
    }
    int nSum() const { return 2*M+1; }
    int nGain() const { return M+1; }
    int pair_id(int a,int b) const { return pid[a*(M+1)+b]; }

    explicit Search(int m):M(m) {
        if (M<1 || M>21) throw runtime_error("M must lie in [1,21]");
        for(int s=2;s<=2*M;s++) L=lcm_checked(L,s);
        pid.assign((M+1)*(M+1),-1);
        for(int a=1;a<=M;a++) for(int b=1;b<=M;b++) if(gcd(a,b)==1) {
            pid[a*(M+1)+b]=P.size(); P.push_back({a,b,a+b});
        }
        K={1}; U tmp=L;
        for(int p=2;p<=2*M;p++) {
            bool prime=true;
            for(int q=2;q*q<=p;q++) if(p%q==0) prime=false;
            if(!prime) continue;
            U power=1; size_t n=K.size();
            while(tmp%p==0) {
                tmp/=p; power*=p;
                for(size_t i=0;i<n;i++) K.push_back(K[i]*power);
            }
            if(p<=M) { primes.push_back(p); prime_part.push_back(power); }
        }
        if(tmp!=1) throw runtime_error("incomplete factorization");
        sort(K.begin(),K.end()); U sum=0;
        for(size_t i=0;i<K.size();i++) {
            kid[K[i]]=i; off.push_back(sum);
            if((UI)sum+K[i]>numeric_limits<U>::max()) throw runtime_error("sum divisors overflow");
            sum+=K[i];
        }
        if((UI)sum*P.size()>=numeric_limits<U>::max()) throw runtime_error("packed key overflow");
        merges.resize(K.size()*nSum()); gaink.resize(K.size()*nGain());
        for(size_t i=0;i<K.size();i++) {
            for(int s=2;s<=2*M;s++) {
                int h=gcd(K[i],(U)s), m=s/h;
                U k=K[i]*m;
                merges[i*nSum()+s]={kid.at(k),h,m,inverse((K[i]/h)%m,m)};
            }
            for(int g=1;g<=M;g++)
                gaink[i*nGain()+g]=kid.at(K[i]*gcd((U)g,L/K[i]));
        }
        stackv.reserve(10000);
    }

    // CRT refinement by t=d mod s, then exact image under multiplying by g.
    State next(const State& x,int t,int& g) const {
        const auto p=P[x.pair];
        int r=(U)t*p.a%p.s*p.b%p.s;
        if(r==0) return {0,0,INVALID};
        g=gcd(p.b,r);
        if(!allowed[g]) return {0,0,INVALID};
        int a=p.b/g,b=r/g;
        if(a>M || b>M) return {0,0,INVALID};
        const auto& z=merges[x.k*nSum()+p.s];
        U rr=x.r;
        if(z.m>1) {
            assert(((I)t-x.r)%z.h==0);
            I u=((I)t-x.r)/z.h%z.m;
            if(u<0) u+=z.m;
            rr+=K[x.k]*(U)((u*z.iv)%z.m);
        }
        uint32_t kg=gaink[z.k*nGain()+g];
        U rg=mulmod(rr,g,K[kg]);
        int j=pair_id(a,b);
        if(j<0) throw runtime_error("nonprimitive output");
        if(comp[x.pair]!=comp[j]) return {0,0,INVALID};
        assert(kg>=x.k);
        return {rg,kg,(uint32_t)j};
    }
    void push(const State& x,U k,U prefix) {
        auto p=P[x.pair];
        int h=merges[x.k*nSum()+p.s].h;
        stackv.push_back({x,k,(int)(x.r%h),h,prefix});
        visited++; maxdepth=max(maxdepth,(U)stackv.size());
    }
    void traverse(State start) {
        U k=key(start);
        if(!seen.insert(k)) return;
        push(start,k,0);
        while(!stackv.empty()) {
            auto& f=stackv.back(); const auto p=P[f.x.pair];
            if(f.next_t>=p.s) { stackv.pop_back(); continue; }
            int t=f.next_t; f.next_t+=f.stride;
            int g=1; State y=next(f.x,t,g); edges++;
            if(y.pair==INVALID) { exits++; continue; }
            U prefix=f.prefix+(g>1), ky=key(y);
            if(seen.insert(ky)) { push(y,ky,prefix); continue; }
            // Every directed cycle has constant K. At constant K each node
            // on a cycle has only one compatible t (its sum divides K).
            if(y.k==f.x.k) {
                auto it=find_if(stackv.begin(),stackv.end(),[&](const Frame& z){return z.key==ky;});
                if(it!=stackv.end()) {
                    cycles++;
                    if(prefix>it->prefix) {
                        cout<<"EXPANDING M="<<M<<" L="<<L<<" length="<<(stackv.end()-it)<<'\n';
                        for(auto jt=it;jt!=stackv.end();jt++) {
                            auto q=P[jt->x.pair];
                            cout<<q.a<<' '<<q.b<<' '<<K[jt->x.k]<<' '<<jt->x.r<<' '<<jt->next_t-jt->stride<<'\n';
                        }
                        found=true; return;
                    }
                }
            }
        }
    }

    // A coarse normalized-pair graph contains every saturated-scale cycle.
    // Retain SCCs containing an edge with a gain divisible by the largest
    // prime in the chosen support. Other gain primes need not occur in this
    // coarse SCC: this deliberately conservative pruning is sufficient.
    bool prepare_support(uint32_t mask,U k,int p) {
        allowed.assign(M+1,0);
        for(int g=1;g<=M;g++) {
            int x=g;
            for(size_t i=0;i<primes.size();i++) if(mask>>i&1)
                while(x%primes[i]==0) x/=primes[i];
            allowed[g]=x==1;
        }
        vector<vector<int>> adj(P.size()),rev(P.size());
        vector<pair<int,int>> pedges;
        for(size_t i=0;i<P.size();i++) {
            auto q=P[i]; int h=gcd(k,(U)q.s);
            for(int r=h;r<q.s;r+=h) {
                int g=gcd(q.b,r);
                if(!allowed[g] || r/g>M) continue;
                int j=pair_id(q.b/g,r/g);
                if(j<0) throw runtime_error("coarse nonprimitive output");
                adj[i].push_back(j); rev[j].push_back(i);
                if(g%p==0) pedges.push_back({(int)i,j});
            }
        }
        vector<int> order,mark(P.size(),0);
        function<void(int)> f=[&](int i) {
            mark[i]=1; for(int j:adj[i]) if(!mark[j]) f(j); order.push_back(i);
        };
        for(size_t i=0;i<P.size();i++) if(!mark[i]) f(i);
        comp.assign(P.size(),-1); int nc=0;
        function<void(int)> f2=[&](int i) {
            comp[i]=nc; for(int j:rev[i]) if(comp[j]<0) f2(j);
        };
        for(auto it=order.rbegin();it!=order.rend();it++) if(comp[*it]<0) {f2(*it);nc++;}
        useful.assign(nc,0);
        for(auto [i,j]:pedges) if(comp[i]==comp[j]) useful[comp[i]]=1;
        return any_of(useful.begin(),useful.end(),[](int x){return x!=0;});
    }

    int run(uint32_t only) {
        U totalstates=0,totaledges=0,totalroots=0,totalcycles=0,totalexits=0;
        int runs=0;
        uint32_t end=1u<<primes.size();
        if(only>=end) throw runtime_error("invalid gain-support mask");
        for(uint32_t mask=1;mask<end;mask++) {
            if(only && mask!=only) continue;
            U k=1; int p=0;
            for(size_t i=0;i<primes.size();i++) if(mask>>i&1) {
                p=primes[i]; k*=prime_part[i];
            }
            if(!prepare_support(mask,k,p)) continue;
            runs++; seen=Seen(); visited=edges=exits=cycles=roots=maxdepth=0;
            uint32_t ki=kid.at(k);
            // Start immediately AFTER a p-gain, not from all possible scales.
            for(uint32_t i=0;i<P.size();i++) if(P[i].b%p==0 && useful[comp[i]]) {
                State x={0,ki,i}; auto q=P[i];
                int h=merges[ki*nSum()+q.s].h;
                for(int t=0;t<q.s;t+=h) {
                    int g=1; State y=next(x,t,g);
                    if(y.pair!=INVALID && g%p==0) {
                        roots++; traverse(y);
                        if(found) { cerr<<"support_mask="<<mask<<'\n'; return 1; }
                    }
                }
            }
            totalstates+=visited; totaledges+=edges; totalroots+=roots;
            totalcycles+=cycles; totalexits+=exits;
            if(visited) cerr<<"MASK "<<mask<<" k="<<k<<" roots="<<roots<<" states="<<visited
                <<" edges="<<edges<<" cycles="<<cycles<<" total="<<totalstates<<" depth="<<maxdepth
                <<" memory_slots="<<seen.v.size()<<'\n';
        }
        cout<<"PASS M="<<M<<" mask="<<only<<" L="<<L<<" primitive_pairs="<<P.size()
            <<" roots="<<totalroots<<" states="<<totalstates<<" edges="<<totaledges<<" exits="<<totalexits
            <<" cycles="<<totalcycles<<" divisor_count="<<K.size()<<" supports="<<runs<<'\n';
        return 0;
    }
};
int main(int argc,char**argv) {
    if(argc<2 || argc>3) return 2;
    try { Search s(stoi(argv[1])); return s.run(argc==3?stoul(argv[2]):0); }
    catch(const exception& e) { cerr<<"ERROR: "<<e.what()<<'\n'; return 2; }
}
