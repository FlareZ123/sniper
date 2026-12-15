// Exact, dependency-free regression for the WOWII 299 proof.
// This does not substitute for the all-order combinatorial argument.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U = unsigned;
static int pc(U x) { return std::popcount(x); }
static int bit(U x) { return std::countr_zero(x); }
static int min_hit(U universe, U target, const std::vector<U>& cover) {
    int best = 100;
    for (U x=universe;; x=(x-1)&universe) {
        if ((cover[x]&target)==target) best=std::min(best,pc(x));
        if (!x) break;
    }
    return best;
}
static uint64_t graph_tests(int n) {
    std::vector<std::pair<int,int>> pairs;
    for (int i=0;i<n;++i) for(int j=i+1;j<n;++j) pairs.emplace_back(i,j);
    const U full=(1u<<n)-1;
    std::array<U,7> adj{};
    std::vector<U> cover(1u<<n);
    uint64_t count=0;
    for (U E=0;E<(1u<<pairs.size());++E) {
        if (pc(E)<n-1) continue;
        adj.fill(0);
        for (U e=E;e;e&=e-1) {auto [i,j]=pairs[bit(e)];adj[i]|=1u<<j;adj[j]|=1u<<i;}
        U seen=1;
        for(;;) {U next=seen;for(U x=seen;x;x&=x-1) next|=adj[bit(x)];if(next==seen)break;seen=next;}
        if(seen!=full)continue;
        ++count;
        U L=0,T=0,S=0;
        std::vector<int> deg;
        int Q=0,h=0;
        for(int i=0;i<n;++i) {
            int d=pc(adj[i]);deg.push_back(d);
            if(d==1){L|=1u<<i;S|=adj[i];}
            else if(d==2)T|=1u<<i;
            else {assert(d>=3);Q+=d;++h;}
        }
        assert(!(L&S));
        int l=pc(L),t=pc(T),s=pc(S),m=pc(E);
        assert(s<=l && 2*m==l+2*t+Q && n==l+t+h);
        std::sort(deg.begin(),deg.end());
        int a=0,ds=0;
        for(int d:deg){if(ds+d>m)break;ds+=d;++a;}
        assert(a>=(3*n+2*l)/6);
        if(Q>=l+2*t)assert(a>=(3*n+2*l+t)/6);
        for(U x=1;x<=full;++x)cover[x]=cover[x&(x-1)]|adj[bit(x)];
        int gamma=min_hit(full,full,cover);
        assert(gamma<=n && 12*gamma<=6*n+4*l+3*t);
        assert(gamma<=a+(t+3)/4 && gamma<=a+t);
        U S0=S&~cover[S];
        U L0=L&cover[S0];
        U R=full&~(L|S),B=R&cover[S],U0=R&~B;
        int r=pc(R),b=pc(B),u=pc(U0),s0=pc(S0),l0=pc(L0);
        U targetA=S0|U0,univA=R|L0;
        for(U x=targetA;x;x&=x-1)assert((adj[bit(x)]&univA)==adj[bit(x)] && pc(adj[bit(x)])>=2);
        int tauA=min_hit(univA,targetA,cover);
        assert(4*tauA<=r+l0+s0+u+pc(targetA&T));
        assert(gamma<=s+tauA);
        if(l==n-1){assert(s==1 && gamma==2);continue;}
        for(U x=S0;x;x&=x-1)assert(adj[bit(x)]&B);
        U targetB=U0&~cover[B];
        for(U x=targetB;x;x&=x-1)assert((adj[bit(x)]&U0)==adj[bit(x)] && pc(adj[bit(x)])>=2);
        int tauB=min_hit(U0,targetB,cover);
        assert(4*tauB<=u+pc(targetB)+pc(targetB&T));
        assert(gamma<=s+b+tauB);
        assert(4*gamma+b<=4*s+2*r+l0+s0+t);
        assert(4*gamma<=4*s+2*r+2*b+t);
    }
    return count;
}
static uint64_t hypergraph_tests(int n) {
    const U full=(1u<<n)-1;
    std::vector<U> edges,subsets;
    U twos=0;
    for(U x=1;x<=full;++x)if(pc(x)==2||pc(x)==3){if(pc(x)==2)twos|=1u<<edges.size();edges.push_back(x);}
    std::vector<U> hits(1u<<n);
    for(U x=0;x<=full;++x){subsets.push_back(x);for(U j=0;j<edges.size();++j)if(x&edges[j])hits[x]|=1u<<j;}
    std::sort(subsets.begin(),subsets.end(),[](U a,U b){return pc(a)<pc(b);});
    const U total=1u<<edges.size();
    for(U H=0;H<total;++H){int tau=-1;for(U x:subsets)if((hits[x]&H)==H){tau=pc(x);break;}assert(tau>=0 && 4*tau<=n+pc(H)+pc(H&twos));}
    return total;
}
int main(){
    uint64_t gc=0,hc=0;
    for(int n=3;n<=7;++n){auto c=graph_tests(n);gc+=c;std::cout<<"connected labelled graphs n="<<n<<" count="<<c<<std::endl;}
    for(int n=0;n<=5;++n){auto c=hypergraph_tests(n);hc+=c;std::cout<<"2/3-edge hypergraphs n="<<n<<" count="<<c<<std::endl;}
    std::cout<<"PASS graph instances="<<gc<<" hypergraph instances="<<hc<<"\n";
}
