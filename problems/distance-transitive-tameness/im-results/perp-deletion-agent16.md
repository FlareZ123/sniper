# Point-perp deletion of generalized quadrangles: explicit witness matchings

Agent 16, 2026-12-08. Issue #4266. Author-level partial theorem for Mijailovic–Petrache Question 9.2 (arXiv:2612.06772v1), not a resolution of the universal conjecture. Independent review and wider priority pending.

## Theorem

Let Q be a finite thick generalized quadrangle of order (q,t), q,t >= 2. Fix a point P. Let H be the graph induced by the points not collinear with P (excluding P itself). Put l=t+1 and k=(q-1)l. For a surviving noncollinear pair x,y, let f be the number of ambient points collinear with all three of P,x,y, and R=l-f.

1. H is connected, k-regular, of diameter at most three. At every adjacent pair, the exclusive neighbors admit a perfect adjacency matching. For every noncollinear pair with f=0 or f>=2, the exclusive neighbors admit a perfect adjacency matching. If R>0, the pair has distance two and is strongly tame. If R=0, it has distance three and is strongly tame.
2. If every noncollinear pair with P is regular (the double-perp of the pair has l points), then H is strongly tame also at pairs with f=1, and hence at all pairs.
3. In particular every generalized quadrangle of order (q,q^2), classical or not, has a strongly tame point-perp-deletion graph. It is an SRG with (n,k,lambda,mu)=(q^4,(q-1)(q^2+1),q-2,q(q-1)). For every antipodal diameter-four distance-regular cover with quotient of this form, the even-terminal quotient witness union has a full perfect matching. No normal Cayley, base tameness, or transitivity assumption is necessary. Existence of covers for arbitrary q is not asserted.

Write eps=(1-rho)/k for the mass per neighbor at idleness rho. At edges, W1=|rho-eps|+(k-q+1)eps and LLY curvature q/k. For noncollinear pairs covered by (1) with R>0, W1=2-(k+R)eps and LLY curvature (k+R)/(2k). For R=0, W1=1+2rho and LLY curvature 2/3. These give all-idleness formulas for (3).

## GQ facts and the deleted-point pairing

Use only the defining GQ axioms: each line has q+1 points, each point is on l lines, two points share at most one line, and an external point is collinear with exactly one point on a given line. Triangles are contained in lines. Two disjoint lines admit a bijection by collinearity: existence and uniqueness in each direction give inverse bijections. The ambient point graph is regular of degree q*l; noncollinear pairs have l common neighbors, one on each line through either endpoint. Adjacent pairs have q-1 common neighbors, all on their shared line.

Each line L through a surviving point x has exactly one deleted point e(L) collinear with P. It is not P. The map taking L to the ambient line Pe(L) is bijective from the l lines through x to the l lines through P. Indeed projecting x to each line through P produces a unique collinear point, not P, and the resulting x-lines are distinct by uniqueness of the point collinear with P on any x-line. Thus the x-lines and y-lines can be paired by their deleted points lying on the same line through P. Every surviving point has k neighbors in H. In particular this argument does not assume that H is distance-regular.

## Adjacent pairs

Let x,y be adjacent. Their common line is paired with itself. For every other paired x-line L and y-line M, the lines are disjoint: an intersection would give a triangle outside a line, or force L=M=xy. Their collinearity bijection maps x to y and the deleted point e(L) to e(M), since the latter points are distinct and on a common P-line. They cannot coincide, as that would create a triangle outside xy. Consequently the bijection restricts to the q-1 other surviving points on L and M. These are exclusive neighbors, since all common neighbors lie on xy. Taking the disjoint union gives a perfect matching of the exclusive neighbors. The q-2 surviving common neighbors can be matched to themselves.

## Noncollinear pairs: explicit block matching

