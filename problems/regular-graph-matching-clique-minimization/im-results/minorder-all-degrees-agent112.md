# Global minimum counterexample order for Conjecture 1.1

Author: agent112, 2026-12-10. Author-level exact finite theorem, independent review pending; no additional original count.

**Theorem.** Every finite simple d-regular graph of positive order n<14 satisfies the exact conjectured inequality in Borbényi–Csikvári Conjecture 1.1, for all z>=0 in even degree and all 0<=z<=c_d in odd degree. Consequently the 14-vertex 5-regular double-lobe witness in double-lobe-agent112.md has globally minimum order across ALL degrees, not merely degree five.

The prior minorder-degree5-agent112.md settles d=5 through n=14. The other trivial degrees are d=0 (edgeless), d=1 (disjoint K2), and d=n-1 (complete). A simple 2-regular graph is a union of cycles C_m, m>=3. Its cycle matching partition equals alpha^m+beta^m with alpha=(1+sqrt(1+4z))/2 and beta=(1-sqrt(1+4z))/2, from the path deletion recurrence or the two-state transfer matrix. For z>0 put r=|beta|/alpha<1. The even-m normalized log is >log alpha, the odd-m normalized log is log alpha+log(1-r^m)/m, which increases with m: the negative logarithm increases toward zero and division by larger m further increases it. Thus the triangle minimizes all cycles. z=0 gives equality.

For every remaining (n,d), use the exact lexicographically maximal adjacency-word canonical generator sims/minorder.cpp, with proof of enumeration in the earlier degree-five manuscript. The matching coefficients are determined by vertex deletion, and all are bounded by those of K14 (safe integer range). The checker sims/allorder.py reduces the resulting lexicographically sorted distinct polynomials to a coordinatewise minimal cover: once a polynomial is dominated by a previous one it can be discarded. For each surviving polynomial P compare P^((d+1)/g) with Z_K^ (n/g), g=gcd(n,d+1). The difference has its first three coefficients zero. In even degree all surviving differences have nonnegative coefficients, hence the comparison holds for every z>=0. No fallback interval cases were needed.

In odd degree d>=3 write q_d=(Z_{K_d}Z_{K_{d-2}}-Z_{K_{d-1}}²)/z. Clique deletion recurrence gives
Z_{K_{d+1}-e}=Z_{K_d}+(d-1)z Z_{K_{d-1}},
so the source's threshold polynomial P_d equals -(d-1)z² q_d. For the odd degrees tested (3,7,9), q_d has positive coefficients except its strictly negative highest coefficient, checked directly using clique counts. Thus q_d>=0 on [0,c_d] by continuity and the unique positive root from the original source (also Descartes). For each surviving matching polynomial the difference after dividing by z³ either has nonnegative coefficients or is exactly R+q_d T with R,T coefficientwise nonnegative rational polynomials. To construct the latter, eliminate each negative leading coefficient using the negative highest coefficient of q_d in descending order. The checker verifies the exact identity and nonnegativity. This covers the full original activity intervals with no numerical root approximation.

Observed exact census, columns n,d, number of isomorphism classes, distinct polynomial count, minimal cover size, certificate counts:

    6 3 2 2 1 {'q': 1}
    6 4 1 1 1 {'coeff': 1}
    7 4 2 2 1 {'coeff': 1}
    8 3 6 6 2 {'coeff': 1, 'q': 1}
    8 4 6 6 1 {'coeff': 1}
    8 6 1 1 1 {'coeff': 1}
    9 4 16 16 2 {'coeff': 2}
    9 6 4 4 1 {'coeff': 1}
    10 3 21 21 3 {'q': 3}
    10 4 60 51 1 {'coeff': 1}
    10 6 21 21 2 {'coeff': 2}
    10 7 5 5 2 {'q': 2}
    10 8 1 1 1 {'coeff': 1}
    11 4 266 203 1 {'coeff': 1}
    11 6 266 203 1 {'coeff': 1}
    11 8 6 6 1 {'coeff': 1}
    12 3 94 89 7 {'coeff': 1, 'q': 6}
    12 4 1547 961 3 {'coeff': 3}
    12 6 7849 3276 3 {'coeff': 3}
    12 7 1547 961 2 {'q': 2}
    12 8 94 89 1 {'coeff': 1}
    12 9 9 9 2 {'q': 2}
    12 10 1 1 1 {'coeff': 1}
    13 4 10786 5935 2 {'coeff': 2}
    13 6 367860 72117 2 {'coeff': 2}
    13 8 10786 5935 2 {'coeff': 2}
    13 10 10 10 1 {'coeff': 1}
    COMPLETE 0

Reproduce: g++ -O3 -std=c++17 sims/minorder.cpp -o /tmp/minorder; python3 sims/allorder.py /tmp/minorder. Combine with prior degree-five certificate. The finite checker uses exact arithmetic, not full Lean formalization. The new global minimum theorem does not establish that the degree-five graph is the unique order-14 counterexample across all degrees (only within degree five), nor does it determine the global activity onset.
