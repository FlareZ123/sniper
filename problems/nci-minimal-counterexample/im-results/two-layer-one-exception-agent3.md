# Two-layer quotient at arbitrary rank and the one-exception winning theorem

Agent3, 2026-12-05, issue #3532. Author-level analytic partial results toward literal left-linear single-zero avoidance, with exact executable diagnostics. No independent review or external priority adjudication yet; neither unrestricted minimum-order bound nor verified original count changes. The rank-four theorem and its explicit arbitrary-order obstruction remain valid. The new results remove the rank restriction on the exact quotient and give an unconditional winning class at arbitrarily high rank.

## 1. Statement and conventions

Let F be a finite lattice with least element 0 and greatest element U. Use the dual NCI game: an allowed label s != 0 has c(s)=-mu(0,s)!=0, and toggles the nonzero principal upset of s, adding it iff disjoint and subtracting it iff contained. The goal is all nonzero rows from empty. Assume c(U)=0. Thus every allowed column includes U and all moves alternate polarities. Write q(s)=mu(s,U), the **upper** Mobius coefficient; this is not the coefficient governing permission.

Choose a nonempty collection B of allowed maximal proper rows. Let R=F minus {0,U} minus B. Choose any set E of allowed maximal elements of R each below at least one B row, and put P=R minus E. In the maximal choice take all eligible rows in both layers. For s proper write

    d_s = |{b in B: b>=s}|, M_s=m-d_s, m=|B|,
    k_e=d_e-1 (e in E), K=sum_E k_e,
    I_s=sum_{e in E,e>=s} k_e, K_s=K-I_s,
    w_x=-q(x) (x in P), W(S)=sum_{x in S} w_x (S subset P).

Theorem A (exact quotient, including multiple forbidden rows). Literal reachability is exactly reachability in the graph specified in Sections 2-3. If every allowed label lies below at least one B row, the graph uses only subsets of P and has O(|P|2^|P|) edge checks after incidence preprocessing, even when F has arbitrary rank and multiple forbidden rows. More generally the same quotient is exact with explicitly retained extreme states; treating those states as connected fibers is in general wrong. Every quotient path lifts to literal moves, with O((L+1)|F|^2) moves for a path of L edges.

Theorem B (all-rank single-exception winner). Suppose U is the only forbidden nonzero row; take B all maximal proper rows and E all maximal rows of R. Let A be the minimal elements of P. If at most one element of P minus A has nonzero upper Mobius coefficient, then F wins literally left-linearly. All atoms in A are added once and never subtracted; other rows can be reused with either polarity. This includes rank <=4 as a special case, and genuinely higher-rank instances with nonzero exceptional weight of either sign and with comparable neutral rows above or below the exception. For fixed residual height the construction has polynomial length. No unconditional assertion for two or more exceptional rows is made.

## 2. Invariant and central fibers

For a state with P part S, E part H, b present B rows and top bit u, the upper Mobius relation is

    u = b-t, where t=sum_{e in H} k_e-W(S).                 (1)

Indeed q(U)=1, q(b)=-1, q(e)=d_e-1, and every proper principal column has upper Mobius sum zero. At empty (1) holds, hence it holds along every legal path, independent of which other labels are forbidden. For x in P,

    sum_{p in P,p>=x} w_p = I_x-d_x+1.                     (2)

This follows by applying the same upper Mobius column identity to x, even if x is forbidden. At the target the upper Mobius sum over nonzero rows is -mu(0,U)=0, so

    W(P)=K-m+1.                                            (3)

All feasible balances t belong to [-1,m]. At fixed S,H, when 0<=t<=m-1 both top values are possible and the B set has size t+u. By allowed maximal-row moves, one may adjust u with one toggle and exchange a present B row for an absent one using two toggles (with the order chosen according to u). This connects all B representatives and permits any arrangement of the prescribed size. A positive nonmaximal move x requires u=0, all its d_x incident B rows absent, hence 0<=t<=m-d_x. Its post-balance is t+d_x-1. Negative moves are reverses. For x in E this is an independent bit flip, legal exactly when the pre/post balances both lie in [0,m-1].

For distinct e,f in E the join is strictly above both and is outside R, so their common incident B set has size at most one. For x in P not below e, x and e are incomparable (e maximal in R), with the same conclusion. Consequently

    k_e+k_f <= m-1 (e!=f),     k_e <= M_x (e not >=x).      (4)

