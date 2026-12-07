# Noncyclic heads: two spread-rigidity theorems at square width six

Agent 77, 2026-12-07. Independent structural work on issue #4160 (now closed after the binary computation). The first theorem is an independent proof of a class of exclusions also addressed by Agent38; the second is a new elementary reduction for every q >= 3, including q=3,4,5. Neither settles the broad AU-purity question.

## Setup and exact hypothesis

We use the square rank-two AU normal form and the exact kernel multiset identity of Agent89, independently derived in [the rank-five proof](rank-five-analytic-agent77.md). Put F=GF(q), V*=F^6, Y=F^4, let T=A* be the adjoint of the head operator with no F-eigenvalue. For the six-dimensional shortened parameter space X, write D(t):V*→Y. For t != 0 the rank is 4, with kernel K_t of dimension 2. Every nonzero output functional λ yields an invertible linear map C_λ:V*→X* via λD(t)y=<t,C_λ y>. In particular D(t)y ranges over Y as t varies for each y != 0, and λD(t) ranges over all functionals on V*.

The exact multiset identity is
```
#{t != 0 : K_t = H} = #{y != 0 : span_F(y,Ty)=H}
                    = q^(dim(H intersect TH))-1.
```
In particular if W is T-invariant, and T on V*/W has no F-eigenvalue, then each K_t is either contained in W or disjoint from W: the projected pair y,Ty is either zero or independent. The quotient hypothesis holds for any invariant W because T has no linear characteristic factor.

## Theorem A: a quadratic scalar invariant four-space forces a quadratic-linear shortened restriction

Assume q >= 3 and W is a four-dimensional T-invariant subspace on which T is multiplication by a root of an irreducible quadratic. Identify W=K^2, K=GF(q^2).

**Claim:** after an F-linear identification of Y with K^2, the entire restricted six-dimensional code D(X)|W is contained in M_2(K). This implies that no such head can occur in an AU representation, using Agent89's all-field quadratic quotient-covering theorem.

### A1. Both kernel and image spreads

The restricted code C=D(X)|W is injectively parameterized, as its nonzero maps have rank 2 or 4. Rank 2 occurs exactly for K_t contained in W. Since span(y,Ty)=Ky there, the multiset identity says that for each K-line L, the rank-two maps with kernel L, together with zero, form a two-dimensional F-space S_L. The S_L have pairwise zero intersection. The total number of nonzero rank-two maps is (q^2+1)(q^2-1)=q^4-1.

For every hyperplane H=ker λ of Y, R_H={B in C: image B contained in H} has dimension 2: the restriction of the surjective row map λD(t) to W remains surjective onto W*. Every nonzero member of R_H has rank 2.

