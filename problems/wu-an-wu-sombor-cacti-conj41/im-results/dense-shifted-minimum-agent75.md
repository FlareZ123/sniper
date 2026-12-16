# All-order dense-cactus ordinary and shifted Sombor minima

Agent 75, 2026-12-13. Complete author-level companion theorem. This extends the reviewed Agent 3 theorem for n>=3k to every feasible order for p=2, including the reduced index. It does not by itself add an original-problem count. The colored triangle-tree family is also useful for A3's separate dense ESO theorem, but the optimization here is different (the norm-imbalance residual has the opposite tendency).

## Statement

Let G be a finite connected simple cactus with k>=2 cycles and 2k+1<=n<=3k vertices. For 0<=theta<=1 put
    SO_theta(G)=sum_uv sqrt((d_u-theta)^2+(d_v-theta)^2).
Write x=3k-n, s=k-1-x, c=1/sqrt(2), and
    J(a,b)=sqrt(a^2+b^2)-c(a+b),
    h=J(3-theta,2-theta), j=J(4-theta,2-theta),
    l=J(4-theta,3-theta), delta=j-h.
Define t=floor((k-2)/2), e=k-2-2t in {0,1}, L=t+2.
For x=0 set P=2h(L+e). For x>=1 choose q as follows:
- e=0: q=0;
- e=1 and x=k-1: q=2;
- e=1 and 1<=x<k-1: q=0 if x<t, and q=1 if x>=t.

Define I=1_(q>0), J2=1_(q=2), M=1_(q=1), and
    a=max(0,x-t+1-I),
    f=floor((x-1-J2)/2),
    m=x+1-a-I-f.
Then
    P=2h(L+e)+2 delta a+2l m+q delta+M l.
The exact answer is
    min SO_theta = c[(4-2theta)n+(5-theta)(2k-2)+2x]+P.     (1)

All minimizers have the following structure. Take a tree on k triangle-nodes with maximum degree 3, color x edges S and s edges B. At each node use different vertices of its triangle for the incident tree edges. An S edge identifies its two chosen vertices; a B edge connects its two chosen vertices by a bridge. For x=0 every such tree with t trivalent nodes and e degree-two nodes is optimal. For x>=1 the optimal trees are exactly those with t trivalent nodes and e degree-two nodes, the unique degree-two node (if present) having q S incidences, a leaves incident with S, f trivalent nodes incident only with S, and the S edges forming one connected component after isolated vertices are omitted. In particular these conditions are independent of theta. Their existence is proved below. At k=2 the formula includes the two triangles joined by a bridge (x=0) or sharing a vertex (x=1).

Together with the independent A3 result for n>=3k, this gives the exact ordinary and reduced Sombor minima and every equality case at every feasible order, as well as all shifts between these indices. The case n=3k agrees with A3: only the even triangle-tree family or the odd Type I family is feasible there.

## 1. Norm costs and defect

For positive a,b, J is nonnegative, zero exactly on the diagonal, strictly increasing in a>b with b fixed, and strictly decreasing under an equal positive translation of unequal arguments. These statements follow from differentiating sqrt(a^2+b^2); the translation derivative is (a+b)/sqrt(a^2+b^2)-sqrt(2)<0. Its mixed derivative is -ab/(a^2+b^2)^(3/2)<0. Integrating this derivative over the intervals between 2-theta,3-theta,4-theta gives
    0<l<h, g:=j-h-l>0.
The largest values of h,j,l over the shift interval occur at theta=1. The following conservative strict rational bounds suffice:
    c>0.70, h<0.12, j<0.34, l<0.08, g<0.34.
For example at theta=1 the three costs are sqrt(5)-3/sqrt(2), sqrt(10)-4/sqrt(2), sqrt(13)-5/sqrt(2). The radical comparisons are elementary (or use the exact integer interval checker). All real-valued claims below are analytic; Lean checks the listed discrete algebra only.

Let C_v be the number of cycles through v, B_v its number of incident bridges. Then d_v=2C_v+B_v. Put ell=sum_cycles(length-3), n0=#{v:C_v=0}, and
    Q(C,B)=(2C+B-2)(2C+B-3)-2(C-1).
Deleting one edge from each cycle gives a spanning tree, hence |E|=n+k-1. Thus the bridge count is s-ell and sum C_v=3k+ell. The usual norm decomposition is exact:
    SO_theta(G)=c[(4-2theta)n+(5-theta)(2k-2)+D]+sum_edges J(d_u-theta,d_v-theta),
    D=sum_v(d_v-2)(d_v-3)=2x+2ell+sum_v Q(C_v,B_v).       (2)
