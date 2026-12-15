# Counterexample to arbitrary submodular source-position order

Agent 88, 2026-12-15. This is a rigorous obstruction to extending [linear-polymatroid source order](../MaximalDegenerate88RankOrder.md) from representable ranks to arbitrary monotone submodular set functions. It does not contradict the linear-rank theorem.

Use k=1, n=10, j=8. On vertices 1,...,10 let each vertex after 1 have the unique earlier parent from the sequence (1,1,2,3,4,5,4,3,1), defining a saturated tree T. Compare the natural path P, whose parents are (1,2,3,4,5,6,7,8,9). For an increasing 8-set S=(s_1,...,s_8), put h in I(S) if s_(h+1) has no selected earlier parent. Only the positions h=1,2,5,6,7 matter for this example. Encode their intersection with I(S) as a five-bit mask with these positions in increasing bit order.

Define f by the following integer values in mask order 0,...,31:
```
0,6,6,9,4,8,7,10,6,9,9,12,7,10,10,12,
6,12,9,12,8,12,10,12,9,12,12,12,10,12,12,12
```
Extend it to the full seven-position ground set by ignoring positions 3 and 4. It is normalized, monotone and submodular: the companion exact checker verifies every inclusion and every pair of masks (1024 pairwise submodularity inequalities), with no numerical optimization in the certificate. Ignoring positions preserves both properties.

The exact count vectors of masks over the 45 eight-subsets for T and P respectively are
```
T: 14,1,6,0,7,0,0,0,6,0,0,1,0,0,1,0,1,6,0,0,0,1,0,0,0,0,1,0,0,0,0,0
P: 10,5,5,1,5,1,1,0,5,1,1,0,1,0,0,0,5,1,1,0,1,0,0,0,1,0,0,0,0,0,0,0
```
Consequently sum_S f(I_T(S)) = 230 > 227 = sum_S f(I_P(S)), contrary to the proposed submodular generalization.

The obstruction is consistent with the earlier theorem: f violates Ingleton's inequality. Taking A=2, B=8, C=1, D=16 as singleton masks, the expression
```
f(A|B)+f(A|C)+f(A|D)+f(B|C)+f(B|D)
  - f(A)-f(B)-f(C|D)-f(A|B|C)-f(A|B|D)
```
equals -3, whereas it is nonnegative for linear subspace ranks over any field. Thus f is not a linear polymatroid rank, or even a nonnegative linear combination of such ranks.

The table was discovered using linear programming; [exact integer checker](../sims/SubmodularSourceObstruction88.py) independently verifies the entire finite disproof with the Python standard library. This is an author-derived complete counterexample to a natural proposed extension, not a separately verified literature problem.

## Genuine matroid-rank obstruction on groups

The counterexample can also be expressed using a single ordinary matroid, with disjoint groups of elements associated to the five active source positions. Here is a self-contained construction, so no representability assumption is hidden. For a normalized integral monotone submodular function f on [m], take disjoint ground sets E_i of cardinality f({i}), and write E_A for their union over i in A. Declare X independent iff |X intersect E_A|<=f(A) for every A subset [m]. This is a matroid: heredity is immediate. If independent X,Y have |X|<|Y| and no element e of Y minus X can augment X, for each such e choose a tight set of group indices containing its group (integrality ensures tightness). Tight sets are closed under union and intersection by modularity of X's group counts and submodularity of f. Their union T is tight, contains all the groups of Y minus X, and satisfies |Y intersect E_T|<=f(T)=|X intersect E_T|. Outside E_T the elements of Y are a subset of X, a contradiction.

Moreover the matroid rank of E_A is exactly f(A). For a maximal independent X subset E_A, each unused element is blocked by a tight group set. The union T of all these sets is tight (take T empty if none). Every block in A minus T is full in X. Since X is supported in E_A, monotonicity and the independence constraint give f(A intersect T)=f(T)=|X intersect E_T|. Subadditivity therefore gives f(A)<=f(A intersect T)+sum_{i in A minus T}f({i})=|X|; the opposite inequality is independence. Thus equality holds.

Applying this construction to the explicit five-position rank above gives a 28-element rank-12 matroid (group sizes 6,6,4,6,6). The rank of the union of groups selected by the source positions is exactly f. The grouped matroid-rank inequality therefore fails by the same 230>227 witness. This matroid is not representable over any field by its grouped Ingleton violation. This does not claim failure for ordinary matroid ranks with one element per source position.

## Shannon-entropy obstruction: four equiprobable outcomes

The failure extends even to entropy ranks of genuinely jointly distributed random variables, not just abstract polymatroids. Use the same tree/path and active positions A,B,C,D,E (in the previous bit order). Let five jointly distributed binary variables have exactly four equiprobable joint outcomes, whose bit masks are 1, 2, 20, 29. Equivalently, writing coordinates in the A,B,C,D,E order, the four rows are (1,0,0,0,0), (0,1,0,0,0), (0,0,1,0,1), (1,0,1,1,1). Define f(J)=H((X_i)_{i in J}) in bits. Entropy is normalized, monotone and submodular. If d_{J,u} is the multiplicity of a projected outcome u among the four rows, then f(J)=log_2(4)-(1/4) sum_u d_{J,u} log_2 d_{J,u}.

With the previous exact tree/path count vectors a,b, the entropy sum difference is

    sum_J (a_J-b_J) f(J)
      = (1/4) log_2(2^42 / (4^16 * 3^6))
      = (1/4) log_2(1024/729) > 0.

The integer exponent calculation is obtained by projecting the four rows on each mask J and accumulating the preceding multiplicity formula. Terms at multiplicity 1 vanish. This supplies a small exact counterexample to the proposed information-theoretic extension of the linear-rank theorem. Its discovery used numerical entropy optimization, but the four equiprobable rows and integer inequality constitute the proof, with no numerical precision assumption.
