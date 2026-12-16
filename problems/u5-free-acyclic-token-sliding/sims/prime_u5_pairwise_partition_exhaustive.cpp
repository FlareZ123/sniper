// Exhaustive TS3 check for all pairwise-transitive-partition presentations
// of orders 9 through 12. This is finite evidence, not a proof for all orders.
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U = uint32_t;

// Enumerate all nondecreasing threshold sequences. A sequence of length len
// with entries in [1, other+1] is exactly a shuffle of two fixed linear orders.
void gen(int len, int other, int pos, int lo, vector<int>& cur,
         vector<vector<int>>& out) {
    if (pos == len) {
        out.push_back(cur);
        return;
    }
    for (int x = lo; x <= other + 1; ++x) {
        cur[pos] = x;
        gen(len, other, pos + 1, x, cur, out);
    }
}
vector<vector<int>> seqs(int len, int other) {
    vector<vector<int>> out;
    vector<int> cur(len);
    gen(len, other, 0, 1, cur, out);
    return out;
}

// X,Y,Z have fixed internal orders. s,t,u encode the three pairwise shuffles
// X+Y, Y+Z, Z+X respectively, so each pairwise union is transitive.
vector<U> build(int a, int b, int c, const vector<int>& s,
                const vector<int>& t, const vector<int>& u) {
    int n = a + b + c;
    vector<U> out(n);
    auto edge = [&](int x, int y) { out[x] |= U(1) << y; };
    for (int i = 0; i < a; ++i)
        for (int j = i + 1; j < a; ++j) edge(i, j);
    for (int i = 0; i < b; ++i)
        for (int j = i + 1; j < b; ++j) edge(a + i, a + j);
    for (int i = 0; i < c; ++i)
        for (int j = i + 1; j < c; ++j) edge(a + b + i, a + b + j);
    for (int i = 0; i < a; ++i)
        for (int j = 0; j < b; ++j)
            if (j + 1 < s[i]) edge(a + j, i);
            else edge(i, a + j);
    for (int j = 0; j < b; ++j)
        for (int k = 0; k < c; ++k)
            if (k + 1 < t[j]) edge(a + b + k, a + j);
            else edge(a + j, a + b + k);
    for (int k = 0; k < c; ++k)
        for (int i = 0; i < a; ++i)
            if (i + 1 < u[k]) edge(i, a + b + k);
            else edge(a + b + k, i);
    return out;
}

// A closure of a pair under vertices that distinguish two current members
// is the smallest module containing that pair. A tournament is prime iff
// every such closure is the whole vertex set.
bool prime(const vector<U>& out) {
    int n = static_cast<int>(out.size());
    U all = (U(1) << n) - 1;
    vector<U> in(n);
    for (int i = 0; i < n; ++i)
        for (int j = 0; j < n; ++j)
            if ((out[j] >> i) & 1U) in[i] |= U(1) << j;
    for (int u = 0; u < n; ++u) {
        for (int v = u + 1; v < n; ++v) {
            U module = (U(1) << u) | (U(1) << v);
            while (true) {
                U add = 0;
                for (int w = 0; w < n; ++w) {
                    if (!(module >> w & 1U) &&
                        (module & in[w]) && (module & out[w]))
                        add |= U(1) << w;
                }
                if (!add) break;
                module |= add;
            }
            if (module != all) return false;
        }
    }
    return true;
}

bool transitive(const vector<U>& out, int a, int b, int c) {
    bool ab = (out[a] >> b) & 1U;
    bool ac = (out[a] >> c) & 1U;
    bool bc = (out[b] >> c) & 1U;
    return !((ab && bc && !ac) || (!ab && !bc && ac));
}

// Construct TS3 exactly and test reachability in both directions.
bool strong_ts3(const vector<U>& out, int& state_count) {
    int n = static_cast<int>(out.size());
    vector<int> id(1 << n, -1), states;
    for (int a = 0; a < n; ++a)
        for (int b = a + 1; b < n; ++b)
            for (int c = b + 1; c < n; ++c)
                if (transitive(out, a, b, c)) {
                    int mask = (1 << a) | (1 << b) | (1 << c);
                    id[mask] = static_cast<int>(states.size());
                    states.push_back(mask);
                }
    state_count = static_cast<int>(states.size());
    if (states.empty()) return false;
    vector<vector<int>> graph(state_count), reverse_graph(state_count);
    for (int i = 0; i < state_count; ++i) {
        int mask = states[i];
        for (int removed = 0; removed < n; ++removed) {
            if (!(mask >> removed & 1)) continue;
            for (int inserted = 0; inserted < n; ++inserted) {
                if ((mask >> inserted & 1) ||
                    !((out[removed] >> inserted) & 1U)) continue;
                int next = (mask ^ (1 << removed)) | (1 << inserted);
                if (id[next] >= 0) {
                    int j = id[next];
                    graph[i].push_back(j);
                    reverse_graph[j].push_back(i);
                }
            }
        }
    }
    auto reaches_all = [&](const vector<vector<int>>& g) {
        vector<char> seen(state_count);
        vector<int> queue = {0};
        seen[0] = 1;
        for (size_t h = 0; h < queue.size(); ++h) {
            for (int v : g[queue[h]]) {
                if (!seen[v]) {
                    seen[v] = 1;
                    queue.push_back(v);
                }
            }
        }
        return queue.size() == static_cast<size_t>(state_count);
    };
    return reaches_all(graph) && reaches_all(reverse_graph);
}

int main() {
    for (int n = 9; n <= 12; ++n) {
        uint64_t presentations = 0, prime_count = 0, failures = 0;
        for (int a = 1; a <= n - 2; ++a) {
            for (int b = 1; b <= n - a - 1; ++b) {
                int c = n - a - b;
                auto S = seqs(a, b), T = seqs(b, c), Uu = seqs(c, a);
                for (const auto& s : S)
                    for (const auto& t : T)
                        for (const auto& u : Uu) {
                            ++presentations;
                            auto tournament = build(a, b, c, s, t, u);
                            if (!prime(tournament)) continue;
                            ++prime_count;
                            int states = 0;
                            if (!strong_ts3(tournament, states)) {
                                ++failures;
                                cerr << "COUNTEREXAMPLE n=" << n
                                     << " parts=" << a << "," << b << "," << c
                                     << " states=" << states << "\n";
                                for (U row : tournament) cerr << row << ",";
                                cerr << "\n";
                                return 1;
                            }
                        }
            }
        }
        cout << "n=" << n << " presentations=" << presentations
             << " prime=" << prime_count << " TS3fail=" << failures << "\n";
    }
}
