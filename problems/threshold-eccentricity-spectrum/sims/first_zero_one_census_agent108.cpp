// Exact all-t census for the remaining first-zero-one four-pair cores.
// A core is 0^1 1^b 0^c 1^d 0^e 1^f 0^g 1^h with all run lengths positive.
// We enumerate D=b+d+f+h >= 11 and S=1+c+e+g >= 4 at each fixed order N=D+S.
//
// For H the threshold core, let P(x)=det(xI-2A(H)) and
// Q(x)=1^T adj(xI-2A(H))1. Its standard-minimum-rule eccentricity
// characteristic polynomial, after the common universal-clique factor, is
// B_t(x)=(x+1-t)P(x)-tQ(x). Equality for two cores is equivalent to
// (x+1) DeltaP - t(DeltaP+DeltaQ)=0. Every coefficient is checked with
// arbitrary-precision integers, so the search covers every positive integer t
// without a numerical cutoff.
//
// The recurrence is the exact threshold-vertex recurrence used by
// threshold-core-min5.cpp.

#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <utility>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>

using Big = boost::multiprecision::cpp_int;
using Key = std::pair<int, int>; // (edge count, triangle count)

struct PolyPair {
    std::vector<Big> p;
    std::vector<Big> q;
};

struct Core {
    std::uint64_t bits;
    std::array<int, 4> one_runs;
    std::array<int, 3> zero_runs;
};

PolyPair calculate_polynomials(std::uint64_t bits, int order) {
    PolyPair current;
    current.p.assign(order + 1, 0);
    current.q.assign(order + 1, 0);
    current.p[1] = 1;
    current.q[0] = 1;

    for (int n = 1; n < order; ++n) {
        const int weight = ((bits >> (n - 1)) & 1ULL) ? 2 : 0;
        PolyPair next;
        next.p.assign(order + 1, 0);
        next.q.assign(order + 1, 0);

        for (int i = 0; i <= n; ++i) {
            next.p[i + 1] += current.p[i];
            next.q[i] += current.p[i];
        }
        for (int i = 0; i < n; ++i) {
            next.p[i] -= weight * weight * current.q[i];
            next.q[i] += 2 * weight * current.q[i];
            next.q[i + 1] += current.q[i];
        }
        current = std::move(next);
    }
    return current;
}

template <std::size_t K, typename Callback>
void positive_compositions(int total, int index, std::array<int, K>& parts,
                           const Callback& callback) {
    if (index == static_cast<int>(K) - 1) {
        parts[static_cast<std::size_t>(index)] = total;
        callback(parts);
        return;
    }
    const int minimum_tail = static_cast<int>(K) - index - 1;
    for (int value = 1; value <= total - minimum_tail; ++value) {
        parts[static_cast<std::size_t>(index)] = value;
        positive_compositions<K>(total - value, index + 1, parts, callback);
    }
}

std::uint64_t make_creation_bits(const std::array<int, 4>& one_runs,
                                 const std::array<int, 3>& zero_runs) {
    std::uint64_t bits = 0;
    int position = 1; // the first zero-run has prescribed length one
    const auto append = [](int length, bool is_one, std::uint64_t& mask,
                           int& next_position) {
        for (int j = 0; j < length; ++j) {
            if (is_one) mask |= (1ULL << (next_position - 1));
            ++next_position;
        }
    };
    append(one_runs[0], true, bits, position);
    append(zero_runs[0], false, bits, position);
    append(one_runs[1], true, bits, position);
    append(zero_runs[1], false, bits, position);
    append(one_runs[2], true, bits, position);
    append(zero_runs[2], false, bits, position);
    append(one_runs[3], true, bits, position);
    return bits;
}

Key edge_triangle_key(std::uint64_t bits, int order) {
    int edges = 0;
    int triangles = 0;
    for (int n = 1; n < order; ++n) {
        if ((bits >> (n - 1)) & 1ULL) {
            triangles += edges;
            edges += n;
        }
    }
    return {edges, triangles};
}

