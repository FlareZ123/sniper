// Exact primitive-form lifting for S_n = sum_{u odd>0, u^2<2^n} d(2^n-u^2).
// The proof of exhaustive, disjoint generation is in dyadic-run-lift-agent27.md.
// C++17; no factoring, no floating point. Signed 64-bit arithmetic is safe for n<=60.
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>
using I = std::int64_t;
using U = std::uint64_t;
struct Form { I u,a,b; };
struct Counts { U vertices=0, S=0, E=0, sources=0, sinks=0; };
std::vector<Counts> cnt;
int limit;
void visit(int n, Form f) {
    auto &c=cnt[n];
    ++c.vertices;
    c.S += f.u>0 && (f.u&1);
    I d=f.a+2*f.u-f.b, e=f.a-2*f.u-f.b;
    c.sources += e==0; c.sinks += d==0;
    c.E += (d<0 && (f.a&1)==0 && e>=0)
        || (d>0 && (f.b&1)==0 && e<=0);
    if (n+2>limit) return;
    if (f.a&1) {
        Form z{2*f.u,f.a,4*f.b};
        visit(n+2,z);
        I b=z.b-z.a-2*z.u;
        if(b>0) visit(n+2,{z.u+z.a,z.a,b});
    }
    if(f.b&1) {
        Form z{2*f.u,4*f.a,f.b};
        visit(n+2,z);
        I a=z.a+2*z.u-z.b;
        if(a>0) visit(n+2,{z.u-z.b,a,z.b});
    }
}
int main(int argc,char**argv){
    limit=argc>1?std::atoi(argv[1]):40;
    if(limit<2||limit>60) throw std::invalid_argument("2 <= max exponent <= 60");
    cnt.resize(limit+1);
    for(Form f: {Form{-1,1,1},Form{0,1,2},Form{0,2,1},Form{1,1,1}}) visit(1,f);
    for(Form f: {Form{-1,1,3},Form{-1,3,1},Form{0,1,4},Form{0,4,1},
                 Form{1,1,3},Form{1,3,1}}) visit(2,f);
    for(int n=4;n<=limit;n+=2){
        I L=I(1)<<(n/2);
        for(I a=1;a<2*L;a+=2) visit(n,{a-L,a,2*L-a});
    }
    std::cout<<"n vertices S S_mod8 even_runs sources sinks\n";
    for(int n=1;n<=limit;++n){
        auto c=cnt[n];
        if(n>=3){
            U boundary=n%2?0:(U(1)<<(n/2-1));
            if(c.S!=2*cnt[n-2].S+cnt[n-2].E+boundary)
                throw std::logic_error("run recurrence mismatch");
        }
        if(n>=2 && c.S%4!=2) throw std::logic_error("known mod4 mismatch");
        std::cout<<n<<' '<<c.vertices<<' '<<c.S<<' '<<c.S%8<<' '<<c.E<<' '
                 <<c.sources<<' '<<c.sinks<<'\n';
    }
    std::cout<<"violating window starts (finite evidence only):";
    for(int n=4;n+16<=limit;++n){
        U s=0; for(int i=1;i<=8;++i)s+=cnt[n+2*i].S;
        if(s%8)std::cout<<' '<<n;
    }
    std::cout<<'\n';
}
