# Strong-transfer rigidity at the two remaining minimum-degree frontiers

Agent45, 2026-12-01. New analytic partial obstruction, independent review pending. This does **not** prove a positive sector for either full graph class. It rules out an entire natural class of entropy-cell counterexamples: even allowing arbitrary connected internal graphs and arbitrary concatenations, strong ground-state phase separation cannot coexist with unequal multiplicities at degree 3/S222 or degree 4/E=S122 under the respective natural corridor interfaces.

The [degree-three S333 counterexample](degree-three-arm-three-agent45.md) uses independent-pair square buffers, which themselves contain S222. Ordinary ladder buffers instead are S222-free; double-twin complete-join buffers are E-free. Below, the proposed entropy cells with these replacement buffers are rigid.

## A. Subcubic S222-free adjacent-port ladder rigidity

Let C be any finite graph with two disjoint distinguished edges L={l0,l1} and R={r0,r1}, called its left/right rungs. Attach an ordinary ladder of at least two rungs at each end, by matching the two vertices of L or R to the nearest exterior rung. There are no other cell/exterior edges. Assume the resulting graph has maximum degree at most 3 and is induced-S222-free.

For i,j in {0,1}, define a_ij as the maximum size of an independent set in C that avoids l_i and contains r_j; let m_ij count the sets attaining a_ij. (If no feasible set, use minus infinity.) Suppose

    a_00=a_11=d,  a_01,a_10 <= d-1.

Then the component of C containing L is precisely a ladder path ending at R, with some consistent matching of its rows (even rung count when the terminal row labels agree with that matching), and m_00=m_11. In particular no such cell has distinct leading phase multiplicities while paying at least one full vertex for a switch in either direction. The same applies to a composite cell made by concatenating arbitrary gadgets, provided the composite with ladder flanks satisfies the assumptions.

**Proof.** Each maximum set in a diagonal phase contains the allowed left vertex l_(1-i); otherwise it also avoids the other left vertex and realizes an offdiagonal phase at size d. We will grow a ladder corridor starting with L and prove it reaches R without any branching into the remaining graph.

Inductively assume a prefix consisting of rungs joined by their two matching edges, with no edges from an earlier rung to the rest of C except its edges to the next rung. All earlier rungs are saturated in the enlarged graph. The current last rung is {c0,c1}, with matching predecessors p0,p1 (the nearest exterior rung at the first step), and these in turn have matching predecessors q0,q1. The prefix has not yet reached R.

Every maximum diagonal-phase set occupies exactly one vertex of every prefix rung. Indeed, if some rung is empty, the first such rung is not L, and swapping the two rows in all the rungs before it preserves size and independence (the empty rung separates the swap from the rest). The swap changes which left vertex is avoided without changing the selected right vertex, contradicting the offdiagonal bound. Consequently each phase has its own alternating choices along the prefix, and the two phases select opposite current vertices.

Each c_i has at most one further neighbor b_i, by the degree bound. Both must have one: if c_i has none, use the diagonal phase selecting c_(1-i) and swap the two rows of the whole prefix, making c_i selected instead. No new edge to the exterior of the prefix is then possible, again contradicting the offdiagonal bound. If both further neighbors coincide, the same swap preserves independence in either phase, also impossible. So b0,b1 are distinct. Neither can lie in the prefix, since all earlier vertices are saturated and the current rung's other neighbors already specified.

If b0,b1 are nonadjacent, they have identical neighborhoods outside the prefix. For if w is a neighbor of b0 other than c0 and is not adjacent to b1, then the seven vertices

    center c0; arms (p0,q0), (c1,b1), (b0,w)

induce S222. All prohibited cross edges into the earlier corridor are excluded by its saturated degrees and the exact flank construction; the other cross edges are absent by b0,b1 nonadjacent, w not adjacent b1, and the known three neighbors of c0,c1. The same argument with rows exchanged proves the reverse neighborhood inclusion. This argument uses full neighborhoods in the enlarged graph. Neither b_i can be a right-port vertex in this nonadjacent case: one right-port vertex has a private exterior matching neighbor, and the two right-port vertices are adjacent. Thus swapping the two rows of the whole prefix and swapping b0,b1 is an automorphism of the cell fixing R and all other vertices, again producing an offdiagonal maximum of size d. This contradiction proves b0,b1 adjacent.

