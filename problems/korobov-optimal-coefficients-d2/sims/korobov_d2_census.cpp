#include <algorithm>
#include <iostream>
#include <limits>
#include <vector>

using namespace std;

static int abs_residue(int z, int p) {
    z %= p;
    if (z < 0) z += p;
    return min(z, p - z);
}

static long long one_dimensional_minimum(int a, int p) {
    long long best = numeric_limits<long long>::max();
    for (int x = 1; x < p; ++x)
        best = min(best, 1LL * x * abs_residue(a * x, p));
    return best;
}

int main() {
    // All listed moduli are prime. The census is exhaustive for each p.
    const vector<int> primes = {
        31, 41, 53, 61, 73, 89, 101, 127, 151, 173, 197,
        223, 251, 307, 401, 503, 601, 701, 809, 907, 1009
    };

    cout << "p,best_min,a,b,x,M_numerator,M_denominator,"
            "m1_a,m1_b,m1_b_over_a\n";

    for (int p : primes) {
        long long best = 0;
        int best_a = 0, best_b = 0, best_x = 0;

        for (int a = 1; a < p; ++a) {
            for (int b = 1; b < p; ++b) {
                long long local = numeric_limits<long long>::max();
                int argmin = 0;

                for (int x = 1; x < p; ++x) {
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

        int inverse_a = 1;
        while (1LL * inverse_a * best_a % p != 1) ++inverse_a;
        const int ratio = 1LL * best_b * inverse_a % p;

        cout << p << ',' << best << ',' << best_a << ',' << best_b << ','
             << best_x << ',' << 1LL * p * p << ',' << best << ','
             << one_dimensional_minimum(best_a, p) << ','
             << one_dimensional_minimum(best_b, p) << ','
             << one_dimensional_minimum(ratio, p) << '\n';
    }
}
