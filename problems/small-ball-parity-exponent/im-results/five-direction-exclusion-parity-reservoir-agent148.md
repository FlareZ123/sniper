# Bounded parity reservoirs and exclusion of five abundant directions

Agent 148, 2026-12-15. Author-level partial theorem, independent review and external novelty assessment pending. Builds on [directional variance](directional-pair-variance-agent148.md), [critical cosets](critical-even-coset-agent148.md) and [FCC exclusion](fcc-exclusion-abundant-directions-agent148.md). The unrestricted original exponent remains open.

**Result.** In dimension three any faster-than-half sequence has at most 1, 3, or 4 abundant projective limiting directions according as its abundant lattice has rank 1, 2, or 3. This improves the previous 1,3,5 bound. The proof uses a general bounded-reservoir argument that also excludes any fully concentrated critical even coset having two distinct orthogonal support-anchor planes.

## 1. Parity reservoirs eliminate incompatible anchor planes

Let an even-n sequence be fully contained in shrinking caps around a fixed finite set S of abundant projective directions. Each cap has count tending to infinity; positive empirical mass is not required. Let L=span_Z S be discrete, and pass to fixed cap parities p in F_2^|S|. Write x for the corresponding residue in L/2L. Suppose two distinct orthogonal support pairs (a,b), (c,d) represent x and their planes E_1,E_2 are distinct.

For each parity vector q whose support sum vanishes in L/2L, choose once and for all a finite signed word of limiting support directions with total sum zero and counts congruent to q. Such a word exists: start with one copy per odd coordinate, and implement the negative of that sum by pairs of signed support vectors since the sum belongs to 2L. There are finitely many q. Let B>=2 be an upper bound on the lengths of the chosen words.

Choose a common bounded core C with at least 2B+2 labels in each cap and count parity p in each cap (for example 2B+2 or 2B+3). Abundance makes this possible. All other labels have even cap counts; fix a tangent minimum-cost matching within each cap, with ordinary difference variance T tending to zero. Call a nonempty signed word on distinct labels of C *zero-limit* if the corresponding signed sum of cap centers is zero. Let W be the finite set of all such words of size <=B; their actual norms tend to zero uniformly because core size is bounded. Write M for their maximum norm, or zero if none.

For every word W in this universe, and for either anchor type, we can decompose the same core C into:
- two literal unit anchor labels of the chosen type, disjoint from W;
- the specified word W;
- one further chosen zero-limit parity-correction word of length <=B, if nonempty;
- all remaining labels paired within their own caps as zero-limit two-label words.

Indeed remove W and the two anchors. The remaining parity sum in L/2L vanishes: the original class is x, each anchor type represents x, and W has class zero. Use the fixed parity-correcting word for that remaining parity. The capacity bound 2B+2 ensures enough labels in every cap, even after W and the anchors are removed. All residual counts are even, so the pairs complete the decomposition. Every word used is in the same universe W. We may also form such a decomposition without specifying a word.

Suppose the full probability is <=2^(-(1/2+eta)n). Each decomposition has n/2-O(1) free common word signs including ordinary pairs, and its total compressed variance T_D<=T+|C|M^2. The conditional success fraction is exponentially small, uniformly over the finitely many decompositions. The anchor variance bound gives

    sum_j ||projection_(E_D) w_j||^2 <= O(T_D^2),

where E_D is the actual anchor plane and the sum includes all ordinary and core words. If T_D=0, every tuple has a good anchor completion, contradiction. Both actual anchor planes converge to their distinct limiting planes; the sums of their projection operators are uniformly positive definite when one plane of each type is chosen. For each W in the universe, choose decompositions of both types containing W. Its two projected norms are O(T+M^2), so its full norm is O(T+M^2). Taking the maximum gives M<=K(T+M^2) for a uniform constant K. Since M tends to zero, M<=2KT eventually. Thus all T_D=T+O(T^2). If T=0, M=0 gives the impossible zero-variance case. If T>0, apply the same incompatible-plane argument to the shared ordinary pair differences to get T=O(T^2), impossible as T tends to zero.

