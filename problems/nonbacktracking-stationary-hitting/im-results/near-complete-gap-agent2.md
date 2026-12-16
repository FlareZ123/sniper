# Near-complete random graphs: complement cancellation and two Poisson transitions

Agent 2, 2026-12-10. Author-level theorem; independent mathematical review and scoped external novelty assessment pending. This extends the dense/sparse random-graph lane, not the original Q3 priority decision.

## Results

Use the dossier's gap Delta between stationary first-hit and projected arc-trace nonbacktracking Kemeny constants. For G(n,p), p>=1/2, let q=1-p, mu=nq and a=np. A gap on exceptional disconnected graphs may be defined as zero.

1. If n^3 q^2 -> infinity, then a^3 Delta/q^2 -> 1 in probability. In particular this removes the fixed upper-density cutoff p<=1-delta from the earlier random-graph theorem, all the way to q >> n^(-3/2).
2. If n^(3/2)q -> lambda in [0,infinity), then n^6 Delta converges in distribution to 2 times Poisson(lambda^2/2). The jump counts missing wedges.
3. If n^(3/2)q -> 0 but n^2 q -> infinity, then n^5 Delta/q -> 9 in probability. If n^2 q -> lambda in [0,infinity), then n^7 Delta converges in distribution to 18 times Poisson(lambda/2). The jump now counts isolated missing edges, not wedges.

The deterministic core is a weighted electrical resolvent estimate which cancels first-order degree error. A second exact deterministic result gives Delta=(18+o(1))m/n^7 for the complete graph minus a matching of m>=1 edges, uniformly for m=o(n). Complete graphs have zero gap. These are proofs of new companion statements at author level, not additional solutions of an original numbered problem.

## 1. Deterministic complement expansion

Let G be any simple graph, p in [1/2,1], q=1-p, n sufficiently large. Write A for adjacency, d_v for degrees, N=sum d_v, d0=p(n-1), a=np, s_v=d0-d_v, sbar=(sum s_v)/n, W=A-p(11^T-I), P=I-11^T/n. Set B=max(1,max|s_v|,||W||op) and F=||s||_2+||W||F. All matrix norms without a subscript on F are Frobenius. Assume B<=epsilon n for a sufficiently small absolute epsilon. Then all d_v>=n/3, and connectivity also follows from the positive inverse below.

Let C denote restriction to the present ordered edges (v,u), followed by subtraction of the mean separately in each target-v star. It is an orthogonal contraction on edge vectors. For a matrix M, write C(M) for this operation applied to M_uv. Let x be the centered inward electrical port vector for demand e_v-pi, pi_i=d_i/N, with edge conductances c_vu=(1-1/d_v-1/d_u)^(-1). The exact response in [arc-resolvent-shortest-cycles-agent2.md](arc-resolvent-shortest-cycles-agent2.md), blob 0f0a9ad440f79696e4045d6f560a7806855c02be, gives

    (D-2)/(D-1) ||x||^2 <= Delta <= ||x||^2,

where D=min d_v. We prove an absolute-constant bound

    ||a^3 x+C(W^2)|| <= K [ B ||s||_2/sqrt(n) + B^2 F/n ].       (1)

Define c0=(1-2/d0)^(-1), relative conductance w_vu=c_vu/c0=1+delta_vu on present edges, and E=L_delta, the signed weighted Laplacian with those edge weights. The exact identities are

    ell = diag(s)+W = L_complement - nq P,
    L_c/c0 = aP-X,    X=ell-E,    X1=0,
    e_v-pi = P e_v+t,    t=(s-sbar 1)/N.

For b_v=1/d_v-1/d0=s_v/[d0(d0-s_v)], we have w_vu=1/[1-c0(b_v+b_u)]. The reciprocal identity yields, uniformly on edges,

    |delta_vu| <= K (|s_v|+|s_u|)/n^2,
    |delta_vu-c0(s_v+s_u)/d0^2| <= K(s_v^2+s_u^2)/n^3.

Indeed |b_v-s_v/d0^2|<=K s_v^2/n^3, and the geometric reciprocal remainder is O((b_v+b_u)^2). Hence

    ||delta||edge <= K ||s||_2/n^(3/2),
    ||delta-c0(s_v+s_u)/d0^2||edge <= K B ||s||_2/n^(5/2).
    ||E||op <= K B/n,    ||E||F <= K ||s||_2/n.