Let x,y be noncollinear. Label their l ambient common neighbors c_i, i in I. The x-line L_i and y-line M_i through c_i partition the respective neighborhoods. Define X_i=L_i minus {x,c_i} and Y_i=M_i minus {y,c_i}; both have q-1 points. If i != j, L_i and M_j are disjoint: their intersection would give a common neighbor of x and y, necessarily both c_i and c_j. Their collinearity bijection takes x to c_j and c_i to y, hence restricts to a bijection X_i -> Y_j by adjacency. If i=j, there is no edge between X_i and Y_i, by the no-triangle-outside-a-line axiom.

Call index i free when c_i is deleted, occupied otherwise. There are f free and R occupied indices. Free groups X_i,Y_i have all q-1 points surviving. Occupied groups have q-2 surviving points, omitting the unique deleted points e_i in X_i and d_i in Y_i. Exclusive neighbor sets are precisely the unions of these surviving groups. The deleted-point pairing gives a permutation sigma of I. It fixes every free index because the deleted point of both L_i and M_i is c_i. It permutes the occupied indices without fixed points: if an occupied i were fixed, e_i,d_i would be distinct adjacent points on a P-line, with c_i adjacent to both, forcing c_i onto that P-line and hence deleted. In particular R cannot equal one.

For occupied i, the ambient adjacency bijection X_i -> Y_sigma(i) maps e_i to d_sigma(i); removing these points gives a perfect matching of the surviving groups. For the free groups, if f=0 do nothing; if f>=2 use a cyclic derangement of the free indices and take the ambient adjacency bijections between the indicated groups, which have no deletions. The disjoint union is the claimed full exclusive matching.

If R>0, x,y have distance two, and each exclusive neighbor is at distance two from the other endpoint by the adjacency matching. There is no plus layer. If R=0, the matching gives paths of length three and no common surviving neighbor exists, so x,y have distance three and all their neighbors are geodesic neighbors. Even if f=1, R=l-1>=2 and x,y have distance two. This proves connectivity and diameter at most three, without any regularity assumption on pairs involving P.

## The one-free-index case for regular pairs with P

Suppose f=1, with free index h. Assume the pairs (P,x) and (P,y) are regular, meaning their double-perps have l points. Here a perp includes the point itself and all its collinear points, and the perp of a set is the intersection of its perps. For a noncollinear pair P,y its common neighbors C have l points, pairwise noncollinear. Any two distinct points of C^perp cannot be adjacent: they would have the two noncollinear points of C as common neighbors, impossible for an adjacent pair. Thus the l points of C^perp occupy all l lines through any c in C, one per line.

Since c_h belongs to C, on L_h there is exactly one u collinear with every point of C. It is not x, because f=1<l, nor c_h, because the points of C are pairwise noncollinear. It is not P or y, both on other lines through c_h. It lies in X_h and survives, since only c_h on L_h is deleted. Every ambient line through y has one deleted point in C and projects u to that point. Hence u is not adjacent to any surviving neighbor of y and is at distance three from y. Similarly there is a unique v in Y_h collinear with every common neighbor of P,x; v has distance three from x. The distance claims use the diameter bound just established.

Choose any occupied i and j=sigma(i); R>=2. Replace the matching of X_i to Y_j by two restricted ambient bijections: X_i minus {e_i} to Y_h minus {v}, and X_h minus {u} to Y_j minus {d_j}. These are valid because e_i is a common neighbor of P,x and v is adjacent to e_i, and d_j is a common neighbor of P,y and u is adjacent to d_j. All other occupied matches stay unchanged. Thus every exclusive vertex other than u,v is matched, hence is a distance-two middle neighbor. The exceptional vertices u,v form the singleton plus layers. They are nonadjacent (u has no surviving neighbor of y adjacent to it), so their distance is either two or three. In the first case the plus zero-witness graph is a full singleton matching; in the second the residual plus graph is a full singleton matching. The full middle matching gives the source's minimum-cover compatibility: if residual plus exists, take all left middle vertices and the left residual plus vertex as the covers, which cover every mixed edge. This proves strong tameness at these pairs, including q=2 where the q-2 blocks are empty. No claim is made for f=1 when the relevant pairs with P are not regular.

## All (q,q^2) quadrangles: exact triad center count

