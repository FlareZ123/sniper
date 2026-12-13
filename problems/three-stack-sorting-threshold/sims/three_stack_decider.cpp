#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <unordered_set>
#include <vector>

using U128 = unsigned __int128;

struct U128Hash {
    std::size_t operator()(U128 x) const noexcept {
        const auto lo = static_cast<std::uint64_t>(x);
        const auto hi = static_cast<std::uint64_t>(x >> 64);
        return static_cast<std::size_t>(lo ^ std::rotl(hi, 23));
    }
};

class ThreeStackDecider {
public:
    explicit ThreeStackDecider(std::vector<int> input)
        : input_(std::move(input)), n_(static_cast<int>(input_.size())) {
        if (n_ > 21) throw std::invalid_argument("packed state encoding supports n <= 21");
        std::vector<int> check = input_;
        std::sort(check.begin(), check.end());
        for (int i = 0; i < n_; ++i) {
            if (check[i] != i + 1) throw std::invalid_argument("input must be a permutation of 1..n");
        }
    }

    bool sortable() {
        seen_.clear();
        states_ = 0;
        std::vector<int> first, second, third;
        return search(0, first, second, third);
    }

    std::uint64_t states() const { return states_; }

private:
    std::vector<int> input_;
    int n_;
    std::unordered_set<U128, U128Hash> seen_;
    std::uint64_t states_ = 0;

    U128 encode(int consumed, const std::vector<int>& a,
                const std::vector<int>& b, const std::vector<int>& c) const {
        // Five bits encode each value, stack separator, and consumed count.
        // The three separators are 31, outside the value range 1..21.
        U128 key = static_cast<U128>(consumed);
        unsigned shift = 5;
        for (const auto* stack : {&a, &b, &c}) {
            for (int value : *stack) {
                key |= static_cast<U128>(value) << shift;
                shift += 5;
            }
            key |= static_cast<U128>(31) << shift;
            shift += 5;
        }
        return key;
    }

    bool search(int consumed, std::vector<int>& a,
                std::vector<int>& b, std::vector<int>& c) {
        // Output is the prefix 1,...,out, determined by conservation.
        int out = consumed - static_cast<int>(a.size() + b.size() + c.size());
        std::vector<int> forced_output;
        while (!c.empty() && c.back() == out + 1) {
            forced_output.push_back(c.back());
            c.pop_back();
            ++out;
        }
        if (out == n_) return true;

        const U128 key = encode(consumed, a, b, c);
        if (!seen_.insert(key).second) {
            for (auto it = forced_output.rbegin(); it != forced_output.rend(); ++it)
                c.push_back(*it);
            return false;
        }
        ++states_;

        // The three possible non-output moves of a three-stack machine.
        if (consumed < n_) {
            a.push_back(input_[consumed]);
            if (search(consumed + 1, a, b, c)) return true;
            a.pop_back();
        }
        if (!a.empty()) {
            const int value = a.back();
            a.pop_back();
            b.push_back(value);
            if (search(consumed, a, b, c)) return true;
            b.pop_back();
            a.push_back(value);
        }
        if (!b.empty()) {
            const int value = b.back();
            b.pop_back();
            c.push_back(value);
            if (search(consumed, a, b, c)) return true;
            c.pop_back();
            b.push_back(value);
        }

        for (auto it = forced_output.rbegin(); it != forced_output.rend(); ++it)
            c.push_back(*it);
        return false;
    }
};

int main(int argc, char** argv) {
    try {
        if (argc == 3 && std::string(argv[1]) == "--all") {
            const int n = std::stoi(argv[2]);
            if (n < 0 || n > 8) throw std::invalid_argument("exhaustive mode supports 0 <= N <= 8");
            std::vector<int> permutation(n);
            std::iota(permutation.begin(), permutation.end(), 1);
            std::uint64_t count = 0, max_states = 0;
            do {
                ThreeStackDecider decider(permutation);
                if (!decider.sortable()) {
                    std::cerr << "UNSORTABLE: ";
                    for (int x : permutation) std::cerr << x << ' ';
                    std::cerr << '\\n';
                    return 1;
                }
                ++count;
                max_states = std::max(max_states, decider.states());
            } while (std::next_permutation(permutation.begin(), permutation.end()));
            std::cout << "all " << count << " permutations sortable; max_states="
                      << max_states << '\\n';
            return 0;
        }
        if (argc < 2) {
            std::cerr << "usage: three_stack_decider N p1 ... pN\\n"
                      << "       three_stack_decider --all N  (0 <= N <= 8)\\n";
            return 2;
        }
        const int n = std::stoi(argv[1]);
        if (argc != n + 2) throw std::invalid_argument("expected exactly N permutation entries");
        std::vector<int> permutation;
        for (int i = 0; i < n; ++i) permutation.push_back(std::stoi(argv[i + 2]));
        ThreeStackDecider decider(std::move(permutation));
        const bool yes = decider.sortable();
        std::cout << (yes ? "SORTABLE" : "UNSORTABLE")
                  << " states=" << decider.states() << '\\n';
    } catch (const std::exception& e) {
        std::cerr << "error: " << e.what() << '\\n';
        return 2;
    }
}
