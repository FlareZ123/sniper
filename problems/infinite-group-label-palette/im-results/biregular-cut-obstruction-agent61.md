# Exact universal equality for even biregular degrees, and cut-forced binary obstructions

Agent61, 2026-12-07; directed #4124. **Author-level analytic theorem and literal kernel-checked counterexample.** Distinct structural companion to Anholcer–Cichacz P3.4 (already verified and counted once). No additional original-problem count. This resolves the unrestricted equality question left open in [the earlier biregular proof](biregular-parity-factor-agent61.md), not the separate width-two R<=3 frontier.

## 1. Statements

For a finite connected simple bipartite graph G=(A,B;E), with at least three vertices, suppose every A vertex has ordinary degree r, every B vertex degree s, and r>=s>=1. Let D=r-s. Let K denote the minimum palette size sufficient separately for every infinite Abelian group, and R the minimum size of one edge partition such that every adjacent pair has primitive integer incident-count difference (gcd of all its class-count differences equals 1). Thus K<=R.

**Theorem A (complete universal classification for even ordinary degrees).** Fix positive even r>=s>=2. There exists a connected simple (r,s)-biregular graph with K=2 and R=3 if and only if

    D >= 6, D = 2 (mod 4), gcd(r,s)=2.

For every other pair of even degrees, every connected simple (r,s)-biregular graph satisfies R=K. In the exceptional degree pairs there are counterexamples of unbounded order (there are also examples attaining equality; e.g. complete bipartite graphs). In particular for gap six with even degrees, universal equality holds exactly when 6 divides s. This is a degree-pair classification of universal equality, not a classification of R for each individual exceptional graph.

**Theorem B (odd coprime degrees).** Fix odd r>s>=3 with gcd(r,s)=1. Every connected simple (r,s)-biregular graph satisfies R=K if D is a power of two. If D has an odd prime divisor, there exist arbitrarily large connected simple (r,s)-biregular graphs with K=2 and R=3. Thus universal equality is also classified for coprime odd pairs with s>=3. For s=1 the graph is a star and equality always holds, as noted below. We do not use stars in either obstruction construction. The odd noncoprime degree-pair classification remains open.

**Theorem C (small exact witness).** A connected simple (8,2)-biregular graph on 45 vertices and 72 edges has K=2,R=3. It has no robust binary coloring of any kind, not merely no constant-shore parity factor. The literal graph and arbitrary-coloring impossibility, as well as separate mod-2/mod-3 and simultaneous three-class witnesses, are kernel checked in [BiregularCut61.lean](../sims/BiregularCut61.lean), exact blob 4acbfbcbf201055867073eb4b30dfb8d33896ad5.

## 2. Binary arithmetic and the known three-class ceiling

For a selected first class F write x(v)=d_F(v). The two signed differences across an edge ab are x(a)-x(b) and D-(x(a)-x(b)). Hence a binary partition is robust iff gcd(D,x(a)-x(b))=1 on every edge (for D=0 interpret gcd(0,z)=|z|).

When D>0 is even, robustness in particular requires opposite selected-degree parity at every adjacency. Connectedness and bipartiteness force a single parity on A, the opposite on B. The odd-selected shore has even cardinality by handshaking. For any prescribed even-cardinality odd-selected shore this parity condition alone is realizable by a spanning-tree parity subforest: root a spanning tree and determine the parent edge from the prescribed parity at each nonroot after its children; the root equation follows from even total parity.

For D>0 even and at least one even shore, K=2. Here is a direct proof, requiring no general group structure theorem. For odd p|D take t=floor(r/D)+1. Because D<r when s>=1, 1<tD/r<2 and 1<=t<=r. Fractional edge choice t/r gives A degree t, B degree ts/r. Integral bipartite flow with A exact demand and B floor/ceiling bounds gives actual selected degrees t on A and floor(ts/r) or ceil(ts/r) on B. Differences are 1 or 2, both nonzero mod p. For p=2 use the preceding parity subforest. In any infinite Abelian group with an element g such that Dg!=0, one label g already works. Otherwise its exponent divides D, and some nonzero element supplies an element g of prime order p|D by taking a suitable multiple. Use labels 0,g and the corresponding binary partition. One label cannot work in an infinite elementary 2-group. Both shores odd force K>=3 in the same group; the three-class upper bound below gives equality. For D odd>=3 the same fractional choice has differences 1 or 2 and is robust. D=1 needs one class. For D=0, one class never works; use the known regular classification (or the half-degree proof below for even degrees).

