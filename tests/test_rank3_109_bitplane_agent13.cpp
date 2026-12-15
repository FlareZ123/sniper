#define main rank3_109_program_main
#include "../problems/awan-sumset-popularity/sims/rank3_109.cpp"
#undef main

#include <random>
#include <vector>

int reference_rank(std::vector<std::vector<int>> a, int d) {
    int k = 0;
    for (int j = 0; j < d; ++j) {
        int r = k;
        while (r < d && a[r][j] == 0) ++r;
        if (r == d) continue;
        std::swap(a[r], a[k]);
        const int inv = a[k][j] == 1 ? 1 : 2;
        for (int c = j; c < d; ++c) a[k][c] = mod3(a[k][c] * inv);
        for (int i = 0; i < d; ++i) {
            if (i == k) continue;
            const int x = a[i][j];
            for (int c = j; c < d; ++c) a[i][c] = mod3(a[i][c] - x * a[k][c]);
        }
        ++k;
    }
    return k;
}

F3 pack_matrix(const std::vector<std::vector<int>>& a, int d) {
    F3 m;
    for (int i = 0; i < d; ++i) {
        for (int j = 0; j < d; ++j) {
            const U bitmask = U(1) << (8 * i + j);
            if (a[i][j] == 1) m.a |= bitmask;
            else if (a[i][j] == 2) m.b |= bitmask;
        }
    }
    return m;
}

int main() {
    for (int d = 1; d <= 3; ++d) {
        int total = 1;
        for (int i = 0; i < d * d; ++i) total *= 3;
        for (int code = 0; code < total; ++code) {
            int q = code;
            std::vector<std::vector<int>> a(d, std::vector<int>(d));
            for (int i = 0; i < d; ++i) {
                for (int j = 0; j < d; ++j) {
                    a[i][j] = q % 3;
                    q /= 3;
                }
            }
            const bool packed = rank3(pack_matrix(a, d), d);
            const bool reference = reference_rank(a, d) >= 3;
            if (packed != reference) return 1;
        }
    }

    std::mt19937 rng(109);
    for (int d = 4; d <= 8; ++d) {
        for (int sample = 0; sample < 20000; ++sample) {
            std::vector<std::vector<int>> a(d, std::vector<int>(d));
            for (auto& row : a) for (int& x : row) x = rng() % 3;
            const bool packed = rank3(pack_matrix(a, d), d);
            const bool reference = reference_rank(a, d) >= 3;
            if (packed != reference) return 2;
        }
    }
    std::cout << "PASS exhaustive matrices d<=3 and 100000 seeded matrices d=4..8\n";
    return 0;
}
