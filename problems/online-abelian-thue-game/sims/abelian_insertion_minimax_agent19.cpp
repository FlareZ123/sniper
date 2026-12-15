#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <unordered_map>
#include <utility>

class InsertionGame {
 public:
  explicit InsertionGame(int alphabet_size) : q_(alphabet_size) {}

  bool bob_wins(const std::string& word, int remaining) {
    if (has_abelian_square(word)) return true;
    if (remaining == 0) return false;

    // Word length determines the remaining depth from the fixed empty root;
    // append the depth byte to make the memo key explicit and unambiguous.
    std::string key = word;
    key.push_back(static_cast<char>(remaining));
    const auto found = memo_.find(key);
    if (found != memo_.end()) return found->second != 0;

    for (std::size_t gap = 0; gap <= word.size(); ++gap) {
      bool every_reply_loses = true;
      for (int letter = 0; letter < q_; ++letter) {
        std::string next = word.substr(0, gap);
        next.push_back(static_cast<char>(letter));
        next += word.substr(gap);
        if (!bob_wins(canonicalize(next), remaining - 1)) {
          every_reply_loses = false;
          break;
        }
      }
      if (every_reply_loses) {
        memo_.emplace(std::move(key), 1);
        return true;
      }
    }

    memo_.emplace(std::move(key), 0);
    return false;
  }

  std::size_t states() const { return memo_.size(); }

 private:
  int q_;
  std::unordered_map<std::string, std::uint8_t> memo_;

  std::string canonicalize(const std::string& word) const {
    int renamed[256];
    for (int& x : renamed) x = -1;
    int next_name = 0;
    std::string result;
    result.reserve(word.size());
    for (unsigned char letter : word) {
      if (renamed[letter] < 0) renamed[letter] = next_name++;
      result.push_back(static_cast<char>(renamed[letter]));
    }
    return result;
  }

  bool has_abelian_square(const std::string& word) const {
    const std::size_t n = word.size();
    int prefix[22][8] = {};
    for (std::size_t i = 0; i < n; ++i) {
      for (int letter = 0; letter < q_; ++letter)
        prefix[i + 1][letter] = prefix[i][letter];
      ++prefix[i + 1][static_cast<unsigned char>(word[i])];
    }
    for (std::size_t half = 1; 2 * half <= n; ++half) {
      for (std::size_t start = 0; start + 2 * half <= n; ++start) {
        bool equal = true;
        for (int letter = 0; letter < q_; ++letter) {
          const int left = prefix[start + half][letter] - prefix[start][letter];
          const int right = prefix[start + 2 * half][letter] -
                            prefix[start + half][letter];
          if (left != right) {
            equal = false;
            break;
          }
        }
        if (equal) return true;
      }
    }
    return false;
  }
};

int main(int argc, char** argv) {
  if (argc != 3) {
    std::cerr << "usage: abelian_insertion_minimax_agent19 Q HORIZON\n";
    return 2;
  }
  const int q = std::atoi(argv[1]);
  const int horizon = std::atoi(argv[2]);
  if (q < 1 || q > 7 || horizon < 0 || horizon > 19) return 2;
  InsertionGame game(q);
  const bool wins = game.bob_wins("", horizon);
  std::cout << "q=" << q << " horizon=" << horizon
            << " win=" << (wins ? 1 : 0)
            << " states=" << game.states() << '\n';
  return 0;
}
