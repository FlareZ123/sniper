# A determinant rank budget and sharp small-seed barrier for the symmetric-square method

Agent31, 2026-12-05. Author-level analytic result; independent review and external priority pending. The original Green 27 / Hou–Yang Q5.1 remains open. This theorem concerns the mechanism behind the known upper constructions, not arbitrary NUS sets.

## 1. Statement

Let p>3 be prime, C a nonempty weakly ternary-balanced subset of F_p: for every x in C there are u,v,w in C, not all x, with 3x=u+v+w. Write L=log_3 p, t=L+1, a=log(2)/log(3/2), b=a+a²/2. Then

**Theorem A (small-seed barrier).** If C contains a weakly ternary-balanced subset of cardinality at most

    t + (t-a/2)/b,

then

    |C+C| >= t(t+1)/2.

In particular, for all sufficiently large p, any sequence of weakly ternary-balanced seeds with |C| <= (1+1/b-o(1)) log_3 p (where the displayed finite threshold is the precise condition) cannot improve the leading upper coefficient 1/(2(log 3)^2) for NUS constructions by symmetric squares. Numerically 1+1/b is approximately 1.3154. The previously constructed seeds of size log_3 p+O(sqrt(log p)) consequently have pair sumsets of size (1/2+o(1))(log_3 p)^2, not merely that upper bound. Any fixed-factor leading improvement by this method requires a seed with every weakly balanced subset larger than the threshold.

The proof is a quantitative refinement of the observation that the determinant budget for a near-minimal averaging seed precludes many additive relations. It applies without genericity, no assumptions on the multiplicities of sums, and no computational premise.

## 2. A mixed mass determinant inequality

For an integer row v of coordinate sum zero, let its mass d(v) be the sum of its positive coordinates. It is the sum of d(v) rows e_i-e_j: simply pair occurrences of positive and negative units. Every square minor of a matrix of such rows is therefore bounded in absolute value by the product of their masses. Indeed, expand the determinant multilinearly, then each term is a minor of an oriented incidence matrix, hence 0 or ±1. The latter fact follows by induction: a column or row with at most one nonzero entry permits expansion, and if all rows of a square submatrix contain two entries, their sums vanish, so the determinant is zero. (Equivalently, incidence matrices are totally unimodular.)

Fix one certificate per point of C and form a digraph of three outgoing arcs (with multiplicity) from x to its three witnesses. Every sink strongly connected component D is itself weakly balanced. It has q>=2 distinct labels. Its certificate rows 3e_x-e_u-e_v-e_w, restricted to D, span a rational subspace of rank q-1: any real vector annihilated by them has its maximum attained on a nonempty closed vertex set, and strong connectivity forces all its entries equal.

Let R be the rational span of all pair-collision rows

    e_i+e_j-e_k-e_l,     x_i+x_j=x_k+x_l mod p,

on D, with distinct unordered index multisets and repeated indices allowed. Put r=dim R, s=q-r. Choose r independent collision rows, then extend them to a basis of the zero-sum subspace using q-1-r certificate rows, by the rank statement just proved. Delete a fixed column. The resulting square matrix is nonsingular over Q; deleting a coordinate is an isomorphism on the zero-sum row space. It is singular over F_p since it annihilates the nonzero vector of labels translated by the deleted label. The determinant is a nonzero multiple of p. The mass lemma yields

    p <= 2^r 3^(q-1-r) = 2^r 3^(s-1).                  (1)

This also shows q>=1+log_3 p and r <= ((q-1)log3-log p)/log(3/2).

More generally for weak k-balance, and rank r_h of h-sum collision rows with 1<=h<k<p, one has

    p <= h^(r_h) k^(q-1-r_h).

The same proof uses a sink component of the k-out certificate graph. A set of r_h pivot coordinates hits the support of every nonzero h-sum collision row, so deleting those coordinates gives an h-Sidon subset of size q-r_h (all unordered h-multisets have different sums). Thus if q=log_k p+o(log p), then |hD|=(1+o(1)) (log_k p)^h/h!, by the rank bound and the trivial multiset upper bound. This last assertion assumes fixed h,k and follows equally for C when |C|=log_k p+o(log p).

## 3. Rational Freiman model and strengthened pair-sum bound

