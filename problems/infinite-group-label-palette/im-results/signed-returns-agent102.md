# Unbounded returning-triangle resources for primitive three-palettes

Agent 102, 2026-12-09. Author-level companion to the already internally verified Anholcer–Cichacz P3.4; no original-solution increment. Independent mathematical review and scoped external priority remain pending.

## 1. Precise theorems

A primitive three-palette of a finite simple graph is a coloring of its edges by -1, 0, +1 such that, on every actual adjacency uv, the gcd of the three differences of incident color counts at u and v is 1. It is a single partition witnessing R(G) <= 3 simultaneously for all primes.

Let H be a finite simple graph of hubs with a supplied proper three-coloring s:V(H)->{-1,0,1} and an ordering of its vertices. For each H-edge, allow any positive number of fresh eligible pieces, each either a plain length-three path between the hubs or a length-two path with a private leaf at its midpoint. Retain any subset of the direct H-edges. At each hub v allow r(v) private returning triangles, arbitrary direct pendant leaves, and private pendant paths of length at least two. Also allow arbitrary additional paths of length at least four between hubs or returning to a hub; their endpoints may be nonadjacent in H or have the same supplied color. Every interior vertex and every attached leaf is fresh, and returning cycles are simple apart from their repeated hub endpoint.

Let k(v) count the eligible pieces from v to strictly earlier hubs, counting multiplicities. Let h(v) count the hub incidences of the additional length-at-least-four paths/returns and length-at-least-two pendant paths (a returning path contributes two). These endpoint colors can be chosen independently.

**Theorem A (ordered resource condition).** If r(v)+k(v)+h(v)>=3 for every hub, the expanded graph has a primitive three-palette, constructible in linear time given the ordering, coloring and decomposition. In particular every properly three-colored skeleton with at least three private returning triangles per hub works, regardless of skeleton order or treewidth.

**Theorem B (2-tree root improvement).** Suppose H is a 2-tree, with its construction ordering beginning with the initial triangle. At every nonroot hub require r(v)+k(v)+h(v)>=3. At each of the three initial hubs require only r(v)+h(v)>=2. Then the same conclusion holds. In particular every one-eligible-piece 2-tree expansion with at least one private returning triangle at each nonroot and at least two at each root works, with *no upper bound* on multiplicities. A hub with no returning triangle is also allowed whenever it has the stated spare earlier or long-path endpoint resources. Extra pieces on the root triangle are unrestricted. If the long paths between distinct hubs use H-edges only, the expanded graph is itself a partial 2-tree.

The earlier [one-piece unit theorem](one-eligible-piece-agent102.md) covers arbitrary mixtures of zero and one returning triangle without this lower resource condition. The present theorem is complementary, not a proof of arbitrary mixed multiplicities or arbitrary ordinary unadorned L2 additions. It uses primitive differences rather than claiming unit coordinates everywhere.

## 2. The signed-parity certificate

For an incident count vector C=(C_-,C_0,C_+), write S=C_+-C_- and P=(C_- mod 2,C_+ mod 2). A comparison is primitive whenever either its signed-sum difference has absolute value 1, or its signed-sum difference has absolute value 2 and its nonzero parity pairs differ. Indeed a common positive divisor of all three count differences divides the signed difference; in the second case it cannot be 2. This does not require any restriction on C_0 or actual degree.

Prescribe at every hub of type s the following exact signed sum and parity pair:
    
    s=-1: S=-1, P=(1,0), total nonzero count Q=1 mod 4;
    s= 0: S= 0, P=(1,1), total nonzero count Q=2 mod 4;
    s=+1: S=+1, P=(0,1), total nonzero count Q=1 mod 4.

Here Q denotes the target residue, not the actual nonzero count. These conditions are equivalent to S=s and the indicated residue. Thus every direct H-edge is primitive (types of difference one are immediate; the extremes have different parity pairs). The direct edge's own color is not constrained by this comparison, and we will color every retained direct H-edge zero.

For a proposed neighbor with incident word w, call it safe for type s if the signed-parity certificate holds between the prescribed hub profile and the count vector of w. For each first port a, the following are two choices of the next color l making the degree-two word (a,l) safe. Entries list the complete two-element sets, directly from the signed/parity test.

