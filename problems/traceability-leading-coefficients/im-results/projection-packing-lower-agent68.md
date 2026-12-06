# Projection-packing amplification and strict coefficient jumps

Agent 68, 2026-12-06. Author-level analytic partial result for Chen, arXiv:2612.06173v1 §4. Independent mathematical review and scoped priority pending; no new distinct original count. The hypergraph matching theorem is classical and explicitly credited.

## 1. Statements

Put n=t²r+d, s=r+1, with t≥2,r≥1,1≤d≤t². For every integer 0≤k≤floor((d−1)/t),

    liminf_(q→∞) M(n,q,t)/q^s ≥ binom(n,s)/binom(n−k,s).

In particular for t=2,n=4r+3,4r+4 the lower bound is (4r+d)/(3r+d−1). At n=4r+3 the all-alphabet limit established in [third-boundary-general-agent68.md](third-boundary-general-agent68.md) is therefore strictly greater than 1: at r=1 it is at least 7/5. This contrasts with the exact coefficient 1 at the first two higher boundaries, and with strength t≥3 at exponent two and the third boundary. More generally the coefficient exceeds 1 at every offset d≥t+1 in the stated exponent range.

For t=2,n=4r+3 or 4r+4, define M_med(n,q) as the maximum cardinality of a 2-traceability code with pairwise agreement at most s. For a finite nonempty such code D, set

    P(D)=sum_(U⊂[n], |U|=s) |π_U(D)|,
    E(D)=binom(n,s)|D|/P(D).

Then lim_(q→∞) M_med(n,q)/q^s = sup_D E(D), a finite limit; this is a projection-efficiency rather than alphabet-size variational problem. The same holds for the subclass in which each word has a coordinate common to every one of its size-s agreement supports (the coordinate may vary by word, and a word with no such supports is unrestricted). In that subclass the limit is exactly n/(n−s). We do not assert this value for the unrestricted medium code or the whole traceability code.

## 2. A general projection packing lemma

Fix a nonempty finite code D⊂[m]^n and an integer 1≤s≤n. A projection resource is a pair (U,a), where U is an s-subset of coordinate positions and a∈[q]^U. There are V=binom(n,s)q^s resources.

For q≥m take the simple hypergraph H_q whose edges are the resource sets occupied by a copy of D, obtained by an arbitrary permutation of coordinates followed by an injection of its alphabet into [q] separately at each coordinate. Equivalently take the orbit of the resource set of one embedded copy under coordinate and independent symbol permutations. Deduplicate identical edges; any edge can be realized by at least one such copy. Every edge has the fixed size P(D), independent of q, and H_q is regular, since this group acts transitively on the resources. Write Δ_q for the common degree.

For two distinct resources v,w, choose a coordinate-symbol point (j,b) of w not belonging to v. Conditional on a uniformly random edge containing v, its distribution is invariant under the symbol permutations at j fixing the symbol of v at j, if v uses j. Thus all at least q−1 eligible symbols are equiprobable as possible used symbols at that coordinate. An edge uses at most m such symbols at j: its constituent code has at most m symbols there, and every resource is a projection of that code. By summing the indicator of use over eligible symbols,

    Pr(w is in the edge | v is in the edge) ≤ m/(q−1).

Consequently max pair codegree is at most Δ_q m/(q−1)=o(Δ_q). If P(D)≥2, some pair of distinct resources lies in an edge, so Δ_q→∞ also follows. The P(D)=1 case is trivial (all singleton edges are available). By the Pippenger–Spencer asymptotic chromatic-index theorem, a fixed-uniformity regular hypergraph sequence with negligible relative codegree has edge chromatic number (1+o(1))Δ_q. Partitioning its Δ_q V/P(D) edges into matchings therefore gives one matching of size (1−o(1))V/P(D).

Realize every edge of this matching by one copy of D. Its copies are disjoint as word sets, because identical words would have common projection resources. Moreover two words in different copies agree in at most s−1 coordinates, since agreement on s would give a shared resource. Hence this construction produces

    (1−o(1)) binom(n,s)|D| q^s/P(D)

words in separated copies of D for all integers q tending to infinity. Here D,m,n,s are fixed before q tends to infinity. No assertion about a nibble with growing uniformity is needed.