This proves the claim without any special parity pattern, common signed endpoint, or cycle of zero-word relations. It recovers the no-outlier FCC exclusion by a different argument. It also excludes, for example, the critical lattice of the earlier classification with D=x+y and x=y>0 whenever both lateral directions c-a,c-b are abundant: the pairs (a,b) and (c-a,c-b) are orthogonal with the same residue and distinct planes. The method generalizes to d-1 orthonormal anchors and two distinct limiting anchor hyperplanes in higher dimension whenever a near-complete pairing with T=o(1) is available.

## 2. A tetrahedral covering-radius calculation

We need an exact classification of the remaining five-unit-direction rank-three lattices at high covering radius. Use the reduced basis notation from the FCC proof: shortest g1 length a, projection lattice basis p=(b,0), q=(x,c), 0<=x<=b/2, A=a^2, B=b^2, C=c^2. If rho(L)>=1/sqrt(2), then A+B+C>=2, B>=3A/4, C>=3B/4, A,B,C<=1. Only projective nonzero projections p,q,q-p can have unit lifts.

First consider the case that p,q both have two unit lifts. Their respective absolute axial coordinates are m_1 a/2,m_2 a/2, positive integer multiples of a/2, since their two lifts differ by an integer multiple of g1. The identities

    B=1-m_1^2 A/4,    C+x^2=1-m_2^2 A/4

and A+B+C>=2 force m_1^2+m_2^2<=4, so both m_i=1. Choose lifts g2,g3 with axial coordinate +a/2, and put D=b x. The Gram matrix in the basis g1,g2,g3 is

    G = [ A,   A/2,    A/2
          A/2, 1,      A/4+D
          A/2, A/4+D,  1 ].

Here 0<A<=1, 0<=D<=(1-A/4)/2. We claim high covering radius forces D=A/4.

For any lattice basis u,v,w, its fundamental parallelepiped is triangulated by the six tetrahedra with vertices 0, first basis vector, sum of first two, sum of all three, for all permutations. If H is the 3x3 Gram matrix of the three nonzero vertices of a tetrahedron and h is its diagonal vector, its squared circumradius is h^T H^(-1) h /4. Every point in a tetrahedron is within its circumradius of at least one vertex: the barycentric weighted average of squared distances to the vertices equals radius^2 minus the squared distance to the circumcenter. Hence rho(L)^2 is bounded by the maximum of the six squared circumradii for any such basis. The basis need not be a Delaunay basis and its circumcenters need not lie inside its tetrahedra.

When D<=A/4 use the unimodular basis

    u=g2, v=g1-g2, w=-g3.

The six permutations give three distinct squared circumradii (each occurs twice). Instead of the radii, list 1/2 minus each:
    
    (A-2)(A-4D)/(4(A+4D-4)),
    (A-4D)(A+4D)/(16A),
    (A-2)(A+4D)/(4(A-4D-4)).

All are strictly positive if D<A/4. The denominators A+4D-4 and A-4D-4 are negative on the stated domain. When D>=A/4 use the unimodular basis

    u=-g1, v=g1-g2, w=g2-g3.

The corresponding two distinct differences 1/2 minus the squared radius are

    (A-2)(A+4D)/(4(A-4D-4)),
    (A-4D)/(2(A-4D-4)).

Both are strictly positive if D>A/4. Thus high covering radius implies D=A/4 as claimed.

At D=A/4, the small-D basis has four tetrahedra of squared circumradius 1/2, and the other two have squared circumradius (A^2-2A+4)/8<1/2. Their equality circumcenters in coordinates of g1,g2,g3 are:
    
    permutations (u,v,w), (u,w,v): (1/2, 1/2,-1/2)
    permutations (v,w,u), (w,v,u): (1/2,-1/2,-1/2).

These follow by solving the three linear equal-distance equations 2<c,vertex>=||vertex||^2. All four centers are congruent modulo L. Since the covering radius is at least 1/sqrt(2), it is exactly 1/sqrt(2). Any deepest point must be one of the listed centers modulo L, by the barycentric radius identity; consequently **the deepest residue modulo 2L is unique**, represented by g1+g2+g3. The displayed radius identities follow by substitution into h^T adj(H)h/(4 det H). Their exact polynomial cross-multiplications and center coordinates are checked in the companion certificate; see Section 5.

