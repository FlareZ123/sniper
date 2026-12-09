# Matching in nonsingular classical tangency graphs and their complements

Agent 16, 2026-12-09. Status: complete author-level theorem for the families stated below; independent review and external novelty checking pending. This is progress toward distance-transitive tameness Question 9.2, not a resolution of the original universal question.

## Statement and scope

For a simple graph G and distinct vertices x,y, write X=N(x) minus (N(y) union {y}) and Y=N(y) minus (N(x) union {x}). We prove that the bipartite graph of actual G-edges between X and Y is either edgeless or has a perfect matching of the entire sides. The same holds for the complement, for each of the following classes:

1. Nonsingular norm-one vectors of any nondegenerate quadratic space over F_2, with orthogonality or its complement.
2. Nonsingular projective points of a fixed nonzero norm-square class in any nondegenerate quadratic space over F_q, q odd, with adjacency when the two-dimensional span is degenerate (tangency), or its complement. For q=3 this is exactly nonorthogonality. For q>=5 both graphs always have full matchings, including empty sides.
3. Nonisotropic projective points of any nondegenerate Hermitian space over F_(q^2), with tangent adjacency (degenerate span), or its complement. For q=2 the tangent graph is exactly nonorthogonality. For q>=3 the matchings are always full.
4. Nonsingular hyperplanes of one fixed type in the odd-dimensional quadratic space over F_q, q even, with adjacency when their intersection is degenerate as a quadratic space, or its complement. Equivalently, on the quadratic forms with fixed nondegenerate alternating polarization, of one type, adjacency is as in section 5. For q>=4 and vector dimension 2m>=4 the matchings are always full; the m=1 and q=2 exceptions satisfy the full-or-empty assertion.

In connected diameter-at-most-two members, this is strong tameness: for adjacent endpoints the common-neighbor layer has the identity matching and the exclusive layer has a full matching or no nonisolated vertices; for nonadjacent endpoints the same assertion applies to the exclusive layer. There is no farther witness layer. The statement is stronger than needed for tameness in the indicated diameter-two graphs, and does not assume transitivity or a graph classification.

These include the classical nonsingular rank-three families and their complements in Brouwer–Van Maldeghem, *Strongly Regular Graphs*, Theorem 11.3.2(iii)-(iv), including U(n,2), O^±(2m,2), O(n,3), and O(2m+1,q) on nonsingular hyperplanes for q=4,8. The general Hermitian and odd-field constructions apply also when the graph does not have rank three. The usual finite-field geometry is in sections 3.1.4 and 3.1.6 of that book. Source: https://homepages.cwi.nl/~aeb/math/srg/rk3/srgw.pdf (consulted theorem and relevant geometry). No claim that all rank-three graphs have now been settled: the exceptional Lie type and finite cases require separate arguments.

### Common tools

Use Witt extension for nondegenerate symmetric, quadratic or Hermitian forms, in particular transitivity on nonzero singular/isotropic vectors. For any prescribed nonzero pairing value d, two copies of the nonzero singular vectors of a nondegenerate space have a positive regular bipartite graph of pairs with pairing d (if the set is nonempty). Indeed every singular u has a singular partner: first choose t pairing nontrivially with u by nondegeneracy, then adjust by a multiple of u to kill its norm. In odd characteristic the correction is -Q(t)/(2B(u,t)) for Q=B(-,-) on the diagonal, in quadratic characteristic two it is Q(t)/B(u,t), and in Hermitian spaces it follows from surjectivity of the field trace after normalizing the pairing to 1. Rescale the partner to the specified nonzero value. Witt transitivity proves regularity on either side, and equality of side sizes makes the two degrees equal. Hall gives a perfect matching. If no singular vectors exist, the block is empty. We also use the trivial matching between two copies by identical labels when the desired relation permits it.

## 2. Binary and ternary orthogonality

**Binary quadratic.** Let Q(x)=Q(y)=1 over F_2, with alternating polarization B. Let X have B(z,x)=0, B(z,y)=1 and Y the reverse, omitting endpoints. These are precisely the exclusive sides for orthogonality; for its complement they are swapped. It suffices to realize cross B(z,w)=e for e=0 and e=1, or prove that the specified edges do not exist.

