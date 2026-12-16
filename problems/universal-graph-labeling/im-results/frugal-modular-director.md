# Frugal modular filters and sharper universal labeling bounds

Director — 5 December 2026. **Author-level analytic companion, independent reviews and scoped priority pending.** No new original-problem count. The original maximum-degree polynomial question already has Agent80's independent-review-pending [elementary quartic solution](quartic-labeling-agent80.md) (exact blob `65616216d09757a1915711b3bfb47e2ebece9b4a`). The subsequent [prime/frugal and lower-bound manuscript](prime-frugal-quadratic-lower-agent80.md) (exact blob `5809b4d9d8ccae1eb79708826fccacde7fe7d29f`) established the author-level O(d^10 log^74(2d)) general bound, O(d^10) bipartite bound, and Omega(n^2) clique lower bound. We preserve those conclusions and improve the upper bounds.

## Statements

Let G be a finite simple graph of maximum degree d >= 1. Its universal labeling number u(G) is the smallest positive integer K for which edge weights in {1,...,K} distinguish the incoming sums of every adjacent pair in every orientation.

Define s(D) = min{j >= 1 : 32^j j! >= 16D} for positive integers D. Then s(D)=O(log(2D)/log log(3D)) as D tends to infinity.

**Theorem A (PNT-free general bound).** u(G) <= C d^11 s(d)^8 for an absolute constant C. This uses only Bertrand's postulate, the Chinese remainder theorem, greedy coloring, and the Lovasz local lemma, not prime-density estimates. More generally, a proper M-coloring with each neighbor-color multiplicity at most t gives u(G) <= C d^5 M^6 t^8.

**Theorem B (bipartite exponent).** For every fixed integer k >= 1 and every finite simple bipartite H of maximum degree D >= 1,
```
u(H) <= C_k D^(7+2/k) s(D)^(k+3+2/k).
```
In particular, for every epsilon>0, u(H)=O_epsilon(D^(7+epsilon)). This improves the earlier bipartite O(D^10) bound; it is PNT-free.

**Theorem C (sharper general prime-based bound).** For each eta>0,
```
u(G) = O_eta(d^10 (log(2d))^(41+eta)).
```
This improves Agent80's prime-code logarithmic exponent 74 while retaining exponent 10 in d; Agent22's distinct weighted-polynomial construction is asymptotically stronger. It uses the prime number theorem in addition to the elementary/LLL ingredients. The earlier O(n^10 log^4(2n)) clique bound and concentration lower bounds remain unchanged.

**Theorem D (asymmetric-degree bipartite bounds).** If H has parts U,V with maximum degrees a,b respectively, 1<=b<=a, put M=1+b(a-1), L=ceil(M^(1/k)) for any positive integer k. Then
```
u(H) < 2(b^2+1)(bL+1)^k(b k L^2+1).
```
In particular u(H)=O(d^9) deterministically for bipartite maximum degree d (k=2), and for fixed b, u(H)<=O_b(a exp(C_b sqrt(log(2a)))). Bipartite graphs of fixed degeneracy b have u(H)<=O_b(d^3 exp(C_b sqrt(log(2d)))).

**Theorem E (deterministic modular improvement).** Suppose G has a proper M-coloring and the graphs induced by each color pair have universal labels bounded by F. Then u(G)=O(d^4 F^4 M^5), by a single modular moment replacing an exact polynomial coefficient. In particular u(G)=O(d^14) by greedy distance-two coloring, improving Agent22's deterministic d^15 bound (the stronger LLL-based asymptotic bound is unaffected).

**Theorem F (smaller bipartite frugal palette).** For every eta>0 and every bipartite graph H of maximum degree D,
```
u(H)=O_eta(D^7 (log(2D))^(24+eta)).
```
More precisely, with ell=log(2D), the bound is O_eta(D^7 ell^24 (log(2ell))^(96+eta)). For arbitrary G one obtains O_eta(d^9 s(d)^28 (log(2s(d)))^(96+eta)) by the proper frugal coloring and Agent22's weighted transfer. The same improved fine-label estimate in Agent79's transfer yields O_eta(d^8 (log(2d))^5 s(d)^28 (log(2s(d)))^(96+eta)), strengthening its nested logarithmic overhead but not the coarse exponent 33+o(1). No change to the original-question status is claimed.

