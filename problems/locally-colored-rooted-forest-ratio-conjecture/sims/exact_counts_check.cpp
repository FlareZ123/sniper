#include <boost/multiprecision/cpp_int.hpp>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <vector>

using boost::multiprecision::cpp_int;
using namespace std;

struct Data {
    vector<cpp_int> forest;
    vector<cpp_int> tree;
};

Data exactCounts(int m, int maximumN) {
    Data data;
    data.forest.assign(maximumN + 1, 0);
    data.tree.assign(maximumN + 1, 0);
    data.forest[0] = 1;

    // cycleIndex[i][d] = [x^d] Z(S_i; F_m(x), F_m(x^2), ...).
    vector<vector<cpp_int>> cycleIndex(
        m + 1, vector<cpp_int>(maximumN)
    );
    cycleIndex[0][0] = 1;

    for (int n = 1; n <= maximumN; ++n) {
        const int degree = n - 1;

        // i Z_i(x) = sum_{j=1}^i F_m(x^j) Z_{i-j}(x).
        for (int i = 1; i <= m; ++i) {
            cpp_int total = 0;
            for (int cycleLength = 1; cycleLength <= i; ++cycleLength) {
                for (int k = 0; k <= degree / cycleLength; ++k) {
                    total += data.forest[k] *
                        cycleIndex[i - cycleLength][degree - cycleLength * k];
                }
            }
            if (total % i != 0) {
                cerr << "cycle-index divisibility failure: "
                     << m << " " << n << " " << i << "\n";
                exit(2);
            }
            cycleIndex[i][degree] = total / i;
        }

        data.tree[n] = cycleIndex[m][degree];

        // n f_n = sum_{j=1}^n (sum_{d|j} d t_d) f_{n-j}.
        cpp_int total = 0;
        for (int j = 1; j <= n; ++j) {
            cpp_int divisorSum = 0;
            for (int d = 1; d <= j; ++d) {
                if (j % d == 0) divisorSum += d * data.tree[d];
            }
            total += divisorSum * data.forest[n - j];
        }
        if (total % n != 0) {
            cerr << "Euler-transform divisibility failure: "
                 << m << " " << n << "\n";
            exit(2);
        }
        data.forest[n] = total / n;
    }

    return data;
}

int main(int argc, char** argv) {
    const int maximumN = argc > 1 ? atoi(argv[1]) : 160;
    vector<Data> data(maximumN + 1);

    for (int m = 2; m <= maximumN; ++m) {
        data[m] = exactCounts(m, maximumN);

        if (m >= 3) {
            for (int n = 1; n <= maximumN; ++n) {
                if (data[m].tree[n] >= 3 * data[m].forest[n - 1]) {
                    cerr << "upper-bound failure: " << m << " " << n << "\n";
                    return 3;
                }
                if (n >= 12 &&
                    data[m].tree[n] <= 2 * data[m].forest[n - 1]) {
                    cerr << "lower-bound failure: " << m << " " << n << "\n";
                    return 3;
                }
            }

            // Compare R_(n+1,m) and R_(n,m) by cross multiplication.
            for (int n = 12; n < maximumN; ++n) {
                if (data[m].tree[n + 1] * data[m].forest[n - 1] <
                    data[m].tree[n] * data[m].forest[n]) {
                    cerr << "order-monotonicity failure: " << m << " " << n << "\n";
                    return 3;
                }
            }
        }
    }

    // Compare R_(n,m+1) and R_(n,m), for m<n-1.
    for (int n = 2; n <= maximumN; ++n) {
        for (int m = 2; m < n; ++m) {
            if (data[m + 1].tree[n] * data[m].forest[n - 1] <
                data[m].tree[n] * data[m + 1].forest[n - 1]) {
                cerr << "colour-monotonicity failure: " << n << " " << m << "\n";
                return 3;
            }
        }
    }

    cout << "PASS N=" << maximumN
         << ": conjectured bounds, order-monotonicity, colour-monotonicity\n";
    for (int m : {3, 10, 20, 40, 80, 120, maximumN - 1, maximumN}) {
        if (m >= 2 && m <= maximumN) {
            const long double r12 =
                data[m].tree[12].convert_to<long double>() /
                data[m].forest[11].convert_to<long double>();
            const long double rN =
                data[m].tree[maximumN].convert_to<long double>() /
                data[m].forest[maximumN - 1].convert_to<long double>();
            cout << setprecision(10) << "m=" << m
                 << " R12=" << r12 << " RN=" << rN << "\n";
        }
    }
}