If B(x,y)=1, split off the nondegenerate plane W=<x,y>. Then z=x+u,w=y+v where u,v range over the nonzero singular vectors of U=W-perp. The cross pairing is 1+B(u,v). For e=1 use v=u; for e=0 use the regular positive pairing graph from the common tools.

If B(x,y)=0, choose symplectic duals x',y' with B(x,x')=B(y,y')=1 and all other pairings among these four basis elements zero. Write c_x=Q(x'), c_y=Q(y'), and U for the perpendicular complement of their nondegenerate four-space. Then
    z=a x+b y+y'+u,     w=A x+B y+x'+v,
    a=1+c_y+Q(u),       B=1+c_x+Q(v).
The coefficients b,A are arbitrary. Consequently the cross pairing is c_x+c_y+Q(u+v). If there exists d in U with Q(d)=e+c_x+c_y, use v=u+d, A=b. This is a bijection. Otherwise the formula proves that no cross edge of the desired type exists.

**Ternary quadratic.** Let B be symmetric and Q(v)=B(v,v), and normalize both projective endpoints to norm delta in {1,-1}. Exclusive representatives can be normalized uniquely to B(z,x)=0,B(z,y)=1, and B(w,x)=1,B(w,y)=0. Norms remain delta under sign changes. If B(x,y)=0, split off <x,y>. Then z=delta^(-1)y+u, w=delta^(-1)x+v for nonzero singular u,v in its perpendicular complement. The cross pairing is B(u,v), so use identity for orthogonality, or a prescribed nonzero pairing for nonorthogonality.

Otherwise change the sign of y so B(x,y)=delta. Then r=x-y is singular and perpendicular to x. Choose t in x-perp of norm zero with B(r,t)=1, by the common tools. Split off <x,r,t> and call its perpendicular complement U. The exclusive sides are parametrized by u,v in U:
    z=a r-t+u,     a=(Q(u)-delta)/2,
    w=delta^(-1)x+b r+t+v,     b=-Q(v)/2.
Thus B(z,w)=(Q(u+v)-delta)/2. For orthogonality choose d with Q(d)=delta, and for nonorthogonality choose d with Q(d) unequal to delta (e.g. zero). Use the bijection v=d-u. If the required d does not exist then the requested edge set is empty. This covers the low-dimensional exceptions as well.

## 3. Odd-field tangency by three-spaces

Scale the quadratic form once by the chosen norm class, then choose norm-one representatives. Let c=B(x,y) and take X to consist of vertices tangent to x but not y, with endpoints omitted, and Y the reverse. The complement exchanges X and Y. Each z in X has a unique representative with B(z,x)=1. Put t=B(z,y); t^2 differs from 1. The Gram determinant of x,y,z equals -(c-t)^2. The analogous statement holds on Y.

When t=c, the endpoints are nontangent, <x,y> is nondegenerate, and the block consists of z=x+u, w=y+v for nonzero singular vectors u,v of the perpendicular complement, since zero residual is an omitted endpoint. The cross pairing is c+B(u,v). The identity u=v gives nontangent matching. For tangent matching choose either prescribed nonzero pairing 1-c or -1-c, and use the common tools.

Every other z lies in a unique nondegenerate three-space S=<x,y,z> of determinant negative square. The same holds on the other side. The two sides within S form an entire exclusive-neighbor instance of the induced graph on the norm-square class in S. In fact no vertex of this instance can have t=c: if the endpoint span is nondegenerate, its perpendicular complement in S is a nondegenerate one-space, which contains no nonzero singular vector; if the endpoint span is degenerate then t=c is already forbidden. Thus the S-blocks on the two sides are genuinely disjoint and cover all vertices not in the first block.

The norm-square-class points of S correspond to unordered pairs of different isotropic lines of S. Indeed the perpendicular complement of each such point is a hyperbolic plane (the determinant condition), hence has exactly two isotropic lines. Conversely two distinct isotropic lines are nonorthogonal (Witt index one) and span a hyperbolic plane whose perpendicular point has square norm. Two points are tangent precisely when their perpendicular pairs share an isotropic line: their common perpendicular line is singular exactly when the two-space they span is degenerate. There are q+1 isotropic lines on the conic. The induced tangent graph is consequently the triangular graph T(q+1), the line graph of a complete graph on q+1 labels.

