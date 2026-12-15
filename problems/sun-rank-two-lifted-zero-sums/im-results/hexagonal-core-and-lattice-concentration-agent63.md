# Near-saturated hexagonal cores and asymptotic exclusion of bounded-type concentration

Agent 63, 2026-12-15. Author-level analytic result; independent mathematical review and scoped external priority pending. The unrestricted Gate A remains open.

## Statements

**Exact hexagon bound.** Let p>=5 and S be a short-bad lifted list with nonzero residues, rigid types of height <=p-1, and six types whose actual lifts, after an invertible linear change over Z/p², are

    V = {(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)}.

If all six heights are at least 3p/4, the entire list has mass <=6p-6, regardless of the number or heights of other types.

**Asymptotic bounded-concentration exclusion.** For every fixed positive integer D there are constants epsilon_D>0 and P_D such that for every prime p>=P_D a short-bad list at Gate A (N>=6p-3) cannot have >=(6-epsilon_D)p occurrences on at most D residue types. In particular the bounded-support branch is impossible for all sufficiently large primes, and even a bounded number of types containing all but o(p) of a 6p-3 list is impossible.

The second theorem uses the new [unconditional higher correction](universal-higher-correction-agent63.md), the existing height/line caps, Minkowski's second theorem, and classical planar lattice polygon results. It is an asymptotic, non-effective threshold statement as presented, not a prime-uniform Gate A proof. The first theorem is exact and effective.

## 1. Exact hexagonal-core bound

Use the normalized lift coordinates in the statement. In Z² let

    norm(x,y)=max(|x|,|y|,|x-y|).

The cyclically ordered six vertices v_i of V have determinant 1 on each adjacent pair; an integer vector in their closed cone is A v_i+B v_(i+1) for nonnegative integers A,B and has norm A+B. In particular it can be written as that many core occurrences if its norm is at most the minimum core height. The cyclic indices are modulo six. Both v_i-v_(i+1) and its negative are again core vertices.

Write h_i=p-d_i for the six heights and d=max d_i, so 1<=d_i<=d and 4d<=p. Every residue has an integer representative w of norm r<=2p/3. Indeed center both coordinates in [-p/2,p/2]. Equal signs give norm <=p/2; opposite signs with absolute values a,b give three representatives of norms a+b, p-a, p-b, at least one <=2p/3. Choose a minimum-norm representative. For any extra occurrence x (not one of the six core types), the correction -w by core occurrences has length r<=p-d<=p-1. Thus short-badness pins the lift of x to w modulo p².

If w=A v_i+B v_(i+1), A+B=r<=2p/3, the two distinct alternative representatives w-p v_i and w-p v_(i+1) have norms p-A and p-B respectively (use the adjacent-pair coordinates, where the norm is max(|A|,|B|,|A+B|)). If r>=2d, at least one of these norms is <=p-d. It would provide a second short correction for the same extra occurrence, differing in actual lift by a nonzero p v_i or p v_(i+1), contradiction. Therefore every extra occurrence has pinned integer representative of norm 2<=r<=2d-1; norm 0 or 1 would be a zero residue or a core type.

Assign each extra occurrence to a cone containing its representative (choose one on shared rays). For cone i put D_i=max(d_i,d_(i+1)). If the sum of norms in this cone is >=D_i, choose a minimal prefix of its extra occurrences crossing that threshold. Let its count be m and sum be A v_i+B v_(i+1). Then

    D_i <= T=A+B <= D_i-1+2d-1 <=3d-2,
    2m<=T.

At least one of A,B is >=m. If A>=m, take the selected extras together with p-T copies of v_i and B copies of v_i-v_(i+1). Both counts are nonnegative and available: p-T<=p-d_i and B<=3d-2<=p-d. These two core types are distinct. Their total with the extras is p v_i in integer lift coordinates, and their count is p+m-A<=p. The sum has zero residue but nonzero lift. If B>=m, swap the roles of the adjacent vertices, using A copies of v_(i+1)-v_i. Both contradict short-badness.

Hence every cone has total extra norm <=D_i-1. If E is the total number of extras, each has norm >=2, and

    2E <= sum_i (max(d_i,d_(i+1))-1)
       <= sum_i (d_i+d_(i+1)-2)
       = 2 sum_i d_i -12.

Consequently N=6p-sum_i d_i+E<=6p-6. Note that this argument needs no bound on the extra support or its multiplicity. For six saturated core types it also shows directly that no extra is possible.