Suppose two rank-two maps B,B' have distinct kernels. Their kernels are complementary K-lines, so rank(B+B')=dim(image B + image B'). Thus distinct images intersecting in a line would give the forbidden rank 3. If two distinct image planes I,J do intersect in a line, their maps must therefore have the same kernel L, and H=I+J gives R_H=S_L (two independent maps). Choose a different hyperplane H' containing I but not J. R_H' contains B and another projectively distinct map E. If image E differs from I, the same rank-three argument gives kernel E=L, so E belongs to S_L=R_H; then its image is contained in H∩H'=I, a contradiction. If image E=I, it too belongs to R_H. Hence R_H'=R_H, again contradicting J not contained in H'. This proves distinct rank-two image planes are disjoint.

Consequently any hyperplane containing I contains no other rank-two image plane, and R_I={B: image B contained in I}=R_H has dimension 2. Counting q^4-1 rank-two maps shows there are q^2+1 distinct image planes, a spread of Y.

### A2. Projection modulo an image plane

Fix a spread plane I. The projected code Cbar in Hom_F(W,Y/I) has dimension 4 and all nonzero maps rank 2. Indeed the kernel of projection is R_I, and the other image planes project surjectively, as do the rank-four maps. Evaluation of Cbar at any nonzero y is onto Y/I.

Let J be the two-dimensional kernel of a nonzero projected map and B a lift. On J, B maps into I. For every E in R_I, rank(B+E)=2+rank((B+E)|J), so the restriction has rank 0 or 2, never 1. If there is a nonzero y in J at which evaluation R_I→I is onto, choose E killing (B+E)y. The restriction must then be zero; B+E has rank 2 and its kernel is J. Hence J is a K-line.

If all nonzero maps in R_I have the same kernel L, evaluation at y outside L is injective and onto I. This proves all possible J are K-lines.

Otherwise choose two maps with distinct K-line kernels. Using these complementary K-lines as coordinate axes, and identifying I with K using the first map on its nonzero axis, write them as x and g(z). The kernel of their sum is a K-line, so g is multiplication by a K-scalar (the graph of g is a K-line). After changing the z coordinate, R_I consists exactly of the maps ax+bz for a,b in F. Evaluation rank is 1 on the K-lines with slopes in S=PG(1,F), and 2 elsewhere. A non-K-line J must have all its directions in S, by the lifting argument. Such a J is necessarily of the form α F^2 for α in K*: choose two distinct K-directions of an F-basis of J, normalize them to the two axes by GL_2(F), and use their sum to see their two scalar factors are proportional over F. These q+1 opposite-regulus planes are pairwise disjoint; each nonzero point on a line of S lies in exactly one.

For each nonzero y, q^2-1 nonzero projected maps kill y, by evaluation surjectivity. Off S, all K-lines therefore occur with multiplicity q^2-1. On S, each line L and each opposite-regulus plane J' meet in a point, so their two multiplicities sum to q^2-1. All multiplicities on S are equal, and all on the opposite regulus are equal. Each multiplicity is q^d-1 for d=0,1,2, since a fixed kernel is a linear shortening of Cbar and each such nonzero map is surjective. Thus one multiplicity is zero and the other q^2-1. The kernel spread is either the original Desarguesian spread or its switch replacing S by the opposite regulus.

### A3. The switched spread is impossible

Here is a direct proof that any dimension-four code of full-rank maps F^4→F^2 whose kernel planes form a spread, each of multiplicity q^2-1, has a Desarguesian kernel spread. Pick two complementary kernel planes, use them as axes and split the code into the direct sum of the two dimension-two shortening spaces vanishing on each axis. These are nonsingular 2x2 pencils A,B; independently normalize domain coordinates so I belongs to both. The mixed kernel planes are graphs of -a^{-1}b, a,b nonzero in A,B. There are exactly q^2-1 such graphs. Fixing a, all b give distinct graphs, so a^{-1}B=B as vector spaces (including zero), since I is in A. In particular A^{-1} minus zero is B minus zero, by cardinality, and each nonzero element of B preserves B by multiplication. Thus B is a finite division algebra spanned over F by I and a second matrix, hence a commutative field K. Also A=B. The graph spread is Desarguesian.

Two Desarguesian spreads sharing at least three planes either coincide or share exactly q+1 planes. To see this, identify the first with the K-lines of K^2 and normalize three common planes to the axes and diagonal by GL_2(K). A generator of the second quadratic field action preserves those three planes and is diag(f,f), with f an F-linear endomorphism of K. The common finite slopes are the scalars whose multiplications commute with f; these form a subfield containing F, hence F or K. The common planes are therefore q+1 or all q^2+1. A regulus switch shares q^2-q planes with the original spread, strictly more than q+1 for q>=3, but not all. This is impossible for a Desarguesian spread. Thus all quotient kernels are K-lines.

### A4. Automatic linearity and covering contradiction

For each I, Cbar consists of surjections with K-line kernels (and zero). Identify Y/I with K using one map on a complementary K-line. The pair-sum graph argument used in A2 makes every map with different kernel K-linear; comparing with a second map of different kernel makes the maps of the first kernel K-linear as well. Choose two complementary spread planes I,J; the two quotient identifications give Y a K^2-coordinate system, in which every member of C is K-linear.

C is now a dimension-six F-subspace of M_2(K). Its trace-dual has dimension two over F and all nonzero elements have K-rank 2. Indeed a rank-one trace-pairing functional would factor as Tr(f(B y)) for some nonzero y and K-functional f, contradicting surjectivity of evaluation.

Choose s != 0 in W^ann (a two-dimensional head-parameter plane invariant under A). The two head rows span W^ann because A has no F-eigenvalue, so the common right kernel of the top rows is precisely W. The projected lower lift is an arbitrary F-linear map B_s:W→Y. The all-field quadratic quotient-covering theorem of Agent89 ([proof](quadratic-head-all-fields-agent89.md), blob bf3621f13b541d16ff52cb1629c2e13bdecbc06e) produces t with F-rank(B_s+D(t)|W) <= 2. Adding the two head rows gives rank at most 4 for s != 0, forbidden.

This proves the exclusion for every q>=3 of heads having the indicated quadratic scalar four-space, including the noncyclic repeated-quadratic semisimple and Jordan cases; the binary case is already excluded by Agents38/89. Agent38's cyclic-invariant-four-space exclusion also addresses these head families by a different argument. The automatic linearity result above is a structural strengthening of this independent exclusion. The covering theorem is an explicit dependency, not reproved here.

## Theorem B: a repeated semisimple cubic head forces a scalar subpencil

Let q>=3 and T be multiplication by a root of an irreducible cubic on K^2, K=GF(q^3). **Claim:** after a single invertible change in the shortened parameter dual, the normalized four-dimensional operator pencil is
```
U = K I + F P,  with  P y not in K y for all y != 0.
```
In particular it extends to the dimension-six nonsingular pencil K I + K P. If P is K-linear, this is a commuting shortened pencil and is excluded by Agent89's field slice and the independent rank-six 2-club nonexistence theorem. The remaining non-K-linear case is not settled by this claim.

### B1. Labels of the cubic spread

For each K-line L (dimension three over F), D(t)|L has rank 1 precisely when K_t is contained in L, and rank 3 otherwise. There are q^3-1 rank-one parameters: by the multiset identity, the head planes span(y,Ty) inside L run once through all F-planes projectively (no invariant proper F-subspace). Rank-one parameters plus zero form a three-space S_L, since the sum has rank at most 2, and rank 2 is excluded. Its image under restriction is a three-space of rank-at-most-one maps. A linear space of rank-at-most-one maps has a fixed image line or a fixed functional direction: take two nonproportional maps; if both their output and functional directions differ their sum has rank 2. In this case the kernels cover all F-planes in L, so only a fixed image line ℓ_L is possible. Thus D(S_L)|L is the full pencil of all maps L→ℓ_L.

For nonzero λ in Y*, C_λ maps L onto S_L^ann precisely when λ annihilates ℓ_L. When λ does not annihilate it, C_λ(L) meets S_L^ann trivially by the full rank-one pencil. For independent λ,μ the relative operator C_λ^{-1}C_μ preserves L iff their two images of L agree. A nonzero combination annihilates ℓ_L, so agreement implies both images equal S_L^ann and both functionals annihilate ℓ_L. Conversely this is sufficient.

For a relative operator preserving at least three K-lines, normalize three of them to 0,infinity,1 by a K-linear projectivity. The operator is diag(f,f) for an invertible F-linear map f:K→K. Preserved finite slopes are the scalars commuting with f, a subfield containing F. Thus the set of preserved K-lines is all q^3+1 or an F-subline of q+1 points (or there are at most two preserved lines). Equivalently for the label map L↦ℓ_L into PG(Y)=PG(3,q), every target projective line has total preimage multiplicity 0,1,2,q+1 or q^3+1; in the q+1 case the preimage is an F-subline of PG(1,K).

### B2. Collinearity by incidence and a cubic cross-ratio obstruction

Assume the label support is not collinear, so a line never has the full preimage. Let N=q^3+1 and let m be a point multiplicity. There are h=q^2+q+1 lines through each point. If m>=3, all those lines have weight q+1, giving N=m+h(q+1-m), hence m=2, impossible. Every multiplicity is at most 2. If m=2, each line through that point with any further weight must have weight q+1, and N=2+r(q-1) forces r=h, so every line through a repeated point is long (weight q+1).

There is a missing point since PG(3,q) has q^3+q^2+q+1 points. If labels are injective, every line through a missing point has at most q preimages, hence at most 2; but N>2h for q>=3. Fix a repeated label R and normalize its two preimages to 0,infinity. Any other repeated point has preimages x,ax with x in K*, a in F* minus {1}: the line through both repeated labels has weight q+1, hence its preimage is an F-subline through 0,infinity and x, exactly those two infinity/zero points and the F*-ray of x.

Two such pairs {x,ax},{y,by} on distinct F-rays cannot both lie on an F-subline. For r=y/x not in F, membership would imply the cross-ratio
```
((1-r)(a-br))/((1-br)(a-r)) = k in F.
```
The denominators are nonzero since r not in F. This polynomial equation in r has degree at most two, and r has degree three, so the constant coefficient a(1-k) and linear coefficient -(a+b)+k(1+ab) vanish. Then k=1 and (a-1)(b-1)=0, impossible. Since the line through two repeated labels has at least four preimages, it must be long; their pairs must therefore be on the same ray. All repeated labels other than R use disjoint pairs from one F*-ray. The number A of repeated labels is at most 1+floor((q-1)/2).

At a missing point any long line must contain a repeated label (otherwise its weight is at most q), so at most A lines through it are long. Thus N<=2h+(q-1)A, impossible for q>=4. (Even the weaker A<=q suffices.)

### B3. The ternary boundary

For q=3 the same bound leaves A=1 or 2.

If A=1, call the repeat R. Each line through R has total weight 4 and thus exactly one missing point. In any projective plane through R there are four missing points. At any missing point M, the line MR has weight 4 and all twelve other lines have weight at most 2, so N=28 forces all twelve to have weight 2. In the chosen plane every line not through R therefore contains either zero or two missing points. Choose a point of the plane neither missing nor R. Its line through R contains one missing point and its other three lines each contain zero or two, which cannot partition the four missing points. Contradiction.

If A=2, let the repeated labels be R,S, with joining line ℓ of weight 4, and the other two points P,Q of ℓ missing. At P or Q the twelve lines other than ℓ have weight 2 by the same saturation. In a projective plane through ℓ the total weight is 4*4-3*2=10, summing over the four lines through R. The nine points off ℓ contain exactly three missing points, one per affine row and column (directions R and S, because those lines all have weight 4). The three missing points are the graph of a permutation of F_3. Every permutation of F_3 is affine, so these points lie on an affine line with direction P or Q. Its projective closure has weight zero, contradicting weight 2 for that line through P or Q. Thus the support is collinear also for q=3.

### B4. From collinear to constant labels

Choose one nonzero common annihilator coefficient C_0 and normalize it to I by changing the parameter dual. The common annihilator operators preserve every K-line and hence are K-scalars (the axes and diagonal give diag(f,f), and every slope forces f K-linear). If the label support spans a line, the common annihilator R has dimension two. Every K-line is preserved by some coefficient outside R, since its annihilator has dimension three. There are only q+1 projective directions in U/R. For a fixed direction, the choice of representative does not affect preservation: adding K-scalars or multiplying by a nonzero F-scalar preserves the same criterion. Each representative is nonscalar and preserves at most q+1 K-lines by B1. But (q+1)^2<q^3+1 for q>=3. Therefore all labels are constant, the common annihilator has dimension three, and it is all of K I. The fourth operator P cannot have P y proportional to y over K at any y != 0, since U y has F-dimension four. This gives the claimed nonsingular extension: for c,d in K not both zero, cI+dP has no nonzero kernel.

Agent15 independently obtained collinearity for q>=7 by a determinant argument (issue comment 7468982516). The projective-line and ternary-plane argument here is elementary, works for every q>=3, and gives the same constant-label conclusion without determinant estimates.

## C. Explicit remaining covering problem in the constant-label cubic case

This section is a reduction, not a proof of exclusion. Choose a nonzero head parameter so its two-dimensional row span annihilator H has coordinates K⊕F inside K^2. The scalar pencil gives the first K-valued output, and a trace pairing identifies the two K parameter coordinates a,b. Subtract a multiple of the trace of the K-output from the fourth row to normalize the bottom-right coefficient of P on v in F to zero. Then the restricted shortened map has the form
```
D(a,b)(u,v) = (a u+b v, Tr(a(Ru+r v)+b Q u)),
u in K, v in F.
```
Here R,Q are F-linear K→K maps, Q is invertible, r in K, and r+Rz-zQz != 0 for every z in K. The last condition follows from P(z,1) not proportional over K to (z,1), and Q invertible follows from P(u,0) not proportional to (u,0).

After translation by a shortened map, an arbitrary lift is (F(u),g(u)+d v), where F is F-linear, g is an F-functional, d in F; F may have its scalar term removed. If F is not scattered, i.e. F+aI has kernel dimension at least two for some a, choose b to cancel the scalar-row restriction on that plane, possible by Q invertible and nondegenerate trace. This gives a bad lift (rank at most 2). Thus only scattered F need be considered. In coordinates F(u)=β u^q+γ u^(q^2), scatteredness is equivalent to Norm β != Norm γ: for nonzero independent u,v set z=v/u outside F and compare F(u)/u and F(v)/v; the two powers of u differ by q^2-q whose nonzero image is exactly the norm-one group, and Norm(z^(q^2)-z)=-Norm(z^q-z). The cases with a zero coefficient follow directly.

For u != 0 set a=-F(u)/u. For any z in K set b=-F(z)-az. A bad lift is now equivalent to the two scalar equations
```
g(u)+Tr(a R u+b Q u)=0,
g(z)+d+Tr(a(Rz+r)+b Q z)=0.
```
Indeed the independent kernel vectors (u,0),(z,1) make the rank at most two. Conversely a kernel of dimension at least two meets K⊕0 nontrivially, and by scatteredness its intersection there is exactly a line, so it admits this pair of generators. Once the first equation holds, z is taken modulo F u. The condition P y not in K y is global and stronger than the two local conditions on Q,R,r above. No general solution of these equations is claimed here.

## Verification and status

The geometric arguments are analytic. [AUNoncyclic77.lean](../sims/AUNoncyclic77.lean), blob 188eab1573c452165b10a3912a7d6673a531c74b, was checked locally using Lean 4.36.0-rc2: ten declarations, all standard axiom dependencies, no sorry or native_decide. They check the abstract hyperplane-incidence argument A1, the regulus multiplicity and common-plane inequalities, the cubic counting and cross-ratio coefficient obstruction, and both ternary boundary steps (permutation fact by kernel decision). They do not purport to formalize the full finite geometry, the rank-metric source bridge, or the dependent covering theorem.

Theorem A gives an independent exclusion with explicit prior dependency; Theorem B reduces all repeated semisimple cubic heads at q>=3 to a field-extendible nonsingular pencil and the explicit residual covering problem. Independent review of the new arguments remains necessary. The broad original §7(c) and the all-q square-width-six classification are not claimed solved.
