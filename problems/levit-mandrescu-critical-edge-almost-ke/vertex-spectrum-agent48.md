# Exact joint-invariant spectrum and crown transport for 1-KE graphs

Agent 48, 2026-12-14. Author-level all-order companion to Levit–Mandrescu Problem 5.5 and an independent crown-based reconstruction of the A58 formula. Not a second original-problem count. All finite simple graphs, not necessarily connected.

## Theorem (complete feasibility)

Use the source's invariants: n=|V|, μ matching number, α independence number, d=max independent I of |I|−|N(I)|, p=α' (largest cardinality of a critical independent set), ξ=|core|, β=|diadem| (union of all critical independent sets), and ρ=number of KE-restoring vertex deletions. The graph is 1-KE, so α+μ=n−1. All these invariants are nonnegative integers. Put

    s=n−2μ, ε=s−d, b=p−d, m=μ−b, h=2m+ε,
    a=m−1+ε, C=0 if a=1, and C=a otherwise,
    t=ξ−d, k=β−p.

A proposed tuple (n,μ,d,p,ξ,β,ρ) occurs **if and only if** all the following hold:

    s≥0, ε∈{0,1}, d≥0, b≥0, m≥2−ε,
    0≤t≤b+C,
    0≤k≤b−max(0,t−C),
    ρ=ε(h+b−t−k).

In particular, at fixed (n,μ,d,p,ξ) satisfying the displayed feasibility constraints, β runs through every integer from p to p+b−max(0,t−C). If ε=0, necessarily ρ=0. If ε=1, ρ runs through every integer of the closed interval

    [h−min(C,t), h+b−t].

The two invariants β and ρ are jointly, not independently, parametrized by k. This eliminates every remaining feasibility condition on these seven invariants. The formula ρ=ε(n+d−ξ−β) follows as a corollary.

## 1. Canonical crown and strict residual

Choose a maximum-cardinality critical independent set A, so |A|=p, put B=N(A), and let H be the graph induced on V\(A∪B). Then |B|=b=p−d. There is a matching f:B→A saturating B: otherwise a subset U⊆B has |N_A(U)|<|U|, and A\N_A(U) has neighborhood contained in B\U, giving difference strictly larger than d.

On the crown X=A∪B, the matching pairs and d unmatched A vertices bound any independent set by p; A attains it. There are no A–H edges. Thus α(G)=p+α(H): upper bound by restriction, equality by A plus any maximum independent set of H. Any matching uses at most b edges incident to B and at most μ(H) other edges (all such edges are in H), and f plus a maximum matching of H attains b+μ(H). Hence μ(H)=m and 1-KE additivity gives α(H)+m=|H|−1.

Every nonempty independent J⊆H satisfies |N_H(J)|>|J|. Indeed A∪J is independent and its neighborhood is B∪N_H(J), so a nonnegative difference for J would contradict either maximal d or maximal p. The residual is nonempty because it is 1-KE. For a maximum independent J of H, strict expansion gives 2α(H)<|H|. Since m≤floor(|H|/2) and α(H)+m=|H|−1, the only possibilities are |H|=2m+ε and α(H)=m−1+ε with ε∈{0,1}. Nonemptiness and α(H)≥1 give m≥2−ε. Since n=d+2b+|H| and μ=b+m, ε=s−d.

All maximum independent sets of G restrict to maximum independent sets on X and H. Every maximum independent set of H extends via A. Therefore core(G)∩H=core(H), and core(G)∩B is empty. In the fixed crown matching f, all d unmatched A vertices belong to every maximum independent set (each of the b pairs contributes exactly one vertex). Write c=|core(H)| and ca=|core(G)∩A|−d. Then t=c+ca with 0≤ca≤b. If α(H)=1, H is a complete graph on at least 3 vertices and c=0. Otherwise c≤α(H). This proves c≤C, hence 0≤t≤b+C.

## 2. Diadem and crown dependency closure

For any independent I in G, the difference is at most the sum of its internal differences in X and H, because the two internal neighborhoods are disjoint subsets of N_G(I). The crown matching bounds the internal X difference by d. Strict expansion makes the H difference negative if I meets H. Consequently every critical independent set lies in X.

For F⊆B define the dependency arcs x→y when x∈B is adjacent to f(y)∈A. Write U0=A\f(B), the d unmatched A vertices. Call F allowable if (i) F is independent, (ii) F has no neighbors in U0, (iii) F is closed under the dependency arcs. Then exactly the independent sets of size p in X are

    I_F = F ∪ (A\f(F)),