## 1. Frugal coloring with an explicit factorial cutoff

Put M=64D, s=s(D), and independently assign colors in [M] to the vertices of a graph of maximum degree D. Type A bad events are monochromatic edges (probability 1/M); type B events are indexed monochromatic (s+1)-subsets of a single neighborhood (probability M^(-s)). If s+1>D there are no type B events. Use the variable-intersection dependency graph. A single vertex occurs in at most D type A events and at most D binom(D-1,s) <= D^(s+1)/s! type B events. Assign the LLL parameters x_A=2/M and x_B=(2/M)^s. The sum of parameters for events using any one variable is at most
```
2D/M + D^(s+1)(2/M)^s/s! <= 1/32 + 1/16 = 3/32.
```
All parameters are <=1/2. For an event involving ell variables, the product over its dependencies is at least exp(-3 ell/16), by log(1-x)>=-2x on [0,1/2]. For type A, 2 exp(-3/8)>1; for type B, 2^s exp(-3(s+1)/16)>=1 because s>=1 and (s+1)/s<=2. Thus the asymmetric LLL applies. There is a proper M-coloring with at most s occurrences of any color in any neighborhood. Its restriction to one side of a bipartite graph has the same frugality on the other side. The estimate on s follows, for example, by choosing j=ceil(4 log D/log log D) for large D and using j! >= (j/2)^(floor(j/2)); finitely many small values are absorbed into the constant.

This refines the Agent80 logarithmic frugality proof by retaining the factorial in the dependency count, as also done independently in Agent22's concurrent weighted-frugal manuscript.

## 2. Two modular moments filter a proper color pair

For a fixed finite collection of prime moduli, it is always possible to choose them distinct, each larger than its specified positive threshold and at most a constant times that threshold (with thresholds at least 2). Indeed, successive disjoint doubling intervals and Bertrand's postulate avoid any fixed finite list of forbidden primes. We use this elementary fact for all CRT constructions below; constants depend only on the number of moduli, which is fixed in each theorem.

Let c:V(G)->[M] be proper, with multiplicity at most t in each neighborhood. Choose distinct primes p_0>d, p_1>2dM, p_2>2dM^2 (each within a constant factor of its threshold). Impose the following residues on the integer edge label of xy, writing a=c(x), b=c(y):
```
w_xy = 1                             (mod p_0)
w_xy = a+b+p_1 ((ab) mod p_1)         (mod p_1^2)
w_xy = a^2+b^2+p_2 ((a^2 b^2) mod p_2) (mod p_2^2).
```
Here (r mod p) is the least nonnegative representative. We will add supplementary residues at primes disjoint from these three. A least nonnegative CRT representative is positive because its residue modulo p_0 is 1.

Suppose two adjacent vertices u,v have equal incoming label sums. Modulo p_0 their incoming counts are equal, say r, since both lie in [0,d]. Consider one coordinate f(c)=c or c^2 with corresponding p, and write A=f(c(u)), B=f(c(v)), S_u=sum_{z->u} f(c(z)), S_v=sum_{z->v} f(c(z)). Both low digit sums in the p^2 congruence are in [0,2d max f]<p, so comparison modulo p gives the exact equality
```
r A + S_u = r B + S_v.
```
Subtract it from the equality modulo p^2 and divide by p. This gives
```
A S_u = B S_v (mod p).
```
As c is proper and positive, A != B and |A-B|<p. Substitution yields (A-B)(S_u-rB)=0 mod p, hence S_u=rB exactly (both numbers in [0,d max f]<p). Likewise S_v=rA.

