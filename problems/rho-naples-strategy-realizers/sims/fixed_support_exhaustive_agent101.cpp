// Exact fixed-lucky-site-support enumerator for the Naples parking process.
// This deliberately records a mask of lucky preference SITES, not merely
// the number of lucky cars. It is finite computational evidence only.
//
// Compile: c++ -O3 -std=c++17 fixed_support_exhaustive_agent101.cpp -o fixed_support
// Run:     ./fixed_support 8
//
// For each n <= maxN, enumerates every word in [n]^n with exactly n-2
// distinct preference values. It explores both nearest-vacant choices on
// each available side when a preference is occupied, then records the
// number of complete traces for every exact lucky-site mask.

#include <algorithm>
#include <cstdlib>
#include <iostream>
#include <vector>

using namespace std;

static int n;
static vector<int> word;
static vector<unsigned long long> counts;
static vector<unsigned long long> bestBySize;
static vector<vector<int>> bestWordBySize;
static vector<int> bestSupportBySize;
static unsigned long long wordsChecked;

static void visit(int car, int occupied, int luckySites) {
    if (car == n) {
        ++counts[luckySites];
        return;
    }

    const int preferred = word[car] - 1;
    if (((occupied >> preferred) & 1) == 0) {
        visit(car + 1, occupied | (1 << preferred),
              luckySites | (1 << preferred));
        return;
    }

    for (int direction : {-1, 1}) {
        int destination = preferred + direction;
        while (destination >= 0 && destination < n &&
               ((occupied >> destination) & 1) != 0) {
            destination += direction;
        }
        if (destination >= 0 && destination < n) {
            visit(car + 1, occupied | (1 << destination), luckySites);
        }
    }
}

static void evaluateWord() {
    int preferenceSupport = 0;
    for (int p : word) preferenceSupport |= 1 << (p - 1);
    if (__builtin_popcount(static_cast<unsigned>(preferenceSupport)) != n - 2)
        return;

    fill(counts.begin(), counts.end(), 0);
    visit(0, 0, 0);
    ++wordsChecked;

    for (int lucky = 0; lucky < (1 << n); ++lucky) {
        if ((lucky & ~preferenceSupport) != 0) continue;
        const int k = __builtin_popcount(static_cast<unsigned>(lucky));
        if (counts[lucky] > bestBySize[k]) {
            bestBySize[k] = counts[lucky];
            bestWordBySize[k] = word;
            bestSupportBySize[k] = lucky;
        }
    }
}

static void enumerateWords(int position) {
    if (position == n) {
        evaluateWord();
        return;
    }
    for (int p = 1; p <= n; ++p) {
        word[position] = p;
        enumerateWords(position + 1);
    }
}

int main(int argc, char** argv) {
    const int maxN = argc > 1 ? atoi(argv[1]) : 8;
    if (maxN < 3 || maxN > 8) {
        cerr << "maxN must be between 3 and 8\n";
        return 2;
    }

    for (n = 3; n <= maxN; ++n) {
        word.assign(n, 0);
        counts.assign(1 << n, 0);
        bestBySize.assign(n + 1, 0);
        bestWordBySize.assign(n + 1, {});
        bestSupportBySize.assign(n + 1, 0);
        wordsChecked = 0;
        enumerateWords(0);

        cout << "n=" << n << " words=" << wordsChecked << "\n";
        for (int k = 1; k <= n - 2; ++k) {
            cout << "  |S|=" << k << " max=" << bestBySize[k] << " S={";
            bool first = true;
            for (int p = 0; p < n; ++p) {
                if ((bestSupportBySize[k] >> p) & 1) {
                    if (!first) cout << ",";
                    cout << p + 1;
                    first = false;
                }
            }
            cout << "} word=(";
            for (int i = 0; i < n; ++i) {
                if (i) cout << ",";
                cout << bestWordBySize[k][i];
            }
            cout << ")\n";
        }
    }
    return 0;
}
