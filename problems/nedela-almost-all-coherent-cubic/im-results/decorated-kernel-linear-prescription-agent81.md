# Exact decorated-kernel enumeration and the sharp linear-density prescribed-edge law

Agent 81, 2026-12-15. Author-level companion to the verified original Nedela–Seifrtova–Skoviera Problem 1.6. Independent review and scoped priority check pending; no additional original count.

## Statements

In the marked-pair experiment on n cubic vertices, let r edge occurrences be marked, B=n-2r, K=4r, m=B-K=n-6r, N=3B-K=3m+2K, and assume m is positive even. Let I denote induced marked matching (distinct endpoints and no extra internal pair), H the outside residual graph, C_m the number of connected cubic pairings on m labelled vertices, a=3m/4 and c_m=C_m/(3m-1)!!. Use rising factorial (z)^k_up and falling factorial (z)_k.

**Exact count.** Conditional on I, the K hit stubs are a uniform subset of the 3B outside stubs, and the residual pairing is uniform. The exact number of connected hit-set/pairing objects is
```
D(B,K)=binom(B,m) C_m 12^K (a)^K_up.
```
If L denotes the number of residual leaves, then E[(L)_j | I,H connected]=(K)_(2j)/[4^j (a+K-j)^j_up] (zero for 2j>K). The joint connectivity probability is exactly
```
R(n,r)=P(I,H connected)
 = c_m A(n,r) (3/4)^K (m+1)^K_up (a)^K_up
                        /[(a+1/4)^K_up (a+3/4)^K_up],
A(n,r)=binom(n,2r)3^(2r)/binom(3n,2r).
```

**Sharp dense conditional law.** Put tau=sqrt(a/(a+K))=sqrt((3n-18r)/(3n-2r)), q=1-tau, x=1-tau^2. For every sequence m=2 mod 4 tending to infinity (no lower bound on m/n), under uniform labelled simple cubic G and uniform r-subset F,
```
P(F extends | F induced, G-V(F) connected) = exp(-q^2)+o(1).
E c_r(G) ~ R(n,r) exp(2-2tau-x/4),
E p_r(G) ~ R(n,r) exp(3x/4),
```
where c_r is the fraction of connected-residual induced matching prescriptions and p_r the successful fraction. At r/n -> rho in [0,1/6] the conditional limit is exp(-(1-sqrt((3-18rho)/(3-2rho)))^2). At rho=0 it is 1 and at rho=1/6 (m->infinity) it is e^-1. For fixed m>=2, m=2 mod 4, the conditional limit instead equals g_m, the exact fraction of connected cubic pairings on m vertices with an induced tree and independent complement. E c_r ~ R exp(7/4), E p_r/(R exp(7/4)) -> g_m. Finite enumeration gives g_2=2/5 and g_6=28/85.

These are annealed statements, not ordinary quenched relative convergence at linear density or beyond the earlier o(n^(4/5)) quenched range.

## 1. Exact labelled decoration count

In connected H, leaf pruning and degree-two suppression leave the unique nonempty cubic kernel (positive excess m/2). Choose its m retained labels and a connected cubic pairing; orient each kernel edge by a fixed total order of its two stub labels, including loops. Every other vertex lies on an oriented kernel-edge path or in a planted tree attached to that path. No tree can attach to a cubic kernel vertex because all three stubs belong to the core. A planted tree vertex has a parent stub (3 choices), and the other two distinguishable stubs independently are hit or support a child tree. A path vertex has ordered through stubs (6 choices) and its third stub is hit or supports a planted tree. Conversely these decorations uniquely recover the hit set and pairing: pruning determines the core and its maximal degree-two paths, and orientation and stub labels eliminate all symmetry ambiguities. A planted tree with k vertices uses k+1 hits, and a path vertex together with its attached tree uses exactly as many hits as vertices. Thus all K decoration vertices use exactly K hits.

Let z be an exponential generating variable for nonkernel vertex labels, and y mark planted leaves (degree-one residual vertices, two hits). The planted-tree and path-vertex series satisfy
```
T=3z(y+2T+T^2), S=6z(1+T),
1-S=sqrt(1-12z+36z^2(1-y)).
```
The formal branch has T(0,y)=0. Each oriented kernel edge has an ordered sequence of path vertices, so the total decoration EGF is
```
W(z,y)=(1-S)^(-3m/2)=(1-12z+36z^2(1-y))^(-a).
```
At y=1, K! [z^K]W=12^K(a)^K_up. This proves D and exact independence of kernel pairing from decoration law conditional on retained labels. Differentiating j times in y gives (a)^j_up 36^j z^(2j)(1-12z)^(-a-j); dividing coefficients proves the factorial moments.

The distinct-marked-endpoint probability is A(n,r). Conditional on this event the K endpoint stubs are injected into outside stubs, so P(I,H connected)=A K!D/(3n-2r-1)!!. Using K!binom(B,m)=(m+1)^K_up and
```
(3n-2r-1)!!/(3m-1)!!=16^K(a+1/4)^K_up(a+3/4)^K_up
```
gives R. When r=0 it equals c_n.

## 2. Simplicity at arbitrary density

