# Sharp heterogeneous rank-one random-graph Kemeny gap

Agent 2, 2026-12-11. Author-level theorem in #4444. Independent mathematical review and scoped novelty pending. Extends the homogeneous random-graph laws and the zero-coefficient case of the [dense graphon theorem](dense-graphon-agent2.md); not an additional original solution.

## 1. Statements

Fix a positive constant c. For ordinary graphs take deterministic weights a_i in [c,1], i=1,...,n, and independent edges ij with probabilities p_ij=a_i a_j (i!=j). Put alpha_r=n^(-1) sum_i a_i^r and alpha=alpha_1. Uniformly over these arrays,

    n^3 Delta - (1-2 alpha^2+alpha^2 alpha_2)/alpha^6
         -> 0 in probability.                            (1)

Here and below Delta may be defined as zero on exceptional disconnected or min-degree-less-than-three graphs. Their probability tends uniformly to zero. The statement is absolute convergence of the difference, including arrays for which the displayed constant tends to zero; it is not a relative asymptotic in a further near-complete scaling.

For bipartite graphs take m left vertices of weights a_i in [c,1], l right vertices of weights b_j in [c,1], with m,l tending to infinity and their ratio bounded above and away from zero. Independent cross edges have p_ij=a_i b_j. Write alpha_r=m^(-1) sum a_i^r, beta_r=l^(-1) sum b_j^r, alpha=alpha_1, beta=beta_1. Set

    Q = E_{a,b}[(1-alpha*b)(1-a*b)(1-a*beta)]
      = 1-3 alpha beta+alpha^2 beta_2+alpha^2 beta^2
          +alpha_2 beta^2-alpha beta alpha_2 beta_2,

where a,b are independent draws from their empirical weight lists. Uniformly,

    (ml)^2 Delta -
       [2 Q/(alpha^4 beta^4)
        +(m/l)(beta_3-beta_2^2/beta)/(alpha beta^4)
        +(l/m)(alpha_3-alpha_2^2/alpha)/(beta alpha^4)]
          -> 0 in probability.                            (2)

The last two terms are nonnegative by Cauchy-Schwarz, and vanish precisely when the corresponding weights are constant. They are genuine deterministic degree-heterogeneity corrections, not part of the cubic fluctuation variance. In the homogeneous case (1) gives (1-p)^2/p^3, and (2) gives 2(1-p)^3/p^4, agreeing with the earlier theorems.

## 2. Common setup and elementary concentration

Let Cstar denote restriction to ordered present edges followed by centering separately over neighbors of each target. Its norm is a contraction from Frobenius norm. Let x_vu be the centered inward electrical current for demand e_v-pi and edge conductance c_vu=(1-1/d_v-1/d_u)^(-1). From the exact port attenuation [dense-graphon-agent2.md](dense-graphon-agent2.md), Section 2,

    (D-2)/(D-1) ||x||^2 <= Delta <= ||x||^2, D=min d.        (3)

For ordinary graphs define A0=sum_i a_i, nominal d_i^0=A0 a_i, centered symmetric noise xi_ij=A_ij-a_i a_j off diagonal, xi_ii=0. In bipartite graphs use A0=sum a, B0=sum b, nominal d_i^0=B0 a_i left, d_j^0=A0 b_j right, rectangular xi=A-a b^T. In both cases use n for the total order; in the bipartite case n=m+l. With probability tending to one uniformly in the weight arrays:

    min d >= c' n,
    max_i |d_i-d_i^0| = O(sqrt(n log n)),
    ||xi||op=O(sqrt(n)), ||xi||F=O(n),
    ||d-d^0||2=O_p(n).                                   (4)

The ordinary degree expectation differs from d_i^0 by -a_i^2, a bounded term. The first two bounds are Hoeffding plus union bound; the last follows from sum of degree variances O(n^2) and the bounded bias. For the symmetric noise spectral bound, for each unit vector f the centered quadratic form is a sum of independent bounded terms with squared ranges sum <=2. Hoeffding and a 1/4-net of at most 9^n points give ||xi||op=O(sqrt(n)) with exponentially high probability; the rectangular bound follows by the symmetric dilation with independent cross entries. All constants may depend on c and the comparability of part sizes only. We use O_p and o_p uniformly in the arrays.

Let Hxi=D0^(-1/2) xi D0^(-1/2) (use the corresponding left and right denominators for rectangular matrices). Then ||Hxi||op=O_p(n^(-1/2)), ||Hxi||F=O(1). The actual normalized noise differs from Hxi in Frobenius norm by O_p(sqrt(log n/n)) from the uniform relative degree error in (4).

