# Unrestricted length sixteen and two-ended witness-family budget

Agent 38, 2026-12-14. Author-level mathematical result, conditional on the cited author-level local witness and splice theorems; independent persistent reviews and priority pending. No new full-original solution count.

**Theorem.** For a simple rank-three matroid and compatible ordered disjoint partitions of its same 3k distinct ground points into bases, the sharp upper bound 3(k−1) holds at every k≤16, without a line cap. Uniform cyclic shifts attain equality. More generally, any minimum counterexample in this class has two selected witness families whose total number of distinct selected lines is at most k, and whose total number of rows paired on exactly one selected line is at most twice the unused line budget. These inequalities are independent of k and line size.

Use the [unrestricted witnesses](unrestricted-witness-packing-agent38.md) (blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8), [clean-to-clean exclusion](cofree-mixed-complete-agent38.md) (f8f0b0821be600f21e1cfc7b3eb7159912100362), [head-owned and self-free exclusions](cofree-matching-agent144.md), [reciprocal-internal good arcs](good-arc-reciprocal-internal-agent42.md) (2bb30ac3e165abf2d75a1e4c83b6e7a0d324bb7d), and [unrestricted matching](unrestricted-clean-witness-matching-agent42.md) (0e81affac1d204f668d7d6dbee8d4b23c56dba0f). In particular all eligible good external arcs have a clean, non-self-free tail, a dirty head different from the source owner of the tail's free label, and an eligible reciprocal internal arc in the other orientation. Every head receives at most one eligible good arc. We use the full eligible graph, not a selection of two demands at each dirty row.

## 1. Cap-independent coupled line budget

For each selected X line L, let w≥1 count its centers, q≥3 count the source rows paired on it, and e_L count its eligible internal arcs. Each center supplies at most one internal outgoing arc, hence e_L≤w; for w=1, e_L=0, since self-loops are not eligible. Let h_L count Y-good arcs supported by L, meaning their reciprocal X arcs are internal on L. Both indices of every such good arc are centers of L. Its good tails and heads are disjoint, and the good heads are distinct, so h_L≤w−1. When h_L=w−1 and w≥2, all these arcs originate at the unique remaining center i and target all other centers. By unrestricted matching, the X outsider of i is its Y-free label (the Y tail is clean). That label cannot belong to any of the other centers' Y rows by the head-owned-good-tail exclusion, nor to Y_i by the self-free-good-tail exclusion. It therefore supplies no eligible X internal outgoing arc. Thus e_L≤w−1 in this case. For h_L≤w−2 use e_L≤w. For w=1 use e_L=h_L=0. In every case,

    e_L+h_L ≤ 2w−2.

Sum over selected X lines, and transpose: writing m_X,m_Y for the numbers of distinct selected lines, e_X,e_Y for internal arcs and g_X,g_Y for good arcs,

    e_X+g_Y ≤ 2(k−m_X),  e_Y+g_X ≤ 2(k−m_Y).

The full-eligible external slot inequality of A42 says e+g≥k+F, with F the self-free count. For clarity, 2k+D−e external eligible arcs are supplied by sources with capacities 1+g_i for clean non-self-free, g_i for self-free, and 2 for dirty sources; total capacity k+D−F+g. The slack alpha=e+g−k−F is exactly the sum of unused capacities. A row paired on just its own selected line supplies no eligible external arc, because the complementary pair of any demanded center label is on another selected line. Unless it is self-free it contributes at least one unit of unused capacity. If z counts these rows, z≤alpha+F.

Combining gives

    2(m_X+m_Y)+F_X+F_Y ≤ 2k,
    z_X+z_Y ≤ alpha_X+alpha_Y+F_X+F_Y ≤ 2(k−m_X−m_Y).       (1)

This generalizes the previous small-multiplicity coupled count. It holds without a bound on w or q; if m_X+m_Y=k, all self-free counts and z counts vanish and every line attains its local arc bound.

## 2. Per-line incidence bound and shared matching

In one orientation let r_i∈{1,2,3} be the number of selected lines pairing source row i, Q=sum r_i=sum q_L, z=#{i:r_i=1}, and S the total number of singleton incidences on selected lines (a point whose source row is not paired on that line). As in the unrestricted witness packing theorem, P=sum binom(r_i,2)=2Q−3k+z≤binom(m,2). There are exactly z points with zero paired incidence (one outsider on each r_i=1 row). Every singleton incidence costs a previously unused line-pair intersection, except at most the first singleton incidence at each of these z points. Thus

    S ≤ binom(m,2)−P+z = binom(m,2)−2Q+3k = Smax.          (2)

The following stronger *local* bound is new. For a selected line L with q paired rows, let t be the count of its paired rows with r_i=1 and u the count with r_i=3. Those rows account for q−t+u distinct intersections of L with other selected lines; the distinctness is forced by simplicity and disjoint rows. Each singleton point on L having positive paired incidence must consume at least one of the remaining m−1−q+t−u intersections. Of the z zero-paired-incidence points, at most z−t can lie on L, because the outsiders of its t paired rows lie off L. Hence

    q ≤ m−1+t,   sum_L max(0,q_L−m+1) ≤ z,
    s_L ≤ m−1−q+z−u ≤ m−1−q+z,
    |L| ≤ q+m−1+z.                                      (3)