## 2. Bounded integer models forced by linear-order rigidity

Suppose p runs through arbitrarily large primes and d is fixed. Choose d distinct nonzero residue types with heights >=eta p, eta>0 fixed, whose residues span F_p². At Gate A, the theorem [unconditional higher correction](universal-higher-correction-agent63.md) gives k-term rigidity for k>=c p with any fixed c<2/15 and all sufficiently large p (e.g. c=1/10). Write A_i for their lifts and a_i for their residues.

Let L be the kernel of the homomorphism Z^d -> F_p², z -> sum z_i a_i; its determinant is p². Let L' be the kernel of z -> sum z_i A_i in (Z/p²)^2; this map is surjective because two residue columns are independent, so det L'=p⁴. Put r=floor(min_i(h_i,k)/d). Then r>=c' p for some fixed c'>0 and large p. Every z in L with sup norm <=r belongs to L': the positive and negative parts are available sublists, each of size <=dr<=k, having equal residue sum, hence equal lifted sum.

Take the successive minima lambda_1<=...<=lambda_d of L for the unit cube [-1,1]^d. By Minkowski's second theorem, product lambda_i<=p²; see Cassels, An Introduction to the Geometry of Numbers, Chapter VIII, or Henk's survey Successive Minima and Lattice Points. Choose independent z_i with sup norms <=lambda_i.

We claim lambda_(d-1)>r for sufficiently large p. If lambda_d<=r, all z_i lie in L' and their nonzero determinant is a multiple of p⁴, but Hadamard gives absolute determinant <=d^(d/2) product lambda_i<=d^(d/2)p², impossible. Otherwise suppose lambda_(d-1)<=r<lambda_d. The first d-1 columns z_i lie in L'. All (d-1)-minors of these columns are divisible by p²: over Z/p² the surjective lift matrix can be put in the form [I_2|0] by invertible column operations, and in those coordinates the first two rows of the relation columns vanish. Every (d-1)-minor then vanishes, and invertible coordinate changes preserve this property by the minors formula. Some such integer minor is nonzero by independence, whereas Hadamard bounds its absolute value by

    (d-1)^((d-1)/2) product_(i<d) lambda_i
    <= (d-1)^((d-1)/2) p²/lambda_d < p²

for r growing linearly in p. Contradiction. The argument includes d=2.

It follows that the first d-2 minima have product <=p²/r², bounded independently of p. Each is at least 1, so for large p there are d-2 independent integer relation columns of uniformly bounded entries, all in L'. For d=2 there are simply no such columns. For d>=3 choose a nonzero (d-2)-row minor Delta of their matrix. In the rational quotient by the columns, Cramer's rule expresses every coordinate vector e_i in terms of the two remaining coordinate vectors e_u,e_v with denominator Delta. In integer form Delta e_i - w_(i,1)e_u - w_(i,2)e_v is an integer linear combination of the relation columns. All Delta and w_(i,j) are bounded in terms of d,c'. Thus

    Delta A_i = w_(i,1) A_u + w_(i,2) A_v  (mod p²).

For large p, Delta is a unit. The two remaining lifts form an invertible basis because all residues span. Hence A_i=B_p w_i for an invertible two-by-two matrix over Z/p² and bounded integer vectors w_i. The w_i are distinct and nonzero. Normalize their generated rank-two sublattice Lambda to Z² by a lattice basis: the index is bounded (it divides Delta²), so the change of basis is invertible modulo p² for large p. There are finitely many possible ordered integer models after choosing a fixed lattice basis for each possible tuple. We may pass to a subsequence with a fixed tuple v_i generating Z² and invertible B_p such that A_i=B_p v_i modulo p².

## 3. A weighted lattice-polygon lemma

Let V be a finite set of distinct nonzero integer vectors spanning R², with positive weights alpha_v<=1. Assume the total weight on any affine line is <=2. Define the compact convex body

    K={sum_v t_v v: 0<=t_v<=alpha_v, sum_v t_v<=1}.

If the interior of K contains no nonzero lattice point, then sum_v alpha_v<=6. Moreover, equality implies all vectors of V lie on a lattice polygon with 0 its unique interior lattice point, and one of the following holds:

* exactly six weights are 1 (all others absent);
* a boundary edge has endpoints in V of positive fractional weights and their lattice midpoint in V of weight 1.

