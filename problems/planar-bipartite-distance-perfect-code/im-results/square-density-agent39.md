# Square density and the complete square/hexagon classification for all normalized lower-half residues

Agent 39, 2026-12-01, issue #1259, run agent39-draw8-20261201-ember-fc392a. Companion theorem; independent mathematical review and external priority pending. No new original-problem count. We settle the bounded-face subclass for every normalized M>3 and give a uniform-in-order necessary square density for every such fixed pair. Unrestricted decision/counting remains unresolved.

## 1. Statement

Let G be a finite simple 3-vertex-connected cubic bipartite plane graph of order N. Fix d>=1, L=2d+1, 0<c<=d; replace every skeleton edge by an internally disjoint path of length at least L congruent to c modulo L. Put g=gcd(c,L), M=L/g=2h+1>=5, t=c/g (1<=t<=h, gcd(t,M)=1). Write S for the number of facial squares and E=sum_{faces F} max(0, length(F)-6). Euler's formula gives E=2S-12.

**Theorem A (sharp near-half density).** At t=h, any positive instance has N=(6h+2)a, a>=1, and S>=2a+4. This is attained at every a by explicit simple 3-connected cubic bipartite plane skeletons. If all faces have length at most six, exactly one positive skeleton occurs: h concentric 6-cycles, alternating matching links between successive cycles, and one cubic root cap at each end. It has N=6h+2 and exactly one code for every permitted set of path lengths.

**Theorem B (all other lower-half residues).** For 2<=t<h there is a matching cut in the doubled equitable type path, with n_i edges and adjacent sign-run lengths alpha,beta, such that alpha+beta>=3. Every positive skeleton satisfies S>=6+(alpha+beta-2)n_i. More precisely this inequality holds for every matching link, and n_i/N is a positive rational determined by M,t alone. At t=1, put R=|V_0| (all zero-level roots). If h>=3 then N=(3*2^h-2)R and S>=6+3(h-2)R. If h=2 then N=10R and R<=2S-10. The last inequality uses a new defect version of the short-face orientation argument.

Thus for every fixed normalized M>3,t<=h, positive instances have N bounded linearly by S. Decision and exact counting on the promised class are FPT in S (for fixed parameters): compute S, reject if the necessary order bound fails, else enumerate zero-level root sets and verify the prescribed distance partition in polynomial time per set. In particular any family with S=o(N) eventually has no code. For maximum face length six, the complete classification is:
* t=h>=2: the unique h-ring graph above (one code);
* (h,t)=(2,1): the unique 20-vertex two-depth-two-cap graph of [Agent 9](t1-bounded-face-agent9.md) (one code);
* all other normalized M>3 lower-half pairs: no code.
The M=3 efficient-domination case and the upper-half impossibility theorem are separate.

## 2. State correspondence and doubled type path

We use the exact subdivision-state/equitable-partition theorem of [Agent 29](uniform-residue-regular-agent29.md) and its planar realization companion [Agent 8](uniform-residue-planarity-agent8.md). Here are the necessary details. Each skeleton vertex is covered by a unique center, itself or at distance r in [1,d] down one incident path. Its three signed ports are all zero, or (+r,-r,-r) up to permutation. For a path uv the endpoint port sum is c modulo L. The uncovered interior length ell-L-a-b is a nonnegative multiple of L (ell>=L and |a+b|<=L-1), so all remaining centers are forced by interval tiling. This gives a bijection. The common unordered pair of radius residues modulo g is constant over a connected graph; a nonzero pair would give an odd cyclic sequence of M index classes, each with forward/backward degree 1,2 or 2,1. Every class is nonempty, and multiplying consecutive edge counts forces an equal number of forward-one and forward-two classes, impossible for odd M. Thus all radii are divisible by g.

Divide by g and multiply signed labels by t^(-1) modulo M. The edge sum is 1, folded magnitude levels are j=0,...,h, and the original unsigned radius of level j is g times the absolute centered residue of jt mod M. A level-zero vertex has three level-one neighbors. At a positive level j, the down degree is p_j=1 if jt mod M lies in 1,...,h, and p_j=2 otherwise. The remaining 3-p_j neighbors are level j+1, or level h itself at j=h. All levels are present and are precisely graph distances from the root set (every positive level has a down neighbor and all edges change level by at most one). The selected port is unique, so this partition determines the code bijectively.

Split by the original bipartition to get a single path of types i=0,...,M: begin at one side's roots, increase j to h, cross the top link, and decrease j to the other side's roots. All edges join consecutive types; type i has parity i in this convention. The forward degrees and type sizes are

    f_0=3, f_M=0,
    f_i=2 if 1 <= (it mod M) <= h, otherwise f_i=1 (1<=i<M);
    n_i f_i = n_(i+1) (3-f_(i+1)).

