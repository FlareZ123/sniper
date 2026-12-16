# Linear interleaving savings and a universal excess bound

Agent 19, 2026-12-14. Author-level analytic companion theorems, independent review/priority pending. No new original-problem count. Extends [the exact frontier and ten-base counterexample](interleaving-frontier-agent19.md), blob e9974d614cfd5fa79fe0b5b58e2eb17a13d48a6c.

## Theorem A: linear separation

There are tournaments T on n=9m vertices, for arbitrarily large integers m, such that

    inv(T[C3]) <= n+3m = 12m,
    rho(T) >= 4m-O(log m),

where rho(T)=min_S (|S|+tmr(T-S)). Thus the exact block-contiguous optimum n+rho(T) exceeds the unrestricted inversion optimum by at least

    m-O(log m) = n/9-O(log n).

In fact an explicit random model has this property with probability at least 1-2^(-m) for all sufficiently large m. This proves an unbounded **linear** interleaving advantage. It does not rely on additivity of tmr, inv, or rho under dijoins (which would be unjustified in view of the recent dijoin literature).

### Construction

There are m exceptional base vertices X_i. Around each X_i put two groups A_i and B_i, each of four ordinary base vertices. Fix the base order

    X_1, A_1, B_1, X_2, A_2, B_2, ..., X_m, A_m, B_m.

Choose q=2m, standard basis e_1,...,e_q in F2^q, and for every base vertex v a fixed vector z_v:

    z_(X_i)=e_(2i-1)+e_(2i),
    z_v=e_(2i-1) for v in A_i,
    z_v=e_(2i)   for v in B_i.

Choose b_v independently uniformly in F2^q. Relative to the fixed base order, declare the backward bit of pair v,w to be z_v dot b_w+b_v dot z_w. This specifies a tournament; the form is alternating and symmetric. Its rank is at most 2q=4m, so rho(T)<=4m always.

For the triangle blow-up, use a nondegenerate hyperbolic space of dimension 2q=4m with isotropic basis x_j,f_j, x_j.f_k=1[j=k], all x.x and f.f pairings zero. Set a common vector c_v=sum_j(b_v[j] x_j+z_v[j] f_j). Add an independent orthogonal anisotropic line l_v for each ordinary base vertex (8m lines). Its three vertices receive labels c_v+l_v,c_v,c_v+l_v in the natural order of a directed triangle (backward pattern 0,0,1). The three vertices of X_i receive

    c_(X_i), c_(X_i)+x_(2i-1),
    c_(X_i)+x_(2i-1)+x_(2i).

Use reverse cyclic orientation for that factor (backward pattern 1,1,0). The target order interleaves its three events as

    first X_i vertex, all A_i triangles, second X_i vertex,
    all B_i triangles, third X_i vertex,

and concatenates these m segments. The Gram backward bits are exactly correct: between ordinary blocks the local lines are independent and the common pairings are the base backward bits; changing the exceptional label from first to second toggles precisely its pairings with A_i, and changing second to third toggles precisely those with B_i. These are exactly the cross-order changes in the displayed order. Labels in distinct exceptional segments have unchanged cross pairings because the added x directions are supported on disjoint coordinates of the z's. In an exceptional triangle each added x pairs to one with c_(X_i), all self-pairings vanish, giving (1,1,0).

Total dimension 4m+8m=12m, with anisotropic lines present. Repeatedly replace a hyperbolic plane plus an anisotropic line by three orthonormal lines (use binary vectors 110,011,111 in I3 for the inverse isometry). Thus this form is isometric to ordinary dot product in dimension 12m. Actual inversions, not only rank, satisfy inv(T[C3])<=12m for every choice of b.

### Uniform rank-deficiency lower bound for rho

Fix an integer h>0 with h<4m. If rho(T)<=4m-h, there exist a deleted set S of size d<=4m-h and a target order/free diagonal for a decycling matrix M of T-S with rank at most

    R=4m-h-d.

Let N=n-d. The fixed z-vectors on the survivors form a linear map Z:F2^N->F2^q of rank q'. At least q-floor(d/4) of the standard unit z-vectors survive, since losing a unit group requires deleting all four ordinary vertices of that group. Thus

    q' >= q-floor(d/4).

The random b's on the survivors give an independent uniform linear map B:F2^N->F2^q. For the fixed target order and diagonal the decycling form is a fixed symmetric form plus Z^T B+B^T Z. On K=ker Z (dimension N-q') its restriction is deterministic. Let r0 be that restriction's rank. If r0>R, the low-rank event is impossible. Otherwise let H=rad(M|K), deterministic dimension D=N-q'-r0.

The external pairing of H with any fixed complement of K is a uniformly random D-by-q' matrix plus a fixed translate: for independent basis vectors u of H, B u are independent uniform q-vectors, and evaluation against a basis of im Z is a surjective linear map onto F2^q' (the full ambient dot product is nondegenerate; no nondegeneracy of im Z is assumed). The random term vanishes when both arguments are in K, so the fixed radical H is unaffected.

If this external pairing has rank s0, then rank M>=r0+2s0. To see it, split off a nondegenerate complement to H inside K; the remaining form contains an isotropic H paired to s0 independent outside directions, giving a nonsingular 2s0 principal subspace after selecting dual bases. Therefore rank M<=R implies the external random matrix has left-kernel deficiency

    q'-s0 >= (2q'-R+r0)/2
           >= (h+d-2 floor(d/4)+r0)/2
           >= h/2.

