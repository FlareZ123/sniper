#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <vector>

using namespace std;

int main() {
    const vector<int> primes = {
        31, 41, 53, 61, 73, 89, 101, 127, 151, 173, 197,
        223, 251, 307, 401, 503, 601, 701, 809, 907, 1009
    };
    cout << "p,M,exact_bad_incidence_numerator,denominator,mean_bad_x,scaled_M_mean_over_log2\n";
    for (int p : primes) {
        const int m = (p - 1) / 2;
        const int M = max(1, (int)floor(log((double)p)));
        long long total = 0;
        for (int x = 1; x <= m; ++x) {
            const long long T = (1LL * p * p - 1) / (1LL * M * x);
            for (int u = 1; u <= m; ++u) {
                const long long v = min(1LL * m, T / u);
                if (v > 0) total += v;
            }
        }
        const long long denominator = 1LL * m * m;
        const long long g = gcd(total, denominator);
        const long double mean = (long double)total / denominator;
        const long double scaled =
            mean * M / (log((long double)p) * log((long double)p));
        cout << p << ',' << M << ',' << total / g << ',' << denominator / g << ','
             << setprecision(12) << (double)mean << ',' << (double)scaled << '\n';
    }
}
