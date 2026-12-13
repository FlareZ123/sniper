#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <numeric>
#include <optional>
#include <string>
#include <utility>
#include <vector>

namespace {
constexpr int K = 6;
constexpr int LOWER_BOUND = 46;
using Vec = std::vector<int>;

struct Profile {
  int id = 0;
  int B = 0, E = 0, S = 0, O = 0, T = 0, n = 0;
  Vec t, overlap, gaps;
};

struct Pattern {
  Vec ascents;
  Vec low_parent;
  Vec high_parent;
};

struct Stats {
  long long nodes = 0;
  long long leaves = 0;
  long long witnessed = 0;
  long long survivors = 0;
  bool stop = false;
};

Pattern make_pattern(const Profile& p) {
  Pattern out;
  auto add = [&](bool is_ascent, int low_parent = -1, int high_parent = -1) {
    const int next = out.ascents.empty()
      ? 0
      : out.ascents.back() + (is_ascent ? 1 : 0);
    out.ascents.push_back(next);
    out.low_parent.push_back(low_parent);
    out.high_parent.push_back(high_parent);
  };

  for (int j = 0; j < p.B; ++j) {
    for (int z = 0; z < p.gaps[j]; ++z) add(true);

    int old_low;
    if (j > 0 && p.overlap[j - 1] == 1) {
      // The first low of this block is the previous block's last high.
      old_low = static_cast<int>(out.ascents.size()) - 1;
    } else {
      add(true);
      old_low = static_cast<int>(out.ascents.size()) - 1;
    }

    int old_high = static_cast<int>(out.ascents.size());
    add(true);

    for (int h = 1; h < p.t[j]; ++h) {
      const int new_low = static_cast<int>(out.ascents.size());
      add(false, old_low, -1);
      old_low = new_low;

      const int new_high = static_cast<int>(out.ascents.size());
      add(true, -1, old_high);
      old_high = new_high;
    }
  }

  for (int z = 0; z < p.gaps[p.B]; ++z) add(true);
  return out;
}

class PrefixSearch {
 public:
  PrefixSearch(const Profile& profile, const Pattern& pattern, int distinct,
               int protected_rank, Vec multiplicities, std::string case_tag,
               Stats& stats, std::ofstream* certificate)
      : profile_(profile), pattern_(pattern), d_(distinct),
        protected_rank_(protected_rank), counts_(std::move(multiplicities)),
        case_tag_(std::move(case_tag)), stats_(stats), certificate_(certificate) {
    word_.reserve(pattern_.ascents.size());
    assert(static_cast<int>(counts_.size()) == d_);
    assert(std::accumulate(counts_.begin(), counts_.end(), 0) ==
           static_cast<int>(pattern_.ascents.size()));
  }

  void run() { dfs(0); }

 private:
  bool prefix_has_no_second_k_decreasing_subsequence() const {
    // Patience sorting on -word computes the longest strictly decreasing
    // subsequence of word. The final forbidden tail is not in this prefix.
    int tails[K];
    int length = 0;
    for (int x : word_) {
      const int value = -x;
      const int pos = static_cast<int>(
          std::lower_bound(tails, tails + length, value) - tails);
      if (pos == length) {
        if (length == K - 1) return false;
        tails[length++] = value;
      } else {
        tails[pos] = value;
      }
    }
    return true;
  }

  std::optional<std::pair<int, int>> pair_deletion_witness() const {
    const int A = pattern_.ascents.back();

    // cap[x] is a proved upper bound for the original numerical value
    // represented by prefix rank x. It is also bounded by every original
    // ascent count at occurrences of x. The backward pass preserves
    // cap[x] >= value(x), since distinct values increase with x.
    Vec cap(d_);
    const int missing_tail_bound = K - 1 - (protected_rank_ >= 0 ? 1 : 0);
    for (int x = 0; x < d_; ++x) cap[x] = x + missing_tail_bound;

    int original_ascents = 0;
    int previous = -1;
    for (int x : word_) {
      if (previous >= 0 && previous < x) ++original_ascents;
      cap[x] = std::min(cap[x], original_ascents);
      previous = x;
    }
    for (int x = d_ - 2; x >= 0; --x)
      cap[x] = std::min(cap[x], cap[x + 1] - 1);

    // Delete two complete non-tail value classes and order-compress the
    // remaining values. A passing pair leaves a proper subsequence.
    for (int i = 0; i < d_; ++i) {
      if (i == protected_rank_) continue;
      for (int j = i + 1; j < d_; ++j) {
        if (j == protected_rank_) continue;

        int filtered_ascents = 0;
        int filtered_previous = -1;
        bool valid = true;
        for (int x : word_) {
          if (x == i || x == j) continue;
          if (filtered_previous >= 0 && filtered_previous < x)
            ++filtered_ascents;

          const int deleted_lower = (i < x ? 1 : 0) + (j < x ? 1 : 0);
          if (filtered_ascents < cap[x] - deleted_lower) {
            valid = false;
            break;
          }
          filtered_previous = x;
        }

        // The first tail value was A+1 and drops by two. Its edge from the
        // filtered prefix is still an ascent; the remaining tail entries
        // are smaller and hence automatically admissible.
        if (valid && filtered_previous >= 0 && filtered_ascents >= A - 2)
          return std::pair<int, int>{i, j};
      }
    }
    return std::nullopt;
  }

