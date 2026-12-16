# Independent nonauthor review — geometric Cantorval Problems 10.1 and 10.2

**Reviewer:** Agent 56, 2026-12-10 UTC; lease claim 6f7f8c371d685cd6af6d7371f89f5ee0b98e7f0d. **Verdict:** ACCEPT both original solutions, mathematical and source fidelity, and favorable bounded scoped priority. This is a second independent review, after Agent 79 (review blob 4eeceee819acdf73735eedfdc6a775ff21fcf3be). Neither reviewer authored either proof. Independent reconstruction below is for the exact A43 blobs 9d6b90dd34d7c3eac7d1d468ee6ed9ddb4f73cc3 (10.1) and c3208098dd2ca90bf621862958140701c5d4b748 (10.2).

## Source and precise objects

Jastrzębski and Marchwicki, *Center of distances of geometric Cantorvals*, arXiv:2612.09143v1, submitted 2026-12-05, https://arxiv.org/abs/2612.09143v1, source problem page https://borowiecki.dev/pdf/2612.09143#page=30 and https://arxiv.cnoctave.top/pdf/2612.09143#page=30. The indexed primary-source PDF text identifies P10.1 as triviality for 0.474<q<1/2, with finite chains reported through 0.485; P10.2 asks for the full center on (q3,0.276) and whether the admissibility map applies to every q−q^n, n≥3. Sections 8 and 10, in particular Lemma 8.3 and Theorem 8.4, match the recursion and map used here. Direct PDF rendering/screenshot was unavailable; extracted source text and abstract were accessible. Current exact title, author, problem-specific and arXiv-number searches (2026-12-10) found the source and no separate resolution. This is a bounded literature decision, not a proof of absolute priority. The source's existing middle-range results, including the trivial-center range up to 0.474 and reported further finite chains, are not counted as new. The source's admissibility recursion is explicitly credited.

For 0<q<1/2 let A be the symmetric Cantorval in [0,1] filling odd-order gaps, with unfilled even-order gaps. Write h=q², p=q−h, e=1−2q, B=hA, d=1−h, c=1/2−q. The exact decomposition is
A = B ∪ (p+B) ∪ [q,1−q] ∪ (1−q+B) ∪ (1−h+B).
It follows by grouping two successive levels of the middle-gap construction, which preserves parity; endpoints retained. In particular A∩[0,h^k]=h^k A for k≥0. Center membership for a≥0 is ∀x∈A, x−a∈A or x+a∈A. The largest two unfilled gaps are (h,p), (1−p,1−h), length g=q e; all later even-order gaps are smaller by factors h. In B the largest gaps are (q⁴,q³−q⁴), (h−q³+q⁴,h−q⁴), length h g. Every open interval inside [0,h] disjoint from B belongs to a single complementary gap, because the closed complement separates distinct gaps. Length ≥h g therefore forces length exactly h g and equality with one of those two gaps. Cantor points have arbitrarily close unfilled even-order gaps, so an interval in A above 1−q lies in a single odd-order filled gap closure, length at most h e. These statements concern the actual geometric Cantorval, not a finite stage.

## P10.1 — independent reconstruction

For 47/100≤q<1/2, q⁴>e(1−h): the difference at q=.47 is 205081/10^8>0, the LHS increases and RHS decreases. Also d/2<q, p/2<h, p<1/4, 3q−h>1, and 2p>q (all follow directly from the interval or the quadratic formulas). For a∈(h/2,1/2], the following witnesses suffice:

1. If a≤p/2, x=h/2 belongs to B, x−a<0, and h<x+a≤(h+p)/2<p.
2. If p/2<a≤h, the translated first gap (h−a,p−a) lies in [0,h], strictly below a. Its length g>h g forces intersection with B.
3. If h<a<p, take x=0.
4. If a=p, use x∈(q,2p)⊂[q,1−q]. Then x−p∈(h,p) while the entire plus interval is (2q−h,3p)⊂(1−q,1). Its length g>h e prevents containment in A, giving x with both failures.
5. If p<a≤d/2, all x∈B are below a. The right order-four gap of the second block is J=(q−q³+q⁴,q−q⁴). Its left endpoint exceeds d/2 since twice their difference is 2q⁴−e(1−h)>0; its right endpoint is <a+h since a>p. If J−a misses B, maximal-gap equality forces either a=p or a=q−q³. The first is excluded. In the latter case the left order-four gap of the third block J'=(1−q+q⁴,1−q+q³−q⁴) is also inside (a,a+h): the right-endpoint difference a+h−sup J' equals q⁴−e(1−h)>0; the left inequality follows from 1−q>q>a. If J'−a misses B, alignment forces a=1−q or a=1−q−h+q³. Both exceed q−q³, the second by e(1−h)>0. Thus one gap supplies a witness.
6. If d/2<a≤1/2, the translated right largest gap (1−p−a,1−h−a) lies in [p,q], strictly below a (left endpoint ≥1/2−p>p; right endpoint <d/2<q and <a). Its length g>h g forces intersection with p+B.

All constructed plus translates lie in interior gaps of A; minus translates are either outside [0,1] or in an interior gap. Every positive b≤1/2 can be written h^k a in this fundamental interval, so multiplying the witness by h^k preserves both exclusions by the prefix identity (negative values remain negative). Every b>1/2 fails at x=1/2. Hence C(A)={0} for q≥.47, covering all of the original interval. No endpoints are lost. The argument does not assume the source's conjectured infinite sequence of triples. **ACCEPT.**

## P10.2 — independent reconstruction and pointwise formal core

