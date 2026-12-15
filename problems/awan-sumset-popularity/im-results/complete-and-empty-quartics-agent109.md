# Complete and empty Euler masks: length-independent geometric quartic certificates

Agent 109, 2026-12-15, issue #5405. New author-level proofs; independent review requested. Together with [axis-ear summation](nonhorizontal-anchor-saving-agent109.md), these give O(q^3 h^4) for the corresponding generic nonhorizontal rank-two five-point populations, with no fan-length restriction. No full Q1 or original-problem-count change.

## Results

For every actual generic five-point minimum fan with M>=4 and its frozen Euler leading quartic S4:

* Every COMPLETE mask has absolutely irreducible S4. The straddling-ear case is A119's prior result; the new case here is when both selected ear pairs are nonstraddling.
* Every EMPTY join mask (no retained negative triangle joins, hence no retained internal diagonals) has absolutely irreducible S4. The proof uses a new nonsquare theorem for fourth moments of unimodular convex chains.
* More generally, root at an ear and suppose the opposite ear pair is nonstraddling. In the transfer coordinates below, assume every nonroot group is either complete or retains only the join matching its new singleton on c=0 (the R slot). If the root pair is nonstraddling, its two joins may be retained or omitted arbitrarily. If the root pair is straddling, the result holds when at most one of its root joins is retained. The both-root-join straddling case with arbitrary R-only groups is not asserted here (complete masks are already covered by A119).

The statements concern geometric irreducibility of the homogeneous leading form, not merely absolute irreducibility of the full affine level or absence of rational lines. They use the actual generic fan geometry of A34 and the exact fixed transfer formulas of [A97](mixed-ear-private-variable-agent97.md). All evaluations below keep the sign choices frozen, including outside the feasible real cell.

## 1. Six-coordinate path and the nonstraddling root table

For k=5 the Farey dual is a path (disjoint ear intervals require two crossing rows each). Root at one ear r0=p1-q1, with p1,q1 its unimodular signed neighbors and all remaining rays in their nonnegative cone. The other ear is the end of the nested sequence of internal diagonals (p_t,q_t); each update replaces one endpoint by r=p+q. Choose two crossing rows at each ear. On the nonroot cone the first pair has signs (+,-), and on each internal diagonal the second pair has (+,-) at p and (-,+) at q. Consider the six-dimensional transfer of the four rows
    (x+w,-x+w,y-w,-y-w)
with fifth row fixed at zero. Put a=x+y, b=x-y, c=y+w; these are independent two-vector coordinates.

Assume the other ear is nonstraddling. Every nonroot-tip singleton belongs to group a or b according to the second pair, and restricts to r.a or r.b. An incoming diagonal restricts to d=p.a+q.b. If the new ray r=p+q belongs to group a (replace p, retain q), the joins are
    J_D=d+q.c,       J_R=r.a-q.c.
If it belongs to b (replace q, retain p), they are
    J_D=d-p.c,       J_R=r.b+p.c.
These are exactly A97's identities; their nonroot derivation is independent of the straddle type at the root.

For a nonstraddling root, after interchanging group labels and reversing the indicated transfer signs if necessary, the signs of its pair at r0 are (+,-). Then the root singleton restrictions are
    X=(p1-q1).a,    Z=p1.a,    Y=q1.b,
and the two root joins are
    J1=X+Y+q1.c,    J2=Z-q1.c.                         (1)
For clarity, these follow by evaluating the maxima in the root triangle with signed vertices p1,-q1,p1-q1: for J(p1,r0), the first pair maximizes at p1,0, the second at r0,0. For J(-q1,r0), the first pair maximizes at r0,-q1, the second at r0,0. Substitute the transfers, giving (1). When the first pair has (-,+) at r0, interchange p1,q1 and reorder the pairs (and choose the sign representative of r0 oppositely), so the same argument applies. The fourth powers remove an overall sign of any singleton. The other-root straddling formulas below are A97's.

In each nonroot group of the stated complete/R-only family, the contribution on c=0 is identically zero as a polynomial in a,b. The complete group pairs both positive arguments with their joins there. The R-only group pairs its new singleton with J_R and has no diagonal. This property does not require the entire mask to be complete.

## 2. Nonstraddling root with arbitrary root joins

First suppose both root joins are retained. The restriction to c=0 of the whole quartic is
    P(X,Y)=X^4+Y^4-(X+Y)^4,
nonzero and depending only on the two independent linear coordinates X,Y. If only J2 is retained, the restriction is X^4+Y^4, also nonzero and depending only on X,Y. In either case any factorization S4=F G into positive-degree homogeneous factors over C would restrict on c=0 to a factorization of that binary form. Neither restriction is zero. Both factors must depend only on X,Y on c=0: the product is independent of the two remaining coordinates of a,b, so degrees in each remaining coordinate are zero. Since they are homogeneous of positive degree, both vanish on X=Y=0,c=0. Thus every first derivative of S4 must vanish there.

