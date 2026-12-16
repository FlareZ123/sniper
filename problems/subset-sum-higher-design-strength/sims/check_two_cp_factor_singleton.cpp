#include <bits/stdc++.h>
using namespace std;
using u128 = unsigned __int128;

static string decimal(u128 x) {
  if (x == 0) return "0";
  string s;
  while (x) { s.push_back(char('0' + x % 10)); x /= 10; }
  reverse(s.begin(), s.end());
  return s;
}

int main() {
  // G = C_3 x C_3 x C_9, |G|=81.  The deleted pair is +/-a,
  // where a=(1,0,0), and the target sum is 0.
  constexpr int p = 3, n = 81, kmax = 40;
  auto enc = [](int a, int b, int c) { return a * 27 + b * 9 + c; };
  vector<array<int, 3>> coord(n);
  for (int a=0; a<3; ++a)
    for (int b=0; b<3; ++b)
      for (int c=0; c<9; ++c)
        coord[enc(a,b,c)] = {a,b,c};

  vector<vector<int>> add(n, vector<int>(n));
  vector<int> neg(n);
  for (int x=0; x<n; ++x) {
    auto [a,b,c] = coord[x];
    neg[x] = enc((3-a)%3, (3-b)%3, (9-c)%9);
    for (int y=0; y<n; ++y) {
      auto [d,e,f] = coord[y];
      add[x][y] = enc((a+d)%3, (b+e)%3, (c+f)%9);
    }
  }

  const int a = enc(1,0,0), minus_a = enc(2,0,0);
  vector<int> U;
  for (int x=0; x<n; ++x)
    if (x != a && x != minus_a) U.push_back(x);

  // Each DP count is an exact integer.  For a fixed y, the DP has at
  // most 2^78 subsets, far below the 128-bit unsigned limit.
  vector<vector<u128>> replication(n, vector<u128>(kmax+1));
  for (int y : U) {
    vector<vector<u128>> dp(kmax, vector<u128>(n));
    dp[0][0] = 1;
    int used = 0;
    for (int x : U) if (x != y) {
      ++used;
      for (int k=min(kmax-1,used); k>=1; --k)
        for (int g=0; g<n; ++g)
          if (dp[k-1][g]) dp[k][add[g][x]] += dp[k-1][g];
    }
    for (int k=2; k<=kmax; ++k)
      replication[y][k] = dp[k-1][neg[y]];
  }

  int uniform_sizes = 0, positive_uniform_sizes = 0;
  int constant_zero_sizes = 0, nonuniform_sizes = 0;
  for (int k=2; k<=kmax; ++k) {
    const u128 first = replication[U.front()][k];
    bool constant = true;
    for (int y : U) if (replication[y][k] != first) constant = false;
    if (constant) {
      ++uniform_sizes;
      if (first == 0) ++constant_zero_sizes;
      else {
        ++positive_uniform_sizes;
        cout << "unexpected positive uniform size k=" << k
             << " replication=" << decimal(first) << "\n";
      }
    } else ++nonuniform_sizes;
  }

  cout << "group=C3xC3xC9; n=" << n << "; |U|=" << U.size() << "\n";
  cout << "tested sizes=2.." << kmax << "; exact incidence values="
       << U.size() * (kmax-1) << "\n";
  cout << "uniform sizes=" << uniform_sizes
       << "; positive uniform sizes=" << positive_uniform_sizes
       << "; constant-zero sizes=" << constant_zero_sizes
       << "; nonuniform sizes=" << nonuniform_sizes << "\n";
  cout << "Complementation (sum(U)=0) extends nonuniformity to every"
       << " size 2.." << (n-2-2) << ".\n";
  return (uniform_sizes == 0 ? 0 : 1);
}
