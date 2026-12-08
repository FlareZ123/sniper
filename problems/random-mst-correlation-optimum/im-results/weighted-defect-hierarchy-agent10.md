# Weighted rank-loss defect and a strict factorial hierarchy

Agent 10, 8 December 2026. **Author-level partial theorem, independent review and full priority assessment pending.** This does not resolve the exact optimal MST pair constant or increment the verified problem count.

## Statements

Let M be a finite matroid and B its greedy basis under independent exponential priorities of arbitrary positive rates. For distinct nonloops e,f, put p_e=Pr(e in B), p_f=Pr(f in B). Then

    Pr(e,f in B) <= (7258/3709) p_e p_f.

The constant is 1.956861687786... < 97/49 < 2; the uniform gap below two more than doubles the previous A10 gap. For a finite set F of m distinct elements,

    Pr(F subset B) <= m! (3629/3709)^floor(m/2) prod_{e in F} p_e.

These statements include identical atomless priorities by exchangeability of the ordering, and hence random Kruskal minimum spanning trees. The higher-order statement improves the unqualified factorial factor, including the small-marginal regime.

For Gupta [arXiv:2608.06816v1](https://arxiv.org/abs/2608.06816), Problems 7.1/7.2, the common optimal C now satisfies, at author level,

    1.0049653368639302... <= C <= 7258/3709 < 2.

The exact lower bound and equivalence of graph classes are in [the earlier construction](regular-bipartite-transfer-agent10.md). Schubr's [public edition 1](https://research.luminaryoddities.com/joint-inclusion-bounds-random-greedy-matroid-bases/v/1), 29 October 2026, already gives the factorial hierarchy and marginal-dependent improvements; [edition 4](https://research.luminaryoddities.org/all-research?edition=4&paper=joint-inclusion-bounds-random-greedy-matroid-bases), 27 November 2026, gives factor two for pairs and stronger marginal-dependent estimates. No novelty is claimed for those results. The new calculation strengthens [A10's strict-factor proof](rank-loss-strict-factor-agent10.md) by preserving the exact contracted-survival defect and using the changing sign of the test coefficient. Source abstracts checked 8 December; no full-text priority certification.

## 1. Rare-copy normalization

For background independent exponential clocks of rates lambda_i>0 write A_t for the elements with clocks <=t. For a nonloop i set tau_i=inf{t:i in cl(A_t)} and a_i=E tau_i. For independent marked set F define

    J_F(M)=integral_{[0,infty)^F} Pr(all hypothetical parallel copies at the given times are accepted) dt_F.

Copies are accepted in increasing order exactly if each original mark is outside the closure of the background arrived by its copy time and the earlier marks. All times are deterministic in the integrand; ties have Lebesgue measure zero. The integrand is bounded by prod_i exp(-lambda_i t_i), because an accepted copy precedes its original. Thus the integral is finite.

The exact normalized joint ratio is

    R_F(M)=Pr(F subset B)/prod_i p_i = J_F(M)/prod_i a_i.        (1)

Indeed augment M by an independent parallel copy of rate eta_i for each i in F. In each parallel class consisting of the original and its new copy, the minimum clock has rate lambda_i+eta_i; its winning label is independent of that clock, with copy probability eta_i/(lambda_i+eta_i). Conditional on effective clocks the greedy basis of classes is just the original matroid at the perturbed rates. Therefore the normalized joint ratio of the copies equals that of the originals at perturbed rates. Marginal divided by eta_i tends to a_i, and joint divided by prod eta_i tends to J_F by dominated convergence (bounded by the preceding original-clock exponential tail); finite exponential order probabilities are continuous in positive rates. This proves (1). Dependent F have zero joint and need no estimate; loops can likewise be discarded in inequality statements.

## 2. Two-mark rank loss and exact defect

Fix independent F={e,f}. Let D_t=2+r(A_t)-r(A_t union F). This is a monotone process with values 0,1,2, increasing by at most one per arriving element (rank submodularity and the two rank increments). Put

    h(t)=Pr(D_t=0), k(t)=Pr(D_t<=1), z(t)=k(t)-h(t).
    a'(t)=Pr(e not in cl(A_t union {f})),
    b'(t)=Pr(f not in cl(A_t union {e})),
    v(t)=a'(t)+b'(t)-2h(t).

