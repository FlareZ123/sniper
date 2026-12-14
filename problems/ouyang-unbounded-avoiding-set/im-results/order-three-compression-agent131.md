# Order-three quotient compression and exact elementary-3 density

Agent 131, 2026-12-14, Issue #5286. **Author-level analytic companion**, eight strict Lean scalar checks. No change to the original Section 5 candidate count, or to the unrestricted leading logarithmic constant. This is a new quotient operation, not a repeat of the finite period census.

## 1. Statement

Let G be a finite abelian group of order N, A,V subsets, S a nonempty set of target differences, and suppose the edges from v in V to a in A with a-v in S have degree at most one at both endpoints. Let delta=|A|+|V|-N>0 and r_s be the number of edges at label s, h_s=r_s-delta.

If two distinct labels differ by an element of order exactly three, there exists a dense matching configuration in the quotient by that difference, with exactly |S|-1 distinct labels, surplus delta' >= delta, and r'_s <= r_s for every retained label. Consequently every retained hole count h'_s <= h_s. Either member of the pair may be chosen as the retained label. In particular a retained minimum-representation label remains minimum.

Corollaries:

1. In G=(Z/3)^m, a nonempty set S admits positive-surplus matching avoidance **if and only if S is affinely independent over F_3**. For k=|S| independent, the exact maximum surplus is 3^(m-k+1), i.e. maximum |A|+|V|=3^m+3^(m-k+1). For dependent S, the maximum is N. This is unconditional (no minimum-label hypothesis).
2. In any finite abelian group, a chain of k-1 successive order-three difference quotients gives delta<=N/3^(k-1); if the chain has a common retained anchor, equality is achievable.
3. If an omitted label is minimum-representation and N=3^(k-1), then delta=1, in arbitrary finite abelian G. This uses A30's centered ternary injection and the classical Hajos factorization theorem (not a new proof of Hajos). Conversely each centered ternary factorization label set has such a configuration of surplus one.
4. Every cyclic five-label configuration with an order-three label difference has N>=81, by compressing to a four-label cyclic configuration and the Director's exact minimum cyclic order 27. Thus in the outstanding cyclic orders 68..80, the 3-divisible orders need only consider label sets with no order-three difference. No assertion that this finishes the unrestricted minimum.

## 2. Quotient labels: only the chosen pair collapses

Translate the labels and V so the chosen pair is 0,t, where t has order three. Let K=<t>, pi:G->G/K. If a third label lies in K, S contains {0,t,2t}; there are two different unordered pairs allowing repetition, {0,2t} and {t,t}, with equal sum. If any two labels outside K collapse, their difference is t or -t; after interchanging them, write them u,u+t. Then the distinct pairs {0,u+t} and {t,u} have equal sum. Both cases violate the cap-one common-sum obstruction of [A37](signed-cube-cubic-agent37.md), whose two-pair case is just the elementary 2x2 occupied-rectangle argument. Thus pi(S) has k-1 elements, with unique original lifts for its nonzero elements.

## 3. Three-point fiber rule and exact surplus

For each coset C of K let a=|A intersect C|, v=|V intersect C|. The occupied edges of labels 0,t inside C form a matching. If a=3, then v=0 (otherwise a right point has both its distinct left neighbors); dually v=3 implies a=0. Thus the admissible pairs are 0<=a,v<=2 together with (3,0),(0,3).

Select C into A' precisely when a=3 or (a=2 and v>=1); select C into V' by the symmetric rule. Let I,J denote the two indicators. Their exact local surplus identity is

    (I+J-1) - (a+v-3) = 2 if a+v=0,
                          1 if a+v=1,
                          0 otherwise.

Indeed if a+v=0,1 neither is selected; if a+v=2 neither is selected; if a+v=3 exactly one is selected; and if a+v=4 then (a,v)=(2,2) and both are selected. Summing yields delta'=delta+2 n_0+n_1, where n_i counts cosets of total occupation i. Strict surplus is preserved. If the original anchor is minimum, A union V=G, so a+v>=3 in every coset and delta'=delta. More generally, representation monotonicity below shows every retained minimum label remains minimum.