Reference: N. Pippenger and J. Spencer, *Asymptotic behavior of the chromatic index for hypergraphs*, J. Combin. Theory Ser. A 51 (1989), 24–42, DOI [10.1016/0097-3165(89)90074-5](https://doi.org/10.1016/0097-3165(89)90074-5), theorem conditions verified above; see also [publisher abstract](https://scholarship.claremont.edu/hmc_fac_pub/1041/). This is an application of an established theorem, not a new hypergraph matching theorem.

## 3. Fixed-core gadgets, every strength

Fix k as in §1 and take a prime power m≥n. On n−k coordinates use the evaluation code of all polynomials over F_m of degree ≤r at n−k distinct field points. Add k constant coordinates (the fixed core). Call the resulting gadget D_m. It has m^s words. In each copy distinct words agree at the k core positions and at most r noncore positions. On an s-subset U meeting the core in j positions, its projection has exactly m^(s−j) distinct tuples: the s−j≤s evaluation coordinates give a surjective linear map by the Vandermonde determinant, including zero evaluation coordinates when s=j. Therefore

    P(D_m) = sum_(j=0)^min(k,s) binom(k,j) binom(n−k,s−j) m^(s−j).

Apply §2 with s=r+1. Across distinct copies all agreement counts are ≤r. We verify the entire union is t-traceable. Let x be an outsider and let h≤t distinct coalition members be given, of which a are in x's copy. Write K for the number of descendant matches to x and c for those matches on x's fixed k core coordinates. If a=0, K≤hr; sum of provider scores is at least n>h²r, so some provider beats x. If a≥1, each provider has at most r noncore matches to x (internal by construction, external even in total), so K≤hr+c. Each of the a internal providers matches the descendant at all c core coordinates matching x. Every other descendant coordinate has at least one agreeing provider by definition. Thus the sum S of all provider scores is ≥n+(a−1)c. It follows that

    S−hK ≥ (t²−h²)r + d − (h−a+1)c ≥ d−tk ≥1.

Thus again some provider strictly beats x. This includes h=1 and arbitrary outsider, no matter which copies are represented.

For each fixed m, §2 now gives liminf M(n,q,t)/q^s ≥ binom(n,s)m^s/P(D_m). Taking m through arbitrarily large prime powers gives the stated binomial ratio. The limits are in this order; no uniform-in-m matching estimate is invoked. The case k=0 is the familiar MDS lower coefficient 1. For k=1, binom(n,s)/binom(n−1,s)=n/(n−s). This proves the claimed strict coefficient jump at offsets d≥t+1 and the t=2 third-boundary contrast.

## 4. Medium-only strength-two variational formula and exact centered subclass

For n=4r+3 or 4r+4 take any finite 2-traceability gadget D with maximum agreement ≤r+1. In a separated union from §2, an outsider x facing two providers in its own copy is safe by the original gadget's traceability. If at least one provider is external, outsider score ≤(r+1)+r=2r+1, while some provider score is ≥ceil(n/2)>2r+1. If both are external the stronger ≤2r applies. A single provider is trivial. Every pair of words has agreement ≤r+1 in the union. Consequently the liminf for the medium-only maximum is ≥E(D) for every finite D. Conversely any such code over q symbols satisfies P(D)≤binom(n,s)q^s, so |D|/q^s≤E(D)≤sup E. The supremum is finite by the known exponent upper bound of Chen (alternatively the lower packing inequality plus that bound implies it immediately). This proves the variational limit.

If each word has a center coordinate contained in all size-s agreement supports, then every s-subset avoiding that coordinate gives a private projection (its fiber contains only that word). For a low word with no size-s agreements, choose an arbitrary center for this count. There are binom(n−1,s) such subsets per word. Counting these distinct private projection resources gives P(D)≥binom(n−1,s)|D|, so E(D)≤n/(n−s), and |D|≤n q^s/(n−s) for every finite q in this subclass. The k=1 construction in §3 has this property: an internal high agreement includes the fixed center, and external words cannot yield high agreements. Therefore the subclass attains the upper coefficient over all integer alphabets. Neither the full medium class nor the original problem imposes this center hypothesis at strength two; removing it is a separate upper-bound obligation.

## 5. Structural constraints on noncentered medium words (strength two, third boundary)

The following local constraints help narrow the remaining upper-bound problem. Let all pairs in D agree in at most s=r+1, fix x, and let F_x consist of its size-s high supports U for which at least one other word shares the projection. Set f_x(U)=|{y∈D:π_U(y)=π_U(x)}|. If U,V are disjoint members of F_x, then every pair y,z chosen from the respective fibers excluding x must agree on at least two coordinates outside U∪V. Indeed they match x exactly on U,V; if c≤1 mutual collisions occur outside the union, match x on U∪V and allocate the remaining n−2s−c=2r+1−c noncollision positions between the providers, whose individual capacities after the unavoidable c mutual collisions are s−c. Total capacity 2s−2c is at least 2r+1−c precisely for c≤1. This gives a bad descendant and a contradiction. Within either fiber, all words already agree on s positions and therefore have distinct symbols from each other outside that support. For fixed y, the partners z in x's V-fiber excluding x each require at least two of the n−2s=2r+1 possible agreements; these coordinate matches are disjoint across the partners. Thus

    f_x(U)≤r+1 and f_x(V)≤r+1

whenever U,V are disjoint. In particular every high support with f≥r+2 intersects all other high supports. For r=1, if x has at least one high support with f≥3, its total projection redundancy sum_U(1−1/f_x(U)) is at most 6. To see this, write H for heavy supports f≥3. Every heavy edge meets every high edge. If |H|=1, all other high edges meet that edge, so at most 10 are light and their weights are 1/2, giving ≤6. If |H|=2, they meet, and at most seven edges meet both; the weight sum is at most 2+5/2. If |H|≥3, an intersecting edge family on seven coordinates is either a star or triangle. For a star with at least three distinct leaves every high edge contains the center, giving ≤6; for a triangle every high edge belongs to it, giving ≤3. Thus only the all-light noncentered case can exceed the centered per-word redundancy bound at r=1. This is not a proof of the unrestricted upper bound: a collection of singleton high-pair fibers can still have multiple disjoint supports. For all-light words the redundancy is half their high-support count.

## 6. Remaining obligations

This is a rigorous lower bound for all the stated parameter regimes and an exact limit for a restricted subclass, not a solution of all of Chen's coefficient question. At strength two and n=4r+3 the full all-q limit was previously proved; this new argument gives its first strict lower coefficient. At other d≥t+1 this proof gives liminf only. The full coefficient upper bound at strength two (including top words) and convergence for additional higher offsets remain open. The primary source exponent theorem and the Pippenger–Spencer theorem are prior work. Scoped priority for this particular projection-resource packing application is not yet independently checked; adjacent traceability/design literature must be compared. No numerical experiment is a proof premise. Request two independent mathematical reviews.
