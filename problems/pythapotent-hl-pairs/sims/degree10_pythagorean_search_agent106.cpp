#include <bits/stdc++.h>
using namespace std;
using u128 = __uint128_t;

static u128 isqrt128(u128 n) {
    if (n == 0) return 0;
    long double x = sqrt((long double)n);
    u128 r = (u128)x;
    while ((r + 1) * (r + 1) <= n) ++r;
    while (r * r > n) --r;
    return r;
}

static long long gcdll(long long a, long long b) {
    return b ? gcdll(b, a % b) : a;
}

struct Filter {
    int p;
    vector<char> qr;
    long long q20, p20;
    explicit Filter(int mod, long long q2, long long p2)
        : p(mod), qr(mod, false), q20(q2), p20(p2) {
        for (int i = 0; i < mod; ++i) qr[(i * i) % mod] = true;
    }
};

static bool square_candidate(long long k, long long l,
                             const vector<Filter>& filters) {
    for (const auto& f : filters) {
        const int km = (int)(k % f.p), lm = (int)(l % f.p);
        long long z = (f.q20 * km % f.p) * km -
                      (f.p20 * lm % f.p) * lm;
        z %= f.p;
        if (z < 0) z += f.p;
        if (!f.qr[(size_t)z]) return false;
    }
    return true;
}

static string to_string_u128(u128 x) {
    if (x == 0) return "0";
    string s;
    while (x) {
        s.push_back(char('0' + x % 10));
        x /= 10;
    }
    reverse(s.begin(), s.end());
    return s;
}

int main(int argc, char** argv) {
    if (argc != 4) {
        cerr << "usage: degree10_pythagorean_search d c max_parameter\n";
        return 2;
    }
    const long long d = atoll(argv[1]);
    const long long c = atoll(argv[2]);
    const long long M = atoll(argv[3]);
    if (!(0 < d && d < c && M >= 2)) return 2;

    u128 D = 1, C = 1;
    for (int i = 0; i < 10; ++i) {
        D *= (u128)d;
        C *= (u128)c;
    }
    const u128 D20 = D * D, C20 = C * C;
    const vector<int> primes = {7, 11, 13, 17, 19, 23, 29, 31};
    vector<Filter> filters;
    for (int p : primes)
        filters.emplace_back(p, (long long)(C20 % p),
                             (long long)(D20 % p));

    unsigned long long parameter_pairs = 0;
    unsigned long long oriented_pairs = 0;
    for (long long m = 2; m <= M; ++m) {
        for (long long n = 1; n < m; ++n) {
            if (((m - n) & 1) == 0 || gcdll(m, n) != 1) continue;
            ++parameter_pairs;
            const long long a = m * m - n * n;
            const long long b = 2 * m * n;
            for (int swap = 0; swap < 2; ++swap) {
                const long long k = swap ? b : a;
                const long long l = swap ? a : b;
                ++oriented_pairs;
                if (!square_candidate(k, l, filters)) continue;
                const __int128 signed_z =
                    (__int128)(C20 * (u128)k * (u128)k) -
                    (__int128)(D20 * (u128)l * (u128)l);
                if (signed_z < 0) continue;
                const u128 z = (u128)signed_z;
                const u128 y = isqrt128(z);
                if (y * y == z) {
                    cout << "FOUND d=" << d << " c=" << c
                         << " h=10 m=" << m << " n=" << n
                         << " k=" << k << " l=" << l
                         << " square_root=" << to_string_u128(y) << "\n";
                    return 0;
                }
            }
        }
    }
    cout << "NO_POINT d=" << d << " c=" << c << " h=10 M=" << M
         << " primitive_parameter_pairs=" << parameter_pairs
         << " ordered_leg_pairs=" << oriented_pairs << "\n";
}