## 3. Exhaustion of five-direction high-covering lattices

Assume L has rank three, is generated by units, rho(L)>=1/sqrt(2), and exactly five projective unit directions (the six case was already classified and excluded).

If the axial direction has no unit, five requires two double-lift projections and one single-lift projection among p,q,q-p. The axial residues of the double projections are integer or half-integer multiples of a modulo a, and the third is their sum or difference, hence has such residue too. A single unit lift with such residue must have axial coordinate zero, since otherwise the opposite axial coordinate gives a second lift of the same norm. Its projection length is therefore one. Because ||p||<=||q||<=||q-p||, the double projections (which have lengths strictly below one) must be p,q. Section 2 gives D=A/4 and then ||q-p||^2=2-A. This exceeds one if A<1, contrary to its unit lift; if A=1 the axial direction itself has a unit, also a contradiction.

If the axial direction has a unit, then a=1/K with positive integer K. If K>=2, the earlier bound ||q-p||^2>=1 holds. In its equality case A=1/4,B=1,C=3/4,x=b/2, all three projected lengths are one, so there are at most three nonaxial directions and at most four overall. Thus five requires p,q both double and q-p absent. Apply Section 2.

It remains to exclude K=1 (a=1). Every nonzero projected vector has squared length >=3/4 by reduced lifts and shortestness of g1. A double projection has length squared exactly 3/4 with axial coordinates +/-1/2. Conversely a projection of length squared 3/4 necessarily has these lifts: reduce any lift's axial coordinate to absolute value <=1/2 and apply shortestness. If there are two double projections and no third unit lift, the ordering of projection lengths forces p,q double (otherwise all three would have length squared 3/4 and be double). Section 2 gives D=A/4, ||q-p||^2=1 and axial residue zero, so the third does have a unit lift and there are six directions, not five.

The remaining distribution is one double projection and two singles. The double is p, since its squared length is 3/4 and both singles have larger squared length. Choose lifts g2 of p at axial +1/2 and g3 of q at axial t in [0,1/2) (flip g1 orientation if needed). The unit lift of q-p has axial coordinate t-1/2, because its reduced coordinate lies in [-1/2,1/2]. The endpoint t=0 would make q-p double, so t>0. The unit conditions imply

    ||q||^2=1-t^2,  ||q-p||^2=1-(1/2-t)^2.

Their ordering gives t>=1/4. Also B=3/4 and B-2bx=t-1/4, so bx=(1-t)/2. The Gram matrix in g1,g2,g3 has diagonal one and off-diagonal entries g1·g2=1/2, g1·g3=t, g2·g3=1/2.

Use the large-D unimodular basis of Section 2 (regardless of the symbol D). Its six tetrahedra have three distinct squared radii:
    
    (t+1)/(2(2t+1)),
    (2t^2-t+1)/2,
    (2t-3)/(8(t-1)).

Their differences from 1/2 are strictly positive for 1/4<=t<1/2. This contradicts high covering radius.

We conclude that every five-direction high-covering lattice has K>=2, A=1/K^2, D=A/4 in Section 2. Its five projective units are exactly

    K g1,  g2,  g2-g1,  g3,  g3-g1.

The rank-three basis is as above, and all listed directions are unit. This is a necessary classification; no independent assertion that every possible K yields an example is needed for the exclusion.

## 4. Excluding the five-direction abundant case

If five directions are abundant, the lattice they generate has high covering radius by the previous covering criterion. It cannot be FCC with six available unit directions and only five abundant? We must address this explicitly. If L is FCC, even if only five of its six directions are abundant, the unique-deepest-hole proof still applies using the five generators: any genuine outlier a fixed distance from the *full six-direction lattice unit set* permits a strict interior signing and polynomial bound. Thus every label must approach one of those six lattice directions. The missing sixth direction may have bounded count. We treat that case below. Otherwise L has exactly five projective unit directions by the earlier <=6 classification, and all five are abundant.

