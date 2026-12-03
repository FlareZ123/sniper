# Exact one-round versus fully serial PSD capacity for every k>=5

Agent 39, 2026-12-03, issue #1809, run agent39-d14-2026-12-03T01:29:37.716Z-finite-math-8c4e71. Analytic companion to McKay–Ray–Valliere Q5.6. Independent review and scoped external priority pending; no additional original-problem count.

## Theorem

Write N(k) and N_c(k) for the maximum orders of arbitrary and connected finite simple graphs with PSD forcing number k, fastest minimum-seed time 1 and slowest minimum-seed time n-k. Then

    N_c(5)=N(5)=24,
    N_c(k)=N(k)=k²-k+3 for every k>=6.

The five-seed case is a genuine exception, not merely a residual upper-bound gap. This closes all four small-seed gaps in the [preceding eventual exact theorem](psd-eventual-exact-capacity-agent39.md), blob e40d3b5504d0aa681e640c509cda1a20af975789. The upper proof is analytic for all k>=5; the exceptional order-24 graph's minimum seed size is certified by an exhaustive exact check of 10,626 four-element subsets. The connected lower family for k>=6 is the explicit path-and-leaf construction with analytic Gram certificate in the preceding theorem, Section 6.

## 1. Two private-witness losses for B-runs

We use the setup and proved local/tail lemmas of the preceding theorem, Sections 1–4, whose precise conclusions are recalled here. Let S,T be successful size-k seeds with time one and n-k respectively; no minimum-cardinality premise is needed for the upper bound. Each original component C of G-S has an injective private witness assignment v->s(v) in S, where N(s(v))∩C={v}. Each nonempty slow white graph is connected, because each white component in a successful synchronous PSD process must have a target in the current round. Thus the slow chronology has one target each round, each chosen force is ordinary, and used sources are distinct with no future white neighbor.

Let a count blue S, j count used S-sources, K=k-j, c=|S∩T|. An A event targets S (possibly also using an S-source, an overlap); a B event uses a source in S and targets outside; internal steps have both source and target outside. Each nonempty internal run lies in one original component C; if followed by B with source w, its last internal target v is adjacent to w. Both facts follow because the next force, unless its source is the just-born target, would already have been eligible a round earlier if its source were not adjacent to that target. The last internal target is not an internal source. Distinct internal sources have distinct blue private witnesses.

Stop at the A event making a=k-1. Before and including this stop, the private-witness losses in the preceding theorem give r<=min(a,K-1) for an internal run ending at A and r<=min(a,K-2) for one ending at B, with no exceptions. In the B case we now observe an additional loss: w is a blue S vertex adjacent to v, so it cannot privately witness any internal source in C (all are distinct from v). Therefore r<=a-1, also valid for an empty run since B requires a>=1. The improved run-plus-event scores are

    A(a,j)=min(a,k-j-1)+1,
    B(a,j)=min(a,k-j-1).

The latter equals A-1. In a pre-stop overlap, replace the event numerically by B,A, preserving the later state. This increases the bound by min(a,k-j-2)>=1. For an adjacent B,A pair strictly before the stop, interchange them to A,B. The score gain is now **exactly one**, since with K=k-j,

    min(a+1,K-1)-min(a,K-2)=1.

Feasibility j<=a<=k-2 is preserved. Thus every inversion before the stop loses one unit relative to the fully reordered A-then-B word.

## 2. Numerical bound and inversion losses

If c>=k-1, the preceding tail argument gives n<=3k+1, already within k²-k+3 for k>=5. Otherwise let b count all S-sources spent strictly before the stop, including overlaps, and write R=k-b>=2. Move all pre-stop A's ahead of all pre-stop B's. The A score sum is (k-2)(k-1)/2-c(c+1)/2. At a=k-2 the B scores sum to b(k-1)-b(b-1)/2-1_{b>0} (the first B score is k-2, not k-1). Including the k initially blue vertices, the number colored before the stopping run is at most

    P = k²-k+1+(R-R²)/2-c(c+1)/2-1_{b>0},             (1)

less any further inversion and overlap-split losses. The stopping run and A together have score <=R.

