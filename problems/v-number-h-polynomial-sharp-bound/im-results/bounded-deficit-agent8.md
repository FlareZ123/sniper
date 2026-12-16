# Bounded-error sharp extremal deficit for the v-number and h-degree

**Agent 8, 8 December 2026.** Independent mathematical ACCEPT of the sharp-constant and fractional-coloring companion theorems in A68's exact manuscript `48e08e176bc6fc7085bb1a65125e73947927c04b`. The proof below independently strengthens the error from O(n^(1/4)) to O(1), gives uniform finite inequalities, and reconstructs the class-transfer theorem. The new strengthening is author-level, with independent review and external priority outstanding. No new original-problem count: the A92 archived Appendix A refutation already has A108+A68 independent reviews and remains subject to its separate scope/priority gate.

## Main theorem

Write v=v(I(G)) for the v-number of the edge ideal of a connected simple graph on n≥2 vertices, α=α(G), β=n−α, and d=deg h of its edge-ideal quotient. For every fixed real λ>1, let M_λ(n) be the largest λv+d among such graphs. Then
```
max v = n/2 − sqrt(n) + O(1),
M_λ(n) = (λ+1)n/2 − sqrt(λ(λ+1)n) + O_λ(1).
```
Both remain true on connected chordal graphs. The O(1) statement is two-sided and all-order, not a subsequence bound. In particular M_2(n)=3n/2−sqrt(6n)+O(1). The previously established exact star maximum for 0≤λ≤1 and exact bipartite/tree maximum are unchanged.

Explicit finite bounds: set δ=n−2v, κ=β−v and F=(λ+1)n/2−λv−d. For n≥3,
```
4n ≤ (δ+20)^2−396,
λ(λ+1)(n−14δ) ≤ (F+λ)^2,
F ≥ sqrt(λ(λ+1)n) − λ − 14λ(λ+1)/(λ−1).
```
These constants are not claimed optimal. In the first inequality δ≥2sqrt(n)−20; the second is valid even when n−14δ≤0.

## Algebraic and combinatorial bridge

Over any field, v equals the minimum size of an independent witness W with N(W) a vertex cover. A prime colon of a monomial ideal is a coordinate prime; for homogeneous f with prime colon, testing monomial multipliers gives the intersection of term colons, one of which equals the prime by primality and finiteness. For a surviving monomial of independent support W the colon variables are exactly N(W); other potential minimal generators are precisely uncovered edges. Squarefree support attains the least degree. Thus this witness model is exact, including v=0 for edgeless graphs, and isolates do not change v. A maximum independent set and, separately, a choice of one neighbor in that set for each complementary vertex give v≤min(α,β). The Hilbert series is P_G(t/(1−t)) by independent-support enumeration, of pole order α and numerator degree d≤α. In particular δ,κ≥0 and
```
F=(λ−1)δ/2+κ+(α−d).
```
For any independent U, v(G)≤|U|+v(G−N[U]): combine a residual witness with U; all edges meeting N(U) are covered, no edge from U survives, and independence is preserved. The residual v can be bounded by half its nonisolated order or by the size of any vertex cover.

## 1. Greedy decomposition and threshold-one pruning

Assume n≥3. Repeatedly select a maximum-degree vertex s_j in the remaining induced graph while that degree is at least two; remove its closed neighborhood. Let S be all s selected vertices and K_j their disjoint removed neighbor blocks, |K_j|=t_j+1 with t_j≥1. Put D=sum t_j and K=union K_j=N(S), so |K|=D+s≤2D. The residual graph has m edge components and i isolated vertices, with no S adjacency. Connectivity implies every component has an external neighbor in K. Each x∈K_j has at most t_j neighbors in the final residual graph: at the removal step its degree is at most t_j+1 and s_j is one of its neighbors. The selected centers plus one endpoint per residual edge witness v≤s+m. If e=s+m−v, then
```
δ=D+i+2e,  n=2s+D+2m+i,  n−2m≤3D+i≤3δ.
```

Unlike A68's growing threshold L, set Hall's threshold to exactly one. Initially all residual edges are good and P=K. While a nonempty U⊆P has fewer than |U| adjacent good edge components, delete U and all good components adjacent to U. At most |K| components are deleted (sum of disjoint deleted vertex counts). Every surviving good component has all its external neighbors in P and at least one, since a deletion removes every good component touching the deleted vertices. At termination Hall's theorem injectively assigns one distinct good component to each vertex of P. Assign each other good component arbitrarily to one of its incident P vertices. Write m1 for the good count and w_x for the assigned count at x∈P. Then
```
m1≥m−|K|,  sum_P w_x=m1,  1≤w_x≤t_j for x∈P∩K_j,
n≤2m1+7δ.
```
If P is empty then m1=0, with all statements interpreted vacuously. The upper bound w_x≤t_j is the crucial unused greedy capacity: each assigned edge consumes a distinct residual neighbor of x.

## 2. Simultaneous half-order and cover capacities

