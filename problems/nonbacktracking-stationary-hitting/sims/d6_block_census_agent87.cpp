// Exhaustive rooted biconnected Eulerian-block census for the d=6 cap dual.
// Compile: g++ -O3 -std=c++17 d6_block_census_agent87.cpp -o d6_census
// Run: ./d6_census 9
//
// For q=9, root neighbours are normalized to {1,...,r} by relabelling,
// r in {2,4}. Every rooted isomorphism class is represented. For each
// assignment d_i in {2,4,6}, enumerate all simple graphs on nonroot
// vertices with induced degrees d_i - 1_{i<=r}. The recursive maximum-residual
// degree generator enumerates each such graph exactly once.
//
// The score is evaluated in long double using the grounded Green matrix.
// If Q is the inverse Laplacian minor grounded at root 0, then for target v
// and its neighbour set N(v):
//   x_u = Q_vv - Q_uv,
//   G_uw = Q_uw - Q_uv - Q_vw + Q_vv,
//   y = (I - G/5)^(-1) x,
// and the target-star cross-current is (4/5) x^T y.
// This is an exploratory floating-point census; exact rational checks of
// the two extremal graphs are in d6_cap_exact_check_agent87.py.

#include <bits/stdc++.h>
using namespace std;

static constexpr long double c = 8333.0L / 96390.0L;
static constexpr long double M1 = -19931.0L / 96390.0L;
static constexpr long double M2 = -19931.0L / 48195.0L;

int n = 9, N = 8, rootdeg = 2;
long long complete_count = 0, bicon_count = 0;
long double best = -1e100L, bestS = 0, bestSM = 0, bestMR = 0;
int bestRootdeg = 0;
uint16_t bestAdj[10] = {};
int bestDeg[10] = {};
uint16_t adjg[10] = {};
int degG[10] = {};

bool eg_graphical(const vector<int>& a) {
    int m = (int)a.size();
    long long sum = 0;
    vector<int> d = a;
    for (int x : d) {
        if (x < 0 || x >= m) return false;
        sum += x;
    }
    if (sum & 1) return false;
    sort(d.begin(), d.end(), greater<int>());
    vector<long long> pref(m + 1, 0);
    for (int i = 0; i < m; i++) pref[i + 1] = pref[i] + d[i];
    for (int k = 1; k <= m; k++) {
        long long rhs = 1LL * k * (k - 1);
        for (int i = k; i < m; i++) rhs += min(k, d[i]);
        if (pref[k] > rhs) return false;
    }
    return true;
}

bool connected_after(int removed) {
    int start = -1;
    for (int i = 0; i < n; i++) if (i != removed) { start = i; break; }
    uint16_t seen = 0;
    int q[10], head = 0, tail = 0;
    q[tail++] = start;
    seen |= (uint16_t)(1u << start);
    while (head < tail) {
        int u = q[head++];
        for (int v = 0; v < n; v++) {
            if (v != removed && (adjg[u] & (1u << v)) && !(seen & (1u << v))) {
                seen |= (uint16_t)(1u << v);
                q[tail++] = v;
            }
        }
    }
    return tail == n - 1;
}

bool biconnected() {
    for (int r = 0; r < n; r++) if (!connected_after(r)) return false;
    return true;
}

bool solve(int k, long double A[10][10], long double b[10], long double x[10]) {
    long double M[10][11] = {};
    for (int i = 0; i < k; i++) {
        for (int j = 0; j < k; j++) M[i][j] = A[i][j];
        M[i][k] = b[i];
    }
    for (int col = 0; col < k; col++) {
        int piv = col;
        for (int r = col + 1; r < k; r++)
            if (fabsl(M[r][col]) > fabsl(M[piv][col])) piv = r;
        if (fabsl(M[piv][col]) < 1e-24L) return false;
        if (piv != col) for (int j = col; j <= k; j++) swap(M[piv][j], M[col][j]);
        long double z = M[col][col];
        for (int j = col; j <= k; j++) M[col][j] /= z;
        for (int r = 0; r < k; r++) if (r != col) {
            z = M[r][col];
            if (z) for (int j = col; j <= k; j++) M[r][j] -= z * M[col][j];
        }
    }
    for (int i = 0; i < k; i++) x[i] = M[i][k];
    return true;
}

