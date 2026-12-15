# Surplus-sensitive private-coordinate cores and one more sharp flip threshold (A120)

This is a new analytic strengthening of the A33 projected-deficit theorem for the finite-order companion to Problem 8.2, not a resolution of the original finite-nonsaturation infinitude question. The first disconnection order of the P3+tK1-free flip graph is exactly 2t+3 for **0<=t<=32** (previously through 31). For arbitrary t, it is between min(2t+3,t+35) and 2t+3. There is also a stronger conditional estimate when the maximum-independent-set exchange chart has only singleton blocks and independent exterior, and an unbounded counterexample to trying to finish the problem from the abstract three-neighbor column condition alone.

## 1. Abstract surplus-sensitive core lemma

Let F be a finite family of distinct subsets (columns) of a finite row set, let M=|union F|, and let sigma=|F|-M. Suppose every pair A,B of distinct columns admits an oriented witness row x in A minus B such that every C in F other than A,B containing x has at least three elements outside A union B. We permit exchanging the names A,B to obtain this orientation. This is precisely the hereditary necessary column condition supplied by the actual blocked singleton-pair witness and the three-neighbor law of A33, Section 4. It does not assert that every such family is realizable by a graph.

Peel any column containing a coordinate private to that column, repeating until none remains. Each removal loses at least one active row, so surplus never decreases. All pair conditions survive passage to any subfamily: the same orientation and witness x remain valid for the remaining third columns.

**Lemma.** If the initial surplus is at least two, a peeled core has M>=11. If the initial surplus is at least three, a peeled core has M>=12. If the initial surplus is at least two and the family contains no empty column, the latter bound also holds.

Proof. A nonempty peeled family with no private coordinate and at least two distinct columns cannot consist of exactly two columns (their distinctness would make a coordinate private). A family with surplus >=2 cannot consist of one column. More generally, a family with surplus >=1 and no empty column cannot consist of one column either. Choose a pair A,B maximizing L=|A union B|, oriented as in the hypothesis, and a third column C containing its witness x (exists since x is nonprivate). Then |A union C|>=|A|+3, |B union C|>=|B|+4 and M>=L+3. Applying this to any pair shows every column has size <=L-3 and at most one has size L-3. Thus L<=2L-7, i.e. L>=7. At L=7 a maximal pair has sizes 4,3, with unique size-four column A. But C contains x and three elements outside A union B, so |C|>=4, a contradiction. Therefore L>=8 and M>=11. This proves the first assertion and also the M>=11 bound for surplus >=1 with no empty column.

Suppose M=11. Then L=8 and the maximal pair has an outside triple D. Every third column containing its witness x contains D, since there are only three outside rows. All columns have size <=4 except possibly one of size five. We claim that some maximal pair has a witness of row multiplicity exactly two.

If no size-five column exists, the only possible third column through x is D union {x}. If the source A has size five, the same statement holds because all other columns have size <=4. In either case nonprivacy gives multiplicity exactly two. In the remaining case the maximal pair has two disjoint size-four columns, and the unique size-five column E is different from both. If E does not contain x, again the multiplicity is two. If E contains x, it contains D and has at most two elements in A union B. Its union with each of A,B has size <=8, so it intersects each in at least one element. Thus it has exactly one element in each, and E,A form another maximal pair. In its witness orientation E must be the source (the target size is <=L-4=4). The preceding source-size-five case gives a multiplicity-two row.

Remove the two columns at this row. The row disappears, so surplus decreases by at most one, and the remaining universe has size at most ten. Peel again. If the initial surplus was >=3, the new surplus is >=2, contradicting the already proved eleven-row lower bound. If the initial surplus was >=2 and there was no empty column, the new surplus is >=1 and still there is no empty column, again contradicting the eleven-row bound. This proves the lemma.

## 2. Unconditional threshold extension

Use the notation of A33's projected-deficit theorem: r=t+2, n<=2r-2, maximum independent set of size r+h, exterior X of size m, q nonsingleton blocks, singleton set U of size p>=m+2h+2, and f(Z)=|N_U(Z)|-|Z|. For a hypothetical addition-maximal counterexample h>=3. For any Z with f(Z)<=2h write
    j=floor((2h-f(Z))/(h-2)),   rho=2h-f(Z)-j(h-2).
The A33 projection step extends Z by >=7 rows with deficit increase <=h-2. Iterate j times to Z'. The remaining singleton columns outside N_U(Z') have surplus at least
    p-|N_U(Z')|-(m-|Z'|) >= 2+rho.
