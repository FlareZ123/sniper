#include <bits/stdc++.h>
using namespace std;
struct Edge { int u, v; };

int main(int argc, char **argv) {
    string input = argc > 1 ? argv[1] : "connected8_edges.txt";
    string output = argc > 2 ? argv[2] : "connected9-witnesses.csv";
    ifstream in(input);
    if (!in) {
        cerr << "cannot open " << input << "\n";
        return 1;
    }
    ofstream out(output);
    out << "seed_g6,added_vertex_mask,edge_label_mask,edge_count,gray_steps\n";

    string line;
    long long candidates = 0, elementary = 0, mod4Good = 0, parityBad = 0;
    long long totalSteps = 0;
    int maxEdges = 0, maxParityBadEdges = 0, maxSteps = 0, maxRed = 0;
    int initialWitnesses = 0;

    while (getline(in, line)) {
        if (line.empty()) continue;
        stringstream ss(line);
        string g6;
        int baseM;
        ss >> g6 >> baseM;
        vector<Edge> base(baseM);
        for (auto &e : base) {
            string token;
            ss >> token;
            auto split = token.find('-');
            e = {stoi(token.substr(0, split)), stoi(token.substr(split + 1))};
        }

        for (int add = 1; add < 256; add++) {
            candidates++;
            vector<Edge> E = base;
            for (int v = 0; v < 8; v++)
                if ((add >> v) & 1) E.push_back({v, 8});
            int m = (int)E.size();
            maxEdges = max(maxEdges, m);

            int d[9] = {};
            vector<vector<int>> incident(9);
            for (int i = 0; i < m; i++) {
                auto e = E[i];
                d[e.u]++;
                d[e.v]++;
                incident[e.u].push_back(i);
                incident[e.v].push_back(i);
            }

            vector<vector<int>> h(9);
            for (auto e : E) {
                if ((d[e.u] & 1) == (d[e.v] & 1)) {
                    h[e.u].push_back(e.v);
                    h[e.v].push_back(e.u);
                }
            }

            int color[9];
            fill(color, color + 9, -1);
            vector<vector<int>> components;
            bool bipartite = true;
            for (int s = 0; s < 9 && bipartite; s++) {
                if (color[s] >= 0) continue;
                vector<int> component;
                queue<int> q;
                color[s] = 0;
                q.push(s);
                while (!q.empty()) {
                    int u = q.front();
                    q.pop();
                    component.push_back(u);
                    for (int v : h[u]) {
                        if (color[v] < 0) {
                            color[v] = color[u] ^ 1;
                            q.push(v);
                        } else if (color[v] == color[u]) {
                            bipartite = false;
                            break;
                        }
                    }
                }
                components.push_back(move(component));
            }
            if (!bipartite) continue;

            int colorSum = accumulate(color, color + 9, 0);
            if (colorSum & 1) {
                auto it = find_if(components.begin(), components.end(),
                    [](const vector<int> &C) { return C.size() & 1; });
                if (it == components.end()) continue;
                for (int v : *it) color[v] ^= 1;
            }
            elementary++;

            int pParity = 0;
            for (int v = 0; v < 9; v++)
                pParity ^= (color[v] ^ ((d[v] / 2) & 1));
            if (!(pParity & 1)) {
                mod4Good++;
                continue;
            }
            parityBad++;
            maxParityBadEdges = max(maxParityBadEdges, m);

            vector<int> redDegree(9);
            int weight[9];
            for (int v = 0; v < 9; v++) weight[v] = d[v] & 7;
            vector<char> violated(m);
            int badCount = 0;
            for (int i = 0; i < m; i++) {
                auto e = E[i];
                violated[i] = (weight[e.u] == weight[e.v]);
                badCount += violated[i];
            }

            bool found = badCount == 0;
            uint64_t limit = 1ULL << m, previous = 0, solution = 0;
            int steps = 1;
            vector<int> mark(m, -1);

            for (uint64_t t = 1; t < limit && !found; t++) {
                uint64_t gray = t ^ (t >> 1);
                uint64_t diff = gray ^ previous;
                int k = __builtin_ctzll(diff);
                auto e = E[k];
                vector<int> affected;
                affected.reserve(16);
                for (int ei : incident[e.u]) {
                    if (mark[ei] != (int)t) {
                        mark[ei] = (int)t;
                        affected.push_back(ei);
                    }
                }
                for (int ei : incident[e.v]) {
                    if (mark[ei] != (int)t) {
                        mark[ei] = (int)t;
                        affected.push_back(ei);
                    }
                }
                for (int ei : affected) badCount -= violated[ei];
                if ((gray >> k) & 1) {
                    redDegree[e.u]++;
                    redDegree[e.v]++;
                } else {
                    redDegree[e.u]--;
                    redDegree[e.v]--;
                }
                weight[e.u] = (d[e.u] + 2 * redDegree[e.u]) & 7;
                weight[e.v] = (d[e.v] + 2 * redDegree[e.v]) & 7;
                for (int ei : affected) {
                    auto z = E[ei];
                    violated[ei] = (weight[z.u] == weight[z.v]);
                    badCount += violated[ei];
                }
                steps++;
                if (!badCount) {
                    found = true;
                    solution = gray;
                }
                previous = gray;
            }

            if (!found) {
                cerr << "ORDER-NINE COUNTEREXAMPLE seed=" << g6
                     << " add=" << add << " edges=" << m << "\n";
                return 2;
            }
            totalSteps += steps;
            maxSteps = max(maxSteps, steps);
            maxRed = max(maxRed, __builtin_popcountll(solution));
            if (steps == 1) initialWitnesses++;
            out << g6 << "," << add << "," << solution << ","
                << m << "," << steps << "\n";
        }
    }

    cout << "connected8_seeds=11117 extensions=" << candidates
         << " elementary_extensions=" << elementary
         << " mod4_good_extensions=" << mod4Good
         << " parity_bad_extensions=" << parityBad
         << " max_edges_all=" << maxEdges
         << " max_edges_parity_bad=" << maxParityBadEdges
         << " total_gray_steps=" << totalSteps
         << " max_steps_to_witness=" << maxSteps
         << " max_red_in_first_witness=" << maxRed
         << " first_all_one_witnesses=" << initialWitnesses << "\n";
}