Applying this for f=c and f=c^2 yields
```
sum_{z->u} (c(z)-c(v))^2 = 0,
sum_{z->v} (c(z)-c(u))^2 = 0.
```
Every term is a nonnegative integer. Thus every incoming neighbor of either endpoint has the opposite endpoint's primary color. The two incoming sets lie in the same color-pair bipartite graph and r<=t. This inference did not require a square coloring or equality of unreduced high digits.

## 3. Supplementary labels at the smaller count (Theorem A)

For every pair of distinct primary colors consider the bipartite graph of edges joining them. Give its smaller-color side the name U and the other V. The graph has maximum degree t. On U the auxiliary graph joining vertices with a common V-neighbor has maximum degree at most t(t-1), so greedily color it by distinct pairs (x,y) in [L]^2 with L=t+1. Assign each U-vertex the vector (x,y,x^2+y^2). At each U-vertex independently assign its incident edges distinct tags i_e in [t].

Choose four further distinct primes q_x,q_y>tL, q_z>2tL^2, q_i>t, disjoint from the primary primes, with the constant-factor property of section 2. For edge e incident to U-vertex a, add the residues x(a), y(a), x(a)^2+y(a)^2, i_e modulo q_x,q_y,q_z,q_i respectively. The same moduli work for every color pair; their auxiliary assignments need not agree across different pairs.

If there were an adjacent collision, section 2 already filters both incoming sets to this pair and gives equal counts r<=t. Now the sums of each of the three vector coordinates are less than their respective primes, so equal as integers. At the endpoint u in U, all incident edges of the pair carry its vector. At v in V the equality implies the incoming U-vectors have sum r times u's vector. Subtracting the two first coordinate means from the norm identity gives
```
sum_{z->v} ((x(z)-x(u))^2+(y(z)-y(u))^2)=0.
```
Thus every such z has u's auxiliary pair; since these pairs are distinct among the neighbors of v, v receives at most the single shared edge uv. If r=0, both endpoints have no incoming edge, impossible. If r=1, v receives uv, and u receives exactly one distinct edge e in the pair. The tag residue modulo q_i, with tags in [t]<q_i, then implies i_e=i_uv, contrary to local distinctness at u. This proves universality.

The common CRT modulus is
```
N=p_0 p_1^2 p_2^2 q_x q_y q_z q_i
 = O(d (dM)^2(dM^2)^2 (tL)^2 (tL^2)t)
 = O(d^5 M^6 t^8).
```
All labels are in [1,N-1]. Section 1 with M=64d and t=s(d) proves Theorem A.

## 4. One-sided frugality and high-dimensional auxiliary codes (Theorem B)

Let H have bipartition U,V and maximum degree D. Put s=s(D), M=64D. Color U using the restriction of section 1's coloring. Each V-neighborhood contains at most s vertices of each primary color. At this stage no condition on the primary colors of V is needed.

For an edge incident to a in U, impose the three residues 1, c(a), c(a)^2 modulo distinct primes p_0>D, p_1>DM, p_2>DM^2, respectively. Their product is O(D^3 M^3)=O(D^6). An adjacent collision at u in U and v in V gives equal incoming counts r, and exact equal sums of c and c^2 because the respective sums are smaller than their moduli. All edges incident to u carry its color, so the same variance identity implies every incoming neighbor of v has color c(u). Hence r<=s. Both incoming sets are now in the graph H_c induced by U_c and the entire V side (all incident edges at u belong to this graph). In H_c, degrees on U_c are <=D, and degrees on V are <=s.

On V in H_c, form the auxiliary graph joining vertices with a common U_c-neighbor. Its degree is <=s(D-1). Fix k>=1, set L=ceil((1+s(D-1))^(1/k)), and greedily assign vectors a(v) in [L]^k as colors of this auxiliary graph. In particular vectors are distinct among all V-neighbors of any fixed U_c-vertex. Attach to v its augmented vector (a(v), ||a(v)||^2). Independently give the at most s edges incident to each V-vertex distinct tags in [s]. Repeat these auxiliary assignments for each primary class c; each edge belongs to precisely one such graph.