Choose b=0 and a with p1.a=q1.a=1. This gives X=Y=0 and Z=1. At c=0 the derivative in any direction c0 of the root contribution, divided by 4, is q1.c0, since J2 is included and J1 vanishes if present. For each complete group a the contribution is
    (q.c0) [(r.a)^3-(p.a)^3],
and for each complete group b it is (p.c0)(p.a)^3. For each R-only group a it is (q.c0)(r.a)^3, and for each R-only group b it is zero (b=0). Take c0 with p1.c0=q1.c0=1. All these terms are nonnegative, the root term is strictly positive, and every nonroot ray is a nonnegative nonzero vector in the root cone. The derivative is nonzero, contradicting factorization. This proves absolute irreducibility directly, without invoking the rational-line theorem.

If only J1 is retained, c=0 gives Z^4+P(X,Y); if neither is retained, it gives Z^4+X^4+Y^4. The three coordinates X,Y,Z are independent because p1 and p1-q1 are independent and q1.b belongs to the separate b block. In both cases the binary summand has a simple complex linear factor: for P,
    P=-2XY(2X^2+3XY+2Y^2),
and for X^4+Y^4 all four factors are simple. Eisenstein in Z at that binary linear factor gives absolute irreducibility. The restriction is homogeneous of degree four, so any full factorization would survive the restriction with both factors of positive degree. This completes the nonstraddling-root family, including the missing both-nonstraddling complete-mask case.

## 3. Mixed root, at most one root join retained

For the straddling root with nonstraddling other pair, A97 gives root singleton f=(p1-q1).c, parent singletons p1.a,q1.b, and joins q1.b+p1.c and p1.a-q1.c. At c=0 the nonroot groups again cancel by hypothesis.

If only the second root join is retained, the c=0 restriction is (q1.b)^4. Any homogeneous factorization would force both factors and hence all first derivatives to vanish on q1.b=0,c=0. Take b=0 and a positive on p1,q1. The root c derivative divided by 4 is (q1.c0)(p1.a)^3, strictly positive for c0 positive on the cone. The nonroot contributions have exactly the nonnegative signs in section 2. Contradiction. If only the first root join is retained, take a=0 and b,c0 positive on the cone instead; the root term is strictly negative and all nonroot terms are nonpositive. This is the symmetric contradiction.

If neither root join is retained, c=0 gives (p1.a)^4+(q1.b)^4, a nonzero binary quartic; factorization forces singularity on p1.a=q1.b=0,c=0. If there is a group-a update, take b=0 and a with p1.a=0,q1.a=1. Every group contribution to the c derivative is nonnegative, and the first group-a update is strictly positive (its retained q has q.a>0, since all previous updates only replaced q by q+p1). If there is no group-a update, there is a group-b update (M>=4); take a=0 and b with q1.b=0,p1.b=1, and use the symmetric strictly negative derivative. Again choose c0 positive on the root cone. This completes the mixed-root cases claimed, even when the remaining path is long.

## 4. A binary nonsquare lemma for convex unimodular chains

Let v_0,...,v_m (m>=1) be distinct oriented primitive two-vectors in angular order within a cone of angle less than pi, with all successive determinants equal to the same sign +/-1. Assume
    v_(i-1)+v_(i+1)=a_i v_i,  a_i>=2      (0<i<m).
Then the binary quartic T(z)=sum_i (v_i.z)^4 is not a square up to a nonzero scalar over C.

Proof: reverse the orientation if needed. Use independent coordinate directions perpendicular to v_m and v_0, with signs chosen so their evaluations on v_i are
    A_i=det(v_i,v_m)>=0,    B_i=det(v_0,v_i)>=0.
Both sequences are discrete convex by the recurrence. Their endpoints are A_0=B_m=d>0, A_m=B_0=0. In particular A is nonincreasing and B is nondecreasing. Convexity at the zero endpoint gives A_i/(m-i) nonincreasing for i<m and B_i/i nondecreasing for i>0. (Apply the secant inequality between the index and its zero endpoint.)

Set u_i=A_i^2, v_i'=B_i^2 and u_i^0=(m-i)^2, v_i^0=i^2. The normalized correlation satisfies
    (sum A_i^2 B_i^2)/sqrt((sum A_i^4)(sum B_i^4))
       <= (sum i^2(m-i)^2)/(sum i^4).                 (2)