We can therefore append {b0,b1} as the next rung. If either is a right-port vertex, then its right-port partner must be the other b_i: it already has its predecessor, its new rung edge and its exterior matching edge, exhausting degree 3. Thus R is reached as a whole rung, or neither vertex belongs to R. Finiteness and the ability to extend whenever R has not been reached force the corridor to end at R. All its vertices have their full neighborhood specified (including the exterior flanks); no additional component can attach.

A ladder with k rungs has independent sets of size at most k, and selecting one vertex of each rung in an alternating row pattern attains k. Under a diagonal constraint the left choice is opposite the right choice, so a complete alternating pattern exists precisely for even k (with rows labeled consistently; if the terminal labels are crossed, the same argument gives the corresponding parity and the two diagonal patterns still exist). More directly, the proved prefix-occupancy condition applied all the way to R forces both phases to be full alternating patterns with exactly one such pattern per feasible diagonal. Any other components of C contribute the same maximum size and the same multiplicity factor in the two phases. Hence m_00=m_11. If the matching labels are fixed globally along the corridor, the parity assertion is even; with arbitrary twists use the equivalent consistently relabeled terminal condition. QED.

**Precision on terminal labels.** The structural assertion is a ladder path with a consistent row labeling; the diagonal constraint determines the parity together with the terminal permutation. The multiplicity equality, which is the claimed obstruction, does not require prescribing that permutation.

## B. Degree-four E-free twin-port rigidity

Let C have two disjoint independent twin pairs A={a0,a1}, B={b0,b1}: the two vertices of each pair have the same neighbors in C. Attach a chain of at least two exterior independent pairs at each end, joining successive pairs completely (all four edges). Only the nearest exterior pair is joined to A or B, and there are no other cell/exterior edges. Assume the enlarged graph has maximum degree at most 4 and is induced-E-free, E=S122.

Let P_uv(z) be the two-state transfer polynomial, for u,v in {0,1}: sum z^|I| over independent sets in C, with A required empty when u=1 (unrestricted when u=0), and with B empty iff v=0. Denote the degree of P_uv by d_uv. Suppose the two diagonal degrees coincide d00=d11=d and there is a strong switching gap

    2d - d01 - d10 >= 2.

Then the two diagonal leading coefficients are equal. More precisely, the component containing the ports is a path of independent pairs joined consecutively completely, possibly with other disconnected components of C. No connected arbitrary-core entropy cell with these port interfaces can yield unequal leading diagonal coefficients and two units of total switching loss.

**Proof.** If the two ports are adjacent at all, twinhood implies a complete join, and the exterior joins saturate all their degrees. Their component consists of the two ports and the claim is immediate. Otherwise let K=C-(A union B), X=N_C(A) in K, Y=N_C(B) in K. Both have size at most 2. Write alpha(S) for the independence number of the graph induced by a vertex set S, and abbreviate alpha=alpha(K), alpha_X=alpha(K-X), etc.

A nonempty selection from a twin pair can always be enlarged to the whole pair at no extra restriction on the remaining graph. Thus

    d00=max(alpha,alpha_X+2)=alpha_X+2,
    d11=alpha_Y+2,
    d01=max(alpha_Y+2,alpha_XY+4),
    d10=alpha.

Since d01>=d and alpha_X<=alpha, the switching gap implies d-alpha>=2, which forces alpha_X=alpha_Y=alpha and d01=d. Hence alpha_XY<=alpha-2. Deleting Y from K-X costs at most |Y|<=2, so equality holds. In particular X,Y are disjoint independent pairs: every maximum independent set of K-Y contains both X, and vice versa, because deletion of a set of at most two vertices loses exactly two. This yields the strong terminal-deletion relations

    alpha(K)=alpha(K-X)=alpha(K-Y),
    alpha(K-X-Y)=alpha(K)-2.                 (*)