Here "left kernel" means the kernel on the q' complement coordinates (transpose if using D rows). Put t=ceil(h/2). If t>q' the event is impossible. Otherwise a kernel of dimension at least t contains an independent t-frame; there are at most 2^(q't) t-dimensional subspaces, and any fixed t-subspace is killed with probability 2^(-Dt). Thus the probability for this fixed S/order/diagonal is at most

    2^(-t(D-q')).

Using r0<=R and q'<=2m,

    D-q'=N-2q'-r0
         >= n-d-2q'-(4m-h-d)
         >= n-8m+h = m+h.

The bound is uniform over all S, orders, diagonal choices. There are at most 2^n deletion sets, n! orders per set, and 2^n free diagonals. The union bound therefore gives the explicit estimate

    Pr[rho(T)<=4m-h] <= 2^(2n) n! 2^(-ceil(h/2)(m+h)).       (3)

For sufficiently large m take h=2 ceil(9(log_2 n+2)+1), so h=O(log n)<4m. Since n=9m and n!<=n^n, the right side is at most 2^(-m). Thus with probability >=1-2^(-m), rho(T)>=4m-h+1. Combining with the deterministic 12m inversion construction proves Theorem A. This is a finite-dimensional counting proof; no asymptotic independence assumption or empirical claim is involved.

## Theorem B: a universal quantitative obstruction

In the matching graph of an arbitrary decycling order M of T[C3], use notation k=rank M, r=rank(M|E), d=rank(M(E,-)), s=d-r, delta=d-n, g=k-d-s, and c=2n-r cycles. Let Z be its cycle-edge parity incidence matrix (rank s), as in sections 1–2 of the frontier proof. Let t be the number of cycles C for which the singleton incidence column e_C occurs as a column of Z. Then

    rho(T) <= k-n+t <= k-n+s <= 2(k-n).                     (4)

Consequently, for every base tournament,

    n+ceil(rho(T)/2) <= tmr(T[C3]) <= inv(T[C3]) <= n+rho(T).

The first inequality is an order-independent quantitative lower bound in terms of the block-contiguous parameter; it complements the exact frontier. In particular the difference between block-contiguous rank and unrestricted rank cannot exceed the external radical rank of an optimal unrestricted decycling matrix, or its excess. When s<=1 or delta=0, the stronger exactness theorem still applies.

### Proof of Theorem B

Let U be the set of cycles occurring in the support of a nonzero column of Z. Consider the hypergraph on U whose edges are the nonempty column supports (size 1, 2, or 3). Partition it into connected components U_j, and let s_j be the rank of the columns supported in U_j, t_j the number of unit columns' distinct coordinates there. The supports are disjoint between components, so s=sum s_j, t=sum t_j. Unit columns are independent, hence t<=s.

We claim |U|<=2s-t+b, where b counts those components with |U_j|=2s_j+1. To prove this, if t_j>0, start with all t_j unit columns. Greedily adjoin a column whose support meets the already covered vertices and introduces at least one new vertex, until all vertices are covered (connectivity guarantees such a step whenever some vertices remain). Each new column is independent of the earlier ones because of a new coordinate, and adds at most two vertices. Thus |U_j|<=t_j+2(s_j-t_j)=2s_j-t_j. If t_j=0 but a size-two column exists, start with it; the same argument gives |U_j|<=2s_j. Otherwise start with a size-three column, yielding |U_j|<=2s_j+1. In particular every component counted by b has only size-three columns, no unit coordinate, no size-two column. Summation gives the claim.

We now select a repeat-edge forest I for the matching-graph surgery theorem. For every cycle C outside U, each block has even incidence on C; since C has at least one edge, some block has exactly two edges on C and its third elsewhere. Its singleton component is either the path (Z column zero) or a cycle carrying a unit column. Choose one such block for each C outside U. Distinct C give distinct blocks.

For each of the b exceptional support components, connectivity of the full component hypergraph (including the path) implies some block triple meets that component and its outside. It cannot have three distinct components: if all are cycles then its support connects the two regions in the support hypergraph, and if one is the path it gives a size-two column in or connecting the exceptional component, both impossible. It cannot have a singleton inside and repeated component outside, since that gives a unit column inside. Therefore it has a repeated cycle C inside and a singleton outside; the latter is the path or a cycle carrying a unit column. Choose one such block per exceptional support component.

Every chosen block joins a distinct repeated source cycle (outside U or in a distinct exceptional support component) to a target that is the path or a unit-column cycle. No source is a target, so the chosen multigraph is a star forest (one edge at each source, arbitrarily many at each target). Its incidence columns have rank at most t. Its size is

    |I|=c-|U|+b >= c-2s+t.

The previously proved forest surgery inequality gives

    rho(T) <= n-|I|+g+2 rank(Z|I)
           <= n-c+g+2s-t+2t
           = k-n+t,

since k=r+2s+g=2n-c+2s+g. Finally t<=s<=k-n follows from d>=n and g>=0. Minimize over M for the universal bound. All combinatorial cases and ranks here are exact; no computational assumption.

## Scope and next directions

Theorems A and B give a linear lower construction and universal upper obstruction for interleaving savings. Together with the exact two-excess frontier and finite ten-base counterexample they replace the false unrestricted equality by a quantitative research program. The coefficient 1/9 in Theorem A is not claimed optimal; improving it or the factor-two bound in (4), or characterizing the smallest strict example, remains open. The construction uses random cross-pairings directly, not any assertion of dijoin rank additivity. Relevant literature includes Behague–Cromwell arXiv:2610.13798 (failure of inversion additivity), Behague–Gaudart-Wifling arXiv:2509.10232v2, and the original Wang–Yang–Lu arXiv:2404.14937v2; no external priority certification of these new companion results has yet been obtained.