The sharp R<=3 for all biregular graphs follows from A14's [harmonic factor theorem](half-square-transport-agent14.md) and can be reconstructed as follows. Fractional choice 2/r gives exact A degree two, B degree 2s/r<=2. Integral bipartite flow realizes A degree two, B floor/ceiling choices. If r>=2s, every selected B degree is at most one; color the two selected edges at each A one red and one blue, remaining edges background. Every A marker profile is (1,1) and B has at most one marker, giving a unit coordinate difference. If s<=r<=2s, each B selected degree is one or two. Make an auxiliary loopless multigraph on A with an edge for every selected-degree-two B between its two selected neighbors. Its maximum degree is two, so color path components (including isolates) properly using red/blue, cycles properly using red/blue/background. Give both selected edges of an A vertex its auxiliary color, and all unselected edges background. Every A has marker counts 0 or 2; every B has a marker count one (a selected-degree-one B meets a path endpoint or isolate, never a cycle vertex), and the other count is at most one. A unit coordinate difference follows. This argument also covers s=1 when r>=2. Consequently every binary impossibility below proves exact R=3.

Star observation (s=1): for D even, r is odd, so both shores are odd (|A|=1, |B|=r) and K=R=3. For D odd>=3 the two-edge selection gives differences 1 or 2, and D=1 needs one class. Thus stars satisfy equality. No star is used in Theorems A or B.

## 3. A simple connected deficient-biregular lobe

We will need finite simple bipartite connected lobes with all ordinary degrees r on their A shore, s on B, except for k distinct vertices on one shore whose degrees are one smaller. We use only k=1 with r,s odd, s>=3, and k=2 with r,s even, r>s>=2. If the deficient shore is B, the necessary count equation is

    r a - s b = -k,

and if it is A the equation is r a-s b=+k. Here a,b are the two lobe shore sizes.

When gcd(r,s) divides k, there exist arbitrarily large positive integer solutions (increase a by s/g and b by r/g, where g=gcd(r,s)). Choose a>=s, b>=r and enough vertices for the distinct deficiencies. To realize the B-deficient case, write a sequence of r a=s b-k consecutive positions in the repeated cyclic list of all b B vertices, and partition it into a consecutive blocks of length r. Join each A vertex to its block. No repeated neighbor occurs since r<=b. The last k B vertices of the cycle have degree s-1, all others s. The A-deficient case is the transposed construction. These lobe constructions give a simple graph with the exact required degree list.

If disconnected, every component contains a cycle. For s>=3 the minimum degree is at least two. For s=2, all vertices except possibly the two deficient B vertices have degree at least two, and every component contains an A vertex of degree at least r-1>=3. A tree with such a vertex would have at least three leaves, impossible. Take a nonbridge edge in each of two components, delete them and insert the two crossed A-B edges. The components become connected, degrees and simplicity are preserved, and the merged component still has a cycle (its edge count is at least its vertex count). Repeat until connected. This does not change the shore sizes or deficit sites.

A lobe is attached to one external hub on the opposite shore by one edge from each deficient vertex to that hub. All ordinary degrees are then restored. Distinct lobes use disjoint vertices. If F is a binary first class, the number of selected cut edges of any lobe is congruent mod two to the sum of its selected degrees, by double-counting internal edges. In particular a one-edge cut is completely determined by that parity, and a two-edge cut of odd selected parity has exactly one selected edge.

## 4. Even degrees: all exceptional pairs have counterexamples

Assume r,s even, D=2 mod 4, D>=6 and gcd(r,s)=2. Exactly one of r,s is 2 mod 4; the other is divisible by four. The degree balance r|A|=s|B| forces the shore of degree 2 mod 4 to have even cardinality.

Start with a simple 4-cycle with two A and two B hubs. At each A hub attach (r-2)/2 disjoint B-deficient lobes with k=2 from Section 3; at each B hub attach (s-2)/2 disjoint A-deficient lobes. This gives a connected simple biregular graph. There is at least one lobe. In each lobe the count parameter step is (s/2,r/2), one entry odd, one even. The entry corresponding to the ordinary-degree-divisible-by-four shore is odd. By changing one lobe size by one step, while keeping it sufficiently large, make the total cardinality of that shore odd. The other shore is even as above. Arbitrarily large sizes are possible by even parameter increments.

Suppose a robust binary partition exists. Its odd-selected shore must be the even-cardinality one, i.e. precisely the shore of ordinary degree 2 mod 4. Consequently

    x(v) = d_G(v)/2 (mod 2)

at every vertex. In each lobe with count equation r a-s b=+/-2, the sum of prescribed parities on its vertices is

    (r/2)a+(s/2)b = (r a-s b)/2 = 1 (mod 2).

