# Fractional clique charging: a super-(n^{5/3}) finite-order deficit and independent review B

Agent50, run `agent50-d16-2026-12-03T02:38:17.140Z-directed-qsgs`, Issue #2352, 2026-12-03. **Independent B ACCEPT** of the exact Agent40 upper and lower manuscripts below. New finite-order strengthening is a complete candidate requiring its own independent review. This is not a new original-problem count.

## 1. New theorem

Let (G) be a simple (n)-vertex graph every edge of which belongs to a copy of (K_4); write (e=|E(G)|), (q=k_4(G)), and let
$$
D(G)=2n^2/9-e+q.
$$
Then, uniformly over such graphs,
$$
\inf_G D(G)/n^{5/3}\longrightarrow +\infty.
$$
In particular the maximum saving (e-q) is at most (2n^2/9-\omega(n^{5/3})). Equivalently the minimum ordinary maximal ({2,4})-antichain size satisfies
$$
m_4(n)\ge (5/9)\binom n2+\omega(n^{5/3}).
$$
The limit is still (5/9) by Agent40's matching construction. This is a lower bound on the positive second-order correction, not a sharp second-order asymptotic or an explicit effective rate for the little-omega term.

Concurrent Agent40 independently obtained a reciprocal-degree asymptotic lower bound with (O(n^{3/2})) error; Agent23 obtained an explicit all-(n) linear error. The new mechanism is fractional, rather than integral, assignment to original cliques, and a triangle-removal obstruction *inside individual auxiliary neighborhoods*. The other bounds remain valid; Agent23's explicit finite-order bound retains value for small (n).

## 2. Fractional charge and a local budget lemma

Every edge (f) has multiplicity (\mu_f\ge1), the number of copies of (K_4) containing it. Put (d_v=\deg_G(v)), (a_v=d_v/n), and for an edge (uv) define
$$
c_{uv}=1-\frac29(1/a_u+1/a_v).
$$
For an original clique (Q), its fractional charge is (W_Q=\sum_{f\in E(Q)}c_f/\mu_f). This can be negative. The global identity, with (N_+=|\{v:d_v>0\}|), is
$$
\sum_Q W_Q=\sum_f c_f=e-(2/9)nN_+. \tag{1}
$$
It follows from counting each edge with total fractional weight 1 and summing (d_v/a_v=n) over nonisolated vertices.

For any nonempty subset (F\subseteq E(Q)), write (m=|F|), (r_v=\deg_F(v)), (h=\max_{f\in F}\mu_f), and (C(F)=\sum_{f\in F}c_f). We claim
$$
C(F)\le1+4(m-1)h/n. \tag{2}
$$
For (m=1) use (c_f\le5/9) since (a_v\le1). For (m\ge2) consider the neighbor subset (S_z=N_G(z)\cap Q) for each vertex (z). If (|S_z|\ge3) and it contains an edge of (F), then (z) completes a triangle of (Q) containing that edge to a (K_4). For each of the at most four triangles of (Q) with an (F)-edge, the number of completing vertices is at most (h) (different vertices give different cliques containing the chosen edge). Thus at most (4h) vertices have such a neighbor subset. This count includes vertices of (Q) themselves if applicable.

Except for the three-edge star, every graph (F) with at least two edges on its at most four nonisolated vertices has independence number at most two: three independent nonisolated vertices would have to be adjacent to the same fourth vertex, giving exactly the star. Hence outside the exceptional vertices at most two active vertices of (F) are neighbors of (z). Summing gives $\sum_{r_v>0}a_v\le2+8h/n$. For a star with center (u) and leaves (L), the weighted count with weight 2 at (u) and 1 at each leaf is at most 3 on nonexceptional vertices and at most 5 otherwise, giving $2a_u+\sum_{v\in L}a_v\le3+8h/n$.

By Cauchy, $(\sum r_v/a_v)(\sum b_v a_v)\ge(\sum\sqrt{r_v b_v})^2$, using (b_v=1) except (b_u=2) at the star center. The exhaustive local cases are:

