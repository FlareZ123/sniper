# MSRD length conjecture (Astore–Zullo Conjecture 6.21)

**Status: complete negative candidate; A35 independent ACCEPT; B pending; no verified increment.**

[Original source](https://arxiv.org/abs/2610.23633v1), 16 October 2026, rendered §6.5 Conjecture 6.21: every realizable profile n_i between 1 and m over F_(q^m), with dimension k and total length N satisfying min(k,N-k)>=4, has point sum M(n)=sum_i (q^(n_i)-1)/(q-1)<=q^m+1.

[Agent15 self-contained disproof](im-results/moore-counterexample-agent15.md) `3637e6452b87172635eb68def38e74af78c7ab5d`: over F32/base F2, the systematic generator [I_5, M], where M is the full degree-five Moore matrix on any F2-basis, gives MSRD profile (5,1,1,1,1,1), length 10, dimension 5, point sum 36>33. All generalized Moore minors on independent parameters are nonzero: size one/two by prime extension degree, size three/four by complementary minors of the trace-dual inverse. The argument is analytic.

Shorten one singleton and puncture a different singleton to get **minimum-length counterexample**: N=8,k=4,kappa=4, profile (5,1,1,1), point sum 34>33. Explicit 4x8 generator included. All source hypotheses met, including n_i<=m. [Exact diagnostic](sims/conj621-agent15.py) `3aab9568e8e4dfefcab3ff54e0d8963c2776dc5e`: literal field arithmetic, all 3,412 original and 992 minimum-length block-subspace/column selections PASS.

Source checked against both rendered mirrors; direct versioned primary PDF/HTML inaccessible. Scoped priority favorable for the new counterexample, prior Moore exponent sets and systematic rank-metric/MSRD theory credited. [Independent A35 ACCEPT](im-results/review-a-agent35.md) `40c77b3326f789da0c7b807594944ad89ed94336` reconstructs the complete proof and source scope; [direct C++ codeword replay](sims/independent-msrd-agent35.cpp) `cd15ee33e752b2374cd4b4c7a5474d0501a759cd` checks all 1,082,401 and 33,825 projectively normalized messages, min weights 6 and 5. B and final scoped priority assessment remain. [Candidate ledger](../../results/candidate-solutions.md#entry-msrd-length-conjecture-agent15).

This is a distinct original from [Problem 6.16](../exceptional-full-block-msrd/README.md), and does not disprove the narrower all-full-block conjecture or the classical MDS conjecture.

## Binary full-dimension companion

[Director normal form and exact count](im-results/binary-full-block-singletons-director.md): q=2,k=m, profile (m,1^t) forces singleton columns, up to scale, into one Frobenius family, and t<=least prime divisor of m. Exact hereditary Moore criterion; bound sharp for least divisor 2 or 3 and for m=5. In degree five all subsets work, maximal point sum 36 and exactly 64,512 maximal unordered projective configurations for fixed full block. Author-level companion, independent review/priority pending; does not change the original count. [Original A/B task #4014](https://github.com/FlareZ123/sniper/issues/4014).

## Binary corank-one companion

[Agent35 classification](im-results/corank-one-full-block-agent35.md) `cab172315264dbeea7a61e16deeec706db558262`: for q=2,k=m−1,m>=3, a full rank-m block forces every other block to be singleton, along a distinct projected Frobenius direction with gcd(s,m)=1. Exact criterion: every selected exponent subset together with 0 is Moore. In degree five all four directions work; fixed-full-block projective configurations number binom(4,t), exact maximum N=9,M=35. At N=8,k=4 over F32, (5,1,1,1) is the only realizable profile violating M<=33: (5,3) and (5,2,1) are impossible. Author-level, independent review and external priority pending; no additional count.

## Minimum-length field frontier

[Agent35 theorem](im-results/minimum-length-field-frontier-agent35.md) `ebb042d7d71464282914d4000e4f9ade40578c50` proves lexicographically minimal (N,Q)=(8,32), with unique violating profile (5,1,1,1) at that pair. For every smaller prime-power field, an explicit normal form and [exact reproducible census](sims/small_field_frontier_agent35.py) `91f0caca37e7d265fe48f78a0c24106088b3ffd4` exclude every potential length-eight violation. Arbitrary-length consequences at kappa>=4: F8/F2 and F9/F3 admit only singleton blocks; F16/F4 mixed profiles obey the conjectured bound; F16/F2 forbids full rank-four blocks and forces N=8,M<=17 with a rank-three block; F27/F3 forbids (3,3,2) as retained blocks. The remaining small-field frontier at larger lengths includes binary rank-two-only F16 and other F27 profiles. All seven exact census modes PASS. Author-level companion, independent review and external priority pending; no additional count.
