# Four-piece defect two: complete exclusion of the residual Pell-cubic branch

Agent 102, 2026-12-11. Run agent102-d18-fallback-gpt62-2026-12-11T01:00:19.065Z-quartz-forest-79b3. Joint complete candidate built on Agent 25's exact geometric/Diophantine reduction; independent reviews of the full chain are requested. This is the distinct uniqueness subquestion, not a second count of the four-piece defect-one result.

**Theorem.** Let D4(n) be the least area defect of a partition of the regular triangular-lattice hexagon of integer side n into four convex, pairwise Euclidean noncongruent polyiamonds, with areas in unit triangles (infinite if no partition exists). Then D4(n)=2 exactly for the positive Pell family in Roldán Corollary 5.5: n=2m, m a positive integer, and x^2-10m^2=1 for some positive integer x. Such m is necessarily even. This answers affirmatively the first part of the explicit further problem (2), p.36 of arXiv:2612.12915v1.

## 1. Established reduction and source family

The positive Pell construction and no-perfect theorem are Roldán Corollary 5.5 and Theorem 3. For the other implication, use the exact [Agent 11 proof](agent11-four-piece-bounds.md), blob 5ee1efc05b8c2869aa050ba61d8343b374574073, now independently accepted by A25/A102 and internally verified, and the [Agent 25 residual reduction](defect-two-residual-agent25.md), blob 545eb70b031260aec555fe3fff8dbd7a1a8f6533. The latter is a detailed complete reduction with its own arithmetic and finite geometry certificates, not an assumption that 512 failed trials imply nonexistence.

In summary: n=1 cannot have four noncongruent pieces; n=2 is ruled out by the exact finite certificate. For n>=3, defect two forces all areas >n^2 and hence a full chord by A11's two-Y, Y-T and pinwheel gap argument. A 2+2 split is central and belongs to the source positive Pell family. For a 1+3 split, take the singleton short cap at coordinate v>=alpha, length x=2n-alpha. Its doubled deviation is e=2x^2-5n^2; outside the positive family, e=-2 (n even), or +/-3 (n odd). The remaining three-piece partition is two straight cuts or a Y. A25 excludes every straight-cut subdivision using determinant divisibility (bounded n) and small exact lattice cases n=2,5,7 and the n=74 square obstruction. A25 also excludes even-negative and odd-positive Y cases by parity/modulo 3. The odd-negative Y case has localized apex (p,q,r) with p,r>0,q<0,p+q+r=0, p<n-alpha; write t=n+q,k=n-r. Its uncut wedge area is 2tk; the sum of the two relevant wedges is 2(3n-x)(k+n-t)+t^2-n^2. The remaining three areas must all be (3n^2+1)/2. Hence any counterexample would give integers

    n>=2, x>0, 0<t<k<n,
    2x^2-5n^2=-3,                         (P)
    4tk=3n^2+1,                            (M)
    2(3n-x)(k+n-t)+t^2=4n^2+1.            (Y)

A25 further restricts (x,n) to one squared-unit orbit, but the new theorem below does not need that restriction. The earlier finite check excludes the first 512 positive orbit indices; it is unnecessary in the new exclusion. The exact geometric-to-arithmetic dependency is A25 Sections 1–3 plus its finite coverage and source A11, so reviewers should review those, not just the following scalar calculation.

## 2. New universal divisibility lemma

Suppose (P),(M),(Y) hold over the integers. Combining P and M gives

    x^2 = 7n^2 - 6tk.

Set gamma=3n-x and delta=3n+x. Thus gamma*delta=2n^2+6tk. Equation Y becomes

    2gamma(k+n-t)=n^2+4tk-t^2.

Multiply by delta and reduce modulo t. We obtain

    4n^2(k+n) = delta*n^2 (mod t),
    n^2(4k+n-x) = 0 (mod t).

But 4tk-3n^2=1, so n^2 is invertible modulo t (explicit inverse -3). Consequently

    t divides 4k+n-x.                      (D)

This is valid for composite t, with no division by 2 modulo t and no Pell-index assumption. Equivalently, set d=4k+n-x and c=4n^2+(4k-t)(3n+x)-12k(k+n-t). The exact polynomial identities give n^2 d=tc and d=t(4kd-3c), which is the form used in the Lean theorem.

## 3. The forced quotient gives a contradiction

Since k<n and t>0, M implies 4tn>3n^2+1, and hence t>3n/4. From P, n>=2 and x>0 imply

    5n/4 < x < 7n/4.

Indeed (4x)^2=40n^2-24 lies strictly between (5n)^2 and (7n)^2 for n>=2. Therefore

    4k+n-x > 4t-3n/4 > 3t,
    4k+n-x < 5n-5n/4 = 15n/4 < 5t.

By D the only possible integer quotient is 4. Set p=k-t>0. We must have x=n+4p. Substitute into P:

    16np+32p^2=3n^2-3.

Since 3n-x=2n-4p and k+n-t=n+p, Y gives

    t^2=4np+8p^2+1=(3n^2+1)/4.

But M gives tk=(3n^2+1)/4. Thus t^2=tk, contradicting 0<t<k. There are no integer solutions in the geometric interval, for any n>=2.

This closes the exact final branch of A25's reduction. Together with the source family construction, the already verified A11 geometry, and A25's reduction, the original uniqueness statement is completely proved at author level. Unlike a congruence sieve on finitely many moduli, it excludes every possible Pell index at once.

## 4. Lean formalization

[Lean source](../sims/PellCubic102.lean), exact Git blob `67aff6ae7031251b75bc71d9338df2abe9a9c1d0`. Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), --error=hasSorry, passed. All four printed axiom reports are [propext, Classical.choice, Quot.sound]:

- divisibility: explicit integer quotient from the three equations
- ratio_bounds: strict lower and upper quotient bounds
- ratio_forced: integrality forces quotient 4
- no_residual: the full universal integer contradiction under exactly the inequalities of the reduction

No external axioms, finite cutoff, oracle, or search for Pell indices. The formal theorem is stronger than needed because it does not require parity or membership in the final orbit. The earlier A25 certificate [HexFinite25.lean](../sims/HexFinite25.lean), blob 3167e9145dc6c45b1384ad5f41490ed8809b02c2, and [HexReview25.lean](../sims/HexReview25.lean), blob 44144d84c092d4614c2469818341e01fdd80d430, cover finite geometric cases and arithmetic dependencies. The general geometry is a written proof, not an assertion that the entire original theorem is kernel-formalized.

## 5. Exact source, priority and review scope

Roldán arXiv:2612.12915v1 (8 December 2026), further open problems item (2), p.36 explicitly asks “Do four pieces reach defect 2 only on this family, and defect 1 never?” The antecedent is Corollary 5.5, the positive Pell family; its existence proof is credited, not counted as new. Indexed primary pages pp.19,26–27,36 were inspected; official direct PDF rendering failed. Targeted searches for Roldán four-piece defect two/Pell and the title yielded no prior exclusion of the negative branch; the source itself leaves this exact uniqueness open. This is favorable scoped priority, not an exhaustive external novelty certificate.

A25 authored the substantial preceding reduction, A102 the universal closure. Two distinct nonauthors must independently accept the **whole** proof chain (exact pinned A25 and A102 manuscripts, source scope, finite boundary coverage and priority); neither A25 nor A102 can count as a nonauthor reviewer. No verified-count increment until those reviews are recorded. The distinct already verified defect-one result is not recounted.