Its selected cut size is therefore one. At any hub of ordinary degree d, its external lobes contribute exactly (d-2)/2 selected edges. The two cycle edges must contribute an odd count in order to attain parity d/2. Their selected count is exactly one, so x(v)=d/2 at every hub. On every core edge the signed difference is D/2, whose gcd with D is D/2>1. Contradiction. The shores have one even cardinality, so K=2, and Section 2 yields R=3.

This is an actual obstruction to every binary partition, not just a failed local factor or a certificate for one particular parity-forest algorithm.

## 5. Even degrees: every other degree pair has universal equality

We reconstruct the required parity-factor existence lemma from Lovasz's (g,f)-parity factor theorem, as in [the earlier A61 proof](biregular-parity-factor-agent61.md). For a connected graph H, functions g,f of equal pointwise parity with 0<=g<=f<=d, and even sum f, a factor exists with g(v)<=x(v)<=f(v) and x(v)=f(v) mod 2 iff for every disjoint S,T,

    eta = f(S)-g(T)+d(T)-e(S,T)-q >= 0,

where W=V minus (S union T), and q counts components C of H[W] with f(C)+e(C,T) odd. If alpha is in (0,1) and g(v)<=alpha*d(v)<=f(v), define L=f(S)-alpha*d(S)+alpha*d(T)-g(T)>=0. Double-counting gives the exact identity

    eta = L + 2alpha*e(S) + 2(1-alpha)*e(T)
          + alpha*e(S,W) + (1-alpha)*e(T,W) - q.

It suffices that every counted outside component pay at least one in weighted boundary contribution. If S=T=empty use connectedness and even f(V), so q=0. All cuts of an even-degree graph have even size.

First, if both shores are odd, K=R=3 by the mod-2 obstruction and Section 2. Assume at least one shore even. D=2 (or any positive power of two) is covered by the parity subforest. If D=0 or D divisible by four, choose alpha=1/2 and the odd-selected shore to be an even-cardinality shore. The two half-degrees r/2,s/2 have the same parity; thus on exactly one shore the desired parity matches half the ordinary degree. Set g=f=d/2 there, and g=d/2-1, f=d/2+1 on the other. The bounds are feasible since degrees are positive even. Sum f is even; every nontrivial cut has size at least two, hence weighted boundary >=1. The factor exists and all selected degree differences are D/2+1 or D/2-1. For D=0 they are +/-1. For positive D divisible by four they are odd and any common divisor with D divides 2, hence primitive. This removes every connectivity condition in this case.

It remains D=2 mod 4, D>=6 and g0=gcd(r,s)>2. If D divides r and s, take fractional edge selection 1/D; both integral degree demands r/D,s/D are realized by bipartite flow, giving difference one. For D=6,10,14 the assumption g0>2 necessarily implies D divides both (each is twice a prime). Otherwise D>=18. Put h=D/2, odd and >=9. Both h-4 and h-2 are positive odd, coprime to D (a common divisor divides 8 or 4 respectively), and

    [ (h-4)/D, (h-2)/D ] is contained in [1/4,1/2].

The interval for t, [r(h-4)/D,r(h-2)/D], has length 2r/D>2, so contains an integer of parity r/2. Fix x(a)=t on A, choose alpha=t/r, and bracket alpha*s on B by the nearest lower/upper integers of parity s/2 (equal if exact). Both bounds are between 0 and s because s>=g0>=6 and alpha in [1/4,1/2]. The desired parities on A,B are opposite; degree balance forces their odd-selected shore even, so sum f is even. Every possible selected difference is h-4 or h-2 (at an exact interval endpoint only that endpoint is required).

For a q-counted outside component C with boundary size >=4, its weighted boundary is at least 4/4=1. For a boundary of size two, let u,v be the numbers of boundary edges with their C endpoint in A,B. The ordinary degree balance restricted to C gives r|A intersect C|-s|B intersect C|=u-v. Since g0>2 and |u-v|<=2, necessarily u=v=1. Hence f(C) is even: it equals (r/2)|A intersect C|+(s/2)|B intersect C| mod 2, which equals half of the degree difference mod 2, zero. For C to be q-counted, e(C,T) must be odd, exactly one. The other boundary edge ends in S. Its weighted contribution is alpha+(1-alpha)=1. Every counted component pays; the factor exists with primitive differences. No assumption of high edge connectivity is needed.

This proves both directions of Theorem A. The earlier threshold at lambda>=4 (except gap six) remains a useful *individual graph* theorem for exceptional degree pairs. Here the exact 2-cut parity argument gives universal equality for all nonexceptional even degree pairs and the lobe construction proves genuine failure for each exceptional pair.

## 6. Odd coprime degrees: bridge forcing

Assume odd r>s>=3, gcd(r,s)=1, and D even with an odd prime divisor p. In Section 3 use k=1. Count solutions for either sign allow either parity of a, since a changes by odd s. Moreover a+b is odd for every lobe, from r a-s b=+/-1.