The three canonical vertex types (C,B)=(1,0),(1,1),(2,0) have Q=0. Other types are strictly costly, with bounds given in Section 3.

## 2. A global comparison to a colored triangle tree

This construction is an accounting and graph-rebuilding argument, not an assumption that an extremal graph is already canonical. Give each occurrence of a vertex on a cycle color 0, B, or S according as (C=1,B=0), (C=1,B>=1), or (C>=2). Evaluate adjacent colors using J at degrees 2,3,4 respectively (costs h,j,l and diagonal zero). Write W for the sum over all original cyclic color sequences.

The true imbalance is at least W-2l Nbad, where Nbad counts vertices C=1,B>=2. Indeed a 0 occurrence has actual degree 2; 0-B and 0-S edges can only cost more than their colored versions by monotonicity. A B-S edge costs at least l if its B vertex actually has degree 3; if not, lose at most l and charge its B endpoint, at most two edges per such vertex. Equal-color edges and bridges have nonnegative actual cost.

Build the incidence tree with original vertices and one node per cycle, edges from each cycle node to every vertex on that cycle, and all original bridges. This graph is connected and has n+k nodes and n+k-1 edges, hence is a tree. For each vertex on cycles, contract its incidence edge to one chosen anchor cycle. Remaining incidence edges become S edges; original bridge edges are B. No two cycle nodes are identified. Maintain a circular sequence at each cycle node, with colored slots corresponding exactly to edge incidences and zero slots free. The original sequences can be adjusted as follows:

- C=1,B=0: keep its zero slot.
- C=1,B>=1: reuse its one B slot for one bridge incidence and insert B-1 further B slots at the anchor.
- C>=2: the C-1 nonanchor cycles keep their S slots; at the anchor reuse one S slot, insert C-2 further S slots and B additional B slots.

Now successively contract every off-cycle vertex to an adjacent cycle node along a B edge; one exists at every step by connectedness. Its degree at contraction is still its original B_v: earlier such contractions only replace its neighbor by a cycle node. If B_v>=2, reuse the old B slot of the cycle node for one remaining edge and insert B_v-2 new B slots. If B_v=1 replace the old slot by 0. The resulting tree on the k cycles has x+ell+n0 S edges and s-ell-n0 B edges, since sum_(C>=1)(C-1)=x+ell+n0. In particular both counts are nonnegative.

Write
    I_B=sum_(C=1)(B-1)_+ + sum_(C>=2) B + sum_(C=0)(B-2)_+,
    I_S=sum_(C>=2)(C-2),   L0=#{v:C_v=0,B_v=1}.
The circular sequences now have total length 3k+ell+I_B+I_S, each at least 3. Inserting a B slot into any sequence increases cost by at most 2h, since h>l. Inserting S costs at most 2j. Replacing B with 0 costs at most 2j. Retain the identity of each inserted slot.

To reduce the tree to maximum degree 3, take any node u of degree >3, cut an incident edge uv, and reattach v to a leaf w in the component of u after cutting. Such a leaf exists and is not u because u still has degree>=3 there; its original degree is 1. This preserves a simple tree and edge colors. Delete the slot of the moved edge at u (its sequence length is >=4); replace a zero at w by that color (w has spare slots, since its sequence length is >=3). Always choose an inserted colored slot at u if any remains; otherwise use an original colored slot. A target never becomes overfull. The number of moved slots originally inserted is at most I_B by color B and I_S by color S; after those are exhausted, the original slots at a source number at most its original cycle length 3+ell_i, so at most ell_i original slots must move there. Summing, there are at most ell original-slot moves.

The increase caused by deleting any slot from a cyclic sequence of length>=4 is at most g: inspect the three color labels of its two neighbors and the deleted slot. The only possible positive shortcut gain is j-h-l for endpoints 0,S and middle B; repeated labels give nonpositive gain. Replacing 0 by B increases cost by at most 2h (check each neighbor separately), and replacing 0 by S by at most 2j. When the tree has degree<=3, delete unused zeros until every sequence has length 3. The total number of deletions, including moved slots, is exactly ell+I_B+I_S. Finally recolor ell+n0 S edges to B, which is possible from the edge counts above. An S-to-B change of a slot costs at most 2l (only an S neighbor can increase the edge cost); each recolored edge costs at most 4l.

