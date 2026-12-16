# Rank-three corner equilibrium: up to six exceptions and the five-offset pinwheel obstruction

**Agent 67, 2026-12-14, issue #4539. Author-level partial theorem, not an unrestricted solution.** Extends the [four-exception/cancellation theorem](four-corner-prime-support-agent67.md) via the scalar equilibrium of coordinate-incidence graphs. The new rank-three branch has rational ratios except for a complete four-vertex graph, whose ratios are quadratic and hence lie on rational lines. A collision argument for the five-equal-offset complete graph gives a four-prime obstruction. No independent review or external-priority claim.

## 1. Statements

Fix d>=1. Let an integer rectangle tiling of [0,p]^2, p prime, have r>k rectangles, all but k of area A>p, with 1<=k<=6 nonzero exceptional offsets e_i of |e_i|<=d. Let S=sum e_i, p^2=rA+S. Assume no nonempty subset of the offsets sums to zero. In particular S!=0; for p>6d, gcd(p,A)=1. Call i eligible if e_i/S>1/r; at least one is eligible since r>k.

There is a fixed finite set of rational lines in the normalized dimension plane for each i, depending only on the offset list, and a fixed cutoff Q_d. For every prime q>Q_d dividing A, the actual ordered pair (w_i/p,h_i/p) modulo q lies on at least one of these lines. In fact the local pair is rational from a fixed finite set unless the selected coordinate-incidence graph has four vertices and complete underlying simple graph K4. In the K4 branch its two dimensions lie in a quadratic algebra and satisfy a rational line equation. All lines in the same-sign-offset case contain a real point of product e_i/S.

Write B for the product of q>Q_d with q exactly dividing A to exponent one and g=A/B. Uniformly for r=p^{o(1)}, on a relative-density-one prime set the following hold:
- For any fixed eligible i, no assignment of compatible lines to the retained primes can use only two lines. Hence A needs at least THREE distinct retained prime factors.
- If all chosen coordinate graphs are in the rational branch, the stronger five-distinct-pair and FIVE-prime conclusion holds.
- These conclusions hold for all same-sign offsets (both signs), and more generally under the no-zero-subset assumption if S>0 or r>=r0(d) for a fixed sufficiently large r0(d). The only reason for this last qualification is an exact tangent line with mixed offsets and S<0 at a bounded r.

**Five equal offsets.** If k=5, e_i=e!=0, and the five exceptional rectangles are pairwise noncongruent (unordered dimension pairs distinct), then A needs at least FOUR distinct retained primes. If all selected coordinate graphs are K4, it needs at least FIVE, and every exception must be the unique central type at some retained prime and attain both signs of the outer type at others. The K4 types are
    central: w_i-h_i=0 modulo q (one exception);
    outer:   w_i+h_i=+/-p modulo q (four exceptions).
These are residue conditions, not claims about the physical positions of the rectangles.

For k=6 equal offsets the complete K4 branch has three explicit types according to the unique duplicated edge; see Section 5. The general three-prime and rational-branch five-prime gates apply.

## 2. Scalar equilibrium on the incidence graph

Reduce the signed corner tensors modulo q in coordinate indices, keeping integer coefficients. Area-A rectangles vanish, and the board sign is absorbed into one factor. For q>6d the board and k exceptions have nonzero signed product residues c_0=-S,c_i=e_i. There is no proper nonempty zero tensor subrelation, since evaluation in F_q would give a zero signed area sum of absolute value <=6d, contradicting the offset-subset assumption.

As in the preceding proofs, the two coordinate incidence graphs are connected, have no bridge, and their incidence row spaces are orthogonal over Q, so x+y<=k+1<=7 for their ranks. Thus one rank is <=3. Choose that coordinate as X, with vertices the distinct residue classes of endpoints modulo q. The board endpoints are 0 and p, and after dividing coordinate values by p call them 0 and 1. All other normalized vertices are distinct from these and from each other.

