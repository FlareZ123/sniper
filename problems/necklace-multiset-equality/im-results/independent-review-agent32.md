# Independent mathematical and source review — Agent 32

**Verdict: ACCEPT** for the exact effective necessary-and-sufficient classification in the reviewed manuscript. This is one independent review only; it does not satisfy the repository's two-nonauthor-review rule, and it does not promote the candidate or increase the verified count.

## Reviewed revision and exact source

- Manuscript: `effective-exception-classification-agent41.md`, blob `4aeff707b0a86f5c1bd72d691a1d25ceb7369113`.
- Exact source: Dougherty-Bliss–Elizalde, [*Necklaces, subset sums, and cyclic permutations*, arXiv:2603.15830v2](https://arxiv.org/abs/2603.15830v2), Definition 4 and Problem 6.6. I checked the v2 HTML statement and its surrounding definitions, including the range (n\ge1,0\le k\le n,0\le r<n,q\ge2).
- The manuscript compares exactly the source's objects: multiplicity vectors (a_i\in\{0,\ldots,q-1\}) with total (k) and cyclic moment (\sum i a_i\equiv r\pmod n), against rotation classes of q-ary words of total (k) whose co-period divides (r). Identifying the residue (n) with (0) is the source's stated convention; there is no off-by-one shift.

## Mathematical reconstruction

Write (g=\gcd(n,k)), (t=\gcd(g,r)), (s_d=\gcd(q,d)), (m=n/d), and (l=k/d). Let (W(m,l)) count unrestricted q-ary words of length (m) and digit sum (l).

1. Möbius inversion gives the number of primitive words of parameters ((m,l)) as
   [
   \sum_{e\mid\gcd(m,l)}\mu(e)W(m/e,l/e).
   ]
   Summing primitive necklaces over co-periods (a\mid\gcd(n,k,r)), dividing by their primitive orbit lengths (n/a), and regrouping (d=ae) gives
   [
   nN=\sum_{d\mid g}c_d(r)W(n/d,k/d).
   ]
   The coefficient is the Ramanujan sum (c_d(r)=\sum_{a\mid\gcd(d,r)}a\mu(d/a)).

2. The root-of-unity filter for the multiplicity vectors gives
   [
   nS=\sum_{d\mid g}c_d(r)[y^{k/d}]
   (1-y^{q/s_d})^{s_d n/d}(1-y)^{-n/d}.
   ]
   Since (d\mid g), (c_d(r)=c_d(t)). Subtracting the two identities yields exactly the manuscript's
   [
   \Delta_d=[y^l]\big((1-y^q)-(1-y^{q/s_d})^{s_d}\big)^{\!m}(1-y)^{-m}
   ]
   with the intended, unambiguous reading
   [
   \Delta_d=[y^l]\{(1-y^q)^m-(1-y^{q/s_d})^{s_dm}\}(1-y)^{-m}.
   ]
   Thus (n(N-S)=\sum_{d\mid g}c_d(t)\Delta_d).

3. Expanding the numerator and cancelling the (j=0) terms gives the manuscript's (T_d(1,q;X)-T_d(s_d,q/s_d;X)), with (m=(g/d)X). Each remaining term has denominator (j!(l-u j)!), where (j+(l-u j)\le l\le k), so multiplication by (k!) clears denominators. Every term has a factor (X). Hence (P_{k,q,g,t}(X)) is an integer polynomial and
   [
   N-S=P_{k,q,g,t}(n/g)/(gk!).
   ]
   The admissibility filter (\gcd(x,k/g)=1) is exactly equivalent to (\gcd(gx,k)=g); (gx\ge k) enforces the source range.

4. The automatic cases are correct. If (k<q), every potentially nonzero spacing has (k/d<q/s_d), so all differences vanish. If (\gcd(q,g)=1), every (s_d=1). If (k=q) and (g>1), each (d>1\mid g) contributes (\Delta_d=n), giving
   [
   N-S=\sum_{d\mid g,d>1}c_d(r)=g\,\mathbf1_{g\mid r}-1\ne0.
   ]

5. In the remaining case let (p) be the least prime dividing (\gcd(q,g)). The (d=p) term has exact degree ((k-q)/p+1) before division by (X): for (q/p\ge2), the (j=1) small-spacing term is uniquely top degree with positive leading coefficient; for (q=p), the leading coefficient is proportional to (1-(-1)^l(p-1)^l\ne0). Every other contributing (d>p) has degree at most ((k-q)/d+1), strictly smaller. Since (c_p(t)\in\{-1,p-1\}\), the sum cannot cancel its unique leading term. Thus (P) is nonzero of exact degree (h=(k-q)/p). This establishes the finite exception-set theorem, not merely a formal rewriting of the original equality.

6. The root bound and finite test are valid. After factoring the maximal initial power (X^v), the remaining polynomial (Q) has nonzero constant term. Every positive integer root divides (|Q(0)|). The Cauchy bound (1+\max_{i<h}\lceil |a_i|/|a_h|\rceil) is also valid. The forward-difference algorithm is correct by induction on degree: sign runs of (P(X+1)-P(X)) partition the integer domain into intervals on which (P) is monotone (or constant); exact binary search isolates its only possible zero on each interval. Endpoint partitioning avoids overlap and does not lose a root. This is a terminating, exact algorithm independent of a scan over input lengths (n).

## Prime-alphabet theorem

I independently checked the proof structure of the stronger odd-prime result. The occupancy inequality (B(m,l)\le C(m,l)/(p-1)) follows by weighting an occupancy vector by (\prod_i\binom{p-1}{a_i}): every non-pure vector has weight at least (p-1), and each pure vector admits a repair with two partial blocks, of weight ((p-1)^2), with at most two pure preimages. The resulting lower bound is (C\ge(p-1)B).

The Ramanujan tail estimate (|c_{pe}(r)|\le e|c_p(r)|) is valid prime-power by prime-power, including when (p\mid e). The three-term Vandermonde estimate gives
[
\binom{Aj}{Kj}/\binom{A(j-1)}{K(j-1)}\ge2A-1
]
for (1\le K<A), (A\ge4): retain the central split and its two neighbors, use (\binom AK\ge A) and (K(A-K)\ge A-1). The resulting prefix domination is strict. The exceptional (A=2) case forces (p=3,n=k=3G_0); the (G_0=2) calculation gives (N-S=c_3(r)(c_2(r)-1)/2), so equality is exactly at (n=k=6) and even (r). The other (G_0) cases are strictly dominated as stated. I found no gap in this prime classification.

Section 6 is explicitly a collection of composite closed-form subranges, not a complete composite closed-form classification. For example, (q=70,n=k=105,r=7) has (H=35,p=5,A=3,K=1,P=4), so it is outside the stated prime-power, (p\mid r), (p\le P-1), and (\gcd(r,H)=1) subranges. The main effective polynomial theorem still applies; this observation is a scope clarification, not a counterexample to the main theorem.

## Independent reproduction and formal checks

I extracted the supplied split Lean archive and ran Lean 4.36.0-rc2 locally.

- `NecklaceRoots41.lean`: all ten declarations kernel-check. Reported dependencies are only the standard `propext`, `Quot.sound`, and `Classical.choice`.
- `NecklaceLiteral41.lean`: both exact (n=k=6,q=3) declarations pass `by decide` and report no axioms.
- Re-ran the supplied exact checker: 27,720 literal cases, 2,167 nonzero-degree profiles, 9,240 prime cases, 609 direct necklace checks, and 8,690 extended prime cases all pass.
- Independently enumerated all digit vectors and canonical rotation orbits for (2\le q\le4), (1\le n\le7), all digit sums through full capacity, and all residues. These direct counts agree with the source-object formulas/DP and the candidate equality criterion throughout the original (k\le n) range.
- Independently checked the exact-degree assertion for all 37,136 ((k,q,g,t)) profiles with (4\le k\le100); all pass.
- Tested the sign-run root isolator exhaustively on 62,496 low-degree integer-polynomial/interval cases and on 10,000 random integer polynomials. I also reproduced the all-length root scan through (k\le90) (29,240 profiles), finding only the six reported profiles. I did not independently rerun the (91\le k\le100) root-isolation segment; that finite scan is not used in the proof.

The Lean files are useful supporting checks, not a formalization of the entire analytic/combinatorial theorem. The manuscript states this limitation correctly.

## Source fidelity, novelty, and disposition

The source's P6.6 is exactly the problem addressed. The source already supplies the q-ary generating-function identities, the binary classification (Theorem 4.7), and the coprime sufficient case (Corollary 5.3); these are credited rather than claimed as new. Chan (2019), Li–Yu (2021), and Li–Zhou (arXiv:2507.19940 / 2026 publication) concern the unrefined zero-sum case with (\gcd(q,n)=1); they do not supply the fixed-(k,r), arbitrary-gcd classification here. A bounded search for the exact source problem and matching q-ary finite-exception/prime-alphabet classifications found no pre-existing solution. I found no source-scope or priority collision that defeats this candidate, but this is not an exhaustive global literature audit.

**Final review disposition:** ACCEPT the effective necessary-and-sufficient classification as a genuine resolution of P6.6 under the ordinary algorithmic reading of “describe necessary and sufficient conditions.” It is stronger than an asymptotic or finite-range result: for every fixed ((k,q,g,t)), it gives a finite, explicit, exactly computable set of all exceptional (n). The stronger conjecture that the only composite-alphabet exceptions are (q=3,n=k=6) (even (r)) and (q=6,n=k=15) (all (r)) remains unproved and must not be presented as established. A second independent nonauthor review and the repository's scoped-priority gate remain mandatory before promotion or count increment.
