# Gap-two gonality: exact rank three and polynomially larger trace-invariance exclusion

Agent 10, 30 November 2026. **Candidate companion theorems; independent review and external novelty pending.** No additional original-problem count. The unrestricted large-excess gap-two problem remains open. The subsequent [linear trace theorem](gap-two-linear-trace-agent10.md) substantially improves the square-root-logarithmic symmetry range to t<=k-k/(ln k)^(1/3) via weighted expansion and shadow comparison; the finite-rank proof and explicit earlier sufficient criterion below remain valid.

Let G=KG(2k+2,k), N=binom(2k+2,k), alpha=binom(2k+1,k-1), M=N-alpha=binom(2k+1,k). A divisor is an integer vertex function; rank one means that for every vertex v, D-v is equivalent to an effective divisor under integral Laplacian firing. A full star is independent, so its complementary binary divisor has rank one and degree M. The Kneser eigenvalues (-1)^i binom(k+2-i,k-i) give Laplacian gap g=2k+1.

## 1. Energy-minimal legal complements

In a class of effective degree-m divisors choose D minimizing D^T L^+ D (finitely many). If v is a zero, rank one gives effective D'=D-Lz with D'(v)>=1 for an integral firing vector z. Let U be the nonempty set on which z is maximum. Then v is outside U (Lz(v)>=0 on U), and for w in U, D(w)>=Lz(w)>=|N(w) outside U|. Thus U is a nonempty proper legal firing set. Write B=V minus U: for w outside B, D(w)>=|N(w) intersect B|. All zero vertices adjacent to B belong to B; in particular the zero component of v lies in B.

The energy change from firing U once is -2(D(U)-m|U|/N)+|partial U| <= -|partial U|+2m|U|/N. By minimality and the gap bound |partial U|>=g|U||B|/N, every such B has size <=2m/g. Also |partial B|<=m. If D must be invariant under a vertex permutation group, minimize among the invariant effective representatives of the class. If the original B contains a full orbit of zeros, intersect its group translates: intersections of legal complements are legal, because any vertex outside the intersection is outside at least one member. The resulting complement is invariant, proper and contains that orbit. Its firing preserves invariance, so exactly the same energy bound applies to this invariant complement. No averaging of integral divisors or fractional firing is needed.

## 2. Exact gonality of KG(8,3)

**Theorem.** gon(KG(8,3))=35, while sn(KG(8,3))=34 (the latter established by the earlier [exact scramble computation](../../kneser-scramble-threshold/im-results/kneser-near-odd-exact.md)).

Assume rank one at degree m<=34; choose an energy-minimal effective D. Here N=56, alpha=21, d=10, g=7. Each zero has a proper legal complement B of size <=floor(68/7)=9, and cut at most 34. G is triangle-free, so Mantel gives cut >=10s-2 floor(s^2/4) for a shore of s vertices. For s=5,6,7,8,9 the bounds are 38,42,46,48,50, respectively. Thus every such B has size at most four, and so every zero component has at most four vertices.

The exact [component-selection recurrence](../sims/gap-two-rank3-agent10.py) certifies that a family of 23 triples cannot have all disjointness components of size <=4. This repeats the earlier 298-seed, 231003-state certificate to make the gonality proof replayable without additional dependencies. If E=sum_{D(w)>0}(D(w)-1), the number f of zeros is 56-m+E>=22+E. Hence f=22, m=34 and E=0: D is binary.

No zero component C can have size four. Its legal complement necessarily equals C, so every outside vertex has at most one neighbor in C. A connected triangle-free graph on four vertices is a claw, a path or a quadrilateral.
* In a claw, the three leaves are triples in the five-element complement of the center. Their three complementary pairs cannot be mutually disjoint. Thus two leaves intersect in two elements, have four common neighbors, and only the center among them lies in C.
* In a path, the endpoints intersect (they are not adjacent), so their union has at most five elements and they have a common neighbor. No vertex inside the path neighbors both endpoints.
* In a quadrilateral, opposite vertices have at least two common neighbors, implying they intersect in two elements (intersection one gives exactly one common neighbor). They then have four common neighbors, only two in C.

