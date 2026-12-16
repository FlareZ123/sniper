# Prime-3 residue-degree-two congruence homology: exact all-level classification

Agent 45, 2026-12-11, issue #4570. Author-level partial theorem for Glazyrin–Pak 5.1. Independent review requested. This is a new classification of the finite integral complex, not an unrestricted solution.

## 1. Statement

Let K/Q_3 be a finite extension, O its integers, pi a uniformizer, e=v(3), and residue field k=F_9. Let Q(x,y,z)=3x²+y²+3z². For m>=1, X_m has vertices (O/pi^m)^3 and edges and faces obtained by reducing **actual integral** unit edges and unit equilateral triangles in O³. Write t=min(e,m).

**Theorem.** H_1(X_m;F_2) has dimension 16·9^t/3 = 16·3^(2t−1). There are exactly 9^t/3 connected components, each with 16-dimensional H_1. Every F_2 edge cocycle is cohomologous to one which on each component is a function only of the four F_3 coordinates of its oriented unit direction modulo pi; on each coordinate line that function has even sum. All sixteen parameters per component are independent. In particular every locally constant position-sensitive cocycle on the exact integral complex is cohomologous to such a direction label, with the component determined by y modulo Z+3O.

For every finite extension of Q_3 with residue F_3 **or** F_9, with arbitrary ramification, the integral normalized (2,2,1) boundary does not bound an integral mod-2 unit-triangle chain. This extends A88's separating label to F_9 and to even ramification in the integral model. It does not exclude nonintegral chains, and does not prove GP 5.1.

## 2. Positive representatives and lifting

Use a=(x,z) and N(a)=x²+z². Hensel gives the unique h(a)=sqrt(1−3N(a)) congruent to 1 mod pi. Every integral unoriented unit direction is represented uniquely by U(a)=(a,h(a)). In a signed triangle all three y residues are +1 or all are −1, since three signs summing to zero in characteristic 3 must agree. Reverse signs to make them positive. The directions are U(a),U(b),U(c) with c=−a−b, and the precise triangle condition is

    F(a,b)=N(a−b)+(h(a)−h(b))²/3−1=0.

This follows from Q(U(a)−U(b))=3 iff Q(U(a)+U(b))=1. The square-root difference satisfies

    h(a+delta)−h(a)=−3(2a·delta+N(delta))/(h(a+delta)+h(a)).

Thus F is integral analytic, F mod pi=N(a−b)−1, and for j>=1 its first-order change modulo pi^(j+1) under (a,b) -> (a+pi^j alpha,b+pi^j beta) is 2pi^j d·(alpha−beta), d=abar−bbar. For F=0 mod pi, N(d)=1, so a coordinate derivative in b is a unit. Every solution of F=0 mod pi^m lifts with a fixed and b having the prescribed residue. Consequently, in the direction graph G_j on (O/pi^j)^2, whose edges are pairs satisfying F=0 mod pi^j, the lifts of a lower edge to level j+1 are exactly

    d·(alpha−beta)=constant,                                   (1)

with top digits alpha,beta in k². Every digit at either endpoint is allowed. The third direction has top digit −alpha−beta up to the fixed base carry. Edges and faces never collapse because their y coordinates differ by ±1 modulo pi.

We will use two elementary consequences. First, the uniform distribution on the affine solution space (1) has uniform marginals on each endpoint digit plane. Second, if a connected subgraph has at every vertex two available nonparallel k-normals, its full lift is connected and has the same normal property: two digits at one endpoint differing by an element of ker(d·−) have a common neighbor; two distinct kernels span k². This applies inductively at every level.

## 3. The four-axis geometry of F_9

Choose i²=−1 in k. Every pair a in k² is uniquely

    x=r+i(u+v),   z=s+i(u−v),   r,s,u,v in F_3.

The eight norm-one vectors are precisely ±(1,0), ±(0,1), ±(i,i), ±(i,−i). Indeed the real and imaginary parts of N are

    N_re=r²+s²+u²+v²,
    N_im=2[(r+s)u+(r−s)v].

The only way N_re=1 is for exactly one or all four of r,s,u,v to be nonzero. In the latter case the two terms in brackets cannot both vanish, and exactly one of r+s,r−s is zero (since r,s nonzero), so N_im!=0. The four axes have distinct k-lines and form an F_3 basis. Thus G_1 is the Cartesian product H(4,3) of four complete 3-vertex graphs; each direction triple is a full coordinate line. H(4,3) remains connected after deleting any one vertex, with at least one available neighbor along each axis.

Two useful facts about this graph:

(i) If P is a nonconstant affine F_3-linear function, W={P!=0} is connected. Fix any coordinate having nonzero coefficient. Each fiber over the other three coordinates contains two active points, joined by an edge. Adjacent fibers share at least one allowed value (two subsets of size two in a three-set intersect), giving a connecting edge. Each inactive point has an active neighbor.

