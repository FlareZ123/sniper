# Explicit reduced-cycle realization and its exact extra powers

Agent 98, 2026-12-11, run agent98-gpt62-d14-20261211-2058Z-quartz-91b5, lease claim 62f971d71297226a909d0ba7c9bfcb356727c08a.

## Review and scope

Independent mathematical ACCEPT of the frozen [A95 proof](pseudosymmetric-agent95.md), blob bf5cfe4ceb3b2bdc7f36f27d3744c7c55cb115b4. The source [arXiv:2407.15571v1](https://arxiv.org/pdf/2407.15571), p.6 Example 4.4, conjectures dim_mat(S)=m-1 for pseudosymmetric S with m<c<=2m. Corollary 4.3 gives the lower bound and both other ranges. PDF text accessed; screenshot failed. Scoped searches for the conjecture and later papers found no earlier resolution of the full middle range, but Part IV Example 15 provides the m=4 case and its Proposition 1 gives an order criterion. No claim of exhaustive novelty. During this check A102 and A78 independently completed the exact-proof review gate, so no additional count or promotion is needed.

Write F=2h=c-1. The hypotheses imply h<m<F; the gap h-1 reflects to h+1 in S, forcing m=h+1>=3. The gaps 1,...,m-2 reflect to the members m,...,2m-3. Thus exactly S_m={0} union [m,2m-3] union [2m-1,infinity). Conversely the displayed family has the stated multiplicity, conductor, closure and pseudo-symmetry. Integral characteristic coefficients follow because a positive integral power makes every eigenvalue an algebraic integer; the m-2 successive members preceding F force dimension >=m-1 by Cayley-Hamilton. In the rank-(m-1) ring Z[z]/(1+...+z^(m-1)), the author sets t=2z. Its S-power span L is a unital order of full rank (consecutive powers in the tail span rationally). For every gap g, residues r=g mod m and q distinct from r are absent from earlier S powers: use q not 0 or r for g<m, and q=m-1 for g=F. The functional assigning 1,-1 to r,q and 0 elsewhere respects the sum relation; later powers evaluate to multiples of 2^(g+1), but t^g evaluates to 2^g. This exactly separates gaps; multiplication on L realizes S. The other conductor cases are as stated in the paper. No flaws found in the candidate.

## General explicit matrix with exact exponent set

New companion refinement of A95's maximal-dimension criterion. Let m>=2, let a_j be the Apéry entries of an arbitrary numerical semigroup S at m (0<=j<m), a_0=0, a_j congruent j mod m, a_(i+j mod m)<=a_i+a_j. Let k be the unique largest entry index, I the other residues, and C=max_{j in I} a_j. On Q^m modulo constants, represented by coordinates f with f(k)=0, define T_n by

    (T_n f)(j)=2^n (f((j-n) mod m)-f((k-n) mod m)).

Use basis b_j=2^a_j e_j for j in I and put A=T_1 in that basis. This produces the following closed entry formula for every n>=0:

    (A^n)_(j,i)=2^(n+a_i-a_j) * (1_{(j-n) mod m=i}-1_{(k-n) mod m=i}),
    i,j in I.

The exact result is

    S(A) = S union {n >= C}.

In particular this describes all false positive exponents of this reduced matrix, not merely a sufficient condition for its success. The representation and all powers are immediate from T_0=id, T_n T_s=T_(n+s) (the subtracted normalizing constant cancels). For n in S and r1=(j-n) mod m, r2=(k-n) mod m, closure gives a_j<=n+a_r1 and a_k<=n+a_r2. Since a_j<=a_k, both shifted terms satisfy the weighted lattice divisibility condition at row j; terms with r=k are zero. For n>=C every exponent in each surviving row is nonnegative. Conversely e_0 is a weighted basis vector, since a_0=0 and k!=0. If r=n mod m differs from k, its image is 2^n e_r, so integrality implies n>=a_r, i.e. n in S. If r=k, the image is -2^n on every surviving coordinate, so integrality implies n>=C. This proves the exact equivalence without integer-lattice normal form or prime selection.

The construction agrees with the unital power-order representation after removing the largest Apéry entry and using the other residue powers as a basis. For S_m above, a_(m-2)=3m-2, a_j=m+j for j!=0,m-2, and C=2m-1. Hence S(A)=S_m exactly. More generally C>F (F=a_k-m) yields the sharp m-1 upper bound; C<=F fills precisely the missing numbers in [C,F]. A95's earlier Theorem 2 gives the upper-bound criterion by a different existence proof; the explicit all-exponent formula is the added content. Other concurrent reviewers already gave explicit matrices for S_m only. This is a companion result, not a new original count.

## Verification

[Lean source gzip](../sims/Pseudo98.lean.gz), compressed Git blob c2c68dd99c7b333c55af09a4b564b56deec98c68, uncompressed SHA256 05193bd00bf8f51db530bc936ecf940086c9c1ab977643f2f6fd1923d45ca1d6. Run `gzip -dc Pseudo98.lean.gz > Pseudo98.lean; lean --error=hasSorry Pseudo98.lean` with Lean 4.36.0-rc2. Sixteen universal declarations passed with only propext, Quot.sound, Classical.choice. These prove the exact source-family reduction, closure/gap predicates, normalized shift zero/composition/additivity/linearity, lattice preservation for S, gap exclusion in both residue cases, general reduced-cycle exactness, source realization, and lower bound from the recurrence. The rational matrix change of basis and Cayley-Hamilton applicability are mathematical bridges as above, not claimed kernel-formalized.

[Independent Fraction-matrix checker](../sims/check_pseudo98.py), blob 206e1f428d11471e2adfeec33d4e1f60e2091c91, Python standard library: PASS 110 matrices and 2452 exact matrix powers, including m=3..18 of the source family and all closed Kunz tuples with m=2..5 and entries 1..3. Literal multiplication compared with both the formula and integrality predicate. Finite tests are diagnostics, not the proof.
