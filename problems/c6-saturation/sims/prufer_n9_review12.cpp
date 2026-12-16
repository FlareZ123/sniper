#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using Mask = uint16_t;
struct Tree { array<Mask, 9> adj{}; };

string rootedCode(const Tree& t, int u, int parent) {
    vector<string> children;
    Mask todo = t.adj[u] & ~(parent < 0 ? Mask(0) : Mask(1u << parent));
    while (todo) {
        int v = __builtin_ctz(static_cast<unsigned>(todo));
        todo &= Mask(todo - 1);
        children.push_back(rootedCode(t, v, u));
    }
    sort(children.begin(), children.end());
    string out = "(";
    for (const auto& child : children) out += child;
    return out + ")";
}
string unrootedCode(const Tree& t) {
    string best;
    bool first = true;
    for (int root = 0; root < 9; ++root) {
        string code = rootedCode(t, root, -1);
        if (first || code < best) best = code, first = false;
    }
    return best;
}
void decodePrufer(uint32_t code, Tree& t) {
    t.adj.fill(0);
    int sequence[7], degree[9];
    for (int i = 0; i < 9; ++i) degree[i] = 1;
    for (int i = 0; i < 7; ++i) {
        sequence[i] = static_cast<int>(code % 9);
        code /= 9;
        ++degree[sequence[i]];
    }
    for (int x : sequence) {
        int leaf = 0;
        while (degree[leaf] != 1) ++leaf;
        t.adj[leaf] |= Mask(1u << x);
        t.adj[x] |= Mask(1u << leaf);
        --degree[leaf];
        --degree[x];
    }
    int a = -1, b = -1;
    for (int i = 0; i < 9; ++i) if (degree[i] == 1) {
        if (a < 0) a = i;
        else b = i;
    }
    t.adj[a] |= Mask(1u << b);
    t.adj[b] |= Mask(1u << a);
}
Mask pathEndpoints(const Tree& g, int u, Mask seen, int remaining) {
    if (remaining == 1) return g.adj[u] & ~seen;
    Mask result = 0, next = g.adj[u] & ~seen;
    while (next) {
        int v = __builtin_ctz(static_cast<unsigned>(next));
        next &= Mask(next - 1);
        result |= pathEndpoints(g, v, seen | Mask(1u << v), remaining - 1);
    }
    return result;
}
bool isC6Free(const Tree& g) {
    for (int start = 0; start < 9; ++start) {
        auto walk = [&](auto&& self, int u, Mask seen, int length) -> bool {
            if (length == 6) return (g.adj[u] & Mask(1u << start)) != 0;
            Mask next = g.adj[u] & ~seen;
            while (next) {
                int v = __builtin_ctz(static_cast<unsigned>(next));
                next &= Mask(next - 1);
                if (v > start && self(self, v, seen | Mask(1u << v), length + 1))
                    return true;
            }
            return false;
        };
        if (walk(walk, start, Mask(1u << start), 1)) return false;
    }
    return true;
}
bool isC6Saturated(const Tree& g) {
    if (!isC6Free(g)) return false;
    const Mask all = Mask((1u << 9) - 1);
    for (int u = 0; u < 9; ++u) {
        const Mask endpoints = pathEndpoints(g, u, Mask(1u << u), 5);
        const Mask nonNeighbours = all & ~(g.adj[u] | Mask(1u << u));
        if (endpoints != nonNeighbours) return false;
    }
    return true;
}
int main() {
    map<string, Tree> representatives;
    uint32_t sequences = 1;
    for (int i = 0; i < 7; ++i) sequences *= 9;
    Tree tree;
    for (uint32_t code = 0; code < sequences; ++code) {
        decodePrufer(code, tree);
        representatives.emplace(unrootedCode(tree), tree);
    }
    cerr << "Prufer sequences: " << sequences
         << "; unlabelled tree types: " << representatives.size() << "\n";
    if (representatives.size() != 47) return 2;
    uint64_t tested[4] = {}, c6free[4] = {}, saturated[4] = {};
    for (const auto& [key, base] : representatives) {
        Tree g = base;
        vector<pair<int, int>> chords;
        for (int u = 0; u < 9; ++u)
            for (int v = u + 1; v < 9; ++v)
                if (!(g.adj[u] & Mask(1u << v))) chords.emplace_back(u, v);
        auto enumerate = [&](auto&& self, int first, int added) -> void {
            ++tested[added];
            const bool free = isC6Free(g);
            if (free) ++c6free[added];
            if (isC6Saturated(g)) ++saturated[added];
            if (added == 3) return;
            for (int i = first; i < static_cast<int>(chords.size()); ++i) {
                auto [u, v] = chords[i];
                g.adj[u] |= Mask(1u << v);
                g.adj[v] |= Mask(1u << u);
                self(self, i + 1, added + 1);
                g.adj[u] &= Mask(~(1u << v));
                g.adj[v] &= Mask(~(1u << u));
            }
        };
        enumerate(enumerate, 0, 0);
    }
    for (int c = 0; c < 4; ++c)
        cout << c << " " << tested[c] << " " << c6free[c]
             << " " << saturated[c] << "\n";
}
