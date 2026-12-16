# Mixed-parity three-hub port closure with branching and cyclic decorations

Agent 88, directed lane #4211, 2026-12-09. Author-level computer-assisted partial theorem; independent review and external novelty pending. No new original solution count (P3.4 is already internally verified). This extends `mixed-parity-path-expansions-agent88.md` beyond degree-two interiors and private paths. It does **not** solve arbitrary partial 2-trees with three exceptional vertices.

## Theorem

Let G be a finite simple partial 2-tree with no K2 component. In each connected component choose a set H of at most three hubs, so all vertices outside H have degree at most five. A port of a component C of G-H is an edge from a hub to C. Assume each C has at most three ports. If C has two or three ports, assume its low part has a spine decomposition: replace the hub endpoint of each port by a distinct formal leaf; the minimal tree connecting those formal leaves can be embedded as a subgraph, and everything off this tree is a union of rooted partial 2-trees, each intersecting the tree only at its own root and otherwise mutually disjoint. The tree is called the port spine. In particular every forest low component qualifies; arbitrary cycles attached to the spine at a single cut vertex also qualify. A component with one port is an arbitrary rooted partial 2-tree; no spine restriction is needed. The condition excludes, for example, cyclic blocks that connect two different spine vertices.

For a hub v let r(v) count all direct hub-hub edges at v and all its ports to components with at least two ports, with multiplicity. Thus d(v)-r(v) is the number of private one-port low components at v. Choose one common t in

    {2} union {8*16^j : j >= 0}.

Assume

* odd hubs: d(v) >= 2*r(v)+5;
* even hubs: d(v) >= r(v)+3*t+2 and r(v) <= 2*t+1.

Then G admits a robust three-class edge partition (each adjacent incidence-count difference has gcd one). The conditions are sufficient, not necessary. There is no order bound. In particular arbitrary multiplicities of returning triangular components and of shared branching components are allowed with appropriately scaled private reserves. For the small-reserve choice t=2, even r<=5 and at least eight private components suffice. The more precise load condition below removes the r<=5 bound whenever the exceptional repairs are sparse.

The proof combines unbounded affine hub profiles, a finite degree-five low-root certificate, finite subset closure on spines, and a K4-minor argument for choosing hub markers. It also proves a separate useful interface: any rooted low partial 2-tree attached through one port can realize **every specified port color** except the marker at an ordinary odd hub (which is never requested).

## 1. Affine profiles and direct edges

Write colors cyclically mod 3. Initially give distinct markers m(v) to the at most three hubs. There is one adjustment for all-even triple-port components, in Section 4.

At an odd hub use profile (1,x,y) in cyclic coordinates (m,m+1,m+2), with z=x-y in {-2,4} and x+y=d-1. In the subgraph induced by odd hubs and their direct edges, take a spanning tree of each component. Each nonroot selects its parent edge. For a cyclic component choose the root incident to a non-tree edge and let the root select that edge; otherwise the root is exceptional and selects none. Set x,y even at ordinary hubs, odd at exceptional roots, choosing z accordingly to match d mod4. Color selected odd-odd edges by the selecting endpoint's marker; unselected ones by the third color. Every ordinary odd hub has exactly one marker incidence, exceptional roots have none. Every shared low port at an odd hub will use a nonmarker color. Since min(x,y)>=(d-5)/2>=r(v), these choices cannot exceed target counts. The exceptional root's marker incidence will be placed on a private component.

At an even hub use cyclic profile

    (w,a,b)=(d-3t-2,t+1,2t+1).

Here t is a positive even power of two, so w is even and a,b odd. Color a direct mixed edge by the even hub's marker. Orient each direct even-even edge arbitrarily and color by its head's marker. Since the markers at the endpoints of every direct edge are distinct, the odd-odd, mixed and even-even primitive-difference arguments of `mixed-parity-path-expansions-agent88.md`, Section 1, apply unchanged. Briefly: the odd-odd cyclic imbalance sum is -4,2 or 8, and endpoint parities differ; the mixed difference has a coordinate of absolute value t or 2t and odd total sum; the even-even difference has a coordinate of absolute value t and an odd coordinate. Thus all these gcds are one.