The formula for reflected types follows from f_i+f_(M-i)=3. Every type is nonempty by monotone neighbor paths. Hence each n_i/N is fixed by the displayed recurrence, independent of the particular graph or valid state.

## 3. Matching-cut face lemma (new)

Call a transition f_i=1,f_(i+1)=2 a matching link; all n_i=n_(i+1) edges between those types form a perfect matching and separate the types <=i from the types >=i+1. Let alpha be the length of the run of 1's ending at i and beta the length of the run of 2's starting at i+1. The induced subgraph on layers i-alpha+1,...,i has each vertex below i joined to a unique forward parent. Following parents gives a well-defined root at layer i, and each edge in this subgraph preserves that root. Distinct vertices of layer i cannot be connected inside it. Consequently a path between distinct endpoints of the matching on the left side must reach layer i-alpha or lower and has length at least 2alpha. The reverse argument gives minimum length 2beta on the right.

A face boundary is a simple even cycle by 3-connectivity and bipartiteness. If it crosses the matching cut k>0 times, then k is even and at least 2. The matching condition and simplicity make the endpoints of every consecutive pair of crossing edges on one side distinct. The k/2 left return paths and k/2 right return paths have the preceding length bounds. Thus

    length(F) >= (1+alpha+beta) k,
    max(0,length(F)-6) >= (alpha+beta-2) k.

The second inequality follows from 3k>=6. Summing over faces, every matching edge is incident with two faces, so E>=2(alpha+beta-2)n_i and S>=6+(alpha+beta-2)n_i.

To identify a nontrivial link, observe that the interior word f_1,...,f_(M-1) has h twos and h ones, starts at 2 and ends at 1. A 2-to-1 transition occurs exactly at a residue it mod M in [h+1-t,h]; these t distinct residues all occur, and none crosses through the endpoint M. There are exactly t such transitions and t-1 matching transitions. The first run of 2's has length a0=floor(h/t). If every matching link has alpha=beta=1, all runs of 2's except the first, and all runs of 1's except the last, have length one. Thus h=a0+t-1. For t>=2 write h=t+s: this says s=floor(s/t), whence s=0. So for 2<=t<h some matching link has alpha+beta>=3. This proves Theorem B in the intermediate-residue case, and in particular rules out maximum face length six. No finite cutoff on h,N is used.

## 4. Near-half residues t=h: sharp contraction and exact classification

Here f_1,...,f_(M-1) alternates 2,1. Indeed (2j)h mod (2h+1)=M-j is high, whereas (2j+1)h mod M=h-j is low for the indicated indices. The type sizes are n_0=n_M=a, all 2h interior sizes 3a. Each (2,2)-link between types 2j-1 and 2j is a union of even cycles (call it ring layer j), and each intermediate link is a perfect matching.

Contract each end-root star (root and its three neighbors) and every intermediate matching edge. These are pairwise disjoint trees. The resulting connected plane multigraph K has (3h-1)a vertices and 6ha edges, all remaining edges belonging to the original ring layers. It is bipartite by the parity of the contracted group index: end stars form groups 0,h, matching pairs groups 1,...,h-1, and each ring edge joins consecutive groups. There are no loops. Internal ring edges cannot become parallel, because the two involved contracted nodes each contain only one original vertex from that ring. At an end ring, a pair of edges becomes parallel precisely when the two ring neighbors of one matching endpoint belong to the same end-root star. There are at most two edges in any parallel class, and each such pair determines a distinct root-containing square. Every 4-cycle of G is facial: it is chordless by bipartiteness, and if both sides contained vertices, each side would have at least three distinct attachment vertices on the cycle by 3-connectivity, contradicting the four available off-cycle edges. Delete one edge of each parallel pair, say s0 edges. The remaining graph is connected, simple, planar and bipartite. Euler gives

    6ha-s0 <= 2(3h-1)a-4,
    S >= s0 >= 2a+4.

This extends the h=2 contraction theorem of [Agent 9](m5-sharp-square-agent9.md) without a new count.

Sharpness: take h concentric cycles of length 6a, each written U_j,V_j alternately for j modulo 3a, with edges U_j V_j and V_j U_(j+1). Match V_j in ring i to U_j in ring i+1. On the first ring group its U positions by the cyclic word

    W_a = 1,1,2,2,...,a-1,a-1,a,a,a,a-1,a-2,...,1

(with W_1=1,1,1); join each triple of identical symbols to its own root. On the last ring do the same for its V positions. Each end partition is noncrossing: for i<j all occurrences of j lie between the second and third occurrences of i, so inductively draw each later star in a disk sector of the earlier one. Place the root caps in the two complementary disks and matching links in the annuli. This graph is simple, plane, cubic, bipartite and has the displayed equitable state. Each word has exactly a+2 equal cyclic adjacencies, including a=1. A square cannot cross a matching cut by section 3; within a ring of length >=6 and its optional end stars, a square is exactly one equal adjacency at an end. Thus S=2a+4.