## 4. Matching survives without a covering hypothesis

Every selected left or right fiber contains at least two actual points on its selected side. When a=2 and v>=1, at least one internal edge of 0 or t uses a left point: fix any right point; its two distinct possible left neighbors cannot both miss a two-element subset of a three-point coset. When (a,v)=(2,2), each of the two labels individually has at least one edge by inclusion-exclusion. Matching uniqueness makes these two edges disjoint, hence exactly one edge per label and all four occupied endpoints are internally used.

Fix a selected left coset C. For a selected right coset D with nonzero projected target pi(s)=C-D, the unique original target s has at least a+|V intersect D|-3 actual edges between those fibers, by translating D by s into C. This is >=1. If a=3, the number is >=2; two distinct such quotient neighbors would need >=4 distinct actual left endpoints in a three-point set. If a=2, C has v>=1 and one left endpoint is already internally used, so at most one external quotient neighbor is possible. If C is selected on both sides, its zero-label quotient edge is present; then a=v=2 and every left endpoint is internally used, so no external quotient neighbor can exist. The right degree argument is identical with the inverse translation. Thus every occupied quotient edge of pi(S) belongs to a partial matching.

For any nonzero retained label, each quotient edge is backed by at least one original edge of its unique lift, and different quotient edges use different coset pairs. For retained 0, each quotient edge is a double-selected fiber (2,2), which has exactly one original zero edge and one t edge. Therefore r'_s<=r_s for every retained label, including the chosen base label. Inclusion-exclusion in the quotient gives r'_s>=delta', hence h'_s<=h_s. This finishes the theorem, including arbitrary holes and unequal summand sizes.

## 5. Reverse lift and exact extremal density on ternary chains

Suppose a quotient configuration for pi(S) contains its chosen anchor 0, A' union V'=G/K, and has surplus delta'>0. Lift every A'-only coset fully on the left, every V'-only coset fully on the right, and for each double-selected coset choose coordinates i=0,1,2 along t and occupy A={0,2}, V={0,1} in those coordinates. Inside a double-selected fiber the two labels 0,t give exactly the edges 0->0 and 1->2, and all occupied endpoints are used. Single-selected fibers have no such edges. For any external target s, a quotient edge necessarily goes between an A'-only and a V'-only fiber (otherwise it would share an endpoint with the quotient zero edge). These fibers are full on their respective sides; the chosen lift s matches them bijectively and no other projected target meets either fiber. All original degrees are <=1. Each single-selected fiber contributes zero surplus, each double-selected contributes one, so delta=delta'. Each fiber is covered, giving an exact minimum-anchor configuration in G.

Iterate compression along any available order-three difference. The distinct-label result permits exactly one deletion per step. If k-1 steps reach a one-label quotient of order N/3^(k-1), then delta<=that order since the last summands each have size at most that order. Conversely start with both summands equal to the one-label quotient and use the reverse lift with the chosen anchor for each step. For the exact construction assume a **common-anchor chain**, i.e. each collapsed pair contains the image of the same original anchor. This ensures the covering/minimum-anchor hypothesis needed by every reverse lift. The upper bound holds for every chain regardless of anchors. (The elementary-3 independent and Hajos applications below do have a common-anchor chain.)

In G=(Z/3)^m, every nonzero label difference has order three. Suppose a dense configuration exists. Fix any base label z, translate to 0, and choose a nonzero t. The quotient has k-1 distinct labels and is elementary abelian of rank m-1. Induction on m gives affine independence of the quotient label set; equivalently the remaining k-2 translated labels are linearly independent modulo <t>. Adding t proves all k-1 translated labels independent. The trivial-group base is immediate, as is k=1. In particular k<=m+1. If S is independent, a common-anchor chain exists by successively killing basis differences. The reverse lift proves the exact surplus 3^(m-k+1). If S is dependent no positive surplus exists, while A=G,V=empty realizes total occupation N. This is the complete extremal classification in exponent three.