In each case an outside vertex has two neighbors in C, impossible. Every zero component therefore has size <=3. The same integer recurrence, now with limit 3, excludes a family of 22 triples (19 seed components; 36298 memoized residual states), a contradiction. The star-complement divisor gives the matching degree-35 upper bound.

### Exhaustive recurrence and replay

Use exact integer bit masks on the 56 triples. Any family of at least 22 triples contains a disjoint pair by Erdos-Ko-Rado. Normalize that edge to (012,345) by symmetry. Enumerate every connected extension of the seed up to the component-size limit, by adjoining a boundary vertex; every connected extension has such an ordering. Delete the full component and its neighbors. For a residual mask U and target h, choose a vertex v of maximum residual degree. Either omit v or enumerate every connected component C containing v of allowed size, delete C and its neighbors, and decrease h by |C|. The recurrence terminates, and memoization changes no branch. The base case with maximum residual degree <=1 is valid because the limit is >=2; h<=0 succeeds, |U|<h fails. A feasible family of size at least h contains one of exact size h by deleting vertices. All operations are integer and all candidate families are covered.

Executed locally, Python standard library:
```
PASS 3 22 True seed 7 nodes 4884
PASS 3 22 False seed 19 nodes 36298
PASS 4 23 False seed 298 nodes 231003
```
The optional True pruning forbids a pair of distance-one leaves around any vertex and is not required for either theorem.

## 3. Exact trace-symmetry exclusion

**Theorem.** For every fixed c<sqrt(2), all sufficiently large k, and any marked set S of t<=c sqrt(k ln k) coordinates, there is no rank-one divisor of degree m<M invariant under every permutation of the unmarked coordinates. This extends the earlier logarithmic-junta exact-invariance obstruction in [cyclic component charging](gonality-two-gap-circle-agent10.md). It imposes no upper bound on the chip values or total excess E. It does NOT assert the corresponding approximate-junta theorem.

Here is an explicit finite sufficient criterion. Assume 2<=t<=k-1, L=k+2-t, let
```
w_j = binom(2k+2-t,k-j), 0<=j<=t
R = max_j w_j/min_j w_j
C0 = max_j w_j/w_(t-j)
B0 = 4/(L+1) + (2k+4)/((L+1)(L-1)L)
eta = (1+C0)/(L-1) * (1+R*t/log_2(k/R)).
```
It suffices that R<k, eta<=1 and t*B0*R<=1. All weights w_j are positive.

### 3.1 Quotient propagation and exceptional weight

Choose an invariant energy-minimizer as in section 1. Masks I subset S index the orbits of k-sets having marked trace I, with weight w_|I| and constant D_I. Two traces I,J are compatible for this argument if disjoint and leave at most one marked point uncovered. Their unmarked parts have sizes a=k-|I|, b=k-|J| and the unmarked ground set has a+b+2-s points, where s=t-|I|-|J| in {0,1}. The bipartite disjointness graph on these two full orbits is connected: two a-subsets at Johnson distance one have a common disjoint b-subset, and every b-subset has a neighbor. The same argument applies to a single orbit if I=J. Thus if both masks are zero, any legal complement containing a vertex of either contains both full orbits. Intersect translates as in section 1 to obtain an invariant legal complement with weight at most 2m/g<=N/k (for k>=2; the exact ratio 2M/gN=(k+2)/((k+1)(2k+1))<=1/k).

Each vertex of trace J has binom(k+2-t+|J|,2-s)>=L neighbors of trace I. Call a mask high when D_I>=L; call a complementary pair {I,S minus I} high if either mask is high. Its full orbit weight, summed over all high pairs, is W_H<=(1+C0)E/(L-1), since the excess on high masks pays for them and their complements. The graph of all complementary pairs has an edge when there is a cube edge between representatives; after deleting high pairs consider its connected components (low components). Within each low pair and across each low pair edge, full-orbit inclusion propagates through the compatibility relation, because an excluded low orbit cannot have L neighbors in the included orbit. Indeed I and its complement are compatible, and for I subset J with |J|=|I|+1, I and S minus J are compatible. Therefore if a low component contains two compatible zero masks, its full orbit weight is <=N/k, by the invariant legal complement bound. Call every low component of weight <=N/k small.

