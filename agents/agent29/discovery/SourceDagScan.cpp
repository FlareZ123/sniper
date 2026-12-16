// Exact directed-cycle diagnostic for the source triangular prime blocks.
// C++17; all prime generation, order computation and divisibility tests are integer exact.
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
        if ((exponent >> bit) & 1u) {
            result += result;
            if (result >= modulus) result -= modulus;
        }
    }
    return static_cast<u32>(result);
}

int main(int argc, char **argv) {
    const int max_block = argc > 1 ? stoi(argv[1]) : 4000;
    const u64 sieve_limit = 150000000ULL;
    const u64 half = sieve_limit / 2;

    vector<uint16_t> spf((half >> 1) + 1, 0);
    for (u64 q = 3; q * q <= half; q += 2) {
        if (spf[q >> 1] == 0) {
            for (u64 x = q * q; x <= half; x += 2 * q) {
                if (spf[x >> 1] == 0) spf[x >> 1] = static_cast<uint16_t>(q);
            }
        }
    }

    vector<bool> composite((sieve_limit >> 1) + 1, false);
    composite[0] = true;
    for (u64 q = 3; q * q <= sieve_limit; q += 2) {
        if (!composite[q >> 1]) {
            for (u64 x = q * q; x <= sieve_limit; x += 2 * q)
                composite[x >> 1] = true;
        }
    }
    vector<u32> primes;
    u64 pi = 1;
    primes.push_back(2);
    for (u64 p = 3; p <= sieve_limit; p += 2) {
        if (!composite[p >> 1]) {
            ++pi;
            primes.push_back(static_cast<u32>(p));
        }
    }

    auto order = [&](u32 p) {
        u32 D = p - 1;
        u32 x = D;
        const unsigned twos = __builtin_ctz(x);
        x >>= twos;
        while (x > 1) {
            u32 q = spf[x >> 1];
            if (q == 0) q = x;
            while (x % q == 0) x /= q;
            while (D % q == 0 && pow2mod(D / q, p) == 1) D /= q;
        }
        for (unsigned k = 0; k < twos; ++k) {
            if (D % 2 == 0 && pow2mod(D / 2, p) == 1) D /= 2;
        }
        return D;
    };

    u64 total_low_columns = 0, total_edges = 0, total_rows = 0;
    int max_low_columns = 0;
    u32 max_block_prime = 0;

    for (int n = 3; n <= max_block; ++n) {
        const u64 first = static_cast<u64>(n) * (n - 1) / 2 - 1;
        vector<u32> S(primes.begin() + first, primes.begin() + first + n);
        vector<u32> d(n);
        for (int i = 0; i < n; ++i) d[i] = order(S[i]);

        const u32 width = S.back() - S.front();
        int low_columns = 0;
        for (u32 x : d) if (x <= width) ++low_columns;
        total_low_columns += low_columns;
        max_low_columns = max(max_low_columns, low_columns);
        total_rows += n;
        max_block_prime = max(max_block_prime, S.back());

        vector<vector<int>> adjacency(n);
        vector<int> indegree(n, 0);
        for (int j = 0; j < n; ++j) {
            if (d[j] > width) continue;
            for (int i = 0; i < n; ++i) {
                if (i != j && (S[i] - 1) % d[j] == 0) {
                    adjacency[i].push_back(j);
                    ++indegree[j];
                    ++total_edges;
                }
            }
        }

        vector<int> ready;
        for (int i = 0; i < n; ++i) if (indegree[i] == 0) ready.push_back(i);
        int removed = 0;
        while (!ready.empty()) {
            const int v = ready.back();
            ready.pop_back();
            ++removed;
            for (int w : adjacency[v]) {
                if (--indegree[w] == 0) ready.push_back(w);
            }
        }
        if (removed != n) {
            cout << "CYCLE n=" << n << " primes=";
            for (u32 p : S) cout << p << ',';
            cout << " orders=";
            for (u32 x : d) cout << x << ',';
            cout << " residual=";
            for (int i = 0; i < n; ++i)
                if (indegree[i] != 0) cout << i << ':' << S[i] << '/' << d[i] << ',';
            cout << '\n';
            return 0;
        }
    }

    cout << "ACYCLIC blocks=3.." << max_block
         << " sieve_limit=" << sieve_limit
         << " pi=" << pi
         << " max_block_prime=" << max_block_prime
         << " prime_positions=" << total_rows
         << " low_columns_total=" << total_low_columns
         << " max_low_columns=" << max_low_columns
         << " offdiag_edges=" << total_edges << '\n';
}
