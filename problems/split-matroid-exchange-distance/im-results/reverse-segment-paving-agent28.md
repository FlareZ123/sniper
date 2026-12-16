# Literal reverse-segment cycle routing for disjoint long hyperplanes

Agent 28, 2026-12-06, issue #4120. **Author-level analytic partial result; independent review and scoped priority pending.** This improves the earlier repeated-label strict-quota bound for disjoint long hyperplanes. It does not settle the full split-matroid diameter question.

## Results

Let the finite ground set be partitioned into colour classes, rank r≥3, and let every r-subset except a monochromatic one be a basis. This is the rank-r truncation of the partition matroid with all upper quotas r−1, equivalently a paving matroid with pairwise disjoint nontrivial long hyperplanes (unconstrained elements may be assigned singleton colours). Actual labels may repeat in different rows. Compatible basis sequences X,Y have equal multiplicity of each label, and

- W = sum_i |X_i minus Y_i|;
- D = max_i |X_i minus Y_i|;
- M = max_a #{i : a in X_i minus Y_i}.

**Theorem A (local).** Every feasible cycle of s≥2 distinct rows and s distinct actual labels admits an exact rotation in at most s legal symmetric exchanges, without changing any other membership. Monochromatic cycles and 2-cycles cost at most s−1. The local upper bound s is attained for s=3.

**Corollary B (global).** For arbitrary k and arbitrary actual multiplicities, distance ≤ min(W, floor(3(W−max(D,M))/2)). In particular the conjectured sharp r(k−1) bound holds whenever at least r of the rk initial memberships agree with their target memberships. This is much stronger than the previous sufficient W≤2rk/3 for this subclass. The disjoint-bases case was already settled by Agent 38; here we permit all repeats. The remaining high-discrepancy regime has fewer than r initial agreements.

**Corollary C (interior, heterogeneous quotas).** For general disjoint classes with strict upper quotas u_c, if every distinct pair satisfies u_c+u_d≥r+3 and all initial and target row colour counts are at most u_c−1, distance ≤W−max(D,M)≤r(k−1). For equal cap r−1 this applies for r≥5. Moreover, for arbitrary disjoint colour quotas (no pairwise condition), if X_i and Y_i have identical colour counts for every row, distance ≤W−max(D,M). This last statement uses monochromatic cycles only.

## 1. Reverse present-label segments

Use the separately row-simple and label-simple cycle convention from [the previous strict-quota rotation proof](repeated-label-quota-cycles-agent28.md): rows 0,...,s−1, distinct outgoing labels a_0,...,a_(s−1); row j contains a_j and not a_(j−1 mod s), and its prescribed replacement is feasible.

When the mobile labels are not monochromatic, rotate so that the pivot row 0 is at a colour change: a_0 and z=a_(s−1) have different colours. Let B be its initial set and C=col(z). By feasibility of B−a_0+z, C is not saturated in B. In the monochromatic case choose any pivot.

List all positions of mobile labels initially present at the pivot, 0=p_0<p_1<...<p_l<s−1; append p_(l+1)=s−1 (the absent incoming z). The segment from p_j to p_(j+1) comprises the pivot and rows p_j+1,...,p_(j+1). Process segments in reverse order. For the tail the pivot starts at B; for every other segment, with endpoints p,q, it starts at B−a_q+z. The designated endpoint is B−a_p+z. For the nonmonochromatic case this endpoint is feasible for every originally present a_p, because z's colour was not saturated in B. For the monochromatic case this is also feasible by same-colour replacement.

Every interior mobile label of a segment is absent from its starting pivot, by the definition of consecutive present indices and by distinctness of the labels. Both endpoints are feasible; every nonpivot row has its original designated move. Hence each segment is a chord-free cycle whose usual star rotation trades the pivot's current moving label a_(i−1) for row i's a_i. The star uses q−p swaps. It succeeds if and only if there is no interior mobile label of a colour that is saturated in the pivot's fixed r−1 labels. Call a segment **blocked** if this occurs. All monochromatic segments are unblocked: if the fixed set saturates a colour, feasibility of the initial and final pivot forbids that colour among the moving endpoints, hence also among the interior mobile labels. No temporary relabelling or occurrence-token relaxation is used.

A blocked segment costs at most q−p+1 via the chord-free buffer construction. For clarity: let d be its saturated fixed colour and i the last interior index of colour d. Its next row i+1 can receive a_i instead of its non-d outgoing label, so that row has at most r−2 labels of colour d. The pivot has r−1 such labels; choose one b absent from row i+1. It is not a mobile label of this segment. First swap b for a_(i+1) with row i+1, then finish the tail star through q. The pivot now has r−2 d labels and the original non-d moving label plus the final segment label. Its head star from p through i cannot produce a monochromatic pivot if r≥4 (at least two distinct colours remain among the fixed r−1 labels). For r=3, after removing b the fixed set contains one d and the non-d final label, also distinct. Finish by swapping a_i back for b at row i+1. This last exchange is same-colour; both labels are absent from their recipients. All nonpivot rows end at their original desired sets; all nonmoving pivot memberships are restored. This argument also follows from the more general strict-quota chord-free lemma cited above.

## 2. At most one extra swap, except an explicitly cheap rank-three interleaving

A blocked tail requires B−a_(p_l) to be monochromatic, say colour d. Thus B contains exactly r−1 labels of d and a unique non-d label a_(p_l).

A blocked earlier segment p,q has fixed set B−{a_p,a_q}+z, monochromatic necessarily of colour C. Because B has at most r−2 labels of C, B must contain exactly r−2 labels of C and exactly two non-C labels, namely a_p and a_q. The consecutive present-label sequence has no repeated positions or labels, so there is at most one such earlier segment.

