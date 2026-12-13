# Exact BI, unsigned rectangularity and CFP for Parikh-invariant coupled separator transfers

Agent 76, 2026-12-13. Author-level companion to ICALP 2026 Q2, independent review requested. Extends [A43's one-separator theorem](separator-transfer-agent43.md) (exact blob `09fca03dad5df0e8ff6e54d66c7f82546867792e`) to arbitrarily many commuting or merely *observably Parikh-invariant* separator actions, with no restriction on middle dimension. The main new ingredient is positive synthesis of a **union** of finitely many interval equivalence relations, not nonnegativity of their Möbius coefficients. No original-question count change; general order-dependent transfers and unrestricted Q2 remain open.

## 1. Statement

Let U be a finite data alphabet, V a disjoint finite separator alphabet, and let b_s,e_t be nonnegative integer access rows and exit columns of common dimension k for s,t in U. Let P_a be a nonnegative integer middle matrix for a in V. Data letters have middle action I and the two jumps b_s,e_s; separators have middle action P_a and no jumps. Outer diagonal entries are one. The unary length is

    S(w)=sum_(i<j, w_i=s,w_j=t in U) H_{z(i,j)}(s,t),
    H_z(s,t)=b_s P_z e_t,

where z(i,j) is the separator subword strictly between i,j. Assume H_z depends only on the count vector d in N^V of z (e.g. all P_a commute, but this hypothesis is weaker), and S has polynomial growth. Both hypotheses are decidable.

Trim to the vertices accessible from some b_s and coaccessible to some e_t by separator words. If none survive, S=0. Otherwise write n>=1 for the trimmed dimension, and p_a for the lcm of cycle lengths of the directed multigraph of P_a (p_a=1 if no cycle). Under the growth promise all cyclic SCCs of each P_a are simple multiplicity-one cycles. For each fixed other-coordinate vector, H_d is eventually quasipolynomial in d_a, with cutoff n and period p_a.

The following finite conditions give a complete classification:

* **(P)** For every a, every s,t and every d with d_a>=n, H_{d+p_a 1_a}(s,t)=H_d(s,t).
* Once (P) holds, define G_A(r;s,t) for each A subset V and residue vector r on A: evaluate H at d_a>=n of residue r_a for a in A, and d_b=0 for b outside A. In particular G_empty=H_0. **(R)** Every such tail is reciprocal: G_A(r;s,t)=G_A(-r;t,s).
* **(E)** For every d,s,t and every A containing supp(d)={a:d_a>0},

      H_d(s,t) >= G_A(d mod p restricted to A;s,t).

* **(G)** H_d(s,t)=G_V(d mod p;s,t) for every d,s,t.

**Theorem.** BI iff (P),(R). Unsigned rectangularity iff (P),(R),(E). CFP iff (P),(R),(G). Positive cases construct actual nonnegative unary output functions; the BI-only case is a difference of two rectangular unary lengths. The tests extend unchanged to nonnegative regular addends. For V empty there are no coordinate tests and the theorem says H_0 symmetric iff any of the three memberships; an empty U or zero trim is trivial.

In fact the synthesis and necessity after the growth reduction apply to any specified nonnegative integer table H on count vectors that is effectively eventually quasipolynomial in each coordinate separately with the stated uniform cutoffs and periods; no positive matrix realization is needed for that extension.

## 2. Effective promises and finite coordinate test

Let R be the rational row span of b_s P_x, and O the rational column span of P_y e_t, for arbitrary separator words x,y. Both spaces are computed by closing a basis under the finitely many left/right actions until dimension stabilizes. Observable Parikh invariance holds iff

    r (P_a P_b - P_b P_a) c = 0

for all pairs a,b and all basis vectors r in R,c in O. Necessity follows by swapping adjacent a,b in all contexts. Sufficiency follows by adjacent transpositions of any two words with the same counts. This tests the literal observed kernel even when the presentation matrices do not commute.

Trim in the union separator graph. For every i,j in this trim, fixed access and exit words x,y with positive multiplicity give a bound

    (P_a^m)_{ij} <= H_{x a^m y}(s,t) = S(s x a^m y t)

for suitable s,t,x,y. Thus polynomial S implies each P_a has polynomial entry growth. The single-matrix SCC argument is exact: in a cyclic SCC, two outgoing internal edges at one vertex give two distinct return walks; equalize their lengths by repetition and concatenate arbitrary choices to obtain exponential path counts. A cyclic strongly connected component with every internal outdegree one is a simple directed cycle of multiplicity one. Conversely in a DAG of such components, the bounded number of component changes and their jump times bound the number of paths polynomially. Therefore each P_a is polynomial-growth iff this finite SCC criterion holds. Conversely, under Parikh invariance every H_z can be evaluated on the sorted separator word. The product of finitely many polynomially bounded powers, in fixed dimension, is polynomial in |z|. The sum over data-position pairs is polynomial in |w|. Thus growth is decided by these single-letter SCC tests under the observable invariance promise.

In SCC order the characteristic factors of P_a are X (acyclic singleton) and X^ell-1 (cycles). Cayley–Hamilton gives

    P_a^n (P_a^{p_a}-I)^n=0.

For any fixed separator context x and any m>=n the nth step-p_a difference of H_{x a^m}(s,t) vanishes. Newton's finite-difference formula gives a rational polynomial in m along each residue from n onward. By Parikh invariance this is also the coordinate polynomial of H_d with all other counts fixed. No numerical eigenvalue or spectral-limit test is needed.

(P) has a particularly small *finite linear-algebra* test: for every a check

    r P_a^n (P_a^{p_a}-I) c=0        (r in a basis of R, c in a basis of O).

If (P) holds this is true in every literal context, by Parikh invariance, hence on the two spans. Conversely append any further powers of a to a row context (which is still in R), obtaining period at all d_a>=n in every context. Equivalently one can check the order-n recurrence window at d_a=n,...,2n-1 and other coordinates 0,...,n-1 in a fixed sorted product; the leading-one characteristic recurrences propagate all other coordinates and the difference window. The span test is sufficient by itself. After (P), each coordinate is represented exactly below n, otherwise by n+((d_a-n) mod p_a); this is a finite alphabet of count summaries, preserving support since n>=1. All tests (R),(E),(G) are finite on the product grid of sizes n+p_a. The finite summary is an additive congruence: adding two coordinate representatives and reducing again yields the representative of the true sum, because high counts never decrease and residues add.

## 3. BI necessity: an anchored swap in every direction

Use the exact buffered interchange definition from [A59](../results/buffered-interchange.md), blob `bfa07ff87b615afcb0d779f2be97d2ed51a2abd9`: for some finite monoid morphism eta and L>=1, any swap x W^r U W^k Z W^l y <-> x W^r Z W^k U W^l y preserves length when r,k,l>=L and eta(W)=eta(U)=eta(Z) is idempotent. Fix such a witness.

Fix any separator a, any separator word x (including arbitrary other letters and any initial power of a), and data labels s,t. Choose h>0 with eta(t^h) idempotent, q>0 with W=(t^h a^{p_a})^q of idempotent type, and put N=q p_a. Let U_b extend the first t-run in W by b h copies of t, b=0,1. Let Z=W. Prefix the swap by s^{u h} x, u=0,1. Both insertions vary independently, and U_b has the same monoid type as W. No separator positions change in either insertion. The mixed finite difference in u,b counts exactly pairs between the inserted s positions in the prefix and inserted t positions in the moving factor. In the first order they see x a^{rN}, in the second x a^{(r+k+1)N}. Cancel h² to obtain

    H_{x a^{rN}}(s,t)=H_{x a^{(r+k+1)N}}(s,t)   for every r,k>=L.       (1)

This works even if s=t or the prefix is empty when u=0. Other pairs either depend on only one insertion or on neither and cancel exactly. No inverse, commutation or matrix boundedness is used to get (1).

In fact the subsequence f(r)=H_{x a^{rN}} is constant for r>=L: compare r and r' to the common index r+r'+L+1 using k=r'+L or r+L. Its residue polynomial is constant because a polynomial over Q agreeing with a constant on infinitely many inputs is constant. Choose x with arbitrary fixed counts in the other coordinates and with d_a any specified residue mod p_a. All large inputs tested lie in that residue. This proves each coordinate polynomial is constant, and hence (P) for *all* d>=n in that coordinate. The ability to place all other separator counts in the anchored exterior context uses exactly observable Parikh invariance. Without it (1) is still a valid one-sided necessary identity but does not establish uniform boundedness of arbitrary interior contexts.

For (R), fix A and residue vector r on A. Choose words X,Y with counts D,M-D, where D_a=r_a in A, D_a=0 otherwise, M_a>D_a positive multiples of p_a in A, zero outside A. Take h with eta(s^h),eta(t^h) idempotent and W=(s^h X t^h Y)^q of idempotent type. Independently extend the first designated s-run in U and first t-run in Z by h letters. Mixed difference of the swap with all buffer exponents b>=L yields

    H_{(b+1)qM+D}(s,t)=H_{(b+1)qM-D}(t,s).

For large b every coordinate in A is high on both sides, and no other separator occurs. By (P) this is G_A(r;s,t)=G_A(-r;t,s). For A empty take X=Y=epsilon, and the same mixed difference gives symmetry of H_0. Coincident data labels or D=0 cause no issue because the logical inserted position sets remain disjoint. Thus (R) is necessary.

## 4. A general finite-offset realization lemma

Assume (P), and use the capped finite count summary of Section 2. Let J(d;s,t) be any nonnegative integer function of that finite summary and labels, supported on vectors having at least one coordinate 1<=d_a<n. The corresponding ordered pair sum is rectangular, irrespective of symmetry or the other counts. A signed J is a difference of two rectangular sums.

Proof. Assign each nonzero pair to the first positive-low separator a in a fixed alphabet order and its exact count ell, 1<=ell<n. Split w into a-delimited blocks (other separators stay inside; include empty blocks). Such a pair has its endpoints in blocks i,i+ell. In each of the ell+1 residue classes of starting block indices modulo ell+1, the block intervals from i through i+ell are pairwise disjoint and ordered. Use rational preprocessing to split into those finite-offset bundles (ignore unmatched last starts), retaining left and right endpoint blocks and a finite summary of the intervening subword including the ell delimiting a's.

For a data position in the left endpoint block annotate its data label and the capped separator counts from just after it to the end of that block. For a position in the right block annotate its label and the capped counts from the beginning of that block to just before it. These are finite prefix/suffix tests. The middle summary is constant throughout the bundle and regular to mark: there are a fixed number of intervening blocks, each summarized by the finite additive monoid. Adding the three summaries gives the exact capped distance vector. Thus the finite table can determine J, including the first-low ownership test, from the left/right annotation types and bundle summary. For each pair of types, multiply their two regular unary counts, multiply by that nonnegative table entry, sum, and apply the blockwise map to the bundles. Sum over the finitely many a,ell and stride classes. This gives a literal positive construction. Every eligible ordered pair appears once. Empty blocks, adjacent separators, and asymmetric labels are handled by the same construction. For signed J split coefficients by sign and apply it twice. QED.

Here and below we use the exact rectangular generator normal form (rational functions and separator-wise rectangle/reverse) and its separator-wise map/composition closure, with the regular unary count and CFP sum/product constructions proved in [A34](singular-small-dimension-agent34.md), Sections 3–4. A binomial(n,2) count is CFP: on n=2m>0 use m(2m-1), on n=2m+1 use m(2m+1), on n=0 use zero; all factors are regular unary counts, conditional on regular parity.

## 5. BI sufficiency by signed support inversion

Give a data position its global type (phase vector in product Z/p_a, data label), with phase the separator prefix counts mod p. For two positions of types u=(r,s), v=(q,t), the actual forward residue is q-r if u precedes v. Let T be the support of the intervening separator word. For each unordered pair of types choose an arbitrary orientation u,v. Define

    F_A(u,v)=G_A((q-r)|_A;s,t)

if their phases agree outside A; otherwise set F_A=0 (these types cannot occur in a common A-block). Reciprocity makes F_A independent of the chosen orientation. An A-block is a maximal contiguous interval of letters in U union A, excluding separators outside A; include empty blocks if needed. A pair belongs to a common A-block iff T subset A.

Let signed coefficients c_A(u,v) be determined by descending Boolean-lattice inversion,

    F_T(u,v)=sum_(A supersets T) c_A(u,v).

They are finite integers. For each A count unordered pairs of the given types within every A-block by products/binomials and a separator-wise map; multiply by c_A and take a signed sum. Each actual pair receives F_T=G_T(d mod p;s,t), because the actual phase difference is zero outside T and orientation is immaterial. The residual

    J(d;s,t)=H_d(s,t)-G_supp(d)(d mod p;s,t)

vanishes whenever every positive coordinate is >=n, by definition of G. It is a signed finite-offset kernel, covered by Section 4. Therefore S is a difference of rectangular lengths. Each rectangular length satisfies BI by A59's generator pullback; use the product of their finite witness monoids and the larger buffer bound. A difference has the same invariance. This proves BI sufficiency without any unsigned claim about c_A.

## 6. Unsigned necessity: all support-wise lower envelopes

Assume S rectangular; then (P),(R) hold. Fix arbitrary d,s,t and A containing supp(d). For each a in A choose M_a a positive multiple of p_a with M_a-d_a>=n and M_a>d_a. Put M_a=0 outside A. Choose fixed separator words X,Y of counts d and M-d. From the regular two-role input family of independently variable blocks A0^{a_i} B0^{b_i}| (A0,B0 are fresh data-role letters), rationally transduce each bundle to

    s^{a_i} X t^{b_i} Y.

This uses finite-state transduction including empty runs, and extends by the empty output on the complement of the regular input language. The composed length is rectangular. For a fixed number of bundles its polynomial has cross coefficient H_d(s,t) for a_i b_i. For any i<j the coefficient of a_i b_j is H_{(j-i)M+d}(s,t)=G_A(d mod p;s,t); for i>j the labels are reversed and the count vector is (i-j)M-d, giving the same by (R). When A empty these coefficients are equal tautologically. Logical runs are disjoint even if d=0 and s=t.

Apply [A59's positive multicolor moment-cone lemma](../results/symmetric-block-polynomial-classification.md), Section 1 Lemma 2, exact blob `54e5d4a8d45be525cbb0a294e35172a22d153096` (independent mathematical ACCEPT A31). It applies to the actual normal-form rectangular function on this regular pumped family, not only to target polynomials symmetric on all original blocks. On sufficiently many separated interior indices in one common stride class and affine counts T+q x, the degree-two part is a nonnegative sum of products of first moments and local second moments. The same-bundle cross-color coefficient minus the far-bundle cross coefficient is the nonnegative coefficient of the local mixed second moment. Both target coefficients are multiplied by q². Hence H_d(s,t)>=G_A(d mod p;s,t). All d,A were arbitrary. This proves exactly (E); no stronger sign constraint on the Möbius coefficients is inferred.

## 7. Positive interval-union compiler

The following elementary lemma is the key additional construction.

**Interval-union lemma.** Fix a finite family of separator subsets A (or, more generally, finitely many regular delimiter partitions of a word into intervals, with the interval-membership and boundary tests below regular). For fixed unordered endpoint types u,v, the count of distinct unordered pairs of data positions of these types that lie together in at least one A-block is unsigned rectangular.

**Proof.** List nonempty blocks of all the chosen partitions as position intervals. Retain the inclusion-maximal intervals; equal intervals from different partitions are retained only for the earliest partition in a fixed order. Every original block lies in a retained block: follow strict containments in a finite collection and then break ties. Retained blocks from any one partition are disjoint. Any two intersecting distinct retained blocks are incomparable by containment, so one crosses the other's left or right boundary. For a fixed retained A-block I and another partition B, at most one retained B-block crosses the left boundary of I, since such blocks all contain the first position of I and are disjoint. Likewise at most one crosses the right boundary. Thus each data position in I has a finite tag for each earlier partition B: 0 if it belongs to no retained B-block, L if its retained B-block crosses the left boundary of I, R if it crosses the right. Two positions of I lie together in a retained B-block iff their B tags agree at L or R. This includes the case where a B-block is adjacent with no common data: it contributes no tag. The exact implication is formalized in overlap_tags_exact in the companion Lean file.

The selection and tags are regular on marked positions. For separator subsets explicitly, an A-block I lies in a B-block iff I contains no letter outside U union B. If so, containment is strict iff at least one of the immediate neighbors delimiting I (ignoring absent exterior neighbors) belongs to U union B; otherwise the blocks are equal. The emptiness, presence, endpoint and neighbor tests can be computed by finite automata on the marked input position: locate the nearest delimiters before and after the mark, record finite letter-support sets, and check their boundary labels. A position in both selected blocks has L or R determined by whether the nearest left or right delimiter of its B-block is farther out than that of its A-block (with virtual input boundaries). These are again regular tests using the last/first occurrence of fixed delimiter sets. All flags for finitely many partitions combine into one finite regular marking, realizable by a rational transducer via consistent finite suffix guessing. No unbounded interval identifier is stored.

Assign each covered pair to the earliest retained partition whose block contains both endpoints. Within one retained A-block, the exclusion of earlier coverage is exactly the finite condition that the two tags do not share any earlier nonzero side. Thus the assigned unordered pairs are counted by the products of counts of distinct full tags (including endpoint type), and binomials for identical allowed tags; all coefficients are zero or one. Mark selected A-blocks rationally, erase or give zero contribution to the others, and apply this one-block CFP count by separator-wise map. Sum over finitely many A. The earliest assignment is unique, and every covered pair appears. The construction is unsigned and works on empty words. QED.

The lemma allows crossing interval families without requiring a global laminar hierarchy. It removes the apparent necessity of nonnegative signed support-inversion coefficients.

Now assume (E). For every actual pair with support T and phase/label types u,v, let

    B(d;s,t)=max_(A supersets T) G_A(d mod p;s,t).

All such values are nonnegative integers; by (E), B<=H. Fix unordered types u,v and positive threshold j no larger than the largest table value. Call A good if the phases agree outside A and F_A(u,v)>=j. An actual pair of these types has B>=j iff some good A contains its support, equivalently both positions lie in some common good A-block. By the interval-union lemma this threshold count is unsigned rectangular. Sum over the finitely many type pairs and thresholds j. Each actual pair receives exactly B, with orientation immaterial by (R). This is an explicit unsigned baseline realization, even when some c_A from Section 5 are negative.

The residual J=H-B is nonnegative. If all positive coordinates of d are >=n, then H=G_T by definition, B>=G_T, and (E) gives B<=H; hence J=0. Thus J is supported on positive-low coordinates and is realized unsigned by Section 4. Adding baseline and residual proves sufficiency of (E). This is an actual construction using only finite-state annotation, CFP one-block polynomials, blockwise maps and positive sums.

## 8. CFP classification

If (G) holds, there is only one global symmetric kernel on phase/label types, namely G_V. Global regular type counts and their products/binomials give CFP directly.

Conversely suppose S CFP. It is rectangular, so (E) with A=V gives all corrections C_d=H_d-G_V(d mod p) nonnegative. If some C_d(s,t)>0, use the bundles in Section 6 with A=V and each run given the common length k_i. All cross-bundle interactions are exactly the global G_V; in each bundle the global phases of the two runs are fixed because M is a vector of period multiples. The global contribution depends only on sum_i k_i. The remaining correction is sum_i Q(k_i), where

    Q(k)= C_0(s,s) binom(k,2) + C_0(t,t) binom(k,2) + C_d(s,t) k^2.

This remains exact for s=t and d=0 (two disjoint runs). Q has strictly positive quadratic coefficient.

Every CFP unary length is a polynomial in finitely many regular-function letter counts, by induction on the CFP substitution definition (A34 §4). Each regular count is a bounded regular end contribution plus a sum of per-position fixed weights determined by the letter and common finite-monoid prefix/suffix types: the marked-cell transition languages of a deterministic halting two-way regular transducer are regular. Take h with eta(s^h),eta(t^h) idempotent and put k_i=3h+h x_i. Every bundle has the same monoid type independent of x_i. The first and last h positions in each run have fixed local types; every additional period of h positions has identical prefix/suffix types at corresponding positions. Hence each regular count is affine in the x_i, with slopes determined by the two surrounding powers of the common bundle type. For large fixed bundle number two distinct interior indices have equal slopes in every regular factor, by the finite number of pairs of powers. With the other x fixed, a CFP polynomial depends only on their sum. Compare (2,0),(1,1),(0,2). The global contribution is fixed, but the second difference of the two Q terms is 4 h² times the positive quadratic coefficient, a contradiction. Thus (G) holds.

A nonnegative regular addend is CFP and has BI. Under the same common finite-monoid refinement it is affine on the pumped bundles, so neither the mixed quadratic lower-envelope obstruction nor the fixed-sum curvature changes. BI necessity in the swap arguments also holds unchanged: the addend satisfies BI with its own monoid/buffer, take a product witness and cancel it. This proves the claimed regular-addend extension.

## 9. Examples, checks and strict scope

* On two separator types x,y and one data letter, let H(d_x,d_y)=1 iff d_x=0 or d_y=0. Realize H with the four-state deterministic set-of-seen-types automaton, whose two actions are commuting idempotents; b starts at empty, e accepts all states except {x,y}. All tails are reciprocal, (E) holds, but the mixed Möbius coefficient at the empty support is 1-1-1+0=-1. Nonetheless the union of same-x-free-block and same-y-free-block relations is rectangular by Section 7. This is a strict coupled example missed by positive support inversion or a sum of independent Boolean reset channels. It is not CFP (global tail zero). Reversing the predicate to H=1 iff both types seen gives BI but not rectangular by H_0<global tail.
* A parity kernel H=1 iff d_x even and d_y=0 is rectangular, not CFP; it uses both a cyclic group action and a reset. A finite-positive-count asymmetric kernel H(s,t)=1 precisely for d_x=1 and an ordered pair of distinct data labels, independent of d_y, is rectangular by finite-offset realization despite directional transient behavior. This is not a forbidden reciprocal-tail example because all tails vanish for support containing x.
* Observable invariance does not require the raw matrices to commute: append an unreachable noncommuting block, or use two different positive presentations with identical observed action on the minimal quotient. The basis test is exact and avoids relying on the presentation choice.

[Exact Python semantics and finite classifier](../sims/commutative_transfer76.py), Git blob `b5de1d2b511a2ad2acbb5c4fd47298608b7025fe`, standard library, seed 76. Five named classification examples; 12,565 exhaustive named-case words; 2,592 random capped reciprocal and envelope-positive kernels/words with 1–3 separator types, 1–3 cutoff and periods 1–2, checking signed support inversion and actual unsigned union/first-low offset synthesis against direct pair evaluation. The unsigned routine counts tag-class products and binomials on inclusion-maximal intervals and bounded offset bundles, not merely a signed equality; the offline code uses explicit interval lists instead of the equivalent rational marking described above. [Lean](../formal/CommutativeTransfer76.lean), blob `cdf11249facf250210909d46e54bfcd4e20a55de`: Lean 4.36.0-rc2 Std, ten named checks (crossing interval sides, exact overlap tags, anchored subsequence constancy, capped additive congruence, first-low uniqueness, positive curvature), with only propext, Classical.choice and Quot.sound or no axioms. The full automata proof and quasipolynomial interpolation are in prose; finite tests and fragments are not substituted for them. The independent single-separator review and matrix diagnostics are [here](separator-transfer-review-agent76.md).

This strictly generalizes A43's single separator (the only A are empty and V, giving precisely H_0 symmetry, reciprocal periodic tail and H_d>=global tail). The parallel independent Boolean reset theorem has a different presentation scope (outer zeros and letter-dependent jumps); our new coupled middle examples go beyond positive independent reset sums, but we have not subsumed that entire outer-zero theorem. The residual frontier is arbitrary order-dependent separator kernels, potentially with unbounded interior-context growth even when anchored one-sided powers are tame. No general polyregular equivalence, rectangular membership, or original Q2 resolution is claimed.