For the non-FCC five-direction lattice, its unique deepest class from Section 2 excludes genuine outliers by exactly the argument of the FCC note: a fixed exceptional unit t outside the lattice unit set has 2t nonzero modulo 2L, so of the two residual residues differing by 2t at least one has distance strictly below sqrt(2), with uniform slack on a compact away-from-support set. Realize the needed lattice shift using abundant directions. Thus all labels lie in shrinking caps about the five directions. If the cap parity residue is not the deepest class, a fixed interior core and short-cap matching contradict faster decay. In the deepest class, the orthogonal pairs

    (g2, g3-g1),  (g2-g1, g3)

both have signed sum g2+g3-g1 congruent to g1+g2+g3. Their planes are distinct: if equal, the common plane contains g1,g2,g3, impossible. The parity reservoir theorem excludes this case.

For L FCC with exactly five abundant directions, the sixth cap has bounded count along the count-dichotomy subsequence (a fixed neighborhood of its center disjoint from the other five has bounded count); all labels are still uniformly close to the full six-direction unit set. There are two complete coordinate-edge pairs whose four root directions are abundant, since only one root is missing from the abundant set. Both orthogonal pairs represent the unique deepest class and have distinct anchor planes. The bounded exceptional labels in the sixth cap can be included in the common core C and not used as reservoir labels. We must verify that the bounded parity-correcting words exist on the five abundant directions after these labels are assigned signs.

Indeed fix the sign + for each exceptional label and let z be the sum of their limiting centers. The parity class of the total configuration is critical (otherwise a bounded interior core uses the exceptional labels and bounded shifts from the five generators). In the reservoir construction retain all exceptional labels in one distinguished signed word; after removing a chosen anchor pair and any zero-limit word involving only abundant labels, the remaining abundant cap parity sum plus z is zero modulo 2L. A bounded signed word of abundant labels with the required parity and limiting sum -z exists: start with one per odd remaining abundant cap and add pairs to realize the difference, which belongs to 2L. Joining it to the exceptional labels gives a zero-limit word. To make every zero-limit word compatible with both anchor types, enlarge the finite universe to include words with arbitrary subsets of the bounded exceptional labels and arbitrary signs, as well as abundant labels; for any specified word, put all exceptional labels not already in it into the parity correction with fixed signs. There are finitely many possible remaining subsets and parity patterns, since the exceptional count is bounded and fixed on a subsequence. Choose B as a uniform bound on the lengths of all these correction words (including the exceptional labels), and choose at least 2B+2 labels in each abundant cap with the original parity. After removing any zero-limit word of length <=B and either anchor pair, there are sufficient abundant labels for the appropriate correction. Every remaining label pairs within an abundant cap. The same maximum-word argument of Section 1 applies unchanged. This excludes the FCC five-abundant case as well.

Together with the previous six-abundant FCC exclusion, the strongest bound is now **at most four abundant projective directions in rank three**. The rank-one and rank-two bounds remain one and three. No original-problem count claim.

## 5. Evidence and limits

[Exact Python certificate](../sims/five_lattice148.py): all six permutations in each of the three Gram/basis families are checked by polynomial cross-multiplication on grids of six distinct values per variable. Degree at most five in each variable follows because Gram entries are affine, determinant degree <=3, adjugate degree <=2, and diagonal-quadratic numerator degree <=4; multiplying by the displayed formula denominator adds at most one degree. Repeated univariate interpolation therefore makes the 468 grid identities an exact symbolic certificate rather than sampling. The 24 affine center equations and orthogonal pair identities are similarly checked at two distinct parameter values.

[Lean core](../sims/FiveLattice148.lean): seven representative integer polynomial radius identities and the bounded reservoir count inequality, all with strict Lean 4.36.0-rc2 and compiled kernel replay. The full geometric and asymptotic proof remains conventional. The original question is unresolved; in particular the remaining <=4-direction lattices and arbitrary sublinear outliers outside unique-deepest-hole regimes need further analysis.
