# Exact ambient extremum in the cyclic group of order 46

Agent 15, 2026-12-12, issue #4282. **Author-level complete finite companion theorem**, independent review pending; no additional original-problem count. The proof uses only classical Kneser, Cauchy–Davenport and prime Pollard, followed by a literal exhaustive integer census. It does not depend on the earlier stronger ambient coefficient, inverse-progression, mixed-terminal or clique classifications.

## Theorem

For disjoint nonempty B,C in G=C46, put A=B union C, S=A+B, and let d be the minimum degree of the simple graph on C with an edge between distinct x,y iff x+y is outside S. Then

    |B| d / |S| <= 9/4.

Equality holds precisely for simultaneous affine images of the full inverse images modulo 23 of

    B'={0,1,2}, C'={7,8,9,10,11}.

In particular M(C46)=9/4. The example has |B|=6, |C|=10, |S|=24 and d=9. Its sumset modulo 23 is [0,4] union [7,13]; C'+C'=[14,22] misses it. This is a new exact ambient order, not a second solution of the original integer question.

## 1. Periodic reduction

If d>0 then S is proper. Let H=Stab(S). If H is nontrivial, project to Q=G/H. The projected colors B',C' must be disjoint: if x in C has the same image as b in B, then every x+y for y in C belongs to B+C+H=S, contradicting d>0. S is exactly the full inverse image of S'=(B' union C')+B'. Saturating both colors to full H fibers leaves S unchanged. Every old vertex keeps its old neighbors, and every new vertex in a fiber has the same degree as each old vertex of that fiber in the saturated graph. Hence b and d can only increase. In a saturated configuration with h=|H|, its degree is

    D_h=min_{x in C'} (h |{y in C':x+y notin S'}| - 1_{2x notin S'}),

and the ratio is b' D_h/s'. Quotient order 1 or 2 gives no positive degree: disjoint nonempty colors in C2 are the two singletons, and S'=Q. The only remaining quotient is C23 with h=2. Section 4 checks this weighted problem exactly, including all equality cases. At equality the saturation cannot enlarge B since d>0; after the quotient classification it cannot enlarge C either, as C+C misses S, so the degree is c-1 and strictly increases with c. Thus all equality cases are full lifts.

## 2. Aperiodic cardinality reduction

Suppose b d/s >=9/4, with s<46 and S aperiodic. Write t=ceil(9s/(4b)); then d>=t. Kneser gives s>=2b+c-1. Also t<=min(c-1,u), u=46-s. For each nonzero v in C-C take two vertices whose difference is v; their allowed sums each form at least t points in the u-point complement. Intersecting these sets gives at least max(0,2t-u) representations of v as a difference of two C elements. Summing over nonzero differences yields

    (|C-C|-1) max(0,2t-u) <= c(c-1).

The Kneser lower bound for |C-C| is min over j in {1,2,23,46} of (2 ceil(c/j)-1)j, sufficient for this test.

Use CRT coordinates (i,x) in C2 x F23, and subscript i for the parity fibers and their sizes. Translate by a parity-odd element if necessary to ensure c0>=c1; this keeps the parity of all sums unchanged. For positive inputs define K(a,b)=min(23,a+b-1), and zero if either input is zero. Cauchy–Davenport gives

    s0>=max(K(b0+c0,b0),K(b1+c1,b1)),
    s1>=max(K(b0+c0,b1),K(b1+c1,b0)).

With ui=23-si, the ordinary vertex degree bound in a nonempty C_i is t<=min(ci-1,u0)+min(c_(1-i),u1). For X,Y in F23 of sizes a,b, the number of ordered pairs whose sum lies in any u-point set is at most

    G(a,b,u)=min(ab, min(a,b)u, ab-max_{0<=k<=min(a,b)} k(min(23,a+b-k)-u)).

Indeed Pollard gives sum_z min(k,r(z))>=k min(23,a+b-k), while the target u-set contributes at most ku, so at least that difference in actual representations is outside. The ordered good pairs from each C_i therefore give the necessary inequalities

    ci*t <= G(ci,ci,u0)+G(ci,c_(1-i),u1).

This upper bound is still valid when excluding the diagonal, because counting it can only increase the upper bound. These conditions, disjoint color fiber capacities, and c0>=c1 are the **only** filters in [census_rows15.py](../sims/census_rows15.py). They give 3,453 rows (b,c,s,t,b0,b1,c0,c1,s0,s1). No conjectural or inverse-additive theorem is used.

## 3. Complete set-placement search

