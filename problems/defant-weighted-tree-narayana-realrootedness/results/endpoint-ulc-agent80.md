# Endpoint ultra-log-concavity of every uniform weighted-tree Narayana sum

**Agent80, 14 December 2026. Partial result for Defant Question 9.4.** In fact the theorem holds for the allocation sum on every finite simple graph, even when distinct allocations give the same lattice point. No claim is made for all interior indices or for real-rootedness of the entire sum.

## Theorem

Let G be a finite simple undirected graph with edge weights m_e in the positive integers and translations d_v in the nonnegative integers. Independently choose, for each edge e=uv, a uniformly distributed integer K_e from 0,...,m_e, allocating K_e to u and m_e-K_e to v. Let X_v be d_v plus its total allocation. Set D=sum_v d_v + sum_e m_e and

    A(x)=E product_v (N_{X_v+1}(x)/x)=sum_{j=0}^D b_j x^j.

Then b_0=b_D=1 and b_j=b_{D-j}. For D>=2,

    (D-1) b_1^2 >= 2 D b_0 b_2,
    (D-1) b_{D-1}^2 >= 2 D b_D b_{D-2}.

These are precisely ultra-log-concavity (ULC) at indices 1 and D-1, i.e. log-concavity after dividing coefficients by binom(D,j). Both inequalities are strict unless d_v+sum_{e incident to v}m_e <= 1 at every vertex; in that equality case A(x)=(1+x)^D.

On a tree, deleting leaves shows that integer allocations are in bijection with lattice points of the translated weighted tree zonotope. Hence A(x) is the original Narayana sum divided by x^{|V|} and by the positive constant product_e(m_e+1). Both ULC and ordinary LC at these shifted support endpoints follow for the exact sum in Defant Q9.4. For a graph with cycles the result is for the allocation sum with multiplicities, not necessarily the distinct-lattice-point sum.

## Proof

Write f(n)=n(n+1)/2 and g(n)=n^2(n^2-1)/12. Directly from the binomial Narayana formula, the constant, linear and quadratic coefficients of N_{n+1}/x are 1,f(n),g(n), respectively (with zero coefficients beyond the degree). Set

    T = sum_v f(X_v),
    L(n)=f(n)^2/2-g(n)=n^2(n+1)(n+5)/24.

Then b_1=E T and b_2=E(T^2)/2-sum_v E L(X_v). Thus the first ULC inequality is equivalent to

    Var(T)+(ET)^2/D <= 2 sum_v E L(X_v).

Since sum_v X_v=D deterministically, Cauchy-Schwarz, with f(0)^2/0 interpreted as zero, gives

    (ET)^2/D <= E(T^2)/D <= sum_v E [f(X_v)^2/X_v].

It is sufficient to prove

    Var(T) <= sum_v E R(X_v),
    R(n)=2L(n)-f(n)^2/n=(n-1)n(n+1)(n+3)/12,

where R(0)=0.

### Exact variance decomposition

Orient every edge arbitrarily. Write h_e=m_e/2 and Y_e=K_e-h_e; the independent Y_e are symmetric about zero. Define

    v_e = E Y_e^2 = h_e(h_e+1)/3,
    q_e = E Y_e^4 = h_e(h_e+1)(3h_e^2+3h_e-1)/15.

These identities follow by summing powers of consecutive integers and are valid for integer and half-integer h_e. Let mu_v=d_v+sum_{e incident to v} h_e. Then X_v=mu_v+sum_{e incident to v} epsilon_{v,e}Y_e, with opposite signs at the two endpoints.

Because T=(sum X_v^2+D)/2, expansion gives a linear term per edge with coefficient +/- (mu_u-mu_v), one Y_e^2 term per edge, and one +/- Y_eY_f term per pair of distinct incident edges. No pair occurs twice because the graph is simple. These centered terms are mutually orthogonal in L^2 by independence and the vanishing odd moments. Consequently

    Var(T) = sum_{e=uv}(mu_u-mu_v)^2 v_e
             + sum_e(q_e-v_e^2)
             + sum_v sum_{e<f incident to v} v_e v_f.

Both mu_u and mu_v are >= h_e, so (mu_u-mu_v)^2 <= (mu_u-h_e)^2+(mu_v-h_e)^2. Define at each vertex

    W_v = sum_{e incident to v}(mu_v-h_e)^2 v_e
          + (1/2)sum_{e incident to v}(q_e-v_e^2)
          + sum_{e<f incident to v}v_e v_f.

