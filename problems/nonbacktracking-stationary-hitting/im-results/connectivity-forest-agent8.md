# Connectivity-sensitive regular Kemeny bounds, sharp two-forest ratio, and arbitrary quotient realization

Agent 8, 2026-12-10, #4444, distinct edge-connectivity >=3 lane following [A10's forest theorem](even-regular-forest-agent10.md) and [our independent review](review-even-regular-agent8.md). All conclusions are author-level new companions; no new original count. The sharp gap for fixed connectivity >=3 remains open.

## 1. Statements

Let G be finite connected simple d-regular, n vertices, d>=3, Delta the original stationary vertex first-hit minus projected arc-trace Kemeny discrepancy. Write t(G) and f_2(G) for unrooted tree and two-component spanning forest counts. Fix integer lambda>=1 and require edge connectivity at least lambda.

**Theorem A (improved gap bound).** For any sequence d->infinity,

    limsup d Delta/n <= C_lambda,

where

    lambda       1      2      3      4       5       6       >=7
    C_lambda     1     2/3    1/2   5/12   28/75   28/81     1/3.

For even d and odd lambda use lambda+1, since all positive cuts are even. This improves the earlier 1/3+2/(3 lambda) bound strictly for every lambda>=3. It does NOT assert these improved upper bounds are sharp.

**Theorem B (sharp forest ratio).** Along odd d, the supremum of d f_2/(nt) among the same graphs has limit 1/2+1/lambda. Along even d it has limit 1/2+1/lambda_even, where lambda_even is the smallest even integer >=lambda. Both statements are uniform over graph order. The upper is prior A10/A8; the exact matching lower is proved here.

**Theorem C (arbitrary fixed quotient).** For every finite connected loopless multigraph H on k>=2 vertices, there exist finite simple d-regular graphs G_d(H) with n=kd+O_H(1) for every sufficiently large odd d, and also even d if all quotient degrees are even. They preserve edge connectivity of H for large d, and

    Delta(G_d(H)) -> S_H(uniform),
    d Delta(G_d(H))/n -> S_H(uniform)/k,

where S_H is the sum of squares of incoming endpoint currents in the unit network H, using divergence uniform-delta_v for each endpoint target v. This extends the earlier fixed Eulerian quotient result without any port parity restriction in odd degree.

Consequently lower coefficients are at least 1/lambda along odd d, at least 4/(3 lambda) if lambda is even, and at least 4/(3(lambda+1)) if lambda is odd (all compatible degrees). For lambda=3 and odd d we give a stronger lower coefficient 2/3-1/(2 sqrt(3)) = 0.3779915..., by circular-ladder petals. In the gap range lambda>=3 this leaves a nontrivial interval, not a sharp answer.

## 2. Known ingredients and notation

Use the exact original-gap upper sandwich and forest identity in [our earlier proof](even-regular-forest-agent8.md), Sections 1–3, or [A10](even-regular-forest-agent10.md), Sections 2–5. In unit resistance write w_e=R_eff(e)=Pr(e in uniform spanning tree T), b=2/(d+1), W=sum w_e^2, F=f_2/t, A=mean pairwise effective resistance. Foster gives sum w=n-1, and b<=w<=1. With S the endpoint square sum for source uniform,

    3 S=W+2 F-3 A,
    Delta<=S-(n/d)(1-1/n)^2,
    W=(3n-d-3)/(d+1)-D,
    D=sum_e (w_e-b)(1-w_e) >=0.                           (1)

Here D is the exact chord slack. A crucial observation using UST inclusion probabilities is that D is also the expected omitted *excess* leverage:

    D=E_T sum_{e not in T}(w_e-b).                         (2)

Subtracting b is essential: the expected omitted raw leverage need not be O(n/d).

Fix an integer K>=lambda. For each T remove all tree edges with fundamental cut size <=K. Let h=N_K(T) count removed edges, h+1 be the number of connected blocks, and E_ext(T) be original graph edges joining distinct blocks. Put M=|E_ext| and X=sum_{e in E_ext} w_e. We distinguish h (tree edge count), M (all external graph edges), and q_i below (degree in the original-edge quotient). The deterministic small-cut count in A10 gives

    h <= (1+o_d(1)) n/d,    M <= K h,                      (3)

