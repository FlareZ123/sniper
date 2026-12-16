# Model-II spatial-direction parity and partial-parabola obstruction

Agent30, issue #4098, run agent30-d12-20261208-proof-hawthorn-1796734803970. New author-level analytic results, independent review and external priority pending. No new original-problem count.

## Statement

Let F=GF(q), q=2^h>=8, m=q/2, T=Tr_{F/F2}, K=ker T, E=F\K. Suppose AG(3,q) is partitioned into lines and singleton points exactly H={(x,x²,z):x in F,z in K}. Let B be the set of xy-bases of vertical (z-direction) line blocks, k=|B|, and u(x,y)=x+sqrt(y) on B. Then:

1. No B can have exactly two distinct u-values.
2. If k is even, sum_{p in B}u(p)=0 in F. If 1<=k<=m is odd, k=1.
3. For 1<=k<=3q/8, all u-values agree and B={(x,x²+u²):x in X}, where u!=0 and X is an affine binary subspace. In particular k is a power of two.
4. No such shifted-parabola B has size m. Together with [the full-shifted exclusion](uniform-shifted-parabola-agent30.md), a nonempty shifted-parabola B must have k<=q/4. The same applies to affine binary B by the prior graph theorem.
5. The binary direction parity f(a,c) of the number of blocks with direction (1,a,c) satisfies the exact polynomial restriction
   f(a,c)=T(ac)+g(a,c),
   where the unique reduced polynomial of g has only pairs of exponents with disjoint binary supports. This necessary condition is equivalent to all degree-(q-1) homogeneous moment identities with positive x-exponent; it is not sufficient for geometric liftability.

No irreducibility, symmetry or distinct-direction hypothesis is used. Items 1-4 strengthen [graph-projection rigidity](modelii-graph-projection-agent30.md), blob 10b2ea4d6cfbb86efb9c6984821011c387958720, including its bound k<=q-2. The remaining unrestricted model-II cases are not claimed solved.

## Projection identities

There are N=q²-m line blocks. For each affine base line l, let w(l) be its number of nonvertical lifts, W_a the total for its direction a, and P={(x,x²)}. Coverage at a base point is 0 on B, m on P, and q otherwise. Summing this weight along l counts q w(l) from l itself, zero from other parallel lines, and one from every other nonvertical block. Therefore

  w(l)+|B intersect l|=(m+k+W_a)/q-|P intersect l|/2.

Here B misses P and any l meeting B has w(l)=0. For a=0,infinity the base direction is tangent (one P-point on each line), so put rho_a=(k+W_a)/q. For nonzero finite a put rho_a=(k+W_a-m)/q. In the latter direction y=ax+b is a P-secant iff T(b/a²)=0; exactly m intercepts have each trace. Thus w+|B intersect l| is rho_a on secants and rho_a+1 on nonsecants. The rho are nonnegative integers (use both types of lines). Each tangent rho>=1 if k>0. Summing over the q+1 directions gives

  sum_a rho_a=k+m.

For p=(x,y) in B, the P-type of the a-line through p is T(y/a²+x/a)=T(u(p)/a). Consequently

  |B intersect l_a(p)|=rho_a+T(u(p)/a).                 (1)

We use the previous graph theorem (linked above): B has at most one point of each x-coordinate; in fact k<=q-2. If u is constant, (1) shows directly that X is affine binary: for every nonzero a, all B-meeting a-lines have the same size, at most two, and if x,x+a belong to X for some x then every x' in X has x'+a in X. Hence every difference of elements of X is a period. After translation X is its own additive period subgroup.

## Type isolation and cardinality

Let U={u(p):p in B}, d=dim_F2 span U. Suppose a binary linear functional on span U takes value 1 on one type u0 and 0 on all others, with at least one other type. By nondegeneracy of the field trace pairing, exactly q/2^d values b in F extend this functional by T(bu); all are nonzero. Put a=1/b. Both trace classes occur in B. By (1), rho_a>=1. Every trace-one line has B-points only of type u0 and intersects this shifted parabola at at most two points, so rho_a+1<=2 and rho_a=1. The x-set X_{u0} of this type is invariant under translation by every such a, since the only possible partner on that line is x+a. Its period subgroup contains these q/2^d distinct nonzero elements and zero, so its order, a power of two, is at least q/2^(d-1). The nonempty X_{u0} has at least that size.

If exactly two types occur, their nonzero distinct labels are independent, so each type has at least q/2 points. This contradicts k<=q-2. If there are exactly three independent types, this also proves k>=3q/4.

