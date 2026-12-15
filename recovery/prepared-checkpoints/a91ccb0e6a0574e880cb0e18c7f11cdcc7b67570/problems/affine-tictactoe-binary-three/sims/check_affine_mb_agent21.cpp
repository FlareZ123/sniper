// Independent bottom-up verifier for the exact F_2^5 affine 3-flat defense DAG.
// This does NOT call the generator, its canonicalization, or the Python checker.
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
using U = uint32_t;
using K = uint64_t;
struct Edge { unsigned p; U map; };
struct Node { char type; std::vector<Edge> edges; bool proved = false, reached = false; };
void check(bool p, const char* message) { if (!p) throw std::runtime_error(message); }
K hex(const std::string& s) {
    check(!s.empty() && s.find_first_not_of("0123456789abcdefABCDEF") == std::string::npos, "bad hex");
    size_t i = 0; K n = std::stoull(s, &i, 16); check(i == s.size(), "bad number"); return n;
}
std::vector<U> winning_sets() {
    // Independently enumerate every 8-subset of the 32-point board.
    // A nonempty subset S is affine iff S+x is closed under addition for x in S.
    std::vector<U> answer;
    K w = 255, examined = 0;
    while (w < (K(1) << 32)) {
        U s = U(w), z = s; std::array<unsigned, 8> p{};
        for (auto& i : p) { i = std::countr_zero(z); z &= z - 1; }
        bool closed = true;
        for (int i = 1; i < 8 && closed; ++i)
            for (int j = i + 1; j < 8; ++j)
                if (!(s & (U(1) << (p[0] ^ p[i] ^ p[j])))) { closed = false; break; }
        if (closed) answer.push_back(s);
        ++examined;
        const K low = w & (0 - w), next = w + low;
        w = next | (((w ^ next) >> 2) / low);
    }
    check(examined == 10518300 && answer.size() == 620, "wrong full subset census");
    return answer;
}
K transformed(U a, U b, U packed) {
    check(packed < (U(1) << 30), "noncanonical packed map");
    U images = 0, ca = 0, cb = 0;
    for (unsigned y = 0; y < 32; ++y) {
        unsigned x = packed & 31;
        for (unsigned i = 0; i < 5; ++i)
            if ((y >> i) & 1) x ^= (packed >> (5 * (i + 1))) & 31;
        U bit = U(1) << x;
        check(!(images & bit), "noninjective map"); images |= bit;
        if (a & bit) ca |= U(1) << y;
        if (b & bit) cb |= U(1) << y;
    }
    check(images == UINT32_MAX, "map not onto");
    return K(ca) | (K(cb) << 32);
}
K successor(K k, char tag, Edge e) {
    U a = U(k), b = U(k >> 32);
    check(e.p < 32, "move outside board"); U bit = U(1) << e.p;
    check(!((a | b) & bit), "occupied move");
    if (tag == 'M') a |= bit; else b |= bit;
    return transformed(a, b, e.map);
}
int main(int argc, char** argv) try {
    check(argc == 2, "usage: verifier CERTIFICATE");
    std::ifstream in(argv[1]); check(bool(in), "certificate missing");
    std::string line; check(bool(std::getline(in, line)) && line == "affine-mb-dag-v1", "bad header");
    std::unordered_map<K, Node> nodes; std::array<std::vector<K>, 33> plies;
    while (std::getline(in, line)) {
        std::istringstream ss(line); std::string key, tag, p, map;
        check(bool(ss >> key >> tag) && tag.size() == 1, "malformed row");
        K k = hex(key); char t = tag[0]; check(t == 'T' || t == 'M' || t == 'B', "bad type");
        Node n{t, {}, false, false};
        while (ss >> p) {
            check(bool(ss >> map), "truncated edge"); K point = hex(p), trans = hex(map);
            check(point < 32 && trans < (K(1) << 30), "edge value out of range");
            n.edges.push_back({unsigned(point), U(trans)});
        }
        check(nodes.emplace(k, std::move(n)).second, "duplicate node");
        U a = U(k), b = U(k >> 32); plies[std::popcount(a | b)].push_back(k);
    }
    check(in.eof() && nodes.contains(0), "read failure or absent root");
    auto flats = winning_sets(); std::array<K, 3> counts{}; K edge_count = 0;
    // Strict bottom-up induction: every successor must be proved already.
    for (int depth = 32; depth >= 0; --depth) for (K k : plies[depth]) {
        auto& n = nodes.at(k); U a = U(k), b = U(k >> 32), free = ~(a | b);
        unsigned na = std::popcount(a), nb = std::popcount(b);
        check(!(a & b) && na <= 16 && nb <= 16 && (na == nb || na == nb + 1), "illegal state");
        for (U f : flats) check((f & a) != f, "Maker has already won");
        if (n.type == 'T') {
            ++counts[0]; check(n.edges.empty(), "terminal has outgoing edge");
            // Use 8-|A intersect F| rather than the generator's free-count test.
            for (U f : flats) if (!(f & b))
                check(8 - std::popcount(f & a) > 16 - int(na), "unsafe terminal");
        } else {
            bool maker = n.type == 'M'; ++counts[maker ? 1 : 2];
            check(maker == (na == nb), "incorrect turn");
            if (!maker) check(n.edges.size() == 1, "Breaker requires precisely one reply");
            U covered = 0;
            for (auto e : n.edges) {
                U bit = U(1) << e.p; check((free & bit) && !(covered & bit), "illegal or duplicate move");
                covered |= bit; K child = successor(k, n.type, e);
                auto it = nodes.find(child);
                check(it != nodes.end() && it->second.proved, "unproved or absent child");
                check(std::popcount(U(child) | U(child >> 32)) == depth + 1, "wrong child ply");
                ++edge_count;
            }
            if (maker) check(covered == free, "uncovered Maker move");
        }
        n.proved = true;
    }
    check(nodes.at(0).proved, "root unproved");
    // Verify exact reachability separately, traversing the already-proved graph.
    std::vector<K> pending{0}; nodes.at(0).reached = true;
    for (size_t i = 0; i < pending.size(); ++i) {
        K k = pending[i]; auto const& n = nodes.at(k);
        for (auto e : n.edges) { K c = successor(k, n.type, e);
            if (!nodes.at(c).reached) { nodes.at(c).reached = true; pending.push_back(c); }
        }
    }
    check(pending.size() == nodes.size(), "unreachable certificate nodes");
    std::cout << "PASS: independently enumerated 10518300 eight-subsets, 620 affine flats; "
              << nodes.size() << " proved reachable nodes, " << edge_count << " edges, "
              << counts[0] << " terminals, " << counts[1] << " universal, " << counts[2] << " existential\n";
    return 0;
} catch (const std::exception& e) { std::cerr << "FAIL: " << e.what() << '\n'; return 1; }