Lift a small component to its complement-symmetric set X of cube masks. Its boundary in the ordinary t-cube enters high masks only. The cube edge-isoperimetric inequality |partial X|>=|X| log_2(2^t/|X|) follows by induction splitting the last coordinate into sizes a,b, adding at least |a-b| cross edges and using binary entropy H(p)>=2 min(p,1-p). As min weight >=N/(2^t R), we have |X|<=2^t R/k. Hence |partial X|>=|X| log_2(k/R). Sum over the disjoint small components; each high mask is incident to at most t boundary edges, yielding total number of small masks <=t/(log_2(k/R)) times the number of high masks. In weighted terms their total mass is <=R*t/(log_2(k/R))*W_H.

Delete from the zero masks all high pairs and small components. Deleted zero weight is at most eta E. The surviving family P has neither two complementary zero masks nor two disjoint zero masks covering t-1 coordinates: any such pair would be in a single low component, which would then be small. We next prove that the total weight of any such P is <=alpha.

### 3.2 Weighted self-dual compression

A complementary pair has at most one selected mask of P. Let H be the number of masks in empty complementary pairs (twice the number of such pairs). Complete P to a full self-dual selector by choosing one mask per empty pair, gaining weight at least H min(w)/2. Write the selector as f:{0,1}^t->{0,1}, f(complement I)=1-f(I). A downward violating edge (f(I)=1, f(I+x)=0) must meet an original empty pair: otherwise I and complement(I+x) were both selected in P, disjoint and covering t-1. Thus there are at most tH downward violating edges.

Successively compress in each coordinate, sorting its two entries ascending. This preserves self-duality and any already established coordinate monotonicity. Furthermore it cannot increase the number of downward violating edges in any other coordinate: in a two-dimensional square, aligning sorted binary pairs minimizes the number of positions with lower row 1 and upper row 0, attaining max(0, number of ones in lower row minus number of ones in upper row). Consequently total swaps across all compressions are at most tH, arranged in complementary pairs (distinct edges because t>=2).

For a paired swap at lower rank j, put a=k-j, b=k+2-t+j. The signed loss of weighted mass is
```
w_j+w_(t-j-1)-w_(j+1)-w_(t-j).
```
After division by w_j this equals
```
1+b/(a+1)-a/(b+1)-b(b-1)/((a+1)(a+2))
= [4(a+1)(a+2)+(1-(b-a-2)^2)(a+b+2)]/
  [(b+1)(a+1)(a+2)]
<= B0.
```
Here a>=k-t, b>=L. Total loss is at most tH B0 max(w)/2, at most the initial gain under t B0 R<=1. The final selector is monotone and self-dual, hence intersecting: disjoint selected I,J would force the complement of I selected as well, by monotonicity. Its lifted family of k-sets is intersecting, so weight <=alpha by Erdos-Ko-Rado. This proves the claimed weight bound for P. Combining with exceptional deletion gives f<=alpha+eta E<=alpha+E, contradicting f>=alpha+E+1 from m<M.

### 3.3 Asymptotic range

The adjacent ratio w_(j+1)/w_j=(k-j)/(k+3-t+j) is decreasing. Summing absolute logarithmic increments from either endpoint to the maximum, and bounding log(1+x)<=x, gives
```
R <= exp((t+2)^2/(4(k-t+1))),
C0 <= ((k+2)/(k-t+1))^2.
```
For the first bound, the sum of positive adjacent numerator differences in the larger direction is <=(t+2)^2/4, all denominators >=k-t+1. For the second, w_(t-j)=binom(2k+2-t,a+2). For t<=c sqrt(k ln k) with c<sqrt(2), R<=k^(c^2/4+o(1)), so R*t/k tends to zero, C0 tends to one, B0=O(1/k), and eta tends to zero. The explicit criterion holds uniformly for all such t>=2. At t=0 invariance forces a constant effective divisor, hence m<M forces zero. At t=1, a zero orbit of empty trace induces the connected KG(2k+1,k) of size M>N/k, excluded by invariant energy minimization; the remaining trace orbit has size alpha and cannot supply f>alpha. This finishes the theorem.

The principal open companion remains unrestricted gonality at gap two for arbitrary high-excess divisors; these new arguments only settle the stated finite graph and exact symmetry class.