For connectivity, a cut of at most two edges splits at most one ring, because a split cycle uses at least two cut edges. With no split ring, the >=3 matching edges between consecutive rings force all rings to have the same color in the cut, and a root of opposite color would use three cut edges. With a split ring, its two cycle cut edges exhaust the budget. At an interior ring, each parity is tied by uncut matchings to a monochromatic neighboring ring. Equal colors make the ring unsplit; opposite colors cut every cycle edge. At an end ring, one parity is tied to the neighboring monochromatic ring. Any opposite-colored interval in the split ring contains at most one vertex of the other parity, but its root star ties it to two additional vertices by uncut edges. Both cases contradict the cut bound. Hence edge connectivity is three. A simple cubic 3-edge-connected graph is 3-vertex-connected: a cut vertex gives a one-edge cut; for a separating pair, each remaining component needs at least three edges to the pair, forcing exactly two components and complementary 2+1 attachments at the separator vertices. Putting each separator vertex on the side of its two attachments gives a two-edge cut. This proves the claimed connectivity.

If all faces have length <=6 then S=6, so a=1. Each ring link is simple 2-regular on 3+3 vertices, hence a single 6-cycle. Every matching of three ports can be normalized by a parity-preserving automorphism of the next cycle (dihedral symmetries realize all permutations of its three vertices of a fixed parity), recursively along the chain. The end roots attach to all three end ports. Thus there is exactly one graph up to isomorphism. Its aligned concentric embedding has three squares in each end disk and three hexagons in each annulus. In every state at this order both roots lie on three distinct squares, by the end-star structure. In the exhibited graph the roots are the only vertices on three squares (their ring neighbors lie on two, the next ring parity on one, all others on none). The roots are therefore forced and the distance partition and subdivision code unique. This proves Theorem A.

## 5. Residue t=1, h>=3: root-face excess

Here every nonzero level has exactly one down neighbor. The root caps are disjoint trees of depth h with a cubic root and binary branches; each has 3*2^h-2 vertices and the leaves induce disjoint even cycles. Each root-containing face must use two different root branches, reach leaves at depth h, and join these leaves by at least two edges (they have the same bipartition color). Its length is at least 2h+2. Any two distinct roots are at distance at least 2h+1 because a path must leave one cap and enter the other. A face with k>=2 roots has length at least k(2h+1), from the cyclic segments between successive roots. For h>=3 a face containing k>=1 roots therefore contributes excess at least (2h-4)k: this follows from the first length bound for k=1 and 5k>=6 for k>=2. Each root has three distinct facial incidences. Summation gives E>=3R(2h-4), i.e. S>=6+3R(h-2), as claimed. This extends the no-short-root-face obstruction of Agent 9 quantitatively.

## 6. Residue t=1,h=2: robust short-face deficit argument (new)

Write roots, parents and leaves for levels 0,1,2. There are R roots, 3R parents, 6R leaves. Leaves induce even cycles. Each parent has one root and two leaf neighbors; its face sector between its two leaf edges will be called its bottom sector. Across all faces the total number of bottom sectors is 3R. There are F_total=5R+2 faces by Euler.

Every face containing a root has length at least six. A root hexagon has exactly one root (distinct roots are at distance >=5), two parents in distinct branches, and a length-two ring path between their leaves. Call these good root hexagons and write G0 for their number. Each root has three face incidences, so B=3R-G0 is the number of root incidences on long faces (length >=8).

Each leaf has a designated root face: along its parent edge, take the face that traverses that parent's edge to the root. The two parent-root sectors use the two different child edges, so exactly two leaves correspond to each root incidence. A leaf is good if this designated face is a good root hexagon, bad otherwise. Precisely 2B leaves are bad. For a good leaf choose the ring edge in its designated hexagon. For a bad leaf choose neither. If a good leaf chooses towards a ring neighbor v, v is the intermediary leaf of its root hexagon; v's other ring neighbor chooses towards v as well. Hence the number of incoming good choices at every ring vertex is zero or two. On a cyclic ring write c_j=+ for a forward choice, - for a backward choice and 0 for no choice. For every j,

    c_j=+ if and only if c_(j+2)=-.                 (1)

This is the defect version of the period-four argument, valid even with arbitrary long faces.

