// Exact directed-cycle and two-edge order-descent diagnostic for triangular prime blocks.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using u32 = uint32_t;
using u64 = uint64_t;
static u32 pow2mod(u32 exponent, u32 modulus) {
    if (exponent == 0) return 1;
    u64 result = 1;
    for (int bit = 31 - __builtin_clz(exponent); bit >= 0; --bit) {
        result = (result * result) % modulus;
        if ((exponent >> bit) & 1u) { result += result; if (result >= modulus) result -= modulus; }
    }
    return static_cast<u32>(result);
}
int main(int argc, char **argv) {
    const int max_block = argc > 1 ? stoi(argv[1]) : 4000;
    const u64 sieve_limit = 150000000ULL, half = sieve_limit / 2;
    vector<uint16_t> spf((half >> 1) + 1, 0);
    for (u64 q = 3; q * q <= half; q += 2) if (spf[q >> 1] == 0)
        for (u64 x = q * q; x <= half; x += 2 * q)
            if (spf[x >> 1] == 0) spf[x >> 1] = static_cast<uint16_t>(q);
    vector<bool> composite((sieve_limit >> 1) + 1, false); composite[0] = true;
    for (u64 q = 3; q * q <= sieve_limit; q += 2) if (!composite[q >> 1])
        for (u64 x = q * q; x <= sieve_limit; x += 2 * q) composite[x >> 1] = true;
    vector<u32> primes; u64 pi = 1; primes.push_back(2);
    for (u64 p = 3; p <= sieve_limit; p += 2) if (!composite[p >> 1]) { ++pi; primes.push_back(static_cast<u32>(p)); }
    auto order = [&](u32 p) {
        u32 D = p - 1, x = D; const unsigned twos = __builtin_ctz(x); x >>= twos;
        while (x > 1) {
            u32 q = spf[x >> 1]; if (q == 0) q = x;
            while (x % q == 0) x /= q;
            while (D % q == 0 && pow2mod(D / q, p) == 1) D /= q;
        }
        for (unsigned k = 0; k < twos; ++k) if (D % 2 == 0 && pow2mod(D / 2, p) == 1) D /= 2;
        return D;
    };
    u64 total_low=0,total_edges=0,total_rows=0,total_two_paths=0;
    int max_low=0; u32 max_block_prime=0,min_order_drop=UINT32_MAX;
    for (int n=3;n<=max_block;++n) {
        const u64 first=static_cast<u64>(n)*(n-1)/2-1;
        vector<u32>S(primes.begin()+first,primes.begin()+first+n),d(n);
        for(int i=0;i<n;++i)d[i]=order(S[i]);
        const u32 width=S.back()-S.front(); int low=0;
        for(u32 x:d)if(x<=width)++low;
        total_low+=low;max_low=max(max_low,low);total_rows+=n;max_block_prime=max(max_block_prime,S.back());
        vector<vector<int>>adjacency(n);vector<int>indegree(n,0);
        for(int j=0;j<n;++j)if(d[j]<=width)for(int i=0;i<n;++i)
            if(i!=j&&(S[i]-1)%d[j]==0){adjacency[i].push_back(j);++indegree[j];++total_edges;}
        for(int i=0;i<n;++i)for(int j:adjacency[i])for(int k:adjacency[j]){
            ++total_two_paths;
            if(d[i]<=d[j]){cout<<"TWO_PATH_FAILURE n="<<n<<" i="<<i<<" j="<<j<<" k="<<k<<" orders="<<d[i]<<','<<d[j]<<','<<d[k]<<'\n';return 0;}
            min_order_drop=min(min_order_drop,d[i]-d[j]);
        }
        vector<int>ready;for(int i=0;i<n;++i)if(indegree[i]==0)ready.push_back(i);
        int removed=0;while(!ready.empty()){int v=ready.back();ready.pop_back();++removed;for(int w:adjacency[v])if(--indegree[w]==0)ready.push_back(w);}
        if(removed!=n){cout<<"CYCLE n="<<n<<"\n";return 0;}
    }
    cout<<"ACYCLIC blocks=3.."<<max_block<<" sieve_limit="<<sieve_limit<<" pi="<<pi
        <<" max_block_prime="<<max_block_prime<<" prime_positions="<<total_rows
        <<" low_columns_total="<<total_low<<" max_low_columns="<<max_low
        <<" offdiag_edges="<<total_edges<<" two_edge_paths="<<total_two_paths
        <<" min_order_drop="<<(total_two_paths?min_order_drop:0)<<'\n';
}