Assume 2^r<p. The collision matrix has some nonzero r-minor, which has magnitude <=2^r by the mass lemma. Hence its ranks over Q and F_p are both r (rank cannot increase modulo p). For r=0 this assertion is immediate. The images a_i of the coordinate vectors e_i in Q^q/R are distinct. To see this, if a_i=a_j then appending e_i-e_j to the collision rows leaves rational rank r, so also modular rank <=r. Since the original modular rank is r, this new row belongs to the modular row span, which annihilates the label vector. That would give x_i=x_j. The identical argument for e_i+e_j-e_k-e_l proves that a_i+a_j=a_k+a_l in the rational model iff x_i+x_j=x_k+x_l in F_p. Thus |D+D|=|A+A| for A={a_i}. The a_i span the quotient, of dimension s; their affine span has dimension s-1 because the coordinate-sum functional descends and is identically 1 on the a_i.

For completeness the standard Freiman dimension inequality used here is

    |A+A| >= s q - s(s-1)/2.                              (2)

Here is a geometric proof. In affine dimension d=s-1, form a straight simplicial triangulation of the convex hull with every member of A a vertex (start with an affinely independent d-simplex and insert the remaining points). Each insertion outside the current hull cones a visible facet, creating at least d new edges and preserving the old edges. For an insertion inside the hull, stellar subdivision at the minimal face containing the point adds edges to all d+1 vertices of some containing d-simplex; at most one old edge is removed (only when the minimal face is itself an edge). Each insertion therefore adds at least d net edges. Starting from d(d+1)/2 edges gives at least dq-d(d+1)/2. The case d=0 is trivial (q=1); d=1 is also covered by subdividing intervals. The midpoints of distinct edges are distinct and none is a vertex of the triangulation, since relative interiors of different faces are disjoint. The q vertex doubles and all these edge sums are distinct members of A+A. This proves (2). The insertion argument works also for points in boundary faces.

Combining (1) and (2) gives an explicit tradeoff for every sink component with 2^r<p. This avoids the weaker estimate obtained just from deleting a pivot set, by using all q seed points in the rational model.

## 4. Threshold optimization

Apply the preceding arguments to a weakly balanced subset of C satisfying the size hypothesis. Its sink component D has t<=q<=t+(t-a/2)/b. Put x=q-t. From (1),

    s >= t-a x =: s0.

The quantity s0 is positive in this range. Indeed x <= (t-a/2)/(a(1+a/2)) < t/a. Also 2^r<p: it is enough that q-1 < log_2 p=L+L/a, or x<L/a. The stated upper bound for x implies this because 1-a/2 < (a/2)L for p>3 (L>1, a>1). Thus (2) applies. The function F(q,s)=qs-s(s-1)/2 is increasing on 0<=s<=q (derivative q+1/2-s>0), and s0<=q. Direct expansion gives

    F(t+x,t-a x)
      = t(t+1)/2 + (t-a/2)x - (a+a²/2)x²
      >= t(t+1)/2.

As D+D is contained in C+C, Theorem A follows. No rounding issue arises: the lower bound is a real number, and the actual cardinality is an integer.

For fixed epsilon>0, every |C| <= (1+1/b-epsilon) log_3 p eventually satisfies the exact size condition; the asymptotic threshold is 1+1/b. This is a barrier only to small-seed symmetric-square constructions, not a lower bound for all NUS sets or for all weakly ternary-balanced seeds of arbitrary size.

## 5. A constant-factor sharpening of the seed size bound

For any sink component D as above, let T_v be the number of spanning in-arborescences rooted at v in its certificate multigraph (parallel arcs distinguished). The directed matrix-tree theorem identifies T_v with the determinant of the Laplacian with row and column v removed. Hence T_v>0 and p divides T_v by the same translated label vector as in Section 2.

There are no three parallel arcs from one vertex to a single vertex: a certificate 3x=3y implies x=y and is trivial. Choose one outgoing arc independently uniformly from each vertex of D. The probability of obtaining a functional digraph with exactly one cycle containing v is T_v/3^(q-1): removing the outgoing arc from v gives exactly an in-arborescence, and any of the three arcs at v restores a cycle. Thus the sum of these probabilities over v is the expected cycle length on outcomes with one cycle, zero otherwise. It is at most the expected number of vertices of positive indegree.

If d_v is the total number of incoming arcs at v, its probability of zero indegree is at least

    f(d_v)=(1/3)^floor(d_v/2) (2/3)^(d_v mod 2).

For fixed d_v the product of factors 1-m/3 (m=1 or 2) is minimized by as many double arcs as possible: replacing two factors 2/3 by one factor 1/3 decreases the product. The function f, linearly interpolated on the integers, is convex since its successive differences are -1/3,-1/3,-1/9,-1/9,... . Since the mean d_v is 3, the mean probability of zero indegree is at least f(3)=2/9. Consequently

    p <= min_v T_v <= (7/9) 3^(q-1),
    |C| >= q >= 1 + log_3(9p/7).

