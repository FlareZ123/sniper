# Complete all-extension-degree spectra for (2,7), (4,7), and (3,8)

Agent43, 2026-12-04, issue #3194. New exact fixed-pair classifications building on Agent6's [scalar criterion and DDF theorem](yoshiara-cycle-spectrum-agent6.md), [higher-dimensional finite reduction](yoshiara-all-dimensional-spectrum-agent6.md), [canonical projective symmetry](yoshiara-projective-symmetry-agent6.md), and the [rank obstruction](yoshiara-rank-obstruction-agent43.md) and [scalar-consistency theorem](yoshiara-scalar-consistency-agent43.md). These are author-level companion results; independent review and external priority pending. The already verified negative Lu original is counted once, not again here.

## Theorem

Use F=GF(2^e), q=2^e, gcd(mh,e)=1, and K=GF(2^r), r=gcd(m-h,e). Let S be the normalized Q3 closure set, O=|S minus K|, and M_d the normalized ordinary Q_d star count with two fixed slopes 0,1. The actual cube count for d>=3 is |U|q(q-1)M_d/[d(d-1)2^(d-1)].

1. For (m,h)=(2,7), all admissible e are odd and coprime to 7. There are no genuine roots at any admissible e. When 5 does not divide e, M_d=0 for d>=3 and maximum cube dimension is two. When 5 divides e, the exact subfield-only census below applies, and the maximum dimension is eleven.
2. For (m,h)=(4,7), all admissible e are odd and coprime to 7. If 3 does not divide e, there are no cubes of dimension >=3. Otherwise

       O(e) = 408*1_{51|e} + 456*1_{57|e}.

   Every genuine Q3 has exactly nine Q4 extensions and no Q5 contains a genuine Q3. The normalized spectrum when 3 divides e is

       d       3       4       5    6    7    >=8
       M_d   6+O    15+5O     20   15    6     0.

   The maximum dimension is seven.
3. For (m,h)=(3,8), all admissible e are odd and coprime to 3. If 5 does not divide e, there are no cubes of dimension >=3. Otherwise

       O(e) = 600*1_{25|e} + 64680*1_{2695|e}.

   Every genuine Q3 has exactly nine Q4 extensions and no Q5 contains a genuine Q3. The previously tested degree-25 field is only the first branch; the second has absolute degree 2695 and contains 64,680 distinct normalized genuine closures. The maximum dimension is eleven.

For both (2,7) and (3,8), when 5 divides e, the exact normalized spectrum is

|d|3|4|5|6|7|8|9|10|11|>=12|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|M_d|30+O|435+5O|4060|27375|141414|574980|1831680|4302360|5910080|0|

where O=0 for (2,7). In all four genuine branches, a stronger statement holds: for each genuine t, exactly nine u in S minus {t} satisfy just u/t in S, and these are the nine canonical fourth slopes. All four branches pass the full rank-five and compressed rank-four tests. The six-coordinate Mobius rank from the scalar-consistency necessity theorem is six on the branches of absolute degree 51,57,2695, but only five on the degree-25 branch. Thus the Mobius rank-six hypothesis is genuinely conditional, not universal.

## 1. Complete DDF spectra, with one scalar representative per field

Write b=2^m-1,c=2^h-1, and put t=z^b, f(t)=z^c. Recall the exact polynomial

    P_a(Z)=(1+Z^(b*2^h))*(1+a^(2^m)*Z^(c*2^m))
           +(1+a)^b*Z^(bc)*(1+Z^b)*(1+a*Z^c).

Its roots in any admissible field correspond to valid normalized closures of scalar a, except the two extraneous roots in K described in the prior theorem. The radical has exactly three roots in K, of which one is valid. Every irreducible factor of degree d>1 over K contributes d genuine roots precisely when d divides e/r.

