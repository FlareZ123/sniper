// Finite marked-cycle rank experiment for B_{n,5} = Z(F[S_n]) A_5.
// Build with: g++ -O3 -std=c++20 GT5PrefixRank.cpp -o gt5
// Run with:   ./gt5 5 6 7 8 9 10 11 12 13
//
// Rows are representatives for conjugation by S_{n-5}; columns are
// (partition lambda of n, one of 26 integral-basis elements of A_5).
// This is reproducible finite evidence, not an all-n proof.

#include <algorithm>
#include <array>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using Perm = vector<int>;

Perm compose(const Perm& p, const Perm& q) {
  Perm r(p.size());
  for (int i = 0; i < (int)p.size(); ++i) r[i] = p[q[i]];
  return r;
}
Perm inverse(const Perm& p) {
  Perm r(p.size());
  for (int i = 0; i < (int)p.size(); ++i) r[p[i]] = i;
  return r;
}
vector<Perm> allPerms(int n) {
  Perm p(n);
  iota(p.begin(), p.end(), 0);
  vector<Perm> out;
  do { out.push_back(p); } while (next_permutation(p.begin(), p.end()));
  return out;
}
void partitionsRec(int rem, int maxPart, vector<int>& cur,
                   vector<vector<int>>& out) {
  if (rem == 0) { out.push_back(cur); return; }
  for (int x = min(rem, maxPart); x >= 1; --x) {
    cur.push_back(x);
    partitionsRec(rem - x, x, cur, out);
    cur.pop_back();
  }
}
vector<vector<int>> partitions(int n) {
  vector<vector<int>> out;
  vector<int> cur;
  partitionsRec(n, n, cur, out);
  return out;
}
void compositionsRec(int rem, int k, vector<int>& cur,
                     vector<vector<int>>& out) {
  if (k == 1) {
    if (rem >= 1) { cur.push_back(rem); out.push_back(cur); cur.pop_back(); }
    return;
  }
  for (int x = 1; x <= rem - k + 1; ++x) {
    cur.push_back(x);
    compositionsRec(rem - x, k - 1, cur, out);
    cur.pop_back();
  }
}
vector<vector<int>> compositions5(int s) {
  vector<vector<int>> out;
  vector<int> cur;
  compositionsRec(s, 5, cur, out);
  return out;
}
int modPow(int a, int e, int p) {
  int r = 1;
  while (e) {
    if (e & 1) r = (r * a) % p;
    a = (a * a) % p;
    e >>= 1;
  }
  return r;
}
int hookDimension(const vector<int>& mu) {
  int hooksProduct = 1;
  for (int i = 0; i < (int)mu.size(); ++i) {
    for (int j = 0; j < mu[i]; ++j) {
      int right = mu[i] - j - 1, below = 0;
      for (int r = i + 1; r < (int)mu.size(); ++r)
        if (mu[r] > j) ++below;
      hooksProduct *= right + below + 1;
    }
  }
  return 120 / hooksProduct;
}
int charZeroDimension(int n) {
  auto lambdas = partitions(n);
  auto mus = partitions(5);
  int ans = 0;
  for (const auto& lam : lambdas) {
    for (const auto& mu : mus) {
      bool contained = true;
      for (int i = 0; i < (int)mu.size(); ++i)
        if (i >= (int)lam.size() || lam[i] < mu[i]) contained = false;
      if (contained) ans += hookDimension(mu);
    }
  }
  return ans;
}
long long bareissDet(vector<vector<long long>> a) {
  const int n = (int)a.size();
  long long sign = 1, previous = 1;
  for (int k = 0; k < n - 1; ++k) {
    if (a[k][k] == 0) {
      int swapRow = k + 1;
      while (swapRow < n && a[swapRow][k] == 0) ++swapRow;
      if (swapRow == n) return 0;
      swap(a[k], a[swapRow]);
      sign = -sign;
    }
    const long long pivot = a[k][k];
    for (int i = k + 1; i < n; ++i) {
      const long long aik = a[i][k];
      for (int j = k + 1; j < n; ++j) {
        __int128 z = (__int128)a[i][j] * pivot - (__int128)aik * a[k][j];
        a[i][j] = (long long)(z / previous);
      }
      a[i][k] = 0;
    }
    previous = pivot;
  }
  return sign * a[n - 1][n - 1];
}