bool invert(int k, long double A[10][10], long double inv[10][10]) {
    long double M[10][20] = {};
    for (int i = 0; i < k; i++)
        for (int j = 0; j < k; j++) {
            M[i][j] = A[i][j];
            M[i][k + j] = (i == j);
        }
    for (int col = 0; col < k; col++) {
        int piv = col;
        for (int r = col + 1; r < k; r++)
            if (fabsl(M[r][col]) > fabsl(M[piv][col])) piv = r;
        if (fabsl(M[piv][col]) < 1e-24L) return false;
        if (piv != col) for (int j = 0; j < 2 * k; j++) swap(M[piv][j], M[col][j]);
        long double z = M[col][col];
        for (int j = 0; j < 2 * k; j++) M[col][j] /= z;
        for (int r = 0; r < k; r++) if (r != col) {
            z = M[r][col];
            if (z) for (int j = 0; j < 2 * k; j++) M[r][j] -= z * M[col][j];
        }
    }
    for (int i = 0; i < k; i++)
        for (int j = 0; j < k; j++) inv[i][j] = M[i][k + j];
    return true;
}

long double calc_score() {
    long double L[10][10] = {}, Q[10][10] = {};
    for (int i = 1; i < n; i++) {
        L[i - 1][i - 1] = degG[i];
        for (int j = 1; j < n; j++)
            if (i != j && (adjg[i] & (1u << j))) L[i - 1][j - 1] = -1.0L;
    }
    if (!invert(N, L, Q)) return -1e90L;

    long double S = 0;
    for (int v = 1; v < n; v++) {
        int neigh[7], k = 0;
        for (int u = 0; u < n; u++) if (adjg[v] & (1u << u)) neigh[k++] = u;
        long double G[10][10] = {}, x[10] = {}, y[10] = {};
        for (int i = 0; i < k; i++) {
            int u = neigh[i];
            long double Quv = (u == 0 ? 0.0L : Q[u - 1][v - 1]);
            x[i] = Q[v - 1][v - 1] - Quv;
            for (int j = 0; j < k; j++) {
                int w = neigh[j];
                long double Quw = (u == 0 || w == 0) ? 0.0L : Q[u - 1][w - 1];
                long double Qwv = (w == 0 ? 0.0L : Q[w - 1][v - 1]);
                G[i][j] = Quw - Quv - Qwv + Q[v - 1][v - 1];
            }
        }
        long double T[10][10] = {};
        for (int i = 0; i < k; i++)
            for (int j = 0; j < k; j++)
                T[i][j] = (i == j ? 1.0L : 0.0L) - 0.2L * G[i][j];
        if (!solve(k, T, x, y)) return -1e90L;
        long double dot = 0;
        for (int i = 0; i < k; i++) dot += x[i] * y[i];
        S += 0.8L * dot - 1.0L / 6.0L;
    }
    return S;
}

void record_graph() {
    complete_count++;
    if (!biconnected()) return;
    bicon_count++;

    long double S = calc_score();
    long double sumM = 0;
    for (int i = 1; i < n; i++)
        sumM += (degG[i] == 6 ? 0.0L : (degG[i] == 4 ? M1 : M2));
    long double Mr = (rootdeg == 2 ? M1 : M2);
    long double margin = S - c * (n - 1) + sumM - Mr;

    if (margin > best) {
        best = margin;
        bestS = S;
        bestSM = sumM;
        bestMR = Mr;
        bestRootdeg = rootdeg;
        for (int i = 0; i < n; i++) {
            bestAdj[i] = adjg[i];
            bestDeg[i] = degG[i];
        }
    }
}