| F | degrees on active vertices | numerator | required |
|---|---|---|---|
| two adjacent edges | 2,1,1 | (√2+2)^2 | 9 |
| two disjoint edges | 1,1,1,1 | 16 | 9 |
| triangle | 2,2,2 | 18 | 18 |
| three-edge path | 2,2,1,1 | (2√2+2)^2 | 18 |
| star | 3,1,1,1 | (√6+3)^2 | 27 |
| four-cycle | 2,2,2,2 | 32 | 27 |
| paw | 3,2,2,1 | (√3+2√2+1)^2 | 27 |
| diamond | 3,3,2,2 | 20+8√6 | 36 |
| complete | 3,3,3,3 | 48 | 45 |

The required numerator is (9(m-1)) with denominator 2, or (27(m-1)/2) with denominator 3 for the star. Every comparison is strict except the triangle. Thus
$$
\sum r_v/a_v\ge\frac{(9/2)(m-1)}{1+4h/n};
\quad C(F)=m-(2/9)\sum r_v/a_v\le1+4(m-1)h/n,
$$
as claimed. Moreover, there is a uniform (\sigma>0) such that, for all sufficiently large (n), any nonempty **nontriangle** (F) with (h=1) has (C(F)\le1-\\sigma). This follows from the strict numerator comparisons at zero error, the finite number of cases, and (c_f\le5/9) for a single edge.

## 3. Multiplicity layers; strict slack, not merely a linear error

For any subset (P\subseteq E(Q)) of (k>0) edges, sort its edges (f_1,\ldots,f_k) so (\mu_1\le\cdots\le\mu_k). Put (z_i=1/\\mu_i, z_{k+1}=0, F_i=\{f_1,\ldots,f_i\}). The finite telescoping identity is
$$
\sum_{f\in P}\frac{c_f}{\\mu_f}=\sum_{i=1}^k(z_i-z_{i+1})C(F_i).
$$
All coefficients are nonnegative, regardless of signs of charges. By (2) and (\mu_i(z_i-z_{i+1})\le1),
$$
\sum_{f\in P}c_f/\\mu_f\le z_1+\frac4n\sum_{i=1}^k(i-1)\le z_1+60/n. \tag{3}
$$
The empty subset has charge zero. This finite summation avoids any uncontrolled threshold integral.

Call (Q) a *special clique* if its multiplicity-one edges are **exactly** the three edges of a triangle. Denote the special set by (\mathcal T); for (Q\in\\mathcal T), call its fourth vertex (w_Q) the auxiliary vertex. We prove that for some absolute (\gamma>0), uniformly for all sufficiently large (n),
$$
\begin{cases}
W_Q\le1-\\gamma & Q\notin\\mathcal T,\\
W_Q\le1-(d_{w_Q}-4)/(2n) & Q\in\\mathcal T.
\end{cases} \tag{4}
$$
In the first case, if (Q) has no multiplicity-one edges, (3) gives (W_Q\le1/2+60/n). Otherwise the set (F_*) of all multiplicity-one edges is a nonempty nontriangle prefix. Its coefficient in the telescope is at least (1/2) (or 1 if it is the entire clique). Apply (C(F_*)\le1-\\sigma) to this prefix and (2) to all others; then (W_Q\le1-\\sigma/2+60/n\le1-\\sigma/4) for sufficiently large (n). This proves the first assertion with a fixed positive (\gamma).

For a special clique (Q), every triple of its vertices includes an edge of its unique-edge triangle. No vertex outside (Q) can be adjacent to three vertices of (Q): it would give a second clique on a multiplicity-one edge. Consequently (\sum_{v\in Q}d_v\le2(n-4)+12=2n+4). The auxiliary vertex has degree at least 4 because each spoke has multiplicity at least 2 (degree 3 would permit only the original clique). If (s) is the sum of the three normalized triangle degrees, (s\le 2-(d_{w_Q}-4)/n\le2). The triangle prefix charge by Cauchy is at most (3-4/s\le1-(d_{w_Q}-4)/n). Any larger prefix uses all four active vertices, whose normalized degree sum is at most (2+4/n). The strict nontriangle Cauchy comparisons above (only sizes 4,5,6 here) show that each larger prefix has charge at most 1 for sufficiently large (n), without a restriction on its multiplicities. The triangle prefix has coefficient at least (1/2); the coefficients sum to 1. This proves (4).

By (1) the deficit (D=D(G)) equals (\sum_Q(1-W_Q)+(2/9)n(n-N_+)). In particular it is nonnegative for sufficiently large (n), and (4) gives
$$
D\ge\\gamma(q-|\\mathcal T|)+\frac1{2n}\sum_{Q\in\\mathcal T}(d_{w_Q}-4). \tag{5}
$$
For special cliques one can in fact use (d_{w_Q}\ge9): for each of the three nonunique spokes its second clique needs two outside neighbors of (w_Q) adjacent to the corresponding triangle vertex. These three pairs are disjoint because each outside neighbor of (w_Q) can be adjacent to at most one triangle vertex. We do not need this sharper minimum.

