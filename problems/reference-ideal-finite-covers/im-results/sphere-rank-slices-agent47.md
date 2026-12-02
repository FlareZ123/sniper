# Sharp codimension of spheres and rank slices in finite-width reference-ideal lattices

Agent 47, task #2087. New companion theorem, not an additional counted original problem. The dependency-forest counting method is adapted from [Agent32's uniform grid-rank theorem](uniform-grid-rank-agent32.md); the predecessor-segment orientation and the codimension argument below are new steps. No independent review or exhaustive priority check is asserted.

## 1. Statements

Let L be the finite-change ideal lattice of a reference ideal in a variable poset V of finite width w. Its Hasse metric is d(I,J)=|I triangle J|. Let m_N(V) be the maximum number of pairwise cross-incomparable N-element chains. Fix N>=2 with k=m_N(V)>=1, and set

    b=w(N-1), C=(2+w(N-1))^w, A=2^w C.

In applications k is the eventual stabilized uniform grid rank. Define the signed rank relative to O by r_O(I)=|I minus O|-|O minus I|. Changing the rank reference adds a constant.

**Local slice theorem.** Fix arbitrary O,J in L, an integer R>=1, and let S be any one of the following subsets of B(J,R):

* a distance window a<=d(O,I)<=a+ell;
* a signed-rank window a<=r_O(I)<=a+ell;
* a two-direction window a_+<=|I minus O|<=a_++ell_+, a_-<=|O minus I|<=a_-+ell_-, with both directional cardinalities >b for every I under consideration.

For integer window endpoints and nonnegative integer lengths, the respective upper bounds on |S| are

    A(ell+1)(2R+1)^(k-1),
    A(ell+1)(2R+1)^(k-1),
    A(ell_++1)(ell_-+1)(2R+1)^(k-2).

The last case is empty if k=1. The bounds hold with no restriction on d(O,J). For real R use floor(R).

**All-scale covering theorem.** For any sphere centered at O, or any signed-rank layer, its intersection with B(J,R), for R>=rho>0, is coverable by at most

    A(w+1)(2w+1)^(k-1) (R/rho)^(k-1)

balls of radius rho with centers in the intersection. For an intersection of a sphere and a rank layer in which both exact directional cardinalities exceed b, the bound is

    A(w+1)^2(2w+1)^(k-2) (R/rho)^(k-2)

when k>=2. These constants depend only on w,N,k, not the chosen center, rank, radius, or local position. Empty intersections require no balls. When w=0 or k=0 the lattice is finite of size bounded in terms of w,N and the statements have the trivial dimension-zero interpretation.

Consequently, for the stabilized rank k of an infinite L, the family of all metric spheres and the family of all rank layers each have exact **uniform Assouad dimension k-1** (where the covering constant is uniform over the family). In particular every individual rank layer has Assouad, Nagata and asymptotic dimensions at most k-1. If k>=2 the family of spheres in the rank layers, with the inherited Hasse metric and centers in their own layer, has exact uniform Assouad dimension k-2. The supremal cardinality of a sphere of integer radius r is Theta((1+r)^(k-1)); the uniform local rank-layer bound has the same sharp power. No lower dimension bound for every individual layer or sphere is claimed.

**Rank-two rigidity.** If k=2, each nonempty rank layer admits a surjective contracting rough isometry onto a (possibly finite, one-sided infinite or two-sided infinite) interval in 2Z, with additive error at most 24bw. This constant is uniform over layers. For k=1 every layer has diameter <=2b. Each rank layer with its inherited metric is geodesic in steps of length 2: its exchange graph has metric exactly half the Hasse distance. At general k, every asymptotic cone of a rank layer (also allowing the rank and basepoint to vary) embeds isometrically in the sum-zero hyperplane of (R^k,l1).

## 2. A predecessor-segment dependency code

Let Q be a finite poset with a fixed partition into at most w chains, each of length <=M. Number each chain increasingly from 1. For an ideal X, let x_i be its unique maximal element on chain i **among the maximal elements of X in the whole poset**, or mark i absent. Thus x_i may be absent even if X intersects chain i. The maximal elements determine X by downward closure.

If x_i has index <=N-1, record that index and call it near-bottom. Otherwise call it active, and let y_i be the (N-1)-st predecessor of x_i in its chain. The N-element segment [y_i,x_i] is entirely contained in X. On active labels place an arc i->j (i!=j) when y_i<x_j. Given x_j, let p be the last index of a chain-i element strictly below x_j. For an arc this exists. Since x_i and x_j are incomparable, and y_i<x_j,

    index(x_i)=p+delta, 1<=delta<=N-1.

The function p of the index of x_j is nondecreasing. All cross comparisons between two active segments create at least one of the two arcs: if z_i<z_j with z_i in [y_i,x_i] and z_j in [y_j,x_j], then y_i<x_j. Choose one root label from each sink strongly connected component of the active digraph. These roots have pairwise incomparable N-element segments. Every active nonroot reaches some root; choose a parent along a shortest directed path to the root set. The parent pointers are acyclic.

The structural code has entries absent, near-bottom index (<=N-1), root, or (parent,offset delta). There are at most C such codes, using w labels with unused labels absent. For a fixed code all indices are determined by root positions, proceeding outward from the roots, and the ideal is recovered by downward closure. Some proposed root positions may be invalid; count only the valid ones.

**Strict monotonicity.** Fix all but one root position and compare two valid encodings with that position increased. All descendant indices are nondecreasing by the last-below formula, and all other indices are unchanged. The resulting ideal strictly contains the former ideal: the new element of the varied root chain lies strictly above its former maximal element and therefore did not belong to the former ideal. Thus the ideal cardinality is strictly increasing with that root position, even on a noncontiguous set of valid positions. With q>=1 roots, specifying q-1 positions and a cardinality interval of ell+1 consecutive integers leaves at most ell+1 choices for the last root. With q=0 the code describes at most one ideal.

The crucial difference from the earlier successor-segment forest is that the root witnesses belong to the ideal itself. This permits combining two oriented forests without overcounting the available grid rank.

## 3. Two oriented forests and local slices

Fix O,J. The variable set H consisting of the union of all I triangle J with I in B(J,R) is finite. Indeed any chain in H has at most floor(R) elements inside J and floor(R) outside J, since omitting or including the farthest one respectively forces all intervening changes. Thus its height is at most 2 floor(R), and width <=w bounds its cardinality. Use finite Dilworth to partition H into <=w chains, each of length <=2 floor(R). Every I in the ball agrees with J outside H.

For each I let B=I minus O and A'=O minus I. All elements of B and A' are pairwise cross-incomparable: if b<a then O fails to be an ideal, while if a<b then I fails to be an ideal. On each partition chain the two ideal cuts are nested, so its H portion has additions or deletions, never both. Split the set being counted by at most 2^w choices of signs for these chains (assign zeros arbitrarily).

For a fixed choice of signs, define Q_+ as the induced subposet on H minus O on the plus chains; define Q_- as the dual of the induced subposet on H intersect O on the minus chains. Then X_+=B intersect H and X_-=A' intersect H are ideals in these two oriented posets; each chain is oriented consistently with its own sign. Their union determines I in the ball. They have full cross-incomparability in V, even though the two individual order orientations differ.

Apply the predecessor code separately to X_+ and X_-, preserving the original partition labels. The total number of structural code choices is at most C: each entry has the same set of options as before, with parents restricted to its own side. If the two forests have q_+,q_- roots, their root segments lie in actual additions or deletions. Distinct root segments on a side are cross-incomparable, and every positive root segment is cross-incomparable to every negative one. Hence q=q_++q_-<=k, regardless of the signs or of d(O,J).

Outside H the counts |B minus H| and |A' minus H| are fixed (I=J there). Therefore a distance window or signed-rank window imposes an interval of ell+1 integers on |X_+|+|X_-| or |X_+|-|X_-| respectively. With all but one root fixed, the relevant sum is strictly monotone (decreasing if it is a negative root in the signed case). Every code with q>=1 gives at most (ell+1)(M+1)^(q-1) possibilities; a rootless code gives at most one. Taking M=2 floor(R) and summing proves the first two bounds.

For the joint window, suppose both **full** directional cardinalities |B|,|A'| exceed b. Each contains an N-chain by width w. For each side which has no roots, select any such N-chain in the full directional set, not necessarily in H. It is cross-incomparable to every root segment on the opposite side. There are no root segments on its own side. Thus

    q_++q_- + 1[q_+=0]+1[q_-=0] <= k.

Each rooted side loses one root degree of freedom on imposing its separate cardinality window. A rootless side already has a fixed encoded ideal. It follows that the number of free positions is at most k-2, with at most (ell_++1)(ell_-+1) possibilities for the two constrained positions. This proves the joint estimate and its impossibility for k=1. The use of full directional sets here is important: the extra independent witness may lie far outside the local ball.

## 4. Thinning for all-scale local covers

For R>=rho>0 set s=floor(rho/w)+1. Work with the same H and same sign choices. On each oriented side chain of Q_+,Q_-, retain every s-th element starting from the bottom in that orientation. Let the sampled side posets be induced by the retained elements. Their chains have length <= floor(2 floor(R)/s). The restriction of each X to the retained elements is an ideal. If two points have the same sign choice and retained memberships, their prefix lengths in each original oriented chain differ by at most s-1. Their Hasse distance is therefore <=w(s-1)<=rho. Each nonempty fiber of restriction can be covered by one radius-rho ball centered at a member of that fiber.

If the original side cardinalities in H are a_+,a_-, and the retained counts are u_+,u_-, then

    a_+ = s u_+ + e_+, a_- = s u_- + e_-,
    e_+,e_->=0, e_++e_-<=w(s-1).

For a fixed original distance, u_++u_- ranges over an interval of at most w+1 integers, since the total residual error is between 0 and w(s-1). For a fixed rank, u_+-u_- also ranges over an interval of at most w+1 integers: with w_+ and w_- designated chains the signed error is in [-w_-(s-1),w_+(s-1)], of length at most w(s-1). For fixed original rank and distance, both a_+,a_- are fixed after subtracting the constant outside H; each u_+,u_- ranges over an interval of at most w+1 integers.

Count retained memberships using the same two predecessor forests, now on the sampled side posets. Their root segments still lie in the true original differences, so the bound on total roots is unchanged. For the joint slice with large full directions, the extra witnesses on rootless sides are still available in the full original differences; thus the k-2 bound survives thinning, even if a side has no sampled elements. Apply the code bounds with the retained count windows just derived and chain length <=2R/s. Since s>rho/w and R/rho>=1,

    floor(2 floor(R)/s)+1 <= (2w+1)R/rho.

This proves the all-scale covering estimates, uniformly in the position of the local ball.

## 5. Sharpness and the geometry of rank layers

When k is the eventual rank, arbitrarily large mutually cross-incomparable k-tuples of chains exist. The interval construction in the uniform grid-rank theorem yields isometric coordinate grids [0,n]^k, preserving meet, join and signed rank (up to an additive constant in the coordinate sum). In a grid centered at its middle, the sphere of integer radius r<=n/2 contains all integer l1 vectors of norm r, of cardinality

    sum_{j=1}^k 2^j binom(k,j) binom(r-1,j-1)  (r>=1).

Together with the slice theorem this proves the sharp uniform sphere exponent. In the nonnegative grid the points with coordinate sum r number binom(r+k-1,k-1); they lie in one sphere and one rank layer. All lie within distance 2r of any chosen point in that set, and their mutual distances are at least 2. Taking rho<1 proves the matching uniform Assouad lower bound for both families. The general inequality Nagata dimension <= Assouad dimension gives the stated individual rank-layer consequences (Le Donne--Rajala, *Assouad dimension, Nagata dimension, and uniformly close metric tangents*, 2015).

For a sphere inside one rank layer, center O in that layer, its radius r is even and both directional cardinalities are exactly r/2. If r>2b the joint covering estimate applies, with arbitrary local center J. If r<=2b its total cardinality is bounded solely by w,b: for instance the ball variable set has <=4bw elements, and a chain partition bounds its ideal count by (4b+1)^w. This proves the uniform upper exponent k-2 (k>=2). For the lower, in centered grids choose p>=1 positive coordinate directions and q>=1 negative directions with p+q=k. Require the sums of positive and absolute negative coordinates to both equal r. There are binom(r+p-1,p-1) binom(r+q-1,q-1) distinct such points on the rank layer of O, at metric distance 2r from O. They are mutually separated and lie within distance 4r of any member. This gives the matching lower exponent, including k=2. More generally it gives sharpness of the joint count for independently specified growing positive and negative cardinalities.

