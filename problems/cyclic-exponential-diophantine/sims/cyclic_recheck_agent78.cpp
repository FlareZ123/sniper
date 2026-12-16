// Independent directed-rounding interval sweep, Agent78, 2026-12-05.
// g++ -O3 -march=native -std=c++20 -fopenmp ...
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <array>
#include <omp.h>
using U=uint64_t;using W=__uint128_t;using I=__int128_t;
constexpr U Q=U(1)<<59;
constexpr unsigned MAX_B=359999;
struct Bound{U lo,hi;};
U ceildiv(W x,U y){return U(x/y+(x%y!=0));}
// 2atanh(r), r=num/den, with 24 terms; tail * Q < 1 on [0,1/3].
Bound atanh_interval(unsigned num,unsigned den){
    const U zl=U(W(num)*Q/den),zh=ceildiv(W(num)*Q,den);
    const U rl=U(W(zl)*zl/Q),rh=ceildiv(W(zh)*zh,Q);
    U pl=zl,ph=zh,sl=0,sh=0;
    for(unsigned j=0;j<24;++j){sl+=pl/(2*j+1);sh+=ceildiv(ph,2*j+1);pl=U(W(pl)*rl/Q);ph=ceildiv(W(ph)*rh,Q);}
    return {2*sl,2*sh+1};
}
Bound log_interval(unsigned n,Bound l2){unsigned k=std::bit_width(n)-1,h=1u<<k;Bound z=atanh_interval(n-h,n+h);return {k*l2.lo+z.lo,k*l2.hi+z.hi};}
unsigned cap(unsigned b){return b<7?2*b*b:2*b*(std::bit_width(b)+1);}
U pow64(U n,unsigned k){U z=1;while(k){if(k&1)z*=n;n*=n;k>>=1;}return z;}
struct Result{U pairs=0,near=0,modpass=0,nonprimitive=0,skips=0;};
Result scan(unsigned b,unsigned astep,unsigned ares,unsigned cfirst,unsigned cstep,const std::vector<Bound>& logs){
    Result out;
    unsigned a=b+1+(ares+astep-(b+1)%astep)%astep;
    const unsigned hi=cap(b);
    for(unsigned c=cfirst;c>=2;){
        ++out.pairs;
        if(c==2 && a<=2*b)a=2*b+1+(ares+astep-(2*b+1)%astep)%astep;
        const unsigned e=b-c;
        // Tail of lambda: Q/b^e; as soon as b^e>Q, ceil is 1.
        U den=1;for(unsigned i=0;i<e&&den<=Q;++i){if(den>Q/b){den=Q+1;break;}den*=b;}
        const U T=ceildiv(Q,den);
        const Bound lc=logs[c];
        // Monotone lower cursor: bound increase in Q lambda by step*Q log(c).
        while(a<=hi){
            I H=I(a)*lc.hi-I(b)*logs[a].lo;
            if(H>0)break;
            U jump=U((-H)/(I(lc.hi)*astep))+1;
            if(jump>1)++out.skips;
            if(jump>(hi-a)/astep){a=hi+1;break;}
            a+=unsigned(jump)*astep;
        }
        for(unsigned x=a;x<=hi;x+=astep){
            I L=I(x)*lc.lo-I(b)*logs[x].hi,H=I(x)*lc.hi-I(b)*logs[x].lo;
            if(L>=I(T))break;
            if(H<=0)continue;
            ++out.near;
            U res=pow64(x,b)+pow64(b,c)-pow64(c,x);
            bool primitive=std::gcd(x,b)==1 && std::gcd(x,c)==1 && std::gcd(b,c)==1;
            #pragma omp critical
            std::cout<<"CANDIDATE "<<x<<' '<<b<<' '<<c<<" residue="<<res<<" primitive="<<primitive<<'\n';
            if(res!=0)continue;
            if(!primitive){++out.nonprimitive;continue;}
            ++out.modpass;
        }
        if(c<cstep+2)break;c-=cstep;
    }
    return out;
}
int main(int argc,char**argv){
    if(argc!=3)return 2;unsigned first=std::atoi(argv[1]),last=std::atoi(argv[2]);
    if(first<3||last<first||last>MAX_B)return 2;
    double start=omp_get_wtime();unsigned nmax=0;for(unsigned b=first;b<=last;++b)nmax=std::max(nmax,cap(b));std::vector<Bound> logs(nmax+1);
    auto l2=atanh_interval(1,3);U maxwidth=0;
    #pragma omp parallel for reduction(max:maxwidth) schedule(static)
    for(unsigned n=1;n<=nmax;++n){logs[n]=log_interval(n,l2);maxwidth=std::max(maxwidth,logs[n].hi-logs[n].lo);}
    std::cerr<<"integer directed logs "<<nmax<<" maxwidth "<<maxwidth<<" prepared "<<omp_get_wtime()-start<<"s\n";
    U pairs=0,near=0,modpass=0,nonprimitive=0,skips=0;
    #pragma omp parallel for reduction(+:pairs,near,modpass,nonprimitive,skips) schedule(dynamic,32)
    for(unsigned b=first;b<=last;++b){
        Result x,y;
        if(b&1){x=scan(b,8,7,b-1,2,logs);if(b%8==1)y=scan(b,2,0,b-2,2,logs);}
        else if(b>=10){x=scan(b,2,1,b-1-(b-2)%8,8,logs);}
        pairs+=x.pairs+y.pairs;near+=x.near+y.near;modpass+=x.modpass+y.modpass;nonprimitive+=x.nonprimitive+y.nonprimitive;skips+=x.skips+y.skips;
    }
    std::cout<<"range "<<first<<' '<<last<<" pairs "<<pairs<<" interval_candidates "<<near<<" primitive_modpass "<<modpass<<" nonprimitive_modpass "<<nonprimitive<<" skips "<<skips<<" elapsed_seconds "<<omp_get_wtime()-start<<'\n';
    return modpass?1:0;
}
