#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>

using Mask = uint32_t;
using Graph = std::vector<Mask>;
int pop(Mask x) { return __builtin_popcount(x); }
int low(Mask x) { return __builtin_ctz(x); }
Mask bit(int i) { return Mask(1) << i; }
Mask full(int n) { return bit(n)-1; }
void require(bool ok, const char* msg) {
    if (!ok) { std::cerr << "FAIL: " << msg << '\n'; std::exit(1); }
}
Graph graph(int n, uint64_t code) {
    Graph g(n);
    int p=0;
    for(int i=0;i<n;++i) for(int j=i+1;j<n;++j,++p)
        if((code>>p)&1) {g[i]|=bit(j); g[j]|=bit(i);}
    return g;
}
Graph complement(const Graph& g, const std::vector<int>& block) {
    int n=int(g.size()); Graph h=g;
    for(int i=0;i<n;++i) for(int j=i+1;j<n;++j)
        if(block[i]==block[j]) {h[i]^=bit(j); h[j]^=bit(i);}
    return h;
}
bool is_c5(const Graph& g) {
    if(g.size()!=5) return false;
    for(auto a:g) if(pop(a)!=2) return false;
    return true; // a simple 2-regular graph of order five is connected
}
Mask nonisolates(const Graph& g) {
    Mask z=0; for(int i=0;i<int(g.size());++i) if(g[i]) z|=bit(i);
    return z;
}
struct Tables {
    std::vector<int> matching;
    std::vector<Mask> covered;
    explicit Tables(const Graph& g): matching(bit(int(g.size()))),
        covered(bit(int(g.size()))) {
        for(Mask s=1;s<matching.size();++s) {
            int u=low(s); Mask t=s^bit(u);
            matching[s]=matching[t]; covered[s]=covered[t]|bit(u)|g[u];
            for(Mask r=g[u]&t;r;r&=r-1)
                matching[s]=std::max(matching[s],1+matching[t^bit(low(r))]);
        }
    }
};
// Exact minimum size of a paired dominating set, enumerating vertex sets
// and testing for an induced perfect matching (not using the theorem).
int paired(const Graph& g) {
    int n=int(g.size()); Mask all=full(n);
    if(nonisolates(g)!=all) return -1;
    Tables t(g); int best=n+1;
    for(Mask s=0;s<=all;++s) if(t.covered[s]==all && 2*t.matching[s]==pop(s))
        best=std::min(best,pop(s));
    require(best<=n,"maximal matching gives paired domination");
    return best;
}
// For an endpoint set S, a minimum edge cover has |S|-matching(S)
// edges if the induced graph has no isolate. Minimize over all supersets
// of the forced set A by a subset transform. Empty graph is included.
struct Charged {int empty, nonempty;};
Charged charged(const Graph& g) {
    int n=int(g.size()); Mask all=full(n), q=nonisolates(g);
    Tables t(g);
    std::vector<int> cost(bit(n),100);
    for(Mask s=0;s<=all;++s) {
        if((s&~q) || (t.covered[s]&q)!=q) continue;
        bool ok=true;
        for(Mask r=s;r;r&=r-1) if(!(g[low(r)]&s)) {ok=false;break;}
        if(ok) cost[s]=pop(s)-t.matching[s];
    }
    for(int i=0;i<n;++i)
        for(Mask s=0;s<=all;++s) if(!(s&bit(i)))
            cost[s]=std::min(cost[s],cost[s|bit(i)]);
    Charged c{2*cost[0],-100};
    for(Mask s=q;s;s=(s-1)&q) {
        bool independent=true;
        for(Mask r=s;r;r&=r-1) if(g[low(r)]&s) {independent=false;break;}
        if(independent) {
            require(cost[s]<100,"forced independent set is feasible");
            c.nonempty=std::max(c.nonempty,2*cost[s]-pop(s));
        }
    }
    return c;
}
void local(const Graph& g) {
    int n=int(g.size()); Graph h=complement(g,std::vector<int>(n,0));
    int I=pop(full(n)&~(nonisolates(g)&nonisolates(h)));
    auto x=charged(g), y=charged(h); int b=n-I+2;
    require(x.empty+y.empty<=b+int(is_c5(g)),"unforced local inequality");
    require(x.nonempty+y.empty<=b,"nonempty red forced local inequality");
    require(x.empty+y.nonempty<=b,"nonempty blue forced local inequality");
    require(x.nonempty+y.nonempty<=b,"both nonempty forced local inequality");
}
struct Counts {uint64_t total=0, admissible=0, tight=0, singleton_tight=0;};
void global(const Graph& g,const std::vector<int>& p, bool degree,Counts& c) {
    int n=int(g.size());
    ++c.total;
    auto h=complement(g,p);
    if(nonisolates(g)!=full(n)||nonisolates(h)!=full(n))return;
    ++c.admissible;
    std::vector<Mask> blocks(n);
    for(int i=0;i<n;++i) blocks[p[i]]|=bit(i);
    int k=0,s=0,c0=0;
    Mask singles=0;
    for(Mask b:blocks) if(b) {++k;if(pop(b)==1){++s;singles|=b;}}
    for(Mask b:blocks) if(pop(b)==5) {
        bool ok=true;
        for(Mask z=b;z;z&=z-1) {
            Mask a=g[low(z)];
            if(pop(a&b)!=2 || (a&~(b|singles))) {ok=false;break;}
        }
        if(ok)++c0;
    }
    int sum=paired(g)+paired(h);
    require(sum<=n+2*k-s+c0,"fixed partition bound");
    if(degree) {
        require(c0<=s+1,"distinct degree count");
        require(sum<=n+2*k+1,"degree partition bound");
        if(sum==n+2*k+1) {++c.tight; if(s)++c.singleton_tight;}
    }
}
std::vector<int> degrees(const Graph& g) {
    std::vector<int> p;
    for(Mask a:g) p.push_back(pop(a));
    return p;
}
void partitions(int n,int i,int k,std::vector<int>& p,
                std::vector<std::vector<int>>& out) {
    if(i==n) {out.push_back(p);return;}
    for(int j=0;j<=k;++j) {
        p[i]=j; partitions(n,i+1,std::max(k,j+1),p,out);
    }
}
void print(const char* label,int n,const Counts& c) {
    std::cout << label << " n=" << n << " total=" << c.total
              << " admissible=" << c.admissible << " tight=" << c.tight
              << " singleton_tight=" << c.singleton_tight << std::endl;
}
int main() {
    for(int n=2;n<=7;++n) {
        uint64_t limit=uint64_t(1)<<(n*(n-1)/2);
        Counts fixed, deg;
        std::vector<std::vector<int>> pp;
        std::vector<int> p(n,0);
        if(n<=6)partitions(n,1,1,p,pp);
        for(uint64_t z=0;z<limit;++z) {
            auto g=graph(n,z);
            local(g);
            global(g,degrees(g),true,deg);
            for(const auto& part:pp)global(g,part,false,fixed);
        }
        std::cout<<"local exhaustive n="<<n<<" graphs="<<limit<<std::endl;
        print("degree",n,deg);
        if(n<=6)print("fixed",n,fixed);
    }
    std::mt19937_64 rng(132);
    for(int n=8;n<=14;++n) {
        Counts fixed,deg;
        for(int trial=0;trial<1000;++trial) {
            Graph g(n);
            unsigned threshold=1+rng()%99;
            for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)
                if(rng()%100<threshold){g[i]|=bit(j);g[j]|=bit(i);}
            local(g);
            global(g,degrees(g),true,deg);
            std::vector<int> p(n);
            unsigned k=1+rng()%n;
            for(int& x:p)x=rng()%k;
            global(g,p,false,fixed);
        }
        print("random degree",n,deg);
        print("random fixed",n,fixed);
    }
    std::cout<<"PASS: exact forced-set and partition inequalities"<<std::endl;
}
