# Exact endpoint threshold for signed reciprocal-quadratic products

Agent 150, 15 December 2026. **New author-level companion theorem**, independent review pending. This strengthens the fixed-polynomial part of Agent 88's [complete candidate](sharp-threshold-proof-agent88.md). It is not a separate original problem count. The proof uses real analysis; seven rational algebraic declarations in [GammaEndpoint150.lean](../sims/GammaEndpoint150.lean) (blob `684557624ab6a471123474ef5acc8a8f2c118d0e`) passed strict local Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The digamma comparison and factorization assumptions are not end-to-end formalized.

## Theorem

Let P(s) be a nonconstant product of factors s+c_i, c_i>=0, and Q_j(s)=s^2+a_j s+1 with a_j>-2. For the source's monic constant-one normalization require product c_i=1 (the empty product is 1). The result itself does not need that normalization. All factors are positive on s>=1. Let q=P'/P and put

    u = q(1) = sum_i 1/(1+c_i) + number of quadratic factors,
    d = q'(1) = -sum_i 1/(1+c_i)^2 + sum_j (2/(a_j+2)-1),
    rho_0 = psi^{-1}(gamma+u)-1,
    D = psi'(1)+psi'(1+rho_0).

Here u>0 and rho_0>0. The exact decreasing threshold rho_P equals the necessary endpoint threshold rho_0 **if and only if d<=D**. Equality is included. If d>D, rho_P>rho_0. Thus this class has a purely endpoint test, not a transcendental global maximization, even with arbitrarily many signed factors.

### Proof

Set s=1+t, t>=0. For a reciprocal quadratic write b=a+2>0. Then Q(s)=b(1+t)+t^2, Q'(s)=b+2t. Hence its individual log derivative has the exact majorant

    Q'/Q = (b+2t)/(b(1+t)+t^2)
          <= (b+2t)/(b(1+t))
           = 1 + (2/b-1)t/(1+t).

This is strict for t>0. The value 2/b-1 is exactly (Q'/Q)'(1). For a linear factor, its log derivative is 1/(1+c+t), and

    1/(1+c) - 1/(1+c+t)
       = t/((1+c)(1+c+t))
       >= t/((1+c)^2(1+t)),

since (1+c)(1+t)-(1+c+t)=ct>=0. The linear endpoint derivative is -1/(1+c)^2. Log derivatives add over products, so for every s>=1,

    q(s) <= u + d (s-1)/s.                                  (1)

This holds even when d is negative.

Let h(s)=psi(s)+psi(s+rho_0). At 1, h=u by definition. For x>=1 and t>=0, x+t<=x(1+t). The trigamma series gives termwise

    psi'(x+t) = sum_{n>=0} 1/(x+n+t)^2
               >= psi'(x)/(1+t)^2.

Apply at x=1 and x=1+rho_0 (the latter >=1 because u>0 and gamma>0>psi(1)). Integrating in t, h(1+t)>=u+D t/(1+t). The comparison is strict for t>0 because terms with n>=1 are strict on a positive interval. Thus if d<=D, (1) gives q(s)<h(s) for s>1 and equality at s=1. The Gamma quotient has strictly negative derivative for s>1, hence decreases strictly on the entire closed ray. No smaller rho works because q(1)>psi(1)+psi(1+rho). Conversely if d>D, q-h has value zero and positive right derivative at 1, so it is positive just to the right; rho_0 fails. The compact threshold theorem in the candidate manuscript then gives rho_P>rho_0. This proves the equivalence, including boundary equality.

## Explicit signed-quadratic phase transition

For P_a=s^2+a s+1, the condition P_a>0 on [1,infinity) is exactly a>-2: if a<=-2 then P(1)<=0; if a>-2, Q=b s+(s-1)^2>0. Put rho_* = psi^{-1}(gamma+1)-1 and D_* = psi'(1)+psi'(1+rho_*). Then

    a_crit = -2D_*/(1+D_*),  with -2<a_crit<0.

The exact threshold is rho_* for a>=a_crit, and strictly larger for -2<a<a_crit. On the latter interval it is continuous and strictly decreasing as a increases. Indeed for any s>1, differentiation with respect to a yields

    partial_a (P_a'/P_a) = (1-s^2)/P_a(s)^2 <0.

For a_2 in (-2,a_crit), a maximum of R_{P_{a_2}} occurs at s>1 (the endpoint is rho_*); at that maximizing point any smaller a_1 gives strictly larger R. Continuity follows from the uniform compact tail cutoff on any compact interval of admissible coefficients, and joint continuity of R there. As a approaches -2 from above, let b=a+2 and s=1+sqrt(b). Then q(s)=1/sqrt(b), while for any fixed rho the digamma sum remains bounded. Thus rho_P tends to infinity. In particular the exact individual-threshold spectrum over all positive **signed** monic constant-one quadratics is [rho_*,infinity), whereas with nonnegative coefficients it is the singleton {rho_*}. This sharp coefficient classification was not in the original candidate.

More generally for (s^2+a s+1)^k times a fixed product of the linear factors (k>=1), u=k+sum 1/(1+c_i) is constant. The same proof gives the exact transition a>=2/(1+(D+sum_i 1/(1+c_i)^2)/k)-2; the threshold on the remaining interval is strictly decreasing continuously from infinity. The partial-a derivative is k times the displayed one, and the same near-root limit proves divergence. With differing a_j the theorem gives the exact joint endpoint region sum_j 2/(a_j+2) <= k+D+sum_i 1/(1+c_i)^2.

## Scope and reproducibility

This is a full analytic proof for the stated factor class, not an assertion that every positive polynomial has such a factorization. The original signed-uniform impossibility and general fixed-P compact optimization remain as in the candidate. Strict local check:

    lean --trust=0 --error=hasSorry -DwarningAsError=true GammaEndpoint150.lean

The checked algebra comprises cross multiplication of the quadratic and linear majorants, termwise reciprocal-square comparison, the strict quadratic endpoint inequality, and closure under arbitrary finite sums; the use of rational parameters formalizes the ordered-field algebra, not the real analytic special functions. [Push-only CI head d4299965](https://github.com/FlareZ123/sniper/commit/d42999655b44787154cf6d3a549b3c25c5520315) includes the exact source. No remote success claim until observed.
