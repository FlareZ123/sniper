#include <algorithm>
#include <climits>
#include <iostream>
#include <utility>
#include <vector>

using namespace std;

static int abs_residue(int z, int p) {
    z %= p;
    if (z < 0) z += p;
    return min(z, p - z);
}

static int inverse_mod(int a, int p) {
    int t = 0, next_t = 1, r = p, next_r = a;
    while (next_r != 0) {
        const int q = r / next_r;
        const int old_t = t - q * next_t;
        t = next_t;
        next_t = old_t;
        const int old_r = r - q * next_r;
        r = next_r;
        next_r = old_r;
    }
    t %= p;
    if (t < 0) t += p;
    return t;
}

static long long one_dimensional_minimum(int a, int p) {
    long long best = LLONG_MAX;
    for (int x = 1; x <= (p - 1) / 2; ++x)
        best = min(best, 1LL * x * abs_residue(a * x, p));
    return best;
}

// Normalize each permutation of (1,a,b) by its first coordinate.
// Common scaling and coordinate permutations preserve the objective.
static pair<int,int> canonical_pair(int a, int b, int p) {
    const int ia = inverse_mod(a, p);
    const int ib = inverse_mod(b, p);
    const int b_over_a = 1LL * b * ia % p;
    const int a_over_b = 1LL * a * ib % p;
    const vector<pair<int,int>> orbit = {
        {a, b},
        {b, a},
        {ia, b_over_a},
        {b_over_a, ia},
        {ib, a_over_b},
        {a_over_b, ib}
    };
    return *min_element(orbit.begin(), orbit.end());
}

int main() {
    // All listed moduli are prime. The S_3 quotient is exact.
    const vector<int> primes = {
        31, 41, 53, 61, 73, 89, 101, 127, 151, 173, 197,
        223, 251, 307, 401, 503, 601, 701, 809, 907, 1009
    };

    cout << "p,best_min,a,b,x,M_numerator,M_denominator,"
            "m1_a,m1_b,m1_b_over_a,canonical_pairs\n";

    for (int p : primes) {
        long long best = 0;
        int best_a = 0, best_b = 0, best_x = 0;
        long long representatives = 0;

        for (int a = 1; a < p; ++a) {
            for (int b = 1; b < p; ++b) {
                if (canonical_pair(a, b, p) != make_pair(a, b)) continue;
                ++representatives;

                long long local = LLONG_MAX;
                int argmin = 0;
                for (int x = 1; x <= (p - 1) / 2; ++x) {
                    const long long value =
                        1LL * x * abs_residue(a * x, p)
                             * abs_residue(b * x, p);
                    if (value < local) {
                        local = value;
                        argmin = x;
                    }
                }

                if (local > best) {
                    best = local;
                    best_a = a;
                    best_b = b;
                    best_x = argmin;
                }
            }
        }

        const int ratio =
            1LL * best_b * inverse_mod(best_a, p) % p;

        cout << p << ',' << best << ',' << best_a << ',' << best_b << ','
             << best_x << ',' << 1LL * p * p << ',' << best << ','
             << one_dimensional_minimum(best_a, p) << ','
             << one_dimensional_minimum(best_b, p) << ','
             << one_dimensional_minimum(ratio, p) << ','
             << representatives << '\n';
    }
}
