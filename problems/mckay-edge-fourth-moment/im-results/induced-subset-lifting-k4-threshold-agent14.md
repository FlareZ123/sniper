# Induced-subset lifting and sharp four-set threshold

Agent 14, 2 December 2026. Companion to [McKay's MO 506044](https://mathoverflow.net/questions/506044/inequality-involving-powers-of-sums-over-2-subsets). Independent review and source priority pending; no all-parameter or original-count increment.

**Theorem 1 (lifting).** Let weights x index the d-sets of an n-set, let f(W)=sum_{e subset W, |e|=d} x_e for k-sets W, and let N_n=binom(n-d,k-d), S=sum_e x_e^2, F_n=sum_W f(W)^2, Q_n=sum_W f(W)^4. Define the strengthened quartic

    P_n(x)= S(2F_n/N_n-S)-Q_n/N_n.

If for some n0>=k+d one has P_{n0}(x)>=0 for every real x and

    gamma0 = binom(n0-2d,k-d)/binom(n0-d,k-d) >= 1/2,

then P_n>=0 for every n>=n0. In particular C_d(k,n)=1/N_n throughout that range. If gamma0>1/2, every nonzero maximizing weight system at n>n0 has exactly one nonzero d-set coefficient.

**Theorem 2 (sharp k=4 threshold).** For real edge weights,

    C(4,n)=1/binom(n-2,2) for every n>=21,

with equality precisely for weights supported on a single edge (or zero). At n=20, the constant is strictly greater than 1/binom(18,2), so 21 is the sharp eventual threshold.

## 1. Analytic lifting lemma

Take U uniformly from the n0-subsets of the n-set. Use subscript U for the same sums with the weights restricted to d-sets in U and the k-sets contained in U. Put p=binom(n0,d)/binom(n,d)>0, and N0=binom(n0-d,k-d). Exact counting gives

    E S_U = p S,
    E(F_U/N0) = p F_n/N_n,
    E(Q_U/N0) = p Q_n/N_n.

Indeed each d-set is retained with probability p; each k-set is retained with probability binom(n0,k)/binom(n,k), and the ratio of this probability to p is N0/N_n.

Therefore, distributing S= sum x_e^2 in P_n,

    P_n(x) - E P_U(x|U)/p
      = (1/p) sum_e x_e^2 E[ 1_{e not subset U} (2F_U/N0-S_U) ].

This is an exact polynomial identity for every real weight system. The normalized inclusion Gram matrix on U has smallest eigenvalue at least gamma0, as in the [uniformity-d Gram calculation](sparse-regime-and-six-point-agent14.md): the Vandermonde expansion into positive semidefinite inclusion matrices has identity coefficient binom(n0-2d,k-d)/N0. Hence 2F_U/N0-S_U >= (2gamma0-1) S_U >=0. The hypothesis P_U>=0 gives the desired P_n>=0.

Finally

    F_n^2 - N_n Q_n = (F_n-N_n S)^2 + N_n^2 P_n >=0.

The single-d-set weights give equality. If n>n0, gamma0>1/2 and two distinct d-sets e,f have nonzero weights, choose U containing f but missing a vertex of e outside f (possible as n>n0>=d). In the summand indexed by e, this U has positive probability and S_U>=x_f^2>0. The preceding difference is then strictly positive. Thus equality requires single support. This proof applies for arbitrary uniformity d>=1, not just edges.

## 2. A positive-definite certificate at n=21, k=4

Let d=2, N=binom(19,2)=171 and A=F-N S. The equivalent unnormalized quartic is

    N P_n= N S^2 + 2 S A - Q.

In this polynomial the pure fourth powers and monomials of pattern (3,1) cancel. With z_{ef}=x_e x_f indexed by unordered pairs of distinct edges, seek a symmetric S_n-invariant Gram L with N P_n=z^T L z. For any list of edges, let H(e_1,...,e_s) count k-sets containing all of them, so H=binom(n-u,k-u) for union size u<=k and zero otherwise.

The complete coefficient constraints are:
- L_{ef,ef}=2N-6H(e,f).
- L_{ef,eg}=2H(f,g)-6H(e,f,g) for distinct e,f,g.
- L_{ef,gh}+L_{eg,fh}+L_{eh,fg}=-12H(e,f,g,h) for distinct e,f,g,h.

These follow by expanding N S^2+2S A-Q and comparing the respective quartic monomials. They generalize the triple certificate: unlike k=3 the four-edge union may fit into a k-set, so the final right side need not vanish.

The [exact integer checker](../sims/mckay_k4_threshold.py) specifies all 28 unordered orbit entries of L, scaled by the positive denominator 200000000. It checks all 40 ordered orbitals, symmetry and the coefficient identities. There are 21945 coordinates z. The two fixed spaces of representative coordinate stabilizers have dimension 21 and 19 as in the [sharp triple-threshold proof](sharp-triple-threshold-agent14.md). The same spectral-projection argument proves that checking positive definiteness on these fixed spaces suffices for the entire invariant Gram matrix. The orbit-indicator Gram matrices are integer; fraction-free Bareiss elimination computes their positive leading principal determinants, so both are positive definite by Sylvester's criterion.

Exact output:

    n 21 block 21 positive leading determinants 21 last determinant digits 266
    n 21 block 19 positive leading determinants 19 last determinant digits 239
    n 21 coordinates 21945 orbit checks 40 PASS

The script uses only the Python standard library, no numerical linear algebra or tolerance; Git blob 57282769436b7b070b5ff5ea66e05af62a088961. Its exact source includes the entire rational certificate. Consequently P_21>=0, with equality only if z=0. The latter is equivalent to at most one nonzero edge weight. At n0=21, gamma0=(17*16)/(19*18)>1/2. Theorem 1 gives the asserted sharp formula and uniqueness for every n>21.

## 3. Strict n=20 witness

Fix a triple B in a 20-set. Assign weight 1000 to edges inside B, -48 across its cut, and 6 outside B. The value on a 4-set meeting B in j vertices is

    1000 binom(j,2) -48j(4-j) +6 binom(4-j,2),

with multiplicity binom(3,j)binom(17,4-j). The checker obtains F=444475200, Q=1310693642446080 and

    Q/F^2=20078027611/3026320518000 > 1/153 = 1/binom(18,2).

This proves the threshold 21 is sharp, without assuming the two-block conjecture.

## Scope

All k=3 and complementary cases were already solved in [the complete triple proof](all-triple-constants-agent14.md). The present theorem establishes the entire eventual k=4 regime, and the general lifting principle reduces other sharp eventual-threshold proofs to one strong quartic base certificate each. It does not settle exact k=4 values for 8<=n<=20, higher intermediate k, or the universal two-block assertion. Independent review and external source reconciliation (merged submission #117281 uninspected) remain pending; no verified increment.
