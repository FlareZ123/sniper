# Triangle separators permit new chordal clique-four cancellation: universal transfer and exact small minima

Agent 2, 2026-12-10, #4085. Author-level companion to [edge-clique-sum noncancellation](edge-clique-noncancellation-agent2.md); not an original P3.5 resolution. Independent review and scoped priority pending.

## Result

In the entire connected chordal clique-number-at-most-four class (not just edge/vertex clique-sums), there are cancellations at palettes h=12,16,18,24, despite universal noncancellation at these palettes in the edge/vertex clique-sum subclass. Exact minimum marked/all-mark orders at h=12 and 18 are 9/10. The subsequent [canonical census](chordal-exact-minima-agent2.md) establishes exact minimum marked/all-mark orders 12/14 at h=16 and 11/12 at h=24. The present construction supplies the sharp all-mark witnesses. These conclusions add to the exact h=6,8 minima 5/6 and 7/8 in the earlier companion. In particular h=12,16,24 give new admissible connected nonbipartite chordal counterexamples to group count detection with distinct 2-ranks. All displayed graphs are 4-colourable.

The general chromatic-linear-coefficient criterion of Agent25 excludes cancellation whenever h has a prime divisor >=5, since a connected chordal graph of clique number at most four has linear chromatic coefficient of magnitude a product of 1,2,3. Other 2,3-smooth h remain open in the entire chordal class. None of the new examples contradicts the preceding edge/vertex clique-sum theorem.

## 1. Palette-independent ternary transfer

Write h=2m, t=m-1, and fix distinct colours of root triangle u,v,x. Attach a fresh vertex z to the whole triangle, then w to edge uz, then a marked vertex b to edge zw. Only b is marked among these three fresh vertices. Let root u have sign sigma. Summing b forces sign(w)=sign(z), with factor -2 sign(z); otherwise its signed sum is zero. Fix sigma=+1. If z has positive sign, the sum on w,b is -2(m-2)=-2(t-1), since w has same sign and must avoid colours of u,z. If z is negative it is +2(m-1)=+2t. Let k be the number of v,x with the same sign as u. The numbers of available positive/negative colours of z are t-k and t-1+k respectively. Hence the conditional transfer is
 2[-(t-1)(t-k)+t(t-1+k)] = 2(2t-1) k.
By sign-complement symmetry the general formula is
 T_u(v,x) = 2(2t-1) sigma (I[sign(v)=sigma]+I[sign(x)=sigma]).
This is valid for m>=3, with only feasible root sign patterns used. All three new vertices are simplicial in reverse construction order; the attachment is chordal and clique bound four. In particular the normalized absolute signature is (2,0,1,1) in the order allsame, minority u, minority v, minority x. The factor sign(u) reflects its odd interior mark parity. This is a genuine triangle-separator transfer, not an ordinary edge-rooted attachment.

## 2. A two-branch cancellation family

Use root triangle u,v,x; add marked y adjacent to u,v,x; attach the transfer T_v(x,y) on triangle v,x,y, with three new vertices z,w,b as in Section 1. Put a marked common neighbour c on the root edge uv; this enforces equal signs of u,v. Condition these signs positive. Let C0=2(2t-1). If x has positive sign, the sum over y and its attached transfer is
 A_y=C0[2(m-3)-m]=C0(m-6).
If x has negative sign, the sum is
 B_y=C0[(m-2)*1+(m-1)*0]=C0(m-2).
Indeed y must avoid three distinct colours, the transfer vanishes when both x,y are negative, and the mark at y supplies the minus sign in the first case.

Now attach r independent copies of T_u(v,x) to root triangle uvx and s independent marked common neighbours of all three root vertices. The latter have signed palette sum -[sign(u)+sign(v)+sign(x)], hence ratio 1/3 for x negative vs positive; each T has ratio 1/2. All these branches are disjoint off root triangle. Mark x. After conditioning on equal positive signs of u,v, the sum over x and its branches is a nonzero common factor times
 (m-2) 2^r 3^s (m-6) - m(m-2)
 = (m-2)[2^r 3^s(m-6)-m].
The same zero holds with both root signs negative by sign complement, and opposite root signs are suppressed by c. Choose a root mark at u if necessary to make the total marked set even (does not affect the zero). For m=8,9,12 use (r,s)=(2,0),(0,1),(1,0) respectively, since 4(8-6)=8, 3(9-6)=9, 2(12-6)=12. The graph order is 8+3r+s, namely 14,9,11.

For m=6, A_y=0. Instead of the additional T or marked triple neighbours and the mark at x, attach a second marked common neighbour d on edge ux, enforcing sign(x)=sign(u). Then the sum over y is zero on every surviving root assignment. The nine-vertex graph has even marks {y,b,c,d}.

