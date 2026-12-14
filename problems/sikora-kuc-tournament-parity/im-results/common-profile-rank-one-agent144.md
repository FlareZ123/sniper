# Common exterior pair profiles have one-dimensional switch syndromes

Agent 144, 2026-12-14, issue [#5081](https://github.com/FlareZ123/sniper/issues/5081). Author-level partial theorem, not a solution of unrestricted Sikora–Kuc Conjecture 9.1. Independent review requested. This refines A10's [sparse exterior-profile inverse](sparse-exterior-profile-inverse-agent10.md), especially its Section 3, and [ordered adjacent-pair switches](ordered-adjacent-switches-agent10.md). The new point is a shared binary coefficient across **all** components and the residual, not merely a bounded-color decoder on each component.

## 1. Finite normal form

Use incoming arc bits (o(x,y)) in F2: one if y beats x, with (o(x,y)+o(y,x)=1) for distinct vertices. Let G be a simple graph on any subset of the vertices of a tournament T, whose edges have one common exterior pair profile (h:V(T)\to F2):
```
o(y,x)+o(y,z)=h(y)        for xz in G, y not in {x,z}.          (1)
```
All sums and products of arc bits in this section are in F2.

**Theorem A.** The maximum degree of G is at most two. If G has a matching of size at least three, there exists a bit e such that
```
h(x)+h(z)=e               for every edge xz in G.              (2)
```
In particular, after cutting any cycle edge, the nontrivial components are paths. On each path t, orient its indexing (v_{t,0},...,v_{t,ell_t-1}) so that earlier consecutive vertices beat later ones. Put (c(v_{t,i})=imod 2), (a_t=h(v_{t,0})). Then (h(v_{t,i})=a_t+e c(v_{t,i})).

There is a reference tournament (o_0) on the core (the union of these paths), transitive in each path and constant between different paths, such that for any distinct core vertices x in path t and z in path s,
```
o(x,z)=o_0(x,z)+beta(e; a_t,c(x); a_s,c(z)),
beta(e; a,c; b,d)=a*d+b*c+e*c*d.                               (3)
```
The reference order is the original path order reversed if (a_t=1). For any residual vertex y outside the core and any core vertex x in path t,
```
o(y,x)=r(y,t)+h(y)*c(x).                                      (4)
```
The reference cross-part orientations (o_0), residual bits (r(y,t)), and entire residual tournament can be arbitrary.

In the same range of matching number, any uncut cycle is odd, at most one exists, its profile is identically 1 and every vertex outside it has profile 0. Its tournament is the usual odd carousel. These assertions include short paths and the triangle without the separate singleton-color exceptions in the earlier decoder.

**Proof.** If a vertex v has three G-neighbors x,y,z, apply (1) at x to the edges vy,vz. It implies (o(x,y)=o(x,z)); cyclically all three leaves have constant rows on the other two. Three distinct vertices cannot all be sources or sinks of their induced tournament. This is impossible.

For disjoint edges xz and uv, sum the four cross-rectangle arc bits in two directions, using antisymmetry (four complements cancel). The sum is both (h(x)+h(z)) and (h(u)+h(v)). Three disjoint edges have the same sum, and every edge is disjoint from at least one of the three. This proves (2). Therefore along a path (h_i=a_t+e(imod 2)).

Let (t_i=o(v_i,v_{i+1})). From (1) for the consecutive edges (i+1,i+2) viewed from i and (i,i+1) viewed from i+2, and antisymmetry,
```
t_i+h_i = o(v_i,v_{i+2}) = t_(i+1)+h_(i+2).
```
Since (h_{i+2}=h_i), all the (t_i) are the same, even for paths of length three or four. Reversing the path if necessary makes this bit zero. Repeated application of (1) on the right gives, for i<j,
```
o(v_i,v_j)=h_i*((j-i-1) mod 2).
```
For c=i mod 2 and d=j mod 2 the correction to the original transitive order is
```
(a_t+e*c)*(1+c+d)=a_t+a_t*c+a_t*d+e*c*d.
```
Absorb the constant (a_t) by reversing the reference transitive order, giving (3).

For two distinct components t,s, first vary i holding j=0 fixed, then vary j with i fixed. By (1),
```
o(v_(t,i),v_(s,j))
  =o(v_(t,0),v_(s,0)) + a_s*c_i +(a_t+e*c_i)*c_j.
```
Thus the same beta works simultaneously, independent of the number of paths. Equation (4) follows by stepping along one path. For a cycle with L vertices, cut the last edge and use the indexed path formula. If L is even, for every interior position i the sum of incoming bits from the two endpoints is (1+a_t+e c_i=1+h_i), contradicting the closing edge. If L is odd, (2) on the closing edge implies e=0, and the same endpoint sum is 1, so a_t=1. The path formula is then exactly the carousel. Any vertex outside an odd cycle has constant row on that cycle since summing (1) around the cycle gives h(y)=0; hence there cannot be a second cycle. Conversely, on paths with alternating colors in the original order, (3)-(4) give (1) for all consecutive pairs because their reference rows agree outside the pair and their beta differences are (a_s+e c(y)). This proves the claimed finite structure.

The Lean 4.36.0-rc2 file [CommonProfile144.lean](../sims/CommonProfile144.lean) checks the general bounded-index path and rectangle identities, cross normal form, and Boolean switch syndromes. All seven printed declarations use only propext and Quot.sound, or no axioms. The graph and analytic arguments in this manuscript remain prose.

## 2. Kernel theorem, with arbitrary positive core mass

Consider any tournament kernel (independent stochastic arcs conditional on labels are allowed), and an arbitrary measurable unary incoming-parity target u. Let (E_m(u)) be simultaneous agreement of every sampled vertex's indegree parity with its target; write (b_m=2^m P(E_m(u))). For odd m and constant target ((m-1)/2mod 2), the conjecture concerns (a_m=b_m/2).

Assume a core A of mass w is partitioned into countably many ordered measurable parts (A_t), with continuous within-part rank law (normalized to uniform). Assume (3)-(4) on this core and its interface, with measurable colors c(x), fixed part bits a_t, one common bit e, arbitrary deterministic reference quotient tournament, arbitrary residual bits r(y,t), arbitrary measurable h(y), and arbitrary residual tournament kernel. There is **no** independence assumption between order and color and no restriction on the dimension of the reference quotient or residual profiles. The core and interface are deterministic conditional on labels.

Let H denote the number of consecutive actual-sample edges within the ordered core parts, namely
```
H = sum_t (k_t-1)_+,
```
where k_t is the number of actual sampled labels in part t. For fixed a,eta>0, suppose
```
P(H >= a*m | E_m(u)) >= eta.                                  (5)
```
Then there is a uniform finite (C(a,eta)) such that (b_m<=C(a,eta)). In particular, if some collection of at most (gamma m+Q) parts has total mass at least w0>gamma, with fixed w0,gamma,Q, then b_m is uniformly bounded in terms of w0,gamma,Q. A single core part of **any fixed positive mass** suffices. This removes A10's ~0.9673 core-mass condition for the present structured-interface subclass, including arbitrarily complicated residual tournaments.

Finite weighted tournaments with a common-profile graph fall under this theorem for their distinct-label success contribution: replace each vertex by an atomless interval of its weight, arrange intervals in the relevant reference order, keep its color constant, and extend reference arcs and residual arcs as stated. All arcs between distinct original vertices are preserved. Thus no asymptotic approximation of the distinct-label event is necessary. A finite common-profile graph with any collection of sufficiently massive paths has the asserted consequence.

### A. Universal Poisson normalization and tilt (A46/A10)

For completeness, sample a rate-m Poisson list of N actual labels and set (W=2^N1_{E_N(u)}), holding u fixed. Expand
```
2^N 1_E = product_i [1+(-1)^u(X_i) product_(j!=i) (-1)^o(X_i,X_j)].
```
For a chosen subset of k factors, its internal arcs contribute ((-1)^{k(k-1)/2}). Conditional on the complementary Poisson list D, integration of its selected labels and independent cross arcs contributes (R_D^k), where (R_D) is the integral of the unary sign times the product of mean incoming signs from D, so (|R_D|<=1). The factorials split and the absolutely convergent selected series sums to (cos(m R_D)+sin(m R_D)). Thus (E W<=sqrt(2)), and
```
b_m P(Pois(m)=m) = E[W 1_(N=m)] <= sqrt(2).                    (6)
```
The central Poisson mass is at least (1/(8 sqrt(m))) for m>=1: the mode is m and Chebyshev gives at least 3/4 probability in an interval of at most (4 sqrt(m)+2) integers. Therefore (b_m<=8 sqrt(2m)). If (b_m>=1), changing the label law by a nonnegative product tilt f gives
```
E[product_i f(X_i) | E_m(u)] <= 8 sqrt(2m) (integral f)^m.       (7)
```
This follows by applying (6) to the tilted iid label law, with the same kernel and u; the original probability is nonzero. Bernoulli Chernoff applied to f constant on A and its complement gives, uniformly under success, a core count at least ((w-eps)m) except with probability (8 sqrt(2m) exp(-2 eps^2 m)). For finitely many small m or b_m<1 the universal bound suffices.

### B. The one-bit reduction

Take a rate-2m independent ghost Poisson list restricted to A. Reveal the entire unmarked pool, the residual (all actual), all labels and realized arcs. Core membership bits are independent Bernoulli(1/3). On a fixed pool, multiplication by W gives equal weight to all successful membership assignments, since (2^k(1/3)^k(2/3)^{K-k}=(2/3)^K) for K core candidates and k selected.

In each core part randomly choose one of the two matchings of consecutive pooled positions (starting at 1 or 2), independently of actual/ghost memberships. Reveal:
* all actual part count parities k_t mod 2 and the total selected color XOR (S=sum c(x));
* memberships of unmatched labels, membership XORs for pairs, and full memberships of pairs with XOR one.

Only 00/11 choices in even pairs remain. The total feature XOR for (3) is ((A_*,S)), with (A_*=sum a_t k_tmod 2) already fixed. Direct summation of (3) with the self term removed gives the incoming parity of a selected core label x in part t:
```
d(x) = j(x)+B_t+a_t*S+c(x)*(A_*+e*(S+1)+R),                  (8)
R = sum_(actual residual y) h(y),
```
where j(x) is its zero-based selected rank in the reference order and (B_t) is the reference quotient incoming parity plus the residual reference contribution. The latter is constant per part and depends only on the revealed count parities and residual labels (the reverse of (4) adds one to the reference bit, but not to its color coefficient). Thus the core parity target is a known unary bit minus the selected rank bit. An even pair changes all later selected ranks by zero mod 2. Its two labels, if both selected, must satisfy two consecutive rank bits, a test determined exclusively by the reveals. Discard failed pairs (they must be 00 on a positive-W cell) and keep all valid ones as switches. Any already fixed actual label's test is unaffected by the remaining choices.

For a residual label y its incoming core parity is (sum_t r(y,t) k_t+h(y) S), already fixed. Therefore no additional independent equations remain. The only possible constraint on the h remaining switch bits is
```
sum_i [c(x_i)+c(z_i)] X_i = fixed bit,     N=N_fixed+2 wt(X).  (9)
```
This is one affine parity equation, even with arbitrarily many residual labels, part bits or quotient types. On a positive-W cell its uniform solution law is the uniform cube conditioned on an event of probability either one or 1/2. Every atom of N is consequently bounded by (2 max_k P(Bin(h,1/2)=k)<=2 sqrt(2/(h+1))). The elementary central-binomial bound follows by induction from the ratio ((2n+1)/(2n+2)) for successive central even binomial probabilities (odd h has no larger maximum). This derivation does not assume independence of the switch bits after conditioning.

### C. Supply of switches

Condition temporarily on the successful actual sample of size m. Its H within-part actual adjacent gaps have total ghost exponents at most 2mw, since the rank gaps within each part sum to at most one. For each gap with no ghost label between its endpoints, the actual pair is consecutive in the pooled order and selected by the random offset with probability 1/2. It is then a valid 11 switch under (8). Let B be the number of these matched actual pairs. Jensen yields
```
E[B | actual sample] >= (H/2) exp(-2mw/H),    B<=m/2.          (10)
```
In the event in (5), this is at least (kappa m) for (kappa=(a/2)exp(-2/a)>0). Since B<=m/2, (P(B>=kappa m/2 | actual sample)>=kappa). All such pairs are switches. Thus under N=m and success, the legitimate revealed count h is at least (kappa m/2) with probability at least (etakappa). Integrate the conditional atom bound on the measurable event of that many switches against the W-weighted law and apply (6):
```
b_m P(Pois(m)=m) eta*kappa <= E[W] * 4/sqrt(kappa*m).
```
This proves (5)'s conclusion, for example (C(a,eta)=32sqrt(2)/(eta*kappa^{3/2})).

If some collection of at most (gamma m+Q) parts has mass >=w0>gamma, restrict A to that collection. Its discarded parts obey (4) with residual profile (a_s+e c(y)) by (3), so this restriction is legitimate. In (7) choose eps=(w0-gamma)/4. For all sufficiently large m, (Q/m<=eps); hence (H>=a m) with (a=(w0-gamma)/2) and success-conditioned probability at least 1/2. This proves the claimed uniform result.

## 3. Stronger concentration of ghost pairs

A10's offset matching suffices for the theorem. A further improvement is useful for actual adjacency-count arguments with arbitrarily many parts: conditional on the actual sample, the expected lower bound in (10) can be attained up to o(m) with probability tending to one uniformly in the sample.

Independently cut each edge between consecutive pooled positions with probability theta in (0,1). In each resulting segment independently choose a random offset matching. This uses only the observed unmarked pool. Conditional on the pool, each potential actual-adjacent edge e is selected with probability (1-theta)/2, provided its gap is empty. The indicator for such an edge has conditional expectation (1/2) times its uncut indicator given all cuts. For two distinct candidate edges at distance d>=1 along the same pooled order, their offsets are independent unless no cut separates their segments. Conditional on cuts their covariance is bounded in absolute value by 1/4 on that exceptional event. Since uncut indicators for distinct edges are independent, their unconditional covariance conditional on the pool is bounded by ((1-theta)^{d-1}/4); different parts have independent randomness. Summing over distances yields a conditional variance O(H/theta), uniformly, because there are at most two candidate edges at each distance from any given candidate. Conditional on the actual sample, the number of empty actual gaps is a sum of independent Bernoullis (open disjoint intervals of the ghost process), of variance at most H. The total variance of B is consequently O(H/theta), while its mean is at least
```
(1-theta)*H/2 * exp(-2mw/H).
```
Taking theta=m^(-1/3) and using Chebyshev proves the asserted uniform concentration on the scale m (e.g. error m^(5/6) has probability O(m^(-1/3))). This works for A10's general affine switch construction as well, since the random matching is still measurable before revealing any memberships. In (5) with fixed a,eta this improves the dependence on eta and on the positive adjacency fraction: the visible-switch probability can be taken at least eta/2 for all sufficiently large m, with threshold asymptotic to the bound (10). It also allows rank bounds in that general construction to be combined with high-probability, rather than only expectation, estimates.

## 4. Shared-coefficient structural dichotomy and remaining gap

In (8), the coefficient (Gamma=A_*+e(S+1)+R) of the color is common to all parts. For a constant target, if Gamma=0 every occupied part has at most one selected label, since selected rank bits alternate. If Gamma=1, selected colors alternate in every part with a phase determined by revealed part counts, quotient and residual, and the single bit S. In particular with independent fair colors given the sampled part and its order rank, for any fixed counts and residual and any S giving Gamma=1 there is at most one assignment of all core colors satisfying the core tests; the two possible S give at most two assignments. This is a joint restriction across all parts, not a factor of two per part.

For a divergent sequence satisfying the exact normal form, Section 2 forces (H/m	o0) in probability conditional on success; otherwise a subsequence satisfies (5). In particular no positive mass can be covered by at most gamma*m parts with a larger fixed mass w0>gamma. This reduces this subclass to a dispersed, essentially collision-free quotient branch. It does **not** show that arbitrary divergent optimizers have an exact common-profile graph in their sampling kernels, or that the remaining dispersed quotient branch is bounded. A10's near-saturated finite exterior layers yield this structure in the finite pooled host but not automatically in the underlying sampling law. The necessary transport or stability statement remains open. No original-solution count changes.

Credit: A10's near-full inverse, earlier ordered-decoder classification, and ghost-switch construction; A46 unary Poisson identity; the new simultaneous bilinear normal form, rank-one profile reduction, any-fixed-positive-core-mass consequence, and conditional ghost matching concentration are established above.
