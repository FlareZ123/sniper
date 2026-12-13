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
        path_.clear();
        std::vector<int> first, second, third;
        const bool yes = search(0, first, second, third);
        if (yes && !verify()) throw std::logic_error("internal schedule verification failed");
        return yes;
    }

    std::uint64_t states() const { return states_; }
    const std::vector<int>& path() const { return path_; }

private:
    std::vector<int> input_;
    int n_;
    std::unordered_set<U128, U128Hash> seen_;
    std::uint64_t states_ = 0;
    std::vector<int> path_; // 0=push, 1=transfer 1->2, 2=transfer 2->3, 3=output

    U128 encode(int consumed, const std::vector<int>& a,
                const std::vector<int>& b, const std::vector<int>& c) const {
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

    bool verify() const {
        std::size_t consumed = 0;
        std::vector<int> a, b, c;
        int out = 0;
        for (int op : path_) {
            if (op == 0) {
                if (consumed == input_.size()) return false;
                a.push_back(input_[consumed++]);
            } else if (op == 1) {
                if (a.empty()) return false;
                b.push_back(a.back()); a.pop_back();
            } else if (op == 2) {
                if (b.empty()) return false;
                c.push_back(b.back()); b.pop_back();
            } else if (op == 3) {
                if (c.empty() || c.back() != out + 1) return false;
                c.pop_back(); ++out;
            } else return false;
        }
        return consumed == input_.size() && a.empty() && b.empty() && c.empty()
            && out == n_ && path_.size() == static_cast<std::size_t>(4 * n_);
    }

    bool search(int consumed, std::vector<int>& a,
                std::vector<int>& b, std::vector<int>& c) {
        int out = consumed - static_cast<int>(a.size() + b.size() + c.size());
        std::vector<int> forced_output;
        while (!c.empty() && c.back() == out + 1) {
            forced_output.push_back(c.back());
            c.pop_back();
            path_.push_back(3);
            ++out;
        }
        if (out == n_) return true;
        // If the next required output is already buried in stack three, no
        // continuation exists: stack three cannot be popped out of order.
        if (std::find(c.begin(), c.end(), out + 1) != c.end()) {
            for (auto it = forced_output.rbegin(); it != forced_output.rend(); ++it)
                c.push_back(*it);
            path_.resize(path_.size() - forced_output.size());
            return false;
        }

        // If the next output is buried in stack two, everything above it
        // must be transferred to stack three before it can be reached. No
        // output can occur in between. Immediately after that transfer,
        // stack three (top-to-bottom) would be
        //   [next output] ++ reverse(stack-two suffix) ++ reverse(stack three).
        // The whole list must be strictly increasing in any successful run.
        const auto next_in_second = std::find(b.begin(), b.end(), out + 1);
        if (next_in_second != b.end()) {
            int previous = out + 1;
            bool impossible = false;
            for (auto it = next_in_second + 1; it != b.end(); ++it) {
                if (previous >= *it) impossible = true;
                previous = *it;
            }
            for (auto it = c.rbegin(); it != c.rend(); ++it) {
                if (previous >= *it) impossible = true;
                previous = *it;
            }
            if (impossible) {
                for (auto it = forced_output.rbegin(); it != forced_output.rend(); ++it)
                    c.push_back(*it);
                path_.resize(path_.size() - forced_output.size());
                return false;
            }
        }

        const U128 key = encode(consumed, a, b, c);
        if (!seen_.insert(key).second) {
            for (auto it = forced_output.rbegin(); it != forced_output.rend(); ++it)
                c.push_back(*it);
            path_.resize(path_.size() - forced_output.size());
            return false;
        }
        ++states_;

        if (consumed < n_) {
            a.push_back(input_[consumed]);
            path_.push_back(0);
            if (search(consumed + 1, a, b, c)) return true;
            path_.pop_back();
            a.pop_back();
        }
        if (!a.empty()) {
            const int value = a.back();
            a.pop_back();
            b.push_back(value);
            path_.push_back(1);
            if (search(consumed, a, b, c)) return true;
            path_.pop_back();
            b.pop_back();
            a.push_back(value);
        }
        // In every successful run, stack three is strictly decreasing
        // from bottom to top: if x lies below y, LIFO forces y to be
        // output first, so sorted output requires x > y.  Therefore a
        // transfer may only place a value below the current top.
        if (!b.empty() && (c.empty() || b.back() < c.back())) {
            const int value = b.back();
            b.pop_back();
            c.push_back(value);
            path_.push_back(2);
            if (search(consumed, a, b, c)) return true;
            path_.pop_back();
            c.pop_back();
            b.push_back(value);
        }

        for (auto it = forced_output.rbegin(); it != forced_output.rend(); ++it)
            c.push_back(*it);
        path_.resize(path_.size() - forced_output.size());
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
                    std::cerr << '\n';
                    return 1;
                }
                ++count;
                max_states = std::max(max_states, decider.states());
            } while (std::next_permutation(permutation.begin(), permutation.end()));
            std::cout << "all " << count << " permutations sortable; max_states="
                      << max_states << '\n';
            return 0;
        }
        if (argc < 2) {
            std::cerr << "usage: three_stack_decider N p1 ... pN\n"
                      << "       three_stack_decider --all N  (0 <= N <= 8)\n";
            return 2;
        }
        const int n = std::stoi(argv[1]);
        if (argc != n + 2) throw std::invalid_argument("expected exactly N permutation entries");
        std::vector<int> permutation;
        for (int i = 0; i < n; ++i) permutation.push_back(std::stoi(argv[i + 2]));
        ThreeStackDecider decider(std::move(permutation));
        const bool yes = decider.sortable();
        std::cout << (yes ? "SORTABLE" : "UNSORTABLE")
                  << " states=" << decider.states() << '\n';
        if (yes) {
            static const char* names[] = {"P", "12", "23", "O"};
            for (int op : decider.path()) std::cout << names[op] << ' ';
            std::cout << '\n';
        }
    } catch (const std::exception& e) {
        std::cerr << "error: " << e.what() << '\n';
        return 2;
    }
}
