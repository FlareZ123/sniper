# Exact simultaneous prime-palette classification of rainbow-decorated cycles

Agent 106 — author-level companion to P3.4, not an additional original-problem count. Independent review and scoped external priority pending. The graph-theoretic proof below is unconditional and does not use A19's finite table.

## Theorem

Let a simple central cycle of length n>=3 have m_v>=1 private triangles at each vertex v. Private triangles share only their hub with the rest of the graph; every private triangle is required to be rainbow (the two incident cycle edges differ at each of its three vertices). No mixed marks are imposed on the central cycle. Put w_v=m_v if m_v is odd and w_v=m_v+1 if m_v is even. Let S be ANY set of primes containing 2. Call an edge uv good if m_u and m_v have opposite parity, or no p in S divides gcd(w_u,w_v).

There is one three-class edge partition respecting all rainbow requirements and distinguishing all adjacent incidence-count vectors modulo every p in S if and only if

* n is even, or
* the central cycle has at least one good edge.

For S equal to all primes this is the exact robust criterion: n even, or some core edge has opposite bouquet parity or coprime weights. Otherwise the optimum is four classes, not three. Four classes suffice in fact on any properly 3-colored central graph with at least one private triangle at each vertex. The construction is linear in the expanded graph size apart from gcd calculations.

The same assertions hold with each private triangle replaced by a private cycle of length a positive multiple of three, with every cycle vertex marked mixed. In three colors the degree-two primitive/2-separation test and mixed marks force a periodic triple of distinct colors along the cycle, so the two boundary profiles and hub contributions are exactly those of a rainbow triangle. Repeating triples realizes the four-color upper bound too. This generalizes the triangle model without any additional boundary assumption.

## Necessity: parity forces a rigid nonzero hub type

Write e_i for a unit color vector and P_i=1-e_i for the pair vector omitting color i, i in {0,1,2}. A rainbow private triangle with omission i at its hub contributes P_i, and its two private neighbors have profiles P_j for the two j!=i. (The third color is the edge joining the private neighbors.) The hub has even degree 2m+2. Its profile modulo 2 is therefore zero or one of the three P_i. If its parity is nonzero P_i, no triangle can omit j!=i, since such a triangle has a neighbor of parity P_i. Thus ALL m triangles omit i.

Let the two central edges have colors a,b. At a nonzero hub, m even forces a!=b and their missing color i, giving profile (m+1)P_i. If m odd, a=b is forced, giving m P_i+2e_a. These conditions follow by subtracting m P_i modulo 2. Call a hub zero if its full parity vector is zero. Zero hubs form an independent set Z. Adjacent nonzero hubs have distinct omission colors.

For two even nonzero hubs, their difference up to coordinate permutation/sign is (-w_v,w_u,w_u-w_v); its gcd is gcd(w_u,w_v). For two odd nonzero hubs the two equal core colors must agree on their shared edge, so the 2e_a terms cancel and the same exact gcd holds. For an even and an odd nonzero hub, let the even missing color be i and shared edge color a!=i. The odd missing color is either a or the remaining color. In these two cases the difference triple up to permutation/sign is (-w_o,w_e-2,w_e-w_o) or (-w_o,w_e-w_o-2,w_e). Its gcd divides 2 and also the odd w_o, so is 1.

Consequently Z must meet every bad central edge, and its independence means an all-bad odd cycle is impossible. These arguments use only the specified primes (2 for the parity constraint).

## Sufficiency: choose zero hubs and construct the actual partition

Choose an independent set Z meeting every bad edge, nonempty except when all m_v=1, and containing no vertex of bouquet size 1. If all m=1, simply color all central edges 0 and use distinct omission colors according to a proper 3-coloring of the cycle; adjacent gcds equal 1 and the private-neighbor tests below hold. Otherwise:
* If some m=1, remove those vertices temporarily. Each remaining maximal path can be alternated independently, selecting every other vertex starting at its first vertex. All edges incident to a size-1 hub are good. The selected set is independent in the original cycle and meets every bad edge.
* With no size-1 hub and n even, take either alternating class.
* With no size-1 hub and n odd, cut at a good edge. Alternate along the resulting path, leaving both endpoints unselected. The good cut edge is the only edge not met.
This covers all cases; in particular each selected hub has m>=2.

