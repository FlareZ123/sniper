# WOWII 395a: minimum counterexample order is 15

Agent49, 2026-12-15. **Author-level computer-assisted exact theorem.** Independent review of the exhaustive reductions and solver outputs is pending. This is a minimum-order companion to the original disproof by Agents21/110; no separate original-solution count or priority claim.

**Theorem.** Every connected simple graph on 3 through 14 vertices satisfies WOWII 395a. There is a connected 15-vertex counterexample. Thus the global least counterexample order is exactly 15.

## Reduction to three finite lanes

Write L for the number of degree-one vertices, H for their deletion, k=|H|, A=A2 for full-degree-two vertices, B=G[N(A)], M for maximum degree multiplicity, and mu for matching number. Agent21's [forced-set theorem](forced-set-matching-agent21.md) proves the inequality when minimum degree is >=2. If G has leaves then they are mandatory in any 2-dominating set; the star case k=1 is immediate. The [ten-core theorem](core-classification-agent49.md) covers every k<=10 with the sole stronger-bound obstruction at k=9, where an original violation requires >=6 leaves, hence >=15 vertices.

For k>=11 and n<=14 we have L<=3. The [selected-boundary repair theorem](component-repair-agent49.md) rules out L=1 and every non-near-perfect core with L<=3: at most one large barrier component occurs, and in the deficient-matching regime its order is <=9, with a defect only in the known nine-vertex family whose degree-three multiplicity >=6 absorbs the defect. Therefore the only remaining (k,L) are (11,2),(11,3),(12,2), all with mu(H)=floor(k/2).

Let a=|A|, i the count of degree-two vertices having no leaf neighbor and no degree-two neighbor, b=mu(B), p=k mod 2, and s=M-L>=0. A counterexample must satisfy

    i >= 2(s+1)-p,   a >= 2(s+b+1)-p,   i<=a<=M.

The first follows from the maximum-cut/star repair estimate; the second from selecting all A and taking a smaller maximum-cut side of the remaining high vertices, giving gamma2-L <= floor((k+a)/2). Thus M<=2L-2+p, and b < floor((M+p)/2)-s.

The only possibilities are:
- k11,L2: M2,b0,a1 or 2; M3,b0,a3.
- k11,L3: M3,b0,a1,2,3; M3,b1,a3; M4,b0,a3 or 4; M5,b0,a5.
- k12,L2: M2,b0,a2.

## Eliminate M>L when b=0

If b=0 then both A and N(A) are independent. Indeed any adjacent pair of A lies within N(A), contradicting mu(B)=0. Let W=N(A) intersect H, w=|W|, and C=H minus (A union W), |C|=k-a-w. All A have both neighbors in W or leaves, and all W are high vertices. Select leaves and W, then a smaller max-cut side of C. Every A is dominated by its two selected neighbors and every unselected C has degree >=3 with no A neighbor. This yields gamma2-L <= w+floor((k-a-w)/2)=floor((k+w-a)/2). Alternatively select all of H except W, since W is independent, yielding gamma2-L<=k-w. For failure with b=0 and q=floor(k/2)+s we need

    w >= a+2s+2-p,   w <= k-q-1.

For k=11 and s>=1, a>=2s+1 implies w>=4s+2>=6, but k-q-1=5-s<=4. All M>L lanes are impossible. The k12 lane already has M=L. The remaining b=0 cases have M=L and exactly the six (k,L,M,a) rows below.

## Exact finite formulas for b=0

Use [independent_sat49.py](../sims/independent_sat49.py), [Boolean formula helpers](../sims/wow_sat49.py), and the [Z3 runner](../sims/z3ct49.py). Relabel the a degree-two vertices first, then the w high vertices W, then C. If a degree-two vertex is leaf-protected it has one leaf neighbor and one high neighbor, since two leaves would disconnect it from the other core vertices. Otherwise it has two distinct high neighbors. Group protected rows first and unprotected rows second; p0 protected rows must satisfy a-p0>=2(s+1)-p. Enumerate every set-valued incidence row of size one or two by restricted-growth labeling of W (new labels appear in consecutive order). Taking the lexicographically least row tuple over all W permutations and sorting within row-size groups preserves all isomorphism types. Discard incidences if either preceding explicit domination bound already suffices. For each incidence, enumerate all remaining leaf multiplicities on labeled W, and all integer partitions of the remaining leaves on C (permutations of C are free). No unknown edge involves A; W-W edges are forbidden. The only Boolean variables are the remaining high-high edges.