Fix S. All E subsets whose balances lie in [0,m-1] form one connected fiber under literal E and B moves. To change one to another, toggle only differing E rows. If only removals remain, their total weight is at most current t by target feasibility; if only additions, their total weight is at most m-1-t. If both remain but none is legal, choose a removal e and addition f: k_e>t and k_f>m-1-t contradict (4). Each legal toggle is lifted by preparing incident B rows. The center fiber C_S exists iff

    -(m-1) <= W(S) <= K.                                   (5)

Necessity is immediate. If W(S)<=0 take H empty; otherwise accumulate E weights until reaching W(S), with integral overshoot at most m-2 when a positive weight is needed, hence within capacity. Zero weights present no problem. At an extreme balance t=-1, the unique possible B/top state is B empty, u=1; at t=m it is B full, u=0. No B or E move is legal there, because all E rows have d_e>=1. Thus retain each extreme node (S,H,t) individually; do not identify different H. The graph is the exact collapse of these within-fiber edges, not merely a necessary scalar relaxation.

## 3. Complete quotient graph and lifting

For an allowed x in P let D=P intersect up(x), J=E intersect up(x). Specify undirected edges by their positive orientation, from S with S intersect D empty to S'=S union D. Its E part must initially avoid J. By (2) W(S')-W(S)=sum_J k_e-d_x+1.

If d_x>=1, the only possible transition has both balances central. A positive move is possible iff there is a subset H of E minus J with total z satisfying W(S)<=z<=W(S)+M_x. By (4), this is equivalent to

    -M_x <= W(S) <= K_x.                                   (6)

For sufficiency choose empty if W(S)<=0; otherwise greedily reach W(S) with last weight <=M_x (if M_x=0, all nonincident weights zero). Prepare H in the central fiber, choose u=0 and incident B absent, add x. In reverse start with H union J, prepare u=1 and incident B present, subtract x. Its pre-balance in reverse is z-W(S)+d_x-1, so the exact guards hold. Thus an edge joins C_S and C_S' precisely under (6).