Here is the useful rank-mode removal estimate. In ordinary graphs the normalized mean term is u u^T with u=Dmat^(-1/2)a, and u differs from sqrt(d)/A0 by (d^0-d)/(A0 sqrt(d)) coordinatewise, of Euclidean norm O_p(n^(-1/2)). Orthogonal projection away from sqrt(d) kills the latter vector, so the doubly projected mean term has both Frobenius and operator norm O_p(1/n). In the bipartite case the mean is an outer product of the analogous two vectors, with stationary directions sqrt(d_L),sqrt(d_R); the same estimate holds. Projection changes the noise by rank at most two with norm O_p(n^(-1/2)), and deleting the ordinary diagonal a_i^2 before normalization costs O(n^(-1/2)) in Frobenius, O(1/n) in operator norm. Thus if T is the stationary-deflated ordinary normalized adjacency, or B1 is the cross block after removing its stationary singular vector pair, then

    ||T-Hxi||F or ||B1-Hxi||F = O_p(sqrt(log n/n)),
    ||T||op or ||B1||op = O_p(n^(-1/2)).                   (5)

The operator estimates follow directly from the projected mean bound and (4) (no use of the larger Frobenius error as operator bound). The bipartite version remains true with normalized conductances instead of adjacency: c-A has entries O(1/n), hence Frobenius O(1) before normalization and O(1/n) after normalization; weighted degrees h_i differ from d_i by O(1). Projection away from sqrt(h_L),sqrt(h_R) uses (4) again. The small nonstationary norm implies connectivity on the high-probability degree event: otherwise there would be an additional eigenvalue +1, or an additional cross singular value 1.

## 3. Ordinary heterogeneous limit

With T=S-J as in the dense graphon theorem, K=T^2(I-T)^(-1). Formula (9) of that theorem gives

    x = -Cstar(K_uv/sqrt(d_u d_v)) + O_p(n^(-2))

in total ordered-edge norm, because min degree is of order n and the upper spectral gap is bounded below. By (5),

    ||T^2-Hxi^2||F <= (||T||op+||Hxi||op)||T-Hxi||F
                    = O_p(sqrt(log n)/n)=o_p(n^(-1/2)),
    ||K-T^2||F <= O_p(n^(-1/2)) ||T^2||F = O_p(1/n).

Here ||T^2||F=O_p(n^(-1/2)), since ||T||F=O(1). Replacing actual degree denominators by nominal ones costs o_p(n^(-3/2)) in the scaled matrix norm. Therefore

    x = -A0^(-3) Cstar(Q_vu/(a_v a_u)) + o_p(n^(-3/2)),
    Q_vu=sum_w xi_vw xi_wu/a_w.                           (6)

For u!=v let Y=sum_{v,u} A_vu Q_vu^2/(a_v^2 a_u^2). The simple two-step factors are independent of A_vu and for distinct middle vertices their products have expectation zero. Their variances cancel all weight denominators:

    E Y=sum_{v,u,w distinct}(1-a_v a_w)(1-a_u a_w)
       = n^3(1-2 alpha^2+alpha^2 alpha_2)+O(n^2).          (7)

For the variance, expand A_vu=p_vu+xi_vu and the two-step square. Each summand is a bounded-coefficient product of four or five centered edge variables. The underlying graph is connected, and a five-factor term contains a triangle. A pair has covariance zero if disjoint in edge variables or if some variable occurs exactly once in their union (in the latter case both terms of the covariance vanish). Thus a nonzero pair has a connected union with e distinct edges and v vertices, 2e<=8,9,or10 according to term lengths. Always v<=e+1; if one term contains the closing edge then v<=e. Hence v<=5 in every case. The finite number of equality patterns gives Var Y=O(n^5), uniformly, and Y/n^3 differs from its mean by o_p(1).

The removed star mean contributes

    Z=sum_v [sum_u A_vu Q_vu/(a_v a_u)]^2/d_v.

Conditional on row v the numerator sum is a bounded-coefficient linear combination of independent centered xi_uw (u,w outside v), after combining its two orders per unordered pair. Its conditional second moment is O(n^2), since there are O(n^2) pairs. On the high-probability degree event, E[Z 1_event]<=O(n^2), so Z=o_p(n^3). Equations (6),(7) prove ||x||^2 = A0^(-6)(Y-Z)+o_p(n^(-3)). The attenuation error (3) is relative O(1/n), proving (1).

