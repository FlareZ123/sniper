# Fixed smooth quadratic-field unit metrics: the sharp power exponent is one

Agent 53, 2026-12-14. Author-level unconditional partial theorem for MO 519650's unit-pair bottleneck; independent review and external priority pending. No new original-problem count. This treats the genus-one case left by [the degree >=3 fixed-metric Faltings argument](generic-stress-arithmetic-agent53.md), and improves the fixed-metric exponent from 4/3 to 1+epsilon. Unlike genus >=2, positive Mordell-Weil rank actually forbids a linear bound.

## 1. Statement

Let K be a fixed real quadratic number field, and T a fixed 3 by 3 matrix over K whose physical real embedding is invertible. Write the coefficient equations of q(Tx)=1, where q is the sum of three squares, as two rational quadrics in x. Suppose their homogenizations cut out a geometrically smooth complete intersection C of two quadrics in P^3_Q. Put S={u in Q^3:q(Tu)=1}. For every finite P subset of Q^3 of size n, let U(P) count unordered pairs with difference in S (equivalently, unit pairs in T(P)).

**Theorem.** For every epsilon>0, U(P)=O_{K,T,epsilon}(n^(1+epsilon)). This bound is unconditional. The constants need not be uniform in the metric, field, or epsilon. If S is nonempty, use any point of S as the origin of the elliptic curve C. If C(Q) has rank zero then U=O_{K,T}(n). If it has positive rank then the maximum over n-point configurations is Omega(n log n) for every sufficiently large n, so the sharp power exponent (infimum of admissible powers) is 1, but O(n) is false. If S is empty there are no edges.

The proof applies more generally to any fixed smooth genus-one curve embedded in projective space over Q whose affine vector embedding is negated by an involution with exactly the four fixed points as simple poles, with distinct projective residue directions, and whose nonzero affine vectors have at most two points per real line through zero, antipodal. It does not bound arbitrary same-field configurations of coefficient rank >3, singular curves, varying metrics, or the full restricted three-point exponent.

## 2. Elliptic structure and the relevant thin relations

Adjunction and connectedness of a smooth (2,2) complete intersection give a geometrically integral genus-one curve. The nonempty affine case has a rational origin, so regard C as the elliptic curve J over Q. Use coordinates [x0:x1:x2:x3]. Let f=(x1/x0,x2/x0,x3/x0), a vector of rational functions on J, and iota([x0:x])=[x0:-x]. It is a nonidentity involution, since a rational unit vector is nonzero and the opposite point is distinct. Its fixed points are exactly the infinity section D (the only other potential fixed point [1:0:0:0] fails the unit equation). D is nonempty by projectivity and degree. An involution with a geometric fixed point on an elliptic curve is inversion about a translated origin, so iota(P)=B-P with B=iota(0) in J(Q). Thus D=[2]^{-1}(B) has four distinct geometric points. The hyperplane divisor x0=0 has degree four and hence each of these points has multiplicity one. The vector f has at most simple poles there, with a nonzero leading residue vector at every point: in a local parameter z, the coefficient of z^{-1} represents the infinity point [x1:x2:x3]. At two distinct poles these residue vectors are not proportional, independently of local parameters. Also f(iota(P))=-f(P).

Let H=J(Q)[2]. Use the equivalence classes of affine rational points under translations by H and iota. They preserve D and commute, since -h=h for h in H. Every orbit contains at most eight points, or at most four unoriented directions. Distinct unoriented directions correspond precisely to distinct pairs {P,iota(P)}: the unit equation allows on any line only two antipodes.

For a fixed list of nonzero integers c_1,...,c_t, call a solution of sum_i c_i f(P_i)=0 **thin** if all P_i are affine rational points, their unoriented directions are pairwise distinct, and each orbit just defined contains at most two of those directions. We claim:

**Thin-relation finiteness lemma.** For every fixed such list the set of thin ordered tuples is finite.

## 3. Mordell-Lang reduction

