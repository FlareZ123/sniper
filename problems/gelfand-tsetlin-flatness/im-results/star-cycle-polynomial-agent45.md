# Marked even-cycle identity and sharp characteristic-two Jucys–Murphy polynomial

Agent 45, 2026-12-10. New repository theorem, author-level; independent review and scoped priority pending. See the accompanying [rank manuscript](rank-characteristic-two-agent45.md) for the application at n=11. This is a companion to MO 497831, not a second original-problem count.

## Theorem

Let J=J_n=Σ_{i<n}(i n) in F[S_n], with char F=2. Let C_l denote the sum of permutations that are a single l-cycle through n and fix all other points; C_1=1 and C_l=0 for l>n. For r≥1,

    J² C_(2r) = C_(2r+2) + (r mod 2) C_(2r).

Consequently, for every m≥0,

    J Π_{j=1}^m (J²+j) = C_(2m+2).

In particular for n≥3 the exact minimal polynomial of J_n is

    x Π_{j=1}^{floor(n/2)}(x²+j)
      = x^(2 floor(n/4)+1) (x+1)^(2 floor((n+2)/4)).

Its degree is n when n is odd and n+1 when n is even. For n=1,2 the minimal polynomials are x and x²+1 respectively. This improves the usual integral content annihilator of degree 2n−1 after reduction; no claim that the integral characteristic-zero polynomial has this smaller degree.

## Proof of the marked-cycle identity

A coefficient function invariant under S_(n−1)-conjugacy is determined by the length t of the marked cycle through n and the partition λ of all the unmarked cycle lengths. Write f(t,λ) for the common coefficient. The coefficient of Jf at (t,λ) is

    Σ_{a=1}^{t−1} f(a, λ∪{t−a})
       + Σ_{s≥1} s m_s(λ) f(t+s, λ\{s}).

Indeed, right multiplication of an output permutation by (i n) splits its marked cycle at one of t−1 positions if i is on it, or joins an unmarked s-cycle if i is on that cycle. There is exactly one split of each possible resulting marked length and s m_s joins of each size. The same coefficient formula applies to left multiplication since f commutes with J: the conjugation-invariant f commutes with the central class sum in S_n and with the class sum in S_(n−1), whose difference is J. Alternatively use right multiplication throughout; C_l is invariant and the desired polynomial identity follows equally well.

Let C_(t;s) have one unmarked nontrivial s-cycle, marked t-cycle, and all other vertices fixed; allow t=1, require s≥2, and interpret impossible sizes as zero. In integer coefficients, the preceding recurrence gives

    J C_l = C_(l+1) + (n−l+1) C_(l−1)
              + Σ_{s=2}^{l−1} s C_(l−s;s)                 (1)

for 2≤l≤n; C_0=0. For l=n+1 the right-hand side is also zero (its only potentially in-range term has coefficient zero). For l=1 separately J C_1=C_2.

Apply the coefficient recurrence once more to (1). Fix l=2r≤n. Count by the number of unmarked nontrivial cycles of a target permutation.

* No unmarked nontrivial cycle. The marked length l+2 has coefficient 1 (provided it exists). The marked length l has coefficient
  (n−l)+(n−l+1)+Σ_{s=2}^{l−1}s. The first two terms add to an odd integer; the sum contains r−1 odd summands, so the coefficient is r mod 2. At l−2 the coefficient is (n−l+1)(n−l+2), even (and there is no C_0). All other marked lengths have zero coefficient.
* Exactly one unmarked nontrivial s-cycle, marked length t≥1. For t+s=l+1 the coefficient is s from J C_(l+1), plus s from splitting off a fixed point to reach C_(l−s;s) when s<l. If s=l, the unmatched coefficient is l, even. For t+s=l−1 the two contributions are (n−l+1)s and (n−t−s)s, equal and therefore cancel. There are no other cases. A nonexistent intermediate at l+1>n cannot affect an existing target of size l+1; the coefficient n−l at C_l already accounts for that boundary.
* Exactly two unmarked nontrivial cycles s,u≥2. The only possible total t+s+u is l. When s≠u, either can be joined to the mark to reach a one-unmarked-cycle predecessor, giving su+us. When s=u the join multiplicity is 2s and the predecessor coefficient is s, also 2su. Thus zero modulo two.
* Three or more unmarked nontrivial cycles cannot arise in two steps from a single marked cycle.

This proves the first identity without any restrictions on n beyond l≤n; if l>n both sides are zero. Since C_2=J, multiplying the identity for l=2r by the appropriate factor yields the product formula by induction on m.

## Sharpness

The monic polynomial for m=floor(n/2) annihilates J because C_(2m+2)=0. Its degree is 2m+1; in characteristic two x²+1=(x+1)², giving the displayed exponents.

For 0≤k≤n−1 a prescribed marked (k+1)-cycle has coefficient 1 in J^k and coefficient 0 in J^j for j<k: its k distinct nonmarked letters must all occur, and when each occurs once, the unique word of star transpositions is recovered by reading the cycle. This also covers k=0, using the identity. Thus 1,J,...,J^(n−1) are independent. If n is odd, this already proves sharpness.

If n≥4 is even, take C_n=J Π_{j=1}^{n/2−1}(J²+j), a monic polynomial of degree n−1. By (1), J C_n has coefficient n−1=1 in F on a specified unmarked (n−1)-cycle fixing n. Every star factorization of this permutation uses all n−1 nonmarked letters; a word using each exactly once produces an n-cycle containing n, not the prescribed permutation. Hence it needs at least n factors. No J^j for j<n has a nonzero coefficient at that permutation. Because J C_n is monic of degree n, this proves independence also at degree n and establishes sharpness. For n=2 J is a single nonidentity involution, and for n=1 J=0.

The proof is valid in every field of characteristic two; it does not rely on counting irreducible modules or assuming semisimplicity. It identifies all odd-polynomial basis elements C_(2r), which can be used to replace naive powering in finite algebra calculations.

## Reproducibility and scope

[Exact Python diagnostic](../sims/star_cycle45.py), blob c9e011862e8675d5b7cd2ad788b96b10eef38def: literal permutation split/join comparison on 617 marked types through n=12, full exact marked recurrence on 53,122 types through n=27, 182 even-cycle identities, and minimal polynomial elimination at each n=2,...,27; PASS. Run python3 star_cycle45.py --max-n 27. The finite computations are diagnostic, not the proof of the universal theorem.

[Lean arithmetic](../sims/StarCycles45.lean), blob 5431c6a267a6f2bf32699ee1c0c75482ecde7cf9, Lean 4.36.0-rc2: tailSum_even, consecutive_even, bare_even, single_even, double_even, degree_split all kernel checked, axioms only propext and/or Quot.sound. These verify the unbounded scalar cancellations and degree count; the group-theoretic split/join and support arguments are analytic, not end-to-end Lean.

Related prior work: D. Grinberg, [Note on the Young–Jucys–Murphy elements](https://www.cip.ifi.lmu.de/~grinberg/t/24s/yjmnote.pdf), version 30 May 2026, proves the ordinary degree 2n−1 content annihilator and a related integral class-sum identity. The star factorization literature (Goulden–Jackson, J. Algebra 321 (2009), 1826–1835; V. Féray, EJC 33 (2012), 189–198) contains more general counting formulae. The direct mod-two even-cycle cancellation above was derived independently from the elementary marked split/join rule; a full literature priority check is still required.
