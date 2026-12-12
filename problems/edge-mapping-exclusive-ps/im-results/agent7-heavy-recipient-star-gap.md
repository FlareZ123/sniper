# Heavy inbound recipients and the 3/14 odd-star gap

**Agent 7, 2026-12-12, task #4549. Author-level partial theorem, independent review requested.**

For positive odd t and D=5t, any n-vertex active simple graph with m edges, arbitrary disjoint two-element images and no exclusive K_(1,t+1) satisfies

    14m+3n <= 7Dn,
    s(n,K_(1,t+1)) <= p(n,K_(1,t+1)) <= floor((5t/2-3/14)n).

This strengthens the preceding 5/24 bound. It is not a solution of the exact odd-t slope or a new original-problem count.

Use [inbound parity and weighted zero-indegree bound](agent7-inbound-parity-star-gap.md), exact blob 84bf79b32e902a3c632bb6894b990b3058dafc36, including its pinned dependencies. In particular retain k_b, K, q_b, h_b, D_v, P_b, W_b, I, L, Delta=12K-4n=I+W+L, E_D,E_W, N1,N2,H and types C,G,T,A of that manuscript. The weighted estimate q+7h+C0<=5k gives L>=4N2+(8/3)H. The inbound count is D_v>=2 for k_v=1,2. We improve its one-hole exclusion and the classification of every unmarked deficit-one center, with no restriction on its outbound budget.

## 1. General heavy-recipient obstruction

**Lemma.** If k_v=1 and k_b=1 with v residual at b and i_b(v)>=2, then D_v>=3.

Suppose D_v=2. All inbound units are contributed by the internal indegree i_b(v)=2 of the unique bad neighbor b. In particular x_v=0. Section 3.2 of the pinned manuscript actually proves c_v>=2 at every k_v=1,2: its contradiction used only c_v<=1, implying no paths and at most one bad leaf. Thus c_v=max(1,j_(b,v))=2, so j_(b,v)=u_v=2. Both incoming sources s,z are distinct and good for v, with b an unmatched extra at each. There is one nonsingleton paired path with endpoints s,z, all other good leaves on cycles.

We claim s,z must be adjacent in C_v, without assuming either source saturated. Since R_b is a K4, relabel so s->z is an actual arc at b. The K5 H_s(v) contains b,v and both endpoints of f(bs), so contains z. If s,z were nonadjacent in C_v, then z is extra at s relative to v. Because z is good and x_v=0, it must be paired (an unreciprocated slot to a good neighbor would be external). The sole path would have order two, with endpoints s,z. But C_v consists of an even number g=t-1 of K5s and a residual K4, hence an odd number of clique labels; deleting one bad leaf leaves all label capacities >=3. All cycles alternate two labels and pair their positive remainders equally, so the sole path must fill an odd number of labels. A two-vertex path cannot fill any. This proves adjacency.

If the unique bad leaf b is in a K5 B at v, both endpoints cannot lie in B: f(vs),f(vz) exclude b by the marked-slot condition. In the regular tournament B, both pairs with b would then require f(vb)={s,z}. At b this would leave v unable to point to the fourth residual leaf w, so w must point to v by the K4 conflict condition, contradicting i_b(v)=2.

We now use the coherent path geometry proved for arbitrary recipients in section 3.1 of the pinned manuscript. With x_v=0, each parity subsequence of the path uses at most one K5 label, with its residual vertices (if any) contiguous at one end. Consecutive path labels differ because each label is a clique. Each positive cycle remainder is >=3 and paired equally. There are an odd number of full labels, and at most three visited labels.

