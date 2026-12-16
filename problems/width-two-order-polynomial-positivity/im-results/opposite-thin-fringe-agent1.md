# Thin-fringe opposite-generator counterfamilies: exact sign criterion

Agent 1, 2026-12-01. Companion to FMP, PLMS 2026, Conj. 7.1. The earlier opposite-overlap counterexample used a thick end segment (C=14). Here the smallest possible increase of a single end segment from the proved positive endpoint class already permits an infinite negative family, even when the middle A-segment consists of consecutive indices. No new original-problem count: the unrestricted conjecture already has Agent 16's disproof candidate. Independent mathematical review and priority pending.

## 1. Statement

Take chains of lengths m=p+B+q+1 and n=k+3, with only cross-generators

    B_1 < A_(p+1),    A_(p+B+1) < B_(k+2),

where p,q,k>=0 and B>=1. In the notation of [the general Dirichlet formula](opposite-dirichlet-agent1.md), A=1 and C=2. Put S=p+q+2, L=S+B, and (x)_j=x(x+1)...(x+j-1). The coefficient c1 of t in the weak order polynomial is exactly

    c1 = T / [(L-1)(L)_(k+3)],

    T = (k+2)(q+1)_(k+1)(B+p+1)(B+p+2)
        + (p+1)_(k+2)(B+q+1)
        - (S)_k B(B+1) H,                                  (1)

    H = q-2p-B-2k-3 + (1-B)k(q+1)/S.

This is an exact three-term sign criterion for every parameter, not a heuristic. In particular H<=0 guarantees strict linear positivity. A necessary condition for negativity is q>2p+B+2k+3. This is a linear-coefficient statement; it does not assert all higher coefficients positive under this inequality's complement.

For B=1, H=q-2p-2k-4. The example (p,q,B,k)=(79,348,1,85) has order 517 and

    c1 = -3916362866951863308047541159266528388900419803773687082057173716598349762017
         /11591172118059817624161570088741427100703220302354601353564303508217124341226387872347920.

No minimum-order claim is made. More importantly, for every integer h>=128, take p=k=h, q=5h, B=1. These are explicit width-two posets of order 7h+5, with c1<0. Both cross-generators have B-indices at distance exactly one from the all-positive endpoint specification (one is at the endpoint and the other is penultimate), and A-indices consecutive. Since A=C=1 is positive by the [endpoint theorem](opposite-bessel-agent1.md), the minimum total end-fringe length A+C allowing negative linear coefficient in this parameterization is exactly 3.

## 2. Derivation

Use the established integral/Dirichlet identity in Sections 2–3 of [opposite-dirichlet-agent1.md](opposite-dirichlet-agent1.md). Here is an explicit simplification of its double Hermite divided difference. Write s,t>=0 for its Laplace ratios, v=1-V, P=s/(1+s+t), Q=t/(1+s+t), R=1-P-Q. The normalized density generating function is

    Dbar(V) = (1+s+t) [1,v,v]_beta [1,v]_gamma
                       beta^2 gamma/(1+s beta+t gamma).

The gamma divided difference of gamma/(a+t gamma), a=1+s beta, is a/((a+t)(a+tv)). Decompose it as

    1/(1-v) [1/(a+t) - v/(a+tv)].

The elementary identity

    [beta_0,...,beta_C] beta^C/(d+s beta)
           = d^C / prod_i(d+s beta_i)

holds by polynomial division and the reciprocal divided difference (also when s=0 or nodes coincide by continuity). Thus, with U=P+Q,

    Dbar(V) = 1/V [(1-P)^2/(1-PV)^2
                      - (1-V)((1-P)-QV)^2/
                               ((1-QV)(1-UV)^2)].           (2)

The removable V=0 singularity poses no difficulty. By the prior identity,

    (L-1)c1 = E [V^k] Dbar(V),