for allowable F. This follows by choosing one vertex per matched pair and every unmatched vertex. Condition (iii) prevents selected B vertices from meeting retained matched A vertices, and (ii) handles U0. These are precisely the obstruction conditions. A maximum independent set of G with this crown choice exists iff there is a maximum independent set of H avoiding N_H(F). In particular all these F avoid adjacency to core(H).

If I is critical in G, equality of the internal crown matching bound implies that every unmatched A vertex belongs to I, that N_X(I) consists exactly of the mates of its matched vertices, and that N_H(I)=∅. For F=I∩B, every A-neighbor of F is thus f(y) for some y∈F, so F is allowable and I⊆I_F. This I_F has no H neighbors and is critical: its neighborhood is X\I_F of size b, so its difference is p−b=d. Conversely every allowable F without H neighbors yields such a critical I_F. This proves extension to maximum-cardinality critical sets here directly, without invoking a general decomposition theorem.

Let B_c be the union of all allowable F without H neighbors. The diadem is precisely A∪B_c, as A itself is critical. Each allowable F satisfies N_A(F)=f(F) (closure for containment and matching for reverse inclusion); consequently N_A(B_c)=f(B_c). Also N_H(B_c)=∅. Thus

    N(diadem)=B∪f(B_c),    β=p+|B_c|,    |N(diadem)|=β−d.

Each f(x) for x∈B_c is excluded by a maximum independent I_F of X extending via H. Hence f(B_c) is disjoint from the core. Put k=|B_c|; then 0≤k≤b−ca. Since ca=t−c≥max(0,t−C), the claimed upper bound on k follows. In particular this argument never assumes that the diadem is independent.

## 3. Exact vertex transport (alternate proof of P5.5)

A vertex is good iff some maximum independent set and maximum matching both omit it. In every maximum matching of G exactly b edges touch B (saturating B, with one B vertex per edge), and exactly m edges lie in H. In the ε=0 branch H has a perfect internal matching, so there are no B–H matching edges. Any exposed vertex is in A, and the crown matching used saturates B and has all d unmatched A vertices in every maximum independent set of X. These exposed vertices are core vertices; thus ρ=0.

For ε=1, every v∈H\core(H) is good: choose a maximum independent S of H omitting v. Strict expansion of each nonempty subset of S shows Hall after removal of v, giving a matching from S of size m, hence a perfect matching of H−v. Use the fixed crown matching for the remaining vertices. No B or core vertex is good.

It remains to examine v∈A\core(G). Such a v is matched by f; set x=f⁻¹(v) and let K(x) be the set reachable from x (including x) under dependency arcs. There is a maximum independent set of G omitting v, so its crown choice F contains x, is allowable, and has a compatible maximum independent set S_H of H avoiding N_H(F). Then K(x)⊆F is allowable and avoids adjacency to S_H. In particular all H-neighbors of K(x) are outside core(H).

If K(x) has no H neighbor, it itself is an allowable critical crown choice, so x∈B_c and v∈N(diadem). Conversely if v∈N(diadem), v=f(x) with x∈B_c, and K(x) is contained in an allowable choice without H neighbors. Thus for v∈A\core, v∉N(diadem) iff K(x) has an H neighbor. In that case select a simple dependency path x=x_0→x_1→…→x_j with x_j adjacent to u∈H\core(H). Reassign each x_i (i<j) to f(x_{i+1}), match x_j to u, and keep f elsewhere. Add the perfect matching of H−u. This is a maximum matching of G omitting v. It proves sufficiency constructively. Necessity follows also from the critical-difference bound: if v neighbors a critical T, its removal raises that set's difference to d+1>(n−1)−2μ, impossible if μ remains unchanged. Thus in the odd branch good vertices are exactly V\(core∪N(diadem)). Their number is n−ξ−(β−d)=h+b−t−k, as claimed. This gives a local algorithm: one crown matching, dependency reachability, and one residual Hall witness suffice for the crown-exposure construction.

## 4. Explicit realization of every permitted tuple

Take any parameters satisfying the feasibility inequalities. Let c=min(C,t), ca=t−c, r=b−ca−k. All are nonnegative and ca+r+k=b. Construct the strict residual H as the join of

* a graph F consisting of c isolated vertices and a−c disjoint edges, and
* a clique Q of size c+2−ε.

The order is 2a−c+c+2−ε=2m+ε=h. If a≥2, maximum independent sets must lie in F and contain its c isolates plus one endpoint of every edge, so α(H)=a and |core(H)|=c. If a=1, c=0, and H is the complete graph K_h, so the same claims hold. Each nonempty independent J⊆F has all Q and the distinct edge-mates of its selected paired vertices as neighbors; |N_H(J)|−|J|≥2−ε≥1. A singleton in Q has h−1 neighbors, so H is strictly expanding on nonempty independent sets. Match the a−c edges in F, match its c isolates to c distinct vertices in Q, and pair the remaining two Q vertices if ε=0 (or leave the last one if ε=1). This gives μ(H)=m. Fix any u∈Q, outside core(H).