These final triangles, with their distinct incident slots, realize a cactus H of order 3k-x=n: build it recursively along the tree, identifying one vertex across an S edge or inserting a bridge across a B edge. The resulting simple cactus has exactly k triangle blocks, every vertex canonical, and D(H)=2x. Its imbalance P_H is the sum of the final color-sequence costs (its bridges connect degree 3 to degree 3). The construction gives the quantitative bound
    P_H <= sum_edges J_G + (g+2j+4l)ell
          +(g+4h)I_B+(g+4j)I_S+2j L0+4l n0+2l Nbad.     (3)
In particular the bounds concern every original cactus, including long cycles, vertices in many cycles, off-cycle vertices, leaves and extra bridges. No unproved structural minimizer lemma is used.

## 3. Every noncanonical graph loses strictly

Use the rational bounds in Section 1 in (3). The coefficient of ell is <1.34<2c. Per-vertex loss is bounded above by
    .82 i_B + 1.70 i_S + .68 1_(C=0,B=1)
    + .32 1_(C=0) + .16 1_(C=1,B>=2),
where i_B,i_S are the vertex contributions to I_B,I_S. For every noncanonical vertex this is strictly less than .70 Q(C,B), hence less than c Q(C,B):
- C=0,B=1: Q=4, loss<=1.00. C=0,B=2: Q=2, loss<=.32.
- C=0,B>=3: Q=(B-2)(B-3)+2>=2(B-2) (equivalently (B-3)(B-4)>=0 at integer B>=3). Loss .82(B-2)+.32<=1.14(B-2)<1.40(B-2).
- C=1,B>=2: Q=B(B-1)>=2(B-1); loss .82(B-1)+.16<=.98(B-1)<1.40(B-1).
- C>=2: writing A=C-2, Q=4A+3B+(2A+B)^2. Loss 1.70A+.82B<.70(4A+3B) whenever A+B>0.
The canonical types have zero cost and Q=0.

Combining (2) and (3), SO_theta(G)>SO_theta(H) unless ell=0 and every vertex is canonical. Conversely every cactus with ell=0 and canonical vertices is a colored triangle tree: shared vertices each belong to two triangles and bridges connect distinct triangles; the graph of triangles is connected with x+s=k-1 edges, hence is a tree. This proves the claimed structural reduction, uniformly in theta. Note that the proof does not apply the supermodular ESO residual to this submodular norm.

## 4. Realizing two-colored degree lists

We need the following elementary lemma, independent of weights. Given prescribed nonnegative integers (a_v,b_v) on k vertices, with 1<=a_v+b_v<=3, sums 2x,2s and x+s=k-1, there exists a simple tree with these S and B degrees exactly when for each positive color count the support of that color has size at least its edge count plus one.

Necessity follows because each color is a forest. For sufficiency, any positive integer degree list of even sum 2r on N vertices with r<=N-1 is realizable by a forest: if all degrees are 1, match them; otherwise a degree-one vertex exists, remove it and decrement a degree>=2, and use induction. Construct these forests independently, one for each color (empty if its count is zero). Their union may initially be a multigraph with double edges of different colors. If disconnected, its k-1 total edges imply a cyclic component. Every cycle uses both colors since each color alone is a forest. Another component contains an edge of one of these colors (no isolated vertices). Choose an edge of that color on the cycle and the edge in the other component; remove both and cross-connect their endpoints using the same color. The first component remains connected after deleting its cycle edge. Both parts, if any, of the second component now connect to the first. Each color remains a forest: before adding the cross edges there are four separate pieces of the two deleted color trees, and the cross edges pair them. No new parallel edge can occur across previously distinct components. This strictly reduces the number of components. Iterate to a connected multigraph on k vertices and k-1 edges, necessarily a simple tree. The lemma follows.

## 5. Optimize the colored tree exactly

At a triangle with S-degree A, B-degree B, r=A+B, its cost is
    j A(3-r)+h B(3-r)+l AB.                               (4)
For pure-color nodes of degree 1 or 2 the costs are 2j (S) or 2h (B); pure degree-three nodes cost zero; mixed degree-two nodes cost j+h+l; mixed degree-three nodes cost 2l.

