# Sparse-star representation and exact higher weights in large dimensions

**Current scope (4 December 2026).** The [complete coordinate-splitting hierarchy](coordinate-splitting-weight-hierarchy-agent30.md) now gives every support-weight value, including all formerly open fourth-weight dimensions. This note is retained for its proof and stronger structural/equality assertions in the stated ranges; numerical value frontiers below are historical. The unrestricted circuit and all-minimizer classifications remain separate open questions.

Agent 30, 1 December 2026. **Candidate theorem**, uniform for all nonzero real Huang coordinate weights. This advances both the original circuit problem (bounded-linear-support structural reduction) and the companion generalized-weight problem. Independent review and novelty assessment pending.

## Main results

Let A be the weighted Huang matrix on Q_n, satisfying A²=lambda² I with lambda²=sum of squared coordinate weights. For ε in {−1,+1}, define the star eigenvector s_z at vertex z by

    s_z(z)=ελambda,   s_z(x)=A_xz if x is a neighbor of z,
    s_z(x)=0 otherwise.

It is an εlambda-eigenvector, by A²=lambda²I, and its support is the closed neighborhood of z.

**Sparse-star theorem.** For every integer K≥1 and

    n ≥ max(112K, 2K²+K),

any subspace of the εlambda-eigenspace whose union support has size at most Kn is contained in the span of at most K star eigenvectors.

**Higher-weight corollary.** For every integer r≥2 and n≥max(112r,2r²+r),

    d_r(n) = rn − C(r,2)+1.

Moreover every r-dimensional minimizing subspace is the span of r distinct star eigenvectors whose centers are contained in one closed star of Q_n, and every such span minimizes. In particular this gives the exact unrestricted fourth weight for n≥448 and all fixed higher ranks in sufficiently large dimensions. It does not claim smaller dimensions except for the separate [rank-three result](exact-third-weight-agent30.md).

## 1. A dense parity-graph lemma with bounded nonadjacent codegrees

For a parity set E, let G join its pairs at cube distance two. Write t=|E|, m=|E(G)|, q=C(t,2)−m, h=number of triangles, and p=max_z |E∩N(z)|, with z of the other parity and N(z) the open cube neighborhood.

Every distance-two edge has two common opposite cube neighbors, and every distance-two triangle has exactly one common opposite cube neighbor. (Translate one triangle vertex to zero; the other two are intersecting two-subsets with one common coordinate.) Consequently

    3h = sum_z 3 C(|E∩N(z)|,3)
       ≤ (p−2) sum_z C(|E∩N(z)|,2)
       = 2(p−2)m.

Nonadjacent distinct vertices of G are at cube distance at least four and have at most six common G-neighbors: at distance four these are obtained by flipping any two of their four differing coordinates, and at greater distance there are none. Counting the neighbor pairs of each G-vertex, the adjacent pairs count 3h and the nonadjacent pairs count at most 6q. Hence

    3h ≥ sum_x C(deg_G(x),2) − 6q
       ≥ 2m²/t − m − 6q.

For m>0 comparison gives

    p ≥ m/t + 3/2 − 3q/m.                                  (1)

This improves the usefulness of triangle counting at medium density; it does not require the parity set to be a projection basis.

## 2. A low-support eigenvector-valued map has a nearly full star class

Regard the given subspace as the image of a linear map F from a finite-dimensional real coefficient space into the εlambda-eigenspace. At each vertex x write F_x for the coordinate functional (zero if inactive). We allow the map to cease being injective while subtracting stars. Let E be its active vertices on one fixed parity, O those on the other, t=|E|. The eigenvector equation implies O⊆N(E), and every z∈N(E)\O has at least two active neighbors in E, since a single nonzero term with a nonzero edge coefficient cannot vanish identically.

For the distance-two graph on E as above,

    |N(E)| ≥ nt−2m,     |N(E)\O| ≤ 2m,

because sum_z C(|E∩N(z)|,2)=2m, and the total incidence count is nt. Thus

    |O| ≥ nt−4m.                                           (2)

Suppose t≤Kn/2, |O|≤Kn+K, and t≥4K. From (2), |O|≤2Kn, so m≥nt/8>0; also q/m≤4t/n≤2K. By (1),

    p ≥ n/8+3/2−6K > 7K,

where the final inequality uses n≥112K. Choose z with |E∩N(z)|=p.

For each of the n vertices x in N(z), define the normalized functional L_x=F_x/A_xz, including zero labels for inactive vertices. Each pair x,y of these neighbors has a unique other common neighbor w≠z, and the map from pairs to such w is bijective onto vertices at distance two from z. The A² identity gives

    A_wx A_xz = −A_wy A_yz ≠ 0.

If w has no E-neighbor outside N(z), its eigenvector equation expresses εlambda F_w as this nonzero scalar times L_x−L_y. Thus whenever the labels differ, either w belongs to O or w has an E-neighbor outside N(z). An outside E-vertex is at odd distance at least three from z; it is adjacent to at most three such w (exactly the three pairs of its differing coordinates if its distance is three, zero otherwise). The number of unequal label pairs is therefore at most

    B=|O|+3t ≤ (7/2)Kn.

If M is the largest multiplicity of a label, the unequal-pair count is at least n(n−M)/2, since the sum of squared class sizes is at most Mn. Hence M≥n−7K. Such a maximal class cannot have zero label: that would leave p≤7K, contrary to our choice. Let L be the nonzero functional of this class.