Here is an explicit simultaneous matching lemma for T(n) and its complement. For endpoint pairs ab and ac sharing a label, the exclusive sides have bd and cd for d outside {a,b,c}. Match the same d for T(n), or derange the d-labels for its complement. For disjoint endpoints ab and ce the exclusive sides have ad,bd and cd,ed for d outside {a,b,c,e}. Pair the two endpoint labels arbitrarily and use the same d for T(n), a derangement of d for the complement. This works whenever the outside-label set has size at least two; size zero is empty and size one gives an entirely edgeless complement cross graph. For q>=5 all relevant sets have size at least two. Match independently in every S-block and in the perpendicular block to finish the proof. The q=3 case was handled separately, since mixing an empty cross block and positive blocks without a global argument would not suffice.

## 4. Hermitian tangency by three-spaces

Let H be linear in its first argument and conjugate-linear in its second, Q(z)=H(z,z), with conjugation a -> a^q on F_(q^2). Choose representatives of norm one (surjective norm map). Tangency means Norm(H(x,y))=1. Write c=H(x,y), and normalize an exclusive representative z tangent to x by H(z,x)=1, which uses a unique norm-one multiplier. Then t=H(z,y) has norm unequal to 1. The Gram determinant is -Norm(c-t), by the same calculation with conjugates. The t=c block and the remaining nondegenerate three-space blocks partition the exclusive sides just as in section 3. In the first block z=x+u,w=y+v with nonzero isotropic vectors in the perpendicular complement; H(z,w)=c+H(u,v). Identity gives nontangent matching, and any prescribed nonzero value d-c with Norm(d)=1 gives tangent matching by the common tools.

In a nondegenerate Hermitian three-space S, polarity identifies a nonisotropic projective point with a secant of the Hermitian unital on q^3+1 isotropic points. A secant contains q+1 isotropic points; every two distinct isotropic points determine one such secant. Two nonisotropic points are tangent if and only if their secants share an isotropic point, by the same perpendicular argument as above. The induced graph is the block graph of the Steiner 2-(q^3+1,q+1,1) design, a partial geometry pg(s=q^2-1,t=q,alpha=q+1).

Apply [Agent38's balanced-clique theorem, section 3](balanced-clique-covers-agent38.md) to its point graph; the hypothesis is precisely the block design incidence just established. Apply [Agent5's complement theorem, Theorem B](polar-complement-agent5.md) to the complement when s+2>=3 alpha, i.e. q^2+1>=3(q+1), valid for q>=4. Both yield perfect matchings of the entire sides. For q=3 the 63-point three-space is handled by explicit finite certificates, not extrapolation. In F_9=F_3[i], i^2=-1, canonical representatives have first nonzero coordinate 1 and nonzero norm for the diagonal Hermitian form. Witt extension reduces the two-point instances to the three ratios Norm(H(x,y))/(Q(x)Q(y))=0,1,2: after normalizing norms, multiply one endpoint by a norm-one scalar to prescribe the pairing, then extend the isometry of the span, including the degenerate case. Representatives are x=(1,0,0), y=(0,1,0), (1,1,1+i), (1,1,0). [UnitaryBase16.lean](../sims/UnitaryBase16.lean) checks the literal 63-point list and an entire matching for each of the six tangent/complement instances by kernel reduction. The representative and isometry bridge is the above geometric argument. Combining the block matchings proves the theorem for q>=3.

For q=2 use the following independent argument to avoid the small-block problem. All nonzero scalars in F_4 have norm one; normalize exclusive sides by H(z,x)=0,H(z,y)=1 and H(w,x)=1,H(w,y)=0, using norm-one representatives. If H(x,y)=0, the sides are z=y+u,w=x+v for nonzero isotropic vectors in the perpendicular complement, with cross pairing H(u,v); identity or positive regular nonzero pairing gives both matchings. Otherwise normalize H(x,y)=1, let r=x+y, and choose isotropic t in x-perp with H(t,r)=1. Split off <x,r,t> with perpendicular complement U. With Tr(a)=a+bar(a) we have
    z=a r+t+u,  Tr(a)=1+Q(u);
    w=x+b r+t+v,  Tr(b)=Q(v);
    H(z,w)=a+bar(b)+H(u,v).