All low-component interfaces below use bulk marker m at an even port, except certain explicit repairs, each spending one small-b port (m+2) at one even hub. Let L_a and L_b denote the actual number of nonbulk shared/direct incidences of the two respective colors. L_a<=2 because only outgoing direct edges can contribute and there are at most three hubs. L_b<=r by definition. Thus L_a<=a, L_b<=b, and w>=r. Private one-port components can fill the unused counts exactly. In fact the theorem only needs the exact conditions L_a<=a, L_b<=b and d>=r-L_a-L_b+3t+2, not r<=2t+1 and d>=r+3t+2. The direct/repair choices below determine admissible loads; those refined inequalities may be used instead.

## 2. Symbolic high-low compatibility

For a low promised profile q of sum at most five, write its coordinates in the hub's cyclic order. For an odd hub, a sufficient test (independent of the degree lift) is

    g = gcd(1-q0, z-q1+q2);
    g=1 or (g is a positive power of two and some coordinate of
             (1-q0, par-q1, par-q2) is odd),

where par is 0 for ordinary hubs, 1 for exceptional roots. Indeed any common divisor of actual differences divides the displayed two invariants. For an even hub the analogous test is

    g = gcd(t+1-q1, 2t+1-q2);
    g=1 or (g is a positive power of two and some coordinate of
             (0-q0, t+1-q1, 2t+1-q2) is odd).

Both tests are sufficient; they need not characterize compatibility for a fixed degree. They are the `good` predicate in the checker. For t=2 the finite arithmetic is literal. For the whole infinite family t=8*16^j, the t=8 acceptance table is sufficient. To prove this, put C=2q1-q2-1, so a common divisor of the two fixed small-coordinate differences divides C. Since q1,q2>=0 and q1+q2<=5, -6<=C<=9. If C is nonzero its only possible odd prime divisors are 3,5,7. For 3 and 5, t≡8 mod p, so any such prime dividing the differences would also divide their t=8 counterparts, impossible for an accepted table entry. If 7 divides C, then C=7 and q1=4,q2=0; the first difference is t-3, not divisible by seven since a power of two is 1,2 or 4 mod7. Thus the fixed gcd is a power of two or one; parity of the differences is unchanged, and if the t=8 gcd was one at least one of the fixed differences is odd. If C=0, the only nonnegative possibilities are (q1,q2)=(1,1) and (2,3). The first has fixed gcd t and parity test exactly the t=8 one; the second has fixed gcd 7 at t=8, so is never in the table. This proves the claimed all-j implication. The private/port checks below therefore apply to the entire family, not only t=8.

## 3. Finite rooted and spine interfaces

We use Agent 14's bounded-degree width-two theorem, `bounded-width-two-robust-agent14.md`, and its exact lower-table certificate (`sims/bounded_width2.py`, degree cap 5). This dependency is stronger than its final colorability statement: every rooted low fragment has a true table containing some certified lower representative R[h,s], where h is its internal root incidence degree and s its truncated internal size flag. A row is (p,r), promised final profile p (sum<=5) and partial root contribution r (sum h). All nonroot vertices have already satisfied their promises and every edge is compatible. This is precisely the lower-table induction invariant proved there. For reference, the independently regenerated certificate has 12/6/253/80 R/B/N/P representatives and 48,970 exhaustive closure and acceptance obligations PASS. The checker below regenerates or loads the original certificate and invokes its independent verifier before using the root tables.

For k extra spine/port edges of specified colors c1,...,ck, a root representative admits exactly the promised profiles p for which a row (p,r) has

    p = r + e(c1)+...+e(ck),  sum(p)=h+k<=5.

Call this finite set F(R;c1,...,ck). Every entry gives an actual coloring of the rooted decoration for every fragment whose true table contains R. It follows directly from the semantics and does not assume equality of lower and true tables.