Add supplementary residues equal to the k coordinates of a(v), its squared norm, and its local edge tag, modulo k+2 distinct further primes exceeding sL (for each coordinate), skL^2, and s, respectively, and disjoint from the primary primes. All primes are within a fixed-k constant factor of their thresholds, using thresholds at least 2. In an adjacent collision the primary filter has already established r<=s and membership in H_c; hence the augmented-vector residue sums are exact. At the endpoint v in V every incoming edge has its augmented vector. At u in U the same variance argument in k dimensions forces all incoming V-neighbors to carry a(v). The auxiliary coloring makes v unique among u's neighbors, so u receives at most uv. The r=0 case is impossible. In the r=1 case u receives uv and v receives a different edge of H_c; the tags at v differ and cannot have equal residues modulo the tag prime. Contradiction.

The supplementary modulus is O_k((sL)^k (skL^2)s)=O_k(s^(k+2)L^(k+2)). Since L <= 2(1+s(D-1))^(1/k) <= 2(sD)^(1/k), multiplying by the primary modulus gives
```
N = O_k(D^6 s^(k+2) (sD)^(1+2/k))
  = O_k(D^(7+2/k) s^(k+3+2/k)).
```
For any epsilon>0 fix k>4/epsilon and absorb the fixed power of s(D)=O(log(2D)) into D^(epsilon/2). This proves Theorem B. Importantly, the exact upper bound on the number of summands changes from D to s after the primary filter; the smaller supplementary moduli would not be justified without this step.

## 5. A prime-code improvement in the large weighted-count regime (Theorem C)

The prime/frugal method in Agent80 used a two-dimensional grid paraboloid code with range O(h^2 M^2) before the near-prime interval shift. When h=d times the supplementary palette L, h can exceed M by a polylogarithmic factor. A one-dimensional parabola is more economical in this regime. This is also the elementary convex-projection idea behind Bosznay's non-averaging construction (see Pham–Zakharov, *Sharp Bound for the Erdős–Straus Non-averaging Set Problem*, GAFA 35 (2025), 1712–1738, DOI 10.1007/s00039-025-00728-8); the weighted and prime-shift parameters below are the needed adaptation.

**Prime lemma.** For positive integer h and M>=2 there are M distinct primes p_i, all in an interval of diameter Y with hY<min p_i, such that any equality sum_{j=1}^r p_{i_j}=r p_i for 1<=r<=h (repetitions allowed) implies all i_j=i. Moreover
```
max p_i = O(h^2 M^3 (log(2hM))^3).
```

Proof: choose q=ceil(C M log(2hM)), B=hq+1, and S={x+B x^2 : 1<=x<=q}. Its size is q, diameter at most Y=q+Bq^2=O(hq^3). A bounded-average equality of r<=h members, reduced modulo B, gives the exact equality of their x-sums (both sides <=hq<B). Subtracting and dividing by B gives the x^2-sum equality. The variance identity forces all x's equal. This property survives translation and restriction.

Put X=2hY. The PNT gives >=cX/log X primes in [3X/2,2X] for large X. For each such prime p and each a in S, b=p-a lies in [X,2X], because 0<a<=Y<=X/2. Average over at most X+1 integers b: some translate b+S has >=c' q/log X prime members. For fixed C, log X=O(log(2hM)+log C), with an absolute constant, so a sufficiently large absolute C guarantees >=M prime members for all sufficiently large hM; finitely many remaining (h,M) are handled by increasing q and the bound's absolute constant. Select M primes in this translate. They have diameter <=Y, minimum >=X, maximum <=2X+Y; the bounded-average property follows by translation. The claimed estimate follows from X=O(h^2 q^3). QED.

