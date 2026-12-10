#ifndef SNIPER_SCHUR106_HPP
#define SNIPER_SCHUR106_HPP
// Independent, integer-only strict Hurwitz test via the unit-disk Schur recursion.
// Ascending coefficients; degrees <= 21, total coefficient sum <= 2^21.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <vector>
#include <gmpxx.h>
namespace schur106 {
using I=__int128_t;
using U=__uint128_t;
using Z=int64_t;
constexpr int N=22, PREC=45;
struct Bound { I lo, hi; };
struct Small { Z lo, hi; };
inline I mag(I x){return x<0?-x:x;}
inline int bitlen(U x){uint64_t hi=uint64_t(x>>64);return hi?128-__builtin_clzll(hi):(x?64-__builtin_clzll(uint64_t(x)):0);}
inline I floor2(I x,int s){assert(0<=s&&s<120);if(!s)return x;return x>=0?I(U(x)>>s):-I((U(-x)+(U(1)<<s)-1)>>s);}
inline I ceil2(I x,int s){return -floor2(-x,s);}
inline Bound prod(Small a,Small b){
    I p=I(a.lo)*b.lo,q=I(a.lo)*b.hi,r=I(a.hi)*b.lo,s=I(a.hi)*b.hi;
    return {std::min(std::min(p,q),std::min(r,s)),std::max(std::max(p,q),std::max(r,s))};
}
inline void normalize(const Bound *b,Small *a,int len){
    I mx=0;for(int j=0;j<len;++j){assert(b[j].lo<=b[j].hi);mx=std::max(mx,std::max(mag(b[j].lo),mag(b[j].hi)));}
    int shift=std::max(0,bitlen(U(mx))-PREC);
    for(int j=0;j<len;++j){I l=floor2(b[j].lo,shift),u=ceil2(b[j].hi,shift);assert(l>=-(I(1)<<PREC)&&u<=(I(1)<<PREC));a[j]={Z(l),Z(u)};}
}
struct Transform {
    Z coeff[N][N][N]{};
    Transform(){
        Z bin[N][N]{};for(int n=0;n<N;++n){bin[n][0]=bin[n][n]=1;for(int k=1;k<n;++k)bin[n][k]=bin[n-1][k-1]+bin[n-1][k];}
        for(int d=0;d<N;++d)for(int i=0;i<=d;++i)for(int a=0;a<=i;++a)for(int b=0;b<=d-i;++b)
            coeff[d][a+b][i]+=((i-a)&1?-1:1)*bin[i][a]*bin[d-i][b];
    }
};
inline std::vector<Z> transform(const Z*p,int d){
    assert(0<=d&&d<N&&p[d]>0);Z sum=0;for(int i=0;i<=d;++i){assert(p[i]>=0);sum+=p[i];}assert(sum<=(1LL<<21));
    static const Transform mat;std::vector<Z> q(d+1);
    for(int j=0;j<=d;++j){I s=0;for(int i=0;i<=d;++i)s+=I(mat.coeff[d][j][i])*p[i];assert(mag(s)<(I(1)<<43));q[j]=Z(s);}
    assert(q.back()==sum);return q;
}
// Returns 1 for certified stable, -1 for certified not strictly stable, 0 for uncertain.
inline int interval(const std::vector<Z>&q){
    Small a[N];Bound b[N];int d=int(q.size())-1;for(int j=0;j<=d;++j)b[j]={q[j],q[j]};normalize(b,a,d+1);
    while(d>0){
        I upper=std::max(mag(a[0].lo),mag(a[0].hi));
        I lower=(a[0].lo<=0&&a[0].hi>=0)?0:std::min(mag(a[0].lo),mag(a[0].hi));
        I leadlo=(a[d].lo<=0&&a[d].hi>=0)?0:std::min(mag(a[d].lo),mag(a[d].hi));
        I leadhi=std::max(mag(a[d].lo),mag(a[d].hi));
        if(lower>=leadhi && leadhi>0)return -1;
        if(upper>=leadlo)return 0;
        if(a[0].lo==0&&a[0].hi==0){for(int j=0;j<d;++j)a[j]=a[j+1];--d;continue;}
        for(int j=0;j<d;++j){auto x=prod(a[d],a[j+1]),y=prod(a[0],a[d-j-1]);b[j]={x.lo-y.hi,x.hi-y.lo};}
        normalize(b,a,d--);
    }
    return (a[0].lo>0||a[0].hi<0)?1:0;
}
inline bool exact(const std::vector<Z>&q){
    std::vector<mpz_class>a;for(Z v:q)a.emplace_back(static_cast<long>(v));
    while(a.size()>1){int d=int(a.size())-1;const mpz_class h=a.back(),l=a.front();if(abs(l)>=abs(h))return false;
        if(l==0){a.erase(a.begin());continue;}
        std::vector<mpz_class>b(d);mpz_class g=0;
        for(int j=0;j<d;++j){b[j]=h*a[j+1]-l*a[d-j-1];mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),b[j].get_mpz_t());}
        assert(g>0);if(g!=1)for(auto&v:b){assert(mpz_divisible_p(v.get_mpz_t(),g.get_mpz_t()));mpz_divexact(v.get_mpz_t(),v.get_mpz_t(),g.get_mpz_t());}a.swap(b);
    }return a[0]!=0;
}
inline long long fallback=0,interval_passes=0,interval_rejects=0;
inline bool stable(const Z*p,int d){auto q=transform(p,d);int x=interval(q);if(x==1){++interval_passes;return true;}if(x==-1){++interval_rejects;return false;}++fallback;return exact(q);}
}
#endif