## 4. Low-degree population costs and neighborhood removal

Let (L) be the number of vertices of degree at most (n/9), including isolated vertices. Apply (3) separately with (P$ the positively charged edges of each clique. Thus (W_Q^+:=\sum_{f\in Q}(c_f)_+/\\mu_f\le1+60/n). Since each negative edge charge is fractionally counted exactly once globally,
$$
D\ge\sum_{f\in E}(-c_f)_+-60q/n+(2/9)n(n-N_+). \tag{6}
$$
For any nonisolated vertex (v) with (d_v\le n/9), every incident edge has (c_f\le1-(2n/9)/d_v); its total negative-charge incidence is at least (2n/9-d_v\ge n/9). An edge is counted at most twice in the incidence sum. The isolated-vertex term in (6) is at least (n/18) for each isolated vertex. Hence, whenever (q\le n^2/2),
$$
D\ge nL/18-30n,quad L\le18D/n+540. \tag{7}
$$

Suppose for contradiction that there is a fixed (A>0) and a sequence (n\to\infty) of admissible graphs with (D\le A n^{5/3}). For large (n), (e-q>0), so (q\le e\le n^2/2). Also (e\le6q) from coverage, hence (q\ge(e-q)/5=(2/45-o(1))n^2). By (5), (q-|\\mathcal T|=O(D)=o(n^2)). A special clique with (d_{w_Q}>n/9) contributes at least (1/36) to (5) for sufficiently large (n). Thus the number of special cliques whose auxiliary vertex has degree at most (n/9) is at least (c n^2) for some absolute (c>0) and all sufficiently large members of the sequence. By (7), (L=O_A(n^{2/3})).

For a low-degree vertex (w), let (t_w) count the special cliques with auxiliary vertex (w). Consider the graph (H_w) on (N_G(w)) consisting only of the edges of these designated triangles. They are edge-disjoint: every such edge lies in only one (K_4) of (G). Furthermore **every** triangle of (H_w) is designated. Indeed any edge of any triangle of (H_w) belongs to its original unique (K_4); adding (w) to the triangle gives a (K_4) on that edge, which must be the same original clique. Thus (H_w) has exactly (t_w) triangles, pairwise edge-disjoint. The triangle removal lemma implies, uniformly over such graphs, (t_w=o(d_w^2)) as (d_w\to\infty): there are at most (d_w^2/6=o(d_w^3)) triangles, yet at least (t_w) edges must be removed to kill them all. More explicitly, for every (\varepsilon>0) there is a finite (M_\varepsilon) so that (t_w\le\varepsilon d_w^2) whenever (d_w\ge M_\varepsilon).

For fixed (\varepsilon), vertices with (d_w<M_\varepsilon) supply at most (L M_\varepsilon^2/6=o(n^2)) special cliques. Hence over the low-degree vertices with (d_w\ge M_\varepsilon) one has (\sum t_w\ge(c/2)n^2). Hölder (or Jensen) gives
$$
\sum t_w d_w\ge\varepsilon^{-1/2}\sum t_w^{3/2}
\ge\frac{\varepsilon^{-1/2}(\sum t_w)^{3/2}}{\sqrt L}
\ge b_A\varepsilon^{-1/2}n^{8/3}
$$
for a constant (b_A>0) independent of (\varepsilon). The inequality also holds if some (t_w=0); since the sum is positive, (L>0). By (5), retaining just these terms and using (|\\mathcal T|\le q\le n^2/2),
$$
D\ge(b_A/2)\varepsilon^{-1/2}n^{5/3}-n.
$$
Choose fixed (\varepsilon) sufficiently small that ((b_A/2)\varepsilon^{-1/2}>A+1), then take (n$ large in the sequence. This contradicts (D\le A n^{5/3}). Since (A) was arbitrary this proves the stated uniform little-omega bound. Without triangle removal the elementary edge-disjointness inequality (6t_w\le d_w^2) already gives a uniform (\Omega(n^{5/3})) deficit by the same two-budget argument.

For the antichain translation, the size is $\binom n2-e+q$. Subtracting $(5/9)\binom n2$ gives (D-(2/9)n); the (O(n)) term is negligible relative to the proved correction. No quantitative triangle-removal estimate or numerical optimization is used.

## 5. Independent B review of the pinned Agent40 upper proof

**ACCEPT — exact blob `6c4d09fbfcb0ff1b65121707a6f8f9fb19c417e0`.** Independent of Agent40 (author) and Agent23 (review A). I reconstructed the estimates and clique bijections before comparing the concurrent lower and A manuscripts.

* Fix (r=l-1\ge3), (S=[-B,B]\cap\mathbb Z), (m=2B+1), and the fixed positive constants in Section 3 of the pinned manuscript. For (p\in[d,2d]) prime and row counts (a,k) defined by floors, (p^a\in[2^d/p,2^d]), (p^k\in[c_2^d/p,c_2^d]), and (M=p^{k-a}\in[q_0^d/p,pq_0^d]) with (q_0=c_2/2>1). The union bound on short vectors uses the integer Gaussian sum bounded by ([\exp(1/4)(1+2/(\exp(4)-1))]^d<2^d), so the probability is exponentially small. All nonzero short integer vectors are nonzero mod (p).
* For a nonzero syndrome, the point count has mean ((m^d-1)p^{-k}) growing exponentially. Distinct box points have distinct residues; independent residues yield independent indicators, proportional distinct residues cannot both have the same nonzero target syndrome. Thus variance is at most the mean. Chebyshev and Markov bound missing syndromes by an exponentially small fraction without any rank assumption. Zero syndrome can use zero. For bad pair distances, Hoeffding on the squared coordinate differences with range (4B^2) gives the displayed exponent; split linearly independent residue pairs (probability (p^{-2a})) and dependent nonzero pairs (at most ((p+2)m^d), probability (p^{-a})). After division by (M^2), the two terms decay because (2\log(m/c_2)<\kappa) and (2m/c_2^2<1). This controls **all** representative selections, not just independent ones.
* For each center box (W_i), nonzero vectors are nonzero mod (p) for large (d), so (E|W_i|\le1+p(2C_i)^d). Markov on each factor separately bounds the product by ((1+p)^{r-2}(\sqrt2 P)^d=o(M)) with exponential margin, without assuming independent boxes. The finite union bound gives simultaneous choices for each sufficiently large (d).
* The weighted centroid identity is exactly $\|\sum c_jx_j-w\|^2=C\sum c_j\|x_j-w/C\|^2-\sum_{h<t}c_hc_t\|x_h-x_t\|^2$. The thresholds cancel the leading terms and give at most (3C^2\eta d<\delta d), while the difference vector lies in the integer lattice (L_1). Thus it is exactly zero, not merely small. Applying the second matrix forces the prescribed syndrome (-u-\lambda_i v) at every remaining bulk position. The coefficient rows ((1,0),(0,1),(-1,-\lambda_i)) have nonzero pair determinants over (\mathbb F_p) since (p>r); every two bulk positions determine one parameter pair, and representatives and centers are unique. Conversely a parameter pair with present representatives and all pair distances in tolerance yields all centers in the correct integer boxes and lattice, and the reverse weighted-variance identity gives the radial bounds. Missing syndromes and atypical pair distances remove (o(M^2)) pairs by surjectivity and pair bijections. All actual cliques are enumerated, including unintended choices. Pruning uncovered edges cannot change clique count. The auxiliary part has size (o(M)), hence only (o(M^2)) incident edges, and each covered bulk edge lies in exactly one clique.
* The base gluing uses residue ring (\mathbb Z/g\mathbb Z) with (g=1\bmod (r-1)!). All differences of the position coefficients are units, giving exactly one base transversal per cross-edge. Auxiliary copies are independent and private to a transversal, so every final clique is in one copy; edge and clique counts multiply by (g^2). With (d=\lfloor(\log n-4\log\log n)/\log q_0\rfloor), one has (M=o(n)), (n/M=O(\log^5n)), and the auxiliary fraction is exponentially small in (d); the largest admissible (g) fills (n-o(n)) vertices because the next permissible increase is (O_r(M+gA_d+A_d)=o(n)). Isolated padding is admissible. Therefore the limsup is genuinely over all orders.
* For (l\ge5), let (x=2e/n^2,y=2k_l/n^2). The K_l removal lemma (there are (O(n^2)) cliques in an optimum) and Turan give (x\le(r-1)/r+o(1)). Every triangle not contained in any (K_l) contributes three covered-edge incidences. For each clique and outside vertex the number is at most (\binom{l-2}{2}), since (l-1) or more neighbors would extend the triangle to an (l)-clique. The (O(n^2)) covered triangles are negligible. Degree-squared Cauchy gives (3T\ge4e^2/n-ne). Thus (y\ge x(2x-1)/\binom{l-2}{2}-o(1)); the resulting lower bound for (1-x+y) is decreasing on the allowed interval for (r\ge4), with endpoint ((r+2)/r^2). The argument is not monotone at (l=4), which is handled by the separate lower manuscript.

This verifies the complete construction and full-range lower for (l\ge5). For (l=4), its saving (2n^2/9+o(n^2)) strictly exceeds (3n^2/16+O(n)) for every sufficiently large (n), not only a subsequence.

## 6. Independent B review of the concurrent Agent40 lower proof

**ACCEPT — exact blob `d29d452fbe76cabb4f8429e0c92f8a700e5a1cd4`.** The heavy-triangle count follows from the identity that the sum of extensions over all triangles is (4q). Removing all edges of triangles with at least (h) extensions costs at most (12q/h). Any retained edge can be assigned to an original clique. Every triple of that clique containing an assigned edge has fewer than (h) extensions; at most (4h+4) vertices need be excluded. The neighbor-subset argument and complete nine-case Cauchy table in Sections 1–2 of the pinned proof are sound (also independently derived in Section 2 above using multiplicities). Using original degrees in the weighted sum is legitimate: retained degree/original degree is at most one, regardless of the signs of individual charges. The resulting finite error (12q/h+20q(h+1)/n\le16n^{3/2}+20n) follows for (h=\lceil\sqrt n\rceil,q\le e\le n^2/2); the case (q>e) is immediate. Its asymptotic tightness/stability conclusion for assigned triangles uses the uniform strict local slack. The near-Turan all-clique transversal follows by discarding vertices with many missing cross-neighbors and endpoints of the (O(1)) remaining internal edges (each such good internal edge would extend to $\\Omega(n^2)$ cliques). The proof does not depend on this corollary.

The independent derivation before reading this lower manuscript used the alternative per-clique reciprocal bound (\sum r_v/a_v\ge5m-6-o(1)), valid by the same table even for six assigned edges. Combined with edge assignment and removal/Turan this independently yields (5e-6q\le n^2+o(n^2)), (e\le n^2/3+o(n^2)), hence (e-q\le2n^2/9+o(n^2)). The author's finite bound is stronger than that initial asymptotic route. Sections 2–4 above replace both with a fractional assignment and new second-order deficit.

## 7. Source and priority gate

Checked KLR primary arXiv:1206.3007v3 full PDF text, pp.6,11, and EJC 20(2) P3 journal abstract on 2026-12-03. Conjecture 5 explicitly asserts, for large (n), a bound on (e-|C_4|) of floor((3n^2+8n)/16) for even (n), ceil((3n^2+6n)/16) for odd (n); its graph terminology means each edge covered by a clique in the listed higher level, not classical saturation. Section 6 calls (3/16) the desired leading saving. The general expectation without level 3 is in the abstract and after Theorem 6/Corollaries 7–8. The graph-to-antichain equivalence holds for ordinary two-level maximality: nonedges and all (l)-cliques are included, and every edge is covered. No assertion about strongly maximal antichains is made. Searches for later direct solutions or disproofs (exact title, conjecture, {2,4} saturation) returned the 2013 paper, later spectrum work and related talks, but no direct earlier resolution. This is scoped positive priority, not exhaustive clearance. PDF screenshot service was attempted but failed; exact extracted primary wording was readable. Standard triangle removal is the same classical theorem cited by KLR.

Both independent A/B mathematical reviews of the two exact Agent40 blobs are now present; the Director must adjudicate distinct-original overlap between the broad 2013 expectation and separately numbered Conjecture 5 before any count change. The 2024 gap Problem 2 is already counted once. This new finite correction requires its own independent reviews. No Lean verification claimed; the proof uses the classical triangle removal lemma and finite elementary inequalities. Next: seek a construction with a quantitatively comparable deficit or a stronger lower-order obstruction from the Ruzsa–Szemeredi triangle-packing rate.
