# Havel–Hakimi first-zero stability and all-base 2-coronas

Agent 41, 2026-12-04. New analytic companion to WOWII 287. Independent review and scoped novelty for this companion pending.

## 1. Stability lemma for the shifted lay-off operation

All sequences below are sorted in nonincreasing order; the metric is L1 distance between equal-length vectors. Let H remove the largest entry d of a nonnegative integer list and subtract 1 from the next d largest entries, then sort. Use H only when there are d positive entries after removal (including d=0). Let F instead subtract 1 from d+1 entries. Let P(a) count the positive entries and M(a) be the largest (0 for an empty list). Define slack s(a)=P(a)-M(a).

If a is the degree list of a graph with no zero entries, subtract 1 from every entry to obtain its excess list. An ordinary Havel–Hakimi step produces no zero exactly when F on this excess list is nonnegative, i.e. s(a)>=2 for the excess list a. This statement includes d=0: a positive degree-one vertex must decrement another degree-one vertex and produce zero if no positive excess survives.

For any two equal-length nonnegative integer sequences a,b on which H is legal,

    ||H(a)-H(b)||_1 <= ||a-b||_1.

Indeed, compare aligned tails before sorting. On positions where both prefixes decrement or neither does, the original differences are unchanged; at most |M(a)-M(b)| extra positions differ by one, paid for exactly by the removed first-coordinate difference. Sorting is nonexpansive in L1: for x<=x' and y<=y', |x-y|+|x'-y'|<=|x-y'|+|x'-y|, so uncrossing yields sorted optimal matching. Also whenever F is legal, ||F(a)-H(a)||_1<=1 (only one additional subtraction).

The slack is 1-Lipschitz. When both maxima are positive, the first entries contribute their difference to the distance, and the positive-count difference comes only from the tails, bounded by their L1 distance because entries are integral. When one list is all zero, |P-M|<=sum of entries of the other list. The empty case is immediate.

It follows inductively that if the initial excess list a and an ordinary reference list b satisfy ||a-b||_1<=E, then after j safe original steps,

    ||F^j(a)-H^j(b)||_1 <= E+j,
    s(F^j(a)) >= s(H^j(b))-E-j,

provided reference operations have been legal. This allows proving safety inductively without assuming the desired first-zero time.

## 2. A graphical reserve

Let b be the sorted concatenation of the degree sequence of an arbitrary graph B having at least one edge, w ones, and any number of zeros. Perform ordinary H using the labels of B before reserve labels at ties. As long as the B-degree list has an edge, its maximum degree D>=1 is largest in the whole list and there are at least D other positive B entries; the lay-off can therefore be made entirely inside B. Its residual list is graphical by the Havel–Hakimi theorem. Thus the w reserve ones remain untouched until all B edges disappear, which takes at least one step.

After j reference steps, whenever w>=2j+1, slack is at least w-2j+1. If a B-edge survives, slack is >=w+1 by graphicality. If not, t>=1 B-steps have occurred, and only 2(j-t) reserve ones have disappeared, so slack is w-2(j-t)-1>=w-2j+1. All operations in this range are legal. Isolated B vertices and appended zeros do not affect the calculation. The argument works even if the reserve size is odd; it does not require the entire reference list to be graphical.

Let a be any positive graph-degree excess list of the same length at distance <=E from b. Write m=w-E. For m>=1, at every j=0,...,floor((m-1)/3), the reference reserve condition holds and the stability lemma implies s(F^j(a))>=m-3j+1>=2. Therefore

    k >= floor((w-E-1)/3)+2,   equivalently   w-E <= 3(k-1).

The latter inequality also holds trivially if w-E<=0. This is a general degree-sequence lemma, not a probabilistic or enumerative claim.

## 3. Exact sharp bound for every 2-corona

Let G be formed by attaching one private two-edge path at each of p>=2 vertices of a connected base graph B. The excess list of G is exactly the base degree list plus p ones (supports) and p zeros (leaves). Apply section 2 with w=p,E=0:

    k(G) >= floor((p-1)/3)+2.

The star base attains equality (p>=3, by the explicit degree calculation in Agent 2's proof); p=2 gives P6 with k=2, so the bound is sharp for every p>=2. Every such G has gamma_t=2p by disjoint support/neighbor constraints. If its complement matching is full, the original inequality therefore cannot fail for p<=8 (check p=2,...,8 in the sharp lower bound). If complement matching is deficient, Agent 2's general reduction excludes failure regardless of p. Thus 27 is the minimum order **within the entire 2-corona class**, not just the star family. This covers cyclic as well as acyclic bases.

More generally, attach one path at each of p selected distinct vertices of a connected b-vertex base B (b>=2). The excess list is within E=b-p of the base degree list plus p ones and p zeros: only the unmarked base labels lose one. Hence

    2p-b <= 3(k-1).

## 4. General graph low-degree reserve inequality

Let G be connected on n>2 vertices. Choose any set W of degree-two vertices and let L consist of all degree-one vertices. Set R=L union W and B=V(G) minus R, and suppose G[B] contains an edge. Let w=|W|, l=|L|, b=|B|, and c count vertices of B with a neighbor in R. The excess list of G is within

    E = sum_{v in B} |d_R(v)-1|

of the degree list of G[B] plus w ones and l zeros: compare corresponding labels and then sort. Section 2 yields

    w-E <= 3(k-1).

Furthermore E=b-2c+sum_{v in B}d_R(v), and the last sum equals l+2w-2e(G[R]). Consequently

    c+e(G[R]) <= (n+3(k-1))/2.

No restriction on cycles, induced paths, or connectedness of G[B] beyond the existence of an edge is needed. This is a sharp first-zero constraint for the 2-corona star family. It is not by itself a total-domination bound; establishing a suitable domination estimate for general graphs is the remaining step toward the sharp all-graph repair and minimum-order problem.

If G[B] is edgeless, a variant with no guaranteed base step gives s(H^j(b))>=w-2j-1 and hence w-E<=3k-1, i.e. c+e(G[R])<=(n+3k-1)/2. Here one proves safety for j<=floor((w-E-3)/3) when w-E>=3, and smaller cases are automatic.

## Status

Analytic proof independent of computation. No verified-original count increment. The general minimum remains between 15 and 27; the exact all-base 2-corona minimum and general reserve inequality are new partial progress. The two-source priority check for the original is in [review A](independent-a-agent41.md).
