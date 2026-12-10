# Exact proper-space second-order pressure by balanced hazard and sparse absorption

Agent 31, 2026-12-10. Complete author-level proof, independent review pending. This strengthens the earlier [proper-space leading candidate](../../kss-proper-linear-space-enumeration/im-results/proper-completion-agent31.md) and [near-proper pressure](near-proper-pressure-agent31.md) to *exactly zero* two-point lines. The leading KSS question is the same original, not another candidate count. The second-order statement is a stronger companion to KSS and Lee Q9.3.

## 1. Statement

Let Z_prop(n; lambda) be the weighted count of partitions of all pairs of [n] into cliques (lines) of size at least 3. Fix positive activities lambda3,lambda4,lambda5, with lambda_j=1 for j>=6. Write

    N = binom(n,2),   k_j = binom(j,2),   D_j = binom(n-2,j-2).
    sum_{j=3}^5 lambda_j D_j q^k_j = 1,
    x_j = lambda_j D_j q^k_j,
    F = -log q - sum_{j=3}^5 (1-1/k_j)x_j.

The positive root q is unique. Then, uniformly on fixed compact positive activity boxes,

    log Z_prop(n;lambda) = N F + O(n^(83/50) log n).        (1)

The same lower bound holds with line sizes at most 5. The theorem also holds with lambda5=0 (five-point lines forbidden), separately, using a bounded line of size 11 for the residue correction if needed, and allowing arbitrary sizes >=6 of activity 1.

Writing a>0 for the solution lambda3 a^3+lambda4 a^6/2=1, X3=lambda3 a^3, X4=lambda4 a^6/2, gives

    log Z_prop(n;lambda)
      = n²/2 [(log n)/3 - log a - 2X3/3 - 5X4/6]
        + (lambda5 a^10/120)n^(5/3) + O(n^(83/50) log n).   (2)

In particular, at unit activities, a=(sqrt(3)-1)^(1/3) and c=(1+sqrt(3))/2 * exp(sqrt(3)/2-3),

    log P(n) = n²/6(log n+log c) + (a^10/120)n^(5/3)
               + O(n^(83/50) log n).

Since 83/50=5/3-1/150, the error is o(n^(5/3)). Combining with the unrestricted second-order formula (Director exact blob 0fddf547c8a2236c5fb0618d0acfbc89c3a0ec45) proves

    log Pr_uniform(L2=0) = -(a/2)n^(5/3) + o(n^(5/3)).

This is an exact-zero result, not an inference from the rare-line LDP or continuity of positive activity. The one full-set line, if included in the definition of a linear space, changes the logarithm by o(1); our lower construction has bounded lines.

The proof reserves an efficient triangle omni-absorber BEFORE running the mixed process, exactly balances weighted clique degrees of the dense complement, proves uniform local degree and singleton-rate concentration by stopped martingales and a finite survival hierarchy, covers every unselected outside pair with two edges of the random reserve by the local lemma, corrects divisibility in a separate deterministic reserve, then invokes absorption. No independence of the final leave and the reserve is assumed.

## 2. External black box and reserve

