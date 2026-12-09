#include <bits/stdc++.h>
using namespace std;

int main(int argc, char **argv) {
    string graphFile = argc > 1 ? argv[1] : "parity_bad8.g6";
    string inputFile = argc > 2 ? argv[2] : "parity_bad8.txt";
    string outputFile = argc > 3 ? argv[3] : "connected8-witnesses.csv";
    ifstream gf(graphFile), in(inputFile);
    if (!gf || !in) {
        cerr << "cannot open input files\n";
        return 1;
    }
    int N;
    if (!(in >> N)) return 1;
    ofstream out(outputFile);
    out << "seed_g6,min_red_edges,edge_label_mask,feasible_labelings,subsets_examined\n";
    long long total = 0, totalFeasible = 0;
    map<int, long long> hist;
    int maxm = 0;

    for (int gi = 0; gi < N; gi++) {
        string g6;
        if (!(gf >> g6)) {
            cerr << "missing graph6 row\n";
            return 1;
        }
        int n, m;
        if (!(in >> n >> m) || n != 8) {
            cerr << "bad graph header\n";
            return 1;
        }
        maxm = max(maxm, m);
        vector<pair<int, int>> E(m);
        int d[8] = {};
        vector<vector<int>> inc(8);
        for (int i = 0; i < m; i++) {
            int u, v;
            in >> u >> v;
            E[i] = {u, v};
            d[u]++;
            d[v]++;
            inc[u].push_back(i);
            inc[v].push_back(i);
        }

        vector<int> r(8);
        int W[8];
        for (int v = 0; v < 8; v++) W[v] = d[v] & 7;
        vector<char> violated(m);
        int badCount = 0;
        for (int i = 0; i < m; i++) {
            auto [u, v] = E[i];
            violated[i] = (W[u] == W[v]);
            badCount += violated[i];
        }

        unsigned long long limit = 1ULL << m, previous = 0, solution = 0;
        int best = badCount == 0 ? 0 : INT_MAX;
        long long feasibleCount = badCount == 0 ? 1 : 0;
        vector<int> mark(m, -1);

        for (unsigned long long t = 1; t < limit; t++) {
            unsigned long long gray = t ^ (t >> 1);
            unsigned long long diff = gray ^ previous;
            int k = __builtin_ctzll(diff);
            auto [u, v] = E[k];
            vector<int> affected;
            affected.reserve(16);
            for (int ei : inc[u]) {
                if (mark[ei] != (int)t) {
                    mark[ei] = (int)t;
                    affected.push_back(ei);
                }
            }
            for (int ei : inc[v]) {
                if (mark[ei] != (int)t) {
                    mark[ei] = (int)t;
                    affected.push_back(ei);
                }
            }
            for (int ei : affected) badCount -= violated[ei];
            if ((gray >> k) & 1) {
                r[u]++;
                r[v]++;
            } else {
                r[u]--;
                r[v]--;
            }
            W[u] = (d[u] + 2 * r[u]) & 7;
            W[v] = (d[v] + 2 * r[v]) & 7;
            for (int ei : affected) {
                auto [a, b] = E[ei];
                violated[ei] = (W[a] == W[b]);
                badCount += violated[ei];
            }
            if (!badCount) {
                int redCount = __builtin_popcountll(gray);
                feasibleCount++;
                if (redCount < best) {
                    best = redCount;
                    solution = gray;
                }
            }
            previous = gray;
        }

        if (best == INT_MAX) {
            cerr << "order-eight counterexample " << g6 << "\n";
            return 2;
        }
        total += (1LL << m);
        totalFeasible += feasibleCount;
        hist[best]++;
        out << g6 << "," << best << "," << solution << ","
            << feasibleCount << "," << (1ULL << m) << "\n";
    }

    string extra;
    if (gf >> extra) {
        cerr << "extra graph6 rows\n";
        return 1;
    }
    cout << "parity_bad_graphs=" << N << " max_edges=" << maxm
         << " subsets_examined=" << total
         << " feasible_labelings_total=" << totalFeasible
         << " min_red_hist=";
    for (auto [k, v] : hist) cout << k << ":" << v << " ";
    cout << "\n";
}