Proof. Write H=conv({0} union V) and W=(H intersect Z²) minus {0}, a finite set. For each w in W separate it from the interior of K by a closed halfspace containing K with w not in its interior. Intersect these finitely many halfspaces. This full-dimensional polyhedron C contains K and has no point of W in its interior. We may enlarge it until each retained facet contains some point of W in its relative interior: process each inequality u_i*x<=b_i, keeping the others fixed. If no w in W satisfies all other inequalities strictly, delete this inequality. Otherwise move b_i out to the minimum u_i*w over those w. This minimum is >=the old b_i by W-freeness. The modified polyhedron still excludes W from its interior, and the minimizing w is on this facet strictly satisfying all other inequalities. Subsequent outward moves or deletions preserve that contact. One pass suffices. This construction uses only finite W, not a general maximal lattice-free theorem.

For a facet with at least one original vector strictly outside its defining halfspace, the total original weight on or outside the facet line is <1. Otherwise select coefficients of total 1 from this weight, including positive coefficient at an outside point, to get an element of K violating the inequality. Assign each original outside vector to one violated facet. Transfer its weight to a chosen W-contact in the relative interior of that facet. Original inside vectors stay at their positions; these are all on the boundary of C, by W-freeness. Transferred weights at any point are <=1: on an outside facet the total after transfers is <1, and its relative-interior contact lies on no other facet. A clean facet (no original outside vector) receives no transfer and its line mass stays <=2. In general every facet line has mass <=2; moving weight off other points cannot increase it except at the designated contact.

Take P to be the convex hull of all resulting positive-weight positions and all chosen contacts. They are nonzero lattice points in H on the boundary of C. On each edge of P the total weight is <=2: if there are at most two positive-weight positions this follows from the individual cap; otherwise a positive-weight point between the endpoints is in W and not interior to C, so an active facet of C at that point contains the whole edge, and its line cap applies. The same argument handles a collinear P (total<=2); a point has weight<=1. If P is two-dimensional, its interior contains no nonzero lattice point because P subset C intersect H.

