#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;
using u64 = uint64_t;
using i64 = int64_t;

struct Parities { int first; int second; };

static u64 isqrt_u64(u64 n) {
    u64 x = (u64)sqrt((long double)n);
    while ((x + 1) <= n / (x + 1)) ++x;
    while (x > n / x) --x;
    return x;
}
static i64 floor_div(i64 a, i64 b) {
    i64 q = a / b, r = a % b;
    if (r != 0 && ((r > 0) != (b > 0))) --q;
    return q;
}
static i64 inv_mod(i64 a, i64 m) {
    i64 t = 0, nt = 1, r = m, nr = a % m;
    while (nr) {
        i64 q = r / nr;
        i64 z = t - q * nt; t = nt; nt = z;
        z = r - q * nr; r = nr; nr = z;
    }
    if (r != 1) throw runtime_error("non-coprime CRT moduli");
    t %= m; if (t < 0) t += m;
    return t;
}
static vector<pair<u64,int>> factor(u64 n, const vector<uint32_t>& spf) {
    vector<pair<u64,int>> f;
    while (n > 1) {
        u64 p = spf[n]; int e = 0;
        do { n /= p; ++e; } while (n > 1 && n % p == 0);
        f.push_back({p,e});
    }
    return f;
}
static vector<u64> even_root_classes(u64 a, u64 T, const vector<uint32_t>& spf) {
    vector<u64> roots{0};
    u64 mod = 1;
    for (auto [p,e] : factor(a,spf)) {
        u64 pe = 1;
        for (int j=0;j<e;++j) pe *= p;
        i64 inv = inv_mod((i64)(mod % pe),(i64)pe);
        u64 tp = T % pe, tm = (pe - tp) % pe;
        vector<u64> next;
        next.reserve(roots.size()*2);
        for (u64 r : roots) {
            for (u64 target : {tp,tm}) {
                i64 diff = ((i64)target - (i64)(r % pe)) % (i64)pe;
                if (diff < 0) diff += pe;
                u64 t = ((u64)diff * (u64)inv) % pe;
                next.push_back(r + mod*t);
            }
        }
        roots.swap(next);
        mod *= pe;
    }
    for (u64& r : roots) if (r & 1) r += a;
    return roots;
}
static int interval_parity(u64 a, const vector<u64>& roots, i64 L, i64 U) {
    if (L & 1) ++L;
    if (U & 1) --U;
    if (L > U) return 0;
    i64 q = (i64)(2*a), total = 0;
    for (u64 s0 : roots) {
        i64 s = (i64)s0;
        total += floor_div(U-s,q) - floor_div(L-1-s,q);
    }
    return (int)(total & 1);
}
static Parities fast_parities(u64 T) {
    u64 M = T*T;
    vector<uint32_t> spf(T);
    for (u64 i=0;i<T;++i) spf[i]=(uint32_t)i;
    for (u64 p=2;p*p<T;++p) if (spf[p]==p)
        for (u64 j=p*p;j<T;j+=p) if (spf[j]==j) spf[j]=(uint32_t)p;
    int first=0, second=0;
    for (u64 a=1;a<T;a+=2) {
        auto roots=even_root_classes(a,T,spf);
        i64 L1=(i64)((3*a+1)/2); if (L1&1) ++L1;
        u64 ymax=isqrt_u64(4*M-a*a-1);
        i64 target=(i64)((4-(a%4))%4);
        i64 yy=(i64)ymax;
        i64 delta=(yy-target)%4; if (delta<0) delta+=4;
        yy-=delta;
        i64 U1=yy<0 ? -1 : (yy+(i64)a)/2;
        int s1=interval_parity(a,roots,L1,U1);

        i64 L2=L1;
        if (M>=a*a) L2=max(L2,(i64)isqrt_u64(M-a*a)+1);
        i64 U2=(i64)isqrt_u64(M+a*a-1);
        int s2i=interval_parity(a,roots,L2,U2);

        int s2ii=0;
        if (M>=a*a) {
            i64 L3=(i64)((a+1)/2); if (L3&1) ++L3;
            i64 r=(i64)isqrt_u64(M-a*a);
            i64 U3=min({(i64)a-1,r,2*(i64)a-r-1});
            s2ii=interval_parity(a,roots,L3,U3);
        }
        first ^= s1;
        second ^= (s2i ^ s2ii);
    }
    return {first,second};
}
static Parities direct_parities(unsigned m) {
    u64 M=1ULL<<m, T=isqrt_u64(M);
    int first=0, second=0;
    for (u64 v=1;v<T;v+=2) {
        u64 N=M-v*v;
        for (u64 a=1;a<=isqrt_u64(N);a+=2) if (N%a==0) {
            bool s1=(a<=2*v && 2*M>2*v*v+2*a*v+a*a);
            bool s2=(v*v+2*a*v<M && v*v+2*a*a<=M+2*a*v && M<v*v+2*a*a+2*a*v);
            first ^= (int)s1;
            second ^= (int)s2;
        }
    }
    return {first,second};
}
static int direct_B(unsigned m) {
    u64 M=1ULL<<m, T=isqrt_u64(M);
    int total=0;
    for (u64 t=1;t<T;t+=2) {
        u64 N=M-t*t;
        for (u64 a=1;a<=isqrt_u64(N);a+=2) if (N%a==0) {
            u64 b=N/a;
            if (a<b && (a%4)!=(t%4)) total^=1;
        }
    }
    return total;
}
int main(int argc,char**argv) {
    unsigned kmax=25;
    if(argc>1) kmax=(unsigned)stoul(argv[1]);
    for(unsigned k=2;k<=kmax;++k) {
        u64 T=1ULL<<k;
        Parities f=fast_parities(T);
        if(k<=13) {
            Parities d=direct_parities(2*k);
            int b=direct_B(2*k);
            if(f.first!=d.first || f.second!=d.second || (f.first^f.second)!=b) {
                cerr<<"MISMATCH k="<<k<<" fast="<<f.first<<","<<f.second
                    <<" direct="<<d.first<<","<<d.second<<"\n";
                return 1;
            }
        }
        cout<<k<<" "<<T<<" "<<f.first<<" "<<f.second<<" "<<(f.first^f.second)<<"\n";
    }
}
