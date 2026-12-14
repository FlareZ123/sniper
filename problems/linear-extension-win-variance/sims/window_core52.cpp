// Exact, independent ideal-path DP; C++17, no external dependencies.
// g++ -O3 -std=c++17 window_core52.cpp -o window_core52 && ./window_core52 8
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using I = long long;
using Wide = __int128_t;
struct Fraction {
    I p=0,q=1; bool set=false;
    bool update(I a,I b) {
        assert(b>0);
        if(set && Wide(a)*q>=Wide(p)*b) return false;
        I g=std::gcd(a,b); p=a/g; q=b/g; set=true; return true;
    }
};
struct Result {
    I posets=0, marks=0, nonconstant=0;
    Fraction ratio, slack;
    int ratio_mark=-1,slack_mark=-1;
    std::array<int,8> ratio_pred{},slack_pred{};
};
std::array<Result,9> out;
std::array<int,8> pred{};
int maximum;
void audit(int n) {
    auto& r=out[n]; ++r.posets;
    int full=(1<<n)-1;
    std::array<I,256> F{},B{};
    std::array<int,256> en{};
    F[0]=1;
    for(int s=0;s<full;++s) if(F[s]) {
        for(int x=0;x<n;++x) if(!(s&(1<<x)) && !(pred[x]&~s)) {
            en[s]|=1<<x; F[s|(1<<x)]+=F[s];
        }
    }
    I e=F[full]; assert(e>0); B[full]=1;
    for(int s=full-1;s>=0;--s) if(F[s]) {
        for(int t=en[s];t;t&=t-1) B[s]+=B[s|(t&-t)];
    }
    assert(B[0]==e);
    std::array<I,8> rank{},square{},gap{},count{};
    for(int s=0;s<full;++s) if(F[s]) {
        I k=__builtin_popcount((unsigned)s)+1;
        for(int t=en[s];t;t&=t-1) {
            int bit=t&-t, x=__builtin_ctz((unsigned)bit);
            gap[x]+=F[s]*B[s];
            I ways=F[s]*B[s|bit]; count[x]+=ways;
            rank[x]+=k*ways; square[x]+=k*k*ways;
        }
    }
    for(int x=0;x<n;++x) {
        ++r.marks; assert(count[x]==e);
        I v=square[x]*e-rank[x]*rank[x], w=2*gap[x], N=n+1;
        assert(v>=0 && 2*e<=w && w<=N*e);
        // Exact full inequality with all denominators cleared.
        assert(Wide(v)*(2*N*e+w)<=Wide(rank[x])*(N*e-rank[x])*(w-2*e));
        assert(Wide(8)*v<=Wide(n)*w*e);
        // Affine line for every disjoint enlargement of this marked core.
        I A=(n+1)*v+rank[x]*((n+1)*e-rank[x]);
        I Q=(n+1)*(n+2)*e*w;
        I C=2*A-(n+2)*rank[x]*((n+1)*e-rank[x]);
        int last=n%2?n:n-1;
        assert(Wide(8)*(last+2)*A<=Wide(last+1)*Q);
        auto certify=[&](I total){
            int best=1;
            for(int j=3;j<=last;j+=2)
                if(Wide(j+1)*(total-j)*(best+2)>Wide(best+1)*(total-best)*(j+2))best=j;
            if(Wide(8)*(best+2)*(Wide(A)*total+C)>Wide(best+1)*(total-best)*Q){
                std::cerr<<"core-line counterexample core="<<n<<" x="<<x<<" total="<<total<<" best="<<best<<" A="<<A<<" Q="<<Q<<" C="<<C<<" pred=";
                for(int y=0;y<n;++y)std::cerr<<pred[y]<<',';
                std::cerr<<'\n';std::exit(2);
            }
        };
        certify(n);
        for(int j=1;j+2<=last;j+=2)certify((j+3)*(j+3)-3);
        // Additional finite check of the conjectural comparable-count bound.
        int m=1+__builtin_popcount((unsigned)pred[x]);
        for(int y=0;y<n;++y) if(pred[y]&(1<<x)) ++m;
        assert(Wide(8)*(m+2)*v<=Wide(m+1)*(n-m)*w*e);
        if(v) {
            ++r.nonconstant;
            if(r.ratio.update(n*w*e,v)) {r.ratio_mark=x; r.ratio_pred=pred;}
        }
        if(r.slack.update(n*w*e-12*v,n*e*e)) {r.slack_mark=x; r.slack_pred=pred;}
    }
}
void enumerate(int n) {
    if(n>=2) audit(n);
    if(n==maximum) return;
    // New last label has any downset of the existing order as predecessors.
    for(int s=0;s<(1<<n);++s) {
        bool ideal=true;
        for(int x=0;x<n;++x) if((s&(1<<x)) && (pred[x]&~s)) {ideal=false;break;}
        if(ideal) {pred[n]=s; enumerate(n+1);}
    }
    pred[n]=0;
}
int main(int argc,char**argv) {
    maximum=argc>1?std::atoi(argv[1]):7; assert(maximum>=2&&maximum<=8);
    enumerate(1);
    for(int n=2;n<=maximum;++n) {
        auto&r=out[n];
        std::cout<<n<<" posets="<<r.posets<<" marks="<<r.marks<<" nonconstant="<<r.nonconstant
                 <<" min_ratio="<<r.ratio.p<<'/'<<r.ratio.q<<" min_slack12="<<r.slack.p<<'/'<<r.slack.q
                 <<" ratio_mark="<<r.ratio_mark<<" ratio_pred=";
        for(int x=0;x<n;++x) std::cout<<r.ratio_pred[x]<<',';
        std::cout<<" slack_mark="<<r.slack_mark<<" slack_pred=";
        for(int x=0;x<n;++x) std::cout<<r.slack_pred[x]<<',';
        std::cout<<'\n';
    }
}