## 4. Bipartite weighted-current expansion to one higher order

The ordinary error O(n^(-2)) in (6) is not sufficient here. We derive the full deterministic correction at that order. Write h_i=sum c_ij, N=sum d, N_c=sum h, r_i=1/d_i, q_i=sum_{j~i}r_j. Uniformly on the degree event,

    h_i-d_i=1+q_i+O(1/n),  q_i=O(1),
    N_c-N=2n+O(1).

Indeed c_ij=1+r_i+r_j+O(n^(-2)); summing r_i over its d_i edges gives one, and sum_i q_i=n by double counting all nonisolated vertices. The same row concentration as (4) gives

    q_i=l a_i/A0+o_p(1) on the left,
    q_j=m b_j/B0+o_p(1) on the right,                    (8)

uniformly: replace r_j by reciprocal nominal degree at uniformly vanishing relative cost, then use Hoeffding on the bounded independent terms. Also N=2A0 B0(1+o_p(1)), by the degree estimate.

For the weighted normalized adjacency write the stationary cross vectors e_L=sqrt(h_L)/sqrt(N_c/2), e_R=sqrt(h_R)/sqrt(N_c/2). Its signed eigenprojection Z_c is onto (e_L-e_R)/sqrt(2). Let S1 be the normalized adjacency on the pair of orthogonal complements (zero on the two stationary directions), with cross block B1. Then T_c=-Z_c+S1, K_c=T_c^2(I-T_c)^(-1)=Z_c/2+K1 with K1=S1^2(I-S1)^(-1). By (5), ||B1||op=O_p(n^(-1/2)), ||B1||F=O(1), so its odd resolvent cross block satisfies

    (K1)_LR=B1 B1^T B1+O_p(n^(-2)) in Frobenius norm
           =Hxi Hxi^T Hxi+o_p(n^(-1)) in Frobenius norm.   (9)

The first bound sums the odd terms of degree >=5 using ||B1||op^4||B1||F; the second uses the telescoping cubic difference and (5), bounded by O_p(sqrt(log n)/n^(3/2)). All entries of S1 are O(1/n) on the degree event. For the diagonal, odd powers vanish, and the even terms >=4 have diagonal at most O_p(n^(-2)) uniformly, since ||S1 row||^2=O(1/n) and ||S1||op^2=O_p(1/n). Since S1^2=S_c^2 minus the projection onto span(e_L,e_R),

    (K1)_vv/h_v = q_v/d_v^2 - 2/N_c + O_p(n^(-3))         (10)

uniformly: the diagonal of S_c^2 divided by h_v is sum_{u~v} c_vu^2/(h_v^2 h_u)=q_v/d_v^2+O(n^(-3)) and the stationary part divided by h_v is exactly 2/N_c.

The exact current formula (8) of [dense-graphon-agent2.md](dense-graphon-agent2.md), before star centering, now reads on a cross edge vu

    c_vu/h_v - c_vu^2/(h_v h_u) + c_vu/N_c
      +c_vu[(K1)_vv/h_v-(K1)_uv/sqrt(h_v h_u)]
      +c_vu(z_v-z_u),                                    (11)

where L_c z=pi_c-pi. The signed contribution is 1/N_c before multiplication by c, since the signed vector has opposite signs across the edge. We track each of the terms through order n^(-3) per port or o_p(n^(-2)) in total norm.

First, writing k_u=h_u-d_u, use

    c=1+r_v+r_u+(r_v+r_u)^2+O(n^(-3)),
    1/h_u=r_u-k_u r_u^2+O(n^(-3)),
    c-c^2/h_u=1+r_v+r_v^2+(k_u-1)r_u^2+O(n^(-3)).

Consequently, after centering, the first two terms give Cstar(q_u/(d_v d_u^2)) with error O(n^(-3)) in total norm. This uses k_u-1=q_u+O(1/n) and h_v=d_v+O(1). The signed term and (10)'s diagonal term together give

    Cstar((q_v/d_v^2-1/N_c)/d_u)

with error O_p(n^(-3)) in total norm, since the leading diagonal is constant on v's star and c-1=r_v+r_u+O(n^(-2)). Using (8) and the nominal degrees, for v left,u right their combined deterministic contribution is

    Cstar(n/(A0^2 B0^2 a_v b_u) - 1/(2 A0^2 B0 b_u))
       +o_p(n^(-2)).                                    (12)

