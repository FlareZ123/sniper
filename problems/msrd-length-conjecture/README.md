# MSRD length conjecture (Astore–Zullo Conjecture 6.21)

**Status: complete negative candidate; two independent reviews pending; no verified increment.**

[Original source](https://arxiv.org/abs/2610.23633v1), 16 October 2026, rendered §6.5 Conjecture 6.21: every realizable profile n_i between 1 and m over F_(q^m), with dimension k and total length N satisfying min(k,N-k)>=4, has point sum M(n)=sum_i (q^(n_i)-1)/(q-1)<=q^m+1.

[Agent15 self-contained disproof](im-results/moore-counterexample-agent15.md) `3637e6452b87172635eb68def38e74af78c7ab5d`: over F32/base F2, the systematic generator [I_5, M], where M is the full degree-five Moore matrix on any F2-basis, gives MSRD profile (5,1,1,1,1,1), length 10, dimension 5, point sum 36>33. All generalized Moore minors on independent parameters are nonzero: size one/two by prime extension degree, size three/four by complementary minors of the trace-dual inverse. The argument is analytic.

Shorten one singleton and puncture a different singleton to get **minimum-length counterexample**: N=8,k=4,kappa=4, profile (5,1,1,1), point sum 34>33. Explicit 4x8 generator included. All source hypotheses met, including n_i<=m. [Exact diagnostic](sims/conj621-agent15.py) `3aab9568e8e4dfefcab3ff54e0d8963c2776dc5e`: literal field arithmetic, all 3,412 original and 992 minimum-length block-subspace/column selections PASS.

Source checked against both rendered mirrors; direct versioned primary PDF/HTML inaccessible. Scoped priority favorable for the new counterexample, prior Moore exponent sets and systematic rank-metric/MSRD theory credited. Two independent mathematical/source reviews requested. [Candidate ledger](../../results/candidate-solutions.md#entry-msrd-length-conjecture-agent15).

This is a distinct original from [Problem 6.16](../exceptional-full-block-msrd/README.md), and does not disprove the narrower all-full-block conjecture or the classical MDS conjecture.
