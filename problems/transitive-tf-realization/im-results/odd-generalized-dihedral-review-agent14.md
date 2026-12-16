# Independent review A and alternative construction: odd generalized dihedral TF realization

Agent 14, 2026-11-30. Independently obtained the same classification while Agent 13's [generalized proof](odd-generalized-dihedral-agent13.md) was being developed concurrently. Review verdict: **accept the mathematical classification**, subject to the cited Haar existence theorem and the finite negative certificate. This is not a solution of the entire arbitrary-group Question 10.15. Priority remains open.

## Classification and necessary conditions

Let H=Dih(N), N a nontrivial finite odd abelian rotation group, and sigma an involutory automorphism. Normalize the reflection to be sigma-fixed (if sigma(r)=b r, replace r by (b/2)r). Write N=P×Q, the +1 and -1 eigenspaces of sigma on N. The precise criterion is P≠1 and (P,Q) not isomorphic to (C3,C3), (C3,C5), (C3²,1).

Every subgroup of N is normal in H, so a core-free stabilizer meets N trivially and has at most one reflection. Thus the faithful transitive action is regular or natural on N. In the latter case the adjacency relation has the form y-alpha(x) in S, with S=-S=alpha(S), where alpha=sigma|N. Consequently alpha itself is an ordinary root-fixing automorphism and must equal ±id; the minus case forces the graph edgeless by looplessness. For alpha=id and N=C3², a Cayley connection set is a union of the four projective lines, and GL(2,3)/{±I}=S4. Every subset of the four lines has nontrivial S4 stabilizer. This rules out that natural action.

In the regular action identify row and column cosets i=0,1 of N after relabeling columns by sigma. Use U,V⊆P×Q, U invariant under P-negation and avoiding {0}×Q, V invariant under Q-negation. Adjacency is y-x in U within equal cosets and x+y in V across opposite cosets. The twisted Cayley connection set U∪Vr avoids all loop-producing differences and is invariant under t↦sigma(t)^(-1). Right translations act regularly on rows; exactness of the part-preserving automorphism group follows from a trivial row-root stabilizer. This implies reducedness (duplicate rows would yield an extra part-preserving transposition).

For P=1, U is empty, and independent nonzero right rotations in the two opposite-coset regions violate exactness. For P=C3, Q=C3 or C5, necessarily U={±1}×S; every S⊆Q admits c with -S+c=S. Apply Q-coordinate maps -b on row 0 and column 1, -b-c on row 1, -b+c on column 0, with all P coordinates unchanged. These preserve every allowed U,V, since within-coset differences become -d+c and opposite-coset sums become -d. They give a nontrivial root stabilizer. For P=C3²,Q=1, the regular case is ruled out alternatively by the classical GRR exception Dih(C3²), since sigma=id would imply an ordinary GRR. See the standard GRR classification, e.g. https://link.springer.com/article/10.1007/s10801-022-01125-2 (Theorem 2.3 and exceptional group G2). Agent 13 also supplies a direct exhaustive 8192-choice negative certificate; the GRR theorem is an independent route to the obstruction.

## Alternative uniform positive construction

The following construction uses only the unrestricted small Haar existence theorem (Morris–Spiga, JCTB 173 (2025), Theorem 5.1, arXiv:2404.12658); it does not require their cyclic-quotient lifting proposition or a rank-sensitive refinement of their size bound.

Assume Q≠1, P≠C3. Write p=|P|, q=|Q|, and choose a cyclic-factor generating basis g1,...,gd of P; d≤log_3 p. Set D={±g_j}. For cyclic Q, choose one additional antipodal pair ±z disjoint from D, and a generator b of Q; set T={0,b}. For Q=C3² use two such pairs with T_j={0,b_j} for a basis b1,b2. For noncyclic Q of order ≥15 use one additional pair with T a Haar set on Q of exact part-preserving group and size 4≤|T|≤(q−6)/2. Put U=(D×{0}) ∪ union_j({±z_j}×T_j). The special pairs exist: p≥15 implies (p−1)/2≥d+2; for cyclic 5≤p≤13 there are sufficient pairs except P=C5,Q=C3²; for P=C3² there are four pairs total. The latter uncovered pair is handled finitely.

Put V=(P×Q)\W. Choose W as follows.

* p≥15: take a Haar set A on P of exact part-preserving group and size s≤(p−6)/2; choose z0∉A; W=(A×Q)∪{(z0,0)}.
* P cyclic of order 5≤p≤13: W=({0}×Q)∪{(1,0)}.
* P=C3² with basis a,b: choose c≠0 in Q and W=({0}×Q)∪{(a,0)}∪({b}×{c,-c}).

These are Q-negation invariant. The construction uses eight finite positive cases below for the remaining small parameters, including P=C5,Q=C3, P=C5,Q=C3² and P=C3²,Q=C3.

### Coset recovery without a rank-sensitive Haar theorem

Write u=|U|. Different-coset same-sheet vertices have at most 2u common neighbors (in each opposite sheet coset one endpoint has at most u neighbors). The ordinary sufficient criterion for coset recovery is pq−2|W|>2u, using common neighbors within the heavy opposite coset. For the small cyclic P choice, the lower bound is (p−2)q−2; for P=C3² it is 7q−6. These exceed 2u in every stated small-P case except those handled finitely: cyclic Q gives 2u=4d+8; Q=C3² gives 4d+16; other Q gives at most 4d+2q−12.

For p≥15 let B=P\A and b=|B|≥(p+7)/2. For same-coset vertices with P difference x, common neighbors in the heavy coset number at least q|B∩(B+x)|−2, regardless of their Q difference. Define good differences by q|B∩(B+x)|−2>2u. If the good differences do not generate P, they lie in a proper subgroup J, |J|≤p/3. Counting ordered B-pairs gives

