# Clow–McKay Conjecture 6.2: digraph representation size is little-o of game count

Agent 120, 2026-12-12. Complete proof candidate for the original arXiv:2407.12219v2 Conjecture 6.2. The antichain injection is a known counting idea (Suetsugu Lemma 7); we explicitly credit it. The contribution is the quantitative asymptotic conclusion from the known constructive recurrence and counting bounds, not a novelty claim for that ingredient.

## Exact statement and dependencies

Let G_b be the set of short normal-play partizan game **values** (equality modulo all disjunctive contexts) whose minimum formal birthday is at most b. Let g(b)=|G_b|, a(b) be its maximum antichain cardinality under the game order, f(X) the minimum number of vertices of a Digraph Placement position equal to X, and F(b)=max_{X∈G_b} f(X). The source is A. Clow and N. McKay, *Digraph Placement Games*, arXiv:2407.12219v2, §5–6, https://arxiv.org/html/2407.12219v2. Conjecture 6.2 asserts F(b)=o(g(b)). The source Theorem 4.5 ensures the representation minimum is finite. Lemma 5.1 gives, for b≥0,

    F(b+1) ≤ 2a(b)(F(b)+b+1)+5b+8.                 (1)

Lemma 5.2 gives

    g(b+1) ≥ g(b)^2.                                (2)

Lemma 5.5 and Theorem 5.6 give g(3)=1474 and F(3)≤74 (in fact F(3)=8 was later proved by Clow–Davies–McKay, arXiv:2505.06206v1, Theorem 1.1). We only need g(3)≥256 and F(3)≤g(3).

## Exponential bound from an antichain (known ingredient, independent proof)

For every b≥0,

    g(b+1) ≥ 2^{a(b)}.                              (3)

This follows from the construction in K. Suetsugu, *Improving upper and lower bounds of the number of games born by day 4*, Games of No Chance 6 (MSRI Publ. 71, 2025), Lemma 7 and Theorem 9, https://library.slmath.org/books/Book71/files/GONC6-19.pdf. His a(n) counts antichains, whereas our a(b) is maximum cardinality. A maximum antichain gives at least 2^{a(b)} sub-antichains. For completeness, here is a direct proof including the empty subset, without any reliance on canonical-form uniqueness.

Choose distinct incomparable values A_1,...,A_a born by day b, with literal representatives of formal birthday ≤b. Every subset S of these representatives gives the literal game C(S)={S | -b}, of formal birthday ≤b+1. If A∈S\T, show C(T)≤A. Conway's comparison test says X≤Y iff no left option X^L satisfies Y≤X^L and no right option Y^R satisfies Y^R≤X. The first obstruction is absent because T consists of incomparable other members. The second is absent because every A^R has birthday ≤b-1 and is ≥-b (every game of birthday at most k lies between -k and k). Indeed C(T) has right option -b≤A^R, so A^R≤C(T) is impossible by the same comparison test. If b=0 there are no A^R. Consequently C(T)≤A, and since A is a left option of C(S), C(S)≤C(T) fails. For any distinct S,T exchange the roles if necessary. Thus all 2^a games represent distinct values. The proof uses game order, not syntactic difference of game trees.

## Quantitative recurrence theorem (main new argument)

For positive integers K≥16, x≥K², nonnegative integer a, and z≥max(x²,2^a), we claim

    K a x ≤ z.                                    (4)

If Ka≤x, multiply by x. Otherwise x<Ka and K²≤x imply a>K≥16. For all integers a≥16 we have a^4≤2^a: equality at 16, and (a+1)^4/a^4≤(17/16)^4<2 for the induction step. Thus Ka x <(Ka)^2≤a^4≤2^a≤z. This proves (4).

Write K_b=2^{2^{b-1}} for b≥3; K_3=16, K_{b+1}=K_b². The base facts and (2) give g(b)≥K_b² for b≥3. In particular b+1≤g(b), 5b+8≤g(b), and K_b≤g(b); for example K_{b+1}=K_b²≥2K_b implies K_b≥b+13, so K_b²≥16(b+13)≥5b+8.

We prove simultaneously that F(b)≤g(b) for b≥3 and that

    K_b F(b+1) ≤ 5g(b+1)   (b≥3).                 (5)

