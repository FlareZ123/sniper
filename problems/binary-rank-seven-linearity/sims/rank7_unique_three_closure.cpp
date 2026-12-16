// Necessary exterior-closure census for binary rank seven, fibre type 3^1 2^40.
// Every true representation over a characteristic-two field is represented here.
// A leaf is only a necessary combinatorial candidate, not a realized linear set.
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;

using Mask = __uint128_t;
constexpr int N = 7, D = 21, WORDS = 1 << D;
constexpr Mask FULL = (Mask(1) << 127) - 1;
constexpr Mask A_MASK = (Mask(1) << 7) - 1;
array<uint16_t, WORDS> line_by_wedge{};
array<Mask, 2668> line_mask{};
array<array<uint8_t, 3>, 2668> line_points{};
array<vector<uint32_t>, 128> through;
array<uint32_t, WORDS> span_elements{};
vector<uint32_t> chosen;
array<unsigned long long, D + 1> nodes{}, leaves{};
unsigned long long branches = 0, conflicts = 0, calls = 0, forced_lines = 0;
bool expired = false;
double seconds_limit = 45;
chrono::steady_clock::time_point started;
ofstream out;

uint32_t wedge(int a, int b) {
    uint32_t w = 0;
    int k = 0;
    for (int i = 0; i < N; ++i)
        for (int j = i + 1; j < N; ++j, ++k)
            w |= ((((a >> i) & 1) & ((b >> j) & 1)) ^
                  (((a >> j) & 1) & ((b >> i) & 1))) << k;
    return w;
}

int first_point(Mask mask) {
    uint64_t low = uint64_t(mask);
    if (low) return __builtin_ctzll(low) + 1;
    return __builtin_ctzll(uint64_t(mask >> 64)) + 65;
}

bool time_over() {
    if (chrono::duration<double>(chrono::steady_clock::now() - started).count()
        > seconds_limit) {
        expired = true;
        return true;
    }
    return false;
}

void search(int len, Mask covered) {
    int rank = __builtin_ctz(unsigned(len));
    ++nodes[rank];
    if ((++calls & 4095) == 0 && time_over()) return;
    if (covered == FULL) {
        ++leaves[rank];
        vector<uint32_t> lines;
        int inside_a = 0;
        for (int i = 1; i < len; ++i) {
            auto id = line_by_wedge[span_elements[i]];
            if (!id) continue;
            lines.push_back(span_elements[i]);
            inside_a += (line_mask[id] & A_MASK) == line_mask[id];
        }
        assert(lines.size() == 47 && inside_a == 7);
        out << "necessary_candidate rank " << rank << " generators";
        for (auto w : chosen) out << ' ' << w;
        out << " lines";
        for (auto w : lines) out << ' ' << w;
        out << '\n';
        return;
    }
    int point = first_point(FULL ^ covered);
    for (uint32_t w : through[point]) {
        auto id = line_by_wedge[w];
        if (line_mask[id] & covered) continue;
        ++branches;
        if ((branches & 16383) == 0 && time_over()) return;
        Mask updated = covered;
        bool conflict = false;
        // The new coset w+W is disjoint from W: w contains an uncovered point.
        for (int i = 0; i < len; ++i) {
            uint32_t z = span_elements[i] ^ w;
            span_elements[len + i] = z;
            auto zid = line_by_wedge[z];
            if (!zid) continue;
            ++forced_lines;
            Mask mask = line_mask[zid];
            // All seven lines inside A were already in the initial span.
            // Any new line meeting A would enlarge its fibre or be impossible.
            if (mask & updated) {
                conflict = true;
                break;
            }
            updated |= mask;
        }
        if (conflict) {
            ++conflicts;
            continue;
        }
        chosen.push_back(w);
        search(2 * len, updated);
        chosen.pop_back();
        if (expired) return;
    }
}

int main(int argc, char** argv) {
    assert(argc >= 2);
    out.open(argv[1]);
    assert(out);
    if (argc > 2) seconds_limit = stod(argv[2]);
    int number_lines = 0;
    for (int a = 1; a < 128; ++a)
        for (int b = a + 1; b < 128; ++b)
            if (b < (a ^ b)) {
                int c = a ^ b;
                uint32_t w = wedge(a, b);
                assert(line_by_wedge[w] == 0);
                int id = ++number_lines;
                line_by_wedge[w] = id;
                line_mask[id] = (Mask(1) << (a - 1)) |
                                (Mask(1) << (b - 1)) |
                                (Mask(1) << (c - 1));
                line_points[id] = {uint8_t(a), uint8_t(b), uint8_t(c)};
                for (int p : {a, b, c}) through[p].push_back(w);
            }
    assert(number_lines == 2667);
    for (int p = 1; p < 128; ++p) assert(through[p].size() == 63);

    int len = 1;
    for (auto [a, b] : {pair{1, 2}, pair{1, 4}, pair{2, 4},
                        pair{8, 16}, pair{32, 64}}) {
        uint32_t w = wedge(a, b);
        chosen.push_back(w);
        for (int i = 0; i < len; ++i)
            span_elements[len + i] = span_elements[i] ^ w;
        len *= 2;
    }
    assert(len == 32);
    Mask covered = 0;
    int initial_lines = 0;
    for (int i = 1; i < len; ++i) {
        auto id = line_by_wedge[span_elements[i]];
        if (id) {
            ++initial_lines;
            covered |= line_mask[id];
        }
    }
    assert(initial_lines == 9);
    assert(__builtin_popcountll(uint64_t(covered)) +
           __builtin_popcountll(uint64_t(covered >> 64)) == 13);
    started = chrono::steady_clock::now();
    search(len, covered);
    double seconds = chrono::duration<double>(chrono::steady_clock::now() - started).count();
    cout << "complete=" << !expired << " seconds=" << seconds
         << " branches=" << branches << " conflicts=" << conflicts
         << " forced_lines=" << forced_lines << '\n';
    cout << "nodes";
    for (int r = 0; r <= D; ++r) if (nodes[r]) cout << ' ' << r << ':' << nodes[r];
    cout << '\n' << "necessary_candidates";
    unsigned long long total_leaves = 0;
    for (int r = 0; r <= D; ++r) if (leaves[r]) {
        cout << ' ' << r << ':' << leaves[r];
        total_leaves += leaves[r];
    }
    cout << '\n';
    if (expired) {
        cout << "INCOMPLETE: time budget reached; no all-field exclusion certificate\n";
        return 2;
    }
    cout << (total_leaves ? "COMPLETE: surviving necessary candidates require realizability analysis\n"
                         : "PASS: complete exterior-closure search has no type 3^1 2^40 candidate\n");
    return 0;
}
