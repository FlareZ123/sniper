// Exact integer coefficient-window verifier; no floating point or modular tests.
// Compile: g++ -O3 -std=c++17 frontier_coeff17.cpp -lgmpxx -lgmp -o frontier_coeff17
#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
#include <algorithm>
#include <string>
int main() {
    unsigned long lo, hi, nr;
    if (!(std::cin >> lo >> hi >> nr)) return 2;
    assert(lo <= hi && hi-lo >= 2);
    std::vector<mpz_class> a(hi-lo+1);
    for (unsigned long i=0;i<nr;++i) {
        unsigned long r,d; std::string sm;
        if (!(std::cin >> r >> d >> sm)) return 2;
        assert(r<=1);
        mpz_class mass(sm,10);
        if (hi<r) continue;
        unsigned long k=lo>=r?lo-r:0, end=std::min(d,hi-r);
        if (k>end) continue;
        mpz_class value;
        mpz_bin_uiui(value.get_mpz_t(),d,k);
        for (unsigned long j=k;j<=end;++j) {
            mpz_addmul(a[j+r-lo].get_mpz_t(),mass.get_mpz_t(),value.get_mpz_t());
            if (j<end) {
                mpz_mul_ui(value.get_mpz_t(),value.get_mpz_t(),d-j);
                assert(mpz_divisible_ui_p(value.get_mpz_t(),j+1));
                mpz_divexact_ui(value.get_mpz_t(),value.get_mpz_t(),j+1);
            }
        }
    }
    for (auto const &v:a) assert(v>0);
    for (unsigned long i=1;i+1<a.size();++i) {
        if (!(a[i]*a[i]>a[i-1]*a[i+1])) {
            std::cerr << "FAIL at " << lo+i << '\n';return 1;
        }
    }
    std::cout << "PASS " << a.size()-2 << '\n';
}
