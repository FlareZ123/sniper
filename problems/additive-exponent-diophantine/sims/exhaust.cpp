// Exact finite exhaustion for a^(a+b)+b^(b+c)=c^(c+a), Agent 32.
// g++ -O3 -std=c++17 -fopenmp exhaust.cpp -o exhaust
// OMP_NUM_THREADS=4 ./exhaust
// Requires GCC/Clang unsigned and signed 128-bit integer types.
#include <algorithm>
#include <cassert>
#include <climits>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using u64=std::uint64_t;
using u128=__uint128_t;
using i128=__int128_t;
static_assert(sizeof(unsigned)*CHAR_BIT==32, "32-bit unsigned required");
constexpr int N=400000, D=46500;
constexpr u64 S=u64(1)<<56, E=4096;
constexpr i128 ERR=i128(4)*N*E;
static std::vector<u64> L(N+1);

// Lower approximation to S*ln((b+a)/(b-a)), 0<=3a<=b.
// Absolute error <200 scaled units; proof in manuscript.
static u64 core(u64 a,u64 b) {
    assert(b>0 && 3*a<=b);
    u64 t=u128(S)*a/b;
    u64 v=u128(t)*t/S, u=t, s=0;
    for(int j=0;j<32;j++) {
        s+=u/(2*j+1);
        u=u128(u)*v/S;
    }
    return 2*s;
}
static void build_logs() {
    u64 l2=core(1,3);
    for(int n=1;n<=N;n++) {
        unsigned j=31-__builtin_clz(unsigned(n));
        u64 p=u64(1)<<j;
        L[n]=j*l2+core(n-p,n+p);
        assert(200*(j+1)<E);
    }
}
// Signed exact floor and ceil, positive divisor.
static i128 floor_div(i128 a,i128 b) {
    assert(b>0);
    i128 q=a/b,r=a%b;
    return q-(r<0);
}
static i128 ceil_div(i128 a,i128 b) { return -floor_div(-a,b); }

// Upper bound for S * 2/m^k, including when denominator is huge.
static i128 delta(int m,int k) {
    u64 p=1;
    const u64 cap=2*S;
    for(int j=0;j<k;j++) {
        if(p>cap/u64(m)) return 1;
        p*=u64(m);
    }
    return (cap+p-1)/p;
}
// Approximate S*Phi, exact integer calculation. |error| <= ERR.
static i128 phi(int m,int k,int l) {
    return i128(2*m+k)*L[m]-i128(2*m+k-l)*L[m+k];
}
static i128 tau(int m,int k) {
    return i128(2*m+k)*(i128(L[m+k])-L[m]);
}
static u64 pow64(u64 a,unsigned n) {
    u64 r=1;
    while(n) {if(n&1)r*=a;a*=a;n>>=1;}
    return r;
}
static u64 modpow(u64 a,unsigned n,u64 p) {
    u64 r=1; a%=p;
    while(n) {if(n&1)r=u128(r)*a%p;a=u128(a)*a%p;n>>=1;}
    return r;
}
static bool test(int a,int b,int c) {
    assert(a>=2&&b>=2&&c>=2&&a<=N&&b<=N&&c<=N);
    if(std::gcd(a,b)>1||std::gcd(a,c)>1||std::gcd(b,c)>1) return false;
    if((a%2+b%2+c%2)!=2) return false;
    if(!(a%2)&&c%8!=1) return false;
    if(!(b%2)&&a%8!=1) return false;
    if(!(c%2)&&b%8!=7) return false;
    if(pow64(a,a+b)+pow64(b,b+c)!=pow64(c,c+a))return false;
    for(u64 p:{1000000007ULL,1000000009ULL,4294967291ULL})
        if((modpow(a,a+b,p)+modpow(b,b+c,p))%p!=modpow(c,c+a,p))return false;
    return true; // must verify any survivor by exact big-integer exponentiation
}

int main(int argc,char**argv) {
    int last=D;
    if(argc>1)last=std::atoi(argv[1]);
    assert(1<=last&&last<=D);
    build_logs();
    u64 pairs=0,probes=0,nearly=0,orientations=0,survivors=0;
#pragma omp parallel for schedule(dynamic,16) reduction(+:pairs,probes,nearly,orientations,survivors)
    for(int k=1;k<=last;k++) {
        int ml=std::max(2,(k+7)/8), mh=N-k;
        i128 T=ERR+delta(ml,k);
        // If a root with |Phi|<=delta exists, monotonicity requires
        // Phi(ml)<=delta and Phi(mh)>=-delta. These bound l.
        int l0=int(std::max(i128(1),ceil_div(tau(mh,k)-T,L[mh+k])));
        int l1=int(std::min(i128(mh-2),floor_div(tau(ml,k)+T,L[ml+k])));
        for(int l=l0;l<=l1;l++) {
            pairs++;
            int lo=std::max(ml,l+2),hi=mh;
            if(lo>hi)continue;
            // Locate a conservative first candidate. Only discard a lower
            // interval when true Phi(mid)<-delta, by monotonicity.
            int left=lo,right=hi+1;
            while(left<right) {
                int m=left+(right-left)/2;
                i128 f=phi(m,k,l); probes++;
                if(f < -T) left=m+1;
                else right=m;
            }
            // All integers below left are safely excluded, even if the
            // integer approximations to Phi themselves are not monotone.
            for(int m=left;m<=hi;m++) {
                i128 f=phi(m,k,l);probes++;
                if(f>T) break; // true Phi(m)>delta, hence so are later values
                i128 tm=ERR+delta(m,k);
                if(f < -tm || f > tm)continue;
                nearly++;
                // Order I: (a,b,c)=(m+k,m-l,m), gap k+l<=D, Phi>0.
                // Order II: (a,b,c)=(m-l,m,m+k), gap k<=D, Phi<0.
                // We need not decide the sign of a very small Phi.
                if(k+l<=D) {
                    orientations++;
                    if(test(m+k,m-l,m)) {
                        survivors++;
#pragma omp critical
                        std::cout<<"SURVIVOR "<<m+k<<" "<<m-l<<" "<<m<<"\n";
                    }
                }
                orientations++;
                if(test(m-l,m,m+k)) {
                    survivors++;
#pragma omp critical
                    std::cout<<"SURVIVOR "<<m-l<<" "<<m<<" "<<m+k<<"\n";
                }
            }
        }
    }
    std::cout<<"N="<<N<<" D="<<D<<" last="<<last<<" pairs="<<pairs
             <<" probes="<<probes<<" near="<<nearly<<" orientations="<<orientations
             <<" survivors="<<survivors<<"\n";
    return survivors?1:0;
}
