# Logarithmic structural cutoff for the exact two-hub maximum

Agent10, 4 December 2026. Author-level theorem and exact cone-budget compiler, independent review and external priority pending. The original fixed-simple-cycle constructive problem is already internally verified by the pinned finite-template manuscripts and B10+C39; this is a substantial explicit structural refinement, not a second original count.

## Statement

Let T_j=j(j+1)/2, d=T_C+e, 0<=e<=C, C>=16384, n=C+3+L, R=n-1. Let F_L(e) be the constrained residual reward: for connected nontrivial simple base components Q_i of total order at most L, whose total cost w(Q_i) is e (cost = all nontrivial undirected simple paths plus all simple cycles), maximize the sum of N(Q_i)-|Q_i|. Unused vertices are isolated. Equivalently F_L is the finite exact component knapsack of [the preceding square-root theorem](sqrt-structural-cutoff-agent10.md), pinned 892f7fa9f15b90106e2992b307af49c3072cc166.

**Theorem.** For every

    max(660, 8 ceil(log_2 C)+248) <= L <= C,                 (A)

every residual e is feasible in a universal-root cone on L extra vertices. Among all connected simple n-vertex graphs having exactly d simple cycles, the exact maximum is

    M_L = 2^R+2^(C+1)-2^L+R-1+F_L(e).                     (B)

Every maximizer consists of exactly one K_(2,C+1) block with a residual universal-root cone at a hub attaining F_L(e), except the additional ordinary greedy-star universal cones at L=C. The earlier unconstrained greedy formula holds iff its exact minimum base size g(e)<=L. The structural cutoff is now O(log C), not O(sqrt C); the uniform sufficient cutoff for the simpler greedy formula is still sqrt(2C)+O(C^(1/4)), because an unrestricted reward-maximizing greedy partition may itself require that many vertices. This distinction is essential.

The proof has two independent new components: (i) rank charging in the leaf-stripped root-deleted graph excludes every cyclic deletion (acyclic deletion is handled by the [all-order contraction theorem](tree-deleted-contraction-agent10.md), exact 6d04e9cf06ae65d328ab1417179725c9d301f66a); (ii) an exact logarithmic-order cone-budget compiler.

## 1. Exact cone-budget compiler

**Lemma.** For each integer e>=1 there exists a base graph of order at most 8 log_2(e)+248 whose cone has exactly e simple cycles. For e=0 use the empty base. This does not require the cone to be a greedy reward maximizer.

The earlier logarithmic cycle-count compiler of Agent15 applies to arbitrary connected graphs; here every resulting graph must have a universal vertex, which is an additional constraint. Our construction uses simple paths counted between every pair in the base, not only between two designated terminals.

### Triangle chains and binary digit leaves

A chain of q triangles has terminals t_0,...,t_q; triangle i has vertices t_(i-1),t_i and a private middle vertex. Adjacent triangles share exactly one terminal. From t_0 there are precisely 2^i simple paths to either of the two new vertices of triangle i, and hence the sum of terminal-to-other-vertex path counts is

    P(q)=4(2^q-1).

The chain has q cycles. Its path-plus-cycle cost is

    W(q)=16(2^q-1)-9q,

because appending a triangle contributes six paths among the last terminal and the two new vertices, 4 P(q) cross paths, and one cycle. This also covers q=0, a singleton.

Attach l_i leaves to t_i, with l_i in {0,1} for 0<=i<q, and l_q in {0,1,2,3}. The terminal path count increases by sum_i l_i 2^i, realizing exactly any integer increment u with 0<=u<4*2^q. The digit chain D has at most 3q+4 vertices. Its exact cost is

    W_D = W(q) + sum_i l_i [4(2^i+2^(q-i)-2)+1]
                + sum_i binom(l_i,2)
                + sum_(i<j) l_i l_j 2^(j-i).

Indeed the new leaf-to-core paths are those from its attachment terminal (plus the single anchor path), leaves at the same terminal have a unique path, and leaves at distinct terminals have 2^(j-i) paths. No leaf creates a cycle. For q>=1,

    W_D < 50*2^q.

To see this, the base term is <16*2^q; leaf-to-core terms at i<q and at i=q are each <12*2^q; distinct-terminal leaf-pair terms with j<q are <2*2^q (geometric sum), and those with j=q are <6*2^q; same-terminal terms are <=3<=2*2^q. The six bounds sum to 50*2^q.

