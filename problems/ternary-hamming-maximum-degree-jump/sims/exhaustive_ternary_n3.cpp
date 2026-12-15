#include <algorithm>
#include <cstdint>
#include <functional>
#include <iostream>

int main() {
    constexpr int n = 3;
    constexpr int q = 3;
    constexpr int N = 27;
    constexpr int M = 9;
    constexpr int A_SIZE = M - 1;
    int adjacency[N] = {};

    for (int x = 0; x < N; ++x) {
        for (int y = 0; y < N; ++y) {
            int a = x, b = y, distance = 0;
            for (int coordinate = 0; coordinate < n; ++coordinate) {
                distance += (a % q != b % q);
                a /= q;
                b /= q;
            }
            if (distance == 1) adjacency[x] |= (1 << y);
        }
    }

    int best_mu = -1;
    std::uint64_t best_count = 0;
    std::uint64_t subsets = 0;
    std::function<void(int, int, std::uint32_t)> enumerate =
        [&](int start, int left, std::uint32_t mask) {
            if (left == 0) {
                ++subsets;
                int mu = 2 * n;
                for (int x = 0; x < N; ++x) {
                    if ((mask & (1u << x)) == 0) {
                        const int degree = __builtin_popcount(
                            static_cast<unsigned>(adjacency[x]) & mask);
                        mu = std::min(mu, degree);
                    }
                }
                if (mu > best_mu) {
                    best_mu = mu;
                    best_count = 1;
                } else if (mu == best_mu) {
                    ++best_count;
                }
                return;
            }
            for (int x = start; x <= N - left; ++x) {
                enumerate(x + 1, left - 1, mask | (1u << x));
            }
        };

    enumerate(0, A_SIZE, 0);
    std::cout << "n=" << n << " |A|=" << A_SIZE
              << " subsets=" << subsets << " max_mu=" << best_mu
              << " Delta=" << (2 * n - best_mu)
              << " extremizers=" << best_count << '\n';
    return (subsets == 2220075 && best_mu == 1) ? 0 : 1;
}
