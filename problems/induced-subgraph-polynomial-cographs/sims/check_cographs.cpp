#include <algorithm>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;

struct Ref { int n; int id; };
struct Node { int op; vector<Ref> ch; }; // op 0=union, 1=join, -1=leaf

static vector<Node> forms[16];
static vector<vector<uint16_t>> P[15], Pc[15];
static vector<int> lens(16, 0), offs[16];

static uint64_t choose_int(int n, int k) {
    if (k < 0 || k > n) return 0;
    uint64_t r = 1;
    for (int i = 1; i <= k; i++) r = r * (n - i + 1) / i;
    return r;
}

static void init_offsets() {
    for (int n = 0; n <= 15; n++) {
        offs[n].resize(n + 1);
        int z = 0;
        for (int k = 0; k <= n; k++) {
            offs[n][k] = z;
            z += int(choose_int(k, 2)) + 1;
        }
        lens[n] = z;
    }
}

static vector<uint16_t> one_poly() {
    vector<uint16_t> a(lens[0]);
    a[0] = 1;
    return a;
}

static vector<uint16_t> multiply_poly(const vector<uint16_t>& A, int na,
                                      const vector<uint16_t>& B, int nb) {
    vector<uint16_t> C(lens[na + nb], 0);
    for (int k = 0; k <= na; k++) {
        for (int e = 0; e <= int(choose_int(k, 2)); e++) {
            uint16_t a = A[offs[na][k] + e];
            if (!a) continue;
            for (int l = 0; l <= nb; l++) {
                for (int f = 0; f <= int(choose_int(l, 2)); f++) {
                    uint16_t b = B[offs[nb][l] + f];
                    if (!b) continue;
                    size_t ix = offs[na + nb][k + l] + e + f;
                    C[ix] = uint16_t(C[ix] + uint32_t(a) * b);
                }
            }
        }
    }
    return C;
}

static vector<uint16_t> transform_poly(const vector<uint16_t>& A, int n) {
    vector<uint16_t> C(lens[n], 0);
    for (int k = 0; k <= n; k++) {
        int top = int(choose_int(k, 2));
        for (int e = 0; e <= top; e++)
            C[offs[n][k] + top - e] = A[offs[n][k] + e];
    }
    return C;
}

static const vector<uint16_t>& child_poly(const Ref& r, int parent_op) {
    return parent_op == 0 ? P[r.n][r.id] : Pc[r.n][r.id];
}

static vector<uint16_t> root_poly(const Node& t, int n) {
    vector<uint16_t> a = one_poly();
    int cur = 0;
    for (const Ref& c : t.ch) {
        a = multiply_poly(a, cur, child_poly(c, t.op), c.n);
        cur += c.n;
    }
    if (t.op == 1) a = transform_poly(a, n);
    return a;
}

static pair<vector<uint16_t>, vector<uint16_t>> both_poly(const Node& t, int n) {
    vector<uint16_t> a = one_poly();
    int cur = 0;
    for (const Ref& c : t.ch) {
        a = multiply_poly(a, cur, child_poly(c, t.op), c.n);
        cur += c.n;
    }
    vector<uint16_t> p = t.op == 1 ? transform_poly(a, n) : a;
    vector<uint16_t> pc = t.op == 0 ? transform_poly(a, n) : a;
    return {move(p), move(pc)};
}

static uint64_t hash_poly(const vector<uint16_t>& p) {
    uint64_t h = 1469598103934665603ULL;
    for (uint16_t x : p) {
        h ^= uint8_t(x & 255);
        h *= 1099511628211ULL;
        h ^= uint8_t(x >> 8);
        h *= 1099511628211ULL;
    }
    return h;
}

static vector<vector<int>> integer_partitions(int n, int hi = 14) {
    vector<vector<int>> out;
    vector<int> cur;
    function<void(int, int)> rec = [&](int rem, int mx) {
        if (rem == 0) {
            if (cur.size() >= 2) out.push_back(cur);
            return;
        }
        for (int x = min(rem, mx); x >= 1; x--) {
            cur.push_back(x);
            rec(rem - x, x);
            cur.pop_back();
        }
    };
    rec(n, hi);
    return out;
}

static vector<vector<Ref>> combos(const vector<Ref>& group, int m) {
    vector<vector<Ref>> out;
    vector<Ref> cur;
    function<void(int, int)> rec = [&](int start, int left) {
        if (!left) {
            out.push_back(cur);
            return;
        }
        for (int i = start; i < (int)group.size(); i++) {
            cur.push_back(group[i]);
            rec(i, left - 1);
            cur.pop_back();
        }
    };
    rec(0, m);
    return out;
}

static vector<uint32_t> adjacency(int n, int id) {
    const Node& t = forms[n][id];
    vector<uint32_t> adj(n, 0);
    int offset = 0;
    vector<pair<int, int>> ranges;
    for (const Ref& c : t.ch) {
        vector<uint32_t> ca = adjacency(c.n, c.id);
        for (int i = 0; i < c.n; i++)
            for (int j = 0; j < c.n; j++)
                if (ca[i] & (1u << j)) adj[offset + i] |= (1u << (offset + j));
        ranges.push_back({offset, c.n});
        offset += c.n;
    }
    if (t.op == 1) {
        for (size_t a = 0; a < ranges.size(); a++) {
            for (size_t b = a + 1; b < ranges.size(); b++) {
                auto [oa, na] = ranges[a];
                auto [ob, nb] = ranges[b];
                for (int i = 0; i < na; i++)
                    for (int j = 0; j < nb; j++) {
                        adj[oa + i] |= 1u << (ob + j);
                        adj[ob + j] |= 1u << (oa + i);
                    }
            }
        }
    }
    return adj;
}