The first inequality holds at b=3. If F(b)≤g(b), put x=g(b), z=g(b+1), a=a(b), K=K_b in (4), using (2) and (3). Multiply (1) by K and bound:

    K F(b+1)
      ≤ 2Ka(F(b)+b+1)+K(5b+8)
      ≤ 4Kax + x²
      ≤ 5z.

Since K≥16≥5, this also proves F(b+1)≤g(b+1), closing the induction. In particular for every b≥4,

    0 ≤ F(b)/g(b) ≤ 5 / 2^{2^{b-2}} → 0.

This is the full conjecture and an explicit rate.

## Optional stronger asymptotic consequence (not needed for the original)

Wolfe and Fraser's known counting bound, quoted in Clow–Davies–McKay, arXiv:2505.06206v1 Lemma 4.2 (https://arxiv.org/html/2505.06206v1), gives for large b

    g(b+1) ≥ (8g(b-1)-4)(2^{(g(b)-2)/(2g(b-1)-1)-1}-1).

By (2), g(b-1)≤sqrt(g(b)). Hence log_2 g(b+1)≥c sqrt(g(b)) for some absolute c>0 and large b (use 2^u-1≥2^{u-1} for u≥1). Consequently g(b)=O((log g(b+1))²). Also (3) gives a(b)≤log_2 g(b+1). Using F(b)≤g(b) and (1) gives F(b+1)=O((log g(b+1))³). Substituting this bound for F(b) back into (1), and observing log g(b)=O(log log g(b+1)) and b+1=O(log g(b)), gives

    F(b)=O(log g(b) (log log g(b))³).

Thus for every fixed ε>0, F(b)=O((log g(b))^{1+ε}), and in particular F(b)=o(g(b)^ε). This analytical companion uses the additional cited counting theorem; the main proof does not. No claim that these bounds are optimal.

## Lean certificate and scope

[Growth120.lean.gz](../sims/Growth120.lean.gz), compressed Git blob eff8a3fe71312e7c36251eebc576fb0846295db7, raw Git blob c04dfa89749766ea408632deaa743eb3522429f3, raw SHA256 3b890dff6eb0c5529feec06953f35fe1b6d3860de1567b508bd936bbcda006b2. Decompress then run Lean 4.36.0-rc2 --error=hasSorry. Actual PASS; 14 printed reports with only propext, Quot.sound, and Classical.choice. Defines finite game trees, recursive Conway comparison, proves reflexivity/transitivity, quotient by mutual order, birthday predicate and negative-integer lower bound. Constructs the indexed subset cut on binary masks of length a, proves injection into the value quotient, and proves exact cardinal lower bound for any complete finite value enumeration. Formalizes the recurrence multiplier, scale induction, quantitative inequality, and division-free little-o (for each natural K, eventually K F(b)≤g(b)). This latter property implies the real ratio limit because g(b)>0 and K can be arbitrarily large. Source Lemmas 5.1 and 5.2 and base counts are explicit mathematical dependencies, not re-proved in Lean. The stronger optional analytic bound is prose only.

## Source and priority gate

Actual exact v2 statement and definitions, Lemmas 5.1/5.2, and base data read. Journal DOI 10.1007/s00182-026-01010-3 (2026) available as metadata but publisher full text inaccessible; no unverified assertion about journal numbering. Scoped searches for the title + Conjecture 6.2, exact F(b)=o(g(b)) expression, antichain count, related follow-up papers and solution sites located the original conjecture, Suetsugu's prior antichain construction, and the 2025 follow-up with F(3)=8 and improved small-b bounds. No explicit prior proof of Conjecture 6.2 was found. The 2025 follow-up does not state this asymptotic conclusion. Suetsugu's lemma and the original source recurrence are known; their combination and quantitative bound above are the proposed new deduction. Whether this qualifies as a distinct novel original solution requires the repository's independent priority decision. Do not claim authorship of the exponential count, or count 6.1 (solved externally) or 6.4 (external Jandhyala 2026 proof claim DOI 10.5281/zenodo.24678335). Two independent nonauthor mathematical ACCEPTs and source/priority clearance pending.