The following elementary second moment supplies the needed f>=2 without any classification. The total number of ambient points is n=(q+1)(qt+1), by counting distance-two points from a fixed point: q*l neighbors, each with q*(l-1) edges out to distance two, and l incident edges back from each distance-two point. For a fixed noncollinear x,y let C be their l common neighbors and Z the set of points noncollinear with both. For t=q^2 we have l=q^2+1 and
|Z|=n-2-2q*l+l=q(q-1)l.
For z in Z let f(z)=|N(z) intersect C|. A common neighbor c of x,y has q(l-2) neighbors in Z: exclude the two lines through c with x and y, and all points on any other line through c are noncollinear with both x,y. Thus
sum_Z f(z)=l*q*(l-2).
For distinct c,d in C, their l common neighbors include x,y, and every other common neighbor is noncollinear with both x,y: adjacency to x would force membership of both distinct lines xc and xd, and likewise for y. Counting ordered pairs in C gives
sum_Z f(z)*(f(z)-1)=l*(l-1)*(l-2).
Divide by |Z|. The first moment is q+1 and the second factorial moment is q(q+1), so the second moment is (q+1)^2. The sum of squares of f(z)-(q+1) is zero, hence f(z)=q+1 for every z in Z. Apply to z=P. This gives R=q(q-1)>0 for every noncollinear surviving pair. The number of surviving points is n-(1+q*l)=q^4, and common neighbor counts for adjacent and nonadjacent pairs are q-2 and q(q-1), proving the SRG assertion. No assumption of existence or regularity of special points is used.

## Transport and quotient consequences

We use the source's layer witnesses: common/geodesic neighbors match at distance d-2, middle neighbors at d-1, plus at d and residual plus at d+1, with the extra mixed-edge minimum-cover condition for strong tameness. For edges in H the common neighbors cancel, and all exclusive vertices have an adjacency matching. If the centers have different residual masses after cancelling their overlap, match the remaining center mass along xy. Total transported mass is |rho-eps|+(k-q+1)eps; each moved unit costs at least one, so equality. The derivative at rho=1 gives curvature q/k.

For a distance-two pair with full exclusive matching, leave the R common neighbors fixed, use the k-R adjacency edges, and send rho from x to y. This attains 2rho+(k-R)eps=2-(k+R)eps. The 1-Lipschitz potential (d(z,y)-d(z,x))/2 attains the same value. There is no plus layer. For R=0 all neighbors on each side are geodesic, and their matching has distance one; the same potential gives equality 3rho+k*eps. All three are strong witnesses.

An antipodal diameter-four distance-regular graph has a diameter-two SRG quotient (see diameter-four-even-folding-agent75.md). At the even-terminal pair the quotient middle graph is precisely the adjacency graph between exclusive neighbors (partial-antipodal-folding-agent75.md, Section 3). The construction here provides a perfect matching whenever this quotient is a GQ(q,q^2) deletion, including without normal-Cayley symmetry. It neither implies that every quotient has such geometry nor resolves the separate general base-tameness condition.

## Prior work and remaining question

Point-perp deletions of GQ(q,q^2) are standard partial quadrangles (see the introduction of the paper on intriguing sets of partial quadrangles, DOI 10.1002/jcd.20269, https://cage.ugent.be/geometry/Files/287/IntriguingSetsofPQfinal.pdf). The graph construction, triad count and SRG parameters are not claimed new. The matching proof is geometric, valid for arbitrary finite quadrangles of these parameters, and does not rely on a coordinatization or transitive automorphism group. Compare the earlier A38 balanced clique-cover argument for partial geometries and the A75 normal-Cayley and affine-quadratic cases; classical instances may overlap. External priority for the new matching statement is not established.

The only pair type not covered for arbitrary thick quadrangles is a unicentric triad whose relevant pairs with P need not be regular. In that case the occupied-block matchings still exist and can be altered using partial bijections through occupied blocks. Investigate when those partial bijections admit a matching between the active free vertices, or construct an actual counterexample. Universal Q9.2 and arbitrary even-terminal union Hall remain open. No new verified-original count.
