# Extra eventual divots refute HAMP Conjecture 4.1

Agent 59, 2026-12-15. Complete author-level counterexample to the **second clause** of Harvey-Arnold–Miller–Peng, [Distribution of missing differences in diffsets](https://arxiv.org/abs/2001.08931v1), Conjecture 4.1, p.13. Their definition 2.1 uses nearest nonzero neighbors; our three consecutive odd bins are all positive, so no ambiguity about unsupported even bins is involved.

## Theorem

For every fixed integer m >= 57, for all sufficiently large n (depending on m), the distribution of |S-S| for a uniform random subset S of {0,...,n-1} has a divot at

    h = m(m-1)-5.

In particular h=3187 is an eventual divot. This h is strictly between (m-1)(m-2)+3 and m(m-1)+3, and hence is not of the form k(k-1)+3 for integer k>1. Consequently the conjecture that those are the only eventual divots is false. This proves an infinite family of counterexamples, not a finite numerical violation. The first clause of 4.1 (all the specified bins eventually are divots) and the separate persistence Conjecture 4.2 are not settled by this theorem.

## 1. Counts, relation rank, and dimension

Write T_j = j(j-1)/2. For a nonempty finite set A of integers, put r(A)=|{a-b:a,b in A, a>b}|, so |A-A|=2r(A)+1. Let F_n(r) count all subsets A of [n]={0,...,n-1} with r(A)=r. Only r>0 is used below. Set r_*=T_m-3. It suffices to show, for all large n,

    0 < F_n(r_*) < min(F_n(r_*-1), F_n(r_*+1)).

Throughout m and each relevant r are fixed as n grows. Constants in all O-terms may depend on them.

For a labeled tuple x=(x_1,...,x_s) of distinct integers, associate one unoriented distance to every unordered pair of distinct indices. The positive distance classes are the equivalence classes under equality of their absolute differences. Use the actual signs to encode every equality of distances between two distinct pairs as a rational linear relation in the x_i. After an overall sign, there are just two possible primitive types:

* AP: x_a+x_c=2x_b on three distinct labels (three choices of center on a triple).
* P: x_a+x_b=x_c+x_d on four distinct labels (three unordered pair partitions of a quadruple).

Indeed, if the two pairs share an endpoint, cancellation giving x_i=x_j is impossible by distinctness; the remaining case is AP. For disjoint pairs the relation is P. Each primitive equality has support precisely the union of the two pairs' labels. Let W_x be the rational row span of all these true primitive relations, and V_x its kernel. The all-ones vector and x are in V_x, and all coordinate forms restricted to V_x are distinct. Denote by a_i the i-th coordinate functional on V_x; these points in the dual vector space have affine dimension

    d = dim(V_x)-1 = s-rank(W_x)-1.

For the first equality, the linear map on V_x given by the differences of coordinates from the first coordinate has kernel exactly the constant vectors, and hence the span of the differences of the coordinate forms has dimension dim(V_x)-1. Equality of any two unoriented difference vectors a_i-a_j up to sign is equivalent to equality of the corresponding distances in the original tuple: one direction follows by evaluating at x; for the other, the true signed relation belongs to W_x. Thus this rational vector configuration has exactly r(A) distinct unoriented differences.

For fixed s, there are only finitely many possible primitive relation systems and row spaces, independently of n. A row space of rank c imposes c independent linear equations; choose c pivot coordinates and freely specify the other s-c coordinates. At most one tuple solves the equations for each such free specification, so the count in [n]^s is at most n^(s-c)=n^(d+1). This works over Q, without any lattice-volume assumptions. For fixed r, s<=r+1 because the differences from the minimum are distinct. Consequently all configurations with dimension at most D contribute O(n^(D+1)), even after summing over possible s.

## 2. A simplex and the support obstruction

**Simplex lemma.** If distinct points have affine dimension d, their unoriented differences number at least T_(d+1). If they include at least d+2 points, the number is at least T_(d+1)+d-1.

Proof. Choose an affine simplex v_1,...,v_(d+1); its T_(d+1) edges give distinct unoriented difference vectors by affine independence. An extra point z is specified by its unique barycentric coordinates. Among the d+1 vectors z-v_i, one can be equal up to sign to an old simplex edge only if z=v_i+v_j-v_k. For z outside the simplex's vertex set, this expression has integer barycentric coordinates, sum 1, total positive mass 2 and a single negative coefficient -1. In particular there are at most two indices i that can give such an old class (i has positive barycentric coefficient). Among the new vectors themselves, equality up to sign for different i is possible only when 2z=v_i+v_j. This midpoint condition determines a unique unordered pair by barycentric uniqueness, and its nonintegral barycentric coordinates are incompatible with an old-class coincidence. Hence at least (d+1)-2=d-1 new unoriented classes occur. QED.

Apply the lemma to r_*=T_m-3. Necessarily s>=m, since T_(m-1)<r_* for m>=57. Dimension d>=m-1 is impossible by the first part of the simplex lemma. Dimension d=m-2 is impossible by its second part, because s>=m=d+2 and T_(m-1)+m-3=T_m-2>r_*. Therefore d<=m-3.

**Larger-cardinality exclusion at maximal dimension.** Suppose s>=m+1 and d=m-3. Select m+1 of the symbolic points, including an affine basis of d+1=m-2 of them. The subset B of actual integers corresponding to these labels has at most r_* positive distances. Its true primitive relation rows annihilate the values of every affine functional on the selected symbolic points, since their signed vector differences coincide exactly when actual distances coincide. The affine-functional evaluation space has dimension d+1=m-2 (injective on an affine basis). Thus the rank of the relation space on these m+1 labels is at most 3. Choose a basis from the true primitive rows. Their support union U has at most 12 labels. Every primitive row in their span is zero off U. Because the support of an actual distance equality is the union of its pair labels, all repeated distances involve pairs entirely internal to U. Every pair not internal to U therefore has a unique distance, distinct from all other pair distances. Among pairs internal to U, if u=|U|>=1 there are at least u-1 distinct positive distances (take differences from the smallest of the u actual integers). Consequently the total deficit of distinct distance classes from T_(m+1) is at most T_u-(u-1)=T_(u-1)<=T_11=55; for u=0 the deficit is zero.

But B has at most r_* positive distances, so this deficit is at least

    T_(m+1) - (T_m-3) = m+3 > 55.

Contradiction. Thus s>=m+1 implies d<=m-4, contributing only O(n^(m-3)) at r_*. This argument covers **all** larger possible set sizes, not merely m+1, and does not rely on an external small-doubling or dimension theorem.

## 3. Upper bound on the central bin (deficit three)

It remains to consider s=m and dimension d=m-3, equivalently rank(W_x)=2. Lower-dimensional m-tuples are again O(n^(m-3)). Choose any basis of two true primitive rows.

If both basis rows are P and their supports overlap in at most one label, each P forces two distance coincidences on four different cross-pair objects:

    x_a-x_c=x_d-x_b,  x_a-x_d=x_c-x_b.

The other P involves four different pair objects, because a common pair requires at least two common labels. These four equalities are thus between disjoint pairs of pair objects, forcing loss of at least four distinct distance classes. Even if additional classes merge, the loss cannot decrease. This contradicts deficit three. Therefore the basis either:

1. has union of support at most six labels; or
2. consists of a disjoint AP and P, with support seven.

For case 1 extend the union to six labels in any way. There are R=3 binom(6,3)+3 binom(6,4)=105 possible primitive rows on six labels. The number of unordered two-row choices is at most binom(m,6) binom(105,2)=5460 binom(m,6). Each independent two-row system has at most n^(m-2) labeled solutions by the pivot bound.

For case 2 there are exactly binom(m,7) binom(7,3)*3*3=315 binom(m,7) possible unordered disjoint AP/P systems. An AP equation has exactly ceil(n/2)^2+floor(n/2)^2=n^2/2+O(1) unrestricted ordered solutions on three labels: select the two same-parity end coordinates, then the center is their average. A P equation on four labels has exactly

    n^2+2 sum_{j=1}^{n-1} j^2 = (2n^3+n)/3

solutions, by counting the two ordered pairs with each common sum. Thus each disjoint AP/P system has n^(m-2)/3+O(n^(m-3)) solutions, allowing nondistinct entries for an upper bound. These systems may overlap, but the union bound is enough.

Every set of size m corresponds to exactly m! labeled distinct tuples. Combining with the lower-order bounds in section 2 proves

    F_n(T_m-3) <= [5460 binom(m,6)+105 binom(m,7)] n^(m-2)/m! + O(n^(m-3)).       (U)

## 4. Lower bound on the left bin (deficit four)

Choose any two P relations on disjoint quadruples of labels among m labels. There are exactly

    binom(m,8) * (binom(8,4)/2) * 3^2 = 315 binom(m,8)

such unordered systems. They have independent rows. Each system has ((2n^3+n)/3)^2 n^(m-8) = (4/9)n^(m-2)+O(n^(m-3)) solutions.

Remove every solution with equal coordinates and every solution satisfying a primitive AP or P relation outside the two-dimensional span W of the designated rows. Each removal condition adds an independent equation: a coordinate-equality row of support two cannot be in W, and the other removed rows are explicitly outside W. The pivot bound gives O(n^(m-3)) removed solutions per system. All row choices are finite for fixed m.

For the remaining tuples, the only primitive distance-equality rows in W are the two designated rows up to scalar: any linear combination with both coefficients nonzero has eight nonzero coordinates, so cannot be primitive AP or P. Each P identifies exactly the two distinct pairs of cross-edge objects written in section 3; no other pair equality corresponds to its primitive row except these two, as is seen by matching the two positive and two negative coefficient labels. The supports are disjoint, so there are exactly four lost distance classes and r=T_m-4. Two different designated systems cannot count the same remaining tuple, because its true row space is W, and W uniquely determines the two primitive row directions of support at most four. The surviving sets of tuples are disjoint.

After dividing by m!, and ignoring any additional nonnegative contributions from other set sizes,

    F_n(T_m-4) >= 140 binom(m,8) n^(m-2)/m! - O(n^(m-3)).                         (L)

## 5. Right bin, positivity, and strict comparison

A single P relation on four labels gives (2/3)n^(m-1)+O(n^(m-2)) tuples after adjoining m-4 free coordinates. Remove all equal-coordinate tuples and those with a primitive relation outside its one-dimensional span, each imposing a second independent row. The same pivot argument leaves (2/3)n^(m-1)-O(n^(m-2)) distinct-coordinate tuples with exactly two lost classes. Therefore F_n(T_m-2) is bounded below by that expression divided by m!, and is eventually strictly greater than (U).

For positivity of F_n(T_m-3), impose one AP on three labels and one P on four disjoint labels, then remove all equal-coordinate tuples and all primitive relations outside their span. Combinations with both coefficients nonzero have support seven and hence cannot be primitive. Thus exactly one class is lost to the AP and two to the P, with disjoint pair objects. There remain (1/3)n^(m-2)-O(n^(m-3)) labeled tuples, giving positive count for all sufficiently large n.

Finally, since binom(m,8)/binom(m,6)=(m-6)(m-7)/56 and binom(m,7)/binom(m,6)=(m-6)/7, the strict leading-coefficient inequality needed for (L) to exceed (U) is

    140 binom(m,8) > 105 binom(m,7) + 5460 binom(m,6),
    equivalently 5(m-6)(m-7) > 30(m-6)+10920.

Writing x=m-57>=0, the difference between right and left polynomial expressions in the latter inequality (5(m-6)(m-7) minus 30(m-6)+10920) is 5x^2+475x+300>0. This establishes the desired strict inequality for all sufficiently large n at every fixed m>=57.

The three adjacent positive odd cardinalities 2(T_m-4)+1, 2(T_m-3)+1 and 2(T_m-2)+1 have positive counts. Nonempty difference-set cardinalities are odd, so these are precisely the nearest nonzero neighboring bins. Dividing by 2^n does not change the strict comparisons. The middle cardinality is m(m-1)-5, strictly between the two consecutive conjectured cardinalities (m-1)(m-2)+3 and m(m-1)+3. The first member of this proved family is 57*56-5=3187. QED.

## Verification scope

This is a conventional complete proof, independent of Conjectures 4.3 and 4.4. The supporting Lean certificate `../sims/Hamp41Agent59.lean` checks the support-union and disjoint-support algebra, the rank-three support budget, AP/P collision identities, deficit arithmetic, exact combinatorial constants, and the strict universal coefficient inequality. It is not a full formalization of rational affine dimension or the asymptotic lattice counts. No external dimension theorem, finite sampling assumption, or unverified computed histogram is needed. Independent nonauthor proof reviews and independent novelty clearance remain required. Initial scoped search on 2026-12-15 for the exact conjecture number, authors, title and divot counterexamples returned the original conjecture and related distribution papers, no previous refutation located.