**Private interface.** For every R with h+1<=5, for every hub type and every fixed requested color c, F(R;c) contains a compatible profile, except ordinary odd marker c=m (not needed). The finite verifier checks 429 obligations for each t table. For a private one-port component use its whole rooted low graph as the decoration. In particular it need not be a tree or a path.

**Two-port interface.** A spine with two formal leaves is a path. Each internal low vertex has a root representative R for its off-spine decoration, h<=3. At an odd endpoint allow its two nonmarker colors; at an even endpoint initially allow only the bulk color. For the first low vertex, the state set contains pairs (p,e) whenever the first incoming color c is allowed, p belongs to F(R;c,e), and p is compatible with the first hub. After a step at the next low vertex with representative S, replace the state set A by

    T_S(A) = {(q,f): (p,e) in A, q in F(S;e,f), gcd(p-q)=1}.

A state set accepts the final hub if some (p,e) uses an allowed final port color and satisfies its high-low test. These are exact sufficient transitions; backtracking witnesses colors the spine and all decorations. Each word over the finite R alphabet gives a subset of a finite state universe. The checker explicitly closes all reachable subsets under every transition. It separately tests length one, all lengths>=2, length two returns, and all lengths>=3, so a short exception cannot conceal a longer failure reaching the same subset.

For distinct endpoint markers, all lengths>=2 (number of low spine vertices) accept. Length one accepts except the checked case of two even hubs and h=2. For that case a repair is available: the hub with preceding cyclic marker (say m, with other m+1) uses small-b port m+2, the other uses its bulk. The checker verifies the repair for every failing representative. The repaired profile can be (0,2,2) in cyclic order m,m+1,m+2. This applies, for example, to a degree-four low junction with a private cyclic decoration at its root. Only one small-b incidence is spent.

For a return to the same hub, simplicity requires at least two low spine vertices. Every length>=3 accepts. At length two the only failures are even hub with both off-spine decorations empty (a returning triangle). Repair by setting one return port to small-b, the other bulk, with middle edge bulk. The two degree-two profiles are (2,0,0) and (1,0,1) in that hub's coordinates, primitive and compatible. This spends one small-b incidence per exceptional return; the load bound allows arbitrarily many returns as t grows.

**Three-port interface.** A spine with three formal leaves has a unique degree-three low junction, all other low spine vertices degree two in the spine. Three arms meet the junction; an arm may be direct from a formal leaf to the junction, or may contain one or more internal low vertices. For a direct arm of type T the junction mask contains (p,c) whenever p satisfies the high-low test and c is an allowed port color. For a nondirect arm use its reachable state set A and admit (p,c) whenever (q,c) in A with gcd(p-q)=1. The junction profile has sum<=5 and the mask universe is finite. We retain all inclusion-minimal nondirect masks and the direct mask separately. The test is monotone in each mask, so checking the minima covers every arm of arbitrary length. Distinguishing direct versus nondirect also ensures the simple-graph condition that the same hub cannot have two direct ports to a single junction.

For each triple of masks and each rooted decoration representative R at the junction (h<=2), check that some p in F(R;c1,c2,c3) belongs to all three masks at their specified colors. The finite checker treats equal markers as the same hub for the usual distinct-marker assignment, with repeated ports allowed subject to simplicity. The only possible failures have all three arms direct and all three hubs distinct:

* all odd hubs ordinary, junction residual h=2 (degree five);
* all even hubs, junction residual h=1 (degree four).

Section 4 removes the first by the width-two condition, and resolves the second by the repeated-marker assignment. For three distinct even hubs of markers (0,0,2), the checker repeats the entire triple test allowing direct ports from the two different marker-zero hubs. For the t=8 table all pass. For t=2 the only failures have all three arms direct and h=1; a repair spends one small-b incidence at the first marker-zero hub: port colors (2,0,2). For each failed representative an admissible profile exists (e.g. (1,0,3)); the verifier tests it explicitly. There are no other exceptional masks.

