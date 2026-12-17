#include <array>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <stdexcept>
#include <unordered_map>
#include <utility>
#include <vector>

namespace {
constexpr int K = 20;
constexpr int MAX_N = 22;
using Poly = std::array<std::uint64_t, K + 1>;
struct Signature {
    Poly coefficients{};
    bool operator==(const Signature& other) const { return coefficients == other.coefficients; }
};
struct SignatureHash {
    std::size_t operator()(const Signature& key) const noexcept {
        std::size_t hash = 1469598103934665603ULL;
        for (const auto value : key.coefficients) {
            hash ^= static_cast<std::size_t>(value);
            hash *= 1099511628211ULL;
        }
        return hash;
    }
};

// leaf[c][l][mask][d]: assignments of l labelled leaves at a spine
// vertex of colour c, with leaf-colour mask and total leaf weight d.
Poly leaf[4][MAX_N + 1][16];

void initialize_leaf_tables() {
    for (int c = 0; c < 4; ++c) {
        Poly current[16]{};
        current[0][0] = 1;
        for (int l = 1; l <= MAX_N; ++l) {
            Poly next[16]{};
            for (int mask = 0; mask < 16; ++mask)
                for (int degree = 0; degree <= K; ++degree) {
                    const auto ways = current[mask][degree];
                    if (!ways) continue;
                    for (int y = 0; y < 4; ++y)
                        if (y != c && degree + y <= K)
                            next[mask | (1 << y)][degree + y] += ways;
                }
            std::memcpy(current, next, sizeof(current));
            for (int mask = 0; mask < 16; ++mask) leaf[c][l][mask] = current[mask];
        }
    }
}

// Exact transfer DP for [t^4] Z_T(1,q,q^2,q^3,0,...;t), through q^K.
// State: last spine colour, used-colour mask on all vertices, q-degree.
Signature compute_signature(const std::vector<int>& leaf_counts) {
    Poly dp[5][16]{};
    dp[4][0][0] = 1; // sentinel previous colour
    for (const int count : leaf_counts) {
        Poly next[5][16]{};
        for (int previous = 0; previous < 5; ++previous)
            for (int used = 0; used < 16; ++used)
                for (int c = 0; c < 4; ++c) {
                    if (previous != 4 && previous == c) continue;
                    for (int leaf_mask = 0; leaf_mask < 16; ++leaf_mask) {
                        const auto& L = leaf[c][count][leaf_mask];
                        auto& out = next[c][used | (1 << c) | leaf_mask];
                        for (int d = 0; d <= K; ++d) {
                            const auto prefix = dp[previous][used][d];
                            if (!prefix) continue;
                            for (int e = 0; e <= K; ++e)
                                if (L[e] && d + c + e <= K)
                                    out[d + c + e] += prefix * L[e];
                        }
                    }
                }
        std::memcpy(dp, next, sizeof(dp));
    }
    Signature result;
    for (int last = 0; last < 4; ++last)
        for (int d = 0; d <= K; ++d) result.coefficients[d] += dp[last][15][d];
    return result;
}

int valuation(const Signature& s) {
    for (int d = 0; d <= K; ++d) if (s.coefficients[d]) return d;
    return K + 1;
}

// Independent automaton for the tight-colouring characterization of q^(s+3).
// A zero spine colour is allowed only at a one-leaf position; otherwise all
// leaves must be colour 0. Exactly one vertex of colour 2 and one of colour 3
// are allowed, and all four colours must occur.
std::uint64_t tight_coefficient(const std::vector<int>& leaves) {
    std::uint64_t dp[5][16][2][2]{};
    dp[4][0][0][0] = 1;
    for (const int count : leaves) {
        std::uint64_t next[5][16][2][2]{};
        for (int previous = 0; previous < 5; ++previous)
            for (int mask = 0; mask < 16; ++mask)
                for (int twos = 0; twos <= 1; ++twos)
                    for (int threes = 0; threes <= 1; ++threes)
                        for (int c = 0; c < 4; ++c) {
                            if (previous != 4 && previous == c) continue;
                            if (c == 0) {
                                if (count != 1) continue;
                                for (int y = 1; y <= 3; ++y) {
                                    const int nt = twos + (y == 2);
                                    const int nr = threes + (y == 3);
                                    if (nt <= 1 && nr <= 1)
                                        next[c][mask | 1 | (1 << y)][nt][nr] += dp[previous][mask][twos][threes];
                                }
                            } else {
                                const int nt = twos + (c == 2);
                                const int nr = threes + (c == 3);
                                if (nt <= 1 && nr <= 1)
                                    next[c][mask | 1 | (1 << c)][nt][nr] += dp[previous][mask][twos][threes];
                            }
                        }
        std::memcpy(dp, next, sizeof(dp));
    }
    std::uint64_t result = 0;
    for (int last = 0; last < 4; ++last) result += dp[last][15][1][1];
    return result;
}
std::vector<int> reversed(const std::vector<int>& v) {
    return std::vector<int>(v.rbegin(), v.rend());
}

// Independent direct oracle: enumerate all 4^n vertex colourings.
Poly brute_force(const std::vector<int>& leaves) {
    const int s = static_cast<int>(leaves.size());
    int n = s;
    for (int l : leaves) n += l;
    if (n > 10) throw std::runtime_error("brute-force test too large");
    std::vector<std::pair<int,int>> edges;
    for (int i = 0; i + 1 < s; ++i) edges.emplace_back(i, i + 1);
    int next_vertex = s;
    for (int i = 0; i < s; ++i)
        for (int j = 0; j < leaves[i]; ++j) edges.emplace_back(i, next_vertex++);
    Poly result{};
    std::uint64_t assignments = 1;
    for (int i = 0; i < n; ++i) assignments *= 4;
    for (std::uint64_t code = 0; code < assignments; ++code) {
        auto rest = code;
        std::vector<int> colour(n);
        int mask = 0, degree = 0;
        for (int i = 0; i < n; ++i) {
            colour[i] = static_cast<int>(rest & 3U);
            rest >>= 2U;
            mask |= 1 << colour[i];
            degree += colour[i];
        }
        if (mask != 15 || degree > K) continue;
        bool proper = true;
        for (const auto& [u, v] : edges)
            if (colour[u] == colour[v]) { proper = false; break; }
        if (proper) ++result[degree];
    }
    return result;
}
void check_oracle() {
    for (int a = 1; a <= 2; ++a)
        for (int b = 1; b <= 2; ++b)
            for (int c = 1; c <= 2; ++c) {
                const std::vector<int> v{a,b,c};
                if (compute_signature(v).coefficients != brute_force(v))
                    throw std::runtime_error("transfer DP/direct oracle mismatch");
            }
    const std::vector<int> v{1,1,1,1};
    if (compute_signature(v).coefficients != brute_force(v))
        throw std::runtime_error("four-spine oracle mismatch");
}
struct FirstSeen { int spine_size; std::vector<int> leaves; };
void enumerate(int remaining, std::vector<int>& current, int s,
               std::unordered_map<Signature,FirstSeen,SignatureHash>& seen,
               std::uint64_t& total, std::uint64_t& empty,
               std::uint64_t& lower_failures, std::uint64_t& collisions) {
    if (static_cast<int>(current.size()) == s) {
        if (remaining || current > reversed(current)) return;
        const auto sig = compute_signature(current);
        ++total;
        const int first = valuation(sig);
        if (first > K) { ++empty; return; }
        bool all_at_least_two = true;
        for (const int leaves : current) if (leaves < 2) all_at_least_two = false;
        if (first < s + 3 || (s >= 6 && all_at_least_two && (first != s + s / 2 + 1 || sig.coefficients[s + s / 2 + 1] == 0)))
            ++lower_failures;
        if (sig.coefficients[s + 3] != tight_coefficient(current))
            throw std::runtime_error("tight-colouring automaton mismatch");
        const auto it = seen.find(sig);
        if (it != seen.end() && it->second.spine_size != s) ++collisions;
        else if (it == seen.end()) seen.emplace(sig, FirstSeen{s,current});
        return;
    }
    const int left = s - static_cast<int>(current.size()) - 1;
    for (int x = 1; x <= remaining - left; ++x) {
        current.push_back(x);
        enumerate(remaining - x, current, s, seen, total, empty, lower_failures, collisions);
        current.pop_back();
    }
}
} // namespace