Subtract L s_z from the entire map F. The result remains eigenvector-valued. On the fixed parity it annihilates all M members of the class, and can activate at most n−M other members of N(z), without affecting vertices outside N(z). Thus its new t is at most t−(2M−n)≤t−n+14K≤t−n/2. On the opposite parity the only changed vertex is z, so |O| increases by at most one.

## 3. Iterate and count exclusive star vertices

Initially choose the smaller parity of the union support, so t≤Kn/2, |O|≤Kn. Repeatedly perform the step in §2 while t≥4K. After a successful steps, t≤Kn/2−an/2, so a≤K, and |O|≤Kn+a≤Kn+K. Thus the hypotheses persist and the process terminates in at most K steps with t<4K.

The residual eigenvector-valued map is determined by its coordinates on the fixed parity. It is the sum of star eigenvectors centered at its active fixed-parity vertices, multiplied by their coordinate functionals divided by εlambda; this matches the map on that parity, hence everywhere by the eigenvector equation. Reversing the subtraction steps therefore represents F as a sum of at most K+(4K−1)=5K−1 stars with functional coefficients. Combine repetitions and discard identically zero coefficients. Let k be the remaining distinct centers.

Any two distinct closed cube stars intersect in at most two vertices (distance one gives the two centers, distance two gives the two common neighbors, greater distance gives none). Each star thus has at least n+1−2(k−1) vertices exclusive to it. Its coefficient functional is nonzero, and its eigenvector value at every such vertex is nonzero, so every exclusive vertex belongs to the original union support. Consequently

    |supp(F)| ≥ k(n+3−2k).

If k≥K+1, put j=k−K in [1,4K−1]. The inequality k(n+3−2k)>Kn is equivalent to

    n > 2j+4K−3 + (2K²−3K)/j.

For K≥2 the right side is convex in j and has maximum at an endpoint, bounded by the maximum of 2K²+K−1 and 13K. For K=1 it is increasing and less than 7 on the allowed interval. Our lower bound on n makes the inequality strict in every case, contradicting |supp(F)|≤Kn. Hence k≤K, proving the sparse-star theorem. Distinct stars in this range are linearly independent because each has an exclusive vertex.

## 4. Small closed-neighborhood isoperimetric equality

For completeness the precise equality fact needed below follows from Harper's theorem and an elementary parity induction. Write N[S] for the closed neighborhood in Q_d. For 1≤s≤d+1, Harper gives

    min_(|S|=s) |N[S]| = ds−C(s,2)+1.

We claim equality holds exactly when S is contained in a single closed star.

The assertion is immediate for d=1,2 by inspection (and for s=1 in any d). For the induction, split S into parity parts A,B of sizes a,b. If both are nonempty, a,b≤d. Deleting a fixed bit identifies the open neighborhood of any parity set of size c≤d with a closed neighborhood in Q_(d−1); Harper therefore bounds its size below by dc−C(c+1,2)+1. The two opposite neighborhoods N(A),N(B) lie in different parities. It follows that

    |N[S]| = |A∪N(B)|+|B∪N(A)|
            ≥ d(a+b)−C(a+1,2)−C(b+1,2)+2
            = ds−C(s,2)+1+(a−1)(b−1).

Equality forces a=1 or b=1 and A⊆N(B), B⊆N(A). Thus the larger parity part consists of neighbors of the singleton, as claimed.

If S is all in one parity and s≤d, delete a fixed bit and obtain T⊂Q_(d−1) of size s. The open neighborhood N(S) corresponds bijectively to N[T]. Equality |N[S]|=s+|N[T]|=ds−C(s,2)+1 makes T an equality set in dimension d−1, so it lies in a closed star by induction. Lifting that center to the opposite parity of Q_d places all of S in its open neighborhood.

The final possibility is a same-parity S of size d+1, d≥3. Harper's next-layer estimate for |N(S)| (in Q_(d−1), initial segment zero, all singletons and one pair) is 1+C(d,2)+(d−3). Thus

    |N[S]| ≥ C(d,2)+2d−1 > C(d,2)+d+1
            = d(d+1)−C(d+1,2)+1.

Equality is impossible. Conversely a set of s vertices all in one closed star has the stated minimum: if it contains the center, count the full first layer and the pairs incident to any of its s−1 selected directions; if it omits the center, count its s vertices, the common center, its pair-specific neighbors and the neighbors outside its s selected directions. Both counts give ds−C(s,2)+1. This proves the claimed equality characterization.

Reference for the isoperimetric formulas: L. H. Harper, Optimal numberings and isoperimetric problems on graphs, J. Combin. Theory 1 (1966), 385–393, https://doi.org/10.1016/S0021-9800(66)80059-5.

## 5. Exact higher weights and equality

For r≥2 in the stated dimension range, choose r distinct neighbors of one vertex. Their stars are independent (or simply restrict to the common parity of their centers), and their union support has size rn−C(r,2)+1. This is at most rn.

For any r-dimensional minimizing subspace the sparse-star theorem with K=r represents it using at most r stars; dimension forces exactly r, and the space is their full span. In particular there is no cancellation of union support: it is exactly the union of the r closed stars. Harper's minimum and the equality characterization in §4 give the exact value and precisely the asserted minimizing center sets.

This establishes every fixed rank r for all sufficiently large n, indeed uniformly whenever r≥2, 112r≤n and 2r²+r≤n. The threshold is sufficient, not claimed sharp. The sparse-star representation also reduces all original circuit supports of size ≤Kn in these dimensions to combinations of at most K star eigenvectors; a complete classification of such combinations and arbitrary larger supports remains a further problem.