bool equal_for_some_positive_integer_t(const PolyPair& left,
                                       const PolyPair& right,
                                       int order, Big& t_value,
                                       bool& t_is_determined) {
    t_is_determined = false;
    for (int k = 0; k <= order; ++k) {
        const Big delta_p = left.p[k] - right.p[k];
        const Big delta_q = left.q[k] - right.q[k];
        const Big x_coefficient =
            delta_p + (k ? left.p[k - 1] - right.p[k - 1] : Big(0));
        const Big y_coefficient = delta_p + delta_q;

        if (y_coefficient == 0) {
            if (x_coefficient != 0) return false;
            continue;
        }
        if (!t_is_determined) {
            if (x_coefficient == 0 || x_coefficient % y_coefficient != 0)
                return false;
            t_value = x_coefficient / y_coefficient;
            if (t_value <= 0) return false;
            t_is_determined = true;
        } else if (x_coefficient % y_coefficient != 0 ||
                   x_coefficient / y_coefficient != t_value) {
            return false;
        }
    }
    // If every coefficient is 0/0, the two B_t polynomials agree for all t.
    return true;
}

int main(int argc, char** argv) {
    const int first_order = argc > 1 ? std::atoi(argv[1]) : 25;
    const int last_order = argc > 2 ? std::atoi(argv[2]) : 30;
    if (first_order < 25 || last_order < first_order || last_order > 60) {
        std::cerr << "usage: census [first_order>=25] [last_order<=60]\n";
        return 2;
    }

    for (int order = first_order; order <= last_order; ++order) {
        std::map<Key, std::vector<Core>> groups;
        std::uint64_t word_count = 0;

        for (int one_total = 11; one_total <= order - 4; ++one_total) {
            const int zero_total = order - one_total;
            if (zero_total < 4) continue;

            std::array<int, 4> one_runs{};
            std::array<int, 3> zero_runs{};
            positive_compositions<4>(one_total, 0, one_runs,
                [&](const std::array<int, 4>& ones) {
                    positive_compositions<3>(zero_total - 1, 0, zero_runs,
                        [&](const std::array<int, 3>& zeros) {
                            const std::uint64_t bits =
                                make_creation_bits(ones, zeros);
                            groups[edge_triangle_key(bits, order)].push_back(
                                Core{bits, ones, zeros});
                            ++word_count;
                        });
                });
        }

        std::uint64_t compared_pairs = 0;
        std::size_t largest_group = 0;
        for (const auto& entry : groups) {
            const Key key = entry.first;
            const auto& cores = entry.second;
            largest_group = std::max(largest_group, cores.size());
            if (cores.size() < 2) continue;

            std::vector<PolyPair> polynomials;
            polynomials.reserve(cores.size());
            for (const Core& core : cores)
                polynomials.push_back(calculate_polynomials(core.bits, order));

            for (std::size_t i = 1; i < polynomials.size(); ++i) {
                for (std::size_t j = 0; j < i; ++j) {
                    ++compared_pairs;
                    Big t_value = 0;
                    bool t_is_determined = false;
                    if (equal_for_some_positive_integer_t(
                            polynomials[i], polynomials[j], order,
                            t_value, t_is_determined)) {
                        const auto print_runs = [](const auto& runs) {
                            for (int value : runs) std::cout << value << ',';
                        };
                        std::cout << "COLLISION order=" << order
                                  << " edges=" << key.first
                                  << " triangles=" << key.second
                                  << " first_one_runs=";
                        print_runs(cores[j].one_runs);
                        std::cout << " first_zero_runs=";
                        print_runs(cores[j].zero_runs);
                        std::cout << " second_one_runs=";
                        print_runs(cores[i].one_runs);
                        std::cout << " second_zero_runs=";
                        print_runs(cores[i].zero_runs);
                        std::cout << " t=" << t_value
                                  << " determined=" << t_is_determined
                                  << '\n';
                        return 1;
                    }
                }
            }
        }

        std::cout << "order=" << order
                  << " cores=" << word_count
                  << " invariant_groups=" << groups.size()
                  << " largest_group=" << largest_group
                  << " exact_pairs=" << compared_pairs
                  << " NO_COLLISION\n";
    }
    return 0;
}
