// Independent exact minimax regression for the terminal-cone lower bound.
// g++ -O3 -std=c++17 terminal_cone_check_agent1.cpp -o check && ./check
// Burn/reveal state is evaluated after ignition; propagation is simultaneous.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using U = uint32_t;
using Key = uint64_t;
static int n,k;
static U all;
static std::unordered_map<Key,int> memo;
static U reflect(U x) {
    U y=0;
    for(int i=0;i<n;++i) y=(y<<1)|((x>>i)&1);
    return y;
}
static int game(U B,U A) {
    if(B==all) return 0;
    B |= ((B<<1)|(B>>1))&all;
    A &= ~B;
    if(B==all) return 1;
    const Key key=std::min((Key(B)<<n)|A,(Key(reflect(B))<<n)|reflect(A));
    if(auto it=memo.find(key);it!=memo.end()) return it->second;
    const U U0=all^(B|A);
    const int size=__builtin_popcount(U0), take=std::min(size,k);
    std::vector<U> v;
    for(U u=U0;u;u&=u-1) v.push_back(u&-u);
    int worst=0;
    // All legal reveal batches; all persistent eligible source choices.
    auto visit=[&](U R) {
        int best=n+1;
        for(U c=A|R;c;c&=c-1) {
            U x=c&-c;
            best=std::min(best,game(B|x,(A|R)^x));
            // This batch cannot improve the current maximum.
            if(best<=worst) break;
        }
        assert(best<=n);
        worst=std::max(worst,best);
    };
    auto enumerate=[&](auto&& self,int start,int remaining,U R)->void {
        if(!remaining) {visit(R);return;}
        for(int i=start;i<=size-remaining;++i)
            self(self,i+1,remaining-1,R|v[i]);
    };
    enumerate(enumerate,0,take,0);
    return memo[key]=worst+1;
}
static void check(int N,int K) {
    n=N;k=K;all=(U(1)<<n)-1;memo.clear();
    int t=game(0,0);
    assert(n<=t*t);
    for(int s=1;s<t;++s) {
        assert(n+1+k*s <= (k+1)*t+s*s);
        if(s>=2) for(int d=0;d<s;++d)
            if(k+2*d<=3*s-3)
                assert(n+1+k*s+d+1 <= (k+1)*t+s*s);
    }
    if(k>=2 && t>=k/2+2)
        assert(n+1+k*k/4+(k+1)/4 <= (k+1)*t);
    if(k==3) assert(t==(n+3)/4+1); // equality tested, upper only empirical here
    std::cout<<n<<","<<k<<","<<t<<","<<memo.size()<<"\n";
}
int main() {
    for(int N=1;N<=17;++N) for(int K=1;K<=N;++K) check(N,K);
    for(int N=18;N<=23;++N) check(N,3);
    std::cout<<"159 exact path games PASS\n";
}