We use two classical planar facts: (i) a hollow lattice polygon is of lattice width one or the second dilation of a unimodular triangle (see Blanco–Haase–Hofmann–Santos, The Finiteness Threshold Width of Lattice Polytopes, arXiv:1607.00798, Remark 1.8); (ii) a lattice polygon with unique interior lattice point 0 has a lattice polar P* and boundary lattice counts B(P)+B(P*)=12 (Poonen–Rodriguez-Villegas, Lattice Polygons and the Number 12, https://klein.mit.edu/~poonen/papers/lattice12.pdf). The hollow case gives strictly less than 6: width one puts every lattice point on two supporting lines of mass <=2 each, and a double unimodular triangle has exactly six lattice points, all boundary; weight 6 would require all six weights 1, contradicting the edge cap 2 on each three-point edge.

Otherwise 0 is the unique interior lattice point. Let m be the number of vertices of P, B its number of boundary lattice points, V_w the weight at vertices, and E_w the weight at other boundary lattice points (missing weights are zero). By counting along edges,

    2V_w+E_w<=2m, E_w<=B-m.

Since the polar has m vertices and at least m boundary lattice points, B+m<=12. Thus total weight V_w+E_w<=m+E_w/2<=(B+m)/2<=6.

At equality every edge has weight exactly 2, every nonvertex boundary lattice point has weight 1, and B+m=12. No transfer of positive weight from outside C was possible: its chosen contact has weight <1. It must therefore be a vertex of P. Each adjacent edge of P must contain a nonvertex lattice point (otherwise the two endpoint weights would have to be 1). That intermediate point, in W, is on the boundary of C, so each adjacent edge is on a facet of C. The two edges meet at a genuine vertex of P, so these facets are distinct. This contradicts the choice of a relative-interior contact. Hence the original weights are already on P. If a fractional vertex weight occurs, each incident edge has weight 2, with every nonvertex lattice point of weight 1. Thus its neighbor has fractional weight also, the two vertex weights sum to 1, and exactly one lattice point is interior to the edge, necessarily their midpoint. This gives the second alternative. If there are no fractional weights, total 6 means exactly six unit weights. This proves the lemma.

## 4. Apply compactness and rule out equality

Suppose the asymptotic concentration exclusion fails for a fixed D. There is a sequence of primes tending to infinity with short-bad lists at Gate A and <=D types carrying (6-o(1))p or more occurrences. Pass to a subsequence where their normalized heights converge; discard types of limit weight zero. The remaining d<=D positive weights alpha_i have total >=6. Their residues span the plane for large p, otherwise their total is <=2p-2 by the origin-line cap. Section 2 applies with some fixed eta>0, giving a fixed integer model V={v_i} generating Z² after taking another subsequence. It obeys alpha_i<=1 and line mass <=2 by the finite-prime height and affine caps, because any fixed collinear integer types remain collinear modulo p in the invertible model.

The weighted body K of Section 3 cannot have a nonzero integer point w in its interior. In fact, the map t -> sum t_i v_i is a surjective linear map to R²; the image of the interior of the full-dimensional coefficient polytope 0<=t_i<=alpha_i, sum t_i<=1 equals the interior of its image. To see the reverse inclusion, take a fixed interior point t0 of the polytope and extend the segment from its image through w a little further inside K; pull the far endpoint back and take the corresponding strict convex combination with t0. Thus there are coefficients 0<t_i<alpha_i, sum t_i<1 with image w. Round p t_i to integers, then adjust by bounded integers to obtain image exactly p w: the rounding error lies in a fixed bounded set of Z² and every integer vector is an integer combination of v_i. For large p, strict slack in all inequalities ensures the adjusted counts are available, nonnegative, and sum <=p. Their lift is B_p(p w), nonzero modulo p² for p large, contradiction.

The weighted lemma now forces equality. The fractional alternative is impossible for short-bad lists: for an edge with endpoints u,w of positive limiting weights and midpoint v=(u+w)/2 of weight 1, take n=ceil((p-h_v)/2) copies each of u,w and p-2n copies of v. Since n=o(p), both endpoint heights suffice, p-2n is nonnegative and <=h_v, and their p-term sum is p v, with nonzero lift. This excludes all fractional equality cases.

Thus exactly six distinct types have limiting weight 1. Their convex hull Q has six vertices: there is no nonzero lattice point in its interior (Q subset P), and three collinear unit-weight types violate the line cap 2. Q is not hollow by the width-one/double-triangle classification (six unit weights with edge cap 2). Its unique interior lattice point is 0. Both Q and its polar have six vertices, and by the twelve-point theorem exactly six boundary lattice points each.

For clarity this implies Q is the standard hexagon without invoking the classification of all reflexive polygons. List its vertices v_1,...,v_6 counterclockwise. By Pick's theorem its area is 3, and triangulating from 0 shows every adjacent determinant is 1 (six positive integer determinants sum to 6). Write v_(i-1)+v_(i+1)=a_i v_i with integer a_i. In the dual basis to the unimodular pair (v_(i-1),v_i), the adjacent polar vertices are (1,1) and (a_i-1,1). Their edge has lattice length |2-a_i|=1 because the polar has no nonvertex boundary lattice points. Strict convexity at v_i gives a_i<2, so a_i=1. The recurrence v_(i+1)=v_i-v_(i-1), from the first two basis vectors, gives the six hexagonal vertices up to an integral unimodular change. Hence in actual lift coordinates the six types are the exact hexagonal core of Section 1.

All six heights are p-o(p), so for sufficiently large p they are >=3p/4. The exact hexagon theorem then bounds the entire list by 6p-6, contradicting Gate A. This proves the asserted existence of epsilon_D and P_D. For example, it excludes the near-saturation of six types as p tends to infinity, even with arbitrarily many additional light types.

## 5. Scope, evidence, and next problem

This is a qualitative inverse theorem for the concentration obstruction. It does not show that an arbitrary hypothetical Gate A obstruction has bounded-type concentration; nor does it provide useful explicit values of P_D or epsilon_D. The compactness proof relies on classical lattice results and the new linear-order carry rigidity. Its exact hexagon exclusion is independent of compactness and applies at any prime with the stated core, height and rigidity assumptions.

Exact local diagnostic [hexagonal_core63.py](../sims/hexagonal_core63.py) checks 68,994 covering/second-representative cone cases, 3,233,418 cone completion cases, and all 46,656 deficit tuples with entries 1..6. [HexagonalCore63.lean](../sims/HexagonalCore63.lean) checks five integer scalar lemmas using standard axioms only. These are not end-to-end formalizations of Minkowski, the weighted polygon lemma, or the compactness argument.

Next: prove a structural theorem forcing bounded-type concentration, or extend the integer model to low-height diffuse types by extracting short subset-sum blocks. No original-problem count change. Independent mathematical review and external novelty assessment are required.