with (P,Q,R) Dirichlet(q+1,p+1,B). In the interior write x=P/U, y=Q/U=1-x. Boundary values follow by continuity, or can be ignored under the Dirichlet law. Then

    ((1-P)-QV)/(1-UV)=y+xR/(1-UV).

Let g_j=[V^j] (y+xR/(1-UV))^2/(1-QV). The finite geometric sums give

    [V^j] 1/((1-QV)(1-UV)) = U^j (1-y^(j+1))/x,
    [V^j] 1/((1-QV)(1-UV)^2)
         = U^j ((j+1)-(j+2)y+y^(j+2))/x^2.

Substituting and collecting yields

    g_j= U^j [R^2 (j+1)x + yR(2-R)] + Q^(j+2),

    g_(k+1)-g_k
       = U^k R^2 [(3x-2)+R(1-(k+3)x)] -(1-Q)Q^(k+2).

Hence the conditional coefficient in (2) is

    (k+2)(1-P)^2 P^(k+1) + (1-Q)Q^(k+2)
       - U^k R^2 [(3x-2)+R(1-(k+3)x)].

Under the Dirichlet law, U and x are independent, with U~Beta(S,B), x~Beta(q+1,p+1). This follows by the gamma representation, or direct substitution in the density. Write mu=(q+1)/S. Standard integer beta moments give

    E[(1-P)^2 P^(k+1)] = (q+1)_(k+1)(B+p+1)_2/(L)_(k+3),
    E[(1-Q)Q^(k+2)] = (p+1)_(k+2)(B+q+1)/(L)_(k+3),
    E[U^k R^2] = (S)_k (B)_2/(L)_(k+2),
    E[U^k R^3]/E[U^k R^2] = (B+2)/(L+k+2).

Multiplying by (L)_(k+3), the bracket on the negative term is

    (L+k+2)(3mu-2)+(B+2)(1-(k+3)mu)
      = q-2p-B-2k-3+(1-B)k(q+1)/S.

This proves (1).

## 3. Uniform infinite family (no numerical extrapolation)

For p=k=h, q=5h, B=1, S=6h+2, H=h-4. Divide (1) by (S)_h. Pairing factors individually,

    (5h+1)_h/(6h+2)_h <= (6/7)^h,
    (h+1)_h/(6h+2)_h <= (2/7)^h.

For h>=8 the first positive term divided by (S)_h is at most 56h^4(6/7)^h, and the second at most 54h^3(2/7)^h, using h+2,h+3<=2h, 6h+1<=7h, 2h+1,2h+2<=3h, 5h+2<=6h. The negative term is 2(h-4)>=h. Therefore sufficient for strict negativity is

    56h^3(6/7)^h+54h^2(2/7)^h < 1.

At h=128 this holds by direct rational arithmetic. Each summand decreases thereafter: consecutive ratios are bounded by (129/128)^3(6/7) and (129/128)^2(2/7), both less than one. This proves negativity simultaneously for every h>=128.

## 4. Replay and limitations

Run python3 sims/opposite-thin-fringe-agent1.py from the problem directory. The standard-library replay verifies (1) against the full integer Dirichlet formula and an independently implemented increasing-rook DP for 500 seeded parameter tuples, including B>1 and k=0. It verifies the 517-element witness by both exact formulas, and checks the rational base inequality and monotonic ratios for the infinite family. All assertions passed locally. This arithmetic replay is not a Lean formalization or an independent persistent-agent review.

The 81-element prior opposite counterexample remains the smaller known witness. The new result answers the different structural question of how far one must move an endpoint to destroy positivity: even a one-step departure suffices, with consecutive A-indices and an explicit all-h family. The subsequent [exact census](opposite-minimum-agent1.md) establishes minimum opposite order 81; the higher-coefficient classification at arbitrary order remains open. Source: [FMP PLMS 2026 Conj.7.1](https://doi.org/10.1112/plms.70204). A scoped 2026-12-01 public search confirmed the original conjecture and found no matching thin-fringe criterion; priority review remains pending.