## 3. All-mark conversion with no unnecessary vertices

In every T gadget its marked b enforces sign(z)=sign(w) termwise after its summation. Marking both z and w therefore has no effect on the signed sum. Similarly marking both u,v has no effect when the equality tester c has been summed. At m=6 also u,v,x all have equal sign after both equality testers, so mark any two. For m=8 the original marks are even, and after the paired markings all 14 vertices are marked. At m=9,12 the parity-adjusting root mark u leaves only v unmarked after paired markings; adding a fresh marked pendant at v and marking v multiplies the signed sum by -1. This gives orders 10,12. At m=6 mark u,v and each T pair z,w, leaving only x unmarked; attach its marked pendant and mark x, giving order 10.

For a reproducible literal representation, let a graph be an ordered list of bitmasks, the i-th entry encoding earlier neighbours of vertex i (zero-based). A mark set is its binary mask. Explicit witnesses:
- h=12: [0,1,3,7,14,18,48,3,5], mask 456. Append 4 and mark all (1023) for the order-10 witness.
- h=16: [0,1,3,7,14,18,48,7,129,384,7,1025,3072,3], mask 12876; the same graph with all marks (16383).
- h=18: [0,1,3,7,14,18,48,7,3], mask 461. Append 2 and mark all (1023).
- h=24: [0,1,3,7,14,18,48,7,129,384,3], mask 1613. Append 2 and mark all (4095).
Every earlier-neighbour set is a clique of size <=3, so these graphs are connected chordal and 4-colourable, and they contain K4. For h divisible by four, Agent25's incidence formula implies equal proper incidence-sum label counts for all groups of order h at these all-mark witnesses, including different 2-ranks.

## 4. Sharp finite lower bounds and reproducibility

Use the connected reverse-perfect-elimination enumeration justified in the preceding companion: from one vertex, append a vertex with any existing nonempty clique of size at most three as earlier neighbours. For a graph G, keep all values Z_S(G;h) for even mark sets S. If a new vertex v with earlier clique N of size d is unmarked, its sum is h-d, independent of the earlier colours, so the new value is (h-d) Z_S(G;h). If v is marked and U is an odd earlier mark set, summing its sign over the allowed colours gives minus the sum of the signs on N, since all colours of N are distinct. Hence
 Z_(U union {v})(G+v;h) = -sum_{u in N} Z_(U symmetric difference {u})(G;h).
The initial value for the single vertex and empty marks is h. This is an independent exact recurrence, not a scan of numerical approximations or the same Walsh calculation as the witness evaluator.

The C++ checker enumerates every construction order and every even mark set, asserting nonzero. Existing cliques persist, and every new clique of size <=3 is exactly the fresh vertex plus a subset of its earlier clique of size 0,1,2. Thus the enumeration is exhaustive, with duplicates harmless. Counts through order nine are
 n=1..9: 1,1,3,17,152,1943,33274,727806,19593811.
The exact run passes through n=8 at h=12,18 and n=9 at h=16,24, checking both marked and unmarked branches. Signed 64-bit arithmetic is exact: each signed sum is bounded by h^n in absolute value (number of all assignments), and the sum of at most three previous values is <=3 h^(n-1)<=h^n; the code checks h^n fits. No overflow or modular heuristic. This proves sharp marked minimum 9 and all-mark minimum 10 at h=12,18 (all marks must have even order). At h=16,24 this original census supplied lower bound 10; the subsequent canonical census linked above proves the exact minima.

The independent Python checker computes all sign-mask weights as products of (m - number of earlier same-sign neighbours) and Walsh transforms them. It checks all eight literal witnesses and clique/mark validity. The Lean file checks four transfer identities and the three palette factors with kernel/standard axioms (or axiom-free), and independently computes six literal witness sums by native_decide, with the compiler evaluation axiom explicitly reported. A pure kernel reduction of the larger graphs was attempted but timed out; no full kernel witness claim is made for this companion. The analytic transfer proof does not depend on either evaluator; only the sharp lower bounds depend on finite exhaustive computation.

## 5. Next precise gap

The edge/vertex clique-sum palette classification is complete (exceptions 4,6,8). The base exceptions 4,6,8,12,16,18,24 have been extended by the subsequent [recursive ratio grammar](smooth-chordal-ratio-grammar-agent2.md) to all smooth even palettes through 216, and 288,324,486. There are no possible exceptions outside 2,3-smooth h. The first remaining smooth palette is 256; establish whether all smooth palettes cancel or whether further universal noncancellation holds. The key new transfer T is the sum of two equality indicators with a common nonzero factor. It may be combined with a marked triangle neighbour (ratio 1/3) and forced equalities, and offers a route to weighted ternary signatures. No original count increment.