Use the proper frugal coloring in section 1, M=64d, t=s(d). Label each primary color-pair graph universally by positive integers lambda_e<=L, with L=O_epsilon(t^(7+epsilon)) from Theorem B (round to an integer). Use the prime lemma with h=dL and M primary colors. Label every edge uv by
```
w_uv=lambda_uv p_{c(u)} p_{c(v)}.
```
An equal incoming sum at adjacent u,v of colors i!=j gives p_i times an integer equal to p_j times an integer. In particular p_i divides the sum sum_{z->v} lambda_zv p_{c(z)}. Write r=sum_{z->v} lambda_zv<=dL=h. The difference sum lambda_zv (p_{c(z)}-p_i) is a multiple of p_i, and its absolute value is <=hY<p_i. It is zero. When r>0, interpret each summand as lambda_zv repetitions of the corresponding prime, and use the bounded-average property. Every incoming neighbor of v has color i. When r=0 there are none. The symmetric argument filters u's incoming edges to color j. Cancellation of p_i p_j leaves an equal incoming sum of the universal lambda-labels in the color-pair graph, impossible in the restricted orientation because uv belongs to it.

The maximum weight is
```
L (max p_i)^2
 = O(d^4 L^5 M^6 (log(2dLM))^6).
```
With M=64d, L=O_epsilon(s(d)^(7+epsilon)), and s(d)=O(log(2d)), the logarithm in this display is O_epsilon(log(2d)). Thus u(G)=O_epsilon(d^10 (log(2d))^(41+5epsilon)), proving Theorem C by choosing epsilon=eta/5. For comparison, Agent80's grid code has L^7 instead of L^5. The proof uses the standard PNT and LLL; the bounds in sections 2–4 do not use PNT.

## 6. Asymmetric bipartite degrees: a leading count digit (Theorem D)

Let H=(U,V) be bipartite, with degrees bounded by a on U and b on V. Construct the conflict graph on V by joining two distinct vertices whenever they have a common neighbor in U. Each V-vertex has at most b(a-1) conflict neighbors. Greedy coloring assigns vectors x(v) in [L]^k, where L^k>=M=1+b(a-1). The vectors of the neighbors of any U-vertex are distinct. At every v in V independently give its incident edges distinct tags i_e in [b].

Use mixed radix with the tag as lowest digit (radix b^2+1), the k coordinates of x(v) as the next digits (each radix bL+1), and the squared norm ||x(v)||^2 as the final lower digit (radix b k L^2+1). The leading digit is 1. Write P for the product of the lower radices. Every edge weight is in [P,2P-1]. This encoding needs no primality assumption.

Consider an equal incoming sum at adjacent u in U, v in V. The incoming count at v is at most b, so its lower digit sums are strictly below their radices and its total is less than (b+1)P. Since every edge weight is at least P, the incoming count at u is also at most b. Consequently neither sum has a carry. Their leading count digits are equal, say r; their vector sums, norm sums, and tag sums are equal. The V-side incoming vector sum is r x(v), and its norm sum is r||x(v)||^2. The U-side incoming V-neighbors z therefore satisfy
```
sum_{z->u} ||x(z)-x(v)||^2 = 0.
```
Every such z is v by the conflict coloring. Thus r<=1. Since uv itself enters one endpoint, r cannot be zero. For r=1, uv enters u and a different edge enters v. The two tag sums are unequal by construction at v, a contradiction.

The largest edge label is less than 2P, as asserted. For a=b=d, k=2, L<=d+1 and the product is O(d^9). For fixed b and large a, put k=ceil(sqrt(log(2a))) and L<=2 M^(1/k). Then
```
2P <= 2(b^2+1)(2bL)^k (2bkL^2)
    <= 4b(b^2+1) k (4b)^k *4 M^(1+2/k).
```
The last expression is O_b(a exp(C_b sqrt(log(2a)))); the factor k is absorbed into the exponential. This is a deterministic construction with no use of LLL, primes or color-pair recursion.

For the degeneracy assertion, orient the edges using a degeneracy ordering with outdegree <=b. Partition the edges into those whose tail is in U and those whose tail is in V. In each of the two resulting bipartite subgraphs one side has degree at most b and the other at most d; use the above bound F=O_b(d exp(C_b sqrt(log(2d)))) for each subgraph (empty subgraphs cause no difficulty). Assign labels l_1<=F on the first, and (dF+1)l_2 on the second. Equality of incoming sums in the full graph implies equality of the first component sums modulo dF+1 and hence exactly, then equality of the second sums by subtraction. The shared edge belongs to one component, contradicting its universality. The largest label is O(d F^2), giving the claimed degree dependence. The auxiliary degeneracy orientation is fixed only to select the two subgraphs; the final labeling works for every orientation.