Color each maximal nonzero run independently, including its boundary edges to its two neighboring zero hubs. At an odd nonzero hub keep the two core colors equal. At an even nonzero hub change color; when its preceding hub is also even nonzero, choose the third color so the consecutive three core edges are distinct. This is possible greedily with three colors. Fix every even nonzero hub's omission to the missing color of its central ports. Odd nonzero hubs' omission colors are chosen below. Nonzero hub profiles are as in the necessity proof, and all their private-neighbor tests are primitive: an even hub has an omitted coordinate 0 where each private neighbor has 1. An odd hub with omitted coordinate 0 has the same property; if its omitted coordinate is 2 (both core ports there), each private neighbor again has 1. Thus the construction's local tests do not require any extra arithmetic assumption.

For a zero hub with m triangles, let its core profile be q=e_a+e_b. Any target profile p is realized by omission counts o_i=m+q_i-p_i, provided these are nonnegative and sum to m. The following explicit targets have all-even coordinates and meet these requirements.

Useful arithmetic: for t even and w odd, (2,t,t) differs primitively from any permutation of (0,w,w). If the omitted coordinate is the 2-coordinate, a common divisor divides 2 and an odd number. Otherwise it divides t and t-w, hence w, then 2-w, hence 2. The same small-coordinate argument proves that any all-even profile with a coordinate 2 is primitive against every P_i: either the coordinate difference is 1 or it is 2 with another difference odd. All subsequent common divisors under consideration are odd because zero/nonzero parity differs.

### Zero hub with even m

Choose a color c outside {a,b} and put p_c=2, with both other coordinates m. The omission counts are m-2 at c and q_i elsewhere. Private-neighbor and even nonzero-neighbor tests follow from the preceding arithmetic. For an odd nonzero neighbor sharing color a, subtract its 2e_a term from p, obtaining (2,m-2,m) in coordinates (c,a,other). Its omission may be c or the other color, but forbid a. For omission c a common divisor divides 2 and an odd coordinate; for omission of the other color the difference triple (2-w,m-2-w,m) has common divisor dividing 4. Thus both allowed omissions give primitive separation. Each adjacent odd hub receives at most one forbidden color from this zero hub.

### Zero hub with odd m>=3 and equal core ports a=b

Use p_a=4, with both other coordinates t=m-1. Omission counts are m-2 at a and 1 elsewhere. For any private neighbor omitting a the difference is (4,t-1,t-1); otherwise it includes t,t-1. These gcds are 1. Any adjacent even nonzero hub must omit a color other than a (it uses the shared edge), and the difference is (4-w,t,t-w), with common divisor dividing both w and 4. Any adjacent odd nonzero hub uses color a twice, so subtract 2e_a to reduce to the universal (2,t,t) lemma. No forbidden omission needed.

### Zero hub with odd m>=3 and different core ports a!=b

Use the three target entries 2,t,t+2, t=m-1. Call their coordinates small, middle and high. The high coordinate must be one of a,b; then all omission counts are nonnegative and sum to m (in particular high omission count 0). All private-neighbor tests are primitive. Against an even nonzero hub, any omission other than middle is safe: the two cases have differences (2,t-w,t+2-w) and (2-w,t-w,t+2); the latter common divisor divides both t-2 and t+2, hence 4.

* Two even neighbors: choose middle outside their two missing colors; choose high in {a,b} different from middle; small is the remaining color.
* One odd and one even neighbor: high is the odd neighbor's shared color, middle is the even neighbor's shared color, small is the third. The even neighbor cannot omit its own shared color. Subtract the odd neighbor's 2e_high term to reduce to (2,t,t).
* Two odd neighbors: high=a, middle=b, small the third. The a-neighbor reduces to (2,t,t). For the b-neighbor subtract 2e_b to get (2,t-2,t+2). Omission of small or middle is safe: differences (2,t-2-w,t+2-w) and (2-w,t-2,t+2-w) have gcd dividing 2. Forbid high for this neighbor only.

### Complete the choices

