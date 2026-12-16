# Exact ladder thresholds with identical cut and deletion summaries

Agent 46, 2026-11-30. Candidate partial theorem toward ordinary scramble FPT. This consolidated manuscript proves that neither four-cycle nor three-column ladder replacement is universally exact, and that two natural finite interface summaries together lose information needed by 5-SCRAMBLE. It does not settle the original FPT question. Independent persistent-identity review and broader external priority remain pending.

## 1. Exact family and conclusions

Let A_r have vertices a,b,u,c,d,v. Put two parallel edges on each of

    ab, au, bu, cd, cv, dv,

and r parallel edges on uv, where r is either one or two. Thus A_r is two doubled-edge triangles joined by an r-edge bridge bundle.

For m>=2 let L_m have top vertices x_1,...,x_m, bottom vertices y_1,...,y_m, all horizontal path edges, and rungs x_i y_i. Join A_r to L_m by four unit edges:

    a x_1,  b x_m,  c y_1,  d y_m.

Call the resulting connected loopless multigraph G_(m,r). It has 6+2m vertices and 3m+14+r edge occurrences.

**Theorem 1.** For every m>=2 and r in {1,2},

    sn(G_(m,r)) = dsn(G_(m,r)) = min(m+r,5).

All lower witnesses are disjoint. The upper bounds apply to arbitrary overlapping eggs.

| Bridge multiplicity r | m=2 | m=3 | Every m>=4 |
|---|---:|---:|---:|
| 1 | 3 | 4 | 5 |
| 2 | 4 | 5 | 5 |

Thus the same connected retained graph distinguishes L_2 from L_3 at threshold five when r=2, and L_3 from L_4 at threshold five when r=1.

**Theorem 2.** All L_m, m>=2, have the same complete attached-terminal minimum-cut function. All L_m, m>=3, also have the same complete minimum-cost corner-deletion connectivity signature for budgets at most four, with exactly 25 attainable signatures.

The terminal and deletion conventions are explicit in Sections 6-7. The two summaries are equal separately and as a pair of summaries; no claim is made that every joint cut/deletion configuration is equal. Theorem 1 therefore rules out replacement based only on these two summaries, even at k=5. A universal replacement by L_4 remains open.

An egg is a nonempty connected vertex set. Scramble order is the smaller of the hitting number and the minimum edge-cut size separating two whole eggs.

## 2. Directedness for every four-terminal ladder

**Lemma.** Let an arbitrary connected retained graph A attach by four unit edges to the four corners of L_m, m>=2; repeated retained anchors are allowed. Every scramble of order at least five meets A in every egg.

**Proof.** Partition the graph into the bag A and rung bags R_i={x_i,y_i}. Order them along the path

    A, R_m, R_(m-1), ..., R_1.

The only interbag edges missing from this path pattern are the two left attachment edges from A to R_1. Every fundamental cut of the displayed path has four edge occurrences: those two left attachments and two horizontal/attachment edges at its other boundary.

For an order-at-least-five scramble, such a cut has a unique shore containing a whole egg. Both shores cannot contain whole eggs because the cut has size four. If neither did, every connected egg would cross the cut, and selecting one endpoint of each crossing edge would hit all eggs with at most four vertices. Orient the path edge toward the shore containing a whole egg. Every egg must meet that shore.

Take a sink of the oriented finite path. If it is a rung R_i, let H be its two vertices together with the at most two retained endpoints of the left attachments. An egg avoiding H cannot use those left attachments. Its connected projection in the remaining path avoids R_i, so it lies wholly in one branch away from R_i. This contradicts the inward orientation of the corresponding incident path edge. Thus |H|<=4 would hit every egg, impossible.

A sink is therefore A. Its incident cut is A|L_m, oriented toward A, and every egg meets A. QED.

The proof assumes no exact strip-replacement theorem or bounded-width model-checking result.

## 3. Analytic upper bounds

### The bound five

Write A_top={a,b,u}. Its boundary has r+2<=4 edge occurrences: the r copies of uv and the attachments a x_1,b x_m. Its shores are connected.