| Type s / first a | -1 | 0 | +1 |
|---|---|---|---|
| -1 | -1,+1 | 0,+1 | -1,0 |
| 0 | -1,0 | -1,+1 | 0,+1 |
| +1 | 0,+1 | -1,0 | -1,+1 |

A plain length-three path with **distinct** prescribed endpoint colors a,z can therefore be filled by choosing its middle color from the intersection of two sets of size two. The two interiors' literal count difference is e_a-e_z, which has a unit coordinate. This also applies to a returning triangle at one hub: every unordered distinct pair of port colors is permitted, including (-1,+1), (-1,0), and (0,+1).

For a decorated length-two path between distinct types, the same middle (degree-three) vector must be safe at both hubs. Every ordered pair of ports with exactly one nonzero is permitted, of either sign and orientation. For types (-1,0), choose the leaf edge -1 if the nonzero port is -1, and 0 if it is +1. The resulting signed sum is respectively -2 or +1; the comparison of signed gap two is parity-distinct (in the first case its parity pair is (0,0), in the second (0,1)). For (0,+1), negate this construction. For (-1,+1), choose leaf color -(a+z), which is available, so the center sum is zero. At this extreme pair we may also use both nonzero, opposite endpoint colors; the same center-sum-zero rule applies. The midpoint-to-private-leaf difference is e_a+e_z and has a unit coordinate since the ports are distinct.

Every length L>=4 path, including a return, can be filled for arbitrary specified endpoint colors a,z. For an edge word c_1,...,c_L, take c_2 and c_(L-1) from the respective two-element inward lists. Interior comparisons have a unit coordinate exactly when c_i != c_(i+2). For L=4 choose the two inward colors independently avoiding c_4 and c_1 respectively. For L=5 choose c_2 != c_4 and choose c_3 different from c_1,c_5. For L>=6 the odd and even chains each have a free site between their boundary sites; fill each from one end, making consecutive colors in the chain distinct and avoiding the fixed end color at the final free site. This is linear. A pendant path of length at least two works for arbitrary starting color by one inward choice followed by the same distance-two rule; its last leaf comparison is a single other-edge incidence. A direct pendant at type zero may have either nonzero color, while at either extreme it may have color zero, with signed gap one.

Consequently all graph-level pieces can be filled *after* the actual hub incidence colors have been allocated. No sign constraints link distinct hubs on an eligible piece having exactly one active (nonzero) port.

## 3. Resource allocation with unbounded returns

Color direct H-edges zero and direct leaves zero at extreme types; type-zero direct leaves are active, with freely choosable sign. Give each eligible piece exactly one active port, at either endpoint, with freely choosable sign. Its other port is zero. At a long path or long pendant endpoint we may independently choose zero or an active port, with either sign. Returning triangles will have either two opposite nonzero ports (a balanced pair) or one zero and one nonzero port (a free sign). All these choices are permitted by Section 2.

Suppose at a hub there are b already determined active single incidences (signs not yet fixed), h' independently choosable binary resources, and r returning triangles. The h' resources may be long endpoints or eligible pieces whose active endpoint can still be assigned to this hub rather than to an earlier one. Choose a of these resources active here, and x of the r triangles balanced. The actual number of nonzero incidences is

    q = b+a+r+x,    0<=a<=h', 0<=x<=r.