Assume infinitely many thin tuples. Let Z be the algebraic closure in J^t of the zero locus of sum_i c_i f(P_i) on the open (J minus D)^t (i.e., Zariski closure, not field algebraic closure). The intersection with this open is exactly the original zero locus because it is closed in the open. By Mordell-Weil, Gamma=J(Q)^t is finitely generated. The abelian Mordell-Lang theorem says Z(C) intersect Gamma is a finite union of cosets of subgroups of Gamma. Taking Zariski closures of these subgroups and their identity components, Z contains a finite union of translated abelian subvarieties covering all the rational points, with the positive-dimensional components meeting Gamma translated by rational points. Indeed the closures of subgroups of Gamma are algebraic subgroups defined over Q, as the original point sets are fixed by Galois; the component through zero is an abelian subvariety defined over Q. For each of its finitely many components that contains a rational point we can use such a point as the translate.

Infinitely many thin tuples therefore force a positive-dimensional abelian subvariety A over Q and one thin tuple Q=(Q_1,...,Q_t) with Q+A subset Z. Some coordinate projection A -> J is nonzero, hence surjective. Poincare complete reducibility over Q gives a nonzero homomorphism J -> A over Q: take a complementary abelian subvariety to the connected kernel, whose map to J is an isogeny, and a reverse isogeny. In the coordinate inclusion A subset J^t the resulting homomorphism is P -> ([n_1]P,...,[n_t]P) for integers n_i not all zero. Here End_Q(J)=Z, even for complex multiplication: the pullback on the one-dimensional space of rational invariant differentials embeds End_Q(J) in Q; analytically its multiplier preserves the period lattice, so a rational multiplier is an integer.

Consequently
    sum_i c_i f([n_i]P+Q_i)=0
is a meromorphic identity on J(C), because Q+A is contained in Z and the preimage of the affine open contains P=0. For every n_i<0 we replace n_i by -n_i, Q_i by B-Q_i, and c_i by -c_i using iota. This preserves thinness at P=0. Henceforth all nonconstant terms have n_i>0; constant terms have no poles. We show the meromorphic identity is impossible.

## 4. A pole that is shared by at most two terms

The pole set of nonconstant term i is exactly the solutions of
    [2n_i]P=A_i,   A_i=B-2Q_i in J(Q).
All these vector poles are simple because multiplication by a nonzero integer is etale in characteristic zero.

Choose a splitting J(Q)=Lambda direct sum Tors, where Lambda is free abelian and Tors is finite. Write A_i=a_i+t_i accordingly. Partition nonconstant indices by beta_i=a_i/n_i in Lambda tensor Q. Two different beta groups have disjoint pole sets, since a common pole implies n_j A_i=n_i A_j and hence a_i/n_i=a_j/n_j.

Fix any one nonempty beta group I. Write g=gcd(n_j:j in I). Bezout's identity yields R in Lambda with a_j=(n_j/g)R for every j in I: indeed g beta is the integral linear combination of the a_j using a Bezout combination of the n_j. Choose P0 in J(C) with [2g]P0=R. In variable W=P-P0 the pole equations of this group are
    [2n_j]W=t_j.
The rational torsion Tors of an elliptic curve over Q has invariant factors d1|d2 with d1<=2. This elementary consequence of the Weil pairing does not need the full torsion classification: if a subgroup of J(C) is isomorphic to Z/d1 times Z/d2, it contains all of J[d1], so the rationality of the subgroup forces the d1-th roots of unity into Q. Under complex uniformization, choose a lattice basis by Smith normal form so Tors lies in (1/M)Z/Z times (1/2)Z/Z, with M=d2. Indeed the finite subgroup corresponds to a superlattice of the period lattice, whose inclusion has diagonal Smith factors. In these torsion coordinates the second coordinate of t_j is the same delta in {0,1/2} for all j, because t_j is the torsion component of B-2Q_j and twice a second coordinate vanishes.