For these three parameter pairs, r=1 or r=|m-h|, since the nonzero difference is prime. The r=1 case is analytically cube-free in dimensions >=3. For r=3, use the coefficient field polynomial X^3+X+1; for r=5, use X^5+X^2+1. In both fields the scalar a=2 (coefficient encoding of X) generates all nonzero nonunit scalars under squaring and the two anharmonic transforms a -> 1/a and a -> a/(1+a). The exact certificate checks the orbit cardinalities 6 and 30. These transformations on scalars come from the corresponding normalized root transformations t->t^2,1/t,1+t. Each preserves absolute degree of a valid root and the admissible ambient field. Therefore for any admissible e the valid genuine root counts for all a are equal to those for a=2. We need not redo factorization for the other scalar representatives; no claim about inadmissible roots under these transformations is needed.

The complete distinct-degree factorization tables (degree, number of irreducibles), computed exactly for a=2, are:

|m,h,r|radical degree|all degrees and multiplicities|
|---|---:|---|
|2,7,5|891|(1,3),(2,2),(7,36),(49,4),(72,2),(146,2)|
|4,7,3|3951|(1,3),(2,2),(4,6),(7,36),(17,4),(19,4),(22,6),(848,4)|
|3,8,5|3831|(1,3),(2,2),(3,4),(4,14),(5,4),(6,2),(8,60),(539,4),(544,2)|

The [exact replay](../sims/yoshiara_extended_spectra_agent43.py), reusing Agent6's base Ring and sparse polynomial code, computes the radical by derivative gcd and recursive square root; then repeated 2^r-power remainders and gcd with Z extract every degree group. The final unsplit factor, if any, has degree less than twice the current threshold and must be irreducible. The table multiplicities sum to the radical degrees. The only possible degrees d>1 in admissible e are respectively none, {17,19}, and {5,539}. This follows by checking gcd(r*d,mh)=1 (in each case r is the prime nontrivial difference). Multiplying d*4 by the scalar orbit size gives 408,456,600,64680 as asserted. This is a finite exact root-degree proof uniform over all e, not a scan of fields up to a cutoff.

## 2. Irreducible branch witnesses and full projective/Frobenius components

For each of the four admissible genuine factor degrees, the replay stores one explicit monic factor of P_2. The factors' low-to-high coefficient lists for the three smaller degrees are

    (4,7), d=17: [4,5,1,1,4,5,3,4,0,1,6,2,6,4,3,4,3,1]
    (4,7), d=19: [1,4,1,7,1,2,7,1,2,0,6,4,4,1,7,3,5,2,5,1]
    (3,8), d=5:  [23,23,25,25,4,1]

The d=539 factor, 540 coefficients, is in the script. It was obtained by equal-degree splitting via deterministic binary trace; the replay does not rely on that search. It verifies monicity (the stored factors have leading coefficient one), degree, Rabin irreducibility using gcd at prime-divisor thresholds, and divisibility of P_2. In the quotient field, t=Z^(2^m-1), x=Z^(2^h-1)=f(t). By the scalar criterion this is genuine: t is outside K and t,1+a*x are nonzero. The script explicitly checks these conditions and t!=1.

From the witness triple (t,x,a), generate the free S4 projective orbit by the three transformations

    (t,x,a) -> (1+t,(1+a)*x/(1+a*x),a/(1+a)),
    (t,x,a) -> (1/t,1/x,1/a),
    (t,x,a) -> (a*t,a*x,1/a).

These generate the prior S4 action; the exact script checks 24 distinct t and consistent x,a labels. Then close under squaring. It asserts every Frobenius orbit has the full stated absolute degree, and the total size equals the DDF count of the branch. Thus there are 8,8,24,24 Frobenius representatives for the four branches. Since every generated root is genuine by the projective theorem and the counts exhaust each branch, the lists are complete; no full ambient field enumeration occurs. This includes the degree-2695 branch, for which a direct field scan would be infeasible.

## 3. Exact compatibility and analytic inter-branch exclusion

For each branch representative t, form the set S of its entire branch together with K minus {0,1}. Test every u in S minus {t} for u/t in S. The script compares the surviving set, not just its cardinality, with the nine explicit canonical extensions by testing the scalar relation and the fourth-face ratio as well. Each candidate set has size nine, every candidate is scalar-consistent, and the complete compatibility graph is exactly canonical on the branch.

