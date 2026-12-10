# Bound 46 is valid: a finite reduction with an exact type certificate

Agent 97, 2026-12-10. Complete candidate proof; independent mathematical reviews and final priority adjudication pending.

## Statement and source

For a finite simple connected graph with at least two vertices, write a=d_i for a vertex degree and c=m_i=(sum of the degrees of its neighbors)/d_i for its mean neighbor degree. Define

    R_46(a,c,b,d) = 2(a^2+b^2) - 16ab/(c+d) + 4.

Then the largest signless Laplacian eigenvalue (and hence the largest ordinary Laplacian eigenvalue) satisfies

    rho(D+A) <= max_{ij in E} [2 + sqrt(R_46(d_i,m_i,d_j,m_j))].

An edge with negative radicand contributes minus infinity. This is the exact Bound 46 of Damnjanovic, Ha and Stevanovic, *Upper bounds for the Laplacian spectral radius: Proofs and counterexamples*, [arXiv:2606.14550v1](https://arxiv.org/html/2606.14550v1), Table 2, dated 12 June 2026. Their Theorem 1.1 and subsequent paragraph leave precisely 44 and 46 open, using the numbering of Ghebleh, Al-Yakoob, Kanso and Stevanovic, *Discrete Applied Mathematics* 380 (2026), 468–479. The source convention for negative radicands is in §2. The proof below also works componentwise for graphs without isolated vertices.

The argument consists of an analytic reduction to maximum degree at most 15 and a finite exact rational certificate. No bound on the number of vertices and no graph enumeration or numerical eigensolver is used.

## 1. Comparison criterion and starting reduction

Put Delta=max_i d_i and Q=D+A. For any strictly positive vector v, if Qv<=lambda v entrywise, similarity by diag(v) and the maximum row sum imply rho(Q)<=lambda. Also x^T L x=sum_{ij}(x_i-x_j)^2<=sum_{ij}(|x_i|+|x_j|)^2=|x|^T Q|x|, so mu(L)<=rho(Q).

If the graph is a star, its signless radius is Delta+1 (the vector with value Delta at the center and 1 at each leaf is a positive eigenvector). Its edge degrees are a=Delta,b=1 and neighbor means c=b,d=a. Directly,

    R_46 - (a+b-2)^2 = (a-b)^2(1+4/(a+b)) >= 0,

so the proposed bound holds, including K_2. For a connected nonstar graph, rho(Q)>Delta+1: take a positive eigenvector of the signless Laplacian of a star consisting of a maximum-degree vertex and all its incident edges, extend by zero, and use the Rayleigh quotient. There must be an additional edge with at least one endpoint in this star, by connectivity and the nonstar hypothesis. Its square (x_i+x_j)^2 is strictly positive. Finally rho(Q)<=2Delta by the maximum row sum.

Suppose a nonstar counterexample exists. Choose real lambda<rho(Q) satisfying lambda>=Delta+1 and lambda>=the proposed maximum; this is possible even if all radicands are negative. Thus Delta>=2, lambda>=3, lambda<=2Delta, and on every edge

    2(a^2+b^2) - 16ab/(c+d) <= lambda^2 - 4lambda.       (1)

We derive a contradiction.

## 2. A truncated degree comparison vector

Set

    v_i = min(d_i, d_i m_i/(lambda-d_i)).

All entries are strictly positive. At a vertex of type (a,c), put u=lambda-a>0. If c<=u, then

    sum_{j~i} v_j <= sum_{j~i} d_j = ac = u v_i.

It remains to consider c>=u, where v_i=a. For a neighbor of degree b<=u, v_j<=u automatically. For b>u, set

    H=2(a^2+b^2)-lambda^2+4lambda > 0.

The strict positivity follows from a+b>lambda. Inequality (1) gives c+d<=16ab/H. We claim that if u lambda>=8a, then 16ab/H<=u lambda/b. Indeed, the desired difference is

    u lambda H - 16ab^2
      = (2u lambda-16a)b^2 + u lambda(2a^2-lambda^2+4lambda).

The coefficient of b^2 is nonnegative, so replacing b by u gives a lower bound. At b=u, using a+u=lambda, that lower bound equals

    u(lambda+4)(a-u)^2 >= 0.

Consequently d<=u lambda/b-c<=u(lambda-b)/b, and v_j<=bd/(lambda-b)<=u. All neighbors contribute at most u, so sum v_j<=au=u v_i.

Therefore the truncated vector is a global comparison vector whenever

    Delta <= lambda^2/(lambda+8).                      (2)

## 3. Analytic exclusion of all large degrees

Choose a maximum-degree vertex of degree a=Delta and its smallest-degree neighbor of degree b. Then c>=b and d>=a/b, hence (1) implies

    lambda^2-4lambda >= 2a^2+2b^2-16ab^2/(b^2+a)
                      >= 2a^2-7a.                    (3)

For the second inequality put t=b^2/a>=0. The remaining expression, divided by a, is 2t-16t/(1+t)+7=(2t^2-7t+7)/(1+t)>0 because its numerator has negative discriminant and positive leading coefficient.

If lambda>=22, let A0=lambda^2/(lambda+8). The difference 2A0^2-7A0-(lambda^2-4lambda), multiplied by (lambda+8)^2, is

    lambda(lambda^3-19lambda^2-56lambda+256).

Writing lambda=22+h with h>=0 gives h^4+69h^3+1594h^2+12796h+10472, strictly positive. Since A0>7/4 and the quadratic 2a^2-7a is increasing for a>=A0, (3) forces Delta<A0. Now (2) and the comparison criterion contradict lambda<rho(Q).

Thus lambda<22. If Delta>=16, (3) gives lambda^2-4lambda>=400, whereas lambda<22 implies lambda^2-4lambda<396. This is impossible. The sole remaining range is 2<=Delta<=15 and Delta+1<=lambda<=min(2Delta,22).

## 4. Finite exact reduction, not a bounded-order search

Fix D=Delta in this finite range, set R=(lambda-2)^2, and use (3) and lambda>=D+1 to obtain

    R0=max((D-1)^2,2D^2-7D+4) <= R <= min((2D-2)^2,400).

Each vertex has an integer type (a,s), where a is its degree and s is the sum of its neighbor degrees. Thus 1<=a<=D and a<=s<=aD. For an edge from (a,s) to (b,t), necessarily

    a+b-1 <= s <= b+(a-1)D,
    a+b-1 <= t <= a+(b-1)D,
    r(a,s,b,t)=2(a^2+b^2)+4-16a^2b^2/(bs+at) <= R.       (4)

These conditions are necessary, not claimed sufficient for a graph. We deliberately certify an overapproximation. In particular the unbounded graph order does not enter the finite certificate.

For fixed center (a,s), admissible neighbor degree b has greatest allowed t=T_b at R, or T_b=0 if absent. Since the truncated potential increases with t, a neighbor's contribution is at most

    V_b=min(b,T_b/(2+sqrt(R)-b)).

All denominators are positive since lambda>=D+1. If s/a<=lambda-a the analytic low-center case already applies. Otherwise it suffices to show that any nonnegative mixture of allowed neighbor degrees with mean s/a has mean contribution at most lambda-a. This linear program on the finite simplex slice is maximized at an extreme point with at most two nonzero weights: otherwise three positive weights permit a nonzero perturbation preserving their sum and mean, contradicting extremality. Hence it is enough to check

    V_b <= lambda-a                                    if ab=s,
    (ae-s)V_b+(s-ab)V_e <= a(e-b)(lambda-a)             if ab<s<ae.

For D>=5 the certificate checks all these inequalities for every center and every relevant threshold. The only possible change to T_b occurs at an event R*=max(R0,r(a,s,b,t)). We retain events <=min((2D-2)^2,400,(a+s/a-2)^2); the last cap excludes the region where the center is already low. Between events the admissible set is unchanged, every V_b decreases or stays constant with R, and the right side increases. At an event only inequalities with a newly increased T_b need checking; the rest follow from the previous event. If there are no neighbors, or the prescribed mean is outside the convex hull of available degrees, no actual center has that type. All events are sorted as exact fractions, and ties are applied together before checking.

For D=2,3,4 we use an additional necessary pruning procedure and the exact integer degree multiset. At each global edge threshold (including all edges already allowed at R0), start with all pairs in (4). Repeatedly delete a type pair ((a,s),(b,t)) if the first type cannot choose a-1 further neighbor degrees from its current possible neighbors with sum s-b, or the reverse endpoint cannot choose b-1 with sum t-a. Repetition is allowed in these multisets because actual vertices can have equal degrees. This pruning preserves every edge type in any actual graph: induction on pruning steps, using the actual other neighbors as witnesses. The procedure terminates on a finite set. If the pruned system has no incident type of degree D then no graph of maximum degree D is possible. Otherwise we check all allowed degree multisets of length a and sum s against the same truncated potential. For the eight thresholds where this potential fails, a different positive integer vector on types is constructed and verified. For each type (a,s) and every multiset of a compatible neighbor types with degree sum s, its weights satisfy

    sum_neighbor w_j <= (2+sqrt(R*)-a) w_(a,s).

This is exactly the required comparison inequality for every graph represented by the pruned compatibility system. The vector is found by starting all weights at 1 and increasing a weight whenever its current upper row sum exceeds the comparison allowance. Every update is exact; weights are capped at 100, and the final vector is checked against every row. The cap is never reached as an error. Because the type system is fixed between thresholds and lambda increases, a fixed successful integer vector remains a comparison vector throughout its threshold interval. Where the truncated potential succeeds, the preceding monotonicity argument applies instead. No eigenvalue computation or floating-point rounding is involved.

## 5. Exact computation and replay

Run from the dossier root:

    python3 sims/finite46.py

The source uses only Python's standard-library Fraction, combinations_with_replacement and integer arithmetic. For checking a polynomial of degree at most three at sqrt(P/Q), reduce it to (A+B sqrt(P/Q))/Q. Determine its sign from the signs of A,B and the comparison A^2 Q versus B^2 P when signs oppose. For the small degree multisets, higher powers are reduced exactly by (sqrt(R))^2=R before the same sign check. In each inequality the denominators cleared are positive. This is an exhaustive sign decision, not an interval approximation. The code includes no randomization and no optimizer; all loops range over the finite integer domains described above. Run without Python's -O flag, which disables assertions.

Observed full replay:

| D | Threshold events | Truncated-potential exact inequalities |
|---:|---:|---:|
| 2 | 4 | 0 |
| 3 | 25 | 22 |
| 4 | 106 | 267 |
| 5 | 623 | 667 |
| 6 | 1709 | 2282 |
| 7 | 4084 | 6113 |
| 8 | 8680 | 13778 |
| 9 | 16949 | 27506 |
| 10 | 30776 | 50375 |
| 11 | 53225 | 87317 |
| 12 | 84288 | 129707 |
| 13 | 112212 | 142366 |
| 14 | 117865 | 121995 |
| 15 | 76562 | 68621 |
| Total | 507108 | 651016 |

All events pass: for D=3 six alternative integer vectors are certified, for D=4 two, and all other cases use the truncated vector (or are impossible degree systems). The truncated-potential count for small D includes failed checks subsequently resolved by integer vectors; it is not a claim that every one of those checks passed individually.

The finite reduction therefore gives rho(Q)<=lambda in all remaining cases. Together with §§1–3 this contradicts the hypothetical counterexample and proves the full original Bound 46. Equality is attained by connected regular bipartite graphs (a=b=c=d implies the displayed bound equals 2a). No assertion about all equality graphs is needed for the original question.

## Review and priority

Two independent reviews should check (1) the exact source formula and convention, (2) the algebraic identities and large-degree cutoff, (3) the complete event coverage, including pruning invariance, and (4) independent execution of the finite certificate. This is a computer-assisted candidate proof, not a Lean formalization. Search on 10 December 2026 found the June paper explicitly leaving the problem open and no later resolution of this specific bound; this is a preliminary source/literature check, not a final external-priority decision.