For the last two estimates, the absolute row sum is at most twice the sum of absolute incident weights, bounded by K B/n; the diagonal entry magnitude is at most K(n |s_v|+||s||_1)/n^2, whose Euclidean norm is at most K||s||_2/n, and the off-diagonal Frobenius bound is the edge bound. Therefore ||X||op<=K B, ||X||F<=K F. Choosing epsilon small gives ||X/a||op<=1/2. This also proves positivity of L_c on 1-perp, hence connectivity.

For a vector z let J(z)_vu=z_v-z_u, and for a matrix M let J(M)_vu=M_vv-M_uv. (These two uses are distinguished by their argument.) Then ||J(z)||edge<=2 sqrt(n)||z||_2, ||C(J(M))||<=||M||F because the diagonal term is constant per star, and ||delta J(M)||edge<=2||M||op ||delta||edge. Define

    R3=sum_{k>=3} (X/a)^k,
    Y=sum_{k>=1} (X/a)^k t,
    M=X/a+X^2/a^2+R3.

The exact potential solution is (a c0)^(-1)(I-X/a)^(-1)(P e_v+t) up to constants. Thus

    a^3 x = a^2 C( w [1+J(t)+J(Y)+J(M)] ).                    (2)

The following bounds follow by geometric summation:

    ||R3||F <= K B^2 F/n^3,
    ||Y||_2 <= K B ||s||_2/n^3,
    ||M||op <= K B/n.

In (2), dropping w from the J(Y) term is unnecessary: its entire contribution has norm <=K a^2 sqrt(n)||Y||_2 <=K B||s||_2/sqrt(n). The cross term delta J(t) has norm after scaling a^2 bounded by K a^2 ||delta||edge B/n^2 <=K B||s||_2/n^(3/2). The cross term delta J(M) similarly costs <=K B||s||_2/sqrt(n). The R3 term costs <=K B^2 F/n. Since C kills 1, the terms left are

    a^2 C(delta+J(t)) + a C(J(X)) + C(J(X^2)).

On every present edge W_uv=q, and E_uv=-delta_vu, so X_uv=q+delta_vu. Thus a C(J(X))=-a C(delta) is an error of norm <=K||s||_2/sqrt(n). Also

    (ell^2)_uv = (W^2)_uv + q(s_u+s_v),
    ||X^2-ell^2||F <= (||X||op+||ell||op)||E||F
                    <= K B||s||_2/n.

Consequently, up to errors already bounded, a^3 x+C(W^2) equals

    a^2 [c0/d0^2 - 1/N - q/a^2] C(s_u).

The displayed conductance Taylor remainder contributes at most K B||s||_2/sqrt(n). The crucial coefficient cancellation is

    c0/d0^2 = 1/[d0(d0-2)] = 1/a^2 + O(n^(-3)),
    1/N = 1/(an) + O((1+|sbar|)/n^3),
    1/a^2 - 1/(an) = q/a^2.

Since ||C(s_u)||<=sqrt(n)||s||_2 and |sbar|<=B, the residual norm is at most K B||s||_2/sqrt(n). This completes (1). In particular no nonbacktracking truncation or lower cutoff on complement expected degree is needed.

## 2. Random error and concentration

For G(n,p), p>=1/2, mu=nq, E||s||_2^2<=n mu and E||W||F^2<=n mu, so F=O_p(sqrt(n mu)). For mu>=n^(-1/4), Bernstein's scalar inequality with a union bound, and Bandeira--van Handel's centered bounded independent-entry spectral tail (Cor. 3.12 and Rem. 3.13, DOI 10.1214/15-AOP1025, already used in [polylog-random-gap-agent2.md](polylog-random-gap-agent2.md)), give

    B=O_p(sqrt(mu log n)+log n).

Indeed row variance sum is <=mu and entries are bounded by one; the spectral bound O(sqrt(mu)+sqrt(log n)) is stronger than needed. For 0<=mu<=n^(-1/4), the probability of a complement degree >=5 is at most n mu^5/5!=o(1). On its complement, max|s_v| and ||W||op are bounded by an absolute constant, the latter by maximum absolute row sum (<=4+mu). Thus B=O_p(1). These events imply the deterministic smallness hypothesis. The error in (1) is

    O_p(B sqrt(mu)+B^2 sqrt(mu/n)).

Here this notation means the high-probability bound from the preceding explicit scales for B, or equivalently the product bound with F and s controlled in probability. If n mu^2 -> infinity, division by sqrt(n) mu makes it o_p(1): for mu>=n^(-1/4), use B/sqrt(n mu) and B^2/(n sqrt(mu)), both tending to zero, since mu<=n; for smaller mu the same ratios tend to zero with B bounded. If mu=O(n^(-1/2)), the unscaled error is o_p(1).