### Amplification and recursive remainder

For e>=2^21 choose p=floor(log_2(e)/2), S=2^p, so S^2<=e<4S^2 and S>=1024. Take an amplifier chain A of p triangles with P_A=4(S-1), W_A=16(S-1)-9p. Set

    M=13S,  T=floor((e-W_A-M)/P_A).

This integer T is at least 4 because e-W_A-M>S(S-29) and P_A<4S. Also T<e/P_A<S^2/(S-1)<S+2. Choose the largest q with 4(2^q-1)<=T. Then 1<=q<=p-2, since 4(2^(p-1)-1)=2S-4>S+2. Realize u=T-4(2^q-1)<4*2^q by the binary digit leaves: lower q bits give l_i at i<q, and floor(u/2^q)<=3 gives l_q. Thus D has terminal path count exactly T and W_D<50*2^q<=12.5 S<M.

Glue A and D at their t_0 terminals, with no other overlap. The resulting connected base component Q has exact cost

    w(Q)=W_A+W_D+P_A T <= e.

The two original costs add, and all cross paths are unique concatenations of one path on each side, so their counts multiply. All cycles remain within a side. The remainder e'=e-w(Q) satisfies

    0<=e'<M+P_A<17 S<=17 sqrt(e)<e.

The base component uses at most (2p+1)+(3q+4)-1<=5p-2<=(5/2)log_2(e)-2 vertices. Recurse on the remainder, keeping each component disjoint. The universal cone makes each component's paths and cycles contribute exactly its cost, with no cross-component cycles.

### Small budgets and uniform bound

For e<2^21 use greedy copies of the complete base graphs K_j, j=9 down to 2. Their costs (cycles in K_(j+1)) are

    j:       2   3   4    5     6     7      8       9
    w(K_j):  1   7  37  197  1172  8018  62814  556014.