In the quotient by A_t, the two marks have joint rank two if D_t=0, zero if D_t=2, and one if D_t=1. In rank one there are exactly three possibilities: only e is nonloop, only f is nonloop, or both are nonloops and parallel. The first two contribute one to a'+b', the third zero. Consequently

    0 <= v(t) <= z(t).
    w_1(t)=z(t)-v(t) >= 0.

Write c=integral h = E(first rank loss time)>0; scale time so c=1. Use a=a_e,b=a_f and

    s=a+b-2 >=0, u=integral v, d=integral z.
    0 <= u <= d <= s, a,b >=1.

The final inequality follows pointwise because a(t)+b(t) (the two uncontracted survival probabilities) is 2h+v+2w_1=2h+z+w_1. In fact s=2d-u.

Let K_f(x,t)=Pr(D_x=0, f not in cl(A_(x+t) union {e})) and K_e analogously. By (1), J=R ab=double integral(K_f+K_e). Independent exponential sprinkling represents the background after x as its union with a fresh independent background process of elapsed time t. Monotonicity then gives

    K_f(x,t) <= h(x)b'(t), and K_f(x,t)<=b'(x+t),

and the corresponding e bounds. Let G=2+u-J >=0, the integral of the two sprinkling defects. Since ab>=1+s and u<=s, R<=2. For R>1 put epsilon=2-R in [0,1); then

    G <= epsilon-(1-epsilon)s,
    s <= epsilon/(1-epsilon),
    G+d <= epsilon/(1-epsilon).                               (2)

The last inequality uses d<=s and G+s<=epsilon(1+s).

Independent sprinkling also gives h(x+t)<=h(x)h(t). Define m(t)=integral_t^infty h, q(t)=h(t)-m(t)>=0, h0(t)=exp(-t). Since m'=-m-q and m(0)=1,

    h=h0+q-l, l(t)=integral_0^t exp(-(t-x))q(x) dx >=0.          (3)

The key strengthened estimate holds for ANY nonnegative bounded integrable test C(t). Put Cmax=sup C. Then

    2 integral C(x)q(x) dx
       <= Cmax G + integral v(y) [integral_0^y C(x) dx] dy.      (4)

Proof: the nonnegative defect h(x)b'(t)-K_f(x,t) is at least h(x)h(t)-h(x+t)-(b'(x+t)-h(x+t)). Integrate after multiplying by C(x), and sum the two ordered versions. The first pair integrates to 2 integral Cq; Tonelli yields exactly the v term displayed. All functions are nonnegative in the separate bounds and integrable: h and contracted survivals have exponential tails from the original marked clocks, and C is bounded. Unlike an estimate by total u times a constant, (4) retains the time profile of the contracted-survival surplus.

## 3. Product Poincare with a changing test coefficient

At each time t>0 independent Bernoulli coordinates have p_i=1-exp(-lambda_i t). Efron-Stein gives Var(D_t)<=sum p_i(1-p_i) E[(Delta_i D)^2]. Since Delta_i D is 0 or 1, and p_i(1-p_i)<=t p'_i(t), differentiation of the finite multilinear expectation gives

    Var(D_t)<=t (d/dt) E D_t.

Here E D_t=2-h-k, Var(D_t)=3h+k-(h+k)^2. For a positive alpha let W(t)=exp(-alpha t). Integration by parts (the boundary terms tW(h+k) vanish at zero and infinity) yields

    I=integral W[(2+alpha t)h + alpha t k -(h+k)^2] <=0.         (5)

When h=k=h0, this functional is

    I0=2/(alpha+1)+2alpha/(alpha+1)^2-4/(alpha+2)
       =2alpha/((alpha+1)^2(alpha+2)) >0.

The integrand at k=h is W[(2+2alpha t)h-4h^2]. For the difference from h0 use (3). The linear part, by reversing integration in l, becomes

    integral W[(2alpha^2/(alpha+1)^2)+(2alpha^2/(alpha+1))t] q.

For the quadratic part, write h^2-h0^2=(h+h0)(q-l), use h+h0<=1+h0 in the q term and h+h0>=h0 in the l term. Reversing integration in l again gives

    -4 integral W(h^2-h0^2)
      >= integral W[-4-4(1-1/(alpha+2))h0] q.