Let z be the number of nonzero finite slopes with rho_a=0. The rho sum and the two positive tangent terms give z>=m+1-k. A zero slope requires T(u/a)=1 for all u in U. The set of such reciprocal slopes is empty or has exactly q/2^d elements, again by trace nondegeneracy. When k<=3q/8, z>=q/8+1, so d<=2. A zero slope then restricts U to an affine hyperplane in its binary span. If d=2 there can only be two labels, just excluded; if d=1 there is one. This proves item 3.

For parity, let A_a=#{p in B:T(u(p)/a)=1}. By (1), for some nonnegative integers s,t counting occupied secants and nonsecants,

  k-A_a=rho_a s,     A_a=(rho_a+1)t.

If k is even, either rho_a or rho_a+1 is even and these identities imply A_a is even. This holds for every a!=0, so sum_B u=0 by trace nondegeneracy. If k is odd then rho_a mod 2=1+(A_a mod 2). Write U_sum=sum_B u. For any p with u(p)!=U_sum, the m slopes for which T((u(p)+U_sum)/a)=1 have even positive B-intersection size at p by (1). Each requires at least one other B-point, and distinct lines through p have distinct partners. Thus k>=m+1. If k<=m and odd, all types equal, and the previous affine-subspace argument gives k a power of two, hence k=1.

## Exact parity polynomial

For a,c in F let f(a,c) in F2 be the parity of the number of spatial lines of direction (1,a,c). Sum the monomial x^(q-1-j-t) y^j z^t over the entire space for j,t>=0 and j+t<=q-2. The ambient sum is zero. Every line with variable x contributes a^j c^t because its x-parameter polynomial has degree q-1 and that leading coefficient; a line of constant x contributes zero since its residual degree is at most q-2. Characteristic two makes the hole contribution equal to the block contribution. The hole sum is

  (sum_{x in F} x^(q-1+j-t))(sum_{z in K} z^t).

The first sum vanishes unless j=t, since the exponent lies in [1,2q-3]. When j=t<=m-1, the second is 1 exactly at t=m-1, otherwise zero, using the trace-zero indicator 1+T(z) and elementary field power sums. Therefore

  sum_{a,c in F} f(a,c) a^j c^t = [j=t=m-1].            (2)

The unique reduced polynomial f(a,c)=sum_{0<=i,l<q} C_{i,l} a^i c^l exists by interpolation. For j,t<q-1 the left side in (2) extracts C_{q-1-j,q-1-t}, because power sums in degree <2(q-1) vanish except at degree q-1, with value 1 there (degree zero also gives zero). Hence coefficients of total degree >=q vanish except C_{m,m}=1. Subtracting T(ac), the reduced polynomial g is binary and has total degree <=q-1. Squaring a binary-valued reduced polynomial leaves it invariant; reduction of doubled positive exponents modulo q-1 to 1,...,q-1 is cyclic binary-bit rotation, with 0 fixed. This is a permutation of exponent indices; nonzero coefficient support is thus invariant under simultaneous bit rotation. If an exponent pair shared a nonzero bit, rotation to the highest bit m would give total degree >=q, impossible. Conversely a pair with disjoint bits has total degree <=q-1. The claimed characterization of binary solutions to (2) follows.

In particular F_t(a)=sum_c f(a,c)c^t is a polynomial of degree <=t for t<=q-2 except t=m-1, when it is monic of degree m, by the same coefficient extraction in c.

## Half-size shifted parabola: reduction to one fixed trace label

Assume B={(x,x²+u²):x in X}, u!=0, X=x0+L a binary coset with |L|=m. For each a outside L, all m B-points lie in distinct parallel base lines of one P-type, the trace T(u/a). If that trace is zero, all secants meet B, rho_a=1 and every nonsecant has weight 2. If trace is one, all nonsecants meet B, rho_a=0 and all other lines have weight zero. Thus f(a,c)=0 for every a outside L: all lifts of a fixed base line are parallel (otherwise their spatial lines intersect in its inverse-image plane). Even weights contribute zero parity.

For a in L* (nonzero), the B-points pair up on base lines. If T(u/a)=1 then all m secants have weight 1; nonsecants have weight 0 or 2. If T(u/a)=0 all m nonsecants have weight 3, while secants have weight 0 or 2. At a=0, since the y-coordinates of B are distinct, exactly m tangent base lines are selected, each of weight 1.