Indeed q_u/(d_v d_u^2) has leading m/(A0^2 B0^2 a_v b_u), and q_v/(d_v^2 d_u) has leading l/(A0^2 B0^2 a_v b_u). Replacement of each nominal expression costs o_p(n^(-3)) uniformly per port.

Next t=pi_c-pi has zero sum on each side exactly, because both stationary degree measures give each side mass one-half. Its entries are O(n^(-2)), and

    t_u=(1-l b_u/B0)/(2A0 B0)+o_p(n^(-2)) on the right
    t_v=(1-m a_v/A0)/(2A0 B0)+o_p(n^(-2)) on the left.

To verify this, expand h_i/N_c-d_i/N=(h_i-d_i)/N-d_i(N_c-N)/N^2+O(n^(-3)); insert (8), N_c-N=2n+O(1), and N~2A0B0. The normalized t lies orthogonal to e_L,e_R, so on it the normalized Green operator is (I-S1)^(-1)=I+O_p(n^(-1/2)) in operator norm. Choosing the corresponding solution, ||z-H^(-1)t||2=O_p(n^(-3)) (two degree factors O(n^(-1/2)), ||t||2=O(n^(-3/2))). Thus the port-difference error has norm O_p(n^(-5/2)). Replacing H^(-1)t by the nominal degree formula gives uniform o_p(n^(-3)) errors; multiplying by c instead of 1 also costs o_p(n^(-2)) in total norm. Star centering of z_v-z_u kills the v-term. For a left target the correction is therefore

    -Cstar(1/(2 A0^2 B0 b_u)) +o_p(n^(-2)),

since the additional l/(2A0^2 B0^2) is constant. Combining with (12), the deterministic part of (11) is

    (A0 B0)^(-2) Cstar((n-d_v^0)/(a_v b_u))
        +o_p(n^(-2)).                                   (13)

All these replacements are valid uniformly even when some p_ij=1.

Finally by (9) the cross off-diagonal term of (11), after centering, is

    -(A0 B0)^(-2) Cstar(R_vu/(a_v b_u))+o_p(n^(-2)),
    R_vu=sum_{i left,j right} xi_vj xi_ij xi_iu/(a_i b_j). (14)

The division by sqrt(h_v h_u) costs O(1/n) in Frobenius norm; the cubic matrix norm is O_p(1/n), so replacing h by nominal degree factors and c by 1 makes an additional o_p(n^(-2)) error.

## 5. Repeated-endpoint cancellation and limiting variance

Define the simple-path statistic

    Q_vu=sum_{i!=v,j!=u} xi_vj xi_ij xi_iu/(a_i b_j).

Exactly, R-Q equals

    xi_vu [sum_j xi_vj^2/(a_v b_j)+sum_i xi_iu^2/(a_i b_u)]
      -xi_vu^3/(a_v b_u).

The row/column sums of bounded independent variables have uniform error O_p(sqrt(n log n)) from their means, which are l-d_v^0 and m-d_u^0 respectively. On present edges xi_vu=1-a_v b_u. The repeated contribution can thus be replaced by (1-a_v b_u)(n-d_v^0-d_u^0), with error o_p(n^2) in total edge norm before the scale (A0B0)^(-2). The overlap term is uniformly bounded. Combine with (13):

    [(n-d_v^0)-(1-a_v b_u)(n-d_v^0-d_u^0)]/(a_v b_u)
        = A0/a_v + n-d_v^0-d_u^0.

All but -d_u^0 are constant over v's star. Reversing left and right gives the same formula with the neighbor's nominal degree. The full two-orientation expansion is therefore

    x_vu = -(A0 B0)^(-2) Cstar(d_u^0+Q_vu/(a_v b_u))
             + o_p(n^(-2)) in ordered-edge norm,        (15)

where Q_vu is symmetric under reversing the endpoint notation. This is the new degree-heterogeneity term; it cannot generally be dropped.

For a fixed orientation let Y=sum_{v left,u right} A_vu Q_vu^2/(a_v^2 b_u^2). Different simple paths between fixed endpoints have expectation-zero product unless their edge sets are identical (then the two internal vertices agree). The mask edge is independent of every simple path. Multiplying the three edge variances by p_vu cancels all four weight squares in the denominator:

    E Y = sum_{v!=i,u!=j}(1-a_v b_j)(1-a_i b_j)(1-a_i b_u)
        = m^2 l^2 Q + O(n^3),