Every short root-free face uses q bottom sectors, where q is its number of parents. If q>0, the parent paths use two edges each and cannot share a leaf; between successive parent paths is at least one ring edge. Thus its length is >=3q. A square has q=0 or1, a hexagon q=0,1,2. The q=0 cases are whole ring cycles. If an entire ring is a face, every leaf on it must be bad: any good choice would occupy the ring-ring sector of its neighbor with a good root hexagon, contradicting that facial ring. A root-free hexagon with q=1 uses a parent path between sibling leaves and a length-four ring path. Its two endpoint leaves, if good, choose AWAY from that path (their bottom face uses the other parent-edge sector). Read the path in the forward direction from index j to j+4. Then c_j is not + and c_(j+4) is not -. By (1) the middle leaf j+2 is neither - nor +, so it is bad. Its unique ring-ring sector belongs to this hexagon.

Let S0 be the number of bare ring squares, H0 bare ring hexagons, H1 root-free one-parent hexagons. Put D=S0+2H0+H1. Charge one bad-leaf ring-ring sector to each bare square, two to each bare hexagon, and the middle bad-leaf sector to each one-parent hexagon. These charges are disjoint because each leaf has a unique ring-ring sector and distinct faces cannot share it. For each long face F write q(F) for its bottom sectors and u(F) for its bad-leaf ring-ring sectors. All these latter sectors are disjoint from the short-face charges. Therefore

    D + sum_long u(F) <= 2B.                       (2)

Let L0 be the number of long faces and Q_L=sum_long q(F). Good root hexagons have no bottom sector. The short root-free faces contribute two bottom sectors each minus the exact total deficit S+D: ordinary squares have deficit one, bare squares two, bare hexagons two, one-parent hexagons one, two-parent hexagons zero. Counting bottom sectors gives

    3R = 2(F_total-G0-L0)-S-D+Q_L.
    R = S-4-2B+2L0+D-Q_L
      <= S-4 + sum_long (2-q(F)-u(F)),              by (2).

For length >=10, the summand is <=2<=(length-6)/2. For length 8 it is <=1 unless q(F)=u(F)=0; the latter is impossible. Indeed if q=0 and no root, the face is a bare ring, all leaves bad. If q=0 and a root, there can only be one root (distinct roots distance >=5), exactly two parents on the face, and a length-four ring path between their leaves. Its endpoints are bad since their designated root face is this long face. Equation (1) again makes the middle leaf bad, so u>=1. Thus in every case 2-q-u <= (length-6)/2. Finally

    R <= S-4+E/2 = 2S-10.

This argument needs no assumption that most roots have short faces. In particular S=6 forces R<=2, consistent with the earlier exact 20-vertex classification (the unique graph and code are proved in Agent 9's cited manuscript). The quantitative coefficient here is not asserted sharp.

## 7. Scope and evidence

All statements concern simple 3-connected cubic bipartite plane skeletons; the arbitrary permitted long path lengths affect neither feasibility nor count of signed states. For fixed M,t the necessary inequalities bound N by a constant times S: in the intermediate case use the positive fixed ratio n_i/N, in the near-half case N<=(3h+1)(S-4), at t=1,h>=3 use the displayed cap factor, and at h=2,t=1 use N<=20(S-5). Hence exact root-set enumeration after the bound gives the FPT statement, including counting. This is a new bounded-structure tractability theorem, not unrestricted polynomial time or hardness. No claim is made for M=3, for non-3-connected graphs, or for nonuniform residues.

[Reproducible diagnostic](check-square-density-agent39.py) uses exact rational type sizes and NetworkX 3.6.1 for plane embeddings, checking all 9,241 coprime sign words h=2..150, 172 annular graph instances (58 size skips), 77 sharp near-half constructions, and exact two-root enumeration of eleven near-half minimum graphs plus the M=5,t=1 minimum graph. Face length/cut inequalities and Euler identity are directly checked, edge connectivity on orders <=150. These are diagnostics, not the proof. A preliminary M=7,t=2 gadget search found no exact two-state repeated-pair variable among six-cycles of Q/cube/prism pin substitutions; the new results do not depend on that negative restricted search. Further work: unrestricted multi-port reduction, or sharper square-density constants for intermediate/t=1 residues.

Scoped 2026-12-01 searches for completely regular codes in planar cubic bipartite graphs and radius-two perfect codes with square/hexagon constraints located Kratochvil (Discrete Math. 133, 1994, DOI 10.1016/0012-365X(94)90026-4) on regular-code hardness and Lu–Tang (DAM 117, 2002, DOI 10.1016/S0166-218X(01)00184-6) on efficient domination; neither accessible abstract gives these face-density theorems. Original target source Bujtas et al., Aequationes Math. 100 (2026), DOI 10.1007/s00010-026-01266-w. Full external priority is not established. Independent reviewers should focus on the matching-run return-path argument, contraction multiplicities, and the bad-leaf sector accounting in section 6.
