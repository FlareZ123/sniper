// Independent exact segmented-prime sweep for TheoremDB P2484.
// A floating sqrt is ONLY a hint: the final root is certified by
// exact uint128_t comparisons (binary-search fallback if necessary).
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <omp.h>
using U = uint64_t;
using I = __uint128_t;
constexpr U LIM=1000000000000ULL, D=49600, ROOT=1000000000000000000ULL;
constexpr U BLOCK=(1ULL<<22); // number of odd candidates in each segment

// All primes <= 1e6. Standard crossing-out sieve, including 2.
std::vector<U> base_primes(){
    const U B=1000000;
    std::vector<unsigned char> composite(B+1,0);
    composite[0]=composite[1]=1;
    for(U p=2;p*p<=B;++p) if(!composite[p])
        for(U j=p*p;j<=B;j+=p) composite[j]=1;
    std::vector<U> out;
    for(U p=2;p<=B;++p) if(!composite[p]) out.push_back(p);
    return out;
}
inline U certified_root(I n,U &fallbacks){
    // The branch ensures that the floating-to-integer conversion is defined.
    // No assumption about rounding accuracy is used in the proof.
    long double h=std::sqrt(static_cast<long double>(n));
    if(h>=0 && h<=static_cast<long double>(ROOT+1)){
        U q=static_cast<U>(h);
        if(I(q)*q<=n && I(q+1)*(q+1)>n) return q;
        if(q>0 && I(q-1)*(q-1)<=n && I(q)*q>n) return q-1;
        if(I(q+1)*(q+1)<=n && I(q+2)*(q+2)>n) return q+1;
    }
    ++fallbacks;
    U l=0,r=ROOT+1;
    while(r-l>1){
        U q=l+(r-l)/2;
        if(I(q)*q<=n) l=q; else r=q;
    }
    assert(I(l)*l<=n && I(l+1)*(l+1)>n);
    return l;
}
struct Hit{U p,q,d;int side;};
int main(int argc,char **argv){
    if(argc!=3) return 2;
    U L=std::stoull(argv[1]),R=std::stoull(argv[2]);
    assert(1000000<=L && L<=R && R<=LIM);
    const auto primes=base_primes();
    assert(primes.size()==78498 && primes.front()==2 && primes.back()==999983);
    const U first=L|1ULL;
    const U total=first<=R?(R-first)/2+1:0;
    const U blocks=(total+BLOCK-1)/BLOCK;
    U count=0,fallbacks=0;
    std::vector<Hit> hits;
    #pragma omp parallel reduction(+:count,fallbacks)
    {
        std::vector<unsigned char> mark(BLOCK);
        std::vector<Hit> local;
        #pragma omp for schedule(dynamic,4)
        for(U b=0;b<blocks;++b){
            U low=first+2*b*BLOCK;
            U n=std::min(BLOCK,total-b*BLOCK);
            U high=low+2*(n-1);
            std::fill_n(mark.begin(),n,0);
            // Every composite odd x <= R has an odd prime divisor <= 1e6.
            for(U p:primes){
                if(p==2) continue;
                if(p*p>high) break;
                U m=std::max(p*p,((low+p-1)/p)*p);
                if((m&1)==0)m+=p;
                if(m>high)continue;
                for(U k=(m-low)/2;k<n;k+=p) mark[k]=1;
            }
            // Scan unmarked primes; only two consecutive integer squares
            // can be closest, so all gaps <= D are found (spacing > 2D).
            for(U j=0;j<n;++j) if(!mark[j]){
                U p=low+2*j;
                I c=I(p)*p*p;
                U q=certified_root(c,fallbacks);
                I d0=c-I(q)*q,d1=I(q+1)*(q+1)-c;
                ++count;
                if(d0<=D) local.push_back({p,q,U(d0),-1});
                if(d1<=D) local.push_back({p,q+1,U(d1),+1});
            }
        }
        #pragma omp critical
        hits.insert(hits.end(),local.begin(),local.end());
    }
    std::sort(hits.begin(),hits.end(),[](auto a,auto b){return a.p==b.p?a.q<b.q:a.p<b.p;});
    for(auto h:hits) std::cout<<"HIT "<<h.p<<" "<<h.q<<" "<<h.side<<" "<<h.d<<"\n";
    std::cout<<"SUMMARY "<<L<<" "<<R<<" "<<count<<" "<<fallbacks<<" "<<hits.size()<<std::endl;
}