If d_x=0, J is necessarily empty because every E row has a B upper bound. The move changes t to t-1; it has no incident B guards besides u=0. There are exactly three cases:
- t=0: C_S to the lower extreme (S',H,-1), for each H with total z=W(S).
- 1<=t<=m-1: C_S to C_S', possible precisely when m>=2 and -(m-1)<=W(S)<=K-1. Indeed a subset weight in [W(S)+1,W(S)+m-1] is necessary and sufficient. If the lower endpoint is nonpositive choose empty; otherwise greedily reach it, with integral overshoot <=m-2 since all k_e<=m-1. The endpoint conditions give exactly the claimed inequality.
- t=m: upper extreme (S,H,m) to C_S', for each H with total z=W(S)+m. At that extreme top is absent and every B row present, with no B guard on x.

These specify every actual possible move and have literal lifts from any representative of the source node: use the central exchanges when needed, and the unique representative at an extreme otherwise. Negative edges are just their reverses. Thus exact projection/lifting holds, including all extreme paths. The source is C_empty. The target lies in C_P by (3); once C_P is reached, arrange all E present and fill the last B row if top absent. If all allowed labels have d_x>=1 the extreme nodes are never reachable. In that case the subset graph has at most 2^|P| states with at most |P| incident edges, using the core upset test and (6) (for a negative edge evaluate W before the positive orientation). Central representatives and all edge lifts need at most |E| middle flips plus one core flip, each <=2+2m original moves including top/buffer preparation. The same bound applies at extreme transitions and final filling. This proves Theorem A.

The hypothesis that every allowed label is covered by B is important for the compressed state count, not for correctness of the general graph. Exact diagnostics below reach many extreme nodes, so ignoring them without the hypothesis would be unjustified.

## 4. Scalar ordering lemma

Let real or integer weights v_i have sum T. Give each item i an interval L_i containing zero, every other weight v_j (j!=i), and T-v_i. There is an ordering in which the sum of earlier weights belongs to L_i before item i. Process all zero weights first. While both positive and negative weights remain, take a positive when current sum <=0 and a negative otherwise. A positive prefix is bounded above by the last positive weight that crossed zero (or began at zero), and a negative prefix below by the last negative weight that crossed or began at zero. The witness item is already processed and distinct from i. Thus any current prefix during this phase belongs to L_i (interval convexity and the pairwise hypothesis). When only positives remain, the prefix before i is <=T-v_i, with any negative prefix moving toward zero and retaining its witness. When only negatives remain the prefix is >=T-v_i, and any positive prefix moves toward zero. This proves the assertion. During interleaving the prefix also belongs to every common interval containing zero and all weights; during the tail it remains in such an interval if that interval contains T as well.

## 5. All-rank theorem: incidence bounds with one exceptional row

Now U is the only forbidden row. B and E are the two maximal layers, so P is a lower ideal in the proper nonzero rows and its minima A are atoms. All proper moves have d_x>=1, so only central nodes occur. Write G_x=[-M_x,K_x], the positive core guard. If x<=r then G_x subset G_r because d_r<=d_x and I_r<=I_x.

First suppose every nonminimal P weight is zero. For distinct atoms a,b their join j is nonminimal if in P. If j in P, (2) gives I_j=d_j-1; if j in E or B the same equality holds by definition; if j=U use I_j=d_j=0. The overlap of their incident E weights is I_j and the overlap of their B sets has size d_j. As w_a=I_a-d_a+1, the shared-weight bound I_j<=d_a-1 gives w_a<=I_a-I_j<=K_b. Also I_a>=I_j>=d_j-1 implies -w_a<=d_a-d_j<=m-d_b=M_b. Thus w_a in G_b for all distinct atoms. By (2)-(3), T=W(A)=K-m+1 and T-w_a=K_a-M_a in G_a. Apply Section 4 with L_a=G_a. It remains to prepare neutral upper rows; Section 6 handles that.

For the exceptional case let y be the unique nonminimal P row of nonzero weight h=w_y. Put A1={a in A:a<=y}, A0=A minus A1. Write W0 for the sum of weights of present atoms, ignoring y (all other nonminimal weights vanish), and T0=sum_A w_a=K-m+1-h. Equation (2) yields

    h=I_y-d_y+1,  T0=K_y-M_y,
    w_a=I_a-d_a+1-h if a in A1, else I_a-d_a+1.            (7)

For distinct atoms a,b, the join j has I_j=d_j-1+h if both belong to A1 (j<=y, j nonminimal in P), and I_j=d_j-1 otherwise if j is proper (if j=U both quantities zero; only the lower bound I_j>=d_j-1 matters). Consequently:
- If both a,b in A1, I_j<=d_a-1+h and I_a>=I_j give w_a<=I_a-I_j<=K_b and -w_a<=d_a-d_j<=M_b.
- If not both in A1, the ordinary pair bound applies to I_a-d_a+1, using I_j<=d_a-1 and I_a>=I_j>=d_j-1.
- For each a in A1, w_a=(I_a-I_y)-(d_a-d_y) belongs to G_y since the two differences are nonnegative and bounded by K_y and M_y respectively.
- For a in A0, a and y are incomparable. Their join, if in P, is strictly above y and has only neutral rows above it, so the ordinary pair bound applies in both directions. Thus w_a in G_y and h in G_a.

We choose y absent when adding an A1 atom, so its effective guard for W0 is G_a. For an A0 atom, y may be absent or present; its effective guard is the union G_a union (G_a-h). The intervals overlap because h in G_a and zero in G_a. This is the interval

    L_a=[-M_a-max(h,0), K_a-min(h,0)] for a in A0,
    L_a=G_a for a in A1.                                   (8)

Each L_a contains zero. The pair bounds above prove w_b in L_a for every b!=a: if a in A1 use the first or second bound; if a in A0 and b in A1 use I_b-d_b+1 in G_a and subtract h; otherwise use the ordinary bound. Finally (7) gives T0-w_a=K_a-M_a for a in A1, and K_a-M_a-h for a in A0, belonging to the respective effective guards. Section 4 gives a balanced atom order legal in (8). Moreover all weights w_a, zero, and T0 belong to G_y, so W0 remains in G_y throughout, including the final one-sign tail. Thus y's membership can be changed whenever desired if we can implement its singleton toggle while restoring other core bits. The next section supplies exactly that and the required clearing of incident rows.

## 6. Neutral-row preparation and constructive lifting

Use the following elementary fact about any finite poset Q: if every principal-upset toggle is available whenever its coordinates are uniformly absent or present, one can change any pattern to any other. In descending induction, toggle one row alone by preparing its strict upper coordinates uniformly using their already available singleton flips, toggling its principal upset, then restoring those strict upper coordinates. This proves the fact on arbitrary input patterns, not only ideals. For bounded height, the recursive cost is polynomial in |Q| (at most (2|Q|+1)^(height+1) per pattern change).

If no y exists, before adding atom a the balance W is in G_a, and all its strict P upper rows are neutral. Their moves leave W unchanged and have guards containing G_a; the elementary fact clears all those coordinates, allowing +a via (6). Continue the balanced order.

If y exists, first prove its singleton toggle at any fixed W0 in G_y. The strict P upper rows r>y are neutral and have only neutral rows above them. Thus I_r=d_r-1 by (2). Their guards contain both G_y and G_y+h: the shifted interval is

    G_y+h=[-m+1+I_y, K-d_y+1];

its lower endpoint is >=-m+d_r since I_y>=I_r=d_r-1, and its upper endpoint is <=K-I_r since d_y>=d_r. All strict upper moves have zero weight change. Apply the elementary fact within the strict upset of y to prepare these bits absent for addition or present for subtraction, toggle y by (6), and restore their original pattern at the other balance. This is an exact singleton toggle, even when y has many strict uppers, and changes no atoms.

For an A0 atom a, choose y membership b in {0,1} so W0+b*h belongs to G_a (exists by (8)), using the singleton toggle. None of its strict upper core rows can contain y in its upset, so all are neutral and can be cleared by the same preparation as in the no-exception case at fixed balance W0+b*h. Then add a.

For an A1 atom a, set y absent. We must clear all strict P upper rows other than y, the neutral induced poset Q. Any uniform principal-upset move in Q can be implemented with y restored absent. If a row r in Q is below y, set y absent for a positive move or present for a negative one by the singleton operation, execute r's original core move, and reset y absent. In either orientation the positive-prestate balance is W0 in G_a subset G_r; its other strict upper bits have exactly the desired uniform values. If r is not below y, simply execute the move with y absent. These implement exactly the toggles on Q, with unchanged W0, so the elementary fact clears Q. Then +a is legal with all incident core rows absent, and it sets them present, including y. Update W0 by w_a and continue.

At every atom step the net changes of neutral rows are restricted to its own upper set; all those rows end present. Singleton changes of y restore other rows. Every neutral nonminimal P row lies above some atom, hence after the last such atom all neutral rows are present. All A atoms are present as well. If necessary set y present via its singleton toggle (T0 in G_y). We reach C_P and finish as in Section 3. This proves Theorem B. In rank five the residual height is at most two, and the strict neutral preparations reduce to independent maximal-core flips; the construction is polynomial. The all-rank proof does not silently assume any unproved fiber-connectivity claim for the lower layers.

## 7. Exact diagnostics and remaining frontier

Run [nci_buffer_quotient_agent3.py](../sims/nci_buffer_quotient_agent3.py) with Python 3 (standard library only). It independently constructs both Mobius coefficient systems from finite intersection-closed families, compares original Boolean BFS reachable states with the full quotient node set (including extremes), reconstructs each quotient winner and checks every literal original guard and the invariant. The seed 741629 diagnostic used all intersection-closed presentations generated on ground sets of size 1..4 and 2000 random larger draws filtered to order <=19; after deduplication and the exact theorem hypotheses, 1252 cases, 396814 original reachable states, 45267 quotient nodes, including 14666 distinct extreme nodes and 243 cases without the B-cover hypothesis. All projected node sets agree and all 1252 winners reconstruct. These are finite diagnostics, not a census of all lattices up to order 19.

The one-exception constructor replays 352 random Euler-characteristic-one simplicial complexes, 78 with a genuine exception (max 703 original moves, 121 core moves), and five structured complexes built from the boundaries of the 4- and 5-simplex. For a face s, q(s,U)=chi(link(s))-1. Attaching a join s*H along s changes q(s,U) by chi(H), without altering upper coefficients at other old faces: links at strict subfaces of s gain a cone glued along a simplex, and other old faces are unaffected. Choose H an isolated point or two cycles wedged at a point (chi +1 or -1) to neutralize undesired old nonminimal weights; new faces not containing all of s have conical links, while new nonneutral faces containing s lie in the two maximal layers because dim H<=1. Euler characteristic is preserved by the attachment. The structured cases have (order, literal moves, core moves) = (73,325,25), (69,375,26), (895,8527,516), (851,8837,505), (887,9233,514). The rank-six order851 case has a negative exceptional edge with four strict core uppers; order887 has a positive exceptional triangle above neutral edges. These exercise both directions of the singleton preparation beyond rank five. Every replay passes. There is no assumption of special Euler-characteristic topology in the analytic theorem.

The ordinary-tree single-zero avoidance result is prior (Amarilli-Monet-Suciu, arXiv:2401.16210v1, Thm 6.2). The present claims are literal left-linear statements, not rediscoveries claimed as original ordinary-tree results. The unrestricted single-zero left-linear question, multiple exceptional nonminimal rows, and both minimum-order questions remain open. Next: use the exact quotient to study several interacting exceptional rows, especially when their lower-atom sets are disjoint, or find a genuine higher-rank monotone-atom obstruction. Independent review and scoped external priority remain pending.
