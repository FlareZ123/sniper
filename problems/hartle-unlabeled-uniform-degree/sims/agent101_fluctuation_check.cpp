#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <random>
#include <vector>

namespace {
struct Node { int u; int j; int pos; };

uint64_t draw(std::mt19937_64& rng, uint64_t n) {
  const uint64_t threshold = static_cast<uint64_t>(-n) % n;
  for (;;) {
    const uint64_t x = rng();
    if (x >= threshold) return x % n;
  }
}

double simulate(int target_n, uint64_t seed, double c) {
  std::mt19937_64 rng(seed);
  std::vector<Node> nodes;
  std::vector<int> positive;
  nodes.reserve(target_n);
  positive.reserve(target_n);
  nodes.push_back({0, 2, 0});
  positive.push_back(0);
  int64_t leaves = 2;

  for (int size = 3; size < target_n; ++size) {
    const uint64_t n_nonleaf = nodes.size();
    const uint64_t n_positive = positive.size();
    const uint64_t q = n_nonleaf + n_positive;
    if (draw(rng, q) < n_nonleaf) {
      const int i = static_cast<int>(draw(rng, n_nonleaf));
      if (nodes[i].j == 0) {
        nodes[i].pos = static_cast<int>(positive.size());
        positive.push_back(i);
      }
      ++nodes[i].u;
      ++nodes[i].j;
      ++leaves;
    } else {
      const int k = static_cast<int>(draw(rng, n_positive));
      const int i = positive[k];
      --nodes[i].j;
      if (nodes[i].j == 0) {
        const int last = positive.back();
        positive[k] = last;
        nodes[last].pos = k;
        positive.pop_back();
        nodes[i].pos = -1;
      }
      const int child = static_cast<int>(nodes.size());
      nodes.push_back({0, 1, static_cast<int>(positive.size())});
      positive.push_back(child);
    }
  }
  return (static_cast<double>(leaves) - c * target_n) /
         std::sqrt(static_cast<double>(target_n));
}

std::vector<double> derivative(const std::vector<double>& g, double r) {
  const int J = static_cast<int>(g.size()) - 1;
  std::vector<double> d(J + 1);
  d[0] = g[1] - g[0] + r;
  for (int j = 1; j <= J; ++j) {
    const double up = (j == J ? g[J] : g[j + 1]);
    d[j] = up - g[j] + g[j - 1] - g[j] + g[1] + r;
  }
  return d;
}

double weighted_jump_square(const std::vector<double>& g,
                            const std::vector<double>& v, double r) {
  const int J = static_cast<int>(g.size()) - 1;
  double total = 0.0;
  for (int j = 0; j <= J; ++j) {
    const double up = (j == J ? g[J] : g[j + 1]) - g[j] + r;
    double term = up * up;
    if (j > 0) {
      const double down = g[j - 1] - g[j] + g[1];
      term += down * down;
    }
    total += v[j] * term;
  }
  return total;
}

double covariance_leaf(int J = 100, double dt = 0.001, double T = 30.0) {
  double lo = 0.0, hi = 1.0;
  for (int k = 0; k < 100; ++k) {
    const double c = (lo + hi) / 2.0;
    const double p = c*c*c - c*c + 2.0*c - 1.0;
    if (p > 0) hi = c; else lo = c;
  }
  const double c = (lo + hi) / 2.0;
  const double r = 1.0 - c;
  const double alpha = r / c;
  std::vector<double> v(J + 1), g(J + 1, -c);
  v[0] = 1.0 - alpha;
  for (int j = 1; j <= J; ++j) v[j] = std::pow(r, j);
  double t = 0.0, integral = 0.0;
  const int steps = static_cast<int>(T / dt);
  for (int step = 0; step < steps; ++step) {
    auto f = [&](const std::vector<double>& x, double time) {
      auto dg = derivative(x, r);
      dg.push_back(std::exp(-alpha * time) *
                   weighted_jump_square(x, v, r));
      return dg;
    };
    std::vector<double> y = g;
    y.push_back(integral);
    const auto k1 = f(g, t);
    std::vector<double> tmp(J + 2);
    for (int i = 0; i < J + 2; ++i) tmp[i] = y[i] + 0.5 * dt * k1[i];
    std::vector<double> g2(tmp.begin(), tmp.end() - 1);
    const auto k2 = f(g2, t + 0.5 * dt);
    for (int i = 0; i < J + 2; ++i) tmp[i] = y[i] + 0.5 * dt * k2[i];
    std::vector<double> g3(tmp.begin(), tmp.end() - 1);
    const auto k3 = f(g3, t + 0.5 * dt);
    for (int i = 0; i < J + 2; ++i) tmp[i] = y[i] + dt * k3[i];
    std::vector<double> g4(tmp.begin(), tmp.end() - 1);
    const auto k4 = f(g4, t + dt);
    for (int i = 0; i < J + 1; ++i)
      g[i] += (dt / 6.0) * (k1[i] + 2.0*k2[i] + 2.0*k3[i] + k4[i]);
    integral += (dt / 6.0) *
                (k1[J+1] + 2.0*k2[J+1] + 2.0*k3[J+1] + k4[J+1]);
    t += dt;
  }
  return r * integral;
}
}

int main(int argc, char** argv) {
  const int n = argc > 1 ? std::atoi(argv[1]) : 200000;
  const int reps = argc > 2 ? std::atoi(argv[2]) : 1000;
  const uint64_t seed = argc > 3 ?
      std::strtoull(argv[3], nullptr, 10) : 20261213ULL;
  double lo = 0.0, hi = 1.0;
  for (int k = 0; k < 100; ++k) {
    const double c = (lo + hi) / 2.0;
    const double p = c*c*c - c*c + 2.0*c - 1.0;
    if (p > 0) hi = c; else lo = c;
  }
  const double c = (lo + hi) / 2.0;
  std::vector<double> values;
  values.reserve(reps);
  double s = 0.0, s2 = 0.0, s3 = 0.0, s4 = 0.0;
  for (int i = 0; i < reps; ++i) {
    const double z = simulate(
        n, seed + 0x9e3779b97f4a7c15ULL * static_cast<uint64_t>(i), c);
    values.push_back(z);
    s += z; s2 += z*z; s3 += z*z*z; s4 += z*z*z*z;
  }
  std::sort(values.begin(), values.end());
  const double mean = s / reps;
  const double var = (s2 - reps * mean * mean) / (reps - 1);
  const double m2 = s2/reps - mean*mean;
  const double m3 = s3/reps - 3*mean*s2/reps + 2*mean*mean*mean;
  const double m4 = s4/reps - 4*mean*s3/reps +
                    6*mean*mean*s2/reps - 3*std::pow(mean,4);
  auto quantile = [&](double p) {
    return values[static_cast<size_t>(p * (reps - 1))];
  };
  std::cout << std::setprecision(10)
            << "c=" << c << " r=" << (1-c) << " alpha=" << ((1-c)/c) << "\n"
            << "leaf_covariance_truncation_J100=" << covariance_leaf() << "\n"
            << "n=" << n << " reps=" << reps << " seed_base=" << seed << "\n"
            << "mean=" << mean << " sample_variance=" << var
            << " skewness=" << m3/std::pow(m2,1.5)
            << " excess_kurtosis=" << m4/(m2*m2)-3
            << " q025=" << quantile(.025) << " median=" << quantile(.5)
            << " q975=" << quantile(.975) << "\n";
}
