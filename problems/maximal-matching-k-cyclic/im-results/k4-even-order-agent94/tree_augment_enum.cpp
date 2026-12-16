#include <bits/stdc++.h>
using namespace std;

static constexpr int N = 10;
static constexpr uint32_t STATES = 1u << (2 * N);

struct Val {
    uint64_t count = 0;
    uint64_t sum = 0;
};

static uint32_t adjm[N];
static uint32_t seen[STATES];
static uint64_t memoCount[STATES];
static uint64_t memoSum[STATES];
static uint32_t generation = 1;

static Val solve(uint32_t todo, uint32_t exposed) {
    const uint32_t key = todo | (exposed << N);
    if (seen[key] == generation) return {memoCount[key], memoSum[key]};

    Val out;
    if (todo == 0) {
        out = {1, 0};
    } else {
        const int x = __builtin_ctz(todo);
        const uint32_t rest = todo ^ (1u << x);

        // Leave x unmatched. It must be nonadjacent to all previously
        // exposed vertices; future exposed vertices are checked when added.
        if ((adjm[x] & exposed) == 0) {
            const Val child = solve(rest, exposed | (1u << x));
            out.count += child.count;
            out.sum += child.sum;
        }

        // Or match x to one of its still-unprocessed neighbours.
        uint32_t choices = rest & adjm[x];
        while (choices) {
            const int y = __builtin_ctz(choices);
            choices &= choices - 1;
            const Val child = solve(rest ^ (1u << y), exposed);
            out.count += child.count;
            out.sum += child.sum + child.count;
        }
    }

    seen[key] = generation;
    memoCount[key] = out.count;
    memoSum[key] = out.sum;
    return out;
}

static string fraction(uint64_t a, uint64_t b) {
    const uint64_t g = std::gcd(a, b);
    return to_string(a / g) + "/" + to_string(b / g);
}

int main(int argc, char** argv) {
    if (argc != 3) {
        cerr << "usage: tree_augment_enum TREES_FILE MAX_GRAPHS_FILE\n";
        return 2;
    }

    ifstream in(argv[1]);
    if (!in) throw runtime_error("cannot open tree list");
    vector<array<uint16_t, N>> bestGraphs;
    uint64_t total = 0;
    uint64_t bestSum = 0, bestDen = 1, secondSum = 0, secondDen = 1;
    string line;

    while (getline(in, line)) {
        stringstream ss(line);
        vector<pair<int, int>> treeEdges;
        int u, v;
        uint32_t base[N] = {};
        while (ss >> u >> v) {
            if (u < 0 || u >= N || v < 0 || v >= N || u == v)
                throw runtime_error("invalid tree edge");
            treeEdges.push_back({u, v});
            base[u] |= 1u << v;
            base[v] |= 1u << u;
        }
        if (treeEdges.size() != N - 1)
            throw runtime_error("input row is not an n-vertex tree edge list");

        vector<pair<int, int>> absent;
        for (int a = 0; a < N; ++a)
            for (int b = a + 1; b < N; ++b)
                if (((base[a] >> b) & 1u) == 0) absent.push_back({a, b});
        if (absent.size() != 36)
            throw runtime_error("unexpected number of non-tree edges");

        // Every connected 10-vertex, 13-edge graph is a spanning tree
        // plus four of these 36 non-tree edges.
        for (int i = 0; i < (int)absent.size(); ++i)
        for (int j = i + 1; j < (int)absent.size(); ++j)
        for (int k = j + 1; k < (int)absent.size(); ++k)
        for (int l = k + 1; l < (int)absent.size(); ++l) {
            for (int a = 0; a < N; ++a) adjm[a] = base[a];
            auto addEdge = [&](int z) {
                const auto [x, y] = absent[z];
                adjm[x] |= 1u << y;
                adjm[y] |= 1u << x;
            };
            addEdge(i); addEdge(j); addEdge(k); addEdge(l);

            if (++generation == 0) {
                memset(seen, 0, sizeof(seen));
                generation = 1;
            }
            const Val value = solve((1u << N) - 1, 0);
            ++total;

            if ((__int128)value.sum * bestDen >
                (__int128)bestSum * value.count) {
                secondSum = bestSum;
                secondDen = bestDen;
                bestSum = value.sum;
                bestDen = value.count;
                bestGraphs.clear();
                array<uint16_t, N> masks{};
                for (int a = 0; a < N; ++a) masks[a] = (uint16_t)adjm[a];
                bestGraphs.push_back(masks);
            } else if ((__int128)value.sum * bestDen ==
                       (__int128)bestSum * value.count) {
                array<uint16_t, N> masks{};
                for (int a = 0; a < N; ++a) masks[a] = (uint16_t)adjm[a];
                bestGraphs.push_back(masks);
            } else if ((__int128)value.sum * secondDen >
                       (__int128)secondSum * value.count) {
                secondSum = value.sum;
                secondDen = value.count;
            }
        }
    }

    ofstream out(argv[2]);
    if (!out) throw runtime_error("cannot create maximizer certificate");
    for (const auto& masks : bestGraphs) {
        for (int i = 0; i < N; ++i) out << masks[i] << (i + 1 == N ? '\\n' : ' ');
    }

    cout << "tree_augmentations=" << total
         << " maximum=" << fraction(bestSum, bestDen)
         << " second=" << fraction(secondSum, secondDen)
         << " maximizing_presentations=" << bestGraphs.size() << "\n";
    if (!bestGraphs.empty()) {
        cout << "witness_edges=";
        for (int i = 0; i < N; ++i)
            for (int j = i + 1; j < N; ++j)
                if ((bestGraphs[0][i] >> j) & 1u)
                    cout << i << "-" << j << ",";
        cout << "\n";
    }
}