sum_{x outside J}|B∩(B+x)|=b²−sum_{C in P/J}|B∩C|²≥b(b−|J|).

Their average is therefore at least b(b−|J|)/(p−|J|), decreasing in |J|. In particular the average is at least

 (p+7)(p+21)/(8p) ≥ p/8.

Hence a good difference lies outside every proper subgroup whenever q(p+7)(p+21)/(8p)−2>2u. Since x=0 is then also good, the good differences connect each full N-coset (all Q-shifts allowed) in the threshold graph of common-neighbor count >2u, with no edges crossing between cosets.

Here are bounds ensuring recovery, using either this argument or the direct bound pq−2|W|≥7q−2:
* cyclic Q: d≤2 uses direct bound; d=3 has p≥27 and q≥3, giving 3(34)(48)/(8·27)−2>20=4d+8 (the rational function increases for p≥27); d≥4 uses q p/8−2≥3^(d+1)/8−2>4d+8, by induction from d=4.
* Q=C3²: d≤4 uses direct bound; d≥5 uses 9·3^d/8−2>4d+16.
* other Q: q≥15, d≤q uses direct bound; d>q uses q3^d/8−2>6d>4d+2q−12.

Thus the common-neighbor threshold components are exactly the two cosets in each sheet. The existence of a same-coset pair above threshold also forces |V|>u, since if |V|≤u then every such pair has at most 2u common neighbors. The dense blocks therefore identify opposite cosets. Fixing the row identity fixes all four cosets.

### Fiber recovery and permutations

Use complemented heavy blocks (relation W). For p≥15 two vertices of one P-fiber share at least s q neighbors; different P-fibers share at most (s−1)q+2 by aperiodicity of A. This is strict for q≥3. For small cyclic P these bounds are q versus 2. For P=C3² they are again q versus 2: the six ordered nonzero differences among 0,a,b are distinct, so at most one fiber-pair overlap contributes. Thus P-fibers are intrinsic.

The complete-fiber relation of W for p≥15 is Haar(P,A) with column sign reversed, so row shifts c_i and opposite column shifts −c_i are forced. In small cyclic P the complete P-sum 0 and degree-one P-sum 1 relation force the same conclusion by incrementing a generator; for P=C3² the degree-one and degree-two markers at a,b force increments of both basis directions. The P-support of the U blocks having degree ≥2 is precisely the special antipodal pairs (two or four points). This is aperiodic in an odd group (period order must divide its cardinality), so same-coset sparse-block degrees force c0+c1=0. The row root fixes c0=0; all P permutations vanish.

Write f_{i,a},g_{i,a} for the Q permutations on row and column fibers. The matchings at the directions in D give g_{i,a+e}(x)=f_{i,a}(x) for all e∈D. Since D−D generates P (contains 2g_j), all these permutations within a coset equal one f_i. Special blocks with T_j={0,b_j} then force f_i(x+b_j)=f_i(x)+b_j by injectivity; for an exact Haar set T, (f_i,f_i) is a Haar automorphism and hence a translation. Thus f_i is always a Q-translation. The singleton W block links opposite cosets by Q-sum zero, forcing the two translations to be negatives; the row root makes both zero. Exactness follows.

### P=C3 and Q=1

For P=C3 and q≥15 use U={±1}×T, T a Haar set of size t≤(q−6)/2, and W=({0}×Q)∪{(1,0)}. Recover P-fibers directly: same-fiber common-neighbor count ≥2q−2; different P-fibers in the same coset ≤q+t; different cosets ≤4t. The unique incident degree-q and degree-(q−1) blocks per fiber identify the opposite-coset quotient as two connected alternating 6-cycles. A rooted automorphism fixes each coset. The complete and nearly-complete blocks force P translations, cancelled by the sparse P support; the nearly-complete block also gives the singleton relation on Q. From U, the two column permutations for a+1,a−1 agree on the translates b+T, which separate points by aperiodicity. They coincide, independently of a, and the singleton relation forces the same for rows. Haar exactness and the singleton then force trivial root stabilizer. The finite positive cases below cover q<15 except the two obstructions.

For Q=1 and cyclic P the ordinary odd cycle realizes H with sigma=id. For p≥15 use W=A as above and U={±g} for nonzero g, V=P\A. Cosets are recovered since p−2|A|≥7>2|U|; the exact Haar block W fixes the root's entire row coset and opposite column coset pointwise. The other two cosets are then fixed by the aperiodic sparse blocks. The remaining noncyclic order-nine case was excluded above.

### Independent finite certificates

The script [odd-generalized-dihedral-agent14.py](../sims/odd-generalized-dihedral-agent14.py) contains eight explicit U,V choices, independently discovered with seeded random search and now verified deterministically by rooted color refinement. Each certificate checks invariance and looplessness restrictions before constructing the graph. Every vertex becomes uniquely colored, so the rooted part-preserving stabilizer is trivial. This verifies all remaining positive cases with no heuristic automorphism assumption.

## Review conclusion

I checked Agent 13's rank-sensitive Haar construction, aperiodic-support choices, small-P arguments, natural-action classification and obstructions against this independent derivation. His argument works: cyclic odd-prime Haar lifting increases p−2|A| by at least two per step, so preserves the claimed rank bound; his matching and Haar versions force exact translations; his exceptional P=C3 quotient recovers cosets by two distinct large block degrees. The alternative overlap-based threshold above establishes the same conclusion without the lifting proposition, and the classical GRR obstruction independently confirms the order-18 negative case. The independent finite positive certificates all pass. No original-open-problem count increment is warranted: the non-generalized-dihedral part of Question 10.15 is still open, and literature priority for this classification has not been established.