Actual blocked-pair witnesses give the abstract condition of Section 1 on this remaining family, even if Z' is not independent: each remaining column is zero on Z', so the witness row and its three outside rows lie outside Z'. Distinctness follows from a blocked pair's distinguishing row. If rho>=1, the stronger core lemma gives at least twelve remaining rows; otherwise the previous eleven suffice. Thus the new inequality is

    m >= |Z| + 7j + 11 + 1_{rho>=1}.

Taking Z empty and n-r>=h+q+m, the cases h=3,4,5,6 already give respective old lower bounds 56,43,37,38; h=7 has j=2, rho=4, and gives h+14+12=33. For h>=8 the old bound h+14+11>=33 suffices. Hence no counterexample exists for n<=min(2r-2,r+32). Iterating safe additions reaches the complete graph. The matching-component construction of A5 gives disconnection for all n>=2r-1. Consequently the first disconnection order is exactly 2t+3 through t=32, and in general belongs to [min(2t+3,t+35),2t+3]. Complementation preserves the statement.

## 3. Stronger projection step for independent singleton exteriors

Assume in addition that q=0 (every exchange block is singleton) and X is independent. This is a restricted class of bipartite hosts, not an assertion about all bipartite maximum charts. In this case F(T)=f(T) and every exterior set is independent. In a projected double-source step, choose feasible witnesses T1,T2 at the common source x for distinct labels u,v outside N_U(Z). Their full intersection contains x with both u,v private there, so f(T1 intersect T2)>=h+2 by A33's private-label lemma. Submodularity gives f(T1 union T2)<=h-2. Put W=(T1 union T2) minus {x}; then f(W)<=h-1. The canonical independent set
    J_W=W union (U minus N_U(W))
has size r+h-f(W)>=r+1. Both u,v are outside J_W and each has at least three neighbors in W by the three-neighbor law. The degree gap applied to J_W strengthens this to at least h-f(W)+3>=4 neighbors each. All u-neighbors in W belong to T2 minus T1 and all v-neighbors belong to T1 minus T2, since u was private in T1 and v in T2. They are outside Z since u,v are outside N_U(Z). Together with x, there are at least nine new projected rows. The A33 projected deficit bound <=h-2 is unchanged. Therefore in this class

    m >= |Z| + 9j + 11 + 1_{rho>=1}.

With Z empty the old arithmetic for h=3,4,5,6 now gives >=68,51,43,44; h=7 gives 7+18+12=37; h>=8 gives >=37. Thus an addition-maximal counterexample in this restricted class must have n-r>=37 (and cannot occur at n<=min(2r-2,r+36)). We do NOT infer connectivity of the full flip graph from this restricted bound, nor that safe additions preserve the restricted class.

## 4. Why the abstract column condition alone cannot finish all orders

For every integer k>=3 there are families with arbitrarily large positive surplus satisfying the analogous condition with k outside rows instead of three, with no private coordinates. Take the incidence graph of the projective plane over a prime field F_p, p+1>2k. It has v=2(p^2+p+1) vertices, e=(p+1)(p^2+p+1) edges, is bipartite and has no 4-cycle. Replace each vertex by a disjoint group of k abstract rows, and for each edge take its two groups as a column. Then M=kv and |F|=e, hence surplus (p+1-2k)(p^2+p+1)>0, unbounded for fixed k and growing p. Every row belongs to p+1 columns.

For two incident edges, choose a row in the group at a noncommon endpoint of one edge: every third edge through that endpoint goes outside the union of endpoints, because there are no triangles. For disjoint edges, some endpoint has no neighbor among the opposite edge's endpoints. Otherwise the crossing graph between two two-vertex sets has minimum degree >=1, hence contains a perfect matching; those two edges together with the original edges form a 4-cycle. Choose a row at that endpoint. Every third column through it contains the entire k-row group of an outside vertex. This proves the abstract pair condition, including its universal quantifier over third columns.

For example k=3,p=7 gives 342 rows, 456 columns, surplus 114. This is not a forbidden-graph counterexample: the abstract condition discarded independent-witness feasibility, full exterior adjacency, and the degree-gap constraints. If one simply realizes the incidence matrix as a bipartite graph with independent exterior rows, identical rows within each group are false twins and their pair is a safe addition. The construction establishes a genuine limitation of any proof based solely on a fixed outside-row lower bound plus distinctness, absence of private coordinates and surplus.

## Evidence and scope

The arguments in Sections 1–4 are analytic. The accompanying exact checker enumerates all canonical M=11 maximal-pair configurations and validates the multiplicity-two argument, the scalar ranges, and the projective-plane construction. It is an independent executable diagnostic, not a substitute for the unbounded proofs. The original infinite nonsaturation Problem 8.1 remains open, as does the full sharp finite threshold beyond 32 isolates. No original-solution count increment; independent review and external priority confirmation pending.