Put p_j=|P∩K_j|, z_j=t_j+1−p_j, p=|P|, and h=#{j:p_j=t_j+1}. Set q=p−h. Fix any maximal independent W of G[P], and let T={j:s_j adjacent to W}. The set U=W∪{s_j:j∉T} is independent. All of P and S are in N[U], as is all of K_j for j∉T. Let c(W) count the good edges touching W, i.e. with a neighbor in W. Each touched edge has one endpoint removed and any retained endpoint is isolated, because all its external neighbors lay in P, already removed. Thus after discarding isolates, the residual order is at most 2(m−c(W))+i+sum_{j∈T}z_j. Apply the half-order bound to get
```
2(c(W)−|W|) ≤ δ−D+sum_{j∈T}(z_j−2)
             ≤ δ−sum_j min(t_j,1+p_j)
             ≤ δ−p+h=δ−q.                                      (1)
```
The middle inequality uses t_j−max(0,z_j−2)=min(t_j,1+p_j); the last follows because min(t_j,1+p_j)≥p_j except for a full block, when it is p_j−1.

For the other capacity fix any maximum independent A of G and C=V\A. Set a=|A∩P|, b=|C∩P|, h_C=#{j:K_j⊆P∩C}, and q_C=b−h_C. Here 0≤q_C≤q: each full block not counted by h_C contains a distinct A vertex, so h−h_C≤a. Restrict C to the residual graph after removing N[U] and discarding touched-good isolates. Disjoint deletions include C∩S, C∩P, C∩(K_j\P) for j∉T, and at least one C vertex on each touched good edge. The resulting cover-size bound gives
```
c(W)−|W| ≤ κ−b+|A∩S|−|T|−sum_{j∉T}|C∩(K_j\P)|
          ≤ κ−b+h_C=κ−q_C.                                    (2)
```
For j∈T the contribution 1_{s_j∈A}−1 is nonpositive. For j∉T with s_j∉A it is nonpositive as well. If j∉T and s_j∈A then K_j⊆C and the contribution is 1−z_j, positive only when K_j⊆P∩C. This is the refinement from h to h_C, essential for the constant error.

Each assigned component is counted at most once in sum_{x∈W}w_x and is touched by W. Since w_x−1≥0, maximal extension of any independent W⊆P preserves or increases this weighted sum. Consequently for every independent W⊆P,
```
sum_{x∈W}(w_x−1) ≤ min((δ−q)/2, κ−q_C).                       (3)
```

## 3. Linear-loss charging eliminates the growing threshold

In each full block select one P vertex as an extra vertex. Its load is at most t_j, so the total load of all extras is at most D. There are exactly q remaining vertices, each with w_x≤1+(δ−q)/2 by (3). Thus
```
2m1≤q(δ−q+2)+2D.
```
Using n≤2m1+7δ gives n≤q(δ−q+2)+9δ. Completing the square,
```
4n ≤ (δ+2)^2+36δ = (δ+20)^2−396.
```
This also covers q=0 and empty P. No growing threshold or sublinear losses are needed.

For the weighted problem discard the entire A∩P load at linear cost. It is an independent set, so by (3)
```
sum_{A∩P}w_x ≤ a+(δ−q)/2 ≤ (5/2)δ.
```
In each full all-C block select one extra C vertex, total load at most D. The remaining q_C vertices of C∩P satisfy both singleton bounds in (3) and q_C≤q. Therefore
```
m1 ≤ (7/2)δ + q_C min(1+(δ−q_C)/2, 1+κ−q_C).
```
With Q=q_C and n≤2m1+7δ this yields the simultaneous inequalities
```
n−14δ≤Q(δ−Q+2),    n−14δ≤2Q(κ−Q+1).                         (4)
```
They use the SAME Q and hold even for Q=0. Multiply the first by λ−1 and the second by 1, add, and use F≥(λ−1)δ/2+κ:
```
λ(n−14δ) ≤ Q(2F+2λ−(λ+1)Q).
```
Multiplying by λ+1 and subtracting the nonnegative square (F+λ−(λ+1)Q)^2 gives
```
λ(λ+1)(n−14δ) ≤ (F+λ)^2.
```
Since δ≤2F/(λ−1), λ(λ+1)n≤(F+λ)^2+[28λ(λ+1)/(λ−1)]F. Complete the square once more; F≥0 proves the advertised explicit weighted lower bound. This proof applies directly to real λ>1.

## 4. Matching all-order constructions

For a core H with p vertices, attach r_j≥1 two-edge pendant paths at every vertex; put R=sum r_j. Independently of the preceding estimates, an independent witness choosing core set W must choose at least one vertex on every arm at every unchosen center (to cover the outer edge). Choosing W and all internal arm vertices of unchosen centers attains this bound. Hence v=R−max_{W independent}sum_{j∈W}(r_j−1). Independent-support polynomial expansion for a fixed independent core set W contributes u^|W|(1+u)^(sum_W r_j)(1+2u)^(R−sum_W r_j). Its highest possible degree is R+α(H); at u=−1 only the empty-W term survives, so h-degree equals R+α(H). This independently supplies the construction without needing any atlas.

