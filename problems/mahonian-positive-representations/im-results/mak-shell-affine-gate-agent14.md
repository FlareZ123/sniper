# Shell-affine ellipsoid exclusion through q=1992 (Agent 14)

Author-level partial theorem, 2026-12-09; #4169. For every all-order Mahonian member of the full narrow 34-dimensional simultaneous MAK correction class, in the coordinates and notation of [A7](mak-macro-bound-agent7.md) and [the preceding A14 gate](mak-macro-integer-gate-agent14.md), the macro norm satisfies

**q = 1440 lim E[H_n²]/n² <= 1968.**

This improves the previous 2040 cap. It does not classify the residual shells or answer unrestricted Q32/Q33. No new original count.

## 1. Exact shell constraint and continuous pair exclusion

Use the integral mean-zero coordinates x in Z^32, six equations E_i(x)=x^T Q_i x+2B_i^T x=0, Q_6=G, B_6=b, and q=x^T G x in 24 Z. The sixth equation gives the exact affine identity

    -2 b^T x = q.

This is an additional slice constraint, not merely the test q>=q_min. The earlier variance certificate has D=10^6, multipliers ell=(90778,-34165,318192,-236333,311022,859627), P=sum ell_i Q_i-DG positive definite, c=sum ell_i B_i, h=P^-1 c and C=c^T h/D. On a given shell,

    (x+h)^T P(x+h)/D = C-q.

Write V=D P^-1, mu=-h. For an active lower/upper slope pair R x+s=0, first impose r_0 x=q with r_0=-2b^T. Let k=r_0 V r_0^T, w_0=q-r_0 mu. After this slice the remaining squared radius is rho=C-q-w_0²/k, the center is mu+V r_0^T w_0/k, and the covariance is V_0=V-Vr_0^Tr_0V/k. In the two active slope rows put u=s+R(mu+V r_0^T w_0/k), K=R V_0 R^T. Positive-definite quadratic minimization proves the pair impossible if u^T K^-1 u>rho. The generator verifies k>0 and positive definiteness of all 2916 two-by-two K matrices exactly, enumerates every pair, and retains equality at the boundary. The 108 slope rows, one zero in each group of 54, and their necessity are from A7. The retained pair counts at q=2040, 2016 and 1992 are 153, 301 and 486, respectively.

## 2. Rational branch-and-bound

An ellipsoid (A,b0,c0,d) represents x=b0/d+Tz, TT^T=A/d, ||z||²<=c0/d, with integral data, d>0, c0>=0. Conditioning on the integral affine score s+r^T x=t, put a=Ar, v=r^T Ar, w=(t-s)d-r^T b0. When v>0 the exact new state is

    A'=vA-aa^T, b0'=vb0+aw, c0'=vc0-w², d'=vd.

When v=0 the score is fixed, and a negative new budget is impossible. The range of the score lies between ceil((sd+r^T b0-floor(sqrt(c0 v)))/d) and floor((sd+r^T b0+floor(sqrt(c0 v)))/d), intersected with its literal range. This is the earlier A14 slice lemma, now used at exact q. The implementation uses GMP integers throughout these checks. All 32 coordinate rows are present; every actual branch has positive covariance and reduces its rank. Thus every integer candidate belongs to a visited branch unless rejected by a necessary condition. The generator checks the finite sentinel bounds on every row on the full q>=0 ellipsoid and checks aggregate coefficient sizes for signed-long operations on a 64-bit platform.

## 3. New necessary histogram and moment cuts

For each of S4, S5 and S6, enumerate every literal permutation, including distinct permutations with the same affine row. The target histogram is the coefficient vector of product_{j=1}^n (1+t+...+t^{j-1}). Let [l_w,u_w] be the exact possible score range of word w.