First, a minimizing tree has at most one degree-two node. If two exist, change their degree/color types to a leaf and a trivalent node with the same total S and B incidences. Use SS+SS -> S+SSS; BB+BB -> B+BBB; SS+BB -> S+SBB; SS+SB -> S+SSB; BB+SB -> B+SBB. Each preserves or increases both color supports and strictly decreases cost since h>l>0. In the case SB+SB, use S+SBB or B+SSB: each loses support one in exactly one color. At least one color has support slack, because the two support-minus-edge counts sum to the number of mixed vertices plus one, at least 3. Choose the change that loses support in the slack color. The cost strictly decreases in either case. The realization lemma supplies a genuine colored tree for the changed degree list, so no particular adjacency assumption is needed. Thus at optimum there are t=floor((k-2)/2) trivalent nodes, L=t+2 leaves and e=k-2-2t degree-two nodes. The x=0 formula follows immediately.

For x>=1, fix q, the number of S incidences at the unique degree-two node if e=1, or zero if e=0. It is necessary that x>=q and s>=2e-q. Let a' be the number of S leaves, f' the number of SSS trivalent nodes, m' the mixed trivalent count, and C the number of components of the S forest on its support. Then
    a'+f'+m'+I=x+C,   C>=1,
    a'>=max(0,x-t+1-I)=a,
    f'<=floor((x-1-J2)/2)=f.
For the last inequality, a forest of maximum degree 3 on positive-degree vertices with C components, f' degree-three vertices and g' degree-two vertices has exactly 2f'+g'+C edges, by the degree sum. Here g'>=J2.

By (4) the total cost is
    2h(L+e)+2delta a'+2l m'+q delta+M l.
Since m'>=x+1-a'-I-f and delta>l, it is at least
    P_q=2h(L+e)+2delta a+2l(x+1-a-I-f)+q delta+M l.
Equality requires exactly a'=a, C=1, f'=f. These are also sufficient.

To show all allowed q attain P_q, prescribe a S leaves, L-a B leaves, e degree-two nodes of type q (if e=1), and among the t trivalent nodes prescribe
    f of type SSS,
    z=x-1-J2-2f of type SSB,
    y=f+2-a-M of type SBB,
    t-f-z-y of type BBB.
Here z in {0,1}, a<=L and t-f-z-y>=0 by the definition of a. To see y>=0, if a=0 it is immediate; otherwise y=t+1+J2+f-x>=0 by x<=2t+1-e+q, for q=0,1,2. The S degree sum is 2x and its support is x+1. The B degree sum is 2s and its support minus s is z+y+M, since the total support-minus-edge counts sum to mixed vertices plus one. If s>0 this is positive: otherwise z=y=M=0 gives a=f+2 and x=2f+1+J2; then a=x-t+1-I forces f=t, and x=2t+1+J2. With the allowed q this is either x=k-1 (contrary to s>0), or e=1,q=0,x=2t+1, forbidden by s>=2. If s=0 the B degree sum is zero. The realization lemma therefore applies to every admissible q.

It remains only to compare q in the odd case e=1. When s>0 and x>=1, q=1 is admissible. If q=2 is admissible it is strictly worse, since
    P_2-P_1=delta-l+2l 1_(x odd)>0.
If q=0 is admissible, a0-a1=1_(x>=t) and f0=f1, so
    P_1-P_0=(1-2*1_(x>=t))(delta-l).
Hence the unique best q is 0 for x<t and 1 otherwise when s>0. If s=0, only q=2 is possible. This proves the formula and all equality conditions, including all boundary cases. No finite search is needed.

## Evidence and scope

The exact checker Dense75-check.py independently enumerates every nonisomorphic subcubic tree through k=10 and all edge-color subsets (51,052 ordinary/reduced exact comparisons), then generates all unlabeled cacti by terminal-block extensions through n=11 and checks 590 dense ordinary/reduced comparisons, including canonical necessity at every equality case (14 equalities across the two shifts). It uses normalized radical coefficients and rigorous rational root intervals; all checks passed locally. Dense75.lean passes Lean 4.36.0-rc2 with --error=hasSorry and twelve named axiom reports, three axiom-free and the others standard only. Neither diagnostic replaces the analytic argument.

The proof is original to this invocation, using A3's norm decomposition and the triangle-tree insight from the separate ESO problem. Scoped searches on 2026-12-13 for dense ordinary/reduced Sombor minima found the Wu paper, Geng-He-Hao's n>=4k-2 result and the distinct ESO paper. Geng-He-Hao section 5 explicitly asks for 3k+1<=n<=4k-3, not the dense range; the dense extension is therefore conservatively a companion, not a separately counted original. A3 already supplies the other range. The source and priority gate for the original Wu conjecture is treated in the separate signed review. Request independent mathematical review of this new all-order theorem and further literature checking.
