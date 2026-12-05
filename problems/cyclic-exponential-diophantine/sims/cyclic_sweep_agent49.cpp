// Rigorous exhaustive cyclic exponential Diophantine search.
// g++ -O3 -march=native -fopenmp -fno-fast-math -ffp-contract=off -std=c++20 cyclic_sweep_agent49.cpp -o cyclic_sweep
// Usage: ./cyclic_sweep FIRST_B LAST_B ; 3 <= FIRST_B <= LAST_B <= 600000.
// No assumptions about library log/exp accuracy. Logs are enclosed via exact
// uint128 fixed-point atanh series; all floating arithmetic is IEEE binary64.
// Candidate rejection is exact integer mod 2^64 and the primitive theorem.
#include <algorithm>
#include <bit>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
#include <omp.h>
using U = uint64_t;
using W = __uint128_t;
static constexpr double eps=0x1p-17;
static constexpr int limit=600000;

static U fixed_log(unsigned num,unsigned den){
    const U q=U((W(num)<<64)/den);
    const U q2=U(W(q)*q>>64);
    U p=q,s=0;
    for(unsigned j=0;j<20;++j){s+=p/(2*j+1);p=U(W(p)*q2>>64);}
    return 2*s;
}
static double to_log(unsigned n,U ln2){
    const unsigned k=std::bit_width(n)-1;
    const unsigned h=1u<<k;
    W z=W(k)*ln2+fixed_log(n-h,n+h);
    return double(U(z>>64))+std::ldexp(double(U(z)),-64);
}
static U pow64(U a,unsigned e){U z=1;while(e){if(e&1)z*=a;a*=a;e>>=1;}return z;}
struct Counts{U pairs=0,checked=0,modpass=0,nonprimitive=0,jumps=0;};
static inline double diff(int a,int b,double lc,const std::vector<double>& logs){
    return double(a)*lc-double(b)*logs[a];
}
static inline int first_above(int x,int step,int rem){return x+1+(rem-(x+1)%step+step)%step;}
static Counts scan(int b,int amin_step,int amin_rem,int cstart,int cstep,int cap,const std::vector<double>& logs){
    Counts counts;
    int a=first_above(b,amin_step,amin_rem);
    const double u=std::ldexp(1.0,-(int(std::bit_width(unsigned(b)))-1));
    for(int c=cstart;c>=2;c-=cstep){
        ++counts.pairs;
        if(c==2)a=std::max(a,first_above(2*b,amin_step,amin_rem));
        const double lc=logs[c];
        const double Ubound=(b-c==1?u:(b-c==2?u*u:u*u*u));
        if(a>cap)continue;
        double d=diff(a,b,lc,logs);
        while(d < -eps){
            int jump=std::max(1,int((-d)/(64*amin_step)));
            if(jump>1)++counts.jumps;
            if(jump>(cap-a)/amin_step){a=cap+1;break;}
            a+=jump*amin_step;
            d=diff(a,b,lc,logs);
        }
        if(a>cap)continue;
        if(d>Ubound+eps)continue;
        for(int x=a;x<=cap;x+=amin_step){
            double dx=(x==a?d:diff(x,b,lc,logs));
            if(dx>Ubound+eps)break;
            if(dx < -eps)continue;
            ++counts.checked;
            if(pow64(x,b)+pow64(b,c)==pow64(c,x)){
                if(std::gcd(x,b)!=1 || std::gcd(x,c)!=1 || std::gcd(b,c)!=1){++counts.nonprimitive;continue;}
                ++counts.modpass;
                #pragma omp critical
                std::cout << "MODPASS " << x << ' ' << b << ' ' << c << '\n';
            }
        }
    }
    return counts;
}
static int cap_for_b(int b){
    return b>=7?2*b*int(std::bit_width(unsigned(b-1))):2*b*b;
}
int main(int argc,char** argv){
    static_assert(std::numeric_limits<double>::is_iec559 && std::numeric_limits<double>::digits==53);
    if(argc!=3){std::cerr<<"usage: "<<argv[0]<<" FIRST_B LAST_B\n";return 2;}
    const int first=std::atoi(argv[1]),last=std::atoi(argv[2]);
    if(first<3||last<first||last>limit){std::cerr<<"bad bounds\n";return 2;}
    if(std::fesetround(FE_TONEAREST)){std::cerr<<"cannot set rounding\n";return 2;}
    int cap=std::max(72,cap_for_b(last));
    std::vector<double> logs(cap+1);
    const U ln2=fixed_log(1,3);
    const double t0=omp_get_wtime();
    #pragma omp parallel for schedule(static)
    for(int n=1;n<=cap;++n)logs[n]=to_log(n,ln2);
    std::cerr<<"logs up to "<<cap<<" prepared in "<<(omp_get_wtime()-t0)<<"s\n";
    U pairs=0,checked=0,modpass=0,nonprimitive=0,jumps=0;
    #pragma omp parallel for reduction(+:pairs,checked,modpass,nonprimitive,jumps) schedule(dynamic,32)
    for(int b=first;b<=last;++b){
        Counts x,y;
        const int capb=cap_for_b(b);
        if(b&1){
            x=scan(b,8,7,b-1,2,capb,logs);
            if(b%8==1)y=scan(b,2,0,b-2,2,capb,logs);
        }else{
            x=scan(b,2,1,b-1-(b-2)%8,8,capb,logs);
        }
        pairs+=x.pairs+y.pairs;checked+=x.checked+y.checked;
        modpass+=x.modpass+y.modpass;nonprimitive+=x.nonprimitive+y.nonprimitive;jumps+=x.jumps+y.jumps;
    }
    std::cout<<"range "<<first<<' '<<last<<" pairs "<<pairs<<" interval_candidates "<<checked<<" primitive_modpass "<<modpass<<" nonprimitive_modpass "<<nonprimitive<<" jumps "<<jumps<<" elapsed_seconds "<<std::fixed<<std::setprecision(3)<<omp_get_wtime()-t0<<'\n';
    return modpass?1:0;
}