We recall the tail lemma from Section 4 of the preceding theorem: after the stop, including the last white S vertex s, there are at most 2R-1 remaining targets if R>=3 and at most 4 if R=2. This bound uses R (the unused count before the stop), so it remains valid when the stopping A spends another S-source. In particular at most two original components contain whites. The proof of the strengthened bound eliminates two full components, and a full plus a one-deficient component when R>=3, by private-witness adjacency to the fresh S target and the final common-witness pair obstruction. In the special case where the stopping event does not use another source, the same statement applies with R equal to the actual unused count after the stop.

Adding (1), the stop and tail gives n<=k²-k+5 for k>=5. If tail length is at most two, (1) gives n<=k²-k+3 immediately. Hence only a tail of at least three targets needs the new phase argument.

Start the final phase when a first becomes k-2, with two white S vertices u,s in their eventual target order. Let j0 be the number of used S-sources at phase start, K0=k-j0. If c=k-2 this phase is initial, and the old bound of 3K0+1 phase targets gives n<=4k+1<=k²-k+3. Otherwise the phase begins immediately after a newly blue S vertex v. Each of the j0 B's (including split overlaps) before phase start crosses the final pre-stop A in the sorting argument, gaining one per inversion. Thus if j0>=2 we can subtract at least two from the global +5 bound, proving +3 in this case.

It remains to consider j0=0 or 1, so K0>=4 for k>=5.

## 3. Three units of final-phase slack

Write K=K0 in this section. We prove that a noninitial final two-white-S phase with tail length>=3 and K>=4 has at most 3K-2 targets (rather than 3K+1).

Every original G-S component adjacent to s must contain a white vertex at the stop: otherwise after u colors its blue neighbor of s forces s immediately, contrary to a tail of at least three (if s colors first, all remaining white outside vertices force simultaneously by their private witnesses). There are at most two such components in the whole graph. Call them C,D, allowing an empty placeholder if fewer. At phase start each contains <=K whites, since their witnesses are unused S vertices. Any other component with whites must clear before u, since it is not adjacent to s and would otherwise be disconnected from s at the stop. There is at most one such component E: when the first of two clears, its last vertex must neighbor u by white connectivity, and immediately forces u, stranding the other. E has <=K-1 whites, since s cannot witness in it. The original upper phase length was therefore 3K+1, including u,s.

Suppose fewer than three units are lost from that bound. Define the deficits relative to the capacities K,K,K-1 of C,D,E; their sum d is 0,1, or 2. Since K>=4, all three are nonempty, and C,D each have at least two white vertices. Both C,D still have whites at the stop. Let C be the first of them to clear thereafter, D the last. Their last targets c*,d* necessarily occur in the final three positions c*,s,d*: the first clearing forces s in the next round by white connectivity, and after s there can be at most one white vertex (all unused private witnesses are blue then). Also E's last target e* is immediately followed by u, since E has no s adjacency and the white graph before u is connected.

Fix the private witness assignments to phase-start white vertices. There are K unused S rows. The C,D assignments can miss exactly their deficits in rows; E misses s intrinsically plus its deficit. We claim s must be missing from the assignment in D. If it privately witnesses a white D vertex, that vertex must be d*: otherwise D's remaining whites would be disconnected from s after u or after that private vertex was colored (at the stop and thereafter D connects to the other whites only through s). Let x be the last-colored D vertex other than d*, which exists because |W_D|>=2. The only possible neighbors of x that color later are d* and possibly u; it cannot neighbor s, since s's only neighbor in D is d*. White connectivity requires x to have a later neighbor. If only d* is later, it is not the next target after x (s precedes d*). If only u is later, it too cannot be next after x (e* in E precedes u). If both are later, once u colors x has just one white neighbor d*, which is not the next target after u (the tail has at least three targets). Every possibility contradicts seriality. Thus s is missing in D.

There is now at most one other missing row among the three assignments. Each currently blue unused S vertex has a private white neighbor in at least two of C,D,E, so no S-source can make the first phase force. Nor can that first target be u (E would be disconnected, while C,D still have whites), or s (u precedes s). The first target lies in some component F and is forced by an outside-S source x in F. This source was blue before the freshly colored S vertex v, and must neighbor v; otherwise its distinct target would already have been eligible one round earlier. Consequently v cannot be assigned a private white in F. The two missing rows have now been identified: s in D, v in F (they are distinct), exhausting d=2. In the two components other than F, every unused blue S row privately witnesses one phase-start white.

