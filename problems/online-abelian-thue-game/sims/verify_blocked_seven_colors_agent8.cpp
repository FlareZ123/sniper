#define main critic_original_main
#include "abelian_minimax_critic.cpp"
#undef main

int main() {
  long long count = 0;
  verify_blocked(0, 0, 7, 6, count);
  std::cout << "seven-color blocked-mask exhaustive safe words: " << count << " PASS\n";
  return 0;
}
