// Exhaustive certificate for alpha_2(J(7,3)) <= 7.
// Enumerates every 8-subset of the 35 triples and checks induced maximum degree.
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;

int main() {
    vector<array<int, 3>> vertices;
    for (int a = 0; a < 7; ++a)
        for (int b = a + 1; b < 7; ++b)
            for (int c = b + 1; c < 7; ++c)
                vertices.push_back({a, b, c});

    const int n = static_cast<int>(vertices.size());
    vector<uint64_t> adj(n, 0);
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) {
            if (i == j) continue;
            int common = 0;
            for (int a : vertices[i])
                for (int b : vertices[j])
                    common += (a == b);
            if (common == 2) adj[i] |= (uint64_t{1} << j);
        }
    }
    for (uint64_t row : adj)
        if (__builtin_popcountll(row) != 12) return 2;

    uint64_t checked = 0;
    for (int a = 0; a < n; ++a)
    for (int b = a + 1; b < n; ++b)
    for (int c = b + 1; c < n; ++c)
    for (int d = c + 1; d < n; ++d)
    for (int e = d + 1; e < n; ++e)
    for (int f = e + 1; f < n; ++f)
    for (int g = f + 1; g < n; ++g)
    for (int h = g + 1; h < n; ++h) {
        const int chosen[8] = {a, b, c, d, e, f, g, h};
        bool valid = true;
        for (int i = 0; i < 8 && valid; ++i) {
            int induced_degree = 0;
            for (int j = 0; j < 8; ++j)
                induced_degree +=
                    static_cast<int>((adj[chosen[i]] >> chosen[j]) & 1ULL);
            if (induced_degree > 1) valid = false;
        }
        ++checked;
        if (valid) {
            cerr << "Unexpected 8-vertex dissociation set found\n";
            for (int i = 0; i < 8; ++i) {
                const auto v = vertices[chosen[i]];
                cerr << v[0] << v[1] << v[2] << " ";
            }
            cerr << "\n";
            return 1;
        }
    }

    constexpr uint64_t expected = 23535820; // binomial(35,8)
    if (checked != expected) return 3;
    cout << "PASS: checked all " << checked
         << " eight-vertex subsets; none induces maximum degree <= 1\n";
    cout << "Together with the displayed Fano-plane independent set, "
            "alpha_2(J(7,3)) = 7\n";
    return 0;
}