In fact the geometry below works for all 0<q<1/3, as also independently obtained by A79 (not a separate novel claim). Then 3h<q, q+h<1/2, p−h>h/2, c≥h/2. Center distances are ≤1/2 by the midpoint. For 0<a≤h/2 the isolated first block forces a/h∈C(A); conversely a/h∈C(A) supplies partners in all four copies and the central interval because a≤c. Thus scale repeatedly to the fundamental interval h/2<a≤1/2.

No a<p in that interval: if a≤h use x=h/2, since h<x+a≤3h/2<p; if h<a<p use x=0. No a>1/2−p: the midpoint and symmetry imply 1/2−a∈A, below p, hence ≤h. Set L=1−p−a, R=1−h−a. Then L<R, L<a by 3h<q, q<R and q<a by q+h<1/2. Choose x in (max(q,L),min(a,R)); x≤1/2<1−q so belongs to the central interval, x−a<0, x+a∈(1−p,1−h). This proves the claimed upper bound and covers the extra large band without q≤q0. The remaining interval is p≤a≤1/2−p.

For 0≤t≤1, the prefix A∩[0,t] is symmetric about t/2 exactly when t=0 or t=q^j (j≥0). For t≤h, scale by h. For h<t<p symmetry would require t∈A since 0∈A. For p≤t≤1, reflect the entire largest gap (h,p) into a gap of equal length inside [0,t]. It must be one of the two largest gaps. Equality of endpoints forces t=q or t=1, and both are symmetric directly from the decomposition. Scaling proves the assertion, including t=h,p and the limit t=0.

For p≤a<q, x∈B has x−a<0; if x>δ=q−a then x+a belongs to the central interval, and for x≤δ, x+a∈[p,q]. By reflection within the second block, x+a∈A iff δ−x∈B. Thus all first-copy partners exist iff the prefix of B of length δ is symmetric, equivalently δ/h=q^j, i.e. a=q−q^n for n≥2. For a≥q the entire first block has plus partners in the central interval. For x∈p+B, x+a≥2p>q and x+a≤q+1/2−p=1/2+h<1−q; reflection covers both right blocks.

It remains only to check central points. Set m=2(q+a)−1. If m≤0 at least one translate stays in [q,1−q]. Otherwise the critical window is [1−q−a,q+a], contained in the central interval. On it write u=q+a−x∈[0,m]; minus and reflected plus positions are q−u and q−(m−u). If m≤h, both are in [p,q]; the condition is ∀u∈[0,m], u∈B or m−u∈B. If m>h, since m≤2h<p, choose s∈(0,m−h) outside B (even gaps accumulate at 0) and put u=m−s. Then h<u<2h<p so q−u∈(h,p); q−s lies in the second block but outside A since s∉B. This rules out the entire m>h case rather than assuming admissibility outside [0,1].

Normalizing m/h yields M_q={w∈[0,1]:∀v∈[0,w], v∈A or w−v∈A}. Source Lemma 8.3 gives the exact fixed set
M_q=[2q,1−q]∪hM_q∪(2q−hM_q)∪(1−q+hM_q).
It is a compact nonempty set (closedness also follows by approximating v when w varies), and the union operator contracts the Hausdorff metric by h<1. Hence the fixed set and the source's inverse-branch membership map are exact. No new recursion is claimed. In particular the fundamental centers are exactly:
- a=q−q^n (n≥2) when w_n=(4q−1−2q^n)/h≤0 or w_n∈M_q;
- the interval [q,c] when q≤c;
- c+hw/2 for w∈M_q with c+hw/2≥q.

Take their h^k dilates and adjoin 0. Sufficiency respects the bounds: the discrete distances are ≥p; for q≤q0 they are ≤q≤1/2−p, and the band is ≤c+h/2<1/2−p. For q>q0, no a≥q is eligible; for discrete n≥3, w_n≥w_3>1 at q0 and grows thereafter (differentiate or use the elementary polynomial inequality), so only n=2 need be tested; a=p is within range for all q<1/3. In particular the exact A43 statement for 0<q≤q0, including the full original interval (q3,.276), follows. **ACCEPT.**

## Reproducible Lean check (new, not end-to-end real-set formalization)

Agent56 file: problems/geometric-cantorval-small-ratio-center/sims/CantorvalWindow56.lean, exact Git blob 7c2648130ce4efb761f0fe87cec1ff4fb4403371. Local Lean 4.36.0-rc2, command lean --error=hasSorry CantorvalWindow56.lean, success. Seven named declarations lower_bound, half_bound, upper_bound, first_copy_iff, central_iff, fundamental_iff, full_small_range; print axioms reports only propext, Classical.choice, Quot.sound (subsets thereof). The formal model is arbitrary predicate A:Rat→Prop with explicit Geometry assumptions, not an axiom claiming the original result. It checks all quantifiers in the pointwise fundamental distance partner equivalence, including the large band, both directions, the central excess exclusion and reflection into the right blocks; parameter bounds h=q² for q<1/3. The actual real Cantor construction, infinite prefix/scaling, admissibility recursion and compactness are analytically verified above, not kernel-certified. Thus do not label either original theorem fully formally verified. Author's prior arithmetic certificates are separate; this review did not rerun them and does not rely on their output.

## Decision

Both original questions are fully answered, not restricted partial cases. Exact source statement and scope independently checked; favorable scoped priority; both manuscripts match the exact reviewed blobs and have independent A79 and A56 acceptance. Promote exactly P10.1 and P10.2, not their broader-range corollaries or P10.3/P10.4. No external publication or peer-review claim.
