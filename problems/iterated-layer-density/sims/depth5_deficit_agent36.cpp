// Exact bounded dynamic program for all-order E_5(n), Agent36.
// g++ -O3 -std=c++17 depth5_deficit_agent36.cpp -o /tmp/depth5 && /tmp/depth5
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
constexpr int C = 60;
int choose2(int n) { return n*(n-1)/2; }
int E4(int n) { return n<=4 ? choose2(n) : max(3*n-6,4*n-14); }
int G5(int n) {
    return n<=5 ? choose2(n) : max({4*n-10,5*n-19,6*n-30,7*n-44,8*n-60});
}
// Is (a,u;b,v) an internal-edge profile of an exact E4 extremizer?
// The two named hub types are justified in the proof, not inferred by code.
bool ext4(int a,int u,int b,int v) {
    int n=a+b;
    if(n<=4) return u==choose2(a) && v==choose2(b);
    if(n<=8) for(int r=0;r<=3;r++)
        if(r<=a && 3-r<=b && u==r*(a-r)+choose2(r)
            && v==(3-r)*(b-3+r)+choose2(3-r)) return true;
    if(n>=8) for(int mask=0;mask<16;mask++) {
        int r=__builtin_popcount(static_cast<unsigned>(mask));
        if(r>a || 4-r>b) continue;
        int aa=((mask&3)==3)+((mask&12)==12);
        int bb=((mask&3)==0)+((mask&12)==0);
        if(u==r*(a-r)+aa && v==(4-r)*(b-4+r)+bb) return true;
    }
    return false;
}
int window_deficit(int a,int u,int b,int v) {
    int cap=E4(a+b);
    if(!ext4(a,u,b,v)) {
        --cap;
        if(a+b>=10 && !ext4(a,u+1,b,v) && !ext4(a,u,b,v+1)) --cap;
    }
    // K5-freeness: a clique of size a and an edge opposite it must miss
    // at least a-2 cross edges, or both edge endpoints share 3 neighbors.
    int omit=0;
    if(a>=3 && u==choose2(a) && v>0) omit=max(omit,a-2);
    if(b>=3 && v==choose2(b) && u>0) omit=max(omit,b-2);
    return max(4*(a+b)-cap,4*(a+b)-a*b-u-v+omit);
}
// dp[c][a][u] = largest prefix order with that relaxed cost and last
// (interior) layer profile. Zero denotes unreachable. Start at two layers.
static int dp[C][C][C], best[C];
int main() {
    uint64_t starts=0, extends=0, closes=0, states=0;
    for(int a=1;4*a<C;a++) for(int u=0;u<=choose2(a);u++)
        for(int b=1;b<C;b++) for(int v=0;v<=min(C-1,choose2(b));v++) {
            int c=4*a+window_deficit(a,u,b,v)+v;
            if(c>=C) continue;
            assert(c>0); ++starts;
            dp[c][b][v]=max(dp[c][b][v],a+b);
        }
    // All transitions increase cost, so ascending c is a topological order.
    for(int c=0;c<C;c++) for(int a=1;a<C;a++) for(int u=0;u<C;u++) {
        int n=dp[c][a][u]; if(!n) continue; ++states;
        for(int b=1;c+4*b<C;b++) for(int v=0;v<=choose2(b);v++) {
            int t=c+window_deficit(a,u,b,v)+4*b;
            if(t>=C) continue;
            assert(t>c); ++closes;
            best[t]=max(best[t],n+b);
        }
        for(int b=1;b<C;b++) for(int v=0;v<=min(C-1-c,choose2(b));v++) {
            int t=c+window_deficit(a,u,b,v)+v;
            if(t>=C) continue;
            assert(t>c); ++extends;
            dp[t][b][v]=max(dp[t][b][v],n+b);
        }
    }
    int budgets=0;
    for(int c=0;c<C;c++) if(best[c]) {
        ++budgets; int need=8*best[c]-G5(best[c]);
        cout<<c<<','<<best[c]<<','<<need<<'\n';
        if(need>c) { cerr<<"FAIL\n"; return 1; }
    }
    cout<<"PASS starts="<<starts<<" states="<<states<<" extends="<<extends
        <<" closes="<<closes<<" budgets="<<budgets<<'\n';
}