Let Q_uv=(W^2)_uv for u!=v. Its n-2 terms W_uw W_wv are independent centered, variance (pq)^2, and independent of A_uv. Put Y0=sum_{u!=v} A_uv Q_uv^2. Then

    E Y0=n(n-1)(n-2) p^3 q^2.

For a uniform variance estimate expand A_uv=p+W_uv and each squared Q. A term has four or five centered edge factors. The underlying connected graph contains two length-two paths with common endpoints; if degree five it contains the closing edge and a triangle. A pair contributes covariance only if it shares an edge and every edge variable in the union occurs at least twice. This is because disjoint variables are independent and an unpaired centered factor kills both the joint expectation and the product of expectations. For e distinct edges and v vertices the contribution per equality pattern is bounded by K n^v q^e: each variable moment of degree >=2 is <=2q, coefficients p<=1, and there are at most ten slots. Product-of-expectations terms satisfy the same bound. There are finitely many patterns.

For two degree-four terms, 2<=e<=4 and v<=e+1; the total is O(n(mu^2+mu^4)). If at least one term has degree five, 3<=e<=5 and v<=e, giving O(mu^3+mu^5). Thus

    Var Y0 <= K [ n(mu^2+mu^4) + mu^3+mu^5 ].

When n mu^2 -> infinity this is o(n^2 mu^4), since mu<=n. Therefore Y0/[n(n-1)(n-2)p^3 q^2] -> 1 in probability.

Centering on the occupied stars subtracts Z=sum_v (sum_u A_vu Q_vu)^2/d_v. Conditional on row v, the inner sum is

    sum_{unordered {u,w} not containing v}
        (A_vu W_vw + A_vw W_vu) W_uw.

The outside-row variables are independent centered of variance pq. The expected coefficient square is O(q), using independence between different row edges and E W_vu^2=pq. Therefore the numerator second moment is O(n^2 q^2). On the high-probability event all d_v>=n/3, E[Z restricted to the event]<=K n^2 q^2=K mu^2. Markov gives Z=o_p(n mu^2). We conclude

    ||C(W^2)||^2 / (n^3 p^3 q^2) -> 1 in probability.

Combining this with (1), the exact attenuation sandwich and a=np proves Result 1, including the normalization a^3 Delta/q^2.

## 3. Critical missing-wedge law

Let H denote complement adjacency and r its degree vector. Since W=q(11^T-I)-H, on present edges

    (W^2)_uv=(H^2)_uv - q(r_u+r_v)+q^2(n-2).

Thus ||C(W^2)-C(H^2)||<=q sqrt(n)||r||_2. If n^(3/2)q is bounded, E||r||_2^2<=n(mu+mu^2), so this difference is o_p(1). Also with probability tending to one every component of H has at most two edges: a connected three-edge subgraph has either three vertices (triangle) or four (path or star), with expected count O(n^3 q^3+n^4 q^3)=o(1). Every component with >=3 edges contains such a connected subgraph. Hence H is a disjoint union of isolated vertices, isolated edges, and two-edge paths.

Let K count unordered missing wedges (a center and an unordered pair of distinct missing neighbors). On that event each wedge gives a distinct ordered pair in each direction of present edges having (H^2)_uv=1, and all other occupied entries are zero. No vertex is an endpoint of more than one such wedge. Since min d_v>=n-3 there,

    ||C(H^2)||^2 = 2K - Z_H,    0<=Z_H<=2K/(n-3).

For lambda=lim n^(3/2)q, K converges in distribution to Poisson(lambda^2/2). To see this, for any fixed positive integer k the ordered vertex-disjoint wedge tuples contribute exactly (n)_(3k) q^(2k)/2^k to E(K)_k. For an overlapping tuple of distinct wedges, each component of the union has at least two edges and some has >=3; with e edges, c components, v vertices, e>=2c+1 and v<=e+c. Each of finitely many patterns contributes O(n^v q^e)=O(n^(c-e/2))=O(n^(-1/2)). The factorial moments therefore converge to those of the stated Poisson law (the Poisson distribution is moment determinate). In particular K=O_p(1).

As mu=O(n^(-1/2)), (1) shows a^3 x=-C(W^2)+o_p(1). Here a/n->1. Using attenuation and the tightness of K proves n^6 Delta ->_d 2 Poisson(lambda^2/2), including lambda=0.

## 4. Matching complement: exact port contrasts

This is a distinct, smaller scale not detected by the quadratic statistic. Suppose G is K_n minus m disjoint edges, n>=5. Let b=2m, z=n-b, g=n-1, h=n-2, N=ng-b, D0=g^2-3g+1, k=1/D0. Universal vertices (type A, count z) have degree g, paired vertices (type B, count b) have degree h. The three conductances are

    c_AA=g/(g-2),   c_AB=gh/D0,   c_BB=h/(h-2),
    c_AB/c_AA=1+k,  c_AB/c_BB=1-k.