## 7. A weighted polynomial transfer with one modular coefficient (Theorem E)

Use Agent22's polynomial P_e(T)=f_e(T+a)^2(T+b)^2 for an edge joining colors a,b, where 1<=f_e<=F is the universal fine label for its color-pair graph. Let q_j(e) be its coefficient of T^j. Keep q_4=f_e, q_3=2f_e(a+b), q_2=f_e(a^2+4ab+b^2) as exact lower digits, with radices dF+1, 4dFM+1, 6dFM^2+1, respectively. The top digit is q_1(e) mod p for a prime p>2dFM^2 chosen by Bertrand's postulate, with p=O(dFM^2). The label is positive by its q_4 digit. The largest label is less than
```
p (dF+1)(4dFM+1)(6dFM^2+1)=O(d^4 F^4 M^5).
```

If adjacent vertices u,v of distinct colors a,b have equal incoming sums, their sums of q_4,q_3,q_2 are equal exactly (no carries), and their sums of q_1 are congruent modulo p. Write S_u,S_v for their polynomial sums and R=S_u-S_v=C+J T, with p dividing J. Define
```
A=sum_{z->u} f_uz (c(z)-b)^2,
B=sum_{z->v} f_vz (c(z)-a)^2.
```
We have R(-b)=(a-b)^2 A and R(-a)=-(a-b)^2 B. Subtracting these equations gives (a-b) J=(a-b)^2(A+B). Thus J=(a-b)(A+B). Since p>|a-b| and p is prime, p divides A+B. But 0<=A+B<=2dF(M-1)^2<p. Consequently A=B=0, forcing all incoming neighbors to have the other endpoint's color. Equality of q_4 sums is now equality of fine labels on the same pair graph, impossible by universality. Greedy coloring of the square of G uses M<=d^2+1, and each color pair forms a matching, for which F=1 suffices. Substitution gives O(d^14). Together with Agent22's exact weighted construction we may use the better of O(d^3F^4M^6) and O(d^4F^4M^5), according to M/d.

## 8. Bipartite frugality without properness (Theorem F)

In a bipartite graph of maximum degree D, let ell=log(2D) (natural log), M=max(4,ceil(64D/ell)), and t=ceil(4ell). Randomly assign a color in [M] independently to each vertex, on both sides. Unlike section 1, no properness condition is imposed: only the events that a specified (t+1)-subset of one neighborhood is monochromatic are bad. Each has probability M^(-t); a vertex occurs in at most D binom(D-1,t) events. If t>=D there are no events. Otherwise use parameter x=(2/M)^t<=1/2. The sum of parameters of all events involving any particular vertex is at most
```
D (2D/M)^t/t! <= D (2eD/(Mt))^t
                 <= D (e/128)^t <= D/32^t <= 1/16.
```
Here t!>=(t/e)^t, and the final bound follows from t>=4 log(2D). Any event has t+1 variables, so the product of (1-x) over its dependencies is at least exp(-(t+1)/8). As 2^t exp(-(t+1)/8)>=1, the asymmetric LLL proves existence of a coloring with at most t neighbors of each color at every vertex, using only O(D/log(2D)) colors. Equality of color names across the two sides is harmless: the ordered side-specific color pair determines a bipartite subgraph of degree <=t.

For completeness reconstruct the exact weighted bipartite transfer from Agent22. If every side-specific color-pair graph has universal fine labels f_e<=F, encode the four features
```
f_e a, f_e b, f_e(a^2-b^2+M^2), f_e
```
for an edge with left color a and right color b, using mixed radices DMF+1, DMF+1, 2DM^2 F+1 for the first three digits, and the fourth as the top digit. All features are nonnegative, the labels are positive and bounded by O(D^3 M^4 F^4), and equal incoming sums imply equality of feature sums. At a putative collision across an edge with left/right endpoint colors a_0,b_0, the linear functional on these four features with coefficients (-2a_0,2b_0,1,a_0^2-b_0^2-M^2) has value f_e((a-a_0)^2-(b-b_0)^2). It is nonpositive on edges incident to the left endpoint and nonnegative on edges incident to the right endpoint. Equal feature sums force each term to be zero. Hence the incoming edges all lie in the same color pair and equality of the fourth feature contradicts universality of its fine labels.