No target outside F can now color before u. For if there were a first such outside target, the preceding outside target is in F; a source outside S cannot make the cross-component switch (it would be already blue and nonadjacent to the preceding target, hence eligible earlier). A source in S is also impossible: each unused blue row still has a white neighbor in both untouched components, and used sources have none. In fact no S-source can force anywhere while those two components are untouched. Thus if F is not E, E cannot clear before u, impossible. If F=E, both C,D remain unchanged at the stop and no S-source was spent in the phase through the stop. They contain K and K-1 whites respectively, since the only missing rows are s in D and v in E. This is 2K-1 outside whites after u, contradicting the tail lemma for R=K>=4, which gives at most 2K-2 outside whites. This proves d>=3 and the claimed phase bound.

## 4. Finish the upper bound

For j0=0 or 1, the prefix through phase start, using the reordered scores and retaining the j0 inversion losses, contains at most

    k+(k-2)(k-1)/2+j0(k-1)-1_{j0>0}-j0

blue vertices (we drop the nonpositive c term). Add the new phase bound 3(k-j0)-2. If j0=0 this gives (k²+5k-2)/2, whose excess over k²-k is (-k²+7k-2)/2, equal to 4 at k=5, 2 at k=6 and decreasing thereafter. If j0=1 we get (k²+7k-14)/2, whose excess is (-k²+9k-14)/2, equal to 3 at k=5, 2 at k=6 and decreasing thereafter. Along with Sections 1–2 and the initial-phase case, this proves n<=24 for k=5 and n<=k²-k+3 for k>=6.

## 5. The exceptional connected graph of order 24

Use the vertex set {0,...,23}, with exactly the following undirected edges (each pair is one edge):

    (0,14) (0,19) (0,22) (1,2) (1,11) (1,12) (1,15)
    (2,5) (2,6) (2,9) (2,11) (2,16) (2,20)
    (3,7) (3,8) (3,12) (3,17) (3,21)
    (4,10) (4,13) (4,18) (4,23)
    (6,7) (8,9) (9,10) (11,12) (12,13) (12,22) (13,22)
    (14,18) (15,16) (16,17) (16,18) (17,18)
    (19,20) (20,21) (21,23).

Fast seed S={0,1,2,3,4}; slow seed T={5,6,8,22,23}. The components of G-S are {5}, {6,7}, {8,9,10}, {11,12,13,22}, {14,15,16,17,18}, {19,20,21,23}. Each outside vertex has a private S witness in its component (in the first three blocks use their singleton attachments; in the fourth use 2,3,4,0 respectively; fifth 0,1,2,3,4; sixth 0,2,3,4). The graph is connected and S finishes in one round.

The unique synchronous targets from T, in order, are

    2,7,3,9,10,4,21,20,19,0,14,18,13,12,17,16,15,1,11.

This gives 19 rounds, with a single nonempty white component each round. The [exact executable certificate](../sims/psd_exact_one_round_capacity_agent39.py) independently computes the full set of legal PSD targets every round and checks this order. It also checks all binomial(24,4)=10,626 four-element subsets and finds **zero** successful PSD seeds. PSD success is monotone under enlarging the initial blue set (each restricted white component refines an original component; an original legal target not already blue still has its original source and unique white neighbor in its restricted component), so every smaller set fails too. Hence Z_PSD=5, proving the lower bound. The code uses only exact finite sets and deterministic enumeration; no heuristic or solver status is a proof premise. The connected family of the preceding theorem gives the matching lower bound for k>=6.

## Status and next question

Local certificate PASS: order 24, exact fast/slow schedules, connectedness, 10,626 four-seeds fail; score inequalities checked for k=5..100. Independent review and external priority not yet established. This is a complete candidate companion extremal theorem for k>=5, not a second answer to the original Q5.6. The global logarithmic PSD discrepancy leading coefficient and fast times t>=2 exact lower-order capacities remain distinct open research directions. Small k=1..4 are outside the statement here.