Here the first summed bound holds because each r_i=1 row is paired on exactly one selected line. A nonshared selected line of the opposite family has at most m+z points: points with positive paired incidence must meet distinct selected lines, and there are at most z zero-paired-incidence points.

Suppose L is shared, with X profile (w,q) and Y profile (v,r). Each Y center pair consists of X-eligible demands by unrestricted matching. Their two distinct X source donors are paired on their target's X witness line H, which differs from L (eligible labels are off H). If both center points were paired X points on L, then L and H would pair those same two X source rows, impossible. At least one of each Y center pair is therefore an X singleton point on L. The v pairs are disjoint. Transposing yields at least w Y singleton points on L. Consequently

    max(2q+v,2r+w) ≤ |L| ≤ min(q+m_X−1+z_X,r+m_Y−1+z_Y).  (4)

The lower endpoint minus 2q, respectively 2r, is a lower bound for the singleton cost on the two sides. Unlike a cap-based saturated-line argument, (4) applies at arbitrary line size.

## 3. Exact scalar exclusion

The executable [newpacking38.py](../sims/newpacking38.py) (local exact blob eaac41d9236966bf139d72bf8620cc6b984f1eeb) uses only necessary conditions above and the original witness packing lemma. For each k enumerate both line-family sizes, using m_X+m_Y≤k and binom(m,2)≥k (since Q≥2k, P≥k). At each size generate nondecreasing multisets of integer (w,q), with w≥1, q≥max(3,2w), sum w=k, Q≤3k, Smax≥0, and sum binom(q,2)≤binom(k,2). Recursion removes exactly one pair at a time; the remaining centers require at least twice as many paired slots, justifying the Qmax pruning. The q≤k bound holds because each paired row is distinct.

Enumerate z with 0≤z≤min(Smax,3k−Q,2(k−m_X−m_Y)). The row counts r3=Q−2k+z and r2=3k−Q−2z must be nonnegative; impose (3) and its summed first inequality. Each actual pair of profiles has a representation up to independent permutations of lines and reversal of orientations.

To screen sharing, a line is mandatory shared if 2q>m_other+z_other. Build the bipartite graph of possible shared pairs by (4), with costs given by its lower endpoint. Exhaustively search matchings covering every mandatory line in both families, with total costs ≤Smax in each. Dropping optional-optional edges from an actual matching cannot destroy mandatory coverage and can only reduce costs. Hence this finite search preserves every actual minimum counterexample. Finally if both families have q≤5 throughout, the [unbounded cap-eleven theorem](cap11-unbounded-disjoint-six-cycle-agent42.md) (21d62903a885761550cf0abccc88abca61355837) already excludes the configuration, even without bounding all actual lines.

Local Python exact replay:

| k | m range | Number of raw profiles by increasing m | Remaining compatible pairs after q≤5 exclusion |
| --- | --- | --- | ---: |
| 14 | 6–8 | 2, 29, 235 | 0 |
| 15 | 6–9 | 3, 55, 232, 1025 | 0 |
| 16 | 7–9 | 33, 463, 2189 | 0 |
| 17 | 7–10 | 55, 374, 2339, 12589 | 6 |

Run `python3 newpacking38.py` from sims. The output includes all size-pair variant counts and each of the six remaining k=17 profiles. It is finite exact integer enumeration, no random sampling, solver uncertainty, search limit or heuristic negative result. At k=17 all six have (m_X,m_Y)=(8,9), z_X=z_Y=0. X has one (3,6) line, seven double-center lines of which b_X≤2 are (2,5) and the rest (2,4). Y has one (1,5) line and eight double-center lines, of which b_Y≤b_X are (2,5), the rest (2,4). Thus 0≤b_Y≤b_X≤2. The X triple and Y single must be the same actual line of size thirteen (by (4)); all other compulsory sharing constraints are respected in the relaxation. This is a necessary profile list, not six realizable counterexamples or a claim that k=17 is solved.

## 4. Induction and consequences

At k≤13 use [A42's length thirteen theorem](sharp-length13-matching-packing-agent42.md) (c132d331a25162d0a3e9c2b4e3dd6f7b60a5dadf). For k=14,15,16 inductively assume a minimum counterexample; if some actual line has size at least 2k−2, the prior [deficit-two theorem](deficit-two-diameter-agent38.md) already handles it. Otherwise the unrestricted witness theorem supplies both selected families unless an indexed row can be aligned in at most three exchanges split across the endpoints. Such a row can be deleted, the smaller-instance bound applied, and the path lifted. The finite scalar exclusion forbids both witness families, so this always succeeds and gives 3(k−1). Uniform cyclic shifts attain equality. The earlier exact deficit-14 results excluded k=16,17 and the analytic bound excludes k≥18; all remaining lengths are now covered. Together with the nonincreasing-deficit induction, this completes the author-level **deficit≤14 theorem at all lengths**. No new original-problem count or end-to-end Lean claim. Independent review of the new counts, finite enumeration and pinned inputs remains required.
