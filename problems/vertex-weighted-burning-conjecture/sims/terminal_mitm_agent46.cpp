// Exact k=6 one-terminal weighted-path certificate, Agent 46.
// g++ -std=c++17 -O3 -Wall -Wextra terminal_mitm_agent46.cpp -o check && ./check
// The proof of the truncation and dominance rules is in the companion manuscript.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <numeric>
#include <vector>
using U = uint64_t;
constexpr int K=6, M=K*K-1, S=M+K, H=17, J=S-H-1, N=1<<(K-1);
static_assert(S+K+2<64);
struct Signature { std::array<uint8_t,N> a{}; uint32_t mask=0; int sum=0; };
struct Group { Signature rep; std::vector<uint32_t> members; };
int first(U x) { assert(x); return __builtin_ctzll(x); }
int last(U x) { assert(x); return 63-__builtin_clzll(x); }
int next(U cuts,int p,int cap) {
    if(p>=cap) return cap+1;
    U z=cuts&(~U(0)<<(p+1));
    return z?first(z):cap+1;
}
int advance(U cuts,int p,int r,int cap) {
    if(p>=cap) return cap+1;
    int y=next(cuts,p,cap);
    if(y>cap) return cap+1;  // ignite the last known vertex
    int t=std::min(cap,y+r);
    int e=last(cuts&((U(1)<<(t+1))-1));
    int c=last(cuts&((U(1)<<e)-1));
    return next(cuts,c+r,cap);
}
Signature signature(U cuts,int cap,bool right,uint32_t mask) {
    Signature s; s.mask=mask;
    for(int z=1;z<N;z++) {
        int d=0;
        for(int t=z;t;t&=t-1) {
            int i=first(t);
            d=std::max(d,advance(cuts,s.a[z^(1<<i)],i+1,cap));
            if(d>cap) break;
        }
        s.a[z]=d;
    }
    if(right) for(auto &v:s.a) v=next(cuts,v,cap)-K;
    s.sum=std::accumulate(s.a.begin(),s.a.end(),0);
    return s;
}
bool le(const Signature &a,const Signature &b) {
    for(int i=0;i<N;i++) if(a.a[i]>b.a[i]) return false;
    return true;
}
std::vector<Group> groups(bool right) {
    int bits=right?M-1-H:H, cap=right?J:H;
    std::vector<Signature> v; v.reserve(1u<<bits);
    for(uint32_t m=0;m<(1u<<bits);m++) {
        U cuts=right?1ull|(1ull<<K)|(U(m)<<(K+1)):1ull|(U(m)<<1);
        v.push_back(signature(cuts,cap,right,m));
    }
    std::sort(v.begin(),v.end(),[](auto &a,auto &b) {
        return a.sum!=b.sum?a.sum<b.sum:a.mask<b.mask;
    });
    std::vector<Group> g;
    for(auto &s:v) {
        bool dominated=false;
        for(auto &t:g) if(le(t.rep,s)) { dominated=true; break; }
        if(!dominated) g.push_back({s,{}});
    }
    // Any dominating lower representative suffices; reverse order improves pruning.
    std::vector<unsigned char> seen(1u<<bits,0);
    for(auto &s:v) {
        bool found=false;
        for(int i=int(g.size())-1;i>=0;i--) if(le(g[i].rep,s)) {
            g[i].members.push_back(s.mask); found=true; break;
        }
        assert(found && !seen[s.mask]); seen[s.mask]=1;
    }
    for(auto x:seen) assert(x==1);
    std::printf("%s patterns %zu representatives %zu\n",right?"right":"left",v.size(),g.size());
    return g;
}
bool peel(const Signature &l,const Signature &r) {
    for(int t=1;t<K;t++) {
        int m=(N-1)^((1<<(K-1-t))-1), target=K*K-(K-t)*(K-t);
        for(int a=m;;a=(a-1)&m) {
            if(l.a[a]+r.a[m^a]>=target) return true;
            if(!a) break;
        }
    }
    return false;
}
uint32_t reverse_bits(uint32_t x,int n) {
    uint32_t y=0;
    for(int i=0;i<n;i++) y=y*2+((x>>i)&1);
    return y;
}
bool exact(U cuts) {
    // Cheap schedules first. Every accepted state represents an actual cover.
    int p=0;
    for(int r=K-1;r>=0;r--) { p=advance(cuts,p,r,S); if(p>=S) return true; }
    p=0;
    for(int r=0;r<K;r++) { p=advance(cuts,p,r,S); if(p>=S) return true; }
    std::array<uint8_t,1<<K> dp{};
    for(int z=1;z<(1<<K);z++) {
        int d=0;
        for(int t=z;t;t&=t-1) {
            int i=first(t);
            d=std::max(d,advance(cuts,dp[z^(1<<i)],i,S));
            if(d>=S) return true;
        }
        dp[z]=d;
    }
    return false;
}
int main() {
    auto l=groups(false),r=groups(true);
    std::vector<uint32_t> rev(1u<<(M-1-H));
    for(uint32_t i=0;i<rev.size();i++) rev[i]=reverse_bits(i,M-1-H);
    U group_pairs=0, peeled=0, checked=0, residual_pairs=0;
    for(auto &a:l) for(auto &b:r) {
        group_pairs++;
        U count=U(a.members.size())*b.members.size();
        if(peel(a.rep,b.rep)) { peeled+=count; continue; }
        residual_pairs++;
        for(uint32_t x:a.members) for(uint32_t y:b.members) {
            U cuts=1ull|(U(x)<<1)|(U(rev[y])<<(H+1))|(1ull<<M)|(1ull<<S);
            if(!exact(cuts)) {
                std::printf("FAIL left=%u right=%u cuts=%llu\n",x,y,(unsigned long long)cuts);
                return 1;
            }
            checked++;
        }
    }
    assert(group_pairs==U(l.size())*r.size());
    assert(peeled+checked==(1ull<<(M-1)));
    std::printf("PASS groups=%llu residual_groups=%llu peeled=%llu exact=%llu total=%llu\n",
        (unsigned long long)group_pairs,(unsigned long long)residual_pairs,
        (unsigned long long)peeled,(unsigned long long)checked,(unsigned long long)(peeled+checked));
}