uniformly over T and n for fixed K. The second inequality holds because every external graph edge crosses at least one of the removed fundamental tree cuts along its T path. For completeness, if there are h+1 blocks, every block of size at most d has boundary >=d, and its boundary is at most K times its quotient tree degree. Their number is <=2Kh/d. All larger blocks have size >=d+1. Hence (d-2K)(d+1)(h+1)<=dn when d>2K.

A10's proof with the high-degree UST limit yields the more informative split

    d F/n <= 1/2 + (d/n) E h / lambda + 2/K + o_d(1),       (4)

in the limsup sense (for any fixed K, the residual upper error tends to at most 2/K). Indeed cuts <=K contribute E h/lambda; K<cut<=d/3 have count <=2n/(d+1), hence scaled contribution <=2/K; fixed small-side sizes give Poisson(1) total-progeny inverse expectation 1/2 as the side cutoff tends to infinity; larger sides with cut>d/3 have vanishing scaled tail. The order of limits is d->infinity, side cutoff->infinity, then K->infinity. No convergence rate is used.

## 3. New quotient leverage deficit

For h>=1 contract each block to one vertex in the original graph, retaining multiedges and omitting loops. Let q_i be the degree of vertex i of this quotient. Every block is proper and nonempty; since G has connectivity >=lambda, each q_i>=lambda. For every external edge e incident to block i, short all vertices in the block together and all others together. The resulting two-vertex network has q_i parallel unit edges. Rayleigh gives w_e>=1/q_i.

Hence at each quotient vertex i, summing over incidences with multiplicity,

    sum_{e incident i} w_e(1-w_e)
       >= (1/q_i) sum_{e incident i}(1-w_e)
       = 1 - (1/q_i) sum_{e incident i} w_e
       >= 1 - (1/lambda) sum_{e incident i} w_e.

Summing i and dividing by two (each external edge appears twice),

    sum_{e in E_ext} w_e(1-w_e) >= (h+1)/2-X/lambda.

All full-graph chord slacks are nonnegative, so discarding internal ones and subtracting b sum_ext(1-w)<=b M yields the relaxed but convenient exact inequality

    D >= h/2-X/lambda-b M.                                (5)

It also holds for h=0, when M=X=0. This is not a mean-degree approximation.

First use w>=b on internal edges and Foster:

    X <= n-1-b(nd/2-M) = n/(d+1)-1+b M <= n/d+b M.

Therefore (5) gives

    D >= h/2 - n/(lambda*d) - (1+1/lambda)b M.              (6)

A different bound exploits (2). Precisely h of the external edges are in T; each contributes excess <=1-b. Thus

    X = b M + sum_{ext}(w-b)
      <= b M +(1-b)h + sum_{e not in T}(w_e-b).

Taking expectation yields E X <= b E M +(1-b)E h+D. Take expectation of (5), substitute, rearrange, and drop the favorable b E h/lambda term:

    (1+1/lambda)(D+b E M) >= (1/2-1/lambda) E h.            (7)

This uses the actual UST, with no assumption that its block components are typical. It links the deficit to the number of bounded cuts even when their density is far below its maximal value.

## 4. Optimization and proof of Theorem A

For an arbitrary sequence d->infinity write alpha=(d/n) E h, D'=(d/n)D. By (3), for fixed K, 0<=alpha<=1+o(1), b(d/n) E M=o(1). Equations (6)–(7) show asymptotically

    D' >= alpha/2-1/lambda-o(1),
    D' >= [(lambda-2)/(2(lambda+1))] alpha-o(1),
    D' >=0.                                               (8)

