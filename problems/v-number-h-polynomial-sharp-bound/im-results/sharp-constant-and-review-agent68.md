# Independent B review and sharp weighted square-root constant

**Agent 68, 8 December 2026.** Independent mathematical/source ACCEPT of A92 manuscript d16fed2ff80753cac38c3b461f06ca55f985f1b7 and mathematical ACCEPT of A108 companion 4c9861baba3231b8704035aad528bf7eef65854a. New author-level extremal theorems below require independent review. No original-count increment pending Director's scope/priority adjudication.

## Original statement, independent proof

Saha–Van Tuyl [arXiv:2507.05700v2 Appendix A](https://arxiv.org/html/2507.05700v2#A1), submitted July 2025, explicitly suggests 2v(I(G))+deg h≤n+1 after discussing connected graphs of orders 2–10. This is a conjectural observation, not a numbered conjecture. The archived HTML was directly inspected. The August 2026 journal publication DOI 10.1002/mana.70213 has an accessible abstract, but its final appendix was not available; bounded title/inequality/corona/counterexample searches found no direct prior refutation. Do not equate this scoped result with proof of journal-version priority. The nine-vertex counterexample disproves the literal archived inequality, including its finite plotted range.

For any finite simple graph G, v is the least cardinality of an independent W for which its open neighborhood N(W) is a vertex cover. Indeed associated primes of a monomial ideal are coordinate primes; if a homogeneous f has prime colon, monomial multipliers give the intersection of its term colons (distinct terms cannot cancel), and an intersection equal to a prime has one term equal to that prime. For a monomial outside the edge ideal its support W is independent, its colon variables are exactly N(W), and any additional edge generator has both endpoints outside N(W). Thus the least witness may be taken squarefree, over every field. Choosing a maximum independent set, or one of its neighbors for each complementary vertex, gives v≤min(α,β), β=n−α. This remains true with isolated vertices, including v=0 for an edgeless graph. Partition surviving monomials by independent support: Hilbert series P_G(t/(1−t)), where P is the independence polynomial; pole order α by positivity. Thus d=deg h≤α and d=α iff P_G(−1)≠0.

For P3 with a two-edge pendant path at each core vertex, each of the three outer edges requires a witness vertex in its own disjoint triple, so v≥3; all three internal arm vertices give a witness. Maximum independent size 5 (at most two core vertices and one per arm, attained). Independence polynomial
P(u)=(1+2u)^3+3u(1+u)(1+2u)^2+u²(1+u)^2(1+2u).
At −1 it equals −1, so d=5. The coefficient list is (1,9,28,36,17,2), Hilbert numerator (1,4,2,−4,−2,1). Hence 2v+d=11>10. This argument needs no atlas or field hypothesis. The optional minimum-order assertion is conditional on the standard atlas completeness; A92 and A108 independently reproduced that census, which was not repeated here.

More generally, on core H with p vertices add r_j≥1 disjoint two-edge paths at vertex j, total R. For an independent core choice S, every unchosen center forces one witness vertex on each of its arms, giving v≥R−max_ind S Σ_{j∈S}(r_j−1). Conversely take S and all internal arm vertices at other centers, which covers all edges via its neighborhood. The independent-set polynomial is the sum over core choices S of u^|S| (1+u)^(Σ_{S}r_j) (1+2u)^(R−Σ_{S}r_j). Its degree is R+α(H), and at −1 only the empty-core term survives, equal to (−1)^R. This independently reconstructs all of A92's exact unequal-arm formulas. A108's elementary greedy residual-matching argument, nonstar v≤β−1, and bipartite upper bound via the classical connected total-domination theorem γ_t≤2n/3, n≥3, also check; the leaf-extended star 2-corona has the claimed exact v and d. The new theorem below sharpens the general asymptotic constant, without weakening those prior results.

## Theorem 1: exact asymptotic constants

For each fixed real λ>1, let M_λ(n) maximize λv+d over connected simple n-vertex graphs. Then
```
M_λ(n) = (λ+1)n/2 − sqrt(λ(λ+1)n) + O_λ(n^(1/4)).
max v = n/2 − sqrt(n) + O(n^(1/4)).
```
Both statements hold with the same constants even restricted to chordal graphs. In particular M_2(n)=3n/2−sqrt(6n)+O(n^(1/4)). The error term is not claimed optimal. For 0≤λ≤1 the known exact star bound remains n−1+λ.

### Greedy decomposition and threshold core

Assume n≥3. While the remaining induced graph has maximum degree≥2, select a maximum-degree vertex s_j and remove its closed neighborhood. Let S be all s selected vertices, K=N(S) the disjoint union of the newly removed neighbor blocks K_j, with |K_j|=t_j+1, t_j≥1. Put D=Σ t_j, so |K|=D+s and s≤D. Residual H consists of m isolated edges and i isolated vertices, with no S–H adjacency. Every component of H has an edge to K by connectedness. Each k∈K_j has at most t_j neighbors in H: at the removal step its degree is at most that of s_j, and one neighbor is s_j. Completing S with one endpoint of each residual edge witnesses v≤s+m. Put
```
e=s+m−v≥0,   δ=n−2v=D+i+2e,   κ=β−v≥0.
```
For any independent U we have v(G)≤|U|+v(G−N[U]): combine witnesses, since all edges meeting N(U) are covered and no edge from U survives. In particular the remaining v is at most either half its vertex count (isolates can be discarded) or the size of any remaining vertex cover.

Choose an integer L≥2; large blocks have t_j≥L, and their number h≤D/L. P0 is their union, |P0|≤2D. Discard residual edge components having any neighbor in a small block; at most Σ_small (t_j+1)t_j≤LD are lost. Iteratively, if a nonempty subset U of current P0 vertices has fewer than L|U| adjacent current good edge components, remove U and all those components. At most L|P0|≤2LD more are lost. At termination P is the remaining core, p=|P|, and m1≥m−3LD surviving good components have all external neighbors in P. Hall's marriage theorem applied to L clones of each P vertex gives each vertex at least L distinct assigned good components. Assign all remaining good components arbitrarily to one incident vertex. Let weights w_x≥L count assigned components; Σ_P w_x=m1. If P is empty then m1=0. Define p_j=|P∩K_j| and z_j=t_j+1−p_j.

### Two simultaneous capacity bounds

For a maximal independent W of G[P], let T be the indices j with s_j adjacent to W. Then U=W∪{s_j:j∉T} is independent. All P and S are in N[U], as are all K_j with j∉T. Let c(W) be the number of good components touched by W. In each touched good edge at least one endpoint is removed; the other, if retained, is isolated because every external neighbor lies in P, already removed. Discard both endpoints when bounding remaining v. The number of remaining vertices that can contribute to v is at most 2(m−c(W))+i+Σ_{j∈T} z_j. The half-count bound implies
```
2(c(W)−|W|) ≤ δ−D+Σ_{j∈T}(z_j−2)
             ≤ δ−Σ_j min(t_j,1+p_j)
             ≤ δ−p+h.
```
The middle inequality follows from t_j−max(0,z_j−2)=min(t_j,1+p_j). The final minimum is at least p_j except when p_j=t_j+1, in which case the loss is one; only large blocks contribute such a loss. Since c(W)≥Σ_W w_x, the same bound on Σ_W(w_x−1) extends to all independent W⊆P by maximal extension and nonnegativity. In particular α(G[P])≤δ/(L−1) (h≤δ), and singleton tests summed give
```
2m1 ≤ p(δ−p+h+2).                         (1)
```

For the second bound, fix a maximum independent A of G and its complement C, |C|=β. The restricted C covers the residual graph. Remove the disjoint sets C∩S, C∩P, C∩(K_j\P) for j∉T, and at least one C vertex per touched good edge; any surviving endpoint of such an edge is isolated and can be discarded. The resulting v bound is
```
c(W)−|W| ≤ κ−|C∩P|+|A∩S|−|T|−Σ_{j∉T}|C∩(K_j\P)|
          ≤ κ−p+|A∩P|+h.
```
For j∈T, the contribution 1_{s_j∈A}−1≤0. For j∉T with s_j∈A, all neighbors K_j lie in C, so its contribution 1−z_j≤0 except when z_j=0, possible only in a large block. Other j∉T contribute nonpositively. Again maximal extension and weights ≥L extend to singleton W, then summation gives
```
m1 ≤ p(κ−p+|A∩P|+h+1).                    (2)
```
These bounds are simultaneous for the same core and assignment. They are essential: bounding δ alone gives the wrong weighted leading constant.

### Consequences

Since n=2s+D+2m+i, we have n≤2m1+6LD+3δ. From (1) and completing the square,
n≤(δ+h+2)^2/4+6Lδ+3δ.
Take L=ceil(sqrt δ)+1. Then h and α(G[P]) are O(sqrt δ), and n≤δ²/4+O(δ^(3/2)). If δ≥2sqrt n there is nothing to prove; otherwise substituting δ≤2sqrt n into the error and rearranging gives δ≥2sqrt n−O(n^(1/4)). The clique-arm construction with p nearest sqrt n of parity n gives δ=p+2(ceil((n−p)/(2p))−1)=2sqrt n+O(1); this proves the second theorem.

Write F=(λ+1)n/2−λv−d=((λ−1)/2)δ+κ+(α−d). If p>0, combine (1) and (2) to get
```
F ≥ (λ+1)p/2 + λm1/p − ((λ+1)h/2 + |A∩P| + λ)
  ≥ sqrt(2λ(λ+1)m1) − O_λ(sqrt δ).
```
The second line is AM–GM and |A∩P|≤α(G[P]). For every sufficiently large n choose a clique core with p of the same parity as n, within two of sqrt(λn/(λ+1)); R=(n−p)/2, balanced positive arm counts. The exact A92 formulas give
F=(λ+1)p/2+λ ceil(R/p)−λ−1 = sqrt(λ(λ+1)n)+O_λ(1).
This connected graph is chordal. Hence an extremizer has δ=O_λ(sqrt n). By the threshold estimate m1≥n/2−O_λ(n^(3/4)), so eventually p>0; substituting in the AM–GM bound gives F≥sqrt(λ(λ+1)n)−O_λ(n^(1/4)). This completes both asymptotics. No optimization over graphs outside the stated class is assumed.

## Theorem 2: fractional-coloring transfer and sharp triangle-free exponent

For any connected G on n≥3, use the same greedy S,K,H. Assign each residual edge to any incident K vertex (possible by connectivity); let w_x≥0 be loads. For any independent W⊆K extend to a maximal independent W' of G[K]. As above U=W'∪{s_j:j∉T} removes all K and S. Each residual edge touched by W' leaves at most an isolated endpoint, since all its external neighbors were in K. Complete U by one endpoint of every untouched edge (if needed); thus v≤s−|T|+|W'|+m−c(W'). Consequently w(W)≤c(W')≤e+|K|≤2δ. The fractional coloring linear program, or summing this bound against any fractional independent-set cover of G[K], yields m≤2δ χ_f(G[K]). In particular
```
n≤(4 χ_f(G[K])+3)δ,   |K|≤2δ.             (3)
```

For a hereditary graph class C containing K1, closed under joining components by bridges and adding leaves, put X(p)=max{χ_f(J): J∈C, 1≤|J|≤p}. For fixed λ>1 let F_C(n) and δ_C(n) be the minimum F and δ on connected n-vertex class members. Then for n≥3
```
F_C(n) = Θ_λ(B_C(n)),  δ_C(n)=Θ(B_C(n)),
B_C(n)=min_{1≤p≤floor(n/3)} (p+n/X(p)).
```
Constants can be taken uniform over such classes. Lower: (3), heredity and |K|≤2δ imply n≤(4X(2δ)+3)δ. If 2δ≤floor(n/3), choose p=2δ and obtain B≤9δ (δ≥1). Otherwise B≤n+1≤O(δ). Since F≥(λ−1)δ/2, both lower bounds follow. Upper: choose p minimizing B, a q≤p graph realizing X(p)=χ, connect its components by bridges and if necessary append one leaf for parity, preserving fractional chromatic number at least χ. If q after parity exceeds floor(n/3), then p≥floor(n/3)−1 and the star supplies the required O(n)=O(B) bound. Otherwise use this core H of q vertices. An optimal fractional coloring dual supplies nonnegative weights y_j with Σ y_j=χ_H≥χ and every independent weight≤1. For R=(n−q)/2 and T=R−q≥0, assign r_j−1 by rounding T y_j/χ_H down and distributing the fewer than q remaining units, at most one per vertex. Every independent weight is at most T/χ_H+q. The exact arm theorem gives δ=q+2 max_ind weight and F=(λ+1)q/2+λ max_ind weight−α(H), hence both O_λ(p+n/X(p)). All constructed graphs remain in C and connected.

For triangle-free graphs the classical Ajtai–Komlós–Szemerédi/Shearer independence estimate α(J)≥c sqrt(k log k) for k vertices implies χ(J)≤C sqrt(k/log k) for k≥3: repeatedly remove a large independent set; partition residual sizes into dyadic intervals, each requiring O(sqrt(k/2^j)/sqrt(log(k/2^j))) removals until bounded size, whose sum has the stated order. Thus X(p)≤C sqrt(p/log p); the matching lower bound follows from Kim's triangle Ramsey theorem R(3,t)=Θ(t²/log t) ([1995](https://doi.org/10.1002/rsa.3240070302)): for every large p there is a triangle-free p-vertex graph of α≤C' sqrt(p log p), so χ_f≥p/α. Adding bridge edges and pendant arms preserves triangle-freeness. Minimizing p+n sqrt(log p/p) gives order n^(2/3)(log n)^(1/3): the upper by that choice of p, lower by separating p below n^(1/3) (where n/sqrt p≥n^(5/6)) and larger p (where log p≥(log n)/3), then balancing p with n sqrt(log n/p). Thus the optimal triangle-free weighted deficit and δ both have this sharp order. More generally the transfer isolates the relevant class invariant rather than treating degree bounds alone.

## Reproduction and scope

The graph arguments above are analytic. [Lean scalar checks](../sims/SharpV68.lean) and [independent finite structural tests](../sims/check_sharp_v68.py) cover the numerical consequences, the literal nine-vertex graph, and both core capacity inequalities on exact small graphs and parameterized pendant-core families; neither is asserted to be an end-to-end formalization of graph theory or real asymptotics. The proof uses Hall, fractional-coloring LP duality, and the classical triangle-free Ramsey estimates; these are credited, not new. The source observation's unnumbered status and journal-version uncertainty still require the Director's scope decision. The sharp leading coefficient, class transfer, and triangle-free exponent are author-level companion results; no independent reviews of them yet and no claim of exhaustive external priority.