// Exact anchored missing-positive-difference histograms for HAMP Conjecture 4.3.
// g++ -O3 -march=native -fopenmp hamp_mode145_exact.cpp -o hamp_mode145_exact
// ./hamp_mode145_exact 2 47  (all counts through 36, counts 0..3 above 36)
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <omp.h>
using U = uint64_t;
using Hist = std::array<U,64>;

struct Enumerator {
    const int n, cap;
    const U full;
    Enumerator(int n_, int cap_): n(n_),cap(cap_),full((U(1)<<n)-1) {}

    void record(Hist& hist, int missing, U weight=1) const {
        if (missing<=cap) hist[missing]+=weight;
    }

    // Positions [l,r] are undecided.  o is the mask of chosen occupied
    // positions, ro its reflection; p marks already represented differences.
    void dfs(int l,int r,U o,U ro,U p,Hist& hist) const {
        if(l>r) {record(hist,__builtin_popcountll(full&~p));return;}
        const int cut=std::max(r+1,n-l);
        const U resolved=full&~((U(1)<<cut)-1);
        const int fixed_missing=__builtin_popcountll(resolved&~p);
        if(fixed_missing>cap)return;
        if((p|resolved)==full){record(hist,fixed_missing,U(1)<<(r-l+1));return;}

        U unresolved=full&~(p|resolved);
        const int len=r-l+1;
        // If every unresolved difference is >= len, no pair of undecided
        // positions can represent it. Its missing event is a set of forced
        // zeros in the middle interval. For at most four such events count
        // every exact event subset by Boolean-lattice Mobius inversion.
        if(!(unresolved&((U(1)<<len)-1))){
            const int t=__builtin_popcountll(unresolved);
            if(t<=4){
                const U mid=((U(1)<<len)-1)<<l;
                U F[4], unions[16]={}, vals[16]={};
                for(int i=0;i<t;i++){
                    const int d=__builtin_ctzll(unresolved);
                    unresolved&=unresolved-1;
                    F[i]=((o<<d)|(o>>d))&mid;
                }
                vals[0]=U(1)<<len;
                for(int i=1;i<(1<<t);i++){
                    const int b=__builtin_ctz(i);
                    unions[i]=unions[i&(i-1)]|F[b];
                    vals[i]=U(1)<<(len-__builtin_popcountll(unions[i]));
                }
                for(int b=0;b<t;b++)for(int i=0;i<(1<<t);i++)if(!(i&(1<<b))){
                    assert(vals[i]>=vals[i|(1<<b)]);
                    vals[i]-=vals[i|(1<<b)];
                }
                for(int i=0;i<(1<<t);i++)record(hist,fixed_missing+__builtin_popcount(i),vals[i]);
                return;
            }
        }
        const U pl=p|(o>>l)|(ro>>(n-1-l));
        if(l==r){record(hist,__builtin_popcountll(full&~p));record(hist,__builtin_popcountll(full&~pl));return;}
        const U pr=p|(o>>r)|(ro>>(n-1-r));
        const U bl=U(1)<<l,br=U(1)<<r,bli=U(1)<<(n-1-l),bri=U(1)<<(n-1-r);
        dfs(l+1,r-1,o,ro,p,hist);
        dfs(l+1,r-1,o|bl,ro|bli,pl,hist);
        dfs(l+1,r-1,o|br,ro|bri,pr,hist);
        dfs(l+1,r-1,o|bl|br,ro|bli|bri,pl|pr|(U(1)<<(r-l)),hist);
    }

    void worker(unsigned prefix,int s,Hist& hist) const {
        U o=1|(U(1)<<(n-1)),ro=o,p=o;
        for(int l=1;l<=s;l++){
            const int r=n-1-l;
            if((prefix>>(2*(l-1)))&1){p|=(o>>l)|(ro>>(n-1-l));o|=U(1)<<l;ro|=U(1)<<(n-1-l);}
            if((prefix>>(2*(l-1)+1))&1){p|=(o>>r)|(ro>>(n-1-r));o|=U(1)<<r;ro|=U(1)<<(n-1-r);}
        }
        dfs(s+1,n-2-s,o,ro,p,hist);
    }

    Hist run() const {
        Hist total{};
        const int s=std::min(5,(n-2)/2);
        #pragma omp parallel for schedule(dynamic)
        for(int a=0;a<(1<<(2*s));a++){
            const int rev=((a&0x55555555)<<1)|((a&0xaaaaaaaa)>>1);
            if(rev<a)continue; // reflection swaps the two bits in every pair
            Hist hist{};worker(a,s,hist);
            const U weight=rev>a?2:1;
            #pragma omp critical
            for(int i=0;i<=cap;i++)total[i]+=weight*hist[i];
        }
        return total;
    }
};

static Hist brute(int n){
    Hist out{};
    for(U x=0;x<(U(1)<<(n-2));x++){
        U s=(x<<1)|1|(U(1)<<(n-1));
        int missing=0;for(int d=1;d<n;d++)missing+=!(s&(s>>d));
        out[missing]++;
    }
    return out;
}

int main(int argc,char**argv){
    if(argc!=3)return 2;
    int lo=atoi(argv[1]),hi=atoi(argv[2]);
    if(lo<2||hi>47||hi<lo)return 2;
    for(int n=lo;n<=hi;n++){
        const int cap=n<=36?n-2:3;
        auto start=std::chrono::steady_clock::now();
        const Hist hist=Enumerator(n,cap).run();
        if(n<=20)assert(hist==brute(n));
        if(n<=36){U sum=0;for(int i=0;i<=cap;i++)sum+=hist[i];assert(sum==(U(1)<<(n-2)));}
        printf("%d",n);for(int i=0;i<=cap;i++)printf(" %llu",(unsigned long long)hist[i]);puts("");fflush(stdout);
        fprintf(stderr,"n=%d sec=%.3f\n",n,std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count());
    }
}