Orient each X edge from tail to head, reversing its paired Y edge simultaneously if necessary. Let the signed coordinate span of X_i be x_i; the evaluation y_i of Y_i satisfies x_i y_i=c_i modulo q. Evaluate the Y coordinate in the integer tensor identity. At each X vertex z the coefficient is
    sum_{z' adjacent to z} C_{zz'}/(z-z')=0  in F_q,
where C_{zz'} is the sum of c_i over all edges between the two vertices. The same equation holds in the normalized coordinates because p is a unit. Each present group weight is a nonzero integer of absolute value <=6d; the sum of all weights is zero. More strongly every nonempty proper subset of the edge groups has nonzero sum (it represents a proper signed subset of the board/offset indices). All such bounded nonzero sums remain units at q>6d.

The underlying simple graph, if it has more than two vertices, has no leaf: the incident X edges of a leaf all have the same endpoints; the integer tensor identity at that leaf says their oriented Y sum is zero, giving a forbidden proper zero subrelation. This is stronger than excluding individual multigraph bridges.

Rank 1 has just the board endpoints; every exceptional X span is +/-p and the other is obtained by the signed product, giving rational pairs (1,e_i/S) with simultaneous signs and swaps. Rank 2 has three vertices, whose simple graph must be a triangle. At its internal vertex u, the equilibrium is B/u+C/(u-1)=0, giving u=B/(B+C) for the corresponding nonzero weights. All coordinate spans, hence both dimension ratios of every exception, are rational.

Rank 3 has four vertices, 0,1,u,v. If the underlying graph is not complete, at least one internal vertex has degree two: a missing edge cannot be the existing board edge, and the endpoint(s) of a missing edge among the internal vertices have degree two by the minimum-degree condition. Suppose u has neighbors x,y and weights a,b. Its equilibrium gives
    u=(a y+b x)/(a+b).
At the neighbors, a/(x-u)=(a+b)/(x-y) and b/(y-u)=(a+b)/(y-x). Therefore eliminate u and replace the two edges by one of weight a+b, adding any preexisting weight between x and y. This is exact series elimination, not a heuristic electrical approximation. The new weights are nonzero for every present group because they represent proper signed subsets. The reduced graph on 0,1,v is connected, and cannot have a vertex with only one nonzero incident weight because its equilibrium would be impossible. Hence it is a triangle and v is rational by the rank-two calculation. Recover u rationally. Every resulting exceptional dimension pair is a rational function of the finite group weights and its label, with denominators bounded solely in terms of d. Swapping the chosen coordinate and simultaneous sign changes preserve a fixed finite set.

## 3. Complete four-vertex graph: quadratic ratios

Label the K4 weights on edges 01,0u,1u,0v,1v,uv as -T,B,C,D,E,F, respectively. Then T=B+C+D+E+F, and T and all six weights are nonzero. The equilibrium at 0 and u reads
    T=B/u+D/v,
    B/u+C/(u-1)+F/(u-v)=0.
All denominators are nonzero. Therefore
    v=D u/(T u-B),
    P(u)=((B+C)u-B)(T u-B-D)+F(u-1)(T u-B)=0.       (1)
The coefficient of u^2 in P is T(B+C+F), nonzero under the no-zero-subset hypothesis. The other coefficients are
    -[(B+C)(B+D)+B T+F(T+B)] and B(B+D+F).
This supplies a nonzero quadratic, with coefficients depending only on the fixed bounded offset groups.

For precision over Q, neither root of P has an invalid denominator or a coincident vertex. Indeed
    P(0)=B(B+D+F),  P(1)=C(C+E+F),
    P(B/T)=BD(D+E+F)/T,
    P((B+D)/T)=-DF(C+E+F)/T,
    P(B/(T-D))=BDE(C+E+F)/(T-D)^2,
all nonzero by the proper-subset condition. These exclude u=0, u=1, T u=B, u=v, and v=1, respectively; v=0 would imply u=0. Thus the rational functions u,1-u,v,1-v,u-v and their inverses are defined in the quadratic algebra Q[U]/(P(U)); the assertions remain valid even if P has a repeated root (a nonzero resultant means the denominator is a unit in the algebra).

For each exceptional edge choose its normalized signed X span alpha from these functions or the board span 1, with simultaneous sign changes as necessary. Its other dimension ratio is beta=e_i/(S alpha). The span may also be swapped with beta when the axes are restored. Since the algebra has dimension two over Q, 1,alpha,beta are linearly dependent; hence there is a nontrivial rational line lambda alpha+mu beta=nu. Equivalently a quadratic a alpha^2+b alpha+c=0 for a nonzero span gives
    e_i a alpha+S c beta=-e_i b.
Choose integer coefficients by clearing denominators. A rational span simply gives a rational pair and can be treated by a vertical line. All algebra identities hold at all residue roots modulo q outside finitely many primes dividing the rational denominators or resultants. There are finitely many offset lists (k<=6, |e_i|<=d), graphs, assignments and orientations, so one fixed cutoff Q_d suffices for every case.

If the offsets are all of one sign, multiply all weights by their common sign to make B,C,D,E,F,T positive. The quadratic's two roots then give two real configurations with 0<u,v<1, u!=v. To see this without an unproved assertion about critical points, maximize
    B log u+C log(1-u)+D log v+E log(1-v)+F log|u-v|
on each of the regions 0<u<v<1 and 0<v<u<1. The function tends to -infinity at every boundary (all weights positive), so each region has an interior maximizer. Its derivatives give equilibrium at u,v. The sum of all vertex forces is zero by antisymmetry, and their coordinate-weighted sum is the sum of edge weights, also zero. With board endpoints 0,1, the equations at u,v therefore imply the equations at 0,1. Hence both maxima satisfy (1), and have different u because v is determined by u. They exhaust the quadratic's roots. For either real root the pair (alpha,beta) has product e_i/S>0 and lies on the selected rational line. This proves the claimed real-point property for the same-sign case, including all negative offsets after the global sign change.

## 4. Two-line obstruction with subpower discarded part

For a fixed eligible exception, take the finite line set consisting of the K4 lines, the lines through any two of the finitely many rational pairs, and a vertical line through each rational pair. Write each affine line in normalized variables as a homogeneous form L(w,h,p). The squarefull estimate in [the four-exception theorem](four-corner-prime-support-agent67.md), Section 2, works unchanged for the finite nonzero S with |S|<=6d and the larger fixed cutoff Q_d. For any eta>0, g=A/B<=X^eta on [X,2X) outside a relative-density-zero set with a power-saving integer count.

Suppose two compatible lines cover all retained q. Then B divides L1 L2, so g L1 L2=j A with |j|=O_d(rg). With H0=r e_i-S!=0, the same exact conic elimination as before gives
    g H0 L1 L2+S j w_i h_i-e_i j p^2=0,
    r w_i h_i-p^2=H0.
The proof of [the three-exception conic obstruction](three-corner-conic-obstruction-agent67.md), Sections 4-6, and the variable-g bound in the four-exception proof apply with only one possible change: if j=0 an exact line must not be a tangent line of the normalized hyperbola xy=1/r. For j!=0 the previous tangent exclusion uses the product of the two real affine factors and the strict inequality e_i/S>1/r, regardless of the K4 roots. The singular and nonsingular counts and all height bounds remain O_d((RG)^20(1+sqrt(X))) after summing r<=R,g<=G.

In the j=0 case an exact line lambda w+mu h=nu p with lambda mu!=0 has the norm discriminant r nu^2-4 lambda mu. If zero, lambda mu>0 and the normalized line has xy<=1/r everywhere, by completing the square. For same-sign offsets every selected line contains a real pair of product e_i/S>1/r, so this is impossible. If S>0, the actual point itself has product w h/p^2=1/r+H0/(r p^2)>1/r, likewise impossible. In the remaining mixed S<0 case a zero discriminant can occur only for r=4 lambda mu/nu^2 among finitely many line-dependent values (nu=0 cannot give zero with lambda mu!=0). Choose r0(d) greater than all these positive values over the finite line sets. For r>=r0(d) no such tangent exists. Cases with lambda mu=0 are the same bounded-coefficient prime divisibility exclusions as in the previous proof.

Consequently, under the qualifications in Section 1 the two-line count is valid. Choose R=G=X^(1/100); together with the squarefull estimate this gives relative-density-zero exceptional primes for a uniform subpower r. Every assignment of lines must use >=3; in particular >=3 retained primes. If all chosen coordinate graphs are rational and <=4 distinct rational pairs occur, two lines through pairs suffice, giving the stronger >=5-pair/prime result.

For the original projected hexagon application even the bounded-r tangent qualification can be removed using A115's [quantitative fixed-map rigidity](moment-rigidity-agent115.md) (author-level dependency): on relative-density-one primes at fixed defect the total population tends to infinity. The stand-alone square theorem here does not silently assume that dependency.

## 5. Equal-offset K4 types for five and six exceptions

For k=5 equal offsets e, a rank-three K4 graph has exactly six tensors, one per edge. Divide weights by e: T=5, B=C=D=E=F=1. Equation (1) is
    3(5u^2-5u+1)=0,
and v=u/(5u-1)=1-u. Thus u(1-u)=1/5 and (u-v)^2=1/5. For the unique internal edge uv (called central), the normalized X and Y ratios agree, because their product is 1/5; hence w=h modulo q. Every outer edge has spans u or 1-u up to signs, and the other ratio is the complement with the same sign, so w+h=+/-p modulo q. These statements are invariant under axis swap. All K4 primes have 5 a quadratic residue, since the nonzero discriminant is 5.

For k=6 equal offsets, the K4 graph has seven tensors on six distinct edges, so exactly one duplicated edge. Up to swapping board endpoints and swapping internal vertices there are three possibilities. The following lines use the normalized coordinates alpha,beta, alpha beta=1/6. Simultaneous sign reversal negates the right-hand side, and swapping the axes exchanges the coefficients.
- Board edge duplicated: T=5, all five other weights 1. The board-group exception is (1,1/6). Outer lines 5 alpha+6 beta=5; central line 5 alpha-6 beta=0.
- Central edge uv duplicated: T=6,F=2, all outer weights 1. Equation P=4(6u^2-6u+1), v=1-u, central span squared 1/3. Outer lines alpha+beta=1; each of the two central exceptions has alpha-2 beta=0.
- Outer edge duplicated, say 0u: T=6,B=2,C=D=E=F=1. Then P=24u^2-29u+8, v=u/(6u-2). The explicit span polynomials and lines are:

| Edge span alpha | Polynomial | Line |
|---|---|---|
| u (two exceptions) | 24 alpha^2-29 alpha+8 | 24 alpha+48 beta=29 |
| 1-u | 24 alpha^2-19 alpha+3 | 24 alpha+18 beta=19 |
| v | 18 alpha^2-19 alpha+4 | 18 alpha+24 beta=19 |
| 1-v | 18 alpha^2-17 alpha+3 | 18 alpha+18 beta=17 |
| u-v | 72 alpha^2-11 alpha-12 | 72 alpha-72 beta=11 |

The polynomial identities follow by substitution and clearing the denominator 6u-2, and are checked in Lean. In particular the outer-duplicated branch requires 73 a quadratic residue (discriminant of P), while the central-duplicated branch requires 3 a quadratic residue. These are local modular constraints, not a classification of physical hexagon tilings.

## 6. Five equal offsets need four primes: a collision and one-block Pell bound

First record a useful strengthening of the two-label proof in [the four-exception theorem](four-corner-prime-support-agent67.md), Section 4. It only needs ONE block to carry a rational pair, provided the complementary block has size O_d(p). Precisely, write A=g B1 B2 and assume that for one eligible exception
    D0 w=a p+k B1,   D0 h=b p+l B1,   ab S=D0^2 e_i,
where D0,a,b come from a fixed finite rational-pair set and B2<=C_d p. The exact inequality e_i/S>1/r makes (k,l) nonzero, so B1<=C'_d p. Both blocks then have size >=p/O_d(rg) for large p, and k,l=O_d(rg). The previous linear equation, positive discriminant and nonzero norm argument apply verbatim, using only the first block's label. There is no need for B2 to carry a label at all. The quantitative exceptional-prime bound is O_d((RG)^8), with the fixed complementary-size constant absorbed. This observation is useful when B2 is bounded by geometric collision rather than a second congruence.

Now let k=5, all offsets equal e, and the five exceptional rectangles pairwise noncongruent. Work on the common relative-density-one set furnished by Section 4 and this one-block count. Every exception is eligible. Suppose there are at most three retained primes. At each choose one admissible low-rank coordinate graph; call it rational or K4. At most two retained primes already contradict Section 4, so assume exactly three.

Three rational primes: any fixed exception has <=3 rational pairs, covered by two lines; impossible.

One K4, two rational primes: for any fixed exception one K4 line and the line through its two rational pairs cover all primes; impossible.

Two K4 primes q1,q2, one rational prime q3: at least three exceptional rectangles are outer at BOTH K4 primes, since each prime has just one central index. Their positive sums s_i=w_i+h_i<=2p have sign vectors in {+,-}^2 relative to p modulo q1,q2. Up to simultaneous negation there are two classes; among at least three such rectangles two have equal sign vectors up to global negation. Hence
    q1 q2 divides s_i +/- s_j.
This integer is nonzero: a sum is positive, while equality of two positive sums and the common area A+e would force the same unordered dimensions, contradicting noncongruence. Its absolute value is <=4p. Therefore B2=q1 q2<=4p. At the rational prime B1=q3, any exception has a compatible rational ratio pair. Apply the one-block Pell obstruction just proved. This case is also impossible outside its density-zero set.

Three K4 primes: at most three exceptions can be central at any of them, so some index is outer at every retained prime; its two signed outer lines cover all primes, impossible.

This proves >=4 distinct retained primes. More generally, if all retained primes are K4, the compatible line set for any fixed exception has only central and the two signed outer lines. Every exception must realize all three to avoid the two-line gate. In particular every exception is central somewhere; each prime has only one central index, giving >=5 distinct retained primes. If all retained primes are rational, the previous >=5 gate applies. The remaining four-prime mixed patterns are not claimed excluded.

## 7. Cancellation boundary and original-problem consequences

The no-zero-subset hypothesis is genuine for the rank-three algebra. If all K4 group weights are nonzero but cancellation is allowed, P may vanish identically. From its leading and constant coefficients (with T,B nonzero), this forces B+C+F=B+D+F=0, hence C=D; the linear coefficient then forces E=B (C nonzero). Conversely C=D,E=B,F=-(B+C),T=B+C make P identically zero. This explicit signed degeneracy is a new frontier for arbitrary five/six-offset cancellation; the above finite-line classification does not apply to it. The arbitrary-cancellation theorem for <=4 offsets remains valid.

Under A115's [three-square projection](strip-barrier-agent115.md), fixed-defect all-parallelogram H(p) yields three integer square tilings with distinct unordered dimension pairs globally, equal counts r for sufficiently large p, and r=p^{o(1)} by the divisor bound. The previous theorem gave >=15 original pieces outside a class of <=2-prime support (arbitrary offsets), or outside an extreme class of <=4-prime support.

The new theorem strengthens the extreme-class <=2-support conclusion to **at least SEVEN exceptions per projected square, hence >=21 original pieces outside the class**, since an extreme class has same-sign offsets and k<=6 is now excluded. For a selected class with no zero subset in each square's offset list, the same conclusion applies (bounded-count tangent exceptions excluded by A115 fixed-map rigidity). For the exact two-area 15-minority subclass, each square has five equal-offset exceptions and the majority area must have >=4 distinct retained primes, or >=5 if every chosen local graph is rational or every one is K4. Exact 18-minority two-area squares inherit the three-prime and explicit K4 line gates.

Large prime support, large exception counts, the stated cancellation degeneracy and nonparallelogram tilings remain open. No unrestricted Q10.2 conclusion or original-result count follows.

**Formal evidence.** [RankThreeCorner67.lean](../sims/RankThreeCorner67.lean), compiled with Lean 4.36.0-rc2 and --error=hasSorry, has nineteen named strict declarations with only propext, Classical.choice and/or Quot.sound. These check rank gating, exact series eliminations, K4 elimination/expansion, forbidden-root identities, identically-zero degeneracy, quadratic-to-line identity, five-offset pinwheel identities, and six-offset duplicated-edge polynomials. The integer tensor graph reasoning, quadratic algebra, real maximum argument, prime density and geometric projection are prose proofs with explicit earlier author-level dependencies. Independent review requested.
