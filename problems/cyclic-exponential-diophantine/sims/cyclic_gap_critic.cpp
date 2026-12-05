// Independent gap-based exclusion for primitive cyclic triples, both signs.
// g++ -O3 -std=c++20 -fopenmp gap_sweep.cpp -o gap_sweep
// OMP_NUM_THREADS=4 ./gap_sweep
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string_view>
#include <vector>
#include <omp.h>
using U=uint64_t; using W=__uint128_t; using I=__int128_t;
constexpr unsigned B0=100000, B1=359999, DMAX=8355, EMAX=54525;
constexpr U Q=U(1)<<60;
struct Interval {U lo,hi;};
struct SignedInterval {I lo,hi;};
U ceildiv(W x,W y){return U(x/y+(x%y!=0));}
Interval atanh2(unsigned n,unsigned m){
    // 0 <= n/m <= 1/3. Interval arithmetic with outward rounding.
    U zl=U(W(n)*Q/m), zh=ceildiv(W(n)*Q,m);
    U zl2=U(W(zl)*zl/Q), zh2=ceildiv(W(zh)*zh,Q);
    U pl=zl, ph=zh, sl=0, sh=0;
    for(unsigned j=0;j<20;++j){
        sl+=pl/(2*j+1); sh+=ceildiv(ph,2*j+1);
        pl=U(W(pl)*zl2/Q); ph=ceildiv(W(ph)*zh2,Q);
    }
    // Tail < 1 unit: 2Q*(1/3)^41/(41*(1-1/9)) < 1.
    return {2*sl,2*sh+1};
}
std::vector<Interval> logs;
SignedInterval lam(unsigned b,unsigned d,unsigned e){
    unsigned a=b+d,c=b-e;
    return {I(a)*logs[c].lo-I(b)*logs[a].hi,
            I(a)*logs[c].hi-I(b)*logs[a].lo};
}
U pow64(U n,unsigned k){U v=1;while(k){if(k&1)v*=n;n*=n;k>>=1;}return v;}
// With fixed d,e, lambda'(b) <= (d+e)^2/(2*(b-e)^2)+d/(b+d).
// Both terms decrease in b; return an upper bound on Q times derivative.
U slope(unsigned b,unsigned d,unsigned e){
    U k=d+e,c=b-e;
    return ceildiv(W(Q)*k*k,W(2)*c*c)+ceildiv(W(Q)*d,b+d);
}
struct Stats {U ranges=0,gaps=0,jumps=0,near=0,eligible=0,pos=0,neg=0,nonprimitive=0;};
Stats one_d(unsigned d,bool bisect){
    Stats z;
    // At B0, lambda >= 1 rules out that e and every smaller gap.
    unsigned l=1,r=EMAX+1;
    while(l<r){unsigned m=l+(r-l)/2;if(lam(B0,d,m).lo>=I(Q))l=m+1;else r=m;}
    unsigned emin=l;
    // At B1, lambda <= -1 rules out that e and every larger gap.
    l=emin;r=EMAX+1;
    while(l<r){unsigned m=l+(r-l)/2;if(lam(B1,d,m).hi<=-I(Q))r=m;else l=m+1;}
    unsigned eend=l; if(emin>=eend)return z; ++z.ranges;
    unsigned b=B0;
    for(unsigned e=emin;e<eend;++e){
        // Both gaps even means the bases are all odd or all even.
        if(!(d&1)&&!(e&1))continue;
        ++z.gaps;
        U den=B0;if(e>=2)den*=B0;if(e>=3)den*=B0;
        U T=ceildiv(W(2)*Q,den);
        // All b below the cursor were excluded at a previous smaller e,
        // where lambda was larger and T was at least as large.
        if(bisect){
            unsigned lo=b,hi=B1+1;
            while(lo<hi){unsigned mid=lo+(hi-lo)/2;++z.jumps;if(lam(mid,d,e).hi<=-I(T))lo=mid+1;else hi=mid;}
            b=lo;
        }else while(b<=B1){
            I h=lam(b,d,e).hi;
            if(h>-I(T))break;
            U j=U((-h-I(T))/I(slope(b,d,e)))+1;
            ++z.jumps;
            if(j>B1-b){b=B1+1;break;}
            b+=unsigned(j);
        }
        if(b>B1)break; // all later e decrease lambda, so also impossible
        for(unsigned x=b;x<=B1;++x){
            auto v=lam(x,d,e);
            if(v.lo>=I(T))break;
            if(v.hi<=-I(T))continue;
            ++z.near;
            unsigned a=x+d,c=x-e;
            // Exactly one even base, with the appropriate sign's mod-8 condition.
            bool p=false,n=false;
            if(!(a&1)&&(x&1)&&(c&1)){p=x%8==1;n=x%8==7;}
            if((a&1)&&!(x&1)&&(c&1)){p=n=c%8==1;}
            if((a&1)&&(x&1)&&!(c&1)){p=a%8==7;n=a%8==1;}
            if(!p&&!n)continue;
            ++z.eligible;
            if(std::gcd(a,x)!=1||std::gcd(a,c)!=1||std::gcd(x,c)!=1){++z.nonprimitive;continue;}
            U A=pow64(a,x),B=pow64(x,c),C=pow64(c,a);
            if(p&&A+B==C){++z.pos;
                #pragma omp critical
                std::cout<<"POS SURVIVOR "<<a<<' '<<x<<' '<<c<<'\n';}
            if(n&&A==B+C){++z.neg;
                #pragma omp critical
                std::cout<<"NEG SURVIVOR "<<a<<' '<<x<<' '<<c<<'\n';}
        }
    }
    return z;
}
int main(int argc,char** argv){
    bool bisect=argc==2&&std::string_view(argv[1])=="--bisection";
    if(argc>1&&!bisect)return 2;
    double start=omp_get_wtime();
    logs.resize(B1+DMAX+1); auto l2=atanh2(1,3);
    assert(l2.hi < 3*(Q/4));
    #pragma omp parallel for schedule(static)
    for(unsigned x=1;x<logs.size();++x){unsigned k=std::bit_width(x)-1,h=1u<<k;auto z=atanh2(x-h,x+h);assert(k<=18 && z.hi<Q);logs[x]={k*l2.lo+z.lo,k*l2.hi+z.hi};}
    U ranges=0,gaps=0,jumps=0,near=0,eligible=0,pos=0,neg=0,nonprimitive=0;
    #pragma omp parallel for schedule(dynamic,16) reduction(+:ranges,gaps,jumps,near,eligible,pos,neg,nonprimitive)
    for(unsigned d=1;d<=DMAX;++d){auto s=one_d(d,bisect);ranges+=s.ranges;gaps+=s.gaps;jumps+=s.jumps;near+=s.near;eligible+=s.eligible;pos+=s.pos;neg+=s.neg;nonprimitive+=s.nonprimitive;}
    std::cout<<(bisect?"bisection ":"jump ")<<"b "<<B0<<".."<<B1<<" d "<<DMAX<<" e "<<EMAX<<" nonempty_d "<<ranges<<" gaps "<<gaps<<" jumps "<<jumps<<" near "<<near<<" parity_eligible "<<eligible<<" nonprimitive "<<nonprimitive<<" primitive_pos "<<pos<<" primitive_neg "<<neg<<" elapsed_seconds "<<omp_get_wtime()-start<<'\n';
    return pos||neg?1:0;
}
