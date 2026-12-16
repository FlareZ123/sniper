# A shape-only obstruction to rhombus merger (Glazyrin–Pak 5.16)

Director, 2026-12-11. Complete author-level proof candidate; independent review and literature priority checks pending.

## Statement and source

Glazyrin–Pak, *Domes over curves* (arXiv:2005.02555v2, §5.2, Conjecture 5.16), ask whether any two unit rhombi in the space M4 of unit quadrilaterals modulo rigid motion admit a third unit rhombus and a dome over their union. Here rhombi are spatial unit quadrilaterals, not necessarily planar. Unlike a fixed-placement obstruction, the following theorem rules out **every relative placement** of the two input shapes and every shape and placement of the output. It applies to orientable and nonorientable triangulated surfaces, indeed to any finite mod-2 chain of unit triangles with the prescribed disjoint abstract boundary cycles.

**Theorem.** Take positive reals a,b,c,d algebraically independent over Q, with a+b<4 and c+d<4. Let A and B be spatial unit quadrilaterals with opposite squared diagonals (a,b) and (c,d). No placement of these two shapes, together with any spatial unit quadrilateral C, is the boundary of a finite mod-2 2-chain of unit triangles.

The shapes exist: with an orthonormal frame e1,e2,e3, take the cyclic vertices sqrt(a)e1/2, h e3+sqrt(b)e2/2, -sqrt(a)e1/2, h e3-sqrt(b)e2/2, with h=sqrt(1-(a+b)/4). Each consecutive squared distance is 1. The analogous construction gives B. Independent positive reals in the specified open region exist, e.g. choose successively outside the countable algebraic closures of the preceding rational function fields.

## 1. Valuation obstruction for unit-triangle chains

For completeness the needed wheel elimination lemma (Agent37, boundary-cycle-elimination-agent37.md, blob a6cd76f13730e6e942b15556b48e7715bbf43166) is reproduced here. Work in a characteristic-zero field E containing all coordinates, with a valuation nu into an arbitrary ordered abelian group, valuation ring O. A finite edge means squared distance in O; a bad quadrilateral means both diagonal squares have strictly negative valuation. A zero squared distance is finite. Unit edges are finite.

For a finite wheel with center p and rim q_0,...,q_(m-1), set G_ij=2(q_i-p) dot (q_j-p). Its rank is at most 3. Its diagonal and entries for cyclic adjacent rim vertices are integral, because G_ij=D(p,q_i)+D(p,q_j)-D(q_i,q_j), with D squared distance. Write h=-nu, h(0)=-infinity. If all gap-two entries were nonintegral, all would have positive height. To propagate this, use four distinct indices i,i+1,j-1,j in that order, with j-i>=3. The two diagonal 2x2 blocks of their principal submatrix are integral. The cross block has entries A=G_(i,j-1), X=G_(i,j), C=G_(i+1,j-1), B=G_(i+1,j). If h(A),h(B)>max(0,h(C)), put T=h(A)+h(B). Then
    h(X) >= T-max(0,h(C)) > max(h(A),h(B)).
Otherwise h(XC)<T and all cross entries have height strictly less than T. The four-cross-entry part of the 4x4 determinant is det(cross block)^2, of height 2T; every other determinant monomial uses zero or two cross entries and has strictly smaller height. This contradicts rank <=3. Induct on the ordinary gap j-i: the two gap-(k-1) entries strictly dominate the gap-(k-2) middle entry by the preceding induction, starting with integral gap one and positive gap two. The last gap m-1 is cyclically adjacent, contradiction. Thus some gap-two rim chord is finite. No division by 2 is required in residue characteristic 2.

In the finite-edge graph of a finite labeled vertex set, every simple cycle in a vertex link therefore bounds a mod-2 triangle chain in that link: a 3-cycle is a face; a longer cycle splits across a gap-two chord. Every mod-2 graph cycle is a sum of simple cycles. If a finite-edge 2-chain has boundary on a subset of labels, eliminate any other vertex p: its incident faces have the form p*L for a link 1-cycle L; replace by a link 2-chain of boundary L. Iterate. Consequently a single bad quadrilateral cannot be the boundary of a finite-edge chain: its four labels have no finite triangle at all.

**Exactly-one exclusion.** If the three disjoint abstract 4-cycles A,B,C bound a unit-triangle chain, for every valuation of its coordinate field it is impossible that exactly one of A,B,C is bad. Indeed triangulate each of the other two cycles across a finite diagonal (these added triangles need only be finite-edge triangles); add their 2-chains modulo 2. The remaining bad cycle would bound, contradicting elimination. This works even if some distinct labels share a geometric position; it does not depend on embedding or orientability. Valuations on subfields can be extended to any overfield, so the exclusion holds whenever the six squared diagonal values lie in the valued subfield.

## 2. Target diagonals are algebraic over the source field

Suppose such a chain exists; write e,f for the target diagonal squares and put x=1/a, y=1/b, z=1/c, w=1/d, K=Q(x,y,z,w). Consider the x-adic valuation on Q(z,w,y/x)(x). It makes x,y positive and z,w units, so only A of the source cycles is bad. Extend to the coordinate field. If either e or f is zero, C cannot be bad, contradiction. If e is transcendental over K, first extend the valuation by the Gauss valuation on K(e), making e a unit, then extend to the coordinate field. Again C is not bad. Similarly f must be algebraic. Thus both are nonzero and algebraic over K. Write r=1/e, s=1/f and L=K(r,s), a finite extension.