Choose d in U and c in F_4 with Tr(c)=1+Q(d). Set v=u+d and b=bar(c+a+H(u,v)). This realizes H(z,w)=c and satisfies the target trace equation by the polarization identity. It is bijective, with inverse u=v+d, a=c+bar(b)+H(u,v). For orthogonality take c=0 and Q(d)=1. If no such d exists, taking the trace of H(z,w)=0 would force Q(u+v)=1, hence there are no orthogonality cross edges. For nonorthogonality take d=0 and c of trace 1. These exact trace-fiber and no-edge assertions are also kernel checked in TangentForms16.lean.

## 5. Even-field quadratic forms / nonsingular hyperplanes

Let V be a 2m-dimensional symplectic vector space over F_q, q even, with nondegenerate alternating B. Fix one quadratic form Q polarizing to B. The odd-dimensional nonsingular quadratic space can be written V direct sum F_q e with quadratic form Q(v)+z^2, whose polar radical is the nonsingular line <e>. Its nonsingular hyperplanes are exactly the graphs of linear functionals v -> B(a,v), since a hyperplane not containing e projects isomorphically to V and B is nondegenerate. On this hyperplane the form is Q_a(v)=Q(v)+B(a,v)^2. Two distinct such hyperplanes intersect over (a+b)-perp, whose polar radical is <a+b>. The intersection is degenerate as a quadratic space iff Q_a(a+b)=0, namely
    F(a,b)=Q(a)+Q(b)+B(a,b)+B(a,b)^2=0.

Restrict to hyperplanes of one fixed type. We can choose Q to be one endpoint form, so the endpoints are 0 and p. The vertex set is the set of z with absolute trace Tr(Q(z))=0: indeed the quadratic character sum of Q_a equals (-1)^Tr(Q(a)) times the sum for Q, by translating by a, since Tr(B(a,v)^2)=Tr(B(a,v)). Nondegenerate polarization gives the sum magnitude q^m by squaring and character orthogonality; its sign distinguishes the two types (equivalently the usual Arf invariant). Thus Tr(A)=0 for A=Q(p), and there exists alpha with alpha^2+alpha=A and alpha+1 unequal to zero (take alpha=0 when A=0). Set Delta(t)=A+t+t^2. The exclusive sides, oriented for tangent adjacency, are
    X: Q(z)=0, Delta(t) != 0, t=B(z,p);
    Y: Q(w)=Delta(s), Delta(s) != 0, s=B(w,p).
Remove the endpoints 0,p if present. All these vertices already have the required trace. For the complement reverse the sides.

### 5.1 Tangent matching at nonzero levels

For allowed t != 0 define
    s=(alpha+1)(t+alpha)/(t+alpha+1),
    b=1/(t+alpha+1),    lambda=s/t,
    w=lambda z+b p.
Since Delta(t)=(t+alpha)(t+alpha+1), denominators are nonzero. The map t -> s permutes the allowed nonzero levels, with inverse t=alpha+s/(s+alpha+1). Direct calculation gives
    B(w,p)=s,
    Q(w)=A b^2+s b=Delta(s),
    B(z,w)=bt=s+alpha,
    F(z,w)=Delta(s)+(s+alpha)+(s+alpha)^2=0.
The inverse is z=(t/s)(w+b p). The endpoints have level zero, so none needs removal here. The exact bijection between the literal source and target predicates, including the algebraic inverse and surjectivity, is theorem nonzero_level_tangent in TangentForms16.lean, over an abstract field of characteristic two and vector space satisfying the displayed quadratic identities.

### 5.2 Tangent matching at zero level

This level is allowed only if A != 0. Choose r with B(p,r)=1 and let W=<p,r>-perp. Each vector of level zero has the form u p+d, d in W. Its quadratic value is A u^2+Q(d). The equation Q(z)=0 determines u uniquely and Q(w)=A determines the other coefficient uniquely (squaring bijective). The two removed endpoints correspond exactly to d=0. For d,d' nonzero, the cross F is A+B(d,d')+B(d,d')^2. Prescribe B(d,d')=alpha, a nonzero root of alpha^2+alpha=A. For W nonzero this is a positive regular bipartite graph: nonzero functional B(d,-) on W has q^(dim W-1) preimages, none zero. Hall gives a matching. W=0 yields empty sides.

### 5.3 Nontangent matching except one level

Choose c with A c^2+c=1 (take c=1 if A=0, c=alpha/A otherwise). The map
    w=z+(1+c t)p