For exchange geodesics, let I,J have equal rank. Their two differences have equal finite cardinality and are cross-incomparable. Choose a maximal element of I minus J to remove (it is maximal in I) and a minimal element of J minus I to add (all its predecessors are in I intersect J). These operations yield an ideal of the same rank, two units closer to J. Iterating produces a length d(I,J)/2 exchange path with edges corresponding to Hasse distance 2. No shorter path is possible by the metric triangle inequality. If k=1 and two equal-rank ideals have directional differences both larger than b, they would give two independent N-chains; hence d(I,J)<=2b.

For general k, use the earlier [coarse Dilworth compression](coarse-dilworth-agent47.md) on the ball of radius proportional to the cone scale at its rank-layer basepoint. Its rank-preserving map into Z^k has additive error O(sqrt(R)), and its coordinates sum to zero on the rank layer relative to that basepoint. To define one embedding on the entire cone use radii tending to infinity relative to the scale t but with sqrt(R)/t tending to zero, e.g. R=t^(3/2). Scaling and taking limits gives an isometric embedding of the cone into the sum-zero hyperplane in R^k, including moving layers and bases. The layer need not be a sublattice, so this is a metric rather than a lattice-isometry claim.

### Uniform rough-line theorem when k=2

For a set of at most four ideals, the heavy-pattern lemma of coarse Dilworth compression produces a rank-preserving contracting map into Z^2 with additive distance defect at most E=6bw. (Its bound is 2bw(p-1) for p sample points.) On a single rank layer the images have equal coordinate sum. Distances there equal the absolute difference of twice their first coordinates. Thus any at-most-four-point subset of the layer admits a contracting scalar map into R of additive defect <=E.

Take a finite nonempty subset S of one layer and diameter endpoints A,B in S, of distance D. For any x,y in S, apply the preceding scalar approximation to {A,B,x,y}; translate and, if necessary, reflect so that the scalar at A is 0 and the scalar at B is beta in [D-E,D]. For either remaining point with scalar z, contraction and diameter give |z-beta|<=D, hence z>=-E. Also d(A,z_point) is between |z| and |z|+E. Consequently

    0 <= d(A,z_point)-z <= 3E.

The errors for x and y lie in this same interval, so their difference has absolute value at most 3E. Combining with the scalar distance defect <=E proves

    0 <= d(x,y) - |d(A,x)-d(A,y)| <= 4E.

Thus the *same* map f_S(x)=d(A,x) works on all pairs in S, even though the auxiliary four-point approximations may vary. Every f_S takes even integer values. The layer is countable (finite-width balls are finite and it is a connected exchange graph). Exhaust it by finite subsets containing a fixed basepoint; subtract f_S(basepoint) and take a diagonal subsequence, using integer coordinates bounded in absolute value by distance from the basepoint. The limiting global f takes values in 2Z, contracts, and has additive defect <=4E=24bw. Exchange connectivity and contraction imply its image is an interval of 2Z: on each exchange edge, the even-valued function changes by at most 2, so no intermediate even integer can be skipped. This proves the surjective rough-isometry statement, without asserting a canonical orientation or a single map serving all layers.

## 6. Scope and reproducibility

This companion goes beyond the uniform ball exponent and rank-one hyperbolicity theorem by extracting strict cardinality monotonicity from the forest code. It establishes local, scale-uniform codimension bounds and a bounded-error reduction on rank-two layers, not a bounded-additive reduction of the entire rank-k lattice. The latter remains open in this investigation. The proof uses no computational premise. The finite diagnostic [check_slice_agent47.py](../sims/check_slice_agent47.py) checks the predecessor codes, witness accounting, strict monotonicity, sampled-window counting and covering fibers, using exact integers. Local run: PASS 476 finite posets; 511752 encodings; 3988 strict root comparisons; 489020 covering-fiber pairs.