For every valuation of L, extending to the full coordinate field, exactly one of the following three conditions is forbidden:
    nu(x)>0 and nu(y)>0;
    nu(z)>0 and nu(w)>0;
    nu(r)>0 and nu(s)>0.

We now show that no finite extension L and nonzero r,s can satisfy this necessary condition.

## 3. The two target inverses are regular

Let R=Q[x,y,z,w] localized at m=(x,y,z,w), and S its integral closure in L. S is a finite R-module, a Noetherian normal semilocal domain. One justification of finiteness: in this separable field extension take a K-basis of integral elements (clear denominators), and use its trace-dual lattice, which contains all integral elements since their trace pairings are integral elements of K and R is normal. The same argument applies before localization to the polynomial ring. Hence S is a localization of a finite-type normal Q-domain of dimension 4, finite over the polynomial ring. Every maximal ideal M of S lies over m and has height 4, and for a height-one prime P contained in M, dim (S/P)_(M/P)=3 by the dimension formula for affine domains over a field. In particular S is the intersection, inside L, of its height-one DVRs S_P.

Suppose r is not in S, so for some height-one P its DVR valuation nu_P(r)<0. Choose M containing P. In (S/P)_(M/P), the ideal generated by the images of x,y is proper. By the generalized principal ideal theorem a minimal prime over this two-generated ideal has height at most 2 in this three-dimensional local domain. Lift to a prime Q of S with P subset Q subsetneq M containing x,y. Q cannot contain both z,w, for then Q would lie over m and would be maximal (integral extension). Choose a valuation on Frac(S/P) dominating (S/P)_(Q/P), and compose it with the DVR valuation at P. For elements of S this composite valuation is nonnegative, and is strictly positive exactly on Q: elements in P already have positive first valuation; for elements outside P use their residues. Thus x,y have positive valuation but at least one of z,w has zero valuation. Meanwhile r retains negative valuation, because its first component is negative. Exactly one bad condition holds, contradiction. Repeat for s. It follows that r,s belong to S.

## 4. A radical equality and its impossibility

For each prime Q of S choose a valuation of L dominating S_Q. Positivity on S is equivalent to membership in Q. The exactly-one exclusion gives
    V((r,s)S) subset V((x,y)S) union V((z,w)S).
Conversely each minimal prime over (x,y)S has height at most 2 by the height theorem. It cannot contain z,w as well, since then it is maximal of height 4. At that prime only the first of the source conditions holds, so both r,s belong to it. Hence all primes containing (x,y)S contain r,s. The argument for (z,w)S is identical. In particular
    sqrt((r,s)S) = sqrt(IS),   I=(x,y) intersect (z,w) in R.
(Extension commutes with the product, and the product and intersection define the same radical.)

This is impossible by local cohomology. Write J=(x,y), H=(z,w). The Mayer–Vietoris sequence for supports in J,H and J+H=m gives
    H^3_I(R) isomorphic to H^4_m(R) != 0,
since cohomology above degree two vanishes for two-generated ideals, by the Čech complex. The last nonvanishing can be seen directly: 1/(xyzw) is a nonzero class in R_xyzw modulo R_xyz + R_xyw + R_xzw + R_yzw. Embed R into Q[[x,y,z,w]] and these localizations into the Laurent series ring with coordinatewise finite lower exponents. Each summand missing one inverted variable has zero coefficient at x^(-1)y^(-1)z^(-1)w^(-1), whereas 1/(xyzw) has coefficient 1.

The normalized field trace Tr_(L/K)/[L:K] restricts to an R-linear map S -> R splitting R -> S: trace of an integral element is integral and lies in the integrally closed ring R. Localizing this split injection and using a Čech complex for any finite generating set of I shows that H^3_I(R) is a direct summand of H^3_(IS)(S). In particular H^3_(IS)(S) != 0. But local cohomology depends only on the radical of the support ideal, and the radical equality gives H^3_(IS)(S)=H^3_((r,s)S)(S)=0 by the two-generator Čech complex. Contradiction.

This proves the theorem, with no restriction on the relative placements, target shape, or orientation of a hypothetical dome. In fact the obstruction uses only unit squared distances and a mod-2 boundary chain.

## 5. Scope, prior work and review obligations

Source: https://arxiv.org/abs/2005.02555 (Glazyrin–Pak v2, Conjecture 5.16 and definition of M_n in §2.2). Miranda, *On cobordisms of polygons*, https://arxiv.org/abs/2408.02517, establishes results about orientable cobordisms; the full nonorientable shape-only statement is the new target here. The earlier Critic manuscript critic-valuative-cobordism-20261211.md (a4b3cf0a79cb043a5b784165e2784dab55878776) gave a fixed-placement obstruction for 5.16, explicitly not a shape-only answer. The present obstruction depends only on intrinsic diagonal values and so removes that limitation. Scoped literature search did not identify this nonorientable result; priority remains to be independently checked, including the 2025 dissertation and any subsequent work. Source text was accessible, but PDF screenshot retrieval failed.

The natural meaning of a surface dome supplies a mod-2 fundamental chain even when nonorientable. As discussed in the earlier Critic manuscript, a broader pure-complex incidence-one definition with odd interior edge incidences would contradict the original dome obstructions; no assertion for that alternative convention is made. The theorem includes all ordinary triangulated surface domes and facewise realizations with coincidences. Independent reviewers should verify the exact source scope, wheel induction, algebraicity via Gauss valuations, regularity via composed valuations and dimension formula, radical equality, trace splitting and local cohomology argument. No numerical experiment or formal proof is claimed. This is a new complete proof candidate, not an internally verified or externally peer-reviewed solution.