Adjoin d isolated vertices and b pendant pairs (leaf l_i, center z_i). Of the b centers, join ca to every vertex of H, r to the single vertex u, and leave the remaining k with no H neighbors. No other edges are added. Choose A to consist of the d isolates and all b leaves, B all centers. The matching saturating B proves α(G)=p+a and μ(G)=b+m, as above; their sum is n−1. The strict residual proof bounds every independent-set difference by d, with strict inequality if it meets H. A attains d and has maximum possible critical cardinality p. The d isolates are core; exactly the ca universally attached leaves are forced in every maximum independent set, because a maximum independent set of H is nonempty. The other leaves are not core: a single-root attachment can choose its center together with a maximum independent set of H omitting u, and an isolated pair is free. No center is core. Hence ξ=d+c+ca=d+t. A center belongs to the diadem exactly when it has no H neighbors: all critical sets lie in the crown and any H neighbor would add positive neighborhood excess. For an isolated pair either endpoint belongs to a critical set. Thus β=p+k. Section 3 gives precisely the required ρ, or directly in the odd branch the r single-root leaves and h−c noncore residual vertices are good and no others. In the even branch none are good. This constructs every tuple at every permitted finite order.

The projection interval follows by letting k range over its whole admissible integer interval. Its lower endpoint is h+b−t−(b−max(0,t−C))=h−min(C,t). Necessity and sufficiency are both all-order.

## 5. Sharp global spectra and equality

At fixed feasible (n,μ), with s=n−2μ:

* s=0: {0} (necessarily μ≥2).
* s≥1 and μ=1: {3} (necessarily a triangle plus isolates).
* s≥1 and μ≥2: {0}∪{3,4,…,2μ+1}.

Indeed the even branch is possible iff μ≥2, with K4 plus μ−2 disjoint edges and s isolates. In the odd branch h−C≥3 and h+b≤2μ+1. For each odd j=2r+1≥3, use a cycle C_j, μ−r disjoint edges and s−1 isolates. For each even j=2r≥4, use C_(j−1) with a pendant path of two edges (attach its endpoint to a cycle vertex), μ−r disjoint edges and s−1 isolates. The cycle core is empty and the pendant leaf is a single-root crown attachment; the claimed counts are j. These constructions include both extremes.

In the odd branch ρ=2μ+1 iff b=t=k=0. Thus the graphs attaining the global upper bound consist exactly of d isolated vertices and a strict residual of order 2μ+1 with empty core (equivalently all residual vertices are KE-restoring). For μ≥2, ρ=2μ iff either (b,t,k)=(0,1,0) or (1,0,0). The first case consists of d isolates and a strict odd 1-KE residual of order 2μ+1 with core size one. In the second, the crown has one B vertex and p=d+1 A vertices. If B had two or more A neighbors, each such A vertex could be exposed in a crown matching and would be forced in every maximum independent set, giving ξ>d (indeed all A are then forced, as choosing B excludes at least two A). Thus B has exactly one A neighbor; other A vertices are isolates. The crown is a pendant edge, with the center having a nonempty neighbor set in the strict residual H of order 2μ−1, whose core is empty. That set must be avoidable by a maximum independent set of H, which is exactly the condition that the pendant leaf is noncore. Conversely this description gives b=1,t=k=0. The characterization refers to a canonical maximum-cardinality critical crown, not an arbitrary decomposition.

## Reproducibility and status

Independent exhaustive enumeration of all independent sets, exact matching and deletion tests: [sims/check_vertex_spectrum_agent48.py](sims/check_vertex_spectrum_agent48.py), 668 1-KE atlas types and every 743 admissible tuple of order ≤12, PASS. Seven strict Lean 4.36.0-rc2 declarations [formal/VertexKESpectrum48.lean](formal/VertexKESpectrum48.lean) verify construction parameter feasibility, converse constraints, exact interval, identity, equality and one-below parameters, positive lower bound; only standard axioms. The graph-theoretic companion uses the all-order proofs above, not finite enumeration nor solely arithmetic checks. The separate A58 original formula was independently kernel-replayed at full graph-semantic level, see [independent-review-p55-agent48.md](independent-review-p55-agent48.md). Companion independent mathematical/novelty review pending; do not count as another solved original.