static void direct_check(int maxn) {
    for (int n = 1; n <= maxn; n++) {
        for (int id = 0; id < (int)forms[n].size(); id++) {
            auto adj = adjacency(n, id);
            vector<uint16_t> direct(lens[n], 0);
            for (unsigned mask = 0; mask < (1u << n); mask++) {
                int k = __builtin_popcount(mask), twice = 0;
                for (int v = 0; v < n; v++)
                    if (mask & (1u << v))
                        twice += __builtin_popcount(adj[v] & mask);
                int e = twice / 2;
                direct[offs[n][k] + e]++;
            }
            if (direct != P[n][id]) {
                cerr << "direct subset mismatch at n=" << n << " id=" << id << "\n";
                exit(6);
            }
        }
    }
    cerr << "direct subset verification passed through order " << maxn << "\n";
}

static void build_order(int n) {
    forms[n].reserve(n == 14 ? 450000 : 140000);
    for (int op = 0; op <= 1; op++) {
        map<int, vector<Ref>> groups;
        for (int k = 1; k < n; k++) {
            for (int id = 0; id < (int)forms[k].size(); id++) {
                int childop = forms[k][id].op;
                if (childop == -1 || childop != op) groups[k].push_back({k, id});
            }
        }
        for (const auto& part : integer_partitions(n)) {
            map<int, int> mult;
            for (int s : part) mult[s]++;
            vector<vector<vector<Ref>>> opts;
            for (auto [s, m] : mult) opts.push_back(combos(groups[s], m));
            bool ok = true;
            for (auto& o : opts) if (o.empty()) ok = false;
            if (!ok) continue;
            vector<Ref> chosen;
            function<void(int)> rec = [&](int q) {
                if (q == (int)opts.size()) {
                    Node t;
                    t.op = op;
                    t.ch = chosen;
                    forms[n].push_back(move(t));
                    return;
                }
                for (const auto& block : opts[q]) {
                    size_t old = chosen.size();
                    chosen.insert(chosen.end(), block.begin(), block.end());
                    rec(q + 1);
                    chosen.resize(old);
                }
            };
            rec(0);
        }
    }
    P[n].reserve(forms[n].size());
    Pc[n].reserve(forms[n].size());
    for (const Node& t : forms[n]) {
        auto z = both_poly(t, n);
        P[n].push_back(move(z.first));
        Pc[n].push_back(move(z.second));
    }
    cerr << "built n=" << n << " count=" << forms[n].size() << "\n";
}

int main() {
    init_offsets();
    forms[1].push_back(Node{-1, {}});
    P[1].push_back(vector<uint16_t>{1, 1});
    Pc[1].push_back(vector<uint16_t>{1, 1});
    int expected[] = {0, 1, 2, 4, 10, 24, 66, 180, 522, 1532,
                      4624, 14136, 43930, 137908, 437502, 1399068};
    for (int n = 2; n <= 14; n++) {
        build_order(n);
        if ((int)forms[n].size() != expected[n]) {
            cerr << "bad count " << n << " got " << forms[n].size()
                 << " expected " << expected[n] << "\n";
            return 2;
        }
    }
    direct_check(8);

    unordered_map<uint64_t, Node> seen;
    seen.reserve(1500000);
    long long total = 0;
    int n = 15;
    for (int op = 0; op <= 1; op++) {
        map<int, vector<Ref>> groups;
        for (int k = 1; k < n; k++) {
            for (int id = 0; id < (int)forms[k].size(); id++) {
                int childop = forms[k][id].op;
                if (childop == -1 || childop != op) groups[k].push_back({k, id});
            }
        }
        for (const auto& part : integer_partitions(n)) {
            map<int, int> mult;
            for (int s : part) mult[s]++;
            vector<vector<vector<Ref>>> opts;
            for (auto [s, m] : mult) opts.push_back(combos(groups[s], m));
            bool ok = true;
            for (auto& o : opts) if (o.empty()) ok = false;
            if (!ok) continue;
            vector<Ref> chosen;
            function<void(int)> rec = [&](int q) {
                if (q == (int)opts.size()) {
                    Node t{op, chosen};
                    auto sig = root_poly(t, n);
                    uint64_t h = hash_poly(sig);
                    auto it = seen.find(h);
                    if (it != seen.end()) {
                        auto old = root_poly(it->second, n);
                        if (old == sig) {
                            cerr << "COLLISION n=15\n";
                            exit(3);
                        } else {
                            cerr << "HASH COLLISION\n";
                            exit(4);
                        }
                    }
                    seen.emplace(h, t);
                    total++;
                    return;
                }
                for (const auto& block : opts[q]) {
                    size_t old = chosen.size();
                    chosen.insert(chosen.end(), block.begin(), block.end());
                    rec(q + 1);
                    chosen.resize(old);
                }
            };
            rec(0);
        }
    }
    cout << "order=15 cographs=" << total
         << " distinct_P=" << seen.size() << "\n";
    if (total != expected[15]) return 5;
    cout << "PASS through order 15\n";
}