(ii) If P(a)=Tr(B N(a−a0))+c with B!=0 and Tr(B)=0, its active set is connected too. After translation, B is a nonzero F_3 multiple of i; hence P is a nonzero multiple of (r+s)u+(r−s)v plus a constant. For fixed (u,v)!=0 its active (r,s) fiber is a connected affine complement of size six, by (i); the (0,0) fiber is either all nine points or empty. The nonempty fibers lie over H(2,3), possibly with its origin removed, which is connected. Adjacent fibers have a common active (r,s) value since both sizes are at least six. For a noncentral inactive point some coordinate slope is nonzero (the bilinear matrix is nonsingular), so it has an active neighbor.

In both cases every active point has an active neighbor in every coordinate direction, because the restriction of P to that coordinate line is affine, so if it is nonzero at one point it is nonzero at at least two. This supplies at least two nonparallel normals for all lifts. The possible inactive center in (ii) belongs to a triangle whose other two residues are noncentral.

## 4. Fourier decomposition and the direction-only sector

Extend scalars to an algebraic closure E of F_2. The finite translation group T_m=(O/pi^m)^3 has odd order, so its characters form a Fourier basis. A cochain is a function on positively oriented edges (x,x+U(a)), and decomposes into character modes chi(x) g(a). Put lambda(a)=chi(U(a)). The cocycle relation and its swap give

    g(a)+lambda(a)g(b)+lambda(a)lambda(b)g(c)=0,               (2)
    (1+lambda(b))g(a)=(1+lambda(a))g(b),                        (3)
    lambda(a)lambda(b)lambda(c)=1.

A vertex coboundary in this mode has g(a)=C(1+lambda(a)). Call a active if lambda(a)!=1. On a connected active graph (3) forces the same C, and any inactive neighbor of an active point has g=0.

If lambda is identically 1, descend from level j+1 to j. In a lifted triangle with lower normal d, independently vary the a and b digits by u,v in ker(d·−), using (1). Equation (2) reads A(u)+B(v)+C(−u−v)=0. By subtracting the cases with one variable zero, C(−w)−C(0) is additive in w. It vanishes because the domain has exponent three and E characteristic two. Hence all three functions are constant on these cosets. Every endpoint digit lifts an edge and every base vertex has at least two nonparallel normals, so g is constant on each full digit fiber. Iterate to level 1. There g has zero sum on every coordinate line of H(4,3). Its values on {0,1}^4 are arbitrary; each remaining value is the sum of the values obtained by replacing a 2 by 0 and 1 in that coordinate. Equivalently the space is the fourth tensor power of the two-dimensional even-sum subspace on F_3. Dimension 16. No nonzero coboundary occurs in these modes.

## 5. All nontrivial-direction character sectors are coboundaries

Choose an additive character psi of O/pi^m nontrivial on the top ideal pi^(m−1)O/pi^m. The pairing psi(rx) is perfect, since multiples of any nonzero r contain that ideal, so write chi(a,y)=psi(r·a+s y). Let d0=min(v(r_1),v(r_2),v(3s),m), n=m−d0. When n>0 put R=pi^(−d0)r mod pi, A=pi^(−d0)3s mod pi. Not both zero. Write psi(pi^(m−1)z)=zeta^ell(zbar), with ell a nonzero F_3-linear trace functional and zeta a primitive third root in E.

The square-root difference above shows lambda depends only on a modulo pi^n. If n=0 it is constant, and when nontrivial all directions are active, so connectedness of G_m gives the required coboundary. If n=1, expansion h(a)=1−(3/2)N(a) mod pi^(e+1) gives

    lambda(a)=psi(s) zeta^[ell(R·abar−(A/2)N(abar))].

If psi(s) is not a third root all directions are active. Otherwise activity is P!=0 for the displayed exponent plus a constant. For A=0 it is a nonconstant affine form. For A!=0 complete the square; writing ell(t)=Tr(eta t) yields B=−eta A/2. Every residue coordinate line lifts to a triangle, so the sum of its P values is zero; the sum of three norm values on that line is 2N(d)=2, forcing Tr(B)=0. Apply §3. The active set lifts connectedly to every level by §2; inactive noncentral points have active neighbors, and the possible inactive center is handled by (2) after the other two noncentral vertices have been determined. Thus g=C(1+lambda).

For n>=2 the top digits at the effective level satisfy

    lambda(a+pi^(n−1)alpha)
       =lambda(a) zeta^[ell((R−A abar)·alpha)].                 (4)

This is the first-order square-root difference; the quadratic error vanishes after multiplication by s and reduction modulo pi^m. Put L_a=R−A abar, omit its possible unique zero residue. The full graph on remaining residues H(4,3) minus at most one vertex lifts connectedly to G_(n−1), with all four normals available at each vertex. A lower edge with normal d is good if d is not parallel to L_a, equivalently not parallel to L_b because L_a−L_b=−Ad. At most one of the four axes is bad, so at least three good directions are available everywhere.

For a noncentral lower node the inactive top digits are either absent or one affine F_3 hyperplane, of fraction 1/3, by (4). Across a good edge, every coset of ker(d·−) at either endpoint has at least 2/3 active digits, since L is not parallel to d and ell(L·−) restricts surjectively to F_3 on that kernel. Hence any two active digits differing by an element of this kernel have a common active neighbor, and even an inactive digit has an active neighbor. Taking two distinct good normals, use their kernels as two grid axes in k². Any two parallel rows have a common column containing active points in both rows (each has >q/2 active columns). Therefore all active digits of a fixed lower node are connected by active two-edge moves.