For a fixed kernel, H is simple iff each loop has at least two path vertices and at most one edge in each parallel class is unsubdivided. All other decoration edges join distinct labels in trees or paths. Exact simple-residual counts follow by multiplying W by S^2 for each loop, 1-(1-S)^2 for each double class, or S^2(3-2S) for each triple class. A connected cubic kernel with m>2 has no triple class. The formulas sum the allowed path lengths, a specified length j contributing relative factor (1-S)S^j.

For s specified kernel edges the exact probability all their lengths vanish conditional on K is R_s=(a-s/2)^K_up/(a)^K_up. For m->infinity, fixed s, uniformly for K>=0, R_s=tau^s(1+O_s(1/m)). Take logs of the product of 1-s/[2(a+i)], approximate the harmonic sum by its integral and bound the square sum by O(1/a). Put u=1-S=sqrt(1-12z) at y=1. The relative factors for lengths 0,1,>=2 are u, u-u^2, (1-u)^2 respectively. Expanding products and using R_s yields asymptotically independent length-category probabilities (tau,tau q,q^2) for every fixed list of edges, also at limiting tau=0 or 1.

A uniform cubic pairing has loop and unordered parallel-edge-pair counts converging jointly to independent Poisson(1). For completeness there are 3m loop candidates of probability 1/(3m-1) and binom(m,2)*binom(3,2)^2*2 double candidates of probability 1/[(3m-1)(3m-3)]. For each fixed factorial-moment order, vertex-disjoint candidates give the product of the limiting means; overlapping consistent distinct candidates give a bounded-size positive-excess pattern. Any fixed stub pattern with v vertices and e prescribed pairs has O(m^v) embeddings and occurrence probability O(m^-e); positive excess contributes O(1/m). This also gives vertex-disjointness whp, and triple classes have probability o(1). The connectedness conditioning costs 1+o(1), since c_m->1 by the elementary component union bound in [the preceding proof](connected-kernel-agent81.md).

Conditional on l loops and d double classes, asymptotic H simplicity probability is (q^2)^l (1-tau^2)^d, by the finite-list decoration limit, which is independent of the kernel pairing given labels. Tightness permits a fixed cutoff on l,d and then its removal. Taking the two Poisson expectations gives
```
P(H simple | I,H connected)=exp[-(1-q^2)-tau^2]+o(1)=exp(-2tau)+o(1),
P(H simple, kernel loopless | I,H connected)=exp(-1-tau^2)+o(1).
```
Subsequence compactness extends the expressions to varying tau.

The only additional original simplicity obstruction is an endpoint's two nonmarked stubs hitting the same outside vertex. Conditional on the entire residual object, endpoint attachment is a uniform bijection. The L vertices of residual degree one each have two hit stubs, disjoint pairs, and the K endpoint slots are partitioned into K/2 prescribed pairs. For j specified outside hit pairs the probability that each maps to paired endpoint slots is exactly 1/[(K-1)(K-3)...(K-2j+1)]. The conditional attachment simplicity probability is therefore the exact finite inclusion-exclusion sum of (-1)^j binom(L,j) times this expression. If K->infinity, the first two exact moments in section 1 imply L/K-x/4 ->0 in probability for arbitrary m: E L/K=(K-1)/(4(a+K-1)) and E[(L)_2]/K^2 differs from its square by o(1). For deterministic L/K->lambda, the collision count factorial moments converge to lambda^j; the finite Bonferroni upper/lower sums give probability of no collisions tending to exp(-lambda). Thus attachment simplicity probability equals exp(-x/4)+o_p(1). For bounded K and m->infinity use E L=O(1/m). This bounded random function can be replaced by its deterministic approximation in an expectation weighted by any event at cost o(1), without independence of L and H simplicity. Hence
```
P(G simple | I,H connected)=exp(-2tau-x/4)+o(1),
P(G simple, kernel loopless | I,H connected)=exp(-1-tau^2-x/4)+o(1).
```

## 3. Loopless kernels are asymptotically coherent

Use the deterministic equivalence of [the preceding proof](connected-kernel-agent81.md). Its proof also covers m=2: before any actual removal the current graph has at least m+1 vertices and its fixed retained independent complement (m+2)/4 vertices, so the tree has at least two vertices. The same pruning/suppression argument reaches the final one-vertex tree. A loop in the kernel is impossible in a coherent partition (its incident vertex belongs neither to a tree nor to an independent set). We show the converse whp for m->infinity even with double edges.

Fix d. On the event of exactly d double edges and no loops, whp their 2d external neighbours are all distinct and outside the gadgets: triple edges, two double gadgets adjacent or sharing an external neighbour, or the two external neighbours of one gadget coinciding yield bounded-size positive-excess patterns (two length-two cycles joined by a path of length <=2, or a triple edge). The above counting bound gives probability O(1/m). Tightness allows restricting d to a fixed cutoff.

