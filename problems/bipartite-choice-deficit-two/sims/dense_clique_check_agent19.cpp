#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <algorithm>
using U = unsigned __int128;
using I = std::uint64_t;
// Represents exactly m*2^e; rounded down for recurrence and up for target.
struct Num { I m=0; int e=0; };
static constexpr unsigned K=32;
static constexpr I LIM=I(1)<<K;
int bits(U v) {
    I hi=I(v>>64), lo=I(v);
    if(hi) return 128-__builtin_clzll(hi);
    if(lo) return 64-__builtin_clzll(lo);
    return 0;
}
Num norm(U v, int e, bool up=false) {
    if(!v) return {};
    int s=std::max(0,bits(v)-int(K));
    if(s) {
        U q=v>>s;
        if(up && (q<<s)!=v) ++q;
        v=q; e+=s;
        if(v==LIM){ v>>=1; ++e; }
    }
    assert(v<LIM && e>=0);
    return {I(v),e};
}
Num mul(Num a,U b,bool up=false) {
    if(!a.m || !b) return {};
    assert(bits(b)+bits(a.m)<=128);
    return norm(U(a.m)*b,a.e,up);
}
Num add_lower(const std::array<Num,5>& terms) {
    int e=0;
    for(auto a:terms) if(a.m) e=std::max(e,a.e);
    U v=0;
    for(auto a:terms) if(a.m && e-a.e<int(K)) v+=a.m>>(e-a.e);
    return norm(v,e);
}
bool ge(Num a,Num b) {
    if(!b.m) return true;
    if(!a.m) return false;
    int ba=bits(a.m)+a.e,bb=bits(b.m)+b.e;
    if(ba!=bb) return ba>bb;
    if(a.e>=b.e) return (U(a.m)<<(a.e-b.e))>=b.m;
    return a.m>=(U(b.m)<<(b.e-a.e));
}
Num rec(int n,int a) {
    // Lower bound on D^m W_m at fixed n and interval [a/100,(a+1)/100].
    const U D=100*U(n-1), B=(99-a)*U(n-1), A=a;
    const U A2=A*A,A3=A2*A,A4=A3*A;
    std::array<Num,5> f{}; f[0]={1,0};
    for(int m=1;m<=n;++m){
        std::array<Num,5> t{};
        t[0]=mul(f[(m-1)%5],B);
        if(m>=2)t[1]=mul(f[(m-2)%5],D*A*(m-1));
        if(m>=3)t[2]=mul(f[(m-3)%5],D*A2*3*(m-1)*(m-2)/2);
        if(m>=4)t[3]=mul(f[(m-4)%5],D*A3*4*(m-1)*(m-2)*(m-3)/6);
        if(m>=5)t[4]=mul(f[(m-5)%5],D*A4*5*(m-1)*(m-2)*(m-3)*(m-4)/24);
        f[m%5]=add_lower(t);
    }
    return f[n%5];
}
int main(int argc,char**argv){
    int lo=argc>1?std::stoi(argv[1]):2, hi=argc>2?std::stoi(argv[2]):3299;
    if(lo<2 || hi>3299 || lo>hi)throw std::runtime_error("invalid range");
    std::uint64_t count=0;
    for(int n=lo;n<=hi;++n){
        // 41D/50=82(n-1) is an integer; maintain an upper bound.
        Num target{1,0};for(int m=0;m<n;++m)target=mul(target,82*U(n-1),true);
        for(int a=39;a<100;++a){
            Num lower=rec(n,a);
            if(!ge(lower,target)){
                std::cerr<<"FAIL n="<<n<<" a="<<a<<" lower="<<lower.m<<"*2^"<<lower.e<<" target="<<target.m<<"*2^"<<target.e<<'\n';return 1;
            }
            ++count;
        }
        if(n%250==0)std::cout<<"through "<<n<<" comparisons="<<count<<std::endl;
    }
    std::cout<<"PASS n="<<lo<<".."<<hi<<" intervals="<<count<<'\n';
}