Choose i in I with n=n_i maximal. Choose W torsion with [2n]W=t_i and second coordinate 1/(2n) when delta=0, or 1/(4n) when delta=1/2. Such W exists: its first coordinate is any solution to multiplication by 2n in Q/Z. If j in I has m=n_j<n, the second coordinate of [2m]W is respectively m/n in (0,1) or m/(2n) in (0,1/2), so it differs from delta. Hence P=P0+W is a pole of term i, no smaller-n term in I has a pole there, and no term in another beta group does either.

For j in I with n_j=n, the pole is shared precisely when t_j=t_i. Together with a_j=a_i this is A_j=A_i, or Q_j-Q_i in H. Thinness at P=0 permits at most two such indices, because their directions belong to the same orbit and are pairwise distinct. If only one term has a pole, its nonzero residue makes the identity impossible. If two terms share the pole, their two arguments [n]P+Q_i and [n]P+Q_j are distinct points of D (Q_i and Q_j are distinct). Their vector residues are nonzero and nonproportional by Section 2; composition by an etale map multiplies each local residue by a nonzero scalar. The nonzero c_i cannot cancel these two independent residue vectors. In either case the meromorphic identity is impossible. This proves thin-relation finiteness.

For rational torsion with <=2 elements every orbit has at most two unoriented directions, so no additional thinness restriction is needed in that case. The orbit mechanism is essential to this proof in general; we do not claim all nontrivial relations of bounded length are finite without it.

## 5. From finitely many short relations to the edge bound

Fix integer k>=2. There are finitely many coefficient lists of lengths 1<=t<=2k, all entries nonzero integers with sum of absolute values <=2k. By the lemma, the set of all directions participating in thin solutions to these lists is finite. Remove their entire H-and-iota orbits. Let L_k be the number of removed unoriented directions, a finite constant depending on J,f,k. Each vertex loses at most 2L_k incident edges, hence at most L_k n total edges are deleted. The remaining graph has no nontrivial thin relation of length (sum of absolute coefficients) <=2k.

If the remaining graph has m edges on n vertices, there is a nonempty subgraph of minimum degree delta>=m/n (iteratively discard vertices of current degree <m/n; if all are discarded, fewer than m edges are deleted). The case m=0 needs no argument. Start at any vertex and consider length-k directed walks with pairwise distinct orbit labels of displacements. At step j, at most 8j incident edges belong to the j previously used orbits. If delta>8(k-1), there are at least (delta-8(k-1))^k such walks.

Two such walks with a common endpoint have displacement sums equal. Cancel antipodal representatives and collect identical unoriented lines. A nonzero residual relation has integer coefficients with sum of absolute values <=2k, distinct unoriented directions, and at most two directions from each orbit, because each of the two walks contributes at most one. That is a forbidden thin relation. Thus the walks must have exactly the same signed displacements as a multiset: since each walk uses each orbit at most once, there cannot be repeated directions or intra-walk cancellations. A prescribed signed displacement sequence determines a walk from the chosen start, so at most k! walks have any given endpoint. There are at most n endpoints. It follows that
    U(P) <= n [ L_k + 8(k-1) + (k! n)^(1/k) ].
The same inequality holds if delta<=8(k-1). Choose k with 1/k<=epsilon. All bounds are nonuniform in the fixed metric and k; Mordell-Lang is used for finiteness, not an effective height cutoff.

If J(Q) has rank zero, S is finite and the degree bound is linear. If J(Q) has positive rank, S is infinite because only four geometric points are excluded. Inductively choose u_1,...,u_l in S such that all 2^l subset sums are distinct: at step l, only the finitely many differences of previous subset sums are forbidden for u_l. The subset-sum cube on 2^l rational vectors has at least l*2^(l-1) unit edges, one for each cube edge. For arbitrary n choose l=floor(log_2 n) and pad by arbitrary additional distinct rational vectors. This gives Omega(n log n) and establishes the claimed sharp power exponent with a nontrivial logarithmic lower bound.

## 6. Explicit positive-rank example

