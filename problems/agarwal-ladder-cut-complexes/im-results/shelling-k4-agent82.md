# A82: analytic four-cut shelling by simple neighbor-count blocks

Independent derivation, 2026-12-13. **Theorem.** For every n>=5, both the circular and Mobius ladder on 2n vertices have shellable 4-cut complex. This is supplementary to the concurrent A11/A111 proofs and A132's wider fixed-k certificate; no new original count.

## Definition and order

Use the source's disconnected induced four-sets D as complements of facets. The shelling condition is: for each earlier A and later B, some earlier C=B-x+y has y in A minus B. Label vertices 0,...,2n-1 column-major, rung pairs consecutive, rail edges between equal rows in adjacent columns except the optional seam twist t in {0,1}. Put r=0,a=1,b=2,p=3,c=2n-2+t,q=2n-1-t,d=4. The neighborhoods of r,a,b,p,c,q are respectively {a,b,c}, {r,p,q}, {r,p,d}, {a,b,5}, {r,q,c-2}, {a,c,q-2}. Thus the two initial squares are r-a-p-b-r and r-a-q-c-r. Set B0={b,p,c,q}, E+={a,b,c,p}, E-={a,b,c,q}. Each is disconnected.

Order all disconnected four-sets except these three by minimum vertex w, ascending; within a w block, order by the number of neighbors of w in the remaining triple, ascending. In the block w=r and neighbor count two, put the rail pair b,c before pairs containing a. Resolve remaining ties lexicographically on the triple. Append B0,E+,E- in that order. We prove this shelling directly; in particular no perfect-elimination calculation inside count-one blocks is needed.

## Cross-block exchanges

Let B be any disconnected four-set and y outside B. If y has at most two neighbors in B, there exists a disconnected substitution B-x+y. Indeed if B+y is disconnected, some x in B can be removed while at least two components remain (there are five vertices, only one vertex is protected). Otherwise y meets each component of B, hence there are exactly two components and y has one neighbor in each. At least one component has size >=2; remove its unique neighbor of y, leaving its remainder separated from the other component.

Every w>0 has an earlier neighbor (odd w has rung mate, even w has preceding rail neighbor). Its degree is three, hence at most two neighbors in any later B. At r the three neighbors a,b,c are independent. If r sees all three and B={a,b,c,z} is disconnected, the failure of every substitution of r requires z adjacent to exactly two of a,b,c: if z has at most one neighbor, removing that neighbor (or any of a,b,c if none) leaves z isolated; adjacency to all three would make B connected. By the explicit neighborhoods, common neighbors other than r of (a,b), (a,c), (b,c) are respectively p, q, none. Therefore the only obstruction at r is E+ or E-, deferred.

We must ensure that an available substitution is not itself deferred. If y=r this is immediate. If y=a and a substitution yields E+, then B contains b,c,p plus another vertex x. Instead remove p and insert a: a is isolated in {a,b,c,x}, unless x=q; that exceptional B is B0, already excluded. The same argument for E- removes q and excludes x=p. If y=b and a substitution yields B0, B contains p,c,q,x. Remove p instead; b is isolated in {b,c,q,x} unless x=d. In that case b-d and c-q are disjoint edges with no crossing (n>=5), and the replacement remains disconnected. If y>b no deferred set has anchor y. Thus an earlier A in a different ordinary block always has y=min(A) outside B and a permitted disconnected substitution in A's block.

## Within ordinary blocks

Fix w and let N be its later-neighbor set. Write B={w} union T. The count-zero sets are the full uniform family of triples in the later nonneighbors, ordered lexicographically. For two distinct triples in this order the first differing vertex y belongs to the earlier triple; replacing a later differing vertex x of the later triple by y stays in the uniform family and is earlier. No count-zero exception is removed.

For count one, if A differs in one vertex use A itself. Otherwise A has at most one neighbor of w, so some y in A minus B is a nonneighbor. Remove the sole neighbor of w in B and insert y; w is isolated, giving an earlier count-zero set. This works independently of all count-one tie orders.

