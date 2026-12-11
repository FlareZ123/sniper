#include <bits/stdc++.h>
using namespace std;

struct Val { uint64_t count=0, sum=0; };

static int n;
static vector<uint32_t> adjm, stamp;
static vector<uint64_t> memoCount, memoSum;
static uint32_t generation = 1;

static Val solve(uint32_t todo, uint32_t exposed) {
    const uint32_t key = todo | (exposed << n);
    if (stamp[key] == generation) return {memoCount[key], memoSum[key]};
    Val out;
    if (todo == 0) {
        out = {1, 0};
    } else {
        const int x = __builtin_ctz(todo);
        const uint32_t rest = todo ^ (1u << x);
        if ((adjm[x] & exposed) == 0) {
            const Val child = solve(rest, exposed | (1u << x));
            out.count += child.count;
            out.sum += child.sum;
        }
        uint32_t choices = rest & adjm[x];
        while (choices) {
            const int y = __builtin_ctz(choices);
            choices &= choices - 1;
            const Val child = solve(rest ^ (1u << y), exposed);
            out.count += child.count;
            out.sum += child.sum + child.count;
        }
    }
    stamp[key] = generation;
    memoCount[key] = out.count;
    memoSum[key] = out.sum;
    return out;
}

static bool parseGraph6(const string& line, int expectedN, vector<uint32_t>& a) {
    if (line.empty() || line[0] == '>') return false;
    const int decodedN = static_cast<unsigned char>(line[0]) - 63;
    if (decodedN != expectedN) throw runtime_error("unexpected graph6 order");
    const int bitCount = expectedN * (expectedN - 1) / 2;
    const int required = 1 + (bitCount + 5) / 6;
    if ((int)line.size() < required) throw runtime_error("short graph6 record");
    a.assign(expectedN, 0);
    int k = 0;
    for (int i = 0; i < expectedN; ++i) {
        for (int j = i + 1; j < expectedN; ++j, ++k) {
            const int chunk = static_cast<unsigned char>(line[1 + k / 6]) - 63;
            if ((chunk >> (5 - (k % 6))) & 1) {
                a[i] |= 1u << j;
                a[j] |= 1u << i;
            }
        }
    }
    return true;
}

static string reduced(uint64_t a, uint64_t b) {
    const uint64_t g = std::gcd(a, b);
    return to_string(a / g) + "/" + to_string(b / g);
}

int main(int argc, char** argv) {
    if (argc != 2) {
        cerr << "usage: checker ORDER < graphs.g6\n";
        return 2;
    }
    n = stoi(argv[1]);
    if (n < 2 || n > 12) {
        cerr << "supported orders: 2..12 (state space is 2^(2n))\n";
        return 2;
    }
    const uint32_t states = 1u << (2 * n);
    adjm.resize(n);
    stamp.assign(states, 0);
    memoCount.resize(states);
    memoSum.resize(states);

    uint64_t graphCount = 0, bestCount = 0;
    uint64_t bestSum = 0, bestDen = 1, secondSum = 0, secondDen = 1;
    string witness, line;
    while (getline(cin, line)) {
        if (!line.empty() && line.back() == '\r') line.pop_back();
        if (!parseGraph6(line, n, adjm)) continue;
        int edgeCount = 0;
        for (int i = 0; i < n; ++i) edgeCount += __builtin_popcount(adjm[i]);
        edgeCount /= 2;
        if (edgeCount != n + 3) throw runtime_error("geng emitted wrong edge count");
        ++graphCount;
        if (++generation == 0) {
            fill(stamp.begin(), stamp.end(), 0);
            generation = 1;
        }
        const Val v = solve((1u << n) - 1, 0);
        if ((__int128)v.sum * bestDen > (__int128)bestSum * v.count) {
            secondSum = bestSum;
            secondDen = bestDen;
            bestSum = v.sum;
            bestDen = v.count;
            bestCount = 1;
            witness = line;
        } else if ((__int128)v.sum * bestDen == (__int128)bestSum * v.count) {
            ++bestCount;
        } else if ((__int128)v.sum * secondDen > (__int128)secondSum * v.count) {
            secondSum = v.sum;
            secondDen = v.count;
        }
    }
    cout << "order=" << n << " edges=" << n + 3
         << " graphs=" << graphCount
         << " maximum=" << reduced(bestSum, bestDen)
         << " maximizers=" << bestCount
         << " second=" << reduced(secondSum, secondDen)
         << " witness_graph6=" << witness << "\n";
}