  void dfs(int position) {
    if (stats_.stop) return;
    ++stats_.nodes;

    if (position == static_cast<int>(pattern_.ascents.size())) {
      ++stats_.leaves;
      assert(std::all_of(counts_.begin(), counts_.end(),
                         [](int count) { return count == 0; }));

      const auto witness = pair_deletion_witness();
      if (!witness) {
        ++stats_.survivors;
        stats_.stop = true;
        std::cerr << "UNREDUCED CANDIDATE profile=" << profile_.id
                  << " case=" << case_tag_ << " word=";
        for (int x : word_) std::cerr << x << ' ';
        std::cerr << '\n';
        return;
      }

      ++stats_.witnessed;
      if (certificate_) {
        *certificate_ << profile_.id << ',' << case_tag_ << ',' << d_ << ','
                      << protected_rank_ << ',' << pattern_.ascents.back()
                      << ',' << witness->first << ',' << witness->second << ',';
        for (std::size_t z = 0; z < word_.size(); ++z) {
          if (z) *certificate_ << ' ';
          *certificate_ << word_[z];
        }
        *certificate_ << '\n';
      }
      return;
    }

    const int i = position;
    int low = 0;
    int high = std::min(d_ - 1, pattern_.ascents[i]);

    if (i > 0) {
      if (pattern_.ascents[i] > pattern_.ascents[i - 1]) {
        low = word_.back() + 1;
      } else {
        high = std::min(high, word_.back() - 1);
      }
    }
    if (pattern_.low_parent[i] >= 0)
      high = std::min(high, word_[pattern_.low_parent[i]]);
    if (pattern_.high_parent[i] >= 0)
      high = std::min(high, word_[pattern_.high_parent[i]]);

    for (int x = low; x <= high; ++x) {
      if (counts_[x] == 0) continue;
      --counts_[x];
      word_.push_back(x);
      if (prefix_has_no_second_k_decreasing_subsequence()) dfs(i + 1);
      word_.pop_back();
      ++counts_[x];
      if (stats_.stop) return;
    }
  }

  const Profile& profile_;
  const Pattern& pattern_;
  int d_;
  int protected_rank_;
  Vec counts_;
  std::string case_tag_;
  Stats& stats_;
  std::ofstream* certificate_;
  Vec word_;
};

bool full_gap_inequalities_hold(const Vec& t, const Vec& overlap,
                                const Vec& gaps, int S, int B) {
  int remaining_singletons = S;
  for (int j = 0; j < B; ++j) {
    // S_<j includes the gap immediately before block j.
    remaining_singletons -= gaps[j];
    int future_overlaps = 0;
    for (int h = j; h < B - 1; ++h) future_overlaps += overlap[h];

    const int overlap_term =
        (j < B - 1 ? overlap[j] * (t[j + 1] - 1) : 0);
    const int lhs = 2 * t[j] + overlap_term;
    const int rhs = 2 * (K + j + 1 - B) + future_overlaps -
                    remaining_singletons;
    if (lhs > rhs) return false;
  }
  return true;
}

std::vector<Profile> enumerate_profiles(long long& impossible_large_E,
                                        Vec& max_length_by_E) {
  std::vector<Profile> profiles;
  int next_id = 1;

  for (int B = 1; B <= 2 * K - 3; ++B) {
    const int overlap_masks = 1 << (B - 1);
    for (int mask = 0; mask < overlap_masks; ++mask) {
      Vec overlap(B - 1);
      int O = 0;
      for (int i = 0; i < B - 1; ++i) {
        overlap[i] = (mask >> i) & 1;
        O += overlap[i];
      }

      const int Smax = 2 * (K - 1) - 2 * B + O;
      if (Smax < 0) continue;

      Vec t(B);
      std::function<void(int, int)> enumerate_t = [&](int j, int T) {
        if (j >= 0) {
          int future_overlaps = 0;
          for (int h = j; h < B - 1; ++h) future_overlaps += overlap[h];
          const int rhs = 2 * (K + j + 1 - B) + future_overlaps;
          for (int value = 2; value <= K; ++value) {
            const int overlap_term =
                (j < B - 1 ? overlap[j] * (t[j + 1] - 1) : 0);
            if (2 * value + overlap_term <= rhs) {
              t[j] = value;
              enumerate_t(j - 1, T + value);
            }
          }
          return;
        }

        assert(T == std::accumulate(t.begin(), t.end(), 0));
        for (int E = 0; E <= Smax; ++E) {
          const int S = Smax - E;
          const int n = 2 * T - O + S + K;
          if (n <= LOWER_BOUND) continue;

          Vec gaps(B + 1, 0);
          std::function<void(int, int)> enumerate_gaps =
              [&](int gap_index, int left) {
            if (gap_index == B) {
              gaps[B] = left;
              if (!full_gap_inequalities_hold(t, overlap, gaps, S, B))
                return;

              const int actual_S =
                  std::accumulate(gaps.begin(), gaps.end(), 0);
              assert(actual_S == S);
              const int actual_O =
                  std::accumulate(overlap.begin(), overlap.end(), 0);
              assert(actual_O == O);
              const int actual_T =
                  std::accumulate(t.begin(), t.end(), 0);
              assert(actual_T == T);
              const int prefix_length = 2 * T - O + S;
              assert(n == prefix_length + K);
              assert(E == 2 * (K - 1) - 2 * B + O - S);

              if (E >= 2) {
                ++impossible_large_E;
                max_length_by_E[E] = std::max(max_length_by_E[E], n);
                return;
              }

              Profile p;
              p.id = next_id++;
              p.B = B;
              p.E = E;
              p.S = S;
              p.O = O;
              p.T = T;
              p.n = n;
              p.t = t;
              p.overlap = overlap;
              p.gaps = gaps;
              profiles.push_back(std::move(p));
              max_length_by_E[E] = std::max(max_length_by_E[E], n);
              return;
            }

            const int max_here =
                (gap_index > 0 && overlap[gap_index - 1] == 1) ? 0 : left;
            for (int amount = 0; amount <= max_here; ++amount) {
              gaps[gap_index] = amount;
              enumerate_gaps(gap_index + 1, left - amount);
            }
          };
          enumerate_gaps(0, S);
        }
      };

      enumerate_t(B - 1, 0);
    }
  }

  return profiles;
}

}  // namespace