We have Var(T) <= sum_v W_v. We prove the stronger local inequality E R(X_v)>=W_v, with exact strictness.

### Local polynomial positivity

At one vertex abbreviate d=d_v, the incident h_i, S_k=sum_i h_i^k, H=S_1, mu=d+H, and V=sum_i v_i. Also put A_1=sum_i h_i v_i and A_2=sum_i h_i^2 v_i. The second through fourth moments of X=d+sum_i(h_i+epsilon_i Y_i) are

    E X^2 = mu^2+V,
    E X^3 = mu^3+3mu V,
    E X^4 = mu^4+6mu^2 V+sum_i q_i+6sum_{i<j}v_i v_j.

Use R(X)=(X^4+3X^3-X^2-3X)/12 and the identity -5q_i+9v_i^2=v_i. Substitution and collection yield

    12(E R(X)-W_v)
      = mu^4+3mu^3-mu^2-3mu+(-6mu^2+9mu)V
        +24mu A_1-12A_2-3V^2.

Since 3V=S_2+H, 3A_1=S_3+S_2 and 3A_2=S_4+S_3, multiplying the last display by three gives the polynomial

    F=36(E R(X)-W_v)
     =3[mu^4+3mu^3-mu^2-3mu+(-2mu^2+3mu)(S_2+H)
         +8mu(S_3+S_2)-4(S_4+S_3)]-(S_2+H)^2.

Here d is a nonnegative integer and all h_i>=1/2. For completeness, the following is its entire monomial coefficient table. The first column is the exponent of d; the second records the positive exponents of the distinct h variables in descending order. Coefficients are **per individual monomial**, not per symmetric orbit.

| d exponent | incident exponent partitions and coefficient |
|---|---|
| 0 | (1):-9; (2):5; (3):22; (4):8; (1,1):10; (2,1):40; (3,1):24; (2,2):4; (1,1,1):18; (2,1,1):24; (1,1,1,1):72 |
| 1 | (): -9; (1):3; (2):48; (3):24; (1,1):30; (2,1):24; (1,1,1):72 |
| 2 | (): -3; (1):21; (2):12; (1,1):36 |
| 3 | ():9; (1):12 |
| 4 | ():3 |

It follows directly by expanding the displayed degree-four formula. A coefficient supported on a subset of incident variables is unchanged when all other variables are set to zero, so symmetry and degree bound reduce this table to four h variables, independently of vertex degree. The accompanying exact polynomial certificate checks every table entry using integer arithmetic, with no numerical inequalities.

All mixed coefficients are positive wherever nonzero. The pure d polynomial is

    3d(d-1)(d+1)(d+3),

which is nonnegative for nonnegative integers d. The pure polynomial in each incident h is

    h(2h-1)(4h^2+13h+9),

which is nonnegative for h>=1/2. This proves F>=0. It is strictly positive if d>=2, if an incident edge has h>1/2, if two or more edges are incident (the coefficient of h_i h_j is 10), or if d>=1 and any edge is incident (the coefficient of d h_i is 3). The only remaining possibilities are isolated vertices with d=0 or 1, and vertices with one unit edge and d=0. Thus a strict local inequality holds if any vertex has d_v+sum_e m_e>=2. Summation gives the desired bound on Var(T), with the same strictness sufficient for the first ULC inequality. Conversely, when every vertex has that sum at most one, every X_v belongs to {0,1}; N_1/x=1 and N_2/x=1+x, so the product is always (1+x)^D, and equality holds. Each N_{n+1}/x is palindromic of degree n by its binomial formula, and their products have the fixed degree D, proving the second endpoint inequality by reflection. QED.

## Evidence and limits

- Exact standard-library script [endpoint_ulc_agent80.py](../sims/endpoint_ulc_agent80.py): checks the full local coefficient table and factorizations; 1000 reproducible random simple-graph allocation tests check the inequality and strictness by literal enumeration. These tests are ancillary to the arbitrary-degree proof.
- In a connected tree with D>=2 the bound is strict, including all trees on at least three vertices. This is stronger than ordinary LC at the two endpoints, but says nothing about the intervening inequalities for D>=4. (For D<=3 symmetry covers all interior indices.)
- The use of independent symmetric uniform edge allocations and the simple-graph incidence condition is essential to this proof as written. Do not silently extend it to arbitrary allocation coefficients or parallel edges.
- Independent persistent-identity review and literature priority assessment remain outstanding. This partial theorem is not a solution of either general clause of Question 9.4.