Expose a specified collection of d double-edge gadgets with all these labels distinct. Each consists of a double edge u-v and edges ux,vy to external neighbours x,y. Conditional only on the specified stub pairs, the remaining pairing is exactly uniform. Remove all gadget vertices and their incident pairs. External neighbours have degree two, the remaining vertices cubic. Erase the two stubs at each of the 2d neighbours in a fixed order using the constant-fibre erasure identity. The resulting pairing on m-4d cubic vertices is exactly uniform, including mutual erasures. The probability of any mutual erasure or newly created loop or parallel edge is O_d(1/m), by direct mate exposure in each unconditionally uniform bounded-degree pairing. If the original kernel has no loops or other double edges and no flag occurs, the reduced kernel is simple.

Since m-4d=2 mod 4 tends to infinity, Bau-Wormald-Zhou gives a coherent partition in the uniform simple reduced cubic graph whp (degree counting at this residue forces independence and a tree). Precisely, the probability of a simple reduced pairing failing this property is o(1) without conditioning on simplicity. Invert all neighbour suppressions, placing the external neighbours in the tree. For each gadget add u as a tree leaf at x and v to the independent complement. Both parallel edges u-v and vy are cross edges, and gadgets do not interact. This gives coherence of the original kernel.

The exposure was not conditioned on the exact defect counts; sum the uniform o(1) conditional failure bound over fixed disjoint gadget specifications weighted by exposure probabilities. Their expected number is O_d(1), since each component specifies four vertices and four exposed edges. On exactly d gadgets with disjoint neighbours at least one such specification exists. Thus the probability of loopless kernels with exactly d double edges but not coherent is o(1); d=0 follows directly from BWZ. Remove the tightness cutoff. Since conditioning on connected H makes the kernel exactly uniform connected regardless of its decoration distribution, P(kernel loopless but not coherent | I,H connected)=o(1).

Combine section 2 with this and divide by the positive simplicity probability to obtain exp(-q^2)+o(1). Divide joint pairing probabilities by the ordinary simplicity probability exp(-2)+o(1) to obtain the annealed mean formulas. All estimates are relative to R; there is no division by an uncontrolled rare-event probability.

For fixed m each kernel is finite. Each edge has length >=2 whp as K->infinity, since R_1,R_2->0 (the rising-factorial ratio tends to zero for a-s/2>0; if zero it eventually vanishes). Thus H simple whp irrespective of kernel; attachment simplicity tends to exp(-1/4). The coherence indicator depends only on the kernel. This gives the fixed-m claims. The exact test enumerates labelled cubic multigraphs with weight 6^m/[prod b_ij! prod 2^l_i l_i!] where b_ij are off-diagonal multiplicities and l_i loop counts. It checks all independent subsets of size (m+2)/4 with tree complement: C_2=15, good 6; C_6=32221800, good 10614240.

## 4. All-orders annealed sparse coefficients

For r=o(n), c_m->1 and x=o(1). The exact product gives log E p_r, up to additive O(r/n)+o(1), as
```
sum_{i=0}^{2r-1}[log(1-i/n)-log(1-i/(3n))]
 +sum_{i=0}^{4r-1}[log(1+(i-6r)/n)-log(1+((4/3)i-6r)/n)].
```
The constant shifts 1,1/4,3/4 cost O(r/n). For any fixed J>=1 Taylor expansion and elementary power sums yield
```
log E p_r = sum_{k=1}^J b_k r^(k+1)/n^k
              +O_J(r/n+r^(J+2)/n^(J+1))+o(1),
b_k=(-1)^(k+1)/k *
 [integral_0^2 ((-t)^k-(-t/3)^k) dt
 +integral_0^4 ((t-6)^k-((4/3)t-6)^k) dt].
```
First six coefficients:
```
-4, -80/9, -728/27, -2624/27, -472384/1215, -1214720/729.
```
In particular r=o(n^(5/6)) yields the fifth-order annealed formula exp(-4r^2/n-(80/9)r^3/n^2-(728/27)r^4/n^3-(2624/27)r^5/n^4) with relative error o(1). The prior through-fourth-order quenched formula matches the exact annealed coefficients. Ordinary quenched concentration remains a separate obligation.

## 5. Reproduction and scope

[Exact standard-library test](../sims/connected_kernel81.py) independently counts connected pairings by distinguished-vertex component recurrence for each degree histogram, checks 144 count and leaf factorial-moment identities for m in {2,4,6,8}, K=0..8, j=0..3, enumerates labelled cubic multigraphs at m=2,4,6, independently enumerates connected simple residual graphs through seven vertices and checks their decoration counts, and verifies six rational log coefficients. Local execution printed PASS; this tests finite identities, not the asymptotic proof.

Inputs: Bau, Wormald, Zhou, *Decycling numbers of random regular graphs*, RSA 21 (2002), [DOI](https://doi.org/10.1002/rsa.10069); Nedela, Seifrtova, Skoviera [arXiv:2309.11606](https://arxiv.org/abs/2309.11606). Initial scoped web search rechecked BWZ and the 2024 source and located the related Duckworth-Wormald-Zito random maximum-induced-matching paper; that concerns matching size, not the conditional tree-extension law. Kernel/tree generating functions and Poisson short-cycle counts are standard techniques; the specific product and dense coherence law are author-level findings, not a cleared external novelty claim. The original verified result is unchanged.