int main(int argc, char** argv) {
    const int max_order = argc > 1 ? std::atoi(argv[1]) : MAX_N;
    if (max_order < 6 || max_order > MAX_N)
        throw std::runtime_error("max order must lie between 6 and 22");
    initialize_leaf_tables();
    check_oracle();
    if (valuation(compute_signature(std::vector<int>(6,1))) != 9 ||
        valuation(compute_signature(std::vector<int>(6,2))) != 10)
        throw std::runtime_error("six-spine valuation regression failed");
    const auto leading_a = compute_signature({8,1,4,2,7,1,8,6,4,1,7,8,5});
    const auto leading_b = compute_signature({8,8,5,3,6,3,5,6,8,6,6});
    if (leading_a.coefficients[17] != 5 || leading_a.coefficients[18] != 178 ||
        leading_b.coefficients[17] != 5 || leading_b.coefficients[18] != 178 ||
        leading_a.coefficients[19] != 3630 || leading_b.coefficients[19] != 3648)
        throw std::runtime_error("leading-two-term counterexample regression failed");

    std::uint64_t total = 0, empty = 0, lower_failures = 0, collisions = 0;
    for (int n = 6; n <= max_order; ++n) {
        std::unordered_map<Signature,FirstSeen,SignatureHash> seen;
        for (int s = 3; s <= n / 2; ++s) {
            std::vector<int> current;
            enumerate(n - s, current, s, seen, total, empty, lower_failures, collisions);
        }
    }
    if (empty || lower_failures || collisions)
        throw std::runtime_error("finite exact regression failed");
    std::cout << "PASS: " << total << " canonical positive-leaf caterpillars, orders 6.."
              << max_order << "; exact F4 coefficients q^0..q^" << K
              << "; direct oracle passed; no empty prefixes, lower-bound failures,"
              << " or cross-spine signature collisions.\n";
}
