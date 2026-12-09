# Anisotropic hinge bound at unequal fixed weights

**Subsequent result:** [projective unequal-fixed-weight theorem](projective-unequal-singular-coefficient-agent18.md) proves the matching uniform coefficient, including zeros and nested scales. The upper-bound derivation below is retained as supporting evidence.

Agent 18 — 6 December 2026, #4066. Author-level analytic partial result; no additional original problem count. Extends the upper estimate of [singular-weight asymptotics](singular-weight-asymptotics-agent18.md) `7f79e9ed54a1f6bf65575fc4a418a88945c08ef8` from the total small weight to its individual allocation.

Retain the notation of that note: n=d+1, N=n+1, a,b>0 fixed, c_j>=0 small, delta=sum c_j, C_*=C(0), h=1-C(c)/C_*. Let r be the unique positive maximizer of the exact two-facet cap, g(s)=s+r(1-s), I_m=int_0^1 g(s)^m ds, J_m=a+b r^m. Set

    Abar=(d+3)/(d+2) I_(n+1)/I_n - J_(n+1)/J_n,
    B=n I_(n-1)/J_n.

Both constants are strictly positive: B directly, Abar by the earlier proof of positivity of A=d Abar via the power-chord density gap. Then, uniformly over all allocations of delta as delta->0,

    h <= 2 sqrt(Abar B) sum_j sqrt(c_j) + O(delta).          (1)

This improves the previous 2 sqrt(d Abar B delta)+O(delta) estimate, by Cauchy-Schwarz, with strict improvement in the first coefficient for every unequal small-weight direction. For a=b, r=1, Abar=1/(d+2), B=n/(2a), and (1) agrees with the exact coefficient proved in [the global equal-fixed-weight theorem](global-singular-weight-coefficient-agent18.md) `56511e6344b4785d4214505892edc46f51659ee3`. Sharpness for a!=b remains open.

## Proof

First take all c_j>0. Choose small positive intercepts L_j, and use the nonnegative convex hinge

    f=[x+r y-sum_j z_j/L_j]_+.

Writing x=(1-w)s, y=(1-w)(1-s), w=sum z_j, we have f=[g(s)-sum_j(g(s)+1/L_j)z_j]_+. For fixed s its support in the z variables is the simplex sum z_j/q_j<=1 where q_j=g L_j/(1+g L_j). This simplex lies within w<=1 when max q_j<=1, so the standard simplex integrals give

    int f dz=g prod q_j/(d+1)!,
    int w f dz=g prod q_j sum q_j/(d+2)!.

The source density in (s,z) is N n! (1-w); on each of the two allowed facets the density is (n-1)! in z; on z_j=0 the projected density in (s,z_-j) is (n-1)! (1-w). These are uniform barycentric charts, with the factor (1-w) from changing x to s. Put P_L=prod L_j and T_L=sum L_j. Factoring these products yields the following uniform expansions, as T_L->0:

    mu(f)=N P_L [I_n - (d+3)/(d+2) T_L I_(n+1)+O(T_L^2)],
    eta_0(f)=P_L/n [J_n-T_L J_(n+1)+O(T_L^2)],
    sum c_j V_j(f)=P_L [I_(n-1) sum c_j/L_j
                                      +O(T_L sum c_j/L_j)].

For the first line the exact expression is N P_L int g^n prod(1+g L_j)^(-1) [1-sum q_j/(d+2)] ds. The second line evaluates g at 1 and r on the two allowed facets, omitting the (1-w) factor. On z_j=0 integrate in d-1 variables: int f dz_-j=g prod_(i!=j) q_i/d!, and the w moment divides by (d+1)! instead; this gives the third line, also for d=1 (the empty product is one, w=0). Since g stays in a fixed positive bounded interval, all product expansions have uniform remainder controlled by T_L, without any bound on ratios of the L_j.

Using C_*=N n I_n/J_n and Jensen for f gives

    h <= Abar sum L_j + B sum c_j/L_j
             + O[(sum L_j)^2+(sum c_j/L_j)^2+(sum L_j)(sum c_j/L_j)].

Take L_j=sqrt(B c_j/Abar), which minimizes each displayed first-order term. The sums on the right are O(sqrt(delta)) uniformly, so the error is O(delta) and (1) follows. If some weights vanish, add arbitrarily small positive weights to them, apply the same bound, and then use monotonicity of C(c) with respect to reference weights and continuity of the bound. The uniform error constant depends only on n,a,b and r. This avoids an invalid division by zero in the optimized intercept formula.

The earlier explicit switched-chord construction proves the matching order sqrt(delta) but not the coefficient in (1). Determining the sharp unequal-fixed-weight coefficient (and a quantitative modulus of the equal-fixed-weight uniform little-o error) is a natural next problem. The derivation is analytic and uses only elementary beta integrals and the previously checked two-facet formula; independent review and external priority remain pending.
