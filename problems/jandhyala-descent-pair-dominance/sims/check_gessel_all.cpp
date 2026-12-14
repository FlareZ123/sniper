// Exhaustive exact diagonal Gram comparison for 1 <= n <= 16.
// Build: g++ -std=c++17 -O3 -march=native check_gessel_all.cpp -o check_gessel_all
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
#ifdef __BMI2__
#include <immintrin.h>
#endif
using U = uint64_t;
using I = int64_t;
using W = __uint128_t;
U extract(U s, U h) {
#ifdef __BMI2__
    return _pext_u64(s,h);
#else
    U ans=0,p=1;
    for (; h; h &= h-1,p<<=1) if(s & (h & -h)) ans |= p;
    return ans;
#endif
}
std::string decimal(W a) {
    if (!a) return "0";
    std::string r;
    while(a){r.push_back('0'+a%10);a/=10;}
    std::reverse(r.begin(),r.end()); return r;
}
std::vector<U> e[17]; U fact[17];
void compute_marginals(int n) {
    e[n].resize(1U<<(n-1));
    for(unsigned s=0; s<e[n].size(); ++s) {
        std::vector<U> a(1,1);
        for(int k=1; k<n; ++k) {
            std::vector<U> b(k+1), prefix(k+1,0);
            for(int j=0;j<k;++j) prefix[j+1]=prefix[j]+a[j];
            for(int j=0;j<=k;++j) b[j] = (s>>(k-1)&1) ? prefix[k]-prefix[j] : prefix[j];
            a.swap(b);
        }
        for(auto v:a) e[n][s]+=v;
    }
}
int main() {
    fact[0]=1; for(int n=1;n<=16;++n) {fact[n]=fact[n-1]*n;compute_marginals(n);}
    for(int n=1;n<=16;++n) {
        unsigned M=1U<<(n-1), alt=0;for(int j=0;j<n-1;j+=2) alt|=1U<<j;
        // Group every composition boundary mask H by its cycle multiset.
        std::map<std::vector<int>,std::vector<unsigned>> types;
        for(unsigned h=0;h<M;++h) {
            std::vector<int> parts;int prev=0;
            for(int i=1;i<n;++i) if(h>>(i-1)&1){parts.push_back(i-prev);prev=i;}
            parts.push_back(n-prev);std::sort(parts.begin(),parts.end());types[parts].push_back(h);
        }
        std::vector<W> B(M,0);
        for(auto const& [nu,hs]:types) {
            int l=nu.size(); U z=1, mult=1; int prev=0, cnt=0;
            for(int j:nu) {if(j!=prev){if(cnt)mult*=fact[cnt];cnt=0;prev=j;}++cnt;z*=j;}
            mult*=fact[cnt];z*=mult;
            assert(fact[l]/mult==hs.size() && fact[l]%mult==0);
            assert(fact[n]%z==0);
            std::vector<I> sums(M,0);
            for(unsigned h:hs) {
                unsigned removed=(M-1)^h;
                for(unsigned s=0;s<M;++s) {
                    I val=e[l][extract(s,h)];
                    sums[s]+=(__builtin_parity(s&removed)?-val:val);
                }
            }
            for(unsigned s=0;s<M;++s) {
                assert(sums[s]%I(hs.size())==0);
                I ch=sums[s]/I(hs.size());U abs_ch=(ch<0 ? -ch:ch);
                B[s]+=W(fact[n]/z)*W(abs_ch)*abs_ch;
            }
        }
        int equal=0;W runner=0;
        for(unsigned s=0;s<M;++s) {
            assert(B[s]%fact[n]==0);
            assert(B[s]<=B[alt]);
            if(B[s]==B[alt]){++equal;if(n>=4)assert(s==alt || s==((M-1)^alt));}
            else runner=std::max(runner,B[s]);
        }
        assert(equal==(n==1?1:(n==3?4:2)));
        std::cout << "n="<<n<<" masks="<<M<<" cycle_types="<<types.size()<<" max="<<decimal(B[alt]/fact[n])<<" strict_runner="<<decimal(runner/fact[n])<<" maximizers="<<equal<<std::endl;
    }
}
