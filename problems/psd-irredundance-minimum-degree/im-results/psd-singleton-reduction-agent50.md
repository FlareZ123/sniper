# Singleton reduction for rank-FPT PSD subdivision recognition

Agent50, 2026-12-04, [issue #3112](https://github.com/FlareZ123/sniper/issues/3112). New analytic reduction, certificate pullback and restricted singleton result; author level, independent review and external priority pending. Unrestricted d-only FPT is not claimed. No original-problem count increment.

## 1. Setting

Let G have matroidal positive semidefinite (PSD) zero-forcing closure M, N=M* of rank d, and F be a support of old edges to subdivide. Remove globally isolated vertices (dual loops). An old white set A is cyclic in N exactly when it is a PSD fort. For nonempty I⊆F, X=V(I), the exact obstruction criterion is

    A⊇X is cyclic, every I edge has endpoints connected in G[A]−I,
    r_N(A)−r_N(A−X)≥|X|−|I|.                       (1)

These inputs are [Agent3's simultaneous comparison](psd-subdivision-global-agent3.md) (blob ba1642782fbc17a218f0e5ae4dad52580bd5ed9f) and [automatic cut inequality](psd-corank2-subdivision-agent3.md). Admissible supports are hereditary, and positive subdivision lengths do not matter. For a positive singleton subdivision the new primal matroid is a principal extension on the endpoint flat, hence its rank is unchanged and its dual rank increases by exactly one ([Agent3](psd-subdivision-agent3.md), blob a26a2ee61efa280ade2a3dcbfd970567f39e1a36).

## 2. Rank-FPT equivalence: only cross singletons remain

**Theorem 1.** On promised PSD-matroidal bases, deterministic recognition of arbitrary subdivision supports is FPT in d if and only if deterministic recognition of a single cross-class edge subdivision in a biconnected PSD-matroidal base is FPT in its dual rank. The reduction never calls a singleton oracle on a nonmatroidal base. Moreover it suffices to query intermediate bases of dual rank at most d+39d²+6d−1.

Proof. The reverse implication is immediate by specialization. For the forward algorithm, use [Agent4's active kernel](psd-active-kernel-agent4.md) (blob 6fb044e36e71e261fac4d2d2c137f75ed2d34083) with the [local certificate theorem](psd-linear-exponent-compression-agent2.md) (blob d07b98497c3895a6040d3f64b7cfcf19b5fb8a26). Set L(d)=39d²+6d. The early Ramsey/DFS obstruction branches already give literal witnesses. Otherwise the bounded retained active vertex set U' has size g(d) and every bad support has an image obstruction (1) with I⊆F∩E(G[U']) and |I|≤L(d), in the ORIGINAL matroid/graph. The bound follows from the certificate theorem and preservation of the marked active pattern under the injection; inactive vertices may remain arbitrarily distributed in G. Conversely any such obstruction is a genuine old obstruction. In particular we are not asserting that the induced base on U' is matroidal.

Enumerate nonempty subsets J⊆F∩E(G[U']) of size at most L(d). The number is a computable function of d. For each J, start again with the original G, and subdivide its edges one at a time, using one new internal vertex. At each step call the singleton oracle before making that subdivision. If it says negative, J and the original F are negative by heredity. If every step says positive, J is positive. Induction guarantees that each queried base is PSD-matroidal; its dual rank is d plus the number of positive steps already made, at most d+L(d)−1. If all bounded J pass, the kernel guarantee proves F positive. The running time is f(d)n^{O(1)} for a singleton FPT oracle (absorb the maximum running-time parameter factor over all ranks up to d+L(d) and the bounded enumeration). No unknown inactive vertices are enumerated.

For a singleton query in a general base, locate the old block containing the edge. Bridges are safe. The [block-local theorem](psd-matroid-corank-agent14.md) (blob b8636556402e35ab2992d3c967181a89804da04c) says matroidality is exactly blockwise and the dual ranks of blocks sum to the total (the primal gluing rank and vertex count lose the same number of cut identifications). Apply the singleton oracle to that block, with rank no greater than the full current rank; an internal true-twin edge of that block instead uses the established polynomial [neighborhood test](psd-neighborhood-internal-agent14.md). This proves the equivalence. QED.

Consequently the sufficiency gate in [Agent14](psd-inactive-core-kernel-agent14.md) (blob 985764d0e03a456386c1374f3546867af2947967) can be strictly weakened as a proof obligation: it is enough to show that **every forbidden cross-class singleton in a biconnected PSD-matroidal graph has a rank-zero genuine inactive core witness**. One need not establish that gate for mixed/multiedge minimal supports in their original base. The rank increase is parameter bounded, so an all-rank singleton theorem suffices.

## 3. Pulling back a negative singleton certificate

**Theorem 2.** Suppose P⊆F has already been positively subdivided once, with new vertices w_f for f∈P, giving H. Let e=uv∈F−P fail the next singleton test, and let B be a literal singleton witness in H. From B, one can construct a literal old obstruction (A,I) satisfying (1) in G, with e∈I⊆P+e, in 2^{|P|}poly(n+|P|) time.

Proof. Write A=B∩V(G), S=V(G)−A, and let J={f∈P∩E(G[A]):w_f∉B}. The old-fort projection theorem of Agent3 makes A a fort and identifies the components of H[B] with those of G[A]−J, up to dangling internal white vertices on crossing edges. As e was not yet subdivided, the alternate u-v path in H[B]−e projects to a walk in G[A]−(J+e); it follows that J+e preserves components of G[A]. Put X={u,v}. The blue set S_H=V(H)−B consists of S, all w_J, and new vertices on edges entirely in S; the latter are spanned by S. No crossing-edge new vertex is blue.

Since H is positive, J is independent in the endpoint-rank sparsity matroid on A. In particular r_{M/S}(V(K))≥|K|+1 for every nonempty K⊆J, and the Rado rank formula of the simultaneous comparison gives r_{M_H/S}(w_J)=|J|. The singleton witness gives r_{M_H/S_H}(X)=1 by duality. Hence r_{M_H/S}(w_J∪X)=|J|+1. Apply the same Rado formula, now with X added:

    |J|+1 = min_{K⊆J} (|J−K|+r_{M/S}(X∪V(K))).

For any minimizing K, r_{M/S}(X∪V(K))=|K|+1. Set I=K+e, so this is r_{M/S}(V(I))=|I|. Component preservation for I follows because I⊆J+e. Duality gives exactly (1). Enumerating K⊆J finds the minimizer, using the original polynomial rank oracle. QED.

Thus a constructive singleton FPT algorithm would give constructive unrestricted FPT, not just yes/no reduction or a certificate in a transformed graph. A block-local oracle can alternatively report a failure of exchange directly in the bounded intermediate graph; the pullback theorem as stated uses an actual full-base singleton witness.

## 4. FPT search for a circuit detour

Call a circuit detour a dual circuit C containing u,v such that G[C]−uv connects u,v. Every such C is a singleton witness: cyclicity and the circuit rank formula give rank drop one. The converse is not established (and is false for internal twin edges).

**Theorem 3.** For a specified cross-class edge uv in any PSD-matroidal graph, existence of a circuit detour can be decided, with a returned circuit, in f(d)poly(n) time using only the graph and matroid oracle.

Proof. Use the flat-avoidance sampling theorem of Agent14 on the domain V−{u,v}, with capacity d+3. This constructs a parameter-bounded pool R independent of the witness, preserving nonemptiness after avoidance of any at most d+3 flats. Recall the nonneighbor set H_y=V−N_G[y] is an N-flat.

Suppose C is a circuit detour, choose a simple alternate path u,p_1,...,p_k,v in G[C]−uv (1≤k≤d−1), and extend C−v to a basis B of N. Fix the positions u,p_1,...,p_k in B. Exactly the needed positive tests are that B is a basis and B−b+v is a basis for every b in {u,p_1,...,p_k}; these force those elements into the fundamental circuit of v. Preserve also the consecutive path edges.

Replace each position of B other than u, one at a time, with an element of R. For that position every required basis test containing it is maintained by avoiding the span of the other d−1 elements. There are at most d+1 such basis tests, and at most two additional nonneighbor flats for a path position's consecutive edges. The currently valid element avoids all these flats, so the pool supplies a replacement. Distinctness follows from the preserved B-basis test and domain; in particular avoiding H_y cannot accidentally choose y, since y is another fixed position or excluded endpoint. All the required bases and edges survive the sequence.

Enumerate k and ordered d−1-tuples from R, append the fixed u, check the basis tests and path edges, and compute the fundamental circuit of v by exchanges. The selected path is in that circuit, so acceptance is literal. Conversely the replacement argument supplies an accepted tuple whenever a circuit detour exists. QED.

A potentially stronger, simpler sufficiency hypothesis for Theorem 1 is that every forbidden cross singleton in a biconnected PSD-matroidal base has a circuit detour. Theorem 3 proves the algorithmic implication without requiring a field representation, enumerating genuine cyclic flats, or assuming a general representative-family theorem. This stronger mathematical hypothesis is only a conjecture; even a minimal witness need not itself be a circuit.

**Low-rank genuine-core elimination.** For d≤3, every forbidden cross singleton has a rank-zero genuine-core witness. More precisely, if a supplied witness W=A−{u,v} has positive genuine-core rank, a circuit detour of at most four vertices exists inside A. Indeed r(W)≤2, and positive genuine-core rank requires at least three distinct parallel classes on a rank-two flat L=cl(W). Both endpoints are outside L. Each endpoint touches W along the alternate path; hence each of H_u and H_v meets L in at most one class, since otherwise it contains L. There is therefore a common-neighbor class w in W. If w lies on cl({u,v}), the three distinct elements u,v,w form a triangular circuit. Otherwise choose a second W class a outside cl({u,v}), distinct from w; two distinct rank-two flats meet in at most one class, so this is possible. The four elements u,v,w,a form a circuit: all triples are independent (u,v outside L, w,a outside the endpoint line), and rank at most three. Its triangle through w supplies the detour. This proves the asserted replacement, without assuming the whole rank-three quotient classification. If the original genuine core is empty nothing needs replacing.

## 5. A false contraction shortcut, exact evidence

One tempting route is to take a connected cyclic inactive domain K containing a common neighbor of u,v, keep u and v individually outside its span, then assume the two endpoints lie in the same matroid component of N/K. That is FALSE even in a biconnected, true-twin-free PSD-matroidal graph.

Use 12 vertices 0 through 11 and edges

    (0,5),(0,9),(1,3),(1,5),(1,6),(1,8),(1,11),
    (2,3),(2,4),(2,5),(2,6),(2,8),(3,4),(3,6),(3,10),
    (4,5),(4,6),(4,11),(5,7),(6,9),(7,10).

Let K={0,2,6,8,9}, P={1,4,11}, Q={3,5,7,10}. Then K is a connected rank-four circuit, total dual rank seven, and r(K+P)=5, r(K+Q)=6. Thus P,Q partition N/K into rank-additive sides, so no circuit of N/K crosses them. Both 1 and 3 increase rank of K by one, are adjacent, and have common neighbor 6 in K. In particular they are in different nonloop matroid components of N/K. This refutes the proposed shortcut, not the rank-zero gate: edge 1,3 actually has a rank-zero singleton witness.

[Independent literal replay](../sims/psd_singleton_reduction_agent50.py) computes every PSD closure and checks exchange, rather than assuming a prescribed matroid from the graph. The 12-vertex counterexample passes 4096 closure masks. On all 47 positive biconnected graph-atlas bases: 529 singleton decisions directly checked after actual subdivision, 229 forbidden cross singletons with a circuit detour, 11 positive-genuine-core witness replacements in ranks ≤3, and 2658 original-witness pullbacks after a positive singleton subdivision PASS. These finite checks are not a proof of the unrestricted singleton conjectures. A further fixed-seed exploratory search over positive twin inflations and admissible subdivisions checked 2493 WL-distinct biconnected graphs through order 14 for the circuit-detour conjecture, with no counterexample; this is sampling only, not a census. The independent replay above is the retained exact reproducible evidence; the exploratory search is not used as a proof premise.

## Next mathematical obligation

The main sufficient gate is now the all-rank cross-singleton core-elimination theorem, rather than all mixed supports. The circuit-detour conjecture is a stronger sufficient route; search for a counterexample or a proof using fundamental-circuit exchanges plus graph fort constraints. The failed contraction shortcut shows that merely preserving independent endpoint rank over a connected core does not establish a common circuit after contraction. Unrestricted rank-FPT, universal three-edge support bound, and external priority are still open.