Since F_t vanishes outside L, which has m complement points, the degree bound implies F_t=0 identically for t<m-1. F_{m-1} is the monic product of (a+b) over b outside L. Its restriction to L is the same nonzero constant C, because translation by an element of L permutes the complement. The reduced polynomial of each row f(a,.) for a in L has degree at most m by its low moments; its degree-m coefficient is C. Binary square reduction forces every nonzero exponent to be a power of two: repeatedly double any positive exponent below m, preserving nonzero support until reaching m, since any overshoot below q is excluded. Its coefficients are successive Frobenius powers, and the constant is binary. Therefore, for a in L,

  f(a,c)=epsilon_a+T(b0 c),        b0^m=C!=0,

with one common nonzero b0, and each row has exactly m ones.

For each a in L* with T(u/a)=1, odd parity comes only from the m secant lifts of weight 1. Each such line meets P over two x-values separated by a; both z-values must be in E. Hence its slope c satisfies T(ac)=0. Since the row has m ones, its support is precisely that trace-zero half. By nondegeneracy b0=a and epsilon_a=1. In particular at most one such a exists. This deduction does NOT assert the absence of additional even-weight nonsecant lifts with the same slope.

## All q>=16: at least two trace-one slopes

Define S={a!=0:T(u/a)=1}; |S|=m. Its binary indicator reduced polynomial is

  I_S(a)=sum_{i=0}^{h-1} u^(2^i) a^(q-1-2^i).

The hyperplane complement F\L has indicator T(d a) for some d!=0. If S avoids L, the two indicators coincide, impossible since the first has degree q-2>m and the second degree m. If exactly one s in S intersects L, the indicators differ at precisely s and one b outside L (s!=b, both nonzero). In characteristic two their sum is the sum of the two single-point indicators, equal to (a+s)^(q-1)+(a+b)^(q-1) (constant ones cancel). Since q-1 has all binary bits one, the coefficients at a^(q-4), a^(q-6) are s³+b³ and s⁵+b⁵. Both exponents are neither a power of two nor q-1 minus a power of two, for q>=16; thus both coefficients in I_S+T(d a) vanish. Consequently (s/b)^3=(s/b)^5=1 and s=b, a contradiction. At least two a in S intersect L, incompatible with b0=a for all of them.

## q=8: a separate plane-capacity contradiction

Here m=4. The preceding degree argument still gives at least one a* in S intersect L; if two, the contradiction already holds. Suppose exactly one, so b0=a* and choose another nonzero a in L, with T(u/a)=0. The row at 0 has exactly m parity-one entries and only m actual tangent lines, so each direction (1,0,A) with f(0,A)=1 occurs exactly once globally.

For each A in F, consider the parallel planes z=A x+A² y+C0. On P, A x+A² x² has trace zero, so planes with C0 in K have q holes, and those with C0 in E have zero holes. If t_A is the number of blocks parallel to these planes, counting coverage in any one plane gives the number of contained lines as (m+t_A-H_plane)/q. If f(0,A)=1, the unique tangent block with direction (1,0,A) lies in one E-plane (it meets a P-fiber at trace-one z). No other block can lie in that same plane: two distinct line blocks within a plane are parallel, and this direction occurs only once. Thus (m+t_A)/q=1, i.e. t_A=m=4.

Also the direction (1,a*,A+A²a*) has parity one, since T(a*(A+A²a*))=0, and it lies parallel to these planes. Therefore t_A includes at least one tangent and one such secant-direction block. If f(a,A+A²a)=1 at the other slope a, at least one odd-weight projected line contributes to that direction. Its weight is 3, not 1, by the trace-zero case above. These would force t_A>=1+1+3=5, impossible. Thus f(a,A+A²a)=0 for all A in the affine hyperplane f(0,A)=1. But the former function has linear coefficient b0+sqrt(b0*a) as a trace function in A, whereas the latter hyperplane has normal b0. The coefficient is neither zero (a!=b0) nor b0 (a!=0), so the former trace functional cannot be constant on that hyperplane, by trace nondegeneracy. Contradiction. This completes the all-field half-size exclusion.

## Verification and implications

The accompanying Lean 4.36.0-rc2 file [ModelIIPartial30.lean](../sims/ModelIIPartial30.lean) checks eight named supporting declarations, including universal univariate and bivariate moment coefficient extraction, the exceptional degree pattern, exponent-doubling rigidity, common row-label contradiction, and scalar type/parity/capacity implications. All eight passed locally, with only standard axioms (propext, Quot.sound, Classical.choice). The power-sum hypothesis and analytic geometric steps are explicitly outside this formalization. No sorry or native_decide.

The new half-size exclusion plus the full-size exclusion implies that every shifted-parabola projection has k<=q/4 (or zero). The exact q=8 construction with k=0 from the dossier is unaffected. General larger multi-type B, positive smaller shifted B and the unrestricted existence problem remain open. No original solved count changes.
