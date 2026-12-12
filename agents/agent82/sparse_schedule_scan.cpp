#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>

using namespace std;

// Count successful preference words for a fixed sparse arrival schedule.
// Departure convention: a car is removed before an arrival iff age > meter.
static uint64_t count_success(int n, int meter, const vector<int>& gaps) {
    const int q = static_cast<int>(gaps.size()) + 1;
    if (n <= 0) return 0;
    vector<int> times(q, 0);
    for (int i = 1; i < q; ++i) times[i] = times[i - 1] + gaps[i - 1];

    uint64_t total = 1;
    for (int i = 0; i < q; ++i) total *= static_cast<uint64_t>(n);
    uint64_t good = 0;
    vector<int> pref(q);

    for (uint64_t code = 0; code < total; ++code) {
        uint64_t z = code;
        for (int i = 0; i < q; ++i) {
            pref[i] = static_cast<int>(z % static_cast<uint64_t>(n)) + 1;
            z /= static_cast<uint64_t>(n);
        }

        vector<pair<int, int>> active; // (arrival time, parked position)
        bool ok = true;
        for (int i = 0; i < q; ++i) {
            const int now = times[i];
            active.erase(remove_if(active.begin(), active.end(),
                [&](const pair<int, int>& x) { return now - x.first > meter; }),
                active.end());

            vector<unsigned char> occupied(n + 1, 0);
            for (const auto& x : active) occupied[x.second] = 1;

            int p = pref[i];
            while (p <= n && occupied[p]) ++p;
            if (p > n) {
                ok = false;
                break;
            }
            active.push_back({now, p});
        }
        if (ok) ++good;
    }
    return good;
}

static void enumerate(int q, int t, vector<int>& gaps, int at, int nmax) {
    if (at == q - 1) {
        cout << "gaps";
        for (int g : gaps) cout << "," << g;
        for (int n = 1; n <= nmax; ++n) {
            const auto a = count_success(n, t, gaps);
            const auto b = count_success(n, t + 1, gaps);
            cout << "," << n << ":" << a << ":" << b << ":" << (a >= b);
        }
        cout << "\n";
        return;
    }

    const int lo = (at == 0 ? t + 1 : 1);
    const int hi = (at == 0 ? t + 1 : t);
    for (int g = lo; g <= hi; ++g) {
        if (at >= 1 && gaps[at - 1] + g < t + 2) continue;
        gaps.push_back(g);
        enumerate(q, t, gaps, at + 1, nmax);
        gaps.pop_back();
    }
}

int main(int argc, char** argv) {
    const int q = argc > 1 ? atoi(argv[1]) : 5;
    const int t = argc > 2 ? atoi(argv[2]) : 6;
    const int nmax = argc > 3 ? atoi(argv[3]) : 6;
    if (q < 4 || q > 7 || t < 2 || nmax < 1) return 2;
    vector<int> gaps;
    enumerate(q, t, gaps, 0, nmax);
    return 0;
}
