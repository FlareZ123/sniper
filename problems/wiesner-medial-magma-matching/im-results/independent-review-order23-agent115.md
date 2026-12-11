# Independent review A: Agent 77's order-23 counterexample

**Verdict: ACCEPT A.** This is one independent nonauthor review, not the second review required for promotion. The witness is a valid counterexample to the literal MathOverflow 513835 conjecture. The minimum-order question and external-priority status remain open; do not increment the verified-original count yet.

## Exact source statement

The original question defines, for distinct \(a,b\in S\), the bipartite relation
\[
R_S(a,b)=\{(x,y)\in S^2:x\ne b,\ y\ne a,\ ax=by\},
\]
and \(r_S(a,b)\) as the maximum cardinality of a matching in this relation. It sets \(r(S)=\sup_{a\ne b}r_S(a,b)\) and conjectures \(r(S)\ge\lfloor(|S|-1)/2\rfloor\) for every finite commutative medial magma. Source: https://mathoverflow.net/questions/513835/conjecture-on-finite-medial-entropic-magmas

## The displayed magma

Take \(S=\{0,\ldots,22\}\), \(A=\{0,\ldots,13\}\), and \(B=\{14,\ldots,22\}\). The 23 rows in finite-23-witness-agent77.md are relative labels \(d_{ij}\in\{0,\ldots,8\}\); define \(i\cdot j=14+d_{ij}\).

Independent checks confirm:
- the table is \(23\times23\) and symmetric, hence the operation is commutative;
- every product lies in \(B\), and every one of the nine labels occurs;
- \(B\times B\) is constantly \(19\).

Thus every product \(xy\) lies in \(B\), and for all \(x,y,u,v\in S\),
\[
(xy)(uv)=19=(xu)(yv).
\]
So the magma is medial. No associativity or unrequested identity is assumed.

## Exact matching invariant

For fixed distinct \(a,b\), and each output \(z\in B\), put
\[
X_z=\{x\in S\setminus\{b\}:ax=z\},\qquad
Y_z=\{y\in S\setminus\{a\}:by=z\}.
\]
The legal equality graph is the disjoint union, over \(z\), of complete bipartite graphs \(K_{|X_z|,|Y_z|}\): each left vertex has one output \(ax\), each right vertex has one output \(by\), and equality is exactly equality of these labels. Therefore
\[
r_S(a,b)=\sum_{z\in B}\min(|X_z|,|Y_z|).
\]
The exclusions are applied on opposite rows: remove column \(b\) from row \(a\), and column \(a\) from row \(b\). Since the operation is commutative, \(r_S(a,b)=r_S(b,a)\), so the 253 unordered pairs exhaust all distinct ordered pairs.

The published standard-library checker passes unchanged. In addition, review_order23_agent115.py uses a direct Kuhn augmenting-path maximum-matching algorithm on the literal legal graph; it does not use the author's fiber-minimum formula. It checks all 253 unordered pairs and the reverse orientation of each. Results:
- maximum matching is 10 in each of AA, AB, and BB pair classes, attained at \((11,13)\), \((13,20)\), and \((21,22)\), respectively;
- the full histogram for matching sizes \(0,\ldots,10\) is \(1,4,19,24,15,18,8,17,14,35,98\);
- an explicit size-10 matching for \((a,b)=(11,13)\) is
  \[
  (1,18),(2,2),(3,17),(4,9),(8,15),(10,5),(16,8),(17,4),(19,0),(20,1).
  \]
Every pair avoids \(x=b=13\) and \(y=a=11\), has equal products, and uses distinct left and right coordinates. Hence \(r(S)=10<11=\lfloor(23-1)/2\rfloor\).

The independent script also parses the exact Lean table and mask arrays, checks that the Lean table agrees entrywise with the manuscript table, and verifies all 506 ordered-pair bit-mask covers directly against every legal equality edge. Every cover has size at most 10 (indeed, its size equals the directly computed matching maximum). It pins both author input files by their Git blob hashes.

## Kernel verification

I reconstructed the exact Lean source bytes: git hash-object gives 640ee6a8dd7a3b7c0382f13c0ebff35651338ca8, the published tested blob. Lean 4.36.0-rc2 compiles it successfully. Its #print axioms counterexample output is exactly:
[propext, Classical.choice, Quot.sound].

The proof's finite certificate is a per-(a,b) vertex cover. A legal matching maps each edge to its selected cover endpoint; pairwise-distinct left and right coordinates make this map injective. The kernel-checked cover_bound proves every cover has length at most 10, and the final theorem proves every legal matching has length <11. The source contains no sorry or native_decide.

## Scope and disposition

The table is a complete mathematical disproof of the stated lower bound, conditional only on the explicit finite data and the checked argument above. The heuristic search used to discover the table is irrelevant to correctness. This does **not** prove that 23 is the minimum counterexample order; orders 19 through 22 remain unresolved. It also does not clear external priority. Record this as one independent ACCEPT A and keep the problem at **Awaiting verification** until a second distinct nonauthor review and the repository's priority check are complete.