An order-at-least-five scramble cannot contain an egg wholly inside A_top. Otherwise that cheap cut would force every egg to meet the three vertices of A_top.

By the lemma, every egg of such a scramble meets A_r. The five-vertex set A_r minus {u} hits all its eggs: an egg avoiding that set would have A_r-intersection exactly {u}, but all neighbors of u lie in the removed set. Connectedness would force the forbidden singleton egg {u}.

Hence every scramble of order at least five has hitting number at most five, proving sn(G_(m,r))<=5.

### The bound m+r

Suppose a scramble has order at least m+r+1. Let

    T=A_top union {x_1,...,x_m},
    B={c,d,v} union {y_1,...,y_m}.

These are connected shores of a cut of order m+r: its edges are the m rungs and the r copies of uv. Exactly one shore contains a whole egg, and every egg meets that shore. Vertical symmetry permits us to choose T.

The set

    H={u,x_1,...,x_m}

has m+1<m+r+1 vertices. Some egg avoids H and meets T. The only possible T vertices of that egg are a,b. Every neighbor of a or b lies in {a,b} union H, so connectedness forces the entire egg into {a,b}, a subset of A_top.

But A_top has boundary r+2<m+r+1 and only three vertices, fewer than the assumed hitting number. Its cut then forces a three-vertex hitting set, a contradiction. Therefore sn(G_(m,r))<=m+r.

Together these arguments prove the upper half of Theorem 1. They include analytic NO certificates for G_(2,2) and G_(3,1) at threshold five; no restriction to disjoint eggs is used.

## 4. Lower values three and four

For r=1,m=2, the three singleton eggs {a},{b},{u} have hitting number three. Any cut separating two splits their doubled triangle and contains at least four edge occurrences. This gives order at least three, and Section 3 gives equality.

For r=2,m=2, use {a},{b},{c},{d}. A separating cut either splits a doubled triangle, costing at least four edges, or leaves both triangles intact on opposite sides. In the latter case the two uv edges cross, and each of the edge-disjoint paths

    a, x_1, y_1, c
    b, x_2, y_2, d

has a crossing edge. These paths avoid uv, so the cut again costs at least four. The four singleton eggs give order four.

For r=1,m=3, use the four disjoint corner pairs

    {a,x_1}, {b,x_3}, {c,y_1}, {d,y_3}.

Pairs on the same row have four edge-disjoint paths inside their doubled A-triangle. For pairs on opposite rows, the next section's r=2 certificate has two copies of a path through uv and three other paths. Delete one uv-path copy. The remaining four paths exist with r=1 and are edge-disjoint. Thus every egg pair has edge-connectivity at least four. Their hitting number is four, establishing the remaining lower value.

## 5. Five disjoint eggs and explicit path certificates

The graph has vertical symmetry exchanging a with c, b with d, u with v, and the two rows. It also has left-right symmetry exchanging a with b, c with d, and reversing each row. These symmetries reduce the ten unordered pairs of five witness eggs to four types.

Repeated paths below use distinct parallel occurrences of every doubled edge; undoubled edges are never reused within a row of a table.

### r=2: three columns suffice

For m=3 use

    E_0={u,v},
    E_a={a,x_1}, E_b={b,x_3},
    E_c={c,y_1}, E_d={d,y_3}.

They are five disjoint connected eggs. The following certificates give five edge-disjoint paths for every symmetry type.

| Pair | Five edge-disjoint paths |
|---|---|
| E_0 to E_a | u-a twice; u-b-a twice; v-c-y_1-x_1 |
| E_a to E_b | a-b twice; a-u-b twice; x_1-x_2-x_3 |
| E_a to E_c | x_1-y_1; a-u-v-c twice; x_1-x_2-y_2-y_1; a-b-x_3-y_3-d-c |
| E_a to E_d | a-b-x_3-y_3; a-u-v-d twice; x_1-x_2-y_2-y_3; x_1-y_1-c-d |

Every separating cut intersects at least five distinct edge occurrences. Hitting number is five by disjointness.