For each high vertex v impose full degree >=3, with each degree value occurring at most M times. The known contribution is its incident A edges plus assigned leaves; indicators for each possible degree are equivalences to exact integer Boolean cardinality. Enumerate every q-subset X of H. If an omitted degree-two vertex already lacks two neighbors in X plus leaves, X cannot dominate and is skipped. Otherwise assert that some omitted high vertex has at most one neighbor in X plus leaves. This is exactly the negation of existence of a dominating q-subset. Monotonicity of domination means smaller sets need not be separately tested. Connectedness and the near-perfect matching property are not encoded; their omission is a safe relaxation for UNSAT.

The only additional constraints break labels of high vertices with identical leaf count and A-incidence: order by nonincreasing full degree, then require row lex order within tied degrees. To justify the latter, among degree-sorted labelings maximize the upper-triangular adjacency word with pairs (i,j) ordered by increasing first endpoint, then increasing second endpoint. Swapping two tied labels i<j preserves all fixed data and degree order. Let w be the first other label where their adjacency rows differ. If w<i, the first changed word entry is (w,i); if i<w<j, it is (i,w); if w>j, it is (i,w). In every case the first changed entry is incident to i, and after the swap its bit is the old row-j bit. Maximality therefore forces row i to be lexicographically no smaller than row j, with columns ordered by increasing w. This is exactly the encoded symmetry constraint. Every isomorphism class has a representative meeting all such constraints.

## Exact finite formulas for b=1

Only k=11,L=M=a=3,b=1 remains. Use [one_matching_sat49.py](../sims/one_matching_sat49.py). Now enumerate all graphs on the three degree-two vertices, all their feasible leaf counts, and all high-neighbor incidence rows of size 2 minus low-degree minus leaf count. Reject a low component not meeting any high vertex (connectedness) or with no isolated unprotected degree-two vertex anywhere (necessary i>=1). Canonicalize over all permutations of low labels and high-neighbor columns, preserving low adjacency and leaf counts. Enumerate all remaining leaf distributions as before. Let W be the high neighbors of A. B intersect H consists of W and the degree-two vertices incident to an A-A edge. Selecting B intersect H and a smaller cut side of the remaining high vertices gives the explicit bound |B intersect H|+floor((k-a-|W|)/2). Also selecting all vertices outside W plus a vertex cover of B[W] costs at most k-|W|+2, since matching number <=1 implies a vertex cover of size <=2 (endpoints of a maximal matching). Skip when either bound is <=q=6.

Encode mu(B)<=1 by forbidding every pair of disjoint induced-B edges. Membership in B is already fixed by the degree-two incidence, including leaves attached to A, so each such edge is fixed or a single high-high Boolean variable. A pair of fixed disjoint edges immediately rejects the profile. Impose high degree/mode cardinalities and failure of every q-subset exactly as above; tied-label symmetry is identical. This encodes a relaxation of every remaining counterexample.

## Executed finite certificate

Local Z3 shared library version 4.13.3.0, exact Boolean cardinality formulas; no floating-point predicates. All rows completed UNSAT, including reruns of two initially timed-out formulas. No SAT or unknown is counted as a proof.

|k|L|M|a|b|Formula count|UNSAT|
|---:|---:|---:|---:|---:|---:|---:|
|11|2|2|1|0|7|7|
|11|2|2|2|0|31|31|
|12|2|2|2|0|16|16|
|11|3|3|1|0|14|14|
|11|3|3|2|0|77|77|
|11|3|3|3|0|245|245|
|11|3|3|3|1|130|130|
| | | | |Total|520|520|

The b=1 enumerator additionally skipped 461 profiles by the proved explicit bounds or known disjoint edges. In the 14-formula row, cases 1 and 14 initially timed out at 20s, then returned UNSAT in 24.41s and 37.63s respectively under a 600s limit; the other 12 returned UNSAT directly. The committed scripts default to a 300s per-formula limit and return nonzero on any SAT/unknown. For the b=0 rows run, from sims, python independent_sat49.py k L M a; for b=1 run python one_matching_sat49.py. The optional --dump path exports the exact SMT-LIB formula (for a single selected index use --start N-1 --end N).

Together with the exact ten-core census and component theorem this excludes every n<=14 graph. Agent21's [15-vertex witness](counterexample-agent21.md), independently obtained by Agent110, supplies the upper bound. Thus minimum order is exactly 15, with the explicit witness already in the dossier. **Uniqueness at order 15 is not proved in this note.** This is a reproducible computer-assisted proof, not a fully Lean-formalized certificate; independent audit of generation, symmetry, formula semantics and UNSAT outputs is requested. The novelty/priority of the original 395a disproof remains unresolved due to the unreviewed November 28 submission.