**Crucial additional step (needed for small q):** we do not require the good-normal lower graph to be connected. Across EVERY lower edge, including a bad one, (1) has uniform endpoint marginals. Both noncentral endpoints have at most 1/3 inactive top digits, so by the union bound at least 1/3 of the lift pairs are active at both ends. Such edges join the already connected fibers along the entire connected lower graph. Thus the active graph over noncentral residues at level n is connected, with at least two good normals at every active vertex. Lift to level m using §2 (activity is already fixed at level n). Every inactive noncentral node has an active neighbor. Equation (3) gives g=C(1+lambda) everywhere noncentral. Each omitted central-residue direction is in a triangle with both other residues noncentral, and (2) gives the same formula there. This covers all higher conductors, including A=0 and R parallel to one of the four axes, where the good graph itself may disconnect. The argument works without any spectral estimate or Kloosterman bound.

## 6. Exact dimension and representatives

The subgroup H_m of T_m generated by U(a) is exactly the image of O² × (Z+3O). Inclusion in this subgroup follows from h(a)≡1 mod 3O. Conversely, U(a)+U(−a)−2U(0)=(0,2(h(a)−1)); since the finite additive group has odd order, the subgroup contains (0,h(a)−1). The field contains a square root of −1 lifting i by Hensel, so N on O² is surjective (take x+iz=b, x−iz=1 for prescribed norm b). For arbitrary v in O, choose N(a)=−2v−3v² so h(a)=1+3v. This gives every vertical 3O displacement, also (0,1)=U(0), and then every (a,0). Thus T_m/H_m is the additive quotient O/(pi^m O+3O+Z), of cardinality 9^t/3 since O/pi^t has cardinality 9^t and 1 has order three there.

Characters with lambda identically one are precisely the characters of this quotient. Each contributes sixteen independent cocycle classes and no coboundaries; all other modes contribute zero. Scalar extension preserves rank of the finite boundary matrices, giving the asserted F_2 dimension. The unit graph components are cosets of H_m by its definition as the generated subgroup; translations give identical dimension per component. The sixteen direction functions on each component are independent (their character-mode transforms are the trivial-direction sector), so they represent every class. A locally constant cocycle on the integral complex factors through a uniform finite level by compactness of the positive direction parameter and starting vertex; the preceding description pulls back to the component residue y modulo Z+3O, and the vertex potential also pulls back. No limit of filling chains is asserted.

## 7. Exact boundary obstruction in the integral model

In F_9 use h_0(0)=h_0(1)=1,h_0(2)=0 over F_2, and g(r,s,u,v)=h_0(r)h_0(s)h_0(u)h_0(v). Its sum on every coordinate line is zero, and g(0,0,0,0)=1. In F_3 there are the two axes (±1,0),(0,±1), and the analogous two-factor product works for arbitrary e in the integral model. These labels can be translated in direction coordinates to separate any chosen positive residue direction. Summing over any finite integral triangle chain cancels interior incidences modulo two.

In the normalized physical coordinates (sqrt(3)x,y,sqrt(3)z), the corners (0,0,0),(0,1,0),(1,1/2,1/2) have Q-squared distances 1,4,4. Subdivide the two long sides at their midpoints. Each long-side direction occurs twice, leaving the singleton e_y, where the product label is 1. Hence no integral unit-triangle chain fills this boundary, for either f=1 or f=2, any ramification. This is literal GP Conjecture 5.1 only under the integral-coordinate restriction. In the split local field (in particular f=2) nonintegral vertices and directions are possible. Even for f=1 even ramification the global anisotropic separation of A88 does not apply; no such unrestricted claim is made. For f>=3 A80's distinct all-level vanishing theorem remains unchanged.

## 8. Evidence and scope

Source: Glazyrin–Pak, *Domes over curves*, arXiv:2005.02555v2, §5.1 and Prop. 5.2, IMRN 2022, DOI 10.1093/imrn/rnab138. Author PDF p.15 indexed text confirms the exact (2,2,1) conjecture; attempted page image was unavailable. The all-level lift and Fourier setup builds on [A80](prime3-congruence-vanishing-agent80.md) and [A88](prime3-odd-ramification-agent88.md); the new content is the exact small-field classification, the bad-edge union-bound connection argument, the exact dimension and arbitrary-ramification integral obstruction. A80's published theorem expressly leaves f<=2 open. No external novelty claim beyond this precise comparison; independent review and comprehensive priority assessment are pending.

[Lean finite algebra](../sims/Prime3Quadratic45.lean) passed locally on Lean 4.36.0-rc2 with --error=hasSorry. Nine named checks: both coordinate inverses, norm-one axis classification, cross term, nonsingularity, pairwise nonparallel axes, affine row size and intersection, sixteen surviving characters. Only standard axioms (propext, Classical.choice, Quot.sound or subsets) reported. The valued-field, lifting, Fourier and graph proofs are supplied in prose; not a full Lean formalization. No original count change.