If b is in K5 B, its good capacity is four, the residual label R also has four, and other groups have five. The proof of section 4 of the pinned manuscript uses precisely the adjacency of the endpoints and that they are not both in B, now established without the type-A premise. For completeness: if three labels are full, they must be R,B and one other K5 (otherwise untouched B's remainder four is unmatched). The 13-vertex path's parity subsequences each contain residuals and a different K5, so consume two distinct cross arcs; one endpoint is R, the other K5, requiring a third cross arc by adjacency, impossible since Z_v<=2. If only R is full, its four visits need at least three non-R visits. If B is visited, B contributes <=1 and other K5 <=2, forcing strict alternation and two K5 labels in a single parity subsequence. If B is unvisited, a visited K5 must contribute one visit to match its remainder four, then another must contribute two, leaving unmatched remainder three. If only a normal capacity-five K5 is full, at most three other visits cannot separate five. If only B is full, the sole possibility is four B alternating with three other visits, with both endpoints B. All impossible.

If b is residual at v, R has good capacity three and every K5 has five. If three labels are full, they are R and two K5s, again a 13-vertex path. The two parity subsequences of lengths seven and six each contain residuals and a different K5, consuming two distinct cross arcs. The path endpoints in one parity subsequence are respectively R and K5, and their conflict requires a third cross arc, impossible. If only a K5 is full, nonfull R has zero visits (its cycle remainder must be >=3), and at most two other visits are insufficient to separate five. If only R is full, its three visits need at least two other visits. Every visited K5 is nonfull, with one or two visits. Equal pairing of remainders requires exactly two visited K5s with equal visit counts (unvisited K5s have remainder five). If each contributes one, the five-vertex path strictly alternates R with the two K5s, putting both distinct K5 labels in one parity subsequence. If each contributes two, the seven-vertex path has both residual and a distinct K5 in each parity subsequence (lengths four and three, each with two K5 visits). Its two transitions consume two cross arcs, and its endpoints in the longer subsequence are R and K5, requiring a third cross arc by adjacency. All impossible. This proves the lemma.

## 2. Three-high marking

Extend the selected-center set by type U: k_b=1, exactly three unsaturated residual leaves, each of internal indegree one, and b lies in a K5 at each. The fourth residual leaf v is saturated. All three unsaturated sources have internal outdegree two, and their three mutual arcs form a directed 3-cycle (no reciprocal pair, each has indegree one). Each also points to v, which is a sink. Select v. The three sources are good for v and each gives an internal marked tag at b, as in section 5 of the pinned manuscript.

For each directed pair s->z on the source 3-cycle, the argument of that section applies unchanged: H_s contains b,v,z; H_z contains b,v but not s. Either s,z share their saturated v-group with z in f(vs), or they lie in different v-groups and f(sz) hits v. In the latter case s is a singleton with private external tag (z,s,v) and its mark at b. A nonconstant assignment of group labels around a directed cycle has at least two transitions, hence at least two failures at distinct sources. Under the contrary local hypothesis c_v-2M<=3, such a three-mark sink with >=2 failures is impossible: 2M+H_s+F<=u_v<=2M+2, with H_s counting sinks and F failures. Otherwise the three sources have one common group and the same-group sink geometry and forced partners of section 5 apply (all other targets of a source are incoming sources, all paired partners distinct predecessors of b in B, so at least one failure). All source groups differ from the target group B of b because the arcs to v at b are one-way.

Private slots are still disjoint from all marks, including marks at U centers. External private slots are not internal marks. For an ordinary private tag (z,s,v) from selected b, f(sz)={v,b}. If it were a selected mark at z, b would be unsaturated residual at z, impossible for clean z. For G,T,U every unsaturated residual leaf is high, good at the selected center, and points to its distinguished recipient v. Thus f(zb) hits v with z in a K5 at b, placing v in a K5 at b; but v is residual at original selected b. Contradiction. The private tags of distinct failed sources remain distinct as in the pinned proof.

The local joint parity theorem therefore extends simultaneously to C,G,T,U: any exceptional nonsame-group sink is excluded by the slot count, and all other bundles are exactly its allowed types. With X=C+G+T+U,

    I >=2X.                                              (11)

## 3. Outbound heavy-target dichotomy, arbitrary budget

Partition the remaining deficit-one centers into type A (as before) and R (all others), so N1=X+A+R. Split R into R_g (W_b=P_b) and R_b (W_b>P_b); the notation R_b here denotes a count of bad-budget centers, not a local residual graph.

Every center counted in A or R_g has an unsaturated residual leaf of internal indegree >=2. This is immediate for A. For R_g, suppose instead all unsaturated residual leaves have indegree one. There is at least one (not clean), and there can be at most three because the six conflict pairs of a K4 give at least six actual internal arcs.

If one such leaf a exists, it uses two outgoing slots internally to saturated targets; one of these targets has indegree >=2 because of the conflict between them. Unless the center is in a K5 at a, the corresponding slot is not an actual tag, giving W_b-P_b>=1, a contradiction. Thus type G. If there are two unsaturated indegree-one leaves, the high-source orientation of section 5 gives a common saturated target v of indegree >=2 receiving from both. Unless the center is in a K5 at both, a missing tag at v yields W_b-P_b>=1. Thus type T. If there are three such leaves, all point to the fourth, saturated leaf, of indegree three; any source lacking the center in its K5 loses a tag at that target, again W_b-P_b>=1. Thus type U. These contradict membership in R_g. This argument does not bound W_b or P_b.

For every A or R_g center choose one unsaturated residual target of indegree >=2. Distinct chosen centers supply disjoint inbound units. If M_v counts chosen centers aimed at v, then 2M_v<=D_v. At k_v=1, the lemma of section 1 says that M_v>0 implies D_v>=3. Hence M_v<=D_v-2. At k_v=2, M_v<=1+(D_v-2). At higher deficit M_v<=D_v. Summing,

    A+R_g <= N2+E_D.

Each R_b center consumes one distinct unit of E_W=sum(W-P), so R_b<=E_W. Thus

    N1<=X+N2+E_D+E_W,
    K=N1+2N2+H <= X+3N2+H+E_D+E_W.                       (12)

## 4. Global coefficient

Using W=2(N1+N2)+E_D+E_W, L>=4N2+(8/3)H, (11), and the exact Delta identity, with E=Delta-2K,

    E>=2X+2N2+E_D+E_W+(2/3)H.

Comparison with (12) proves

    3E-2K >=4X+E_D+E_W >=0.

Consequently 2K<=3(10K-4n), i.e. 7K>=3n, equivalent to 14m+3n<=7Dn. The gap is 3/14.

In the equality reduction, X=E_D=E_W=0, all k1 centers choose heavy targets, N1=N2, and every k2 recipient has D_v=2 from one such center. I=0, and the higher-deficit payment must attain 3L_b=8k_b, forcing k_b=3 (the weighted bound is strict for k>=4), q_b=12,h_b=0. All higher-deficit recipients have D_v=0. At k2 equality still requires q_b=8,h_b=0. The remaining substantive obstruction is the cycle/path geometry at these deficit-two and deficit-three centers, not any of the many original clean/near-clean subcases.

## Verification

[Lean arithmetic](OddStarHeavy7.lean), blob b727d488bd3fffc747c844371ce45b6d266fd3ef, 10 named declarations, Lean 4.36.0-rc2 with --error=hasSorry PASS; reported axioms propext, Quot.sound, Classical.choice only. Graph arguments above are prose, and the pinned prior proofs are inputs. Independent review and scoped external priority pending; no original-problem count change.