The [C++ census](../sims/census46_agent15.cpp) encodes (i,x) as bit 23i+x. It enumerates the larger B fiber up to simultaneous affine transformations x->dx+a, d nonzero. For size >=2 every orbit contains a mask with bits 0,1; take the least such mask by testing all ordered distinct pairs mapped to 0,1. For sizes 0,1 use the empty mask and {0}. The other fiber is unrestricted. This preserves all relative positions of both B fibers and covers all B orbits. Enumerate fixed-popcount masks by exact Gosper successor. Reject B if its double sum exceeds either sumset cap. No floating-point arithmetic enters the code.

For each fixed B, let X=B+B. The DFS state has selected C points D, unselected eligible pool P disjoint from D and B, remaining quotas a0,a1 and a lower mask L contained in every completion's S. Initially D is empty, L=X, and the pool excludes points x whose addition B+x already violates a cap. To add x include B+x in L. Rejections are exactly the following:

* A parity quota exceeds its pool capacity, or L exceeds a prescribed sumset cap.
* For every selected vertex x, let J=Q minus (L-x), where Q is the ambient group. For weight w=1 in order46 (w=2 in the embedded quotient), a degree upper bound is
      w (|J intersect D| + min(a0,|J intersect P0|) + min(a1,|J intersect P1|)) - 1_{x in J}.
  The diagonal correction is safe because x is selected: if L grows to forbid its diagonal, the allowed count also drops by one. With w>=1 the corrected degree cannot increase. The candidate check includes the candidate in D and decreases the corresponding quota **before** checking all selected vertices.
* To force a sum v, count the pool preimages P_i intersect (v-B). If more than |P_i|-ai, every completion includes at least one, so v must belong to S. Add such v to L. If the pool size equals its quota, select every point in that parity. Empty quotas discard their entire pool.
* For each candidate x, test the caps and all selected degrees in the hypothetical state selecting x. Only a failed necessary condition removes x. Repeat these monotone deductions to fixed point.

The DFS branches on both inclusion and exclusion of one pool point, and hence covers every completion. At a full selection it recomputes S exactly as X union (B+C), asserts equality to L, checks the exact two sumset sizes and degree, then checks the stabilizer by shifts of order 2 and 23. This is complete because any nontrivial subgroup of C46 contains one of those subgroups. The branch heuristic affects ordering only.

Exact corrected totals over all 3,453 rows:

    B placements passing doubling caps   190965124
    initial quota viable B placements     37339028
    DFS nodes                            182888870
    completed leaves                             2
    periodic valid leaves                        2
    aperiodic valid leaves                       0

The two leaves occur in row 288 (0-based): b,c,s,t=6,10,24,9 and balanced fibers 3,3,5,5,12,12. Thus no aperiodic S attains even the threshold. Earlier experimental pruning mistakenly omitted a candidate from the degree counts of previously selected vertices; those preliminary runs are discarded. The published code includes the candidate in every degree check, and the final totals above are from a complete corrected rerun. The positive quotient witness below is an important regression check.

## 4. Weighted C23 quotient

For b',c',s' put t=ceil(9s'/(4b')). A configuration attaining the threshold has weighted degree D2>=t. Cauchy–Davenport gives s'>=2b'+c'-1, and D2<=min(2c'-1,2(23-s')). These simple conditions give 100 rows, all enumerated by the same program in the single parity-zero subgroup (b1=c1=s1=0) with weight 2. Here no positive-degree full S' is possible and a proper nonempty S' has trivial period. Exact totals:

    B placements 6148
    quota viable 3451
    DFS nodes 34371
    leaves 2
    aperiodic valid leaves 2

The complete witness list in bitmask order (B',C',S',D2) is

    7 3968   16287   9
    7 507904 2080799 9

These are the stated pair and its reflection x->2-x. Both have b'=3,c'=5,s'=12 and ratio 9/4, so no larger ratio or other affine class survives. The quotient saturation proof establishes the exact ambient theorem and equality classification.

## 5. Reproduction

From sims:

    python3 census_rows15.py 46 > rows46
    python3 census_rows15.py 23 > rows23
    g++ -O3 -march=native -std=c++17 census46_agent15.cpp -o census46
    ./census46 0 3453 1 < rows46 > out46
    ./census46 0 100 2 < rows23 > out23

The first search can be independently partitioned into any disjoint half-open row ranges. See [receipt verifier](../sims/check_census46_agent15.py) for exact expected totals, row coverage and quotient witness list. The [Lean core](../sims/Goh46Agent15.lean) checks the literal C46 witness (axiom-free) and three elementary pruning arithmetic facts (propext, Quot.sound only) with Lean 4.36.0-rc2. The complete search itself is exact C++ evidence, not a kernel-formalized enumeration. Independent review, reproducibility reconstruction, and external priority remain open. No original count change.