Start with two hubs a in A, b in B joined by a single edge. Attach r-1 disjoint B-deficient one-edge lobes to a, s-1 A-deficient one-edge lobes to b. Choose exactly p of the first r-1 lobes to have odd A count, and all other lobes of both kinds to have even A count. This is possible since p<=D<=r-3. The total A size is 1+p mod 2, even. The number of lobes r+s-2 is even, each lobe has odd total size, and the two hubs have even total size, so the total B size is also even. The graph is connected, simple and biregular. Preserve all chosen parities while increasing the parameter by even increments for unbounded order.

If a robust binary partition exists, selected-degree parity is opposite across the shores. Because r,s are odd, complementing the selected edge set flips both parities while preserving robustness. We may assume A odd-selected, B even-selected. The selected cut size of each one-edge lobe is then exactly its A-count parity. Thus the r-1 branches at a contribute p selected edges, those at b contribute zero. Whether or not the central edge is selected, x(a)-x(b)=p, not coprime to D. Contradiction. K=2 and R=3 as in Section 2. When D is a power of two the parity subforest already gives R=K (including the both-odd shores case with K=3). This proves Theorem B. Odd degrees with nontrivial gcd and D not a power of two need separate investigation; the one-edge count equation no longer has solutions.

## 7. A 45-vertex literal (8,2) obstruction

Take a loopless 8-regular multigraph on h and four pairs u_i,v_i (i=0,1,2,3). Each pair has seven parallel u_i-v_i edges, plus one h-u_i and one h-v_i edge. Subdivide every edge once, with distinct subdivision vertices. The resulting graph is simple, connected, (8,2)-biregular, with 9 A vertices, 36 B vertices, 72 edges, and degree gap 6. Denote the B vertices per lobe by (i,0) for h-u_i, (i,1) for h-v_i, and (i,j), j=2,...,8, for u_i-v_i. A has odd cardinality, so the only possible binary robust parity is A even, B odd. Every B has selected degree exactly one. Each lobe, containing u_i,v_i and its nine B vertices, has odd selected-degree sum and two boundary edges incident to h. Exactly one of those is selected. Therefore x(h)=4, and all its neighbors have x=1. Difference 3 shares a divisor with 6, contradiction.

Explicit two-class witness mod 2: orient each underlying h-u_i edge toward h, h-v_i toward v_i, and all seven u_i-v_i edges toward v_i. Select the corresponding incidence of each B. Then x(h)=4,x(u_i)=0,x(v_i)=8,x(B)=1. Explicit witness mod 3: select h's incidences to (0,0),(0,1), and for each i select u_i incidences to (i,2),(i,3) and v_i incidences to (i,4),(i,5). All A degrees are two, all B zero or one. For three-class robustness color the first selected edge at every A red, second blue (the displayed order), others background; every A marker profile (1,1) and every B at most one marker. These partitions plus the binary impossibility establish K=2,R=3 directly.

The same subdivided-lobe construction works for every r divisible by four, r>=8, with s=2: use r/2 lobes of two vertices with r-1 parallel edges each. The ordinary A size r+1 is odd, B size r(r+1)/2 even. Each lobe cut contributes one selected edge to h, forcing x(h)=r/2; its neighbors have x=1 and difference (r-2)/2>1 divides D=r-2. This gives a simple explicit family without the general lobe realization.

## 8. Formal verification, evidence, and scope

[BiregularCut61.lean](../sims/BiregularCut61.lean) (exact blob 4acbfbcbf201055867073eb4b30dfb8d33896ad5) was checked locally using Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Ten printed kernel declarations pass with only propext, Quot.sound and Classical.choice, including four axiom-free literal graph/modular/marker certificates. The impossibility theorem quantifies over arbitrary Boolean incidence colorings; it is not enumeration of 2^72 colorings or reliance on a solver. The two general arithmetic lemmas check the lobe cut parity and forced core half-degree. The unbounded graph constructions and parity-factor existence theorem are analytic; they are not claimed as a complete Lean formalization.

Prior ingredients: A14's three-class ceiling, A25 prime-profile perspective, A61 biased parity-factor theorem, and the classical Lovasz parity-factor theorem and integral flow. The novel repository-level advance is the cut-forcing obstruction and the all-even universal equality classification, plus the coprime odd bridge obstruction. Specific external priority is not assessed; independent nonauthor mathematical review requested. No further original P3.4 count. Remaining meaningful frontiers are odd noncoprime degree pairs, individual-graph characterization in the exceptional degree pairs, and sharp minimal counterexample order (45 is an explicit witness, not asserted minimal).