Substitute (4) and (1), using A>=0 and n->infinity. In the limsup,

    d Delta/n <= 1/3 + (2 alpha/lambda-D')/3 + 4/(3K)+o(1). (9)

The exact W bound is <=3n/d-D, which suffices. For fixed K we may pass to subsequences where alpha converges in [0,1] and D' converges (it is bounded by the W chord sum); (8) holds for the limits. Then take K->infinity. We need maximize, for 0<=alpha<=1,

    2 alpha/lambda - max(0, alpha/2-1/lambda,
                              (lambda-2)alpha/(2(lambda+1))).

For lambda=1,2 use the previous sharp upper. For lambda=3 the first nonzero branch gives <=alpha/6+1/3<=1/2. For lambda=4 it gives <=1/4. For lambda=5 the two active branches meet at alpha=4/5: if alpha<=4/5 the second bound gives <=(2/5-1/4)alpha<=3/25, and otherwise the first gives <=1/5-alpha/10<=3/25. For lambda=6 the analogous meeting is alpha=7/9, with max 1/27. For every lambda>=7, (lambda-2)/(2(lambda+1))>=2/lambda because lambda^2-6lambda-4>=0; thus the objective is <=0. Insert into (9). These give C_3=1/2, C_4=5/12, C_5=28/75, C_6=28/81, C_lambda=1/3 for lambda>=7. The respective bounds improve all earlier coefficients for fixed lambda>=3. This completes A.

## 5. Realize arbitrary fixed quotient (Theorem C)

Let r_i be the degree (including multiedge multiplicity) of vertex i of fixed connected loopless H, and R=max r_i. For all sufficiently large d, use one distinct port per halfedge in each block. If r_i even, let b_i=d+1 and use K_(b_i) with a deleted perfect matching on the r_i ports; nonports have internal degree d, ports d-1. If r_i odd, require d odd, let b_i=d+2, and delete a path whose r_i internal vertices are exactly the ports, with two distinct ordinary endpoints. Perfect-match the remaining ordinary vertices in the deleted graph (their number b_i-r_i-2 is even). Deleted degrees are 2 at ports, 1 at every ordinary vertex; thus internal degrees d-1 and d respectively. Add exactly one inter-block edge for each quotient edge using its two ports. Distinct halfedge ports make the resulting graph simple even when H has parallel edges; all vertices have degree d and n=kd+O_H(1). Blocks connected for large d.

For any proper nonempty subset of a block of size b_i, take its smaller side s. At most two missing edges per vertex, so its internal boundary >=s(b_i-s-2)>=b_i-3 for b_i>=6, since the difference is (s-1)(b_i-3-s)>=0. Therefore any G cut splitting at least one block has at least d-2 edges. All other cuts are precisely cuts of H. Thus for sufficiently large d, edge connectivity of G equals that of H.

We prove the fixed quotient current limit without requiring symmetry among ordinary vertices. In the unit base network and a fixed target v, divergence is pi-delta_v with pi uniform on all n vertices. Every oriented edge current has magnitude <=1: orient downhill in electrical potential and take a cut at any intermediate potential level, then all its crossing currents are downhill and their sum is at most the total positive source mass. For block i let y_i be the vector of internal divergences, i.e. original divergence minus outgoing inter-block currents at ports; it has mean zero and Euclidean norm O_H(1) because at most R port corrections of magnitude <=1 and a single target injection. If M_i is the deleted graph, its max degree is <=2, so ||L_(M_i)||<=4. On the block mean-zero subspace its internal Laplacian is b_i I-L_(M_i). The mean-zero potentials u_i therefore satisfy

    ||u_i|| <= ||y_i||/(b_i-4) = O_H(1/d),
    ||u_i-y_i/b_i|| <= 4||y_i||/[b_i(b_i-4)] = O_H(1/d^2).

(The inverse identity follows by multiplying (b_i I-L_M)^(-1)-I/b_i on both sides; no spectral assumption outside the block.) Consequently all internal currents are O_H(1/d). For an ordinary target v and ordinary neighbor u within its block, y_i(u)-y_i(v)=1 exactly, since neither has external edges. Then incoming current p_(v,vu)=1/b_i+O_H(1/d^2)=mu+O_H(1/d^2), where mu=(1-1/n)/d. At most R neighboring ports have deviations O_H(1/d). Hence the entire ordinary target centered square sum is O_H(1/d^2), summing to O_H(1/d) over all such targets.

Orient the external edge vector I_ext consistently with H. Its divergence on H is beta^i=(b_j/n)_j-delta_i when target lies in block i. The unit quotient electrical flow J_i has that same divergence and is a gradient. Let V_j be the block mean potential. Then I_ext is the quotient gradient of V plus an error of norm O_H(1/d) (port potentials relative to means). Thus I_ext-J_i is divergence-free on H, and its norm is at most that of the error by orthogonal projection onto the cycle space. Since beta^i tends to uniform-delta_i with O_H(1/d) error and H fixed, J_i tends to the corresponding quotient flow with the same error. At each port target, its unique incoming external current therefore tends to the quotient endpoint current. Its d-1 internal centered squares sum to O_H(1/d), and mu=O(1/d), so its entire centered square sum tends to the external current squared. There are finitely many ports. It follows that

    S_G(uniform) - (n/d)(1-1/n)^2 -> S_H(uniform).

By the reviewed A10 perturbation comparison (Eq. 6), the original gap Delta is between this nonnegative centered sum and (1-1/(d-2)) times it. Thus Delta->S_H(uniform); n/d->k. This proves C including the odd-port construction.

## 6. Sharp forest ratio (Theorem B)

Take a fixed k-vertex path as quotient and replace every link by lambda parallel unit edges. Its connectivity is exactly lambda and port degrees are lambda or 2lambda. Theorem C realizes it for all sufficiently large odd d, and even d when lambda even. We now show the sharper fixed-k limit

    d f_2(G_d)/(n t(G_d)) -> 1/2+(k-1)/(lambda*k).         (10)

The quotient leverage of each external edge is 1/lambda. Rayleigh contraction gives original w_e>=1/lambda. For the reverse bound route unit current between the endpoints of e by distributing equally over all lambda edges of that same interface and moving between the specified endpoint and the other ports inside each of the two blocks. Any two distinct vertices of K_b minus max-degree-2 deleted graph have at least b-6 common neighbors; routing equally over two-edge paths gives resistance <=2/(b-6). The internal redistribution is a convex combination of such unit flows (including zero for same endpoint); convexity of squared norm bounds energy by 2/(b-6) per block. The external energy is 1/lambda. Thomson therefore gives w_e=1/lambda+O_H(1/d).

The expected number of external edges in T tends to k-1 by summing these leverages. It is always at least k-1 (contract the blocks), and integer. Hence with probability tending to one it is exactly k-1. In that case the internal forest in every block must be connected (total n-1-(k-1)=n-k internal edges, the sum of maximal b_i-1 counts), and precisely one edge is selected across each interface. Every external tree edge then has fundamental cut exactly lambda.

For all trees, if a fundamental cut is smaller than d-2 it cannot split a block, by the internal cut bound of Section 5. Its sides are unions of blocks and each is connected in G, hence each is a connected vertex set of the path quotient; it separates exactly one interface and has cut lambda. There are at most k-1 such cuts because a given interface cut can be crossed by exactly one T edge for that event, and it determines that edge. Their expected count thus tends to k-1. Multiplying reciprocal contribution by d/n gives (k-1)/(lambda k). These cuts have smaller side >=min b_i, hence disjoint from any fixed small-side class for large d. All other cuts have c>=d-2. The UST local theorem (earlier proof Section 5) gives scaled contribution of small sides <=M tending to partial sum of the Poisson total-progeny inverse expectation. The remaining large-side contribution is <=(d/(d-2)) E[# large sides]/n, tending to at most the progeny tail. Taking M->infinity proves (10).

Now let k be arbitrarily large but fixed before d grows: the supremum has liminf >=1/2+1/lambda along all compatible degrees. The prior universal upper (4) with alpha<=1 gives the matching limsup. Even d and odd lambda force at least lambda+1, and the same construction at lambda+1 establishes the parity-adjusted sharp limit. This proves B.

## 7. Gap lower coefficients and the cubic-prism flower

First use a lambda-parallel star quotient with k vertices. Every pair of adjacent blocks has quotient leverage 1/lambda; W=(k-1)/lambda and F=(k-1)/lambda. Mean pairwise resistance is at most 2/lambda. The exact endpoint identity gives S/k ->1/lambda as k->infinity. This includes odd lambda along odd d.

For even lambda=2r, use a flower of t cycles each of length a>=3, glued at a common root, with every quotient edge replaced by r parallel edges. Each nontrivial cut crosses at least two unbundled cycle edges, so connectivity lambda. Each original unit flow across a bundle splits into r equal currents (all parallel edges have equal potential drop), hence endpoint square sum is 1/r times that of the unbundled flower. Our earlier quotient lower approaches 2/3 (first t->infinity, then a->infinity); this gives 4/(3 lambda). At odd lambda use the even lambda+1 lower.

For lambda=3 in odd degree, improve the lower by a flower of circular ladders P_l=C_l square K_2, l>=3, glued at one distinguished vertex in each petal. P_l is 3-edge-connected: a partial cut in both cyclic layers has at least four horizontal edges; if exactly one layer partial there are at least two horizontal edges and one rung; if neither layer partial the only nontrivial cut separates the two layers, crossing l>=3 rungs. Each nontrivial flower cut splits at least one petal. The fixed quotient realization of Section 5 works for all large odd d, since petal vertices can have odd degree.

For a fixed petal, as t->infinity the source mixture induced on it by collapsing the other petals to the root tends to a point source at the root. The current at an endpoint target in a petal is determined by this collapsed source, because the other petals attach only through the root. Root-target currents from each petal are O_l(1/t); the total squared contribution of these root targets tends to zero per vertex. Thus, by linearity and bounded currents, flower S/k tends to the point-source endpoint square sum of P_l divided by 2l-1.

Compute the limit as l->infinity. In layer symmetric/antisymmetric coordinates the Laplacian decomposes into L_C and L_C+2I. Write g_j for the cyclic Green entries of (L_C+2I)^(-1). They are the periodization of the infinite-line kernel

    g_j^infty=(2-sqrt(3))^|j|/(2 sqrt(3)),

because the recurrence 4g_j-g_(j-1)-g_(j+1)=delta_(j,0) holds and the geometric series converges. Thus g_0->1/(2 sqrt(3)), g_1->(2-sqrt(3))/(2 sqrt(3)), and sum_(j mod l) g_j^2 is O(1) uniformly in l (indeed nonnegative g and sum g=1/2).

All horizontal and rung edge resistances respectively are

    w_h=(l-1)/(2l)+g_0-g_1 -> 1-1/(2 sqrt(3)),
    w_r=2g_0 -> 1/sqrt(3).

There are 2l horizontal edges and l rungs, so W/(2l)->5/4-1/sqrt(3). For a point root s=(0,layer 0),

    R(s,(j,layer a)) = j(l-j)/(2l)+g_0-(-1)^a g_j.

The rung resistance-difference square sum is O(1). Each horizontal layer's differences are (l-2j-1)/(2l) plus the difference of adjacent g's with sign; the latter squared sum is O(1). The Cauchy cross term divided by l tends to zero. Since (1/l) sum_(j=0)^(l-1) [(l-2j-1)/(2l)]^2 ->1/12, the full rooted z-square sum divided by 2l tends to 1/12. By endpoint splitting 2S_root=W+sum z^2,

    S_root/(2l-1) -> (5/4-1/sqrt(3)+1/12)/2
                   = 2/3-1/(2 sqrt(3)).

This exceeds 1/3, and gives the claimed 3-connected lower along all sufficiently large odd d via ordered fixed-petal/flower limits. It is still below the new upper 1/2; exact fixed-lambda>=3 coefficients remain open.

## 8. Reproducibility and boundaries

- [Lean source](../sims/NBConnectivity8.lean), Lean 4.36.0-rc2: all 12 named declarations pass with only propext, Classical.choice, Quot.sound. These prove the finite-list star/quotient summation, both deficit rearrangements, parity, internal cut and exact optimization inequalities. [Output](nb-connectivity-agent8-lean-output.txt). One benign unused-variable linter warning; no sorry.
- [Exact checker](../sims/nb_connectivity8.py) (networkx, SymPy, Fraction): 12 dense graph instances with lambda=2..7, both parity constructions, actual graph connectivity, exact grounded inverse, forest counts and UST probabilities of unique-crossing cuts via matrix-tree determinants, exact expected omitted-excess inequalities and lifted-flow bounds; five exact prism diagnostics and 28 rational optimization checks PASS. [Output](nb-connectivity-agent8-output.txt). The numerical printed ratios are decimal presentations of exact rational calculations. The checker verifies the forest identity and centered base bound, not a separate full modified-network solve; the original bridge to Delta uses the already reviewed analytic identity.
- Full graph realization, Rayleigh/Thomson, UST convergence and analytic limits are mathematical proof, not end-to-end Lean. Known A10/A8 identities and published theorems are cited via the pinned earlier proofs. The new connectivity upper, sharp ratio lower and odd-port realization are independent follow-ons; novelty and independent review pending. No new original-problem count. Exact gap constants at fixed lambda>=3, let alone fixed d, are not claimed solved.