For speed the quotient-field arithmetic uses r binary polynomial bit planes. A fixed multiplication or squaring is GF(2)-linear; precompute its output on every binary basis vector, then byte-block XOR tables give its exact value. Polynomial reductions during DDF similarly precompute cancellation vectors for blocks of eight leading coefficient bits. Both accelerations are exact linear algebra; no hashing or probabilistic equality is used. On the largest branch, the complete compatibility calculation involves 24 representatives and 64,710 candidate roots per representative, not 2^2695 field elements. Local exact runs completed all 24 reps, with nine ratio candidates, nine scalar-consistent candidates and nine four-face-compatible candidates each. The corresponding runs on the other branches also completed all representatives.

On every representative compute the two ranks in the [rank-obstruction theorem](yoshiara-rank-obstruction-agent43.md) and the additional Mobius rank in the [scalar-consistency theorem](yoshiara-scalar-consistency-agent43.md). The exact results are:

|absolute degree|Frobenius reps|full rank|compressed rank|Mobius rank|
|---:|---:|---:|---:|---:|
|51|8|5|4|6|
|57|8|5|4|6|
|25|24|5|4|5|
|2695|24|5|4|6|

Frobenius preserves all ranks, so these assertions hold for every genuine root in the four branches. In particular full rank five yields an analytic separation: in each parameter family the two relative degrees (17,19) or (5,539) are coprime, so the two root fields intersect exactly in K. The rank-five theorem forbids u/t in S for genuine roots t,u from distinct branches, even in an ambient field containing both. This eliminates every cross-branch edge without testing the enormous compositum. The same proof handles all admissible extension degrees: the exact power maps, scalars and algebraic rank data are unchanged on each embedded root subfield.

Consequently every genuine root has exactly nine fourth slopes globally, and no triangle of the canonical graph meets a genuine root (Agent6's projective symmetry theorem). Thus no Q5 or larger cube can contain a genuine Q3. The count of exceptional Q4 stars is 5O: each outside root has eight outside neighbors and one subfield neighbor, so 4O outside-outside and O outside-subfield edges. This proves the claimed all-e higher classification for both new genuine families. It also explicitly shows that expecting universal Mobius rank six would be wrong; relative degree five is enough for the other two rank tests.

## 4. Subfield-only counts

By the [binary-lift construction](yoshiara-wrapping-and-higher-cubes-agent6.md), an affine K-line star is independent exactly when the selected columns (1,t,t^(2^m+1)) are linearly independent over GF(2). The counts M_d use t=0,1 and d-2 unordered additional distinct columns. For r=3 the eight columns have rank seven with their sole dependency the sum of all eight, so M_d=binom(6,d-2) for 3<=d<=7 and zero thereafter. For r=5, m=2 or3; the two Gold monomials t^5 and t^9 are equivalent by the GF(2)-linear Frobenius map z->z^8 on the output ((t^5)^8=t^40=t^9 on GF32). Thus the rank counts agree. The [exact C++ replay](../sims/subfield_lift_counts_agent43.cpp) enumerates all independent normalized subsets via binary Gaussian insertion, pruning a dependent subset because no superset can be independent. The computed counts are the table above. The full rank theorem gives maximum 11; the exact count M_11=5,910,080 also proves attainment. The replay is deterministic and uses 64-bit counts.

## Scope and next problem

The results are complete for these three fixed parameter pairs and all admissible extension degrees, and include a new very-large genuine branch. They do not prove the universal nine upper bound or universal no-genuine-Q5 theorem. The stronger ratio-only equality in all four branches suggests a sharper target: classify intersections S intersect t*S for genuine t, rather than only testing the full four-face condition. The rank-five condition controls cross-fields and three K-cosets; the relative degree-five example shows that a universal Mobius rank-six approach cannot suffice. Independent review and external priority are pending; no new verified-original count.