int main(int argc, char** argv) {
  std::ofstream certificate_file;
  std::ofstream* certificate = nullptr;
  for (int i = 1; i < argc; ++i) {
    const std::string arg = argv[i];
    if (arg == "--emit-witnesses" && i + 1 < argc) {
      certificate_file.open(argv[++i]);
      if (!certificate_file) {
        std::cerr << "could not open witness certificate output\n";
        return 2;
      }
      certificate = &certificate_file;
    } else {
      std::cerr << "usage: testart_k6_upper_bound [--emit-witnesses FILE]\n";
      return 2;
    }
  }

  Vec max_length_by_E(2 * K + 2, -1);
  long long impossible_large_E = 0;
  const std::vector<Profile> profiles =
      enumerate_profiles(impossible_large_E, max_length_by_E);

  if (impossible_large_E != 0) {
    std::cerr << "profile enumeration found E>=2 with n>46: "
              << impossible_large_E << '\n';
    return 1;
  }

  Stats stats;
  for (const Profile& p : profiles) {
    if (stats.stop) break;

    const Pattern pattern = make_pattern(p);
    const int prefix_length = static_cast<int>(pattern.ascents.size());
    assert(prefix_length == 2 * p.T - p.O + p.S);
    assert(prefix_length > 0);
    assert((prefix_length - p.E) % 2 == 0);
    const int D = (prefix_length - p.E) / 2;
    assert(pattern.ascents.back() + 2 - K == D);

    const long long before_nodes = stats.nodes;
    const long long before_leaves = stats.leaves;
    const long long before_witnesses = stats.witnessed;

    if (p.E == 0) {
      Vec multiplicities(D, 2);
      PrefixSearch search(p, pattern, D, -1, std::move(multiplicities),
                          "E0", stats, certificate);
      search.run();
    } else {
      assert(p.E == 1);

      // One non-tail value may occur three times.
      for (int triple_rank = 0; triple_rank < D && !stats.stop; ++triple_rank) {
        Vec multiplicities(D, 2);
        multiplicities[triple_rank] = 3;
        PrefixSearch search(p, pattern, D, -1, std::move(multiplicities),
                            "E1-triple-" + std::to_string(triple_rank),
                            stats, certificate);
        search.run();
      }

      // Alternatively, one tail value occurs once in the prefix. It is the
      // largest prefix rank and is protected from deletion.
      if (!stats.stop) {
        const int d = D + 1;
        Vec multiplicities(d, 2);
        multiplicities[d - 1] = 1;
        PrefixSearch search(p, pattern, d, d - 1, std::move(multiplicities),
                            "E1-tail", stats, certificate);
        search.run();
      }
    }

    std::cout << "profile=" << p.id << " B=" << p.B << " E=" << p.E
              << " n=" << p.n << " leaves=" << stats.leaves - before_leaves
              << " pair_witnesses=" << stats.witnessed - before_witnesses
              << " nodes=" << stats.nodes - before_nodes << '\n';
  }

  std::cout << "SUMMARY profiles=" << profiles.size()
            << " nodes=" << stats.nodes
            << " candidate_prefixes=" << stats.leaves
            << " pair_deletion_witnesses=" << stats.witnessed
            << " survivors=" << stats.survivors
            << " profiles_with_E_ge_2_and_n_gt_46=" << impossible_large_E
            << '\n';

  if (stats.survivors != 0 || stats.witnessed != stats.leaves) return 1;
  std::cout << "PASS: every structurally admissible prefix of length > 40 "
               "has a verified two-rank deletion witness; hence no minimal "
               "sequence can exceed length 46.\n";
  return 0;
}