Use Delcourt–Postle's refined efficient omni-absorber theorem, in the exact graph form restated as Theorem 2.3 of Delcourt, Kelly and Postle, *Thresholds for (n,q,2)-Steiner systems via refined absorption*, Mathematical Proceedings of the Cambridge Philosophical Society (2026), [journal text](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/thresholds-for-n-q-2steiner-systems-via-refined-absorption/6766AB107E39E770F0435B6C67A02770), Definitions 2.1–2.2. Also stated as Theorem 1.10 in the authors' [ICM 2026 exposition](https://epubs.siam.org/doi/full/10.1137/25M1805977). We use q=3 only:

For an absolute C>=1, any spanning subgraph X of K_n with Delta(X)<=n/C has an edge-disjoint spanning triangle omni-absorber A with

    Delta(A) <= C max(Delta(X), sqrt(n) log n).

For EVERY triangle-divisible subgraph L of X, A union L has a triangle decomposition. Triangle-divisible means all vertex degrees even and edge count a multiple of 3. In particular A is itself triangle-divisible by taking L empty. The theorem gives a refined decomposition family but we need only existence of the individual decompositions. Exact theorem and definition checked in the journal HTML and ICM exposition. This is the sole design-existence black box; no sparse-random-graph triangle-decomposition theorem or probabilistic-independence assertion is needed.

Set reserve density r=n^(-17/50) and final survival p=n^(-7/20), so p/r=n^(-1/100). Partition [n] into floor(sqrt n) groups of nearly equal size, and choose one representative per group. Let Y be the union of complete graphs inside each group and the complete graph on the representatives. Then Delta(Y)=O(sqrt n).

Sample each pair not in Y independently with probability r to form R. Chernoff and union bounds yield a fixed R such that

    Delta(R) <= 2nr,
    (1/2)nr² <= |N_R(u) intersect N_R(v)| <= 2nr²   (u != v).   (3)

Indeed at most O(sqrt n) candidate common neighbors are excluded by Y, and for fixed u,v the remaining indicators are independent Bernoulli(r²). The means grow polynomially, nr²=n^(8/25). Fix any such R. Set X=Y union R and take an omni-absorber A disjoint from X. Then the forbidden set F_res=E(X union A) satisfies

    Delta(F_res)=O(nr),   |F_res|=O(n²r).                     (4)

The main process will operate only on G=K_n minus F_res. Let W=|E(G)|. R, Y and A are fixed before the process starts.

## 3. Exact near-uniform balancing in the dense complement

For each j in {3,4,5} with positive activity, there exist positive weights w_E on the j-cliques E of G such that

    w_E=1+O(r) uniformly,   sum_{E contains e} w_E=D_j
    for every e in E(G).                                  (5)

Here and below a clique is identified with its set of pairs when discussing incidence. We give an elementary proof, rather than invoke a general boosting lemma.

For the complete graph let M be the matrix on all N pairs with M_ef the number of j-cliques containing both e and f. Let B be the n by N point-pair incidence matrix, J the all-ones matrix of the indicated dimension. Put d3=binom(n-3,j-3), d4=binom(n-4,j-4) (zero for j=3), D=D_j. Directly from the three possible intersection sizes,

    M=(D-2d3+d4) I + (d3-d4) B^T B + d4 J.

The three orthogonal projectors are P0=J/N, P1=B^T(I-J_n/n)B/(n-2), P2=I-P0-P1. This follows from BB^T=(n-2)I+J_n. On the constant subspace B^TB has eigenvalue 2(n-1); on P1 it has eigenvalue n-2; on P2 it is zero. The J term vanishes off P0. Since the scalar coefficient of I is at least D/2 for large n and both other coefficients are nonnegative, all eigenvalues are at least D/2. For the maximum absolute row-sum operator norm, ||P0||=1, ||P1||<=4(n-1)/(n-2), ||P2||<=2+4(n-1)/(n-2). Thus

    ||M^{-1}||_infty=O(1/D).                               (6)

An allowed pair e lies in at most O(rD) complete j-cliques containing a forbidden pair: count forbidden pairs meeting e using O(nr) possibilities and O(n^(j-3)) extensions; disjoint forbidden pairs have O(n²r) possibilities and O(n^(j-4)) extensions (zero for j=3). Each clique has bounded size. Consequently the sum of entries M_ef over forbidden f is O(rD) in every allowed row. Form H from M by zeroing just the allowed-row, forbidden-column block; retain forbidden rows unchanged. This perturbation has norm O(rD). The Neumann series and (6) imply ||H^{-1}||=O(1/D) for large n. H is block triangular with diagonal blocks M[allowed,allowed] and M[forbidden,forbidden]; invertibility of H implies both are invertible. Applying H^{-1} to vectors supported on allowed coordinates bounds the inverse of M[allowed,allowed] by O(1/D). Now replace this block by M_G, whose entries count j-cliques *contained in G*. The removed row sums are O(rD), since each deleted clique through an allowed pair contributes at most k_j entries. A second Neumann argument proves ||M_G^{-1}||=O(1/D).

Let d_e be the unweighted degree of e in the G clique family. Solve M_G t=D 1-d. Since ||D 1-d||=O(rD), t_e=O(r) uniformly. Define w_E=1+sum_{f in E} t_f. Equation (5) follows by summing, and the weights lie in [1/2,2] for sufficiently large n. No positivity claim about the inverse itself is needed.

## 4. Balanced equal-hazard process and fixed-set survival

Set theta_j=x_j (sum=1). The saddle scaling gives q=Theta(n^(-1/3)), theta3,theta4=Theta(1), theta5=O(n^(-1/3)); omit type 5 if its activity is zero. Set alpha(s)=exp(-s), a_j(s)=D_j alpha(s)^(k_j-1), and stop at T=(7/20)log n, so alpha(T)=p. Initially all pairs of G are live. A live clique E of type j is deleted as a selected tile at rate

    rate(E,s) = theta_j w_E / max(a_j(s), max_{e in E} d_j(e,s)),

where d_j(e,s) is the weighted live clique degree sum through e. A live pair e is deleted without selecting a tile at singleton rate b_e(s)=1-sum_{E contains e} rate(E,s). This is nonnegative, since each type's incident sum is at most theta_j. Every live pair has total deletion hazard exactly 1. The finite-state process is nonexplosive, total intensity <=W; its remaining sets decrease monotonically. Write M for the selected non-singleton packing and L for the graph of pairs of G not covered by M at T (live pairs plus singleton deletions).

For each fixed set S of allowed pairs, Q_S(s)=Pr(S all live at s)/alpha(s)^|S|. We need the following fixed-size moment bound uniformly over the deterministic host G and weights in [1/2,2]:

    1 <= Q_S(s) <= C_J,  |S|<=J, 0<=s<=T,                  (7)

for every FIXED J. Here is the full finite-depth argument (adapted from the earlier reconstruction). On S survival, sum marginal hazards overcounts each event deleting h>=2 pairs of S by h-1. Thus Q'_S>=0 and, bounding clique rates before taking expectations,

    Q'_S <= sum_{j,E: h>=2} 2(h-1) theta_j/a_j
                         * alpha^(k_j-h) Q_(S union E).
    Q'_S <= |S| Q_S.

If the endpoints of E intersect those of S in exactly l vertices, h<=binom(l,2), l>=3, and there are O_J(n^(j-l)) such E. The total coefficients are bounded by O_J times

    sum_j theta_j sum_{l=3}^j n^(2-l) alpha^(-(binom(l,2)-1)).

Throughout s<=T each summand is O(n^(-11/60)) or smaller: for l=3 the exponent is at most -3/10; l=4 at most -1/4; l=5, including theta5, at most -11/60. These upper bounds are less than -1/6. Iterate in 35 stages of length (log n)/100. Suppose at previous endpoint (7) holds for every fixed J. At the next endpoint the crude bound Q'_S<=|S|Q_S gives M_j=O_j(n^(j/100)), where M_j is the supremum for sets of size j over the whole interval so far. Integrating the hierarchy from zero gives M_j<=1+O_j(n^(-1/7)) sum_{t=0}^8 M_(j+t), since the log n is absorbed by the exponent gap. Absorb the t=0 term and unroll the remaining inequality a fixed l levels. Each deepest term is O(n^(j/100-l(1/7-8/100))), with a fixed constant for each finite list of sizes. Choose l sufficiently large for the initial fixed j. The intermediate terms are bounded and the deepest terms tend to zero. This proves (7) at the next endpoint for each fixed j. Initially Q_S=1. No bound uniform in unbounded set sizes is assumed.

## 5. High-probability codegrees

Fix eps=1/100. With probability at least 1-n^(-20), simultaneously over all s<=T and pairs e!=f, the *weighted* live codegree d_j(e,f,s) satisfies

    d3(e,f,s) <= 2,
    d4(e,f,s) <= C n^eps max(1,n alpha(s)^3),
    d5(e,f,s) <= C n^eps max(1,n² alpha(s)^7).             (8)

To prove this, use (7) and moment expansion at fixed integer times, including T. For K4 through a specified triple of points, each distinct extra point requires 3 distinct extra pairs; a fixed l-th moment is O_l(max(1,n alpha³)^l). For a specified four-point set, there is at most one K4. For K5 through a specified triple, an l-fold product of extension indicators involves u<=2l distinct new points and h distinct pairs between them, with h>=u/2 because each new point belongs to some extension pair. There are O_l(n^u) choices and survival probability at most C_l alpha^(3u+h), dropping the internal triple pairs. Hence the moment is O_l(max(1,n² alpha^7)^l). For K5 through four specified points, each extra point needs 4 pairs; its moment is O_l(max(1,n alpha^4)^l), bounded by the previous expression since n alpha^4<=max(1,n² alpha^7). If roots or extensions are not in G the relevant indicator is zero. The factors w_E<=2 cost only fixed constants. K3 codegree is at most one unweighted. Choose l large enough that n^(-eps l) absorbs the O(n^4 log n) union bound and n^(-20). Monotonicity of live codegrees and a constant enlargement of the bound bridge successive integer times, because alpha changes by at most e per unit time. This proves (8) even for a host depending arbitrarily on the fixed reserve.

Define deterministic functions

    z_j(s) = n^eps [ n^(-1) alpha(s)^(-2)
                      + n^(-(j-2)) alpha(s)^(-(k_j-1)) ],
    rho(s) = sum_j theta_j z_j(s).

For each type, its upper codegree bound in (8) divided by a_j is O(z_j). Therefore on (8) the joint deletion hazard of any two distinct live pairs is at most C rho(s), since rates are bounded by theta_j w_E/a_j. Direct exponent substitution gives

    rho(T)=o(1), z3(T)=o(1), z4(T)=o(1),
    z5(T5)=o(1) where T5=(1/10)log n.

For example, the three possibly largest terms of rho(T) have exponents eps-1+2*(7/20), eps-2+5*(7/20), eps-1/3-3+9*(7/20), all negative. The z_j and rho are sums of positive exponentials in s, so their integrals up to t are O(z_j(t)) and O(rho(t)) respectively.

## 6. Uniform martingale concentration of degrees and local singleton intensity

For every allowed pair e and j, follow the normalized weighted degree V(s)=d_j(e,s)/a_j(s) until e is deleted. At that deletion freeze V at its pre-deletion value; equivalently the death event contributes no jump and drift stops thereafter. Also stop at the first failure of (8), and at first V reaching 2. For j=5 stop at T5; for j=3,4 use T. By (5), V(0)=1 exactly.

For any live j-clique E through e, the instantaneous hazard of its destruction by events NOT deleting e is between k_j-1-C rho(s) and k_j-1, while the process has not stopped. Sum the exact marginal hazard of the k_j-1 pairs of E other than e. Events containing e and one of these pairs contribute at most the sum of their joint deletion hazards with e; multiple intersections among the other pairs contribute at most the sum of their pairwise joint hazards. There are boundedly many such terms, each O(rho(s)). This gives the two bounds even when correlations are present. Since normalization a_j decreases at relative rate k_j-1, the normalized process has predictable drift between zero and C rho(s) V(s).

Each jump not deleting e loses at most O(z_j(s) a_j(s)) weighted cliques: sum codegrees with e over the at most 10 deleted pairs. Normalized jump magnitude <=C z_j(s). Sum over event rates times the absolute normalized loss is <=(k_j-1)V(s), by the upper destruction hazard. Consequently the compensated jump martingale M_ej has predictable quadratic variation rate at most C z_j(s)V(s) <=2C z_j(s) before stopping. Up to any deterministic t in the stated time range, its predictable quadratic variation is at most C' z_j(t), and its jumps have magnitude <=C' z_j(t).

We use the elementary bounded-jump martingale inequality: for jumps bounded by b and total predictable quadratic variation at most v, the probability of sup |M|>=u is at most 2 exp(-c min(u²/v,u/b)), for a universal c>0. To see it for this finite-state compensated jump martingale, use exp(lambda M_t-lambda²<V>_t) as a supermartingale for |lambda|b<=1, since exp(lambda y)-1-lambda y<=lambda² y² there. Apply the stopping argument to first crossing and choose lambda=min(u/(2v),1/b), with negative lambda for the lower tail. All finite-time intensities are bounded and the stopped jumps and bracket are bounded, so the exponential argument applies.

Take u=n^eps sqrt(z_j(t)) times a fixed large constant. At the endpoints above, z_j is polynomially small (for j=3,4 through T, j=5 through T5). The two exponent quantities are Omega(n^(2eps)) and Omega(n^eps/sqrt(z_j(t))), hence superlogarithmic. A union bound over all pairs, types, and integer time endpoints (include T and T5) gives failure probability below n^(-20) for large n. Since z_j(t) changes only by a bounded multiplicative factor over unit intervals, on the good event, at every time up to its stopping,

    |V(s)-1| <= C [n^eps sqrt(z_j(s)) + rho(s)] =: delta_j(s).   (9)

The drift contribution is bounded by the integral of 2C rho. All delta_j are o(1) uniformly in their respective ranges. Thus V cannot reach 2 before e death on this event; the jump losses are nonpositive and even a continuous first crossing would contradict (9). With (8), (9) holds for every live pair throughout the relevant range. The stopping at e death avoids a large terminal jump and does not condition on future survival.

At a live pair e, if (9) holds for all live pair degrees of type j, the incident type-j rate is at least

    theta_j (1-delta_j(s))/(1+delta_j(s)),

using the weighted degree sum in the numerator and the upper bound on every denominator. It is always at most theta_j. Consequently the singleton intensity of *each live pair* on the good event is bounded by

    g(s) = min(1, C sum_{j=3,4} theta_j delta_j(s)
                + C theta5 delta5(s) 1_{s<=T5}
                + theta5 1_{s>T5}).

A key integrated bound is

    int_0^T alpha(s) g(s) ds = O(n^(-2/5)).                (10)

Here are explicit exponent estimates. For j=3,4, the n^eps sqrt(z_j) terms have integrals bounded by

    C n^(3eps/2)[n^(-1/2)T+n^(-1) p^(-3/2)]
       = O(n^(-0.46) log n).

The rho terms have integrals bounded by

    C n^eps [ n^(-1)p^(-1) + n^(-2)p^(-4)
                               + n^(-10/3)p^(-8) ]
       = O(n^(-0.52)).

(The largest exact exponent in this last bracket with eps is -157/300=-0.52333...). The early K5 martingale term has additional theta5=O(n^(-1/3)), and is bounded by C n^(3eps/2-1/3)[n^(-1/2)T5+n^(-3/2)exp((7/2)T5)], smaller than n^(-2/5). The late K5 bound integrates to O(theta5 exp(-T5))=O(n^(-13/30)). The first integral bound may be weakened by any fixed small positive exponent to absorb constants/logs; all exponents are strictly below -2/5. This proves (10).

## 7. Star and restricted-star leave bounds

We require local control relative to the FIXED reserve R, not just small total leave. For each v, use the vertex set [n] and every N_R(x) as deterministic endpoint subsets S, giving O(n²) tests (including x=v). Let m be the number of initially allowed pairs from v into S. The number U(s) of these pairs still live has drift -U(s), because every live pair has marginal deletion hazard 1. Each jump removes between 1 and 4 of these pairs (or none). The following mgf bound is useful, independent of (8)–(9):

    E exp(lambda U(s)) <= [1+(exp(4lambda)-1)alpha(s)]^(m/4)
    for lambda>=0.                                         (11)

For a fixed target s, let f(t,u)=[1+(exp(4lambda)-1)exp(t-s)]^(u/4), 0<=t<=s. If a jump removes h in [1,4], the ratio f(t,u-h)/f(t,u) is (1+a)^(-h/4) for a=(exp(4lambda)-1)exp(t-s). Convexity on h in [0,4] gives (1+a)^(-h/4)-1 <= (h/4)[(1+a)^(-1)-1]. Since the total rate times h is u, the generator term is at most -f u a/(4(1+a)), canceling the time derivative exactly. Thus f(t,U(t)) is a supermartingale, proving (11). Taking lambda=1/4 gives, with probability 1-n^(-20) after union bounds over the deterministic tests and integer times, simultaneously

    U(s) <= C(m alpha(s)+log n), 0<=s<=T.                  (12)

Monotonicity again bridges integer times. Choose the universal constant sufficiently large for the union bound.

For each test, the counting process of singleton deletions has unit jumps and intensity sum_{e live in test} b_e(s). Stop at the first violation of the uniform bounds (8), (9) or (12). By (10), (12), and g<=1, the compensator of the stopped singleton count over [0,T] is at most

    C[m n^(-2/5)+(log n)^2].

For a unit-jump counting process with compensator B, exp(C_t-(e-1)B_t) is a nonnegative supermartingale (the generator or predictable exponential formula gives this directly). Hence a deterministic bound on the compensator gives an exponentially small upper-tail probability once the count exceeds a sufficiently large multiple of that bound plus log n. Union bound over all tests, and combine with (8), (9), (12): with probability 1-O(n^(-20)), the process is good, no stop occurs, and its final leave L satisfies

    |N_L(v) intersect S| <= C[m p + m n^(-2/5)+(log n)^2]
                     for all tests.                        (13)

Using m<=n for the full stars and m<=2nr for S=N_R(x), (13) implies

    Delta(L)=o(nr),   |L|=o(n²r),
    max_{v,x}|N_L(v) intersect N_R(x)|=o(nr²).              (14)

Indeed p/r=n^(-1/100) and n^(-2/5)/r=n^(-3/50) both tend to zero, while nr² grows polynomially. All estimates are uniform for the fixed reserved host. In particular the leave is not assumed independent of R. The singleton deletion count itself is O(n^(8/5)) on the good event by summing full-star singleton bounds. Off the good event it is at most W, so its expectation is O(n^(8/5)).

## 8. Exact completion of every good outcome

First cover all pairs of L by triangles using two R edges each. For every e=uv in L, choose independently a uniform x in C_e=N_R(u) intersect N_R(v), and use triangle uvx. The list sizes lie in [d,4d], d=(1/2)nr², by (3). We prove that a choice exists with no repeated reserve pair.

For a fixed reserve pair ab in R, all candidate triangles using it have outside pair a y and choice b, where y in N_L(a) intersect N_R(b), or outside pair b y and choice a, where y in N_L(b) intersect N_R(a). Therefore by (14) the number of candidate choices using any given reserve pair is at most h=o(d). This counts the possible cross-role conflicts as well as collisions of choices at a common endpoint. A triangle choice uses two distinct reserve pairs. For each two distinct outside edges e,f and specific choices x in C_e, y in C_f whose reserve pairs conflict, take the bad event that these two choices occur. It has probability <=d^(-2). Each choice variable e belongs to at most |C_e|*2h=O(d h) such events. An event depends on only two independent variables, so its dependency degree is O(d h)=o(d²). The symmetric Lovasz local lemma applies for sufficiently large n (e*probability*(degree+1)<1). Thus all outside pairs can be covered, with edge-disjoint triangles. No triangles consume Y or A edges.

It remains to correct divisibility and absorb. The graph of currently uncovered pairs is A union X' with X' subset of X and Y subset of X'. We must make it triangle-divisible using only Y edges. The following explicit rooted gadget toggles parity at precisely two arbitrary roots. On distinct vertices 0,...,10, its five K4 blocks are

    {0,2,3,4}, {1,5,6,7}, {2,5,8,9}, {3,6,8,10}, {4,7,9,10}.

They are pair-disjoint, roots 0 and 1 are nonadjacent of degree 3, others have degree 6, and the union has 30 edges. These finite facts were already kernel checked in [ProperCompletion31.lean](../../kss-proper-linear-space-enumeration/sims/ProperCompletion31.lean), exact blob 5daf5d26b661049fbf34871c892d38d56f8fd6c0.

Inside any complete group (or the clique of representatives), we can perform this gadget for any list of disjoint root pairs. Use auxiliary vertices at most 100 times each. At any point at most 9/200 times the group size have reached this limit; used-edge degree at any point is at most 603, excluding prior root and auxiliary uses. Embed the nine auxiliary vertices greedily: at most six adjacency requirements from already placed vertices (no root-root edge required), each forbids at most 603 vertices due to prior deletions; exclude the bounded number already placed and saturated auxiliary vertices. All groups and the representatives clique have size tending to infinity, so choices exist. Within each group, pair odd nonrepresentative vertices; if their number is odd, pair the final one with the representative. This corrects every nonrepresentative, leaving its representative odd iff the original total parity in the group was odd. There are an even number of odd representatives by the handshaking lemma; pair them and perform the same gadgets in the representatives clique. The group edge sets and representatives edge set are disjoint, so the bounded-load argument applies separately. Each gadget removes a union of five K4s, with 30 edges and parity toggle only at the two roots. After these operations every uncovered vertex degree is even.

If the current number of uncovered edges has residue t in {0,1,2} modulo 3, select t edge-disjoint K5s inside one group, deleting their edges. Each has 10 edges and all degrees even. This is possible greedily in that group's clique minus bounded maximum used degree. If lambda5=0 use K11 instead: 55 edges, all degrees even, unit activity. Thus the remaining graph A union X'' is triangle-divisible. Since A is triangle-divisible, X'' subset X is itself triangle-divisible. Invoke the omni-absorber theorem to decompose A union X'' into triangles.

The selected M is retained in its entirety. All added blocks cover at most |F_res|+|L|=O(n²r) pairs, and are of sizes 3,4,5 (or 11 for the zero-five case). The completion is exact for every good outcome and all sufficiently large n, without restricting n modulo any integer.

## 9. Count good packings by labelled-path entropy

Let m_j be expected number of selected type-j cliques, s_j expected sum of their deletion times, b expected total singleton deletions, and J=int_0^T (T-s) E B(s) ds, where B(s)=sum_{e live} b_e(s). From Section 7,

    b=O(n^(8/5)), J<=Tb=O(n^(8/5)log n).

Exact marginal survival gives E live count=W alpha(s). The compensator identities are

    sum_j k_j m_j = W(1-p)-b,
    sum_j k_j s_j = W[1-(T+1)p]-bT+J.

Writing B_j(s)=theta_j (live count)-k_j (sum type-j rates)>=0 and b_j=int E B_j(s), sum b_j=b. In particular

    sum_j m_j+b = W(1-p) sum_j theta_j/k_j
                       + sum_j (1-1/k_j)b_j
                 >= W(1-p) sum_j theta_j/k_j.             (15)

The realized path can be described by M, the set S_del of singleton-deleted pairs, and one real time for each labelled selected clique or singleton. Relative to counting measure and product Lebesgue measure on labelled times, its density is the product of rates times exp(-integrated total intensity); sorting the labelled times gives a unique chronological path and introduces no factorial. Its entropy therefore is expected integrated intensity minus expected sum log rates. The integrals are finite: finite graph and time, bounded rates, and the function r log r extends continuously to zero. Since rate(E)<=theta_j w_E/a_j, w_E=1+O(r), and singleton rates <=1,

    H_path >= sum m_j+b+sum m_j log(D_j/theta_j)
                         -sum (k_j-1)s_j-O(Wr).

Use a reference probability with M distributed according to its actual marginal. Independently include each uncovered pair in S_del with probability b/(Wp+b); assign each selected tile an independent time with density exp(-s)/(1-p) on [0,T], and each singleton independent time with density exp(s-T)/(1-p). If b=0 choose S_del empty. These are normalized densities, and the reference may include infeasible orders but includes the support of the actual path. Expected number of uncovered pairs is Wp+b. Nonnegative relative entropy bounds actual path entropy by the reference cross entropy,

    H_path <= H(M) + E_del + sum s_j + J
                         + (sum m_j+b)log(1-p),
    E_del = (Wp+b) h(b/(Wp+b)) <= (Wp+b)log 2.

Here h is binary entropy, with continuous endpoint conventions. Add sum m_j log lambda_j to H(M). Because theta_j=lambda_j D_j q^k_j, log(D_j lambda_j/theta_j)=k_j tau, tau=-log q. Substituting the two compensator identities gives

    H(M)+sum m_j log lambda_j
      >= W(tau-1)+Wp[(T+1)-tau]+b(T-tau)+sum m_j+b
          -2J-E_del-(sum m_j+b)log(1-p)-O(Wr).

Since T-tau=(7/20-1/3)log n+O(1)>0 for large n, drop the nonnegative terms, and use (15). We obtain

    H(M)+E log weight(M)
      >= W F-O(Wp+bT+Wr)
      >= N F-O(n²r log n+n^(8/5)log n)
       = N F-O(n^(83/50)log n).                            (16)

The second inequality uses W=N-O(n²r) and F=O(log n). All weights lambda_j are fixed in positive compact boxes (omit forbidden type 5).

We now restrict to the good event G_good from Section 7. Its failure probability epsilon_n=O(n^-20). The support of M has size at most (1+n^5)^N, so its logarithm is O(n² log n), and the absolute log activity of any M is O(N). The entropy chain rule gives H(M)<=h(epsilon_n)+(1-epsilon_n)H(M|good)+epsilon_n H(M|bad); split the expected log activity in the same way. Hence the conditional entropy plus expected log activity on the good event is at least the RHS of (16) minus o(1) (or a weaker O(1) suffices). This handles the fact that the event refers to the path, not only to M. By the Gibbs variational inequality, the weighted sum of all extendable packings M is at least the exponential of (16). Equivalently, relative entropy of the conditional law against normalized weights proves this inequality.

For each good M choose one deterministic completion Q from Section 8. Each Q contains M and differs by at most O(n²r) added blocks. For fixed Q the number of possible preimages M is bounded by

    sum_{i<=C n²r} binom(N,i) <= exp(O(n²r log n)).

The activity ratio between M and Q lies between exp(-O(n²r)) and exp(O(n²r)), since all added blocks have bounded size and fixed positive activities (K11 has activity 1 in the zero-five case). Dividing the weighted lower sum by these factors proves

    log Z_prop >= N F-O(n^(83/50)log n).

This preimage argument counts complete proper designs, not just a high-probability subset of partial packings.

## 10. Upper pressure and explicit coefficient

The uniform residual-set tile-order entropy estimate in [independent review B](independent-review-b-agent31.md), Section 5, exact blob b4c250aa32f47eb6a69525e6f25ae20797542f7b, gives an upper bound for any fixed residual pair set of size V, with profile of 3-,4-,5-point tiles only. If y_j=k_j m_j/V, sum y_j=1, it is

    log weighted count <= V [sum_j (y_j/k_j)
         (log(lambda_j D_j/y_j)-(k_j-1)+e_j)] + O(log n),

where e3=O(n^-1/2), e4=O(n^-2/5), e5=O(n^-1/9) suffice, uniformly in the profile and residual set. For lambda5=0 omit it. No singleton term is needed; this is the same entropy argument restricted to all non-singleton profiles. For clarity the bound follows by revealing a uniformly ordered partition and root pairs: type entropy <=log multinomial; root entropy <=B log(V/B)+log B!; available alternatives at remaining fraction t have expected bounds D3 t²+O(1), D4 t^5+O(n)t³+O(1), D5 t^9+O(n²). They follow from the fact that a repeated true tile contains a triangle within the candidate, and the previous true tiles are a sample without replacement. Integrating log of the bounds over t in [0,1], with monotone Riemann sum error O(log n), gives log D_j-(k_j-1)+e_j; e_j estimates follow by splitting integral log(1+z/t^l) at z^(1/l). Subtract augmented order/root entropy and bound the multinomial by its entropy.

For phi(y) equal to the bracket without e_j, direct substitution yields

    F-phi(y)=sum_j [y_j log(y_j/x_j)-y_j+x_j]/k_j.

For e>=0, sup_{z>=0}[e z-(z log(z/x)-z+x)]=x(exp(e)-1). Thus the error in the maximal bracket is O(sum x_j e_j)=O(n^-2/5), since x5=O(n^-1/3); there are polynomially many profiles. The bound is uniform for V including empty residual sets.

For arbitrary disjoint large lines of sizes j>=6, apply this upper bound to their complement, then ignore incompatibility when summing over all subsets of possible large lines. The multiplicative excess is at most

    product_{j>=6} (1+exp(-k_j(F+O(n^-2/5))))^binom(n,j).

Since exp(-F-O(n^-2/5))=O(n^-1/3), the first j=6 term in the log upper bound is O(n), and successive terms have ratio <=n(C n^-1/3)^j/(j+1)=O(n^-1) for j>=6. Thus log Z_prop<=N F+O(n^(8/5)), stronger than the lower error.

To expand the saddle, write q=a n^-1/3(1+delta), delta=O(n^-1/3). With X3+X4=1, the saddle equation gives

    (3X3+6X4)delta = -lambda5 a^10 n^-1/3/6+O(n^-2/3).

In F the coefficient of -delta is 1+2X3+5X4=3X3+6X4. Substitution yields

    F=(log n)/3-log a-2X3/3-5X4/6
                    +lambda5 a^10 n^-1/3/60+O(n^-2/3).

Multiply by N=n²/2+O(n) to obtain (2). For unit activities X3=sqrt(3)-1, X4=2-sqrt(3); the constant reduces to log(c)/3. This proves the claimed exact proper-space result.

## 11. Status and review targets

This is a new complete analytic author-level companion. It upgrades the leading KSS candidate in strength but does not add another original question to the count. The original source/priority gate remains separate. It also removes the precise exact-zero obstruction in the near-proper theorem, rather than relying on a formal lambda2->0 limit. The earlier finite Lean parity certificate remains valid; the analytic argument, matrix estimates, and omni-absorber theorem are not fully Lean formalized.

For independent review, critical new points are: (i) exact L-infinity balancing using the block triangular perturbation; (ii) high fixed-order codegree moments and stopping at e-death in the martingale degree estimates; (iii) restricted-star leave bounds relative to a reserve that was fixed before, not independent of, the process; (iv) local-lemma conflicts in both possible roles of a reserve pair; (v) correcting parity of A union X' rather than blindly X', then using the fact A is itself divisible; (vi) conditional entropy on a path good event and counting preimages without a factorial mistake. The argument does not assert an exact limit for small-scale fluctuations or for the number of lines of a fixed size beyond the pressure consequences.
