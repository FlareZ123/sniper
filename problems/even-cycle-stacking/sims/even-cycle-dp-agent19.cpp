// Independent exact stackability by legal moves, without arm recurrences.
// Build: g++ -O3 -std=c++17 even-cycle-dp-agent19.cpp -o even-cycle-dp
// Run: ./even-cycle-dp
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U = uint64_t;
U choose[64][16];
int N, T, mass;
std::array<int, 8> c{};
std::vector<uint8_t> prev, curr;
U seen, wins;
// The stars-and-bars positions b_j form a (N-1)-subset of [0,t+N-2].
// Colexicographic rank is sum_j C(b_j,j+1), exactly in [0,C(t+N-1,N-1)).
U rank_state() {
    U rank = 0;
    int b = -1;
    for (int j=0; j<N-1; ++j) {
        b += c[j]+1;
        rank += choose[b][j+1];
    }
    return rank;
}
void visit(int support) {
    const U r=rank_state();
    bool ok = support == 1;
    // Each move decreases total mass by exactly one.  Thus stackability is
    // equivalent to having support one or having a stackable child.
    if (!ok) for (int u=0;u<N && !ok;++u) if(c[u]>=2) {
        c[u]-=2;
        for (int dir : {-1,1}) {
            int v=(u+dir+N)%N;
            ++c[v];
            U r2=rank_state();
            assert(r2<prev.size());
            ok=prev[r2];
            --c[v];
            if(ok) break;
        }
        c[u]+=2;
    }
    assert(r<curr.size());
    assert(curr[r]==2); // prove no duplicate rank in our enumeration
    curr[r]=uint8_t(ok);
    ++seen; wins+=ok;
    if (!ok && mass==T-1) {
        std::cout << "obstruction n=" << N/2 << ":";
        for(int j=0;j<N;++j) std::cout << " " << c[j];
        std::cout << "\n";
    }
}
void enumerate(int i,int rem,int support) {
    if(i==N-1){ c[i]=rem; visit(support+(rem!=0)); return; }
    for(int x=0;x<=rem;++x){c[i]=x; enumerate(i+1,rem-x,support+(x!=0));}
}
int main(){
    for(int i=0;i<64;++i){choose[i][0]=1;for(int j=1;j<=i&&j<16;++j)choose[i][j]=(i?choose[i-1][j-1]+choose[i-1][j]:0);}
    for(int n=2;n<=4;++n){
        N=2*n; T=(1<<(n+1))-1; prev.clear(); U cumulative=0;
        for(int t=1;t<=T;++t){
            mass=t; U expected=choose[t+N-1][N-1]; curr.assign(expected,2); seen=wins=0;
            enumerate(0,t,0); assert(seen==expected);
            for(auto x:curr) assert(x<=1);
            cumulative+=seen;
            if(t==T-1){
                c.fill(0);c[0]=T-2;c[n]=1;
                assert(curr[rank_state()]==0);
            }
            if(t>=T-1) std::cout<<"n="<<n<<" total="<<t<<" states="<<seen<<" stackable="<<wins<<" failures="<<seen-wins<<" cumulative="<<cumulative<<std::endl;
            if(t==T) assert(wins==seen);
            prev.swap(curr);
        }
    }
}