int main(int argc, char** argv) {
  vector<int> ns;
  if (argc > 1) {
    for (int i = 1; i < argc; ++i) ns.push_back(atoi(argv[i]));
  } else {
    for (int n = 5; n <= 13; ++n) ns.push_back(n);
  }

  auto perms5 = allPerms(5);
  map<Perm, int> index5;
  for (int i = 0; i < 120; ++i) index5[perms5[i]] = i;
  vector<vector<Perm>> JM(5);
  for (int i = 1; i < 5; ++i) {
    for (int j = 0; j < i; ++j) {
      Perm t(5);
      iota(t.begin(), t.end(), 0);
      swap(t[i], t[j]);
      JM[i].push_back(t);
    }
  }
  auto multiplyJM = [&](const vector<int>& v, int i) {
    vector<int> out(120);
    for (int g = 0; g < 120; ++g) if (v[g])
      for (const auto& t : JM[i])
        out[index5[compose(perms5[g], t)]] += v[g];
    return out;
  };

  vector<vector<int>> monomials;
  for (int e2 = 0; e2 < 2; ++e2)
    for (int e3 = 0; e3 < 3; ++e3)
      for (int e4 = 0; e4 < 4; ++e4)
        for (int e5 = 0; e5 < 5; ++e5) {
          vector<int> v(120);
          Perm id(5);
          iota(id.begin(), id.end(), 0);
          v[index5[id]] = 1;
          int exponents[4] = {e2, e3, e4, e5};
          for (int i = 1; i <= 4; ++i)
            for (int q = 0; q < exponents[i - 1]; ++q)
              v = multiplyJM(v, i);
          monomials.push_back(v);
        }

  // A is a basis in every characteristic except 3; its displayed minor is 27.
  const vector<int> basisA =
      {0,1,2,3,4,5,6,7,8,9,10,11,15,16,20,21,22,23,24,25,26,27,60,61,62,65};
  const vector<int> rowsA =
      {0,1,2,3,6,7,8,9,11,14,15,16,17,21,23,24,25,26,27,30,31,32,33,35,38,39};
  // B is a basis in characteristic 3; its displayed minor is -2816.
  const vector<int> basisB =
      {0,1,2,3,4,5,6,7,8,10,11,12,13,15,16,17,20,21,22,23,24,25,26,27,28,31};
  const vector<int> rowsB =
      {0,1,2,3,5,6,7,8,9,11,14,15,16,21,23,24,25,26,27,30,31,32,33,35,38,39};
  auto minorDet = [&](const vector<int>& basis, const vector<int>& rows) {
    vector<vector<long long>> m(26, vector<long long>(26));
    for (int i = 0; i < 26; ++i)
      for (int j = 0; j < 26; ++j)
        m[i][j] = monomials[basis[j]][rows[i]];
    return bareissDet(m);
  };
  if (minorDet(basisA, rowsA) != 27 ||
      minorDet(basisB, rowsB) != -2816) {
    cerr << "A5 basis-minor certificate failed\n";
    return 2;
  }

  for (int n : ns) {
    auto lambdaList = partitions(n);
    map<vector<int>, int> lambdaIndex;
    for (int i = 0; i < (int)lambdaList.size(); ++i)
      lambdaIndex[lambdaList[i]] = i;
    const int numLambdas = (int)lambdaList.size();
    const int numCols = numLambdas * 26;
    const int target = charZeroDimension(n);

    vector<vector<vector<int>>> compositions(n + 1);
    vector<vector<vector<int>>> rhoPartitions(n + 1);
    for (int s = 5; s <= n; ++s) {
      compositions[s] = compositions5(s);
      rhoPartitions[s] = partitions(n - s);
    }

    cout << "n=" << n << " p(n)=" << numLambdas
         << " columns=" << numCols << " char0_target=" << target << "\n";

    for (int prime : {2, 3, 5, 7}) {
      const vector<int>& basis = (prime == 3 ? basisB : basisA);
      vector<vector<int>> echelon(numCols);
      vector<vector<int>> echelonNZ(numCols);
      vector<char> hasPivot(numCols, false);
      int rank = 0, rowCount = 0, nonzeroRows = 0;

      for (int s = 5; s <= n; ++s) {
        for (const auto& arcs : compositions[s]) {
          for (const auto& rho : rhoPartitions[s]) {
            for (int pi = 0; pi < 120; ++pi) {
              vector<int> g(n, -1);
              int next = 5;
              for (int i = 0; i < 5; ++i) {
                int cur = i;
                for (int q = 1; q < arcs[i]; ++q) {
                  g[cur] = next;
                  cur = next++;
                }
                g[cur] = perms5[pi][i];
              }
              for (int r : rho) {
                const int start = next;
                for (int q = 0; q < r; ++q)
                  g[start + q] = start + (q + 1) % r;
                next += r;
              }
              if (next != n) {
                cerr << "bad marked-cycle allocation\n";
                return 3;
              }

              vector<int> row(numCols, 0);
              for (int h = 0; h < 120; ++h) {
                int coeffs[26];
                bool any = false;
                for (int b = 0; b < 26; ++b) {
                  coeffs[b] = monomials[basis[b]][h];
                  any = any || coeffs[b] != 0;
                }
                if (!any) continue;

                const auto hinv = inverse(perms5[h]);
                Perm q(n);
                for (int i = 0; i < 5; ++i) q[i] = g[hinv[i]];
                for (int i = 5; i < n; ++i) q[i] = g[i];

                vector<int> cycleType;
                vector<char> seen(n, false);
                for (int i = 0; i < n; ++i) if (!seen[i]) {
                  int cur = i, length = 0;
                  while (!seen[cur]) {
                    seen[cur] = true;
                    ++length;
                    cur = q[cur];
                  }
                  cycleType.push_back(length);
                }
                sort(cycleType.rbegin(), cycleType.rend());
                const int li = lambdaIndex[cycleType];
                for (int b = 0; b < 26; ++b)
                  if (coeffs[b]) row[li * 26 + b] += coeffs[b];
              }

              ++rowCount;
              for (int& x : row) { x %= prime; if (x < 0) x += prime; }
              int pivot = 0;
              while (pivot < numCols && row[pivot] == 0) ++pivot;
              if (pivot == numCols) continue;
              ++nonzeroRows;

              while (pivot < numCols) {
                if (!hasPivot[pivot]) {
                  const int invPivot = modPow(row[pivot], prime - 2, prime);
                  vector<int> nz;
                  for (int j = pivot; j < numCols; ++j) if (row[j]) {
                    row[j] = row[j] * invPivot % prime;
                    nz.push_back(j);
                  }
                  echelon[pivot] = move(row);
                  echelonNZ[pivot] = move(nz);
                  hasPivot[pivot] = true;
                  ++rank;
                  break;
                }
                const int c = row[pivot];
                for (int j : echelonNZ[pivot]) {
                  int z = row[j] - c * echelon[pivot][j] % prime;
                  if (z < 0) z += prime;
                  row[j] = z;
                }
                while (pivot < numCols && row[pivot] == 0) ++pivot;
              }
            }
          }
        }
      }

      cout << "  p=" << prime << " rank=" << rank
           << " rows=" << rowCount << " nonzero_rows=" << nonzeroRows
           << (rank == target ? " MATCH" : " DROP") << "\n";
    }
  }
}