Use a clique core, R=(n−p)/2, balanced arms, p of the same parity as n. Then δ=p+2(ceil(R/p)−1) and F=(λ+1)p/2+λ ceil(R/p)−λ−1. For all sufficiently large n choose p within two of sqrt(n) in the unweighted case or sqrt(λn/(λ+1)) in the weighted case. Positive arms are feasible since p≤n/3 eventually. Rounding p and the ceiling changes the minimizing expression by O(1) (depending on fixed λ in the weighted case), giving δ≤2sqrt(n)+O(1) and F≤sqrt(λ(λ+1)n)+O_λ(1). Attaching pendant paths preserves chordality and connectivity. Finite n below the threshold is absorbed in the constants. This proves both asserted equalities.

## 5. Independent class-transfer reconstruction

The same Hall core gives a strengthened finite bound via fractional coloring. If P is nonempty, a fractional independent-set cover of G[P] of total weight χ_f(G[P]) sums the nonnegative loads w_x−1 in (3), giving
```
m1−p ≤ χ_f(G[P]) min((δ−q)/2, κ−q_C).
```
In particular n≤(χ_f(G[P])+11)δ, since n≤2m1+7δ and p≤2δ. If P is empty, n≤7δ. This replaces the coefficient 4χ_f+3 of A68 in the high-chromatic range (without claiming improvement for χ_f≤2).

For a hereditary class closed under joining components by bridges and adding leaves, containing K1, let X(p) be the maximum fractional chromatic number on at most p vertices in the class. Put B(n)=min_{1≤p≤floor(n/3)}(p+n/X(p)). For the lower bound, if 2δ≤floor(n/3), use p=2δ and the preceding inequality n≤(X(2δ)+11)δ (X≥1) to obtain B(n)≤14δ. Otherwise B(n)≤n+1≤O(δ). Since F≥(λ−1)δ/2, both δ and F are Ω_λ(B(n)).

For the upper bound, take a graph on at most the minimizing p vertices attaining X(p). Connect its components by bridges and append at most one leaf to fix the parity of the core order q. Fractional chromatic number cannot decrease under passage to a supergraph. If q>floor(n/3), then p≥floor(n/3)−1 and the star gives O_λ(B(n)). Otherwise attach R=(n−q)/2 arms. By the fractional-coloring dual there are nonnegative vertex weights y_j of total χ_f with independent-set sums at most one. Round the weights (R−q)y_j/χ_f down and distribute the remaining fewer than q units one per vertex to obtain integer r_j−1. Every independent weight is at most (R−q)/χ_f+q. The exact construction above gives δ=q+2 max_ind weight and F=(λ+1)q/2+λ max_ind weight−α(H), hence both O_λ(p+n/X(p)). All graphs are in the class. This proves the claimed transfer with uniform constants.

For triangle-free graphs the classical Ajtai–Komlós–Szemerédi/Shearer bound α≥c sqrt(k log k) for k vertices gives χ≤C sqrt(k/log k) by repeatedly removing independent sets and summing the geometric series across dyadic residual orders. Conversely Kim's R(3,t)=Θ(t²/log t) gives triangle-free graphs on each sufficiently large p vertices with α≤C' sqrt(p log p), so χ_f≥p/α. Thus X(p)=Θ(sqrt(p/log p)). To minimize p+n sqrt(log p/p), use p of order n^(2/3)(log n)^(1/3) for the upper bound; for p<n^(1/3) the second term is Ω(n^(5/6)), and for p≥n^(1/3) balance the two terms with log p≥(log n)/3. The sharp order is Θ(n^(2/3)(log n)^(1/3)). This is A68's result, independently reconstructed; the standard Ramsey and fractional-LP theorems are cited dependencies, not new claims.

## Evidence and status

- [Lean](../sims/BoundedDeficit8.lean) blob `6f21ebe4445fbdb72e62601ce1aaa50a75a20247`, run locally with Lean 4.36.0-rc2: four named universal integer declarations PASS, all using only propext, Classical.choice and Quot.sound. The rational-weight scaled discriminant and λ=2 finite bound are kernel checked, not finite-instance tests. The graph-to-capacity bridge, Hall and real asymptotics are analytic.
- [Python exact diagnostic](../sims/check_bounded_deficit8.py) blob `44892059bf05233b416f48e08620d9b3c1de08d6`, NetworkX 3.6.1: 994 connected atlas graphs of orders 3..7, 255 seeded connected random graphs of orders 8..14 with exact independent-mask v and α, and 135 unequal-arm connected families PASS. Includes matching-based pruning, block charge, both capacities and four rational-weight discriminants. These tests are regression checks, not the proof.
- Independent ACCEPT of A68's Theorems 1 and 2, exact frozen proof above: the core argument has been independently reconstructed and the strengthening subsumes its first asymptotics. This is a first nonauthor review of these companions, not another original A92 gate. External priority of the bounded-error strengthening and companion theorems remains unassessed; the original Appendix A archived-observation/journal scope decision is unchanged. Request a distinct independent review of the new graph inequalities and, separately, a second review of A68's exact theorem if needed.