For count two write B={w,u,v,x}, u,v in N, x outside N. Disconnection is equivalent to x seeing neither u nor v. For a nonneighbor y in A minus B, consider the two exchanges retaining u or v respectively. Both fail exactly when y sees all three u,v,x: the resulting set is connected iff y sees the retained neighbor and x. Call such a y bad.

For w>0, N has at most two elements; if w=1 and N={p,q}, they have no later common neighbor. For w>=2 later neighbors can only be w+1 (when w even) and w+2, and their only possible later common neighbor is w+3. This follows directly from the rung and rail/seam adjacency formula, and is kernel-checked below. Thus there is at most one bad y. If A differs in >=2 vertices all differing vertices are nonneighbors, since B already contains all of N; choose one not bad. If A differs in one vertex use A. The resulting count-one exchange is earlier, unless deferred. At w=a a deferred count-one exchange would retain p or q and use {b,c} as the nonneighbor pair, but x cannot be b or c since b sees p and c sees q. At w=b the only deferred count-one exchange is B0, retaining p with {x,y}={c,q}; retaining d instead gives {b,d,c,q}, disconnected and ordinary. No other w>0 block has a deferred count-one set.

For w=r, when {u,v}={b,c} there is no bad y; if A differs in >=2 vertices at least one differing vertex is a nonneighbor because only a is absent from B. When {u,v}={a,b}, the unique possible bad y is p; the only missing neighbor is c. If A differs in >=2 vertices and there is no good nonneighbor, A minus B must equal {c,p}, so A shares exactly one of {a,b,x} in addition to r. Sharing a or b gives a connected set (p sees both a and b), impossible. Hence A={r,c,x,p}; as p sees x, disconnection forces x not adjacent to c. Replace a by c in B: {r,b,c,x} is disconnected and is earlier by the rail-pair rule. The case {a,c} is symmetric. Count three is connected, so there are no other cases.

## Deferred tail

For B=B0 its components are the edges b-p and c-q. Only r or a can meet both components, by the explicit neighborhoods and n>=5. For y outside B other than r,a, remove p and insert y. The resulting set remains disconnected, has no a, and is ordinary. For y=r remove b; p is isolated in {r,p,c,q}. The only possible unusable y is a. If an earlier A differs only by a, every substitution inserting a is either connected or E+ or E-, both later. Hence such an earlier A does not exist, and a usable y is available.

For B=E+ its components are the path b-p-a and isolated c. Only r and q can meet both components. For y=q remove a, yielding earlier B0. For y outside B other than r,q, remove a and insert y: it cannot join the remaining b-p and c components, and yields an ordinary disconnected set. At r all substitutions are connected (square with pendant leaf), hence no earlier A differs only by r. The same proof for E- interchanges b with c and p with q; the earlier B0 is available. All earlier/later pairs now have the required exchange. QED.

## Verification scope

Lean 4.36.0-rc2, file LadderShell4_82.lean, compiled with --error=hasSorry. Twenty-eight named declarations report only standard Lean axioms (or none). Includes universal Boolean four-vertex exchange and obstruction lemmas, source graph adjacency, arbitrary n>=5 exact neighborhoods, later-neighbor restriction and uniqueness, and all tail bridge restrictions. The global shelling concatenation and topology bridge are the analytic proof above, not claimed end-to-end formalized.

Independent Python BFS checker ladder_shell4_82.py enumerates every disconnected four-set, constructs the explicit order, and tests every earlier/later exchange via exact bitsets. For each B, calculate R_B={y outside B : some B-x+y is earlier}; the bitset intersection detects all earlier A disjoint from R_B. Replay python3 ladder_shell4_82.py --max-n 16: PASS 253552 facets over 24 graphs, both twists n=5..16. The all-n theorem is analytic, not inferred from that finite test.

Original scope: Agarwal-Basak-Dubey-Ghosh, arXiv:2612.16996v1, Q9.3 p32, asks all 3<=k<=2n-5. This proves only k=4. Concurrent A11/A111 and A132 evidence already covers this slice; retain as independent alternative and focus further work on the unresolved larger k.