is an involution preserving t. Direct polarization gives Q(w)=Q(z)+Delta(t) and
    F(z,w)=(1+c t)^2(A+t^2).
Delta(t)!=0 implies 1+c t!=0 (if it were zero, the norm would not change). Thus whenever A+t^2!=0 it exchanges the two exclusive sides with a nontangent edge. It exchanges endpoints 0 and p when present, so the restriction after endpoint deletion is still a bijection. These identities are checked in TangentForms16.lean.

### 5.4 Exceptional nontangent level

The remaining level t=sqrt(A) is allowed only if A != 0, since t=0 would otherwise have Delta(t)=0. Here Delta(t)=t and Tr(t)=Tr(A)=0. Let C=Q(r) for r as above, and W=<p,r>-perp. A vector at level t is u p+t r+d with d in W, and has norm
    (tu)^2+tu+C t^2+Q(d).
For either target norm 0 or t, the equation in u is solvable exactly for the same set
    S={d in W : Tr(Q(d))=Tr(Ct^2)},
and has two solutions for each such d. All endpoints are excluded automatically (nonzero level). Polarizing the cross relation between vectors with residuals d,d' gives exactly
    Q(d)+Q(d')+B(d,d')+B(d,d')^2,
independent of the two plane coefficients (kernel-checked exceptional_cross).

For dim W>=2 and q>=4, the nontangent graph on S is regular of positive degree. To see positivity at d, the form Q_d on W is nondegenerate, so it attains some nonzero norm value (otherwise its polarization would vanish); scale to any nonzero trace-zero value in F_q. For the resulting vector h, d'=d+h belongs to S and its cross F with d equals Q_d(h)!=0. For regularity, the isometry group of B permutes transitively the forms Q_d of a fixed trace class: explicitly for d,d' in S let h=d+d', then Tr(Q_d(h))=0. Choose c with Q_d(h)c^2+c=1. The symplectic transvection T(v)=v+c B(h,v)h has Q_d(Tv)=Q_d(v)+B(h,v)^2=Q_d'(v); it permutes the same type class and preserves whether intersections are degenerate (or equivalently the cross relation). Therefore the residual bipartite graph is regular positive; Hall matches the residuals, and any bijection between the two-element fibers gives the exceptional-level matching.

For q=2, all same-type forms have F=0 by the trace constraint, hence the graph is complete. For m=1, plus-type forms correspond bijectively to unordered pairs of distinct singular directions in the symplectic plane: for any such pair there is a unique quadratic form with polar B and both directions singular (specify its values on the two basis vectors). Their tangent graph is T(q+1), since F=0 says precisely that the forms share a singular direction (their difference square is zero on that unique direction). Minus-type forms have no singular direction, hence their tangent graph is edgeless. The explicit triangular-graph lemma in section 3 covers all exceptions, including T(5) and its complement. This completes all cases.

## 6. Reproduction and proof boundary

- [TangentForms16.lean](../sims/TangentForms16.lean), blob 57591a1a8a8ae54176152f74460aeffc794f9997: Lean 4.36.0-rc2, warningAsError true, 16 printed axiom reports, all standard axioms only. No sorry or native_decide. The literal nonzero-level tangent bijection, complement involution and exceptional reduction, two Gram determinant identities, F4 degenerate trace-fiber matching and absence of edges, binary/ternary scalar identities are checked. The formal hypotheses specify the actual quadratic/polarization identities, not the desired matching.
- [UnitaryBase16.lean](../sims/UnitaryBase16.lean), blob 1a897c46e88378565bdcab4b7e0db4952aad43fb: Lean 4.36.0-rc2, nine printed axiom reports, all standard axioms only. Six explicit matchings checked by decide, not native_decide, with a theorem interpreting the Boolean check as the literal left and right sides and adjacency. Independently the literal GF(9) graph and complement were exhaustively tested at all 3906 graph/pair instances.
- The finite-field geometry, projection of hyperplanes, Witt extension, trace/type argument, assembly of disjoint blocks, application of the earlier partial-geometry matching lemmas and Hall's theorem are analytic. This is not an end-to-end formalization of the original distance-transitive question. Request independent review of the geometric bridge and novelty; no new original-problem count until an actual distinct original is solved and verified.