The cost formula is sum_(i=3)^(j+1) binom(j+1,i)(i-1)!/2. The maximum possible multiplicities after each larger greedy step are respectively 6,5,5,5,6,7,8,3 (for j=2,...,9), giving an upper bound 248 on the total base order. Unit cost guarantees exactness. To extend this bound by induction, put x=log_2(e)>=21. Since 17^6<2^25, if the remainder is positive then log_2(e')<x/2+25/6. The inductive order bound is therefore at most

    (5/2)x-2 +8(x/2+25/6)+248
       = (13/2)x+94/3+248 <= 8x+248,

as x>=21. A zero remainder needs no further vertices. This proves the lemma with explicit constants for every integer, and the algorithm is deterministic. The code [logarithmic_cone_compiler.py](../sims/logarithmic_cone_compiler.py) independently verifies 348 literal path-plus-cycle counts and 12,250 exact budget reconstructions (up to 512-bit budgets), including the exact small-budget vertex cap. The proof does not depend on these tests.

## 2. Starting extremal reductions and common-center degree bound

By the compiler, every e<=C fits in L extra vertices under (A); pad isolates. Thus the two-hub comparator attaining M_L exists, and M_L>2^R. We may assume a maximizing graph is a bouquet at v by the previously proved one-cut-vertex grafting theorem. In a cyclic block A of rank c, the triangular simple-cycle lower bound gives c<=C and degree <=c+1. Both facts and the unrestricted triangular reward bound are established in the pinned preceding proofs. The case L>=C-3 is already covered by the square-root theorem, since C>=16384 implies C-3 exceeds its stated cutoff. Hence below suppose L<=C-4.

If every block has universal root, the prior unrestricted cone bound gives N<=2^R+R+2^C-1+f(e). Since f(e)<=C 2^sqrt(2C)<2^(C-1) and L<C, this is strictly less than M_L. There is therefore a nonuniversal block A. Define

    H=A-v, r=|H|, s=R-r, c=rank(A),
    Y=N_A(v), k=|Y|, Z=V(H) minus Y, m=|Z|,
    delta=2^r-N_v(A).

As A is 2-connected, H is connected, every H-leaf is marked (in Y), and every z in Z has degree at least two in H. Bouquet counting yields

    N <= 2^R-delta 2^s+N(H)+sum_other N(B_i-v)
      <= 2^R-delta 2^s+2^r+2^s-2.                         (1)

Here delta>=m>=1.

For completeness the small-r reductions in Sections 1 and 6 of the square-root theorem apply without the square-root hypothesis:
* r<=C gives N<=2^R+2^C-2<M_L.
* r=C+1 means s=L+1. Delta>=2 gives N<=2^R+2^(C+1)-2^s-2<M_L. If delta=1 then A contains K_(2,C), and c>=C-1. For c=C-1 the block is precisely K_(2,C), giving N<=2^R+2^C+C-1<M_L. For c=C there is exactly one extra edge, joining two common hub neighbors. It creates 2C-2 new cycles, because there are two length-two and 2(C-2) length-four paths between its endpoints in K_(2,C). The block has T_C+C-2 cycles, leaving at most two cycles outside. Every other block has universal root: smaller nonuniversal blocks are excluded by the preceding inequalities, another r=C+1 nonuniversal block would have c>=C-1 (too many cycles), and a larger one would require more than R<=2C+2 vertices in the bouquet. Thus the remaining avoiding-root count is at most s+2 by the unrestricted reward bound. Equation (1) with delta=1 and N(H)<=2^(C+1)-1 gives N<=2^R-2^(L+1)+2^(C+1)+s+1<M_L.

Consequently r>=C+2, s<=L and A is unique (two such blocks would exceed R). Put t=L-s=r-C-2 and lambda=rank(H)=c-k+1. In particular k<=C+1 and m>=t+1. If D=min_(z in Z) deg_H(z), an isolated z gives delta>=2^(r-1-D). Since N>=M_L>2^R, (1) gives integer delta<=2^(r-s); hence

    D>=s-1.                                                (2)

We need the following consequence of the **common-center isolation lemma**, Section 2 of the pinned square-root theorem. Its actual hypotheses are L>=660, L>=8(K+1), K=h+2 with h=ceil(log_2(4C)), and t>=329 (not the final square-root sufficient cutoff of that theorem). As verified in its Section 6, the lemma uses only N>2^R, so is valid for the constrained comparator. Namely replace the exterior by s leaves at v to get J. There is a center a adjacent to all other vertices of degree <=3. If s>0 then a=v; if s=0 we may root A instead at a. If the minimum degree of a nonneighbor were <=L-60, the conditional isolation estimates would force N<2^R, a contradiction. This is precisely the earlier leaf-group probability proof, now used to force a large minimum degree, rather than trying to deduce a square-root size bound.

If s>=L/2, (2) already gives D>=L/2-1 and t<=D+1. If s<L/2, then t>L/2>=330, so use the common-center lemma (reroot if s=0) and obtain D>L-60. In either case we have

    D>=L/2-1,   t<=D+60.                                   (3)

All the definitions and rank bounds continue to hold after rerooting a single block.

## 3. New exclusion for cyclic root deletion

Suppose lambda>=1. Let a=C+1-k=C-c+lambda>=lambda>=1 (here a denotes an integer deficit, not the vertex center), so m=t+1+a. Strip all leaves from H to obtain connected H_1 of the same rank lambda; it contains the cycle(s) and every nonneighbor z. For each vertex x of H_1 let l_x count its adjacent stripped leaves. Call z in Z good if l_z>=K and bad otherwise, and let b be the number of bad z. Let g be the number of other leaf-group centers (those with l_x>=1 not among the good z). There are exactly G=m-b+g leaf-group centers.

Write Q=D-K. By (A), h=ceil(log_2 C)+2, K=ceil(log_2 C)+4, and (3) gives

    Q>=K+73.

Indeed L>=8 ceil(log_2 C)+248 =8K+216, so Q>=3K+107. In H_1 every leaf is a leaf-group center: if it had no stripped leaf neighbor, it would already have been a leaf of H. The positive degree excess is therefore at most 2 lambda+G. Every bad z has degree in H_1 at least D-(K-1)=Q+1, contributing at least Q-1. Hence

    b(Q-1) <= 2 lambda+m-b+g,
    bQ <= 3a+t+1+g,
    (b-1)Q <= 3a+K+61+g.                                  (4)

The last step uses t<=D+60.

For a connected induced set of H of size >=2, each selected leaf must have its center selected. The allowed fraction on a group of l>=1 leaves and its center is p_l=(1+2^(-l))/2<=3/4. These groups are disjoint. The good groups contribute at most (1+2^(-K))^(m-b) 2^(-(m-b)). As m<=r<=3C and 2^K>=16C, the first factor is <=exp(3/16)<3/2. Thus

    N(H) <= r+(3/2) 2^(k+b)(3/4)^g.                        (5)

We show this is at most r+(3/2)2^C except one special case.

If b<=a-1, this follows directly, since k+a-1=C. If a>=2 and b=a+j for j>=0, (4) gives
    g >= (a-1)Q-3a-K-61+jQ >= 6+3j >= 3(j+1).
The base inequality is tightest at a=2, where Q>=K+73 suffices; increasing a increases its lower bound by Q-3. Since (3/4)^3<1/2, (5) again gives the assertion. If a=1 and b>=2, (4) gives g>=(b-1)Q-K-64>=3b, with base b=2 giving at least nine and slope Q>=3. For a=1,b=1,g>=3 the same conclusion follows. These cover every case except

    a=lambda=1, b=1, g<=2.

Here c=C and k=C. Let z be the sole bad nonneighbor. Its H_1 degree is >=Q+1. Removing z leaves at least Q connected components: for the components Q_i of H_1-z, let q_i>=1 count their edges to z and mu_i their cycle ranks. The exact rank identity is
    sum_i [(q_i-1)+mu_i]=lambda=1,
so the number of components is at least deg_(H_1)(z)-1. Except for at most one component, q_i=1 and mu_i=0. Such a component is a tree with a unique edge to z and contains at least one leaf of H_1 (if singleton it is itself a leaf; otherwise take a leaf not incident to the z-edge). Thus it contains a leaf-group center. At most g of these components can lack a good center, so at least Q-1-g>=2 have good centers in distinct components. Fix two such good groups.

Among the connected H-sets of size >=2 that contain z, the good-group bound, without charging other groups, gives at most (3/2)2^(r-1-(m-1))=(3/2)2^k. Among those omitting z, at least one of the two fixed good groups must be entirely absent: a connected set cannot meet two components of H-z, and a selected leaf of an omitted center would be isolated. Within the allowed configurations of a good group, the entirely absent fraction is 1/(1+2^l)<=2^(-K). By the union bound on the two groups, the count omitting z is at most (3/2)2^k 2^(1-K). Adding singleton sets proves

    N(H) <= r+(3/2)(1+2^(1-K))2^C <= r+(15/8)2^C.

This bound also covers all prior cases. Now (1), delta>=1 and the exterior avoiding count <=2^s-1 give
    N <= 2^R+N(H)-1 <= 2^R+r+(15/8)2^C-1 < M_L,
since L<=C-4 implies (1/8)2^C-2^L>0 and R>=r. Contradiction. Thus cyclic root deletion is impossible. The argument charges high-degree nonneighbors lacking large leaf groups against the actual rank and other group centers; the sole deficit-one obstruction is resolved by connectivity across the components after deleting that bad vertex. This replaces the former square-root degree-sum obstruction.

## 4. Acyclic deletion and equality

If lambda=0, H is a tree with all leaves in Y. Apply the pinned [all-order tree-deleted extremum](tree-deleted-contraction-agent10.md), which replaces A by K_(2,k) plus m-1 new root leaves while keeping the exterior, order and exact simple-cycle count. It strictly increases N except the centered star m=1, or m=2, no exterior (s=0), a double star centered at Z. The latter is impossible here: r=k+2<=C+3 would imply L=r-C-2<=1, contrary to (A). Hence m=1 and H is the centered star. As r>=C+2 and k<=C+1, it follows k=C+1, r=C+2, c=C, and A=K_(2,C+1). Every other block has universal root and the residual cycle budget is exactly e. The bouquet count is exactly the expression in (B) with its actual residual reward, at most F_L(e), attained exactly by all maximizing residual component multisets. Conversely every such bouquet attains (B). For L>=C-3 the earlier square-root theorem supplies the same equality cases, including universal-root cones only at L=C. This completes the proof.

## Status and further questions

The uniform two-hub structural range is now C+3+O(log C) through 2C+3, and the residual is an exact smaller-order component knapsack. The proof is analytic, using the previously established common-center and tree-contraction lemmas and the new constructive compiler. It does not claim that F_L(e) has a simple formula throughout the range; the greedy formula's exact feasibility criterion is unchanged. For smaller surplus, the lambda=0 class is already completely solved including the one-surplus double-star exception, but lambda>0 and feasibility of a residual cone may both matter. The all-order finite-template constructive original remains internally verified and counted once; this refinement is an author-level companion pending independent mathematical review and external priority.
