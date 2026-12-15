// Exact interval certificate for MO 518495 fixed-root derivative rows.
// g++ -O3 -std=c++17 fixed_root_certificate.cpp -o cert
// ./cert 128 4 10000000
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using I = __int128_t;
using U = __uint128_t;
constexpr I SCALE = I(1) << 80;
constexpr I LIMIT = I(1) << 120;
I floordiv(I a, int d) { assert(d > 0); I q = a / d, r = a % d; return q - (r < 0); }
I ceildiv(I a, int d) { assert(d > 0); I q = a / d, r = a % d; return q + (r > 0); }
struct Interval { I lo = 0, hi = 0; };
void check(Interval v) { if (v.lo > v.hi || v.lo <= -LIMIT || v.hi >= LIMIT) std::abort(); }
std::string decimal(I x) {
    if (!x) return "0";
    bool neg = x < 0; U u = neg ? U(-x) : U(x);
    std::string s; while(u) { s.push_back(char('0'+u%10)); u/=10; }
    if(neg) s.push_back('-');
    std::reverse(s.begin(),s.end()); return s;
}
std::vector<int> primes_upto(int X) {
    std::vector<bool> composite(X+1, false); composite[0]=composite[1]=true;
    for (int p=2; p<=X/p; ++p) if(!composite[p])
        for (int64_t j=int64_t(p)*p; j<=X; j+=p) composite[j]=true;
    std::vector<int> p;
    for(int j=2;j<=X;++j) if(!composite[j]) p.push_back(j);
    return p;
}
void multiply(std::vector<Interval>& h,int degree,int d,bool positive) {
    int R=int(h.size())-1;
    for(int r=std::min(R,degree+1);r>=1;--r) {
        Interval old=h[r], prev=h[r-1];
        if(positive) {h[r].lo=old.lo+floordiv(prev.lo,d); h[r].hi=old.hi+ceildiv(prev.hi,d);}
        else {h[r].lo=old.lo-ceildiv(prev.hi,d); h[r].hi=old.hi-floordiv(prev.lo,d);}
        check(h[r]);
    }
}
int main(int argc,char** argv) {
    const int K=argc>1?std::stoi(argv[1]):128;
    const int R=argc>2?std::stoi(argv[2]):4;
    const int X=argc>3?std::stoi(argv[3]):10000000;
    if(K<2||K>10000||R<1||R>8||X<10||X>100000000) return 2;
    const auto p=primes_upto(X); if(K>(int)p.size()) return 2;
    std::vector<int> count(R+1,0), maxprefix(R+1,0), maxprime(R+1,0);
    std::vector<uint64_t> checked(R+1,0), uncertain(R+1,0);
    std::cout << "scale=2^80, roots=2.."<<K<<", r=1.."<<R<<", X="<<X<<", primes="<<p.size()<<"\n";
    for(int i=1;i<K;++i) {
        std::vector<Interval> h(R+1); h[0]={SCALE,SCALE};
        for(int j=0;j<i;++j) multiply(h,j,p[i]-p[j],false);
        std::vector<bool> clean(R+1,true), sealed(R+1,false);
        std::vector<int> cut(R+1,0); // 1-based prefix length at proof of positive tail
        auto inspect=[&](int n) {
            bool all_positive=true,all_clean=true;
            for(int r=1;r<=R;++r) {
                if(r>n-1) {all_positive=false; continue;}
                if(!sealed[r]) {
                    ++checked[r];
                    if(h[r].lo<=0 && h[r].hi>=0) {
                        clean[r]=false; ++uncertain[r];
                        std::cout << "UNDECIDED i="<<i+1<<" n="<<n<<" r="<<r<<" interval="<<decimal(h[r].lo)<<","<<decimal(h[r].hi)<<"\n";
                    }
                }
                all_positive = all_positive && h[r].lo>0;
                all_clean = all_clean && clean[r];
                // Every lower coefficient is strictly positive and has been
                // checked at all its valid earlier prefixes. Positive-factor
                // updates preserve the entire positive prefix indefinitely.
                if(!sealed[r] && all_positive && all_clean) {
                    sealed[r]=true; cut[r]=n; ++count[r];
                    if(n>maxprefix[r]) {maxprefix[r]=n;maxprime[r]=p[n-1];}
                }
            }
        };
        inspect(i+1);
        for(int j=i+1;j<(int)p.size() && !sealed[R];++j) {
            multiply(h,j-1,p[j]-p[i],true);
            inspect(j+1);
        }
        std::cout<<"i="<<i+1<<" p="<<p[i]<<" sealed-prefixes";
        for(int r=1;r<=R;++r)std::cout<<" "<<cut[r];
        std::cout<<"\n";
    }
    for(int r=1;r<=R;++r)std::cout<<"r="<<r<<" all-n-certified="<<count[r]<<" max-prefix="<<maxprefix[r]<<" max-prime="<<maxprime[r]<<" checked="<<checked[r]<<" undecided="<<uncertain[r]<<"\n";
    if(K==128 && R==4 && X==10000000) {
        const std::vector<int> expected_count={0,127,113,95,75};
        const std::vector<int> expected_max={0,75922,487801,508905,586249};
        const std::vector<uint64_t> expected_checked={0,247432,11999023,24957084,38554326};
        if(count!=expected_count || maxprefix!=expected_max || checked!=expected_checked) return 1;
        for(int r=1;r<=R;++r) if(uncertain[r]!=0) return 1;
        std::cout << "PASS exact default certificate\n";
    }
    return 0;
}