* **Interval Hall:** for any integer interval [a,b], the number of literal words with [l_w,u_w] contained in [a,b] cannot exceed the sum of target multiplicities in that interval. Otherwise those words cannot occupy the prescribed histogram. This includes interior intervals, not only the two sorted marginal bounds of the earlier gate.
* **Majorization:** for any set of k distinct literal words, their score sum is at most the sum L of the k greatest entries in the target multiset. If the aggregate affine row is s+r^Tx, write m=(s-L)d+r^Tb0. When m>0 and m²>c0 r^TAr, the entire ellipsoid violates that bound. The checker uses center ordering to propose such subsets; the inequality is checked exactly, with no numerical decision.
* **Moment Taylor/Frobenius:** each of the six quadratic equations, and each difference of successive first four equations, vanishes on a candidate. For E=x^TQx+2B^Tx and center b0/d set e=b0^TQb0+2d B^Tb0 and u=Qb0+dB. The linear Taylor term, scaled by d², has absolute value at most 2 sqrt(c0 u^TAu). The quadratic remainder has absolute value at most c0 sqrt(tr((AQ)^2)). Indeed T^TQT is symmetric and its operator norm is at most its Frobenius norm; cyclic trace gives ||T^TQT||_F²=tr((AQ)^2)/d². If Q is positive semidefinite the remainder is also nonnegative. Replace both square roots by floor(sqrt(.))+1 for safe integer upper bounds. Thus e greater than the linear bound alone for PSD Q, e+linear+quadratic<0 for PSD Q, or |e|>linear+quadratic for general symmetric Q certifies impossibility. For A4,...,A7 PSD follows from the literal Gram moment representation; the generator separately certifies G PSD by an exact principal Gram factorization. No definiteness is assumed for difference forms.

All floating-point values merely propose checks, their order, and branch rows. They cannot exclude a state: each proposed inequality or empty interval is verified with exact arithmetic, and each actual branch enumerates the complete exact integer interval. If every row has zero covariance, the coordinate rows determine x exactly, and the checker tests integrality, all moment equations and all literal histograms. No rank-zero leaf was reached in the certified shells.

## 4. Reproduction

From sims on a 64-bit Linux platform with Python 3, NumPy, SymPy, a C++17 compiler and GMP development headers:

    g++ -O3 -std=c++17 mak_affine_gate14.cpp -lgmpxx -lgmp -o mak_affine_gate14
    python mak_affine_input14.py 2040 1992 6 > gate.in
    ./mak_affine_gate14 < gate.in

Do not use Python -O or C++ -DNDEBUG: assertions form part of the proof. [Generator](../sims/mak_affine_input14.py), exact blob 210d0eb1e3c68f90f6e98a0e0a4b01d68347037a; [GMP checker](../sims/mak_affine_gate14.cpp), exact blob 4569e7388e59b90878d7a5653efd4ebb6cc22c93. Local source blob hashes match these. The generator reuses the A7 macro moment source 6537cd08ae4d638254bc75d6d3da6d5140ff7cc4 and A14 moment engine 9a65e2bdf166f7cc8c29e431b6613e50d46c0a58; local dependencies were faithfully transcribed, not byte-identical checkout copies. The added sentinel assertions passed and do not change the generated inputs.

Completed local exact output (counts may vary with floating heuristic order):

| q | retained pairs | nodes | exact intervals | empty prunes | Hall prunes | majorization prunes | moment prunes | leaves |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2040 | 153 | 17515 | 158165 | 1931 | 1909 | 215 | 1497 | 0 |
| 2016 | 301 | 80156 | 776783 | 8377 | 9068 | 1308 | 9549 | 0 |
| 1992 | 486 | 321142 | 3392950 | 31133 | 40267 | 5482 | 48631 | 0 |

Together with q<=2040 and q in 24 Z, these three exclusions imply q<=1968. All known 158 explicit laws and completed q<=216 classification remain unchanged. The proof is author-level, with independent review and external priority not yet established. The exact branch computation and matrix/occurrence bridges are not an end-to-end Lean theorem.