void rec(vector<int> rem, vector<int> verts) {
    if (verts.empty()) {
        for (int x : rem) if (x != 0) return;
        record_graph();
        return;
    }

    int pos = 0;
    for (int i = 1; i < (int)verts.size(); i++)
        if (rem[i] > rem[pos] || (rem[i] == rem[pos] && verts[i] < verts[pos])) pos = i;

    int u = verts[pos], r = rem[pos];
    vector<int> others, otherRem;
    for (int i = 0; i < (int)verts.size(); i++) if (i != pos) {
        others.push_back(verts[i]);
        otherRem.push_back(rem[i]);
    }
    if (r < 0 || r > (int)others.size()) return;
    if (r == 0) {
        if (!eg_graphical(otherRem)) return;
        rec(otherRem, others);
        return;
    }

    vector<int> eligible;
    for (int i = 0; i < (int)others.size(); i++) if (otherRem[i] > 0) eligible.push_back(i);
    if ((int)eligible.size() < r) return;

    vector<int> picked;
    function<void(int,int)> choose = [&](int at, int need) {
        if (need == 0) {
            vector<int> nextRem = otherRem;
            for (int idx : picked) if (--nextRem[idx] < 0) return;
            if (!eg_graphical(nextRem)) return;

            for (int idx : picked) {
                int v = others[idx];
                adjg[u] |= (uint16_t)(1u << v);
                adjg[v] |= (uint16_t)(1u << u);
            }
            rec(nextRem, others);
            for (int idx : picked) {
                int v = others[idx];
                adjg[u] &= (uint16_t)~(1u << v);
                adjg[v] &= (uint16_t)~(1u << u);
            }
            return;
        }
        if ((int)eligible.size() - at < need) return;
        for (int j = at; j < (int)eligible.size(); j++) {
            picked.push_back(eligible[j]);
            choose(j + 1, need - 1);
            picked.pop_back();
        }
    };
    choose(0, r);
}

int main(int argc, char** argv) {
    n = (argc > 1 ? atoi(argv[1]) : 9);
    N = n - 1;
    if (n < 4 || n > 10) {
        cerr << "supported n range is 4..10\n";
        return 2;
    }

    for (int rd : {2, 4}) {
        rootdeg = rd;
        long long seqs = 1;
        for (int i = 0; i < N; i++) seqs *= 3;

        for (long long code = 0; code < seqs; code++) {
            vector<int> rem(N);
            long long x = code;
            for (int i = 0; i < N; i++) {
                int d = 2 + 2 * (x % 3);
                x /= 3;
                rem[i] = d - (i < rootdeg ? 1 : 0);
            }
            if (!eg_graphical(rem)) continue;

            fill(begin(adjg), end(adjg), 0);
            fill(begin(degG), end(degG), 0);
            for (int i = 1; i <= rootdeg; i++) {
                adjg[0] |= (uint16_t)(1u << i);
                adjg[i] |= 1u;
                degG[0]++;
                degG[i]++;
            }
            for (int i = 0; i < N; i++) degG[i + 1] = rem[i] + (i < rootdeg ? 1 : 0);

            vector<int> verts;
            for (int i = 1; i < n; i++) verts.push_back(i);
            rec(rem, verts);
        }
    }

    cerr << setprecision(18)
         << "n=" << n
         << " complete=" << complete_count
         << " biconnected=" << bicon_count
         << " best_margin=" << best
         << " S=" << bestS
         << " sumM=" << bestSM
         << " Mr=" << bestMR
         << " rootdeg=" << bestRootdeg
         << "\n";

    cout << "degrees";
    for (int i = 0; i < n; i++) cout << " " << bestDeg[i];
    cout << "\nedges";
    for (int i = 0; i < n; i++)
        for (int j = i + 1; j < n; j++)
            if (bestAdj[i] & (1u << j)) cout << " (" << i << "," << j << ")";
    cout << "\n";
    return 0;
}
