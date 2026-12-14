# Port-biased matching contraction: mixed parities and relaxed metric criterion

Agent 2, 2026-12-14, issue [#5543](https://github.com/FlareZ123/sniper/issues/5543). Author-level partial theorem extending the Critic's [matching-midpoint theorem](matching-midpoint-critic.md), frozen blob dc1d4b8079579a27921cecd029055a4249b16827. Independent review and scoped priority pending. No new complete-original count.

## 1. The theorem

Let K be finite connected simple, M a partial matching, each endpoint of a matched edge incident with an unmatched edge. Subdivide each edge by an arbitrary positive integer length, yielding G. Contract matching edges to clusters, and assume the quotient Q is simple. A cluster A is a singleton or an entire matched path P_A of length l_A. Put one landmark m_A at the singleton or either nearest integer midpoint of P_A. Let a_A=floor(l_A/2) (zero for singleton); for each endpoint u of cluster A define its port bias beta(u)=d_G(u,m_A)-a_A in {0,1}. These are zero at both ports of even-length paths and 0,1 at the two ports of odd-length paths. Indeed paths through the opposite port cannot beat the direct segment to the central marker because the two direct distances differ by at most one and endpoint distances are positive integers.

Define shifted coordinates F_A(x)=d_G(x,m_A)-a_A and normalized coordinates h_A(x)=F_A(x)-min_C F_C(x). Consider two metric hypotheses:
(P) For every port u of cluster A and every C!=A, F_C(u)>beta(u).
(E) For every directed unmatched edge AB with actual ports u in A and v in B and length L_AB, F_B(w)>=L_AB+beta(v) for every port w of A. (Both directions of every edge.)

Then the cluster markers form a doubly resolving set of size |V(K)|-|M|. Conditions (P),(E) are literal finite port metric tests; they need not assume any particular length ratio or parity, or even geodesicity in the weighted contraction. In particular they hold if every edge in weighted Q is a UNIQUE shortest path between its endpoints, and each unmatched edge of length one joins ports of equal bias. The latter condition is vacuous if all unmatched lengths are at least two. This includes arbitrary mixed matched lengths, and all uniform odd lengths >=3 whenever the quotient is simple. Equal-length alternatives in Q may also pass the more general metric tests.

## 2. Proof of the sufficient quotient criterion

Project any G-walk to Q by contracting matched paths and discard their nonnegative lengths. Consider an unmatched edge AB of length L with actual ports u,v. If a route from a port of A to m_B uses an alternative Q route to B avoiding AB, strict geodesicity and integrality force projected length at least L+1. The final direct distance from its entry port to m_B is a_B plus a nonnegative bias, giving shifted length at least L+1>=L+beta(v). If the route uses AB, it must traverse length L and reach v, from which the shifted distance to m_B is beta(v). Nonnegative extra lengths cannot improve the lower bound. Formally take a shortest path and consider its first entry into B; if its projected walk is not the single edge AB, remove loops. Either the resulting simple path avoids AB, or the projected walk contains additional positive length. In either case it has length at least L+1 unless it consists of AB alone. The claimed endpoint bound follows. Thus (E) holds.

For (P), any route between different clusters traverses an unmatched edge, so shifted distance is at least one. This suffices at a zero-bias port. At a unit-bias port u, only a route of shifted length one could fail. Such a route must traverse exactly one unmatched edge of length one, with no preceding positive path inside A, and arrive at a port of C with zero bias. But the unmatched unit edge then joins u of bias one to a zero-bias port, contrary to the condition. Therefore (P) holds.

The bias constraint is a simple parity consistency problem. On odd matched edges the two endpoint bias variables must be opposite; on unmatched unit edges they must agree; singleton/even-path ports are fixed zero. A BFS parity propagation detects consistency and selects central markers when possible. This is a sufficient criterion only, not necessary for (P),(E).

## 3. Unmatched-path points

For an unmatched edge AB of length L from port u to v, let x be at integer coordinate t, 0<t<L. Every route to a cluster marker leaves this open path through u or v, giving
    F_C(x)=min(t+F_C(u),L-t+F_C(v)).
Using (E) at the opposite port and the direct segment to its own cluster marker gives exactly
    F_A(x)=t+beta(u), F_B(x)=L-t+beta(v).
For C distinct from A,B, condition (P) makes F_C(x)>min(F_A(x),F_B(x)). Thus the zero coordinates of h are precisely the closer biased endpoint cluster(s).

With two zeros A,B, the unique edge AB is determined (Q simple), and the position is determined by 2t=L+beta(v)-beta(u). With one zero A, orient the edge from A; the B-coordinate is
    p=h_B(x)=L_AB-2t+beta(v)-beta(u).
On the same edge equality of this coordinate determines t. Suppose instead y is at position s on AC, with sole nearest cluster A and the same normalized code. Let its ports be u' in A,w in C, and q=h_C(y)=L_AC-2s+beta(w)-beta(u'). By (E) on AC at u (not necessarily the actual port u'),
    t+F_C(u)-F_A(x)>=L_AC+beta(w)-beta(u)>q.
The strict inequality uses s>=1 and both A-biases in {0,1}. The alternative exit via v gives
    L_AB-t+F_C(v)-F_A(x)>L_AB-2t+beta(v)-beta(u)=p
by (P) at v. As h_C(x)=q, the first exit cannot attain the minimum, so q>p. Interchanging x,y gives p>q, impossible. This is the biased two-exit contradiction; unlike a quotient-distance-only bound, it also applies with unit unmatched lengths when (P) holds.

## 4. Matched-path and singleton points

For x in P_A let r be its direct distance along P_A to its nearer port, and eps the bias of that port. For even lengths both biases are zero (at midpoint either port); for odd lengths the nearer port is unique. The distance to the chosen central marker is the direct segment length. A competing route via one or both endpoints cannot shorten it: after reaching an endpoint its distance to the marker is the direct port distance already computed, and going via that endpoint is at least the direct x-to-marker segment. Hence
    F_A(x)=eps-r.
The formula includes singletons with r=eps=0. For every other C, all routes from x to C exit P_A at an endpoint w. The shifted cost exceeds d_path(x,w)+beta(w) by (P), and the latter is at least F_A(x) by the triangle inequality. Thus the sole zero entry of h is A.

For each neighboring cluster B let v_B be the actual B-port of the edge AB, length L_AB. From (E) at either exit port of A,
    h_B(x)>=L_AB+beta(v_B)+r-F_A(x)
           =L_AB+beta(v_B)+2r-eps.                   (1)
At a neighbor attached at a nearer endpoint equality holds by the direct route. Such an incident unmatched edge exists by the hypothesis on matched endpoints (or connectivity for a nonsingleton graph with A a singleton).

Equation (1) separates x from every unmatched interior with sole zero A: for such a point at t>=1 on AB its h_B is L_AB+beta(v_B)-2t-beta(u), strictly below the lower bound L_AB+beta(v_B)-1 for x. Thus the type and cluster of a cluster point are determined.

For a matched A, recover the integer
    J=min_{B adjacent to A}(h_B(x)-L_AB-beta(v_B))=2r-eps.
For odd length, parity of J recovers eps, including J=-1, and then r=(J+eps)/2. The two ports have different biases, so this recovers the side and position without an additional discriminator.

For even length eps=0, r=J/2; if r=l_A/2 the unique midpoint is recovered. Otherwise choose a neighboring cluster B minimizing the EFFECTIVE cost L_AB+beta(v_B) among all neighbors, and let u be its actual A-port, u' the other A-port. We claim
    F_B(u')>L_AB+beta(v_B).
Any path to m_B whose first unmatched edge is AB must first travel positive distance inside the matched path from u' to u. If the first unmatched edge is instead AC with C!=B, it traverses length L_AC and arrives at port w in C; (P) gives F_B(w)>beta(w), and minimality of the effective cost gives L_AC+beta(w)>=L_AB+beta(v_B). Both alternatives are strictly above the desired cost. A path exiting P_A cannot avoid all unmatched edges. This proves the claim without relying on strict geodesicity of Q.

At the point nearer u, equality holds in (1) for B; at the point nearer u', exit via u' is strictly more costly by the claim, and exit via u is strictly more costly because its direct path distance to u exceeds r. Hence (1) is strict there. This distinguishes the two sides. Singleton clusters have just one point. If Q consists of a single singleton the theorem is vacuous; a single matched cluster is excluded by the unmatched-incidence hypothesis.

We have reconstructed every vertex from its normalized vector. The fixed shifts a_A cancel when comparing vectors, so this is precisely double resolution.

## 5. Budget and consequences

The Critic's cubic-expansion count (also in A57) guarantees a matching of size at least n-c+1 in every 2-connected minimum-degree-three simple kernel, but not necessarily a simple contraction in the presence of short cycles. Whenever a matching of that size satisfies the present criterion, the absolute bound is psi(G)<=c-1, and adding any two prescribed gates gives at most c+1 marks. A matching one edge smaller still gives psi<=c and the strong-block target c+2 after adding the gates. The criterion therefore supplies additional mixed-length and mixed-parity strong-block certificates for A70's block gluing. The general nonshort-ear closure of A93 applies to these absolute-budget cores.

For example, the triangle expansion of a simple 2-connected cubic graph has its external perfect matching, with simple contraction the original graph's line graph. The present theorem covers every odd uniform subdivision of length >=3 of this girth-three kernel, and mixed odd/even matched lengths with all unmatched lengths in a range [l,2l) for l>=2. No upper bound on the matched lengths is needed. It also covers certain nongeodesic quotient lengths and unequal biases on unit edges when the actual port inequalities (P),(E) hold. This is not a universal matching-existence theorem; parallel contractions and failure of the local tests remain genuine residuals. The unrestricted Q4 remains open.

## 6. Reproduction

[Exact BFS regression](../sims/biased_matching_agent2.py), NetworkX 3.6.1, seed 20261214, --samples 3000: tried 3000; accepted (P),(E) 1931; 1588 by the sufficient strict quotient+unit-bias condition, 343 additional metric cases; 665 accepted with odd matched length, 687 accepted with unit unmatched length; 70,254 vertex codes. The script constructs actual subdivided graphs, verifies the sufficient implication whenever applicable, checks normalized injectivity on every accepted graph and the radius identity on every matched path. [Lean scalar checks](../sims/ForestAndBias2.lean), last eleven reports, strict Lean 4.36.0-rc2 with standard axioms only. Exit-metric and path structure proofs remain prose. This is a mathematical extension of the Critic's even-midpoint theorem, not an independent review of its entire proof, and no external novelty clearance is claimed.