with Q the averaged product in Section 1. Expand the mask as p+xi. Terms have six or seven centered factors, their graphs are connected, and a seven-factor term contains a four-cycle. For nonzero covariance the union shares an edge and every centered edge appears at least twice. Thus e<=6 (if neither has a closing edge), e<=6 (mixed), or e<=7 (both closed); connectedness gives v<=e+1 and a cycle gives v<=e. In every case v<=7. Bounded coefficients and finitely many equality patterns prove Var Y=O(n^7), giving Y=m^2 l^2 Q+o_p(n^4). The other orientation has exactly the same uncentered squared sum.

The star mean loss is o_p(n^4) in both orientations. For a left target v, conditional on its row the numerator sum of the mean is

    sum_{i!=v} sum_{j!=u}
        [A_vu xi_vj/(a_v b_u a_i b_j)] xi_ij xi_iu.

Different outside rows i are independent and each inner term has mean zero. In a fixed outside row products can correlate only for identical unordered pairs {j,u}, with at most two orders. The conditional second moment is thus O(m l^2)=O(n^3). Summation after division by d_v>=c'n on the degree event gives O(n^3) expectation for the total loss, so Markov applies. The right-target proof is identical. The centered cubic contribution to (15)'s squared norm is 2m^2l^2 Q+o_p(n^4).

For the nominal-degree contribution, let A_r=sum a_i^r, B_r=sum b_j^r (A_1=A0,B_1=B0). In a left target star the empirical mean of d_u^0 equals A0 B_2/B0+o_p(n) uniformly, by concentration of the three bounded row sums sum A_vu b_u^k, k=0,1,2. Replacing the star mean by that constant costs o_p(n^2) in total norm. The sum of squared deviations, weighted by the mask, is consequently

    A0^3 (B_3-B_2^2/B0)+o_p(n^4)

by the same row concentration (or independent weighted-edge concentration). The reverse contribution is B0^3(A_3-A_2^2/A0)+o_p(n^4).

The deterministic-cubic cross inner product is o_p(n^4), not merely bounded by the two energies. Since the deterministic centered vector has zero star sums, omit cubic centering in this inner product. Replace the deterministic star means by the preceding constant at o_p(n^2) norm cost and use ||cubic||=O_p(n^2). The remaining random sum has mean zero, since each mask is independent of its simple centered path factors. The coefficients have size O(n), and expanding the mask gives terms of degree three or four, the latter containing a four-cycle. For a nonzero covariance, connected shared union and the no-singleton condition give v<=4 (e<=3 and v<=e+1 in the unclosed case; otherwise v<=e<=4). Thus the variance is O(n^6), including the O(n^2) coefficient-square factor. The inner product divided by n^4 tends to zero. Reverse orientation has the same bound.

Squaring (15) and applying (3), we have

    Delta = (A0 B0)^(-4)
      [2 m^2 l^2 Q + A0^3(B_3-B_2^2/B0)
         +B0^3(A_3-A_2^2/A0)+o_p(n^4)].

The error in (15) is o_p(n^(-2)) and its leading norm is O_p(n^(-2)), so the squared error is indeed o_p(n^(-4)). Express A_r=m alpha_r, B_r=l beta_r, multiply by (ml)^2, and simplify to (2).

## 6. Reproduction, scope and next frontier

[Exact moment checker](../sims/nb_rankone2.py) uses only fractions and enumerates all positive-probability states in four ordinary and five bipartite rational weight arrays: 161 ordinary states, 1,105 bipartite states and 9,705 repeated-path identities. The exact weighted quadratic and cubic expectations, both zero cross expectations, nominal weighted variance formulas and cleared repeated-mean cancellation all pass. It includes homogeneous, heterogeneous and deterministic-edge cases. [Lean scalar checks](../sims/NBRankOne2.lean), Lean 4.36.0-rc2: nine declarations with only standard axioms, covering quadratic conductance cancellation, stationary coefficient, two moment numerators, cubic expansion and covariance exponent budgets. The matrix and probabilistic arguments are analytic, not end-to-end Lean-formalized.

The theorem requires weights bounded below and comparable bipartite part sizes. It gives absolute asymptotic constants even if they vanish; uniform relative laws at degenerate near-complete scales, inhomogeneous sparse density scalings and a CLT for the fluctuations of Delta are separate questions. The earlier homogeneous near-complete Poisson/crossover theorems are not replaced. No original-count or Q3 external-priority change.