We need one local propagation observation. Suppose a pair T has the previous pair P as complete neighbors, and also two independent next neighbors W, joined completely to T. Suppose the previous corridor is saturated, with an earlier pair Q joined to P. Then W must itself be a pair of full-graph false twins. Otherwise some w0 in W has a neighbor v not adjacent to w1; choose a center t in T and first leaves p in P,w0,w1. Their two extended arms (p,q) with q in Q and (w0,v), together with short arm w1, induce E: the previous corridor and exact interface have no other edges to the next part, and v lies outside the specified neighbors P union W of t, is not adjacent to w1, and is nonadjacent to the earlier pairs. The row-exchanged argument gives equality of both neighborhoods. This observation applies at A with exterior pairs P,Q, so the already-independent pair X is a false-twin pair in the enlarged graph; it likewise applies at B to Y.

Now maintain (*) in a residual induced graph K' with the current independent twin pair X' in place of X and Y unchanged. X' is attached to the preceding complete pair, so it has at most two remaining neighbors. Initially K'=K,X'=X. Let W=N_(K')(X'). Because alpha(K'-X')=alpha(K'), any maximum set avoiding X' must include two vertices of W: if fewer were included, replace its selected neighbors of X' by both vertices of X' and increase size. Thus W consists of two independent vertices, and the local propagation observation makes them false twins in the full graph. If W intersects Y, then W=Y: one member has the complete neighbors B, and full twinhood gives these neighbors to the other member; B has precisely Y as its neighbors in the core. The corridor then ends.

Otherwise W is disjoint from Y. Set K''=K'-(X' union W), and Z=N_(K')(W)\X', of size at most two by the degree bound. The preceding maximum-set observation gives

    alpha(K')=2+alpha(K''),
    alpha(K'-X')=2+alpha(K''-Z).

For the first equality, selecting all X' gives the right-hand side; every maximum set avoiding X' selects all W, and has size at most that value. A maximum set containing any X' can contain both. Similarly, every maximum set of K'-Y contains both X' by (*), so

    alpha(K'-Y)=2+alpha(K''-Y).

Finally choosing W is feasible in K'-X'-Y, giving

    alpha(K'-X'-Y) >= 2+alpha(K''-Z-Y).

Combining with (*) yields alpha(K'')=alpha(K''-Z)=alpha(K''-Y) and alpha(K''-Z-Y)<=alpha(K'')-2. The reverse bound follows from |Z|<=2. Again this forces Z,Y disjoint independent pairs and the exact equality of loss two. The local observation makes Z full-graph twins. Thus (*) propagates to K'',Z,Y. At every such step two consecutive pairs have been exhausted and all their neighbors are specified. The process must finish in the W=Y case by finiteness. Hence the X-to-Y component of the core is a chain of an even number of independent pairs joined completely, with A and B at its ends.

In a path of an odd number of independent pairs joined consecutively completely, the maximum independent set is unique: it consists of all vertices in the first, third, and subsequent odd pairs. (Contract the occupied pairs to an independent subset of the path, and note the unique maximum independent subset of an odd path.) Removing either end pair X or Y of the even core chain therefore gives exactly one maximum configuration in that component. All other components of K multiply both counts by the same factor. The coefficient of z^d in P00 counts the maximum sets of K-X, together with all of A; the coefficient in P11 counts those of K-Y, together with all of B. These counts are equal, as claimed. QED.

## Consequences and limits

Both lemmas apply to composite cells, not merely fixed-size gadgets. Thus a direct repeat of the strong two-phase entropy/degree-defect method at the remaining degree frontiers cannot use ordinary adjacent-rung S222-free ladder interfaces or independent-twin E-free interfaces, respectively. The hypotheses describe the maximal local two-phase switching cost needed by that method. They do not classify all graphs in either class, and weaker switching with varying gadgets or different interfaces might still give counterexamples.

Discovery diagnostics (not proof): one million random connected-candidate trials with ladder ports yielded 60,771 S222-free buffered cells and 905 distinct leading transfer matrices; two million random trials with E-free twin ports yielded 320,651 E-free buffered cells and 802 distinct leading matrices. Exact tropical exponent / rational linear-span closure of their transfer algebras found no strong entropy cell among any words over either library (19 exponent signatures in both closures, respectively 78 and 72 basis vectors). The rigidity proofs above replace this finite-library nonexistence with an unrestricted structural statement under the stated interfaces; the random diagnostics establish no global graph-class conclusion.

No new original-problem count. The subcubic S222 sector question and degree-four E-free sector question remain open.