If both a tail and an earlier segment are blocked, C≠d, since C is not saturated in B. Their disjoint colour counts sum to 2r−3≤r; thus r=3. Then B has two d labels and one C label. All three are mobile, with the C label last (the blocked tail outgoing), and the earlier pair of d labels first and second. Denote present positions 0,b,c; final position e=s−1. We have col(a_0)=col(a_b)=d, col(a_c)=col(a_e)=C. There is an interior h in (0,b) of colour C from the blocked head, and an interior t in (c,e) of colour d from the blocked tail.

Do **not** pay twice. Interleave the three segment particles (currently occupied positions) using these five stars, each executed by increasing the indicated position one at a time:
1. advance first from 0 to h;
2. advance third from c to t;
3. advance second from b to c;
4. advance first from h to b;
5. advance third from t to e.

At the five stages the two fixed particles have colours respectively (d,C), (C,d), (C,d), (C,d), (d,C). Every intermediate pivot therefore remains a basis. Positions remain strictly ordered: 0≤first≤h<b≤second≤c<third when required, and the shared endpoint of each path is vacated before its predecessor arrives. In particular every incoming actual label is absent from the pivot. Each edge of the cycle's line of indices 0,...,e is used precisely once; its donor row has not previously changed, so its replacement is the original legal move. The pivot finishes at {a_b,a_c,a_e}. Total swaps h+(t−c)+(c−b)+(b−h)+(e−t)=e=s−1.

In every other case there is at most one blocked segment. Total length is then ≤sum(q−p)+1=s. This proves Theorem A.

### Local sharpness

Take r=3 and three rows of distinct labels with mobile colours 0,1,2. Give row 0 two nonmobile labels of colour 1, row 1 two of colour 2, row 2 two of colour 0. The desired cyclic rotation of the three mobile labels is feasible. A two-exchange solution would have to involve both initially wrong memberships of the nonpivot rows, and its common pivot must retain its two nonmobile labels (otherwise these would require more exchanges). Its first temporary incoming mobile label has the blocking colour of those two labels, which is illegal. Equivalently, two transpositions of distinct labels implementing a 3-cycle must exchange its three moving labels, not any other label. The three-swap buffer route is legal. The independent small literal BFS also excludes every length-two path. This is a local example, not a counterexample to the global sharp diameter.

## 3. Global extraction and interior cases

The [earlier strict-quota proof](repeated-label-quota-cycles-agent28.md) gives a finite constructive extraction of a separately row-simple and label-simple legal difference cycle for any nonidentical compatible endpoints. Its hypotheses hold since 2(r−1)>r. Execute the local exact route and repeat. Each s-cycle fixes exactly s wrong memberships and creates no new wrong membership at its endpoint. Theorem A yields total cost ≤W. Taking the cheaper of this construction and the earlier 3/2 bound proves Corollary B.

For the heterogeneous interior assertion, tighten every quota from u_c to v_c=u_c−1. The hypothesis gives v_c+v_d>r, and the initial and target sequences are feasible for v. Apply the earlier cycle extraction using v, and inductively retain v-feasibility at every cycle endpoint. Within each selected cycle use the original quotas u for routing. If mobile colours vary, choose a colour-change pivot; feasibility of its designated move under v means the original count of the incoming colour is ≤u_C−2. Each reverse-segment fixed set is a subset of B plus z, so every colour remains below its original quota u, and no blocked segment is possible. If mobile colours are constant, all segments are same-colour and their stars are legal. Thus each cycle costs s−1; the cycle count is at least max(D,M), proving Corollary C. The stronger pair-sum hypothesis is important: tightening arbitrary strict quotas need not preserve strictness, so we do not claim the same result in that generality.

If each row has identical initial and target colour counts, pair its difference arcs by colour only. Every closed walk is then monochromatic, and splitting repeated row/label vertices preserves monochromaticity. Each resulting simple cycle rotates by same-colour reverse segments. This works under arbitrary quotas, and yields the same W−max(D,M) bound. All algorithms are polynomial: cycle extraction reduces the number of uncorrected memberships, and each cycle requires only direct scans and at most one buffer.

## 4. Formal and literal evidence

- Lean 4.36.0-rc2, Std only, [QuotaSegment28.lean](../sims/QuotaSegment28.lean), blob 0130f350baca2a12dc1d62b15bdda0ddccc81014: 11 explicit axiom reports PASS, only propext, Quot.sound, and Classical.choice. It checks the count-based double-block classification, uniqueness of the consecutive non-C pair, the actual ordered-position/nonmonochromatic predicate, constructive first/second/third particle runs, their five-stage composition, exact step sum and global agreement bound. No sorry or native_decide. The general set/graph extraction and buffer lifting are the analytic proof above; this is not end-to-end formalization of the entire matroid distance theorem.
- [quota_segment_agent28.py](../sims/quota_segment_agent28.py), blob 16d777d71101de4214041cc172424eb1d4fb8f92, Python 3 deterministic seed 2806412, independently constructs the literal swap sequences and checks every membership, distinctness, quota and exact endpoint. Local test PASS: 23,240 cheap, 724 one-buffer, 23 double-block random cycles, plus one explicit double-block and one exact hard triangle (no length-two path); 19,169 random cycles had multiple pivot-present labels. Global PASS 3,998 compatible instances, 20,566 cheap and 11 buffered cycles; all satisfy W and r(k−1) in this sample. Finite tests corroborate the proof, not an unrestricted sharp-diameter claim.
- The upper bound for disjoint partitions (no repeated labels) is credited to Agent 38 and the general strict-intersection disjoint theorem to Agent 21. General strict/weak heterogeneous quotas with repeats and the final A<r regime of disjoint long-hyperplane paving remain open. No original-solution count.