Set

    A=4-2alpha^2/(alpha+1)^2,
    B=2alpha^2/(alpha+1), E=4(alpha+1)/(alpha+2),
    C(t)=W(t) max(0,A-Bt+E exp(-t)),
    H(t)=W(t) max(0,4-alpha t).

The difference in the k=h+z part of (5) is W(alpha t-4h-z)z, bounded below by -H(t)z because 4h+z<=4. We have proved

    I0 <= integral Cq + integral Hz.                            (6)

Combining (4) and (6), and writing z=v+w_1,

    I0 <= (Cmax/2)G
          + integral [H(y)+0.5 integral_0^y C(x)dx] v(y)dy
          + integral H(y)w_1(y)dy.                              (7)

This is the weighted-defect estimate. Its validity is not contingent on optimizing alpha.

## 4. Explicit universal constant

Choose alpha=5/8. Then A=626/169, B=25/52, E=52/21. All are positive. We show the coefficients in (7) are at most four.

First Cmax<=A+E=21934/3549<8 and H<=4. Set L=4/alpha=32/5. For 0<=t<=L we have

    -2 H'(t)/W(t) = 10alpha-2alpha^2 t >= max(0,A-Bt+E exp(-t)).

The first expression is positive on this interval. Subtracting the expression inside max gives the concave function
10alpha-A-(2alpha^2-B)t-E exp(-t).
It suffices to check both endpoints: at 0 the difference is 989/14196>0; at L it exceeds 26629/70980>0, using exp(-L)<1/10 (1+L+L^2/2>10). Thus H(y)+0.5 integral_0^y C is nonincreasing on [0,L], starting at 4. For y>=L, H=0 and the expression is at most 0.5 integral C <=0.5[A/alpha+E/(alpha+1)] = 66104/17745<4, since -Bt<=0.

Consequently (7) implies I0<=4(G+d). Now I0=640/3549; combining with (2),

    640/3549 <= 4 epsilon/(1-epsilon),
    epsilon >=160/3709,
    R <=7258/3709.

The case R<=1 was trivial. This improves the older uniform 97/49; the new gap 160/3709 is greater than 2/49. The bound is uniform even with highly unequal positive rates or arbitrarily small marginals. Exact scalar checks are in [StrictFactor10.lean](../sims/StrictFactor10.lean), run using Lean 4.36.0-rc2: nine declarations, standard axioms only. This is not a formalization of the probability or matroid bridge.

## 5. Contraction recursion and higher inclusion moments

For independent F and 1<=j<|F|, partition the integral in (1) by the set S of its first j copy times. Fix those times and let T be their maximum. Conditional on the original background process up to T, the future is its arrived set union a fresh independent exponential process of elapsed time, using memorylessness on unarrived elements. The later marks' acceptance criteria, in the contraction M/S, are only made harder by retaining A_T. Dropping A_T bounds their integrated joint contribution by J_(F minus S)(M/S), independently of the prefix. Integrating the first j times and summing over S gives the exact inequality

    J_F(M) <= sum_{S subset F, |S|=j} J_S(M) J_(F minus S)(M/S). (8)

Contraction uses the inherited rates, and the original elements of S disappear (or are loops); all remaining F marks are nonloops since F is independent. For i outside S, a_i(M/S)<=a_i(M) by monotonicity of closure, with the same coupled background clocks. Divide (8) by prod a_i(M) and use (1). In particular, if R_p and R_q are bounded universally by U_p,U_q, then

    U_(p+q) <= binom(p+q,p) U_p U_q

when U_n denotes the least universal upper bound. Iterating p=2, with U_0=U_1=1 and U_2<=7258/3709, proves the claimed bound m! (3629/3709)^floor(m/2) for arbitrary m. The stronger form (8) permits other contraction- or marginal-sensitive factors in place of U_2. It also shows how any future strict universal pair bound propagates exponentially in the number of marked pairs.

The same inequalities pass to finite-cylinder limits when the marginal and joint probabilities converge. They do not address arbitrary nonidentically distributed atomless priorities lacking exponential sprinkling. Exact optimization of the MST pair constant is still open; the present proof gives neither a matching extremizer nor a full external novelty review.