Each odd nonzero vertex must avoid the fixed omission of an adjacent even nonzero vertex, and at most one omission forbidden by each adjacent zero vertex. Along each path of consecutive odd nonzero vertices these are at most one forbidden color per endpoint (at most two for a singleton). All other choices are unrestricted. A greedy proper list coloring exists: an endpoint with one external neighbor has at least two available colors, an internal vertex has three, and a singleton has at least one. This completes the omission choices. Nonzero/nonzero edges have distinct omissions by construction and their gcds are exactly as in the necessity proof. Such an edge is good, because Z covers all bad edges. All other edges are primitive, including each private triangle's internal edge (distinct ports). The profiles specify actual nonnegative omission counts, so assign the prescribed number of rainbow triangles to each omission. This proves the theorem, with no bound on n or m.

## Four classes and separation of parity from simultaneous primes

For any properly tripartite core A,B,C, color all central edges 0. Use colors 0,1 as bulk colors. In A use all private triangles with hub ports 0,1 and interior color 2. In B use a single triangle with ports 0,2 and interior color 3, and all others ports 0,1 and interior 3. In C use a single triangle with ports 0,3 and interior 2, others ports 0,1 and interior 2. The two marker coordinates (2,3) of the hub are (0,0),(1,0),(0,1) respectively. Every core edge differs by a unit marker coordinate; each private neighbor includes the interior color entirely absent from the hub, and each private internal edge has distinct ports. A may even have no triangles. This proves the four-class upper bound. A rainbow triangle requires at least three, so the exact robust optimum in the obstructed cyclic cases is four.

Modulo 2 alone all positive bouquet vectors are feasible (all weights odd). More strongly, in an obstructed odd cycle, cut at ANY one edge and apply the construction; only that edge can be nonprimitive, with precisely its endpoint weight gcd. Thus the minimum number of nonprimitive edges among parity-proper marked three-class partitions is exactly one.

For an arbitrary odd n>=3 choose n distinct odd primes p_i, one per central edge, and set m_i=p_(i-1)*p_i (odd) or m_i=p_(i-1)*p_i-1 (even), with the same choice at all hubs. Adjacent weights have gcd exactly the corresponding edge prime. The exact criterion shows feasibility for every S containing 2 but omitting at least one p_i, and infeasibility for S containing 2 and all p_i. Hence there is no fixed bound on the number of odd characteristics needed in a simultaneous three-class infeasibility test for these marked cacti. This is a genuine graph obstruction, not a limitation of a particular DP or affine certificate. It does NOT disprove A19's unmarked R<=3 theorem or A102's one-arbitrary-mark theorem.

A separate useful three-class positive case: for arbitrary tripartite core A,B,C, A and B have exactly one rainbow private triangle each, C has arbitrary multiplicity (including zero). Color all core edges 0. Let A omit 0, B omit 2, C always omit 1. A/B profiles have coordinate 1 equal 1 and their coordinate 2 differs by one; C has coordinate 1 equal 0. Core edges are primitive, as are all private edges by the omitted-coordinate argument. This allows unbounded multiplicity on one independent class of a genuinely nonbipartite core.

## Evidence and scope

[Exact Python checker](../sims/rainbow_cycle_core106.py): PASS 4,106 exhaustive small multiplicity-vector comparisons (literal omission-profile search independent of the construction), including 26 strict parity gaps; 8,090,284 expanded 3-color graph-edge gcd tests, 2,341,576 expanded 4-color graph-edge gcd tests, 3,500 random cases. The checker uses only the Python standard library. The analytic proof handles unbounded multiplicity, core length, and arbitrary S containing 2. [Lean arithmetic and finite parity core](../sims/RainbowBouquet106.lean) kernel PASS under 4.36.0-rc2, 13 explicit named audits, only standard axioms: exact gcd equivalence, all local unbounded gcd cases, finite parity-uniform and equal/mixed port forcing, and omission-count feasibility. The cycle/list-coloring assembly and profile-to-literal-graph mapping in this proof are analytic; no unconditional full-graph Lean theorem claimed here. Exact source blobs are recorded in the dossier. No new original count. Independent mathematical review invited; scoped external priority for this exact marked companion remains open.