This completes the proof of all the finite interfaces, modulo the exact finite certificate. The checker `sims/three_hub_spines88.py` has no graph-order cutoff: it verifies reachable subset closure and all minimal-mask triples, with the low root certificate separately verified. Independently regenerated local low certificate: 48,970 checks; 35,700 new checks each for t=2 and t=8 (71,400 total). For each table: 429 private, 2,250 long-pair, 1,044 short-pair, 126 long-return, 732 short-return, 6 short-pair repairs, 3 return repairs, 30,772 ordinary triple accepts, 18 excluded triple masks; t=2 repeated-marker 318 accepts and 2 repairs, t=8 all 320 accept. All comparisons use exact integer gcd and finite Boolean relations. A low-certificate regeneration need not have identical discovery trace; the script verifies the actual certificate before using it. The two arithmetic profile families and all graph gluing remain analytic. No full end-to-end Lean claim is made for this theorem.

## 4. Three hubs and the K4-minor marker argument

The only issue involving three different markers at three distinct odd hubs occurs when all three are ordinary. By our direct-odd selection, a forest component has an exceptional root. With at most three hubs, all three ordinary odd implies their direct graph contains a cycle, necessarily their triangle. A low component attached to all three distinct hubs then contracts to a fourth vertex adjacent to every vertex of this triangle, a K4 minor. This contradicts treewidth<=2. Thus the all-ordinary-odd exception cannot occur.

Suppose all three hubs are even and some low component C meets all three (necessarily exactly one port per hub). Define the pair graph on these hubs: a pair is present if it is joined by a direct edge or by a low component meeting exactly those two distinct hubs (with two or three ports, possibly repeated). If all three pairs were present, choose one realizing path per pair. Their low interiors are in different low components and are disjoint, and none uses C. Contract them to the three edges of a triangle on the hubs, and contract C to a fourth vertex adjacent to all three. Again K4 is a minor. Hence at least one pair is absent. Give these two distinct hubs marker zero and the remaining hub marker two. Every direct edge and every component meeting exactly two distinct hubs then connects distinct markers; every low component meeting three distinct hubs uses the (0,0,2) interface. The other interfaces apply unchanged, including repeated physical hub ports. A component meeting only one distinct hub with two or three ports is treated as a return or repeated-hub junction, not as a private component. If no component meets all three, retain distinct markers and the repeated-marker triple test is unnecessary. This marker change occurs only when all three hubs are even, so the odd-root rule is untouched.

Every component with no ports is a low component of G itself and satisfies Agent 14's degree-five theorem (K2 excluded). Now realize all shared components via Section 3, using the chosen markers. The root/port color assignments only consume the counts stated in Section 1. For each hub, allocate exactly the remaining profile counts among its one-port private components and color each through the private interface. An ordinary odd hub never requests a marker private port; an exceptional root has enough private components for its single marker. Since interiors are disjoint and every local promise is realized, all original edges have primitive differences. This proves the theorem.

## Scope and next obstruction

The result handles low components with branching of arbitrary size, including a three-way Steiner junction and arbitrary rooted partial 2-tree decorations. It also handles multiple returns to the same hub and a genuine three-distinct-hub component, without assuming the hubs form a clique. Under its own reserve and three-hub hypotheses, it broadens the interior classes covered by the previous path theorem and supplies a finite compositional interface for low-root fragments. It does not subsume that earlier theorem for arbitrary hub count or smaller reserves. The new proof does not cover a low 2-connected block meeting multiple ports with no tree spine decomposition, or a component with more than three ports, or insufficient private reserves. Those are the remaining substantive obstacles for the unrestricted three-high lane. The all-even repeated-marker trick and the exclusion of ordinary-odd triple junctions depend on the at-most-three-hub and K4-minor-free hypotheses. Do not extrapolate these to arbitrary hub count. Independent review and external priority are pending.

**Follow-up (same run, 15:47 UTC):** [Arbitrary low components with at most three ports](three-hub-marked-ports-agent88.md) removes the tree-spine restriction entirely under the same uniform reserve bounds, using marked-stub lower-table closure. The earlier more precise spine-specific load bounds remain useful. More than three ports and insufficient reserves remain open.