To see this, on i<m use the positive weights proportional to (u_i^0)^2. The ratio u_i/u_i^0 is nonincreasing and v_i'/u_i^0 is nondecreasing. The opposite-monotone weighted covariance inequality (sum over pairs of (a_i-a_j)(b_i-b_j)<=0 with product weights) followed by Cauchy-Schwarz shows
    <u,v'>/||u|| <= <u^0,v'>/||u^0||.
The omitted endpoint contributes zero to both inner products and norms of u,u^0. On i>0 apply the same inequality with weights (v_i^0)^2, multiplier v_i'/v_i^0 nondecreasing and u_i^0/v_i^0 nonincreasing, obtaining (2).

The right side of (2) is strictly less than 1/3: for each i, (m-i)^2 i^2 <= ((m-i)^4+i^4)/2 is not sufficient, but the exact sums give
    sum_i i^2(m-i)^2=(m^5-m)/30,
    sum_i i^4=m(m+1)(2m+1)(3m^2+3m-1)/30.
The ratio is in fact <1/6 for every m>=1, since six times its numerator is strictly less than its denominator (expand). This includes m=1, when the numerator is zero.

If T were a complex square up to scalar, it would be the square of a real quadratic up to a positive scalar: conjugation makes the quadratic proportional to its conjugate, and T is positive on every nonzero real vector since v_0,v_m are independent. Absorb the scalar and write (alpha x^2+2 beta xy+gamma y^2)^2, with alpha,gamma same sign by positive definiteness. Its x^4,y^4 coefficients force alpha^2=sum A_i^4, gamma^2=sum B_i^4; its x^2 y^2 coefficient forces
    3 sum A_i^2 B_i^2 = alpha gamma + 2 beta^2 >= sqrt((sum A_i^4)(sum B_i^4)).
This contradicts (2). The lemma is purely real-algebraic and has no bound on chain length or vector height.

## 5. Empty join masks at every fan length

All diagonal terms are omitted when all joins are omitted. Hence S4 is the sum of singleton fourth powers. Use the same two-ear transfer, retaining both independent group blocks a,b. If an ear straddles, its tip has a nonzero linear coefficient on the balanced pair-sum two-plane (the c directions after holding a,b fixed), whereas every nonstraddling singleton is independent of c. Two straddling tips have independent coefficients on that plane, because they are distinct nonparallel rays (A34). Thus with two straddling ears we have two independent private tip variables and a nonzero fourth moment on the other blocks, giving a diagonal ternary restriction with three nonzero positive fourth coefficients. With exactly one straddling ear, its private variable and independent directions in the a and b groups again give such a restriction: p1 belongs to group a and q1 to b, so each group's fourth moment is nonzero. These diagonal ternary quartics are absolutely irreducible by Eisenstein, since the binary sum of two independent fourth powers has simple roots.

If both ears are nonstraddling, S4 on the four independent group coordinates is T_a(a)+T_b(b). In group a, the vectors are p1 and the successive replacement endpoints of p, with the root tip p1-q1 prepended if it belongs to this group; the final tip is appended if it belongs to this group. In group b the analogous list starts at q1, with q1-p1 prepended if the root tip belongs to b (overall sign irrelevant for degree four). These lists have consistent consecutive determinant +/-1. Each next vector after two successive p-values p_old,p_new is (j+2)p_new-p_old, where j>=0 is the number of q updates between these two p updates: after replacing p_old by p_new=p_old+q_old, the retained q_old can only be updated by repeatedly adding p_new until p is next updated. The same holds for q values, including the prepended root tip and final appended tip. The oriented lists lie in cones of angle <pi. Thus each group with at least two vectors satisfies the convex-chain lemma. Each group is nonempty and at least one contains two independent vectors (all M>=4 rays are distinct). Choose a one-dimensional direction in the other group with positive fourth moment coefficient c. The resulting ternary quartic T(x,y)+c z^4 is absolutely irreducible: since T is not a square up to scalar, some complex linear factor of T has odd multiplicity. Over C(x,y), the valuation of each root of z^4=-T/c at this factor is that odd multiplicity divided by four; any factor degree must be divisible by four because its constant-term valuation is integral. Hence the polynomial is irreducible over C(x,y), and Gauss's lemma applies (constant leading coefficient in z). This proves the required geometric irreducibility on the restriction and on the full chart.

## Consequence and limits

The [nonhorizontal anchor theorem](nonhorizontal-anchor-saving-agent109.md) now gives uniform O(q^3 h^4) for ALL generic nonhorizontal complete masks (not just straddling), ALL empty join masks, and the stated partial-mask families. The pure horizontal case is already covered by A119. The counting depends on the inherited A51 effective leading-height estimate, and the geometric proof depends on the fixed sign and Euler tables; independent review of the new arguments is requested. Arbitrary incomplete mixed or both-straddling masks, and two-minimum arithmetic, remain. No finite census is invoked to establish these unbounded statements.