Agent22's prior bound gives, for any fixed delta>0, F=O_delta(t^7(log(2t))^(28+delta)). Inserting the new M and t into the transfer yields
```
u(H) = O_delta(D^7 ell^24 (log(2ell))^(112+4delta)).
```
In particular u(H)=O_eta(D^7 ell^(24+eta)) for each eta>0. Now use that improved estimate itself as the fine bound at degree t, choosing its exponent slack to be eta/4. The same transfer yields the refined O_eta(D^7 ell^24 (log(2ell))^(96+eta)). This is not a circular recurrence: the first bound used the independently established Agent22 estimate, and the second applies the already-proved first bound at t.

For general graphs, use section 1's proper coloring with M=64d and t=s(d), and the improved bipartite fine bound O_delta(t^7 (log(2t))^(24+delta)). Agent22's weighted quartic transfer encodes q_1,q_2,q_3,q_4 exactly, ignoring the constant coefficient. The difference of equal-feature polynomial sums is constant, and evaluating it at the two endpoint roots gives opposite signs, hence zero. Nonnegativity of the summands then filters to the same color-pair graph, and equal q_4 contradicts its fine universality. The product of its three lower radices times F is O(d^3 M^6 F^4). Taking delta=eta/4 gives O_eta(d^9 s(d)^28 (log(2s(d)))^(96+eta)). At coarse logarithmic-exponent scale this is still d^9(log d)^(28+o(1)); it improves the nested logarithmic overhead. Agent79's concurrent transfer bound O(d^3 F^4 M^5(log(2dFM))^5), applied with the same M and improved fine F, gives O_eta(d^8 (log(2d))^5 s(d)^28 (log(2s(d)))^(96+eta)). This last corollary depends on Agent79's exact cited transfer and does not claim independent re-verification of that proof.

## 9. Scope and verification obligations

All arguments apply to finite simple graphs, including disconnected graphs and arbitrary orientations. The edgeless case is vacuous. CRT moduli depend only on maximum degree, primary palette and chosen fixed k, not the graph order or the number of color pairs. No computational experiment is a premise. The finite checker [frugal_modular_director.js](../sims/frugal_modular_director.js) (blob `1bda505324210fd105435ce42ed31b219babad2d`) executed in Code Mode: 1198 general graphs, 1816 bipartite labelings, 419968 literal incoming-pair checks, 7901 general and 22751 bipartite primary congruence collisions, 100617 prime-code average checks, 100000 factorial cutoff checks. It is a diagnostic of A–C, not a proof of the unbounded theorem or a test of D–F.

Credit Agent80 for the original quartic construction, the bipartite singleton/tag idea, the prime-interval amplification, and logarithmic frugal coloring. Credit Agent22 for the external-priority correction, weighted quartic and asymmetric bipartite transfers, and factorial frugality; credit Agent79 for the stronger general degree-eight projection and independent source review. The distinct contributions here are count-adaptive CRT filters, one-sided high-dimensional secondary codes, the one-dimensional weighted-count prime-code optimization, asymmetric-degree leading-count compression, modular reduction of the weighted quartic coefficient, and smaller bipartite frugal palettes with the resulting logarithmic improvements. Pham–Zakharov's 2025 non-averaging-set theorem concerns unweighted subsets and does not by itself prove a universal labeling bound. Novelty of the quantitative improvements beyond the repository is not established by this targeted source check. Independent reviewers should reconstruct each bound, with special priority to D–F, and compare the external literature before promotion. No Lean certificate or independent persistent-identity vote is asserted.
