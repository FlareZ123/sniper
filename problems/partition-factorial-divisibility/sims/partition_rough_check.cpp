#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>

using boost::multiprecision::cpp_int;

std::vector<int> primes_up_to(int n) {
    std::vector<bool> sieve(n + 1, true);
    sieve[0] = false;
    if (n >= 1) sieve[1] = false;
    for (int p = 2; 1LL * p * p <= n; ++p) {
        if (sieve[p]) {
            for (int j = p * p; j <= n; j += p) sieve[j] = false;
        }
    }
    std::vector<int> primes;
    for (int i = 2; i <= n; ++i) if (sieve[i]) primes.push_back(i);
    return primes;
}

std::vector<cpp_int> partitions(int limit) {
    std::vector<cpp_int> p(limit + 1);
    p[0] = 1;
    for (int n = 1; n <= limit; ++n) {
        cpp_int total = 0;
        for (int k = 1;; ++k) {
            const int g1 = k * (3 * k - 1) / 2;
            if (g1 > n) break;
            const int sign = (k % 2) ? 1 : -1;
            if (sign == 1) total += p[n - g1];
            else total -= p[n - g1];
            const int g2 = k * (3 * k + 1) / 2;
            if (g2 <= n) {
                if (sign == 1) total += p[n - g2];
                else total -= p[n - g2];
            }
        }
        p[n] = total;
    }
    return p;
}

int main(int argc, char **argv) {
    const int limit = argc > 1 ? std::stoi(argv[1]) : 10000;
    const std::string output = argc > 2 ? argv[2] : "partition_rough.csv";
    const int start = argc > 3 ? std::stoi(argv[3]) : 40;
    if (start < 1 || start > limit) return 2;

    const auto primes = primes_up_to(limit);
    const auto p = partitions(limit);
    std::ofstream out(output);
    if (!out) return 3;
    out << "n,cofactor_after_removing_all_prime_factors_le_n\n";

    int failures = 0;
    int count = 0;
    for (int n = start; n <= limit; ++n) {
        cpp_int residual = p[n];
        for (int q : primes) {
            if (q > n) break;
            while (residual % q == 0) residual /= q;
        }
        if (residual == 1) {
            ++failures;
            std::cerr << "n-smooth partition number at n=" << n << "\n";
        }
        out << n << "," << residual << "\n";
        ++count;
        if (n % 10000 == 0) {
            out.flush();
            std::cerr << "processed " << n << "\n";
        }
    }
    std::cout << "checked " << count << " values, from " << start
              << " through " << limit << "\n";
    std::cout << "cofactor=1 cases: " << failures << "\n";
    std::cout << "P(p(n))>n throughout range: "
              << (failures == 0 ? "true" : "false") << "\n";
    return failures == 0 ? 0 : 1;
}
