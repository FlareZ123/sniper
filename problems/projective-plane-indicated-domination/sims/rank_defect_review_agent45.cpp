#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>

// Independent small-order diagnostic for Sections 1--3 of the candidate.
// PG(2,2) points/lines are nonzero vectors/normals in F_2^3, with incidence dot=0.
// The 8-row 0/1 rank representation has every square minor bounded by 8^4=4096,
// so reduction modulo 1,000,003 preserves its real rank.
constexpr int V=14, ROWS=8, MOD=1000003, STATES=1<<V;
using Vec=std::array<int,ROWS>;
std::array<Vec,V> col;
std::array<int,V> nb;
std::array<unsigned char,STATES> rk, val, singleton;
int power(int a,int e) { int r=1; for(;e;e>>=1,a=(int)((int64_t)a*a%MOD)) if(e&1) r=(int)((int64_t)r*a%MOD); return r; }
int rank_of(int mask) {
    std::array<Vec,ROWS> basis{};
    std::array<bool,ROWS> have{};
    int rank=0;
    for(int i=0;i<V;i++) if(mask>>i&1) {
        Vec x=col[i];
        for(int p=0;p<ROWS;p++) if(x[p]) {
            if(!have[p]) {
                int z=power(x[p],MOD-2);
                for(int k=p;k<ROWS;k++) x[k]=(int)((int64_t)x[k]*z%MOD);
                basis[p]=x; have[p]=true; ++rank; break;
            }
            int z=x[p];
            for(int k=p;k<ROWS;k++) x[k]=(int)((x[k]-(int64_t)z*basis[p][k]%MOD+MOD)%MOD);
        }
    }
    return rank;
}
int main() {
    for(int p=1;p<=7;p++) { col[p-1][p-1]=1; nb[p-1]|=1<<(p-1); }
    for(int l=1;l<=7;l++) {
        col[6+l][7]=1; nb[6+l]|=1<<(6+l);
        for(int p=1;p<=7;p++) if((__builtin_popcount((unsigned)(p&l))&1)==0) {
            col[6+l][p-1]=1; nb[6+l]|=1<<(p-1); nb[p-1]|=1<<(6+l);
        }
    }
    singleton[0]=1;
    int d1=0, d1_losing=0, relation_supports=0, bad_pairs=0;
    for(int u=0;u<STATES;u++) {
        rk[u]=rank_of(u);
        bool sc=true;
        if(u) {
            int best=V;
            for(int i=0;i<V;i++) if(u>>i&1) {
                int worst=0;
                bool one=false;
                for(int j=0;j<V;j++) if(nb[i]>>j&1) {
                    int rem=u&nb[j];
                    assert(rem && (rem>>i&1));
                    worst=std::max(worst,(int)val[u&~nb[j]]);
                    one|=(__builtin_popcount((unsigned)rem)==1);
                }
                best=std::min(best,1+worst);
                sc&=one;
            }
            val[u]=best;
        }
        singleton[u]=sc;
        int defect=__builtin_popcount((unsigned)u)-rk[u];
        assert(val[u]<=rk[u]);
        if(defect==0) assert((val[u]==rk[u])==sc);
        if(defect==1) {
            ++d1;
            bool minimum=(__builtin_popcount((unsigned)u)==6);
            assert((val[u]==rk[u])==minimum);
            d1_losing+=(val[u]==rk[u]);
        }
        if(defect>0) {
            bool exact_support=true;
            for(int i=0;i<V;i++) if(u>>i&1) exact_support&=(rk[u^(1<<i)]==rk[u]);
            if(exact_support) {
                ++relation_supports;
                for(int j=0;j<V;j++) if(__builtin_popcount((unsigned)(u&nb[j]))==2 && singleton[u&~nb[j]]) {
                    ++bad_pairs;
                    assert(defect==1 && __builtin_popcount((unsigned)u)==6);
                    if(u>>j&1) {
                        int points=__builtin_popcount((unsigned)(u&127));
                        int lines=__builtin_popcount((unsigned)(u>>7));
                        assert(j>=7 ? points==2 : lines==2);
                    }
                }
            }
        }
    }
    assert(val[STATES-1]==8);
    std::cout << "PG(2,2), all " << STATES << " abstract states; independent minimax and exact modular ranks PASS\n";
    std::cout << "Defect-one states " << d1 << "; nonsaving " << d1_losing << " (exactly the minimum circuits)\n";
    std::cout << "Exact relation supports " << relation_supports << "; bad-pair instances " << bad_pairs << " PASS\n";
    std::cout << "Full-state game value " << (int)val[STATES-1] << "\n";
}