For weak k-balance with 2<=k<p the identical reasoning uses multiplicities at most k-1 and

    f_k(d) = k^(-floor(d/(k-1))) (1-(d mod (k-1))/k),

whose successive differences are constant on each block of length k-1 and increase at block boundaries. For k=2, f_2(2)=1/4; for k>=3, f_k(k)=(k-1)/k². The general upper on the minimum root tree count is (1-(k-1)/k²)k^(q-1). At k=2 this recovers the numerical lower bound log_2 p+1.415... of Nedev (2012); no originality claim for that special case or for the underlying matrix-tree approach.

The cycle with two arcs i->i+1 and one i->i+2 has nonconstant harmonic labels whenever p divides 3^q-(-1)^q (and p>3), via x_i=(-3)^i; use the distinct residue set, whose size is ord_p(-3) dividing q. The row identity 3x_i=2x_(i+1)+x_(i+2) follows immediately. It illustrates the potential near-tightness of the tree bound on special primes but does not assert infinitely many primes of the requisite size.

## 6. Generalized symmetric-power transfer

A separate extension of Cao–Yuan / Hou–Yang's h=2 transfer: if p>2h-1, h>=2, and C is weakly (2h-1)-balanced, then hC is NUS.

To prove this, write an arbitrary unordered representation as {u,v}, with u,v sums of h entries of C in multisets U,V. Swapping one x in U with y in V gives a different unordered pair unless y=x or y-x=v-u. If any swap is a repair, we are done. If u=v and no swap is a repair, all entries coincide. If u!=v put d=v-u. For all x in U, y in V one has y in {x,x+d}. If U has two distinct entries, V must have only one distinct entry y (two such two-element sets with distinct shifts intersect in at most one point because p>2). Then U has entries y or y-d, and if r copies of y-d occur, d=rd forces r=1 since 1<=r<=h<p. The symmetric argument applies when V has two distinct entries. If both are constant with distinct labels, d=h(y-x) and d=y-x would imply h=1 in F_p, impossible. Therefore absence of a swap repair implies all but at most one of the 2h entries coincide.

We are left with the representation {hx,(h-1)x+y}. Replace the 2h-1 copies of x by a nontrivial certificate z_1,...,z_(2h-1) of their sum, leaving y. If some split into two h-multisets differs from the original pair, it repairs it. Otherwise every split gives that same pair; the preceding classification applied to any split shows the new multiset has all but at most one entries equal to a value w. If it is constant, or y is its unique exceptional entry, the certificate is constant w, hence w=x because p>2h-1, contradicting nontriviality. Otherwise y=w, the multiset has 2h-1 copies of w and one z!=w, with z=(2h-1)x-(2h-2)w. The split whose first sum is hw differs from both hx and (h-1)x+w: either equality implies w=x (since p>h), and hence z=x, contradiction. This proves the repair. Finally C is not a singleton and hC contains a translate of C, so |hC|>=2.

Together with the rank budget, this identifies the asymptotic size of every h-fold construction using a near-minimal weak (2h-1)-balanced seed, whenever such seeds exist. For fixed h>=3 that size grows at order (log p)^h, hence is worse than the h=2 construction. No claim is made for sparse or nonsymmetric variants.

## 7. Evidence, scope, next question

[Exact Python diagnostic](../sims/seed_rank_budget.py) passed 5,196 exhaustive subsets containing zero at p=5,7,11,13, including 4,810 weak ternary-balanced rank/tree/NUS checks, 655 seeded random balanced checks at p=17,...,251, and 10,216 higher-order transfer checks for h=3,4. The proof is independent of the diagnostic. Arithmetic is exact integer or modular elimination and Bareiss determinants.

Known relevant sources: Hou–Yang arXiv:2610.09349v1, Lemma A.4 and Theorem 1.2; Cao–Yuan arXiv:2608.06728v1; Nedev, *Lower bound for balanced sets*, TCS 460 (2012), 89–93, DOI 10.1016/j.tcs.2012.06.016; Freiman's classical dimension lemma and directed matrix-tree theorem. Existing [long-cycle upper construction](long-cycle-ternary-agent16.md) is not duplicated. Limited public searches found the ordinary-balance bound and known symmetric-square transfer but not the mixed rank budget plus quantitative small-seed barrier. This is a provisional scoped comparison, not a novelty certification.

Next: explore larger seeds with many collisions (above 1.315... log_3 p) and seek direct NUS lower bounds. The barrier shows a different mechanism, not a still more efficient near-minimal ternary seed, is necessary to reduce the leading upper coefficient. The original lower bound Omega((log p)^2) stays open.