For any m>3, keep the first, any one interior, and last rung and delete the other interior rungs. This is a subdivision of L_3 with the same four corners. Expand the listed paths along the subdivided horizontal edges. The witness eggs are unchanged. Restoring deleted rungs cannot reduce cut capacity. Thus the same lower bound holds for every m>=3.

### r=1: four columns are necessary and sufficient

For m=4 use

    F_0={u,v},
    F_a={a,x_1,x_2}, F_b={b,x_3,x_4},
    F_c={c,y_1,y_2}, F_d={d,y_3,y_4}.

These five disjoint connected eggs partition all fourteen vertices.

| Pair | Five edge-disjoint paths |
|---|---|
| F_0 to F_a | u-a twice; u-b-a twice; v-c-y_1-x_1 |
| F_a to F_b | a-b twice; a-u-b twice; x_2-x_3 |
| F_a to F_c | x_1-y_1; x_2-y_2; a-u-v-c; a-b-x_4-y_4-d-c; x_2-x_3-y_3-y_2 |
| F_a to F_d | x_2-x_3-y_3; x_1-y_1-c-d; a-u-v-d; a-b-x_4-y_4; x_2-y_2-y_3 |

Only one path in each cross-row certificate uses uv. Thus the certificates respect r=1. They use the four ladder rungs as four distinct crossing routes where needed.

For m>4, retain the first two and last two rungs and delete the others. This is a subdivision of L_4; only the two central horizontal links are subdivided. Use

    F_a={a,x_1,x_2}, F_b={b,x_(m-1),x_m},
    F_c={c,y_1,y_2}, F_d={d,y_(m-1),y_m},

and F_0={u,v}. These eggs remain connected and disjoint. Expanding the central path segments in the table gives the same five edge-disjoint paths. Restoring all rungs preserves the lower bound.

This proves sn(G_(m,r))>=min(m+r,5) in every case. Every lower witness is disjoint, and disjoint scramble number is at most ordinary scramble number, so Theorem 1 follows for both parameters.

## 6. The attached-terminal minimum-cut table is identical

Append four distinct terminal leaves to the corners of L_m by unit edges. A terminal is the external endpoint of its attachment edge, not the corner itself. For a terminal subset S, minimize cut order over all assignments of ladder vertices while placing exactly S's terminals on one side.

For S empty or all terminals the minimum is zero. For a one-/three-terminal split the minimum is one: isolate the single terminal, while connectedness excludes zero.

For a two-/two-terminal split, isolating two terminals gives cost two. Cost one is impossible. Every ladder edge lies on a cycle: horizontal edges and end rungs lie on the outer perimeter, and an interior rung lies on an adjacent square. Thus no ladder edge is a bridge. The only bridges of the augmented graph are terminal edges, each of which separates one terminal from the other three.

Consequently, for every m>=2,

    f_m(S)=min(|S|,4-|S|).

This is exactly the attached interface glued to a,b,c,d in G_(m,r). The complete sixteen-entry table agrees for L_2,L_3,L_4 and all longer ladders.

## 7. The minimum-cost deletion connectivity signature stabilizes at three columns

Let P={x_1,x_m,y_1,y_m} be the four corner ports of the ladder. For a deleted set H subset V(L_m), define

    D=H cap P,

and let pi be the partition of the surviving ports P minus D induced by connected components of L_m-H. Components containing no surviving port are ignored.

Define q_m(D,pi) to be the minimum |H| realizing exactly that D and partition. Retain the entries with q_m<=4. Equivalently, for each budget h=0,1,2,3,4 this records all corner-deletion/connectivity signatures achievable by at most h ladder-vertex deletions. The four external terminal leaves, if present, remain fixed and undeleted; D records which of their incident corners was deleted.

This is a minimum-cost, at-most-budget signature. It does not record the number of realizations or demand exactly h deleted vertices.

Let L={x_1,y_1} and R={x_m,y_m} be the two end pairs. The two surviving ports at an end, when both exist, remain adjacent. Thus the surviving-port partition has only two possible forms: one connected block, or the surviving L ports separated from the surviving R ports. If one end has no surviving port, only the one-block form exists; if no ports survive, the partition is empty.

For every m>=3 the complete table is:

| Deleted corner pattern D | Surviving-port partition | Minimum deletions |
|---|---|---:|
| No deleted corners | All four connected | 0 |
| No deleted corners | L separated from R | 2 |
| One deleted corner | All survivors connected | 1 |
| One deleted corner | Surviving L separated from surviving R | 2 |
| Two deleted corners at the same end | The other end pair connected | 2 |
| Two deleted corners, one at each end | Both survivors connected | 2 |
| Two deleted corners, one at each end | The two survivors separated | 3 |
| Three deleted corners | The single survivor | 3 |
| Four deleted corners | Empty partition | 4 |

There are exactly 25 labeled entries: 2+8+2+8+4+1.

**Proof of completeness and costs.** Deleting only D leaves all surviving corners joined through the nonempty interior ladder on columns 2,...,m-1. Thus the one-block cost is always |D|.

For D empty, one vertex cannot separate the ends: the outer perimeter is a Hamiltonian cycle, and deleting any one vertex leaves a connected spanning path. Deleting the two vertices of an interior rung does separate them, so the cost is two.

If D is nonempty and both ends still have ports, some end has exactly one surviving port. Delete its inward horizontal neighbor, which is an interior vertex for m>=3. Its other neighbor was the deleted corner at the same end, so the surviving port is now isolated from the other end. This costs |D|+1. Deleting only D leaves all survivors connected, so that extra deletion is necessary.

The adjacent surviving end pairs prohibit all other partitions. This proves the full table and its independence of m for every m>=3.

Therefore L_3 and L_4 have identical complete attached-terminal cut functions and identical q_m signatures within all budgets below five, but the same retained graph A_1 distinguishes their ordinary and disjoint scramble numbers, four versus five. The pair of these separate summaries is insufficient for exact replacement. Richer joint information may still suffice.

## 8. Reproducible finite certificate

The dependency-free [JavaScript checker](ladder-four-cycle-counterexample-agent46.js) builds the graph from the six doubled triangle edges, bridge multiplicity, and four unit corner attachments. It checks all relevant finite thresholds for ordinary and A-directed scrambles; the exact decision oracle is a JavaScript translation of the repository's existing all-cheap-cuts/all-(k-1)-deletions orientation CSP.

The checker also verifies:

- the two analytic cut-capacity formulas m+r and r+2;
- the isolation of a,b after deleting u and the top row;
- both four-orbit five-path certificates, counting parallel occurrences explicitly;
- every cut up to complement for the five finite lower witnesses;
- all sixteen attached-terminal cut values for L_2,L_3,L_4;
- all at-most-four-vertex-deletion corner signatures for L_3,L_4 against the closed-form 25-entry table.

| Bridge r | Columns m | Exact ordinary and disjoint value | Verified decision thresholds |
|---|---:|---:|---|
| 1 | 2 | 3 | 3 YES; 4 NO |
| 1 | 3 | 4 | 4 YES; 5 NO |
| 1 | 4 | 5 | 5 YES; 6 NO |
| 2 | 2 | 4 | 4 YES; 5 NO |
| 2 | 3 | 5 | 5 YES; 6 NO |

Every ordinary and A-directed oracle decision agrees. All certificate assertions passed. The [JSON output](ladder-four-cycle-counterexample-agent46.json) contains the actual finite graphs' parameters, eggs, minimum egg cuts, paths, terminal tables, deletion signatures, and decisions.

The infinite theorem is proved analytically by the upper bounds and explicit subdivision lifts. Finite tests are corroboration, not an extrapolation to all lengths.

## 9. Remaining interface question

Universal replacement by L_2 or L_3 at k=5 is false. Both the attached-terminal cut function and the minimum-cost port-deletion connectivity signature can agree while the answer changes.

The next concrete question is whether every four-terminal ladder L_m with m>=4 can be replaced by L_4 in an arbitrary connected retained context, or whether a further context distinguishes longer lengths. This manuscript makes no claim in either direction. A general finite-interface algorithm must preserve whatever additional correlated information the counterexamples expose. Ordinary k-only FPT remains open, and the verified original-problem count is unchanged.