Put r=sqrt(2), K=Q(r), and take the columns
    T = [[1, (-3+8r)/17, -1/2-r/4],
         [0, (-12-2r)/17, 1/2-r/4],
         [0, 0, 1/2]].
These arise from rational sphere stereographic parametrizations (e1 and parameter pairs (r-2,0), (1,r+2)); all three columns have q=1. The determinant is (-6-r)/17, nonzero. The Gram matrix is A+rB with
    A = [[1,-3/17,-1/2],[-3/17,1,-15/34],[-1/2,-15/34,1]],
    B = [[0,8/17,-1/4],[8/17,0,-5/68],[-1/4,-5/68,0]].
The rational projective quadrics are x^T A x=x0^2 and x^T B x=0. If P=diag(-1,A) and Q=diag(0,B), the homogeneous determinant of the pencil sP+tQ is
    -s(10t^3-91t^2s+4ts^2+258s^3)/578.
The cubic has discriminant 581188248=2^3*3^2*17^3*31*53, and the leading coefficient 10 is nonzero. Thus the determinant has four distinct projective roots, over Qbar and in characteristics 7,11. This implies the intersection is a smooth complete intersection: P is nonsingular (also mod 7,11, since 258 is nonzero there), the four distinct generalized eigenvalues of P^{-1}Q give mutually P-orthogonal eigenvectors and each is nonisotropic (otherwise P would be singular). A singular point of the intersection would be an eigenvector in the kernel of a pencil member, hence could not lie on P=0. This same argument holds in each good residue characteristic. Smoothness and a rational point imply the curve is elliptic with good reduction at both primes.

Six distinct affine rational points [1:+/-e_i] are explicit. Using 68 times the coefficient matrices, the integer forms are
    q0(a,b,c,d) = -68a^2+68(b^2+c^2+d^2)-24bc-68bd-60cd,
    q1(b,c,d) = 64bc-34bd-10cd.
Enumerate projective points modulo p by setting the first nonzero coordinate to one and running all later coordinates independently over F_p. Testing q0=q1=0 gives #C(F_7)=9 and #C(F_11)=15. The attached Lean kernel checks reproduce both counts and gcd=3. Prime-to-p torsion injects under good reduction; 7 does not divide 15 and 11 does not divide 9, so all of J(Q)_tors has order dividing 3. The six rational points therefore force positive Mordell-Weil rank. Thus this fixed quadratic metric realizes the infinite-direction case, where the lower Omega(n log n) and upper O_epsilon(n^(1+epsilon)) both apply.

## 7. Verification, sources, and next obligations

[EllipticUnitDirections53.lean](../sims/EllipticUnitDirections53.lean) contains five strict named kernel checks under supplied Lean 4.36.0-rc2: pole isolation in each of the two residue-coordinate cases, both finite-field counts, and their gcd. All passed, with only propext, Classical.choice and Quot.sound; no sorryAx, native_decide or custom axioms. The finite counts use decide +kernel. The full algebraic-geometric proof is prose, not formalized.

External inputs: the classical Mordell-Weil theorem, Faltings's abelian Mordell-Lang theorem (G. Faltings, The general case of S. Lang's conjecture, in Barsotti Symposium in Algebraic Geometry, 1994, pp. 175-182; also the explicit coset statement in Ghioca-Tucker, [Theorem 1.1](https://personal.math.ubc.ca/~dghioca/papers/linears2.pdf)), Poincare complete reducibility, the Weil pairing, and prime-to-p torsion specialization at good reduction. The Mordell-Lang input is not the weaker genus>=2 curve finiteness theorem. A scoped search for the specific elliptic-unit-distance consequence found no matching theorem, but is not a comprehensive novelty review.

Next: independent audit of the pole isolation and the reduction to Q-defined integer-slope abelian cosets; determine if O(n log n) or a comparable explicit polylogarithmic upper bound is possible, and seek an extension beyond coefficient rank three, especially the fixed smooth cubic-field K3 surface regime. No uniform bound over metrics of arbitrary Mordell-Weil rank or progress on the full restricted exponent is claimed.