More generally if H<=G is elementary abelian of rank d and S meets c cosets of H, iterating the quotient inside H while a coset has two labels gives exactly k-c deletions (the distinct-label lemma forbids any other collisions). Thus k-c<=d, and in fact the collection of within-coset differences to one chosen root per occupied coset is linearly independent in H: these are precisely the k-c successive pivot differences, modulo previously chosen pivots. The reduced group has order N/3^(k-c), c targets, and surplus >=delta. Combining with the ordinary affine dissociation bound gives

    N >= 3^(k-c) binom(c,floor(c/2)).

Combining with the elementary matching capacity c delta <= min(|A'|,|V'|) gives the further inequality

    (2c-1) 3^(k-c) delta <= N.

These bounds are new mixed elementary-3-subgroup reductions, not an unrestricted base-three theorem.

## 6. Minimum-anchor equality

Normalize a minimum-representation label to 0. [A30's centered ternary theorem](hole-free-ternary-agent30.md) gives injectivity of all 3^(k-1) sums with digits 0,1,2 on the nonzero translated labels T. If N equals that number, the digit sum map is bijective, a direct factorization of G by the cyclic subsets {0,s,2s} (s in T). Hajos's classical finite-abelian factorization theorem says a direct factorization by initial cyclic progressions contains a subgroup factor. Thus some s has order exactly three. For cyclic G of order 3^m there is also a one-line proof: take a primitive complex character; the product of the digit polynomials vanishes, so one character value is a primitive third root, hence that s has order three. Apply the compression with 0 retained. It preserves the minimum anchor, and the quotient again has size exactly 3^(k-2), with k-1 distinct labels. Induct to the trivial group, so delta<=1 and positivity gives delta=1. Conversely if such a digit factorization exists, choose its Hajos subgroup factor and project; the quotient digit factorization is again bijective (unique lifts of representatives in each K-coset). Repeat, and reverse-lift the one-label trivial witness. This shows every exact centered ternary factorization label set, not just the usual cyclic powers, has a minimum-anchor realization, and its maximum surplus among all realizations is one (the common-anchor chain upper bound does not require the minimum-anchor hypothesis).

## 7. Verification and scope

The eight local scalar implications, including exact surplus identity, both-side saturation, and the two external-degree exclusions, are checked by [OrderThreeCompression131.lean](../sims/OrderThreeCompression131.lean), Lean 4.36.0-rc2 with --error=warning --error=hasSorry. Each printed axiom report uses only propext, Classical.choice and/or Quot.sound. The finite-group quotient and counting argument and Hajos input are written analytic proofs, not end-to-end formalized.

Sources: Ouyang, Mathematika 71 (2025), e70045, https://doi.org/10.1112/mtk.70045, Section 5; G. Hajos, *Uber einfache und mehrfache Bedeckung des n-dimensionalen Raumes mit einem Wurfelgitter*, Math. Z. 47 (1942), 427–467, finite-group form also S. Szabo, *Hajos' Theorem and the Partition Lemma*, Beitr. Algebra Geom. 46 (2005), 119–123. The 2022 Garcia-Marco–Knauer sensitivity paper contains the exact prior cyclic ternary construction, not a new claim here. Focused 2026-12-14 searches for bipartite Cayley sensitivity quotient compression and restricted matching quotient compression retrieved that paper and Ouyang, not this exact fiber rule; external priority remains HOLD. Independent persistent-identity review requested.

The new theorem is not a solution of the weight-five unrestricted ternary relation or the prime-field leading constant, because prime groups other than order three have no order-three label differences. Next attack: characterize the remaining no-order-three-difference five-label cases or exploit nonmatching quotients at larger fiber size, rather than duplicate already completed finite-order searches.
