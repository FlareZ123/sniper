// Exhaustive transfer experiment for the simple bipartite two-port gadget K_{3,3}-e.
// Ports are the endpoints A and X of the deleted edge.  The remaining internal
// edges are AY, AZ, BX, BY, BZ, CX, CY, CZ.  A boundary state (a,b) fixes the
// external port label a != 0 and the sum b of the two internal labels at A;
// similarly (c,d) at X.
//
// This is experimental evidence only: it tests whether the transfer is constant
// on the four Hamming relations (a=c / a!=c, b=d / b!=d).  It does not prove
// the identity for arbitrary finite abelian groups.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <utility>
#include <vector>

struct FiniteAbelianGroup {
  std::vector<int> moduli;
  int order = 1;
  std::vector<std::vector<int>> coordinates;
  std::vector<std::vector<int>> add;

  explicit FiniteAbelianGroup(std::vector<int> ms) : moduli(std::move(ms)) {
    for (int m : moduli) order *= m;
    coordinates.resize(order, std::vector<int>(moduli.size()));
    for (int x = 0; x < order; ++x) {
      int y = x;
      for (std::size_t j = 0; j < moduli.size(); ++j) {
        coordinates[x][j] = y % moduli[j];
        y /= moduli[j];
      }
    }
    add.assign(order, std::vector<int>(order));
    for (int x = 0; x < order; ++x) {
      for (int y = 0; y < order; ++y) {
        int z = 0, scale = 1;
        for (std::size_t j = 0; j < moduli.size(); ++j) {
          z += ((coordinates[x][j] + coordinates[y][j]) % moduli[j]) * scale;
          scale *= moduli[j];
        }
        add[x][y] = z;
      }
    }
  }
};

static void run(const std::vector<int>& moduli) {
  FiniteAbelianGroup H(moduli);
  const int h = H.order;
  std::vector<int> nonzero;
  for (int x = 1; x < h; ++x) nonzero.push_back(x);

  std::vector<std::pair<int,int>> states;
  std::map<std::pair<int,int>, int> state_id;
  for (int a : nonzero) {
    for (int b = 0; b < h; ++b) {
      state_id[{a,b}] = static_cast<int>(states.size());
      states.push_back({a,b});
    }
  }

  const int n = static_cast<int>(states.size());
  std::vector<std::uint64_t> transfer(static_cast<std::size_t>(n) * n, 0);
  std::uint64_t assignments = 1;
  for (int i = 0; i < 8; ++i) assignments *= static_cast<std::uint64_t>(h - 1);

  // Internal edges: AY, AZ, BX, BY, BZ, CX, CY, CZ.
  for (std::uint64_t code = 0; code < assignments; ++code) {
    std::uint64_t q = code;
    int e[8];
    for (int i = 0; i < 8; ++i) {
      e[i] = 1 + static_cast<int>(q % static_cast<std::uint64_t>(h - 1));
      q /= static_cast<std::uint64_t>(h - 1);
    }
    const int AY=e[0], AZ=e[1], BX=e[2], BY=e[3];
    const int BZ=e[4], CX=e[5], CY=e[6], CZ=e[7];

    const int b = H.add[AY][AZ];
    const int d = H.add[BX][CX];
    const int B = H.add[H.add[BX][BY]][BZ];
    const int C = H.add[H.add[CX][CY]][CZ];
    const int Y = H.add[H.add[AY][BY]][CY];
    const int Z = H.add[H.add[AZ][BZ]][CZ];

    // Four inequalities not involving the external port labels.
    if (B == Y || B == Z || C == Y || C == Z) continue;

    for (int a : nonzero) {
      const int A = H.add[a][b];
      if (A == Y || A == Z) continue;
      for (int c : nonzero) {
        const int X = H.add[c][d];
        if (X == B || X == C) continue;
        const int i = state_id.at({a,b});
        const int j = state_id.at({c,d});
        ++transfer[static_cast<std::size_t>(i) * n + j];
      }
    }
  }

  std::vector<std::set<std::uint64_t>> class_values(4);
  std::vector<std::pair<std::pair<int,int>,std::pair<int,int>>> witness(4);
  for (int i = 0; i < n; ++i) {
    const auto [a,b] = states[i];
    for (int j = 0; j < n; ++j) {
      const auto [c,d] = states[j];
      const int U = H.add[a][b];
      const int V = H.add[c][d];
      const int cls = (a == c ? 0 : 2) + (U == V ? 0 : 1);
      const auto value = transfer[static_cast<std::size_t>(i) * n + j];
      if (class_values[cls].empty()) witness[cls] = {{a,b},{c,d}};
      class_values[cls].insert(value);
    }
  }

  std::cout << "H = ";
  for (std::size_t i = 0; i < moduli.size(); ++i) {
    if (i) std::cout << " x ";
    std::cout << "C" << moduli[i];
  }
  std::cout << " (order " << h << "), assignments=" << assignments << "\n";
  static const char* names[4] = {"a=c, U=V", "a=c, U!=V", "a!=c, U=V", "a!=c, U!=V"};
  bool radial = true;
  std::uint64_t dv[4] = {0,0,0,0};
  for (int cls = 0; cls < 4; ++cls) {
    std::cout << "  " << names[cls] << ": ";
    if (class_values[cls].size() == 1) {
      dv[cls] = *class_values[cls].begin();
      std::cout << dv[cls];
    } else {
      radial = false;
      std::cout << class_values[cls].size() << " distinct values";
    }
    std::cout << "\n";
  }
  std::cout << "  four-class radial: " << (radial ? "YES" : "NO") << "\n";
  if (!radial) std::exit(1);

  const long long q = h - 1;
  const long long dI=dv[0], dE=dv[1], dF=dv[2], dG=dv[3];
  const long long lam[4] = {
    dI + q*dE + (h-2)*dF + q*(h-2)*dG,
    dI - dE + (h-2)*dF - (h-2)*dG,
    dI + q*dE - dF - q*dG,
    dI - dE - dF + dG
  };
  std::cout << "  eigenvalues: " << lam[0] << "," << lam[1] << ","
            << lam[2] << "," << lam[3] << "\n";
  for (long long x : lam) if (x == 0) std::exit(2);
}

int main() {
  // Odd cyclic tests, followed by noncyclic groups testing 2-primary behaviour.
  for (const auto& factors : std::vector<std::vector<int>>{
         {3}, {5}, {7}, {2,2}, {2,3}, {2,4}}) {
    run(factors);
  }
}