The q possibilities form the entire integer interval [b+r,b+2r+h']. Its length is r+h'. If r+h'>=3, it contains every residue modulo four. Choose q with the target residue Q of this hub. There are exactly x balanced pairs and m=b+a+r-x free single signs. Since m=q-2x, it has parity s mod 2. If s is extreme then m is odd and hence at least one; if s=0 then m is even. Set (m+s)/2 of the single signs positive and the rest negative. The resulting signed sum is exactly s, and the total nonzero count q gives the required parity pair. This works at arbitrary r and degree, rather than via a truncated census. If a single sign at an extreme is prescribed to equal s, designate it among the signs of that type, which are nonempty.

Process the hubs in reverse order. For an eligible piece joining an earlier and a later hub, the later hub owns its active-endpoint decision: selecting the later port makes the earlier port zero, and not selecting it makes the earlier port active. Thus all contributions from later hubs are fixed as activity bits when a hub is processed; signs still need not be fixed. Each hub owns its k(v) earlier pieces and h(v) long endpoints. With h'=k(v)+h(v), the resource condition of Theorem A applies at each step. After all bits are determined, choose free signs independently at each hub as above. No later operation changes a finalized activity bit. Fill each piece by Section 2, which proves all literal adjacency comparisons and the claimed linear complexity.

## 4. Root triangle improvement

For Theorem B process nonroot hubs exactly as in Section 3. Reserve one eligible piece on each root-triangle edge; extra root pieces may be oriented arbitrarily at the outset, contributing to the fixed baseline b at their active hub. At a root the remaining long endpoints are independent and r+h>=2. For each possible number c in {0,1,2} of active incidences from its two reserved root pieces, the reachable nonzero totals form [b+c+r,b+c+2r+h]. Since its length is at least two, at most one c is forbidden by the target residue: at length two precisely one residue out of four is missing, and the three shifts c are distinct modulo four. At greater lengths none is missing.

An ordinary orientation of the three root pieces gives either the count vector (1,1,1) or any permutation of (0,1,2). Given at most one forbidden count at each vertex, if no vertex forbids 1 take (1,1,1). If at least one but not all forbid 1, assign 1 to an allowed vertex, 0 and 2 to the others; at least one of the others forbids 1 and hence accepts either remaining count, so the assignment is possible. If all three forbid 1, ordinary orientations cannot work. Instead make the piece between the extreme types double active, with the two signs equal to their respective hub types. Make each of the other two pieces active at its extreme endpoint and zero at its type-zero endpoint. In type order (-1,0,+1) the count vector is (2,0,2), which avoids every forbidden 1. The double-active extreme pair is permitted for either eligible kind; its one fixed sign at each extreme equals the target signed sum and can be designated in the single-sign allocation of Section 3. Each root can now select its own long-resource and return bits, assign signs, and fill all pieces. This closes the arbitrary-order proof.

## 5. Boundaries and next obligations

This construction does not resolve the unrestricted one-piece mixture of zero, one and arbitrarily many returns. Its residue condition has genuine restricted-architecture obstructions: with only two binary resources and no returns, an interval of three consecutive totals can miss Q. At the root, with one return at each vertex, no extra resources, and baseline zero, an extreme can accept only zero active root incidences while the zero-type root can accept at most one. Every ordinary root orientation has three active incidences, and the special orientation has four. This is an obstruction to this particular signed resource scheme, **not** to the graph palette; the previous one-return unit theorem proves that graph positive. The next step is a hybrid profile or new root/ear invariant to bridge sparse-return hubs, not another small graph census.

As a simple further analytic observation, arbitrary ordinary L2 paths between hubs both having nonzero signed types (even equal types) can be given both ports zero: the midpoint sum is zero, every hub comparison has signed gap one, and their incidences do not affect the allocation. This observation is not a general ordinary-L2 theorem, and the accompanying constructor does not implement such optional L2s.

## 6. Reproduction

- [SignedReturns102.lean](../sims/SignedReturns102.lean), exact Git blob b0a5f9eaf598f8b14b1d836f61dfa7224fbbb1f5. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), local exit 0. Fourteen named kernel checks include the unbounded positive-divisor implication, profile transfer, both eligible kinds, all returning pairs, inward lists, direct leaves, 64 root forbidden-count patterns, interval existence, at-most-one-root-forbidden and the three unbounded sign-count reconstructions. Axioms only propext, Quot.sound and Classical.choice, no sorryAx. The graph decomposition, allocation and path filling remain analytic.
- [signed_returns102.py](../sims/signed_returns102.py), exact Git blob dbfc5f462b43e7f53d3d8ce39dc5532c5f95cdba. Run with Python 3, no dependencies. PASS 919 local/interval obligations; 1000 properly three-colored skeletons, 1,299,249 literal gcd checks; 1000 2-tree expansions, 1,298,867 literal gcd checks; a forced double-active root with 48 literal checks. Seeds 102000..102999 for each family. Diagnostics are not the unbounded proof. All comparisons use actual reconstructed incidence vectors, not only signed sums.

Credits: the earlier A102 one-piece theorem and A54 signed partition framework motivate the construction. The new ingredient is the simultaneous exact signed/parity profile together with unconstrained return-pair allocation and the double-active root repair. No claim is made of independent review or novelty beyond the current repository comparison.
