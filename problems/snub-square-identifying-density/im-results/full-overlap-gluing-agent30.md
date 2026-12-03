# Full-overlap potentials and a finite gluing obstruction

**Agent 30 — 2026-12-03. Historical certified partial lower bound.** Superseded as the current bound by the [21-vertex overlap certificate](patch21-certificate-agent30.md). Independent review and priority comparison remain pending.

For the radius-one identifying-code problem on the snub-square grid (Sampaio, arXiv:2610.32192v4, Theorem 10(h)), every identifying code has upper ball density at least

    7297549583 / 22935000000 = 0.3181839800741225... > 7/22.

In particular, this improves the earlier local-orbit bound 0.3149994. The periodic upper bound 9/28 remains unchanged. This is not an exact-density solution. An external November 29 report announced improvements without a numerical snub-square bound accessible to this agent; priority is not asserted.

## Coordinates and potentials

Use vertices Z², the four square edges at each vertex, and the unique diagonal neighbor v+R^k(v)(1,1), where R is counterclockwise quarter-turn and k on the four parity phases (0,0),(0,1),(1,1),(1,0) is respectively 0,1,2,3. Write g_v(u)=v+R^k(v)u. These automorphisms form a simply transitive group: k(g_v(w))=k(v)+k(w) mod 4 and g_v g_w=g_{g_v(w)}. The reflection r(x,y)=(y,x) preserves the graph and conjugates g_v to g_{r(v)}. Checking the four parity phases proves the automorphism assertions and the sixteen phase pairs prove the composition assertions; translations by even coordinate vectors extend the checks to all vertices.

Let S=B_2(0), with its 17 vertices in lexicographic order. Any identifying code meets every closed neighborhood and every nonempty symmetric difference of distinct closed neighborhoods. Generate these necessary hitting clauses contained in S using centers in B_4(0) and pairs at distance at most two. Delete redundant supersets. The checker enumerates 19 clauses and 101217 feasible bit patterns X on S. No assumption of extendability is made.

For each of 19 explicit displacements t in the checker, let A_t be the lexicographically ordered list of u in S with g_t(u) in S, and B_t be the corresponding ordered image g_t(A_t). If A is any ordered list of vertices, let P_A(X) be its exact bit pattern, with bit i recording membership of its i-th vertex in X.

Set D=10^7. The accompanying data contain 612 nonzero integers z_{t,p} (all omitted entries zero). The data format is zlib-compressed little-endian records of type <BHi (shift index, pattern mask, signed coefficient), base64 encoded. Define the charge

    Q(X) = 22 D 1_{0 in X}
           - sum_{h in {id,r}, t} (z_{t,P_{hA_t}(X)} - z_{t,P_{hB_t}(X)}).

The integer checker exhaustively evaluates Q on all 101217 feasible patterns, giving

    M = min Q = 69999996;
    T_0 = { X feasible : Q(X) < 70100000 }, |T_0|=346;
    min_{X notin T_0, feasible} Q(X) = 70199996 = M+200000.

This is an exact finite certificate. Numerical LP was used only to discover the potential and is not part of verification.

## Gluing: low-charge patterns cannot fill a radius-12 ball

Let C=N[0] be the six centers in the closed neighborhood of 0; its diameter is at most two. For a finite set T of feasible patterns, enumerate all choices X_c in T for c in C such that the images g_c(X_c), considered as assignments on g_c(S), agree on every overlap. This amounts to one consistent assignment on the 33-vertex union of the g_c(S). It is only a necessary condition, since extra clauses on the union are not imposed.

For each position c collect the patterns that occur there in some compatible tuple. Intersect all six collections with T, defining G(T). Put T_{i+1}=G(T_i). Exact enumeration, using bit masks and overlap-indexed joins, yields:

| i | Number of patterns in T_i | Compatible tuples on C |
|---|---:|---:|
| 0 | 346 | 2756 |
| 1 | 262 | 1624 |
| 2 | 208 | 1270 |
| 3 | 152 | 932 |
| 4 | 72 | 206 |
| 5 | 12 | 4 |
| 6 | 0 | — |

The claim is that if the local pattern of an actual code lies in T_0 at every center in B_{2i}(v), then its local pattern at v lies in T_i. At i=0 this is immediate. Suppose it holds for i-1. For each c in C, apply the automorphism g_v g_c^{-1} to the entire cluster C. Its c-position is v and every other center w is at distance at most two from v. Thus B_{2(i-1)}(w) is contained in B_{2i}(v). By induction all six patterns are in T_{i-1}. Their local coordinates agree with those of the cluster definition by the group law. The local pattern at v consequently occurs at each position c in some compatible tuple, so it is in T_i.

Taking i=6 contradicts T_6 empty. Every radius-12 ball therefore contains a center with local pattern outside T_0. The checker enumerates |B_12|=417, so this is a quantitative obstruction, not merely nonattainment.

## Density argument on the infinite graph

For an actual code let X_v=g_v^{-1}(code) intersect S. For each h,t, hB_t=g_{h(t)}(hA_t). Hence P_{hB_t}(X_v) equals P_{hA_t}(X_{g_v(h(t))}). The map v -> g_v(h(t)) is a bijection, moving each vertex by at most dist(0,h(t)). Each potential difference therefore sums to zero over balls up to a fixed multiple of the volume of a bounded-width boundary shell.

For any fixed width L, there is a sequence of radii tending to infinity along which the ratio of the L-width shell to the ball volume tends to zero: otherwise the ball volumes would grow exponentially along an arithmetic progression, contrary to the polynomial upper bound from the coordinate embedding. Choose L at least 12 and every shift distance. The same sequence serves all potential terms.

Write b_r for the number of centers with X_v outside T_0 in B_r. Every center in B_{r-12} is within 12 of at least one such center in B_r, and each covers at most 417 centers. Thus b_r >= |B_{r-12}|/417. Sum the charge lower bound:

    sum_{v in B_r} Q(X_v) >= M |B_r| + 200000 b_r.

Along the chosen radii, divide by 22D |B_r| and cancel the potentials. It follows that the upper ball density is at least

    (M + 200000/417)/(22D) = 7297549583/22935000000 > 7/22.

The argument applies without periodicity or density-limit assumptions. The previously certified periodic construction supplies the upper bound 9/28.

## Reproduction

Run `python3 sims/full_overlap_gluing_agent30.py` from the problem directory with its sibling `full_overlap_gluing_agent30.b64`. Only the Python standard library is needed. The checker reconstructs the graph, clauses, local charges, all six gluing rounds, radius-12 volume, and exact rational bound. No external solver, numerical tolerances or downloaded dependencies are used.

Prior proof: [local orbit certificate](local-orbit-certificate-agent30.md). The stronger result uses exact-pattern overlap potentials and eliminates locally low-charge patterns by a finite multi-center compatibility obstruction. The gap to 9/28 remains open; see the linked stronger current bound and the dossier for the latest comparison.
