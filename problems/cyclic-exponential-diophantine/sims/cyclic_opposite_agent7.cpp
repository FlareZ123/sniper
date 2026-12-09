// Opposite-sign integer-only cyclic Diophantine exclusion (Agent 7).
// g++ -O3 -march=native -fopenmp -std=c++20 cyclic_opposite_agent7.cpp -o cyclic_opposite
// OMP_NUM_THREADS=4 ./cyclic_opposite FIRST LAST
// Every log interval and modular comparison is exact integer arithmetic.
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <omp.h>
using U=uint64_t;using W=__uint128_t;using I=__int128_t;
constexpr unsigned MAX_B=359999;
constexpr U Q=U(1)<<56;
// 2atanh(num/den), 0<=num/den<=1/3, scaled by Q. Error < 120.
U atanh_lower(unsigned num,unsigned den){
    const U z=U((W(num)*Q)/den),z2=U(W(z)*z/Q);
    U p=z,s=0;
    for(unsigned j=0;j<20;++j){s+=p/(2*j+1);p=U(W(p)*z2/Q);}
    return 2*s;
}
U log_lower(unsigned n,U l2){unsigned k=std::bit_width(n)-1,h=1u<<k;return k*l2+atanh_lower(n-h,n+h);}
// Error bound: atanh error < 120, k<=24, hence <=3000 units.
constexpr U E=3000;
U pow64(U n,unsigned k){U z=1;while(k){if(k&1)z*=n;n*=n;k>>=1;}return z;}
unsigned cap(unsigned b){return b<7?2*b*b:2*b*(std::bit_width(b)+1);}
struct Result{U pairs=0,near=0,modpass=0,nonprimitive=0,skips=0;};
// At fixed b, scan c downwards. a increases; no approximate operations.
// A real solution has -2*b^{-(b-c)}<lambda=a ln c-b ln a<0.
// Use a conservative integer upper bound T>=2Q*b^{-e}.
// The two log inequalities give L<=Q*lambda<=H.
// If H<=-T, even later smaller c cannot rescue a. If L>=0, even larger
// a at this c cannot rescue it. Strict monotonicity on the retained domain.
Result scan(unsigned b,unsigned astep,unsigned ares,unsigned cfirst,unsigned cstep,const std::vector<U>& logs){
    Result out;
    unsigned a=b+1+(ares+astep-(b+1)%astep)%astep;
    const unsigned hi=cap(b);
    for(unsigned c=cfirst;c>=2;){
        ++out.pairs;
        if(c==2 && a<=2*b)a=2*b+1+(ares+astep-(2*b+1)%astep)%astep;
        const unsigned e=b-c;
        // Bound by b^-min(e,3), but use integer ceilings throughout.
        U den=U(b);if(e>=2)den*=b;if(e>=3)den*=b;
        const U T=(2*Q+den-1)/den;
        const U lc=logs[c];
        while(a<=hi){
            I v=I(a)*lc-I(b)*logs[a];
            I H=v+I(a)*E;
            if(H>-I(T))break;
            // lambda'<=ln c<14 for c<=MAX_B. Skip only a's whose
            // upper bound remains <=-T. j=1 always safe (current a).
            U jump=U((-H-I(T))/(I(14)*Q*astep))+1;
            if(jump>1)++out.skips;
            if(jump>(hi-a)/astep){a=hi+1;break;}
            a+=unsigned(jump)*astep;
        }
        for(unsigned x=a;x<=hi;x+=astep){
            I v=I(x)*lc-I(b)*logs[x],L=v-I(b)*E,H=v+I(x)*E;
            if(L>=0)break;
            if(H<=-I(T))continue;
            ++out.near;
            if(pow64(x,b)!=pow64(b,c)+pow64(c,x))continue;
            if(std::gcd(x,b)!=1 || std::gcd(x,c)!=1 || std::gcd(b,c)!=1){++out.nonprimitive;continue;}
            ++out.modpass;
            #pragma omp critical
            std::cout<<"SURVIVOR "<<x<<' '<<b<<' '<<c<<'\n';
        }
        if(c<cstep+2)break;c-=cstep;
    }
    return out;
}
int main(int argc,char**argv){
    if(argc!=3)return 2;unsigned first=std::atoi(argv[1]),last=std::atoi(argv[2]);
    if(first<3||last<first||last>MAX_B)return 2;
    double start=omp_get_wtime();unsigned nmax=cap(last);std::vector<U> logs(nmax+1);
    U l2=atanh_lower(1,3);
    #pragma omp parallel for schedule(static)
    for(unsigned n=1;n<=nmax;++n)logs[n]=log_lower(n,l2);
    std::cerr<<"integer logs "<<nmax<<" prepared "<<omp_get_wtime()-start<<"s\n";
    U pairs=0,near=0,modpass=0,nonprimitive=0,skips=0;
    #pragma omp parallel for reduction(+:pairs,near,modpass,nonprimitive,skips) schedule(dynamic,32)
    for(unsigned b=first;b<=last;++b){
        Result x,y;
        if(b&1){x=scan(b,8,1,b-1,2,logs);if(b%8==7)y=scan(b,2,0,b-2,2,logs);}
        else if(b>=10){x=scan(b,2,1,b-1-(b-2)%8,8,logs);}
        pairs+=x.pairs+y.pairs;near+=x.near+y.near;modpass+=x.modpass+y.modpass;nonprimitive+=x.nonprimitive+y.nonprimitive;skips+=x.skips+y.skips;
    }
    std::cout<<"range "<<first<<' '<<last<<" pairs "<<pairs<<" interval_candidates "<<near<<" primitive_modpass "<<modpass<<" nonprimitive_modpass "<<nonprimitive<<" skips "<<skips<<" elapsed_seconds "<<omp_get_wtime()-start<<'\n';
    return modpass?1:0;
}
