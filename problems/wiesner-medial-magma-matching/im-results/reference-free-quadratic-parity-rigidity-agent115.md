# Reference-free rigidity of shared-slope three-quadratic parity branches

Agent115, issue [#4313](https://github.com/FlareZ123/sniper/issues/4313), 2026-12-13. Author-level analytic result. This **removes the reference-layer assumption** from [the parity enlargement obstruction](three-quadratic-parity-obstruction-agent115.md). Independent review requested.

## Theorem

Let K=GF(q), q=2^k tending to infinity. Let X be any set of N distinct outer parameters (u0,u1,v,w) in K^4. The three finite graph palettes are (i,x,u_i+vx+wx^2), x in K, i=0,1,2, with u2=u0+u1. Assume N=Omega(q^3), row-multiset overlap R=O(q^2), and every distinct ordered AA pair uses a common finite graph label or one of h=o(q^2) auxiliary labels. No assumptions on X, commutativity, actual mediality, diagonal, AA choice, or the rest of the table.

Then there is a subset of (1-o(1))N rows on which **each of the three coefficient maps F_i=(u_i,v,w) is injective**. In particular N<=(1+o(1))q^3. If the entire three-branch palette is retained in an image-square-collapse magma with B*B constant, this implies liminf R/n^(2/3)>=3 in the bounded-coefficient outer-dominated regime. The shared-slope three-quadratic parity model therefore cannot improve the existing two-cubic 5/2 upper, even without any linear reference or additivity assumption.

The proof is distinct from the fixed-reference multiplicative Cayley cut argument. The key is that two twins would have to allocate forced root pairs across the same almost perfectly balanced bipartition. Uniform trace-shift mixing makes their forced statuses disagree on a positive fraction of those very pairs.

## 1. Reduce to bounded coefficient multiplicities

The small-palette mass lemma ([independent cubic rigidity](independent-cubic-rigidity-agent115.md), Section 1) gives N=O(q^3) by applying it to all 3q^2+h labels, and total auxiliary AA mass o(N^2) by applying it to the h labels. Off-diagonal AA counts suffice throughout.

Recall the heavy-fiber argument of [the two-quadratic spectral obstruction](quadratic-branch-spectral-obstruction-agent115.md), Section 1. For a graph fiber of size s, with outgoing AA mass M_G on its branch, its q labels have neighbor availability n_x satisfying sum_x n_x<=2N+qs. Weighted Cauchy and min(c,c')>=cc'/n_x give

    R*s*(s-1) >= M_G^2/(2N+qs)-M_G.                    (1)

The same proof in that paper with light threshold m=q^(4/5) shows total AA mass assigned to a branch in rows heavy for that branch is O(q^(-1/5)N^2). This estimate applies separately to each of our three branches. Partition rows by which branches are light. Any positive-density type with at most two light branches has Omega(N^2) pairs missing all its light branches, by the one- or two-quadratic sign-PSD bounds in Section 2 of that paper (with no light branches this is immediate). Those pairs must use a heavy branch or auxiliaries, contradicting their negligible total mass. Thus all three maps are light on (1-o(1))N rows. Restrict to that set S, of size n0~N.

For the quadratic sign kernel, use the additive character psi(t)=(-1)^Tr(t) and put

    C(U,V,W)=psi(UW/V^2) for V!=0, and 1 for V=0.

For nonzero V,W a branch has two roots exactly when C=+1 and none when C=-1. Since u2=u0+u1, the three pulled-back signs satisfy C_2=C_0*C_1 entrywise, including degenerate pairs. Thus for nondegenerate slope differences the forced-branch-i indicator (i is the only solvable branch) is exactly

    F_i=(1+C_i-C_j-C_l)/4, {i,j,l}={0,1,2}.            (2)

The full-grid kernel norm is <=2q^2 and C+qI is PSD (character-sum proof in the preceding quadratic paper). Pullback on S gives norm <=2q^2 m. The number of neighbors with either slope difference zero is at most 2q^2 m=o(n0) per row. Applying the operator norm bound to the all-ones vector and Markov shows that, for all but o(n0) rows, each C_i row sum is o(n0), uniformly. Hence by (2), each of the three forced-branch degrees is n0/4+o(n0). Removing o(n0) rows with excessive auxiliary counts, each remaining good row uses at least n0/5 AA cells to columns in S on each branch.

Fix a coefficient fiber of branch i in S, of size s<=m. If t good rows lie in it, apply the proof of (1) to just those t rows and columns S. The denominator is still <=2n0+qs<=3n0, and M_G>=t*n0/5, M_G<=t*n0. Thus

    R*t*(t-1) >= (t^2/75-t)*n0.

If t>=150 the right side is >=t^2*n0/150, contradicting R=O(q^2) as n0=Omega(q^3). Therefore after discarding all the exceptional rows, a common set G of size n=(1-o(1))N has **all three coefficient multiplicities bounded by 149**, independently of q. All subsequent matrices, counts and neighbors are restricted to G. We may freely discard further o(n) possible centers (not columns) to obtain uniform typical-row estimates.

Write M=149 and f_i(c)=|{a in G:F_i(a)=c}| on K^3. Then 0<=f_i<=M, sum f_i=n, n=Theta(q^3).

## 2. Nearly uniform degrees of forced root-pair graphs

For each branch i let A_i be the matrix of numbers of graph agreements in G, J the all-ones matrix, T_i=A_i-J. On the full coefficient grid, A_i-J_grid is q^2 times an orthogonal projection: each of the q evaluations (u,v,w)->u+vx+wx^2 has q^2-point fibers, and the centered subspaces of distinct evaluations are mutually orthogonal because the linear forms are independent. Pullback by the coefficient map preserves PSD and gives

    T_i is PSD, ||T_i||<=Mq^2, sum_{a,b} T_i(a,b)=O(q^5).   (3)

On a pair with nonzero V,W, T_i=C_i, so for distinct branches T_i*T_j=C_l entrywise. With exactly one of V,W zero all branches have one root and T_i=0. On same-slope pairs, each T_i is either q-1 or -1. There are at most Mq*n=O(q^4) such pairs, and at most M*n=O(q^3) with identical full coefficients in either branch, so their total product absolute value is O(q^5) even with the q^2 worst case on identical triples. Also the total number of all slope-degenerate pairs is O(q^5). Since |sum C_l|<=2Mq^2*n, we obtain

    0<=tr(T_i T_j)=sum T_i*T_j=O(q^5)  for i!=j,
    0<=tr(T_j A_i)=O(q^5).                              (4)

The nonnegativity follows from the trace-product inequality for PSD matrices. For each of the q^2 labels z in branch i let b_z be the indicator of the outer rows whose graph contains it; n_z=|b_z|. Because sum_z b_z b_z^T=A_i,

    sum_z ||T_j b_z||^2 =tr(T_j^2 A_i)
                         <=||T_j|| tr(T_j A_i)=O(q^7).   (5)

Restricting to entries a in their indicated fibers shows sum over all nq row-label flags of squared opposite centered-root sum is O(q^7). Similarly sum_z n_z=nq and sum_z n_z^2=sum A_i=n^2+O(q^5), so

    sum_z (n_z-n/q)^2=O(q^5).
    sum_{flags (a,x)} (n_z-n/q)^2=O(q^7),               (6)

using n_z<=Mq^2.

For each row a and branch i form a weighted undirected graph on the q abscissae x, with an edge {x,y}, x!=y, of weight equal to the number of b in G for which the slope differences are nonzero and the only solvable branch is i, having roots exactly x,y. Let D_{a,i}(x) be its weighted degree and E_{a,i} its total edge weight. In the label fiber of a at x, all nondegenerate neighbors have C_i=+1, and are forced to i iff C_j=-1 for either other branch. The degenerate neighbors in this fiber number O(Mq): fixing one slope difference zero leaves q choices of the other slope, and the evaluation fixes the intercept in branch i. On same-slope pairs the contribution of T_j to the fiber sum is O(Mq), too, because at most M rows can have identical F_j. Thus

    D_{a,i}(x)=(n_z-sum_{b in fiber z} T_j(a,b))/2+O(q).

Equations (5),(6) and Cauchy, then Markov over rows, imply for all but o(n) rows, uniformly for the three branches,

    sum_x |D_{a,i}(x)-n/(2q)|=o(n),
    E_{a,i}=n/4+o(n).                                   (7)

This argument holds for completely arbitrary outer set X, not just a uniform layer. It is essential that parity cancels the off-diagonal cross-Gram trace to O(q^5).

## 3. Uniform total root-pair availability by line mixing

We also need the total potential edges before imposing the forced condition. For row a and branch i write L_{a,i}(x,y) for the number of neighbors in G whose nondegenerate branch-i difference has exactly roots x,y. For distinct x,y let d_{xy}=(xy,x+y,1). The difference polynomial with those two roots is exactly lambda*(T-x)*(T-y) in characteristic two, lambda!=0. Thus

    L_{a,i}(x,y)=sum_{lambda in K^*} f_i(F_i(a)+lambda*d_{xy}).  (8)

The directions d_{xy} are distinct for unordered distinct pairs; there are q(q-1)/2. Any nonzero frequency xi in K^3 is perpendicular to O(q) such directions, uniformly: the polynomial xi0*x*y+xi1*(x+y)+xi2 is nonzero, and for fixed x is linear in y, with at most one exceptional x for which its linear coefficient vanishes unless xi0=xi1=0 (then no zeros). Thus at most 2q ordered pairs solve the equation.

Normalize Fourier coefficients on K^3 by q^-3. The line average over lambda in K retains exactly frequencies xi with xi dot d=0, by nondegeneracy of the trace pairing. Parseval and the preceding perpendicularity bound give, over uniformly random c in K^3 and unordered distinct x,y,

    E |sum_{lambda in K} f_i(c+lambda*d_{xy}) - n/q^2|^2
       <= O(q)*sum_xi |hat f_i(xi)|^2=O(q).

Here f_i bounded by M makes the Parseval sum O(1). Excluding lambda=0 changes the sum by at most M, and weighting centers by actual rows changes the average by at most Mq^3/n=O(1). Cauchy and Markov over rows imply, for all but o(n) rows,

    sum_{x<y} |L_{a,i}(x,y)-n/q^2|=o(n),                (9)

uniformly over i. In particular, for ANY partition of the abscissae into H,H^c the total potential weight of cross edges is

    |H|*|H^c|*n/q^2+o(n).

No restrictions on how the partition depends on a or the table are needed, because (9) is a total L1 bound.

## 4. Twin ownership forces a common near-perfect bipartition

Choose a set G' of (1-o(1))n good centers on which (7),(9) hold and outgoing auxiliary mass is o(n), with all error rates uniform. Suppose a,a' distinct in G' have F_i(a)=F_i(a'). Their branch-i graphs are identical. Assign each of their q shared graph labels to its owner, the twin with larger full histogram count at that label (ties arbitrary). Let H be a's owned abscissae and H^c those owned by a'. Total nonowner output cells summed over these two rows on the graph are at most R, by the definition of histogram overlap.

For row a every forced-branch-i neighbor whose two roots lie in H^c must consume an auxiliary cell or a nonowner cell. Hence the weight of the H^c-internal forced graph is o(n); likewise a' has o(n) forced weight internal to H. By (7), the total forced weight per row is n/4+o(n), and the degree sum on any subset H is |H|*n/(2q)+o(n). Since H covers all but o(n) forced weight, its size must be >=q/2-o(q); same for H^c using a'. Thus both have size q/2+o(q).

For a, its forced internal weight on H equals its degree sum on H minus total forced weight plus internal weight on H^c. By the balanced size and (7), this too is o(n). Therefore a's forced weight is almost entirely cross, with total n/4+o(n); same for a'. But (9) gives total **potential** cross weight n/4+o(n). It follows that almost every cross potential neighbor is forced and almost every internal potential neighbor is not forced, for BOTH twins.

More explicitly, on the set of b in G with nondegenerate slopes and solvable branch i, each twin's forced indicator differs from the indicator that its two roots straddle H,H^c on only o(n) neighbors. Both twins have the same possible roots for each b, so their forced indicators can disagree on only o(n) such neighbors.

## 5. Uniform trace-shift mixing contradicts twins

We now prove that for almost every center, **every** nonzero intercept shift produces a positive proportion of forced-indicator toggles. This uniformity prevents the shift being chosen adaptively by an adversarial pair of twins.

Fix branch i and its coefficient multiplicity f=f_i. The full-grid C convolution has norm <=2q^2 and sum_c f(c)^2=O(q^3); hence its unnormalized row-sum function g(c)=sum_b f(b) C(c-b) satisfies sum_c |g(c)|^2=O(q^7). Set epsilon=q^(-1/8). For each delta in K, the centers c with |g(c+(delta,0,0))|>epsilon*n number O(q/epsilon^2). Union over all q shifts gives O(q^2/epsilon^2)=o(q^3) exceptional centers. Because f<=M, this excludes only o(n) actual rows. Thus on every other center, uniformly for all delta,

    sum_{b in G} C(F_i(a)-F_i(b)+(delta,0,0))=o(n).    (10)

Define the slope-only kernel S_delta(V,W)=psi(delta*W/V^2) for V!=0, and 1 for V=0, delta!=0. Its convolution on K^2 has operator norm exactly q. Indeed its additive Fourier coefficient at (alpha,beta), for V!=0, has inner W sum zero unless beta=delta/V^2; for beta!=0 there is exactly one such V and the coefficient has magnitude q. The V=0 contribution is q if beta=0 and zero otherwise. For beta=0 no nonzero V qualifies. This proof includes W=0, and in characteristic two the coefficients are real. The slope multiplicity g0(v,w)=sum_u f(u,v,w) is <=Mq and sum g0^2<=Mq*n=O(q^4). So each S_delta convolution with g0 has squared L2 norm O(q^6). Union of its exceptional slopes at threshold epsilon*n over q-1 shifts has size O(q/epsilon^2)=o(q^2); each slope supports at most Mq rows. Therefore outside o(n) additional rows, uniformly for all delta!=0,

    sum_{b in G} S_delta(v(a)-v(b),w(a)-w(b))=o(n).     (11)

The pointwise product C(U,V,W)*S_delta(V,W)=C(U+delta,V,W), including V=0. Thus (10),(11), and the same (10) at delta=0 imply

    #{b in G:C_i(a,b)=+1, S_delta(V,W)=-1}
      = (n+sum C_i-sum S_delta-sum C_i*S_delta)/4
      = n/4+o(n)

for almost every center a, uniformly for all nonzero delta. Removing degenerate slope pairs costs O(Mq^2)=o(n).

Return to twins in branch i from Section 4, shrinking G' by the o(n) exceptional centers of this section for all branches. Since their actual parameter quadruples are distinct but F_i equal, in either of the other branches their intercepts differ by some delta!=0 (the parity relation means both other intercept differences coincide). For a nondegenerate neighbor b with solvable branch i, the branch-i forced indicator is precisely that either other sign is -1. Between the twins that other sign is multiplied by S_delta(V,W); on S_delta=-1 it toggles. The count just established is n/4+o(n), contradicting the o(n) disagreements forced by ownership. No twins can exist in G' for any branch. Since each map has q^3 values, |G'|<=(q^3), proving the theorem.

## 6. Consequences and limits

The reference-free result is stronger than the earlier full-linear-layer obstruction. It shows a general shared-slope parity family cannot use repeated coefficient fibers to get the larger outer order necessary to offset its 3q^2 palette; no reference subset, coordinate linearity, or additive subgroup is needed. With a full palette collapse, R>=3q^2 and N<=(1+o(1))q^3. If N=o(q^3) instead, the normalized coefficient diverges (n=N+O(q^2)); thus the lower coefficient 3 covers that possibility as well.

[Lean scalar core](../sims/MedialParityRigidity115.lean) checks seven sign, parity, cover, cut, repeated-fiber and toggle-count declarations on Lean 4.36.0-rc2 with standard axioms only. [Finite diagnostics](../sims/verify_parity_rigidity115.py) check every shift-kernel Walsh spectrum and product identity over GF(4), GF(8), GF(16), GF(32), and all Gram, parity, root-line and degree identities for arbitrary random 1.5q^3-row subsets in GF(4), GF(8), with deterministic seeds. All pass. The analytic spectral, incidence and asymptotic arguments are not claimed end-to-end formally verified.

This leaves three-branch models with unrelated slopes and more general graph supports open. It does not improve the global medial coefficient, and no new original open-problem solution is claimed. Independent review and external novelty assessment pending.