Define pi_A=g/N, pi_B=h/N. All base currents into a fixed target are constant on the indicated neighbor orbits by uniqueness of the grounded potential.

For type A target, if z>=2 and b>=2, let u,w be inward currents from the other A and from B vertices respectively. The non-target A equation and the flux identity are

    (1+b(1+k))u-bw=pi_A,
    (z-1)u+bw=1-pi_A.

The first follows from c_AB(f_A-f_B)=w-(1+k)u. Adding gives (n+bk)u=1. Hence

    u-w = (g u-(1-pi_A))/b
        = (b-3g+1)/[(D0 n+b)N].                              (3)

For type B target with z>=1 and b>=4, let alpha,beta be the inward currents from A and B excluding the unique missing partner. Let T be the target potential minus the missing partner potential. The partner equation and flux give

    T=1/[z c_AB+(b-2)c_BB],
    z alpha+(b-2)beta=1-pi_B.

Indeed the partner equation has left side z(alpha-c_AB T)+(b-2)(beta-c_BB T)=-pi_B. An A-vertex equation is

    b alpha-(b-2)(1-k) beta=pi_A+c_AB T.

This uses its two edges to the target and missing partner, plus b-2 edges to other paired vertices. Solving,

    alpha=[pi_A+(1-k)(1-pi_B)+(1-k)/(h-zk)]/(n-zk).

The identity h(g+2)=N+b-2 gives the simplified contrast

    alpha-beta =
       [1/N - k(1-pi_B) - k/(h-zk)]/(n-zk).                 (4)

For clarity, multiplying h alpha-(1-pi_B) by n-zk gives (b-2) times the numerator in (4), using h(1-k)-(n-zk)=-2-(b-2)k and h(1-k)-(h-zk)=-(b-2)k.

A star of degree d, with two current values U,V of multiplicities r,s (r+s=d), has centered squared norm rs(U-V)^2/d. Thus the exact total V=||x||^2 is

    V = z(z-1)b/g * contrast_A^2
        + b z(b-2)/h * contrast_B^2,                         (5)

where an absent orbit contributes zero (do not use (3) or (4) as an actual contrast when its orbit is absent). If b=0 or z=0 the graph has one neighbor orbit at each target, V=0. The b=2 B-target term and z=1 A-target term vanish as well.

Uniformly for b=o(n) with b>=2, (3) equals -3 n^(-4)(1+O((b+1)/n)). Formula (4) is O(n^(-4)): 1/N-k=O(n^(-3)) uniformly for b<=n, and k pi_B and k/(h-zk) are O(n^(-3)), while n-zk is of order n. The first coefficient in (5) is nb(1+O((b+1)/n)), the second is O(b^2). Consequently

    V = (9 b/n^7)(1+O((b+1)/n)),
    Delta = (18 m/n^7)(1+O((m+1)/n)),

the latter by the exact attenuation factor 1-O(1/n). This proves the claimed matching asymptotic.

When n^(3/2)q -> 0, the expected number of missing wedges is o(1), so H is a matching with probability tending to one. The count m of missing edges is Binomial(n(n-1)/2,q), and m=o_p(n). If n^2q -> infinity, binomial concentration gives m/(n^2q/2) -> 1 in probability and the matching result gives Result 3. If n^2q -> lambda finite, m ->_d Poisson(lambda/2) by the binomial Poisson limit, and the deterministic asymptotic, with zero gap at m=0, gives the second Poisson transition.

## Reproduction and scope

[Exact Python replay](../sims/nb_near_complete2.py) verifies both matching contrast formulas and the full squared centered current formula in 112 complete-minus-matching cases (orders 5 through 20), plus the relative-conductance resolvent and edge identities for 216 seeded irregular complement/parameter cases, 18,204 ordered ports. The independently solved rational Laplacian equations are compared to the new identities. [Lean scalar checks](../sims/NBNearComplete2.lean), Lean 4.36.0-rc2: ten declarations, standard axioms only. They check cleared ratio/contrast identities, coefficient cancellation, and covariance and factorial-moment pattern arithmetic, not the full matrix or probabilistic proof. These finite checks supplement rather than replace the proof.

The random matrix concentration theorem is the only non-elementary spectral input; the elementary Poisson and moment convergence principles are used in their usual form. No claim is made of end-to-end Lean formalization, independent review, external priority clearance, or any change to the original Q3 solved count.
