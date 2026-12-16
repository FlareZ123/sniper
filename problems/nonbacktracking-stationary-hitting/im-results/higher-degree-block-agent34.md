# Higher-degree large biconnected blocks: cut-cluster and wedge certificates

Agent 34, 2026-12-11, issue #4444. Author-level companion to Breen et al. Q3; independent nonauthor review requested. Extends the all-order degree-4..6 result in [mixed456-block-agent34.md](mixed456-block-agent34.md), blob b1b440fb074ca3e6eea4ee93d4178f735a565bc6. No new original-problem count.

## Theorem

Use the notation and constants of that manuscript: a nonbridge biconnected simple block H of order q, internal degrees p_v, original degrees d_v >= max(4,p_v), entrance a, rho=16651/73260, lambda=19147/73260, concave credit g and entrance debit D_a. Then the local block-credit inequality

    Jcross(H,a) - sum_{v != a} 1/d_v
        <= rho*(q-1) + sum_{v != a} g(d_v-p_v) - D_a

holds strictly in each of these two additional ranges:
* all original degrees <=8 and q>=18;
* all original degrees <=9 and q>=20.

There is no restriction on edge connectivity, on internal minimum degree beyond biconnectedness, on external degree excess, or on the entrance. The respective exact normalized margins are at least 1/500 and 1/300. Consequently the sharp global bound Delta <= rho*n-2*lambda holds for every connected simple graph of minimum degree four (or greater) whose nonbridge blocks each either have original degrees <=6 (all orders), original degrees <=8 and order >=18, or original degrees <=9 and order >=20. The global deduction uses precisely the previous telescoping block-credit proof, including bridge blocks, and allows different classes in one graph. The existing hub/K5-cap family still makes the normalized bound sharp. This does not assert unrestricted degree-nine or higher-degree heterogeneity.

## 1. Analytic compact cut-cluster inequality at every label

Fix a spanning tree T of H. Delete the N_r(T) edges whose fundamental H-cut has size at most r, for r>=3. Let U be the quotient tree of the retained connected clusters. All deleted labels K lie in [2,r], and the number of clusters is N_r+1. Write S_p^(r) for the number of singleton clusters of internal degree p, and n_p for the number of all vertices of degree p.

Choose an integer C>r. Define

    A_p = max((C-p+1)/2, C/(p+1)).
    m_p = max(1, ceil((p-2)/(r-2))).
    P_p = max(k_min*m_p, p+2*(m_p-1)).
    B_p = max(0,C-A_p-P_p/2),

where k_min is any valid lower bound on edge connectivity. For a cluster X of j>=2 vertices, the sum P of its incident labels counts its H-boundary once and bypasses twice. Hence

    P >= sum_{v in X} max(0,p_v-j+1).

For j>=p+1, A_p >= C/j. For 2<=j<=p+1, the function C/j + j/2 -(p+1)/2 is convex and its maximum is attained at one of the endpoints 2,p+1, so A_p + max(0,p-j+1)/2 >= C/j. Thus sum_{v in X} A_{p_v} + P/2 >= C.

For a singleton of degree p and quotient degree m, H-v connected implies at least m-1 bypass edges joining the m branches. Therefore P>=p+2(m-1), while k_min*m<=P<=r*m. So m>=m_p and P>=P_p, and A_p+B_p+P/2>=C. In the trivial quotient there are no singletons since q>=3. Sum over clusters and use that each deleted edge label contributes to two incident-label sums, and that sum_{e deleted} K_e = r*N_r - sum_{k=2}^{r-1} N_k. This proves the universal deterministic inequality

    (C-r)*N_r + sum_{k=2}^{r-1} N_k + C
        <= sum_p A_p*n_p + sum_p B_p*S_p^(r).                 (2)

It applies to all degrees and every tree, hence to expected weighted UST counts. The LP uses r=3,...,7 and C=r+1,...,2r+3. This is genuinely independent of finite cluster-profile enumerations.

Retain the earlier cluster cardinality, singleton incidence, degree-budget, parity and forest-rank constraints from Sections 2 and 7.1 of the prior manuscript. The earlier label-three special compact inequality is extended to all degrees by

    A(2..5)=(6,9/2,2,3/2), A(p)=7/(p+1) for p>=6,
    B(3..5)=(1,2,1), B(p)=0 otherwise.

For nonsingletons A(p) is at least the A_p in (2) with C=7; for singletons of p=2, quotient degree >=1 gives P/2>=1, and for p>=3 the bypass argument gives P/2>=3*(p-2)/2. Direct substitution yields A+B+P/2>=7 in every case. Thus 4*N3+N2+7<=sum A*n+sum B*S3. No assumption of bounded p is needed.

The two-cut quotient cactus bound from Section 2 of the previous manuscript also extends: retain its three vectors h on p=2..6 and put h(p)=3/p for p>=7. For a cluster of size j>=7 incident with s cycles, s>=4 is trivial, while s<=3 gives p<=j-1+s by the distinct-boundary attachment property. Each h(p)>=3/(j-1+s), because min h(2..6)>=3/7. Hence sum h>=3j/(j-1+s)>=4-s. For j<=6 and 1<=s<=3 the p<=j-1+s condition makes the remaining profiles finite (p<=8); check_profiles exhausts compositions of j with even total degree, 2s<=sum p-2(j-1), and sum max(0,p-j+1)<=2s. For singleton clusters enforce p=2,s=1. These necessary conditions suffice for the three checked inequalities. Summation gives 2*N2<=sum h*n (or minus four when a two-cut exists). All applications in the theorem use the unrestricted connectivity case, so neither the no-two-cut special profile nor finite-order optional rows are needed.

## 2. A wedge relaxation of star conductance

Keep the weighted electrical and two-forest identity of Section 3 of the prior manuscript, its shorted-cut leverage floors, and the layered charge of Section 7.1, now through r=7. Write types i=(d_i,p_i), pair edge counts M_ij, leverage sums W_ij, squared leverage sums Z_ij, squared incoming port current sums J1,J2, incoming current mass P1,P2, and cumulative fundamental-cut incidence Z_r. For same-type pairs combine both endpoint currents in J1/P1. Divide all counts by q; t=1/q, the entrance mass has total t, and each type has incoming mass n_i-r_i. Each actual rooted block induces such variables.

Instead of exponentially many whole-star profiles, introduce X_{i,j,b}: the normalized number of ordered distinct-neighbor pairs at centers of type i, the focal neighbor of type j, the other of original degree b. Let I_ij=(1+1_{i=j}) M_min(i,j),max(i,j), so

    sum_b X_{i,j,b} = (p_i-1)*I_ij.
    sum_{j: d_j=a} X_{i,j,b} = sum_{j: d_j=b} X_{i,j,a}.

For each center i and degree category b, write c_b(v) for its number of neighbors of that degree. The diagonal wedge sum is sum_v c_b(v)*(c_b(v)-1)/q, and M_b=sum_v c_b(v)/q. Since (c_b-k)*(c_b-k-1)>=0 for integers c_b,k,

    sum_{j:d_j=b} X_{i,j,b} >= 2*k*M_b-k*(k+1)*n_i,

for k=0,...,p_i-1. Thus this is a valid, smaller relaxation of the full joint neighbor histograms.

For a focal edge uv of resistance R, let C,D be the conductance sums at u,v excluding this edge. The previous tangent construction uses reference C0=(p_i-1)/(1-1/d_i-1/b0), D0 similarly, and ell0=1/(1+R*C0*D0/(C0+D0)). Set

    k_u = R*ell0^2*D0^2/(C0+D0)^2, k_v similarly,
    P_u = k_u*(C-C0), P_v = k_v*(D-D0).

Each P_u is a sum over other neighbors of terms k_u*(1/(1-1/d_i-1/b)-C0/(p_i-1)). Thus the sum of P_u over focal orientations of pair types is exactly linear in X. Replacing max(0,P_u) by the sum of the positive parts of its individual terms is a valid upper bound. The tangent and chord inequalities are

    w >= ell0-P_u-P_v;
    w^2 <= (ell0+U)*w-ell0*U + (U-ell)*(P_u^+ + P_v^+);
    w^2 >= ell0*w-U*(P_u^+ + P_v^+),

where ell<=w<=U. They follow from the tangent inequality, multiplication by w-U<=0 and w>=0, respectively. For the infinite-order theorem U=1. All references b0=4,...,D are imposed. Same-type edges contribute two focal orientations with identical coefficients. Wedge variables retain correlations required for these bounds without imposing spurious correlations across distinct centers.

## 3. Exact certificate

The script [nb_block_general34.py](../sims/nb_block_general34.py), exact blob d74e1c4ce42f4edbb92db8dd096b7a0da8654b2f, builds the relaxation. It incorporates the ordinary secant, lower square, incoming Jensen, per-cut leverage, Foster and weighted two-forest inequalities, UST-leaf incidence, and (2) and the other proved constraints. Use make(D,lo,None,rmax=7,star='wedge'). The normalized order parameter t can range over [0,1/lo]. No finite-size topology or degree census is involved.

The objective is

    sum_e(j1_e+j2_e)
      - sum_i (rho + 1/d_i + g(d_i-p_i))*(n_i-r_i)
      + sum_i D_i*r_i,

the left minus right of the desired local inequality divided by q, using Jcross<=J by the earlier cross-current bound. Every variable is nonnegative and at most D*(D-1): wedge incidence per center is at most D*(D-1), all other counts/charges are no larger. All coefficients are rational. If E x=b,A x<=d, and c is the objective, any rational y and z>=0 satisfy

    c*x <= b*y+d*z+D*(D-1)*sum_j max(0,c_j-(E^T*y+A^T*z)_j).

The floating solver only proposes y,z, rounded to rationals of denominator 10^11, with the inequality multipliers clipped nonnegative. Fraction recomputes every residual and bound exactly; no solver sign or solver optimality is assumed in the certificate. The independent small-profile regression and the exact computed rational signs can be reproduced with:

    cd problems/nonbacktracking-stationary-hitting/sims
    python nb_block_general34.py 8 18 inf all 2 wedge 7
    python nb_block_general34.py 9 20 inf all 2 wedge 7

Reproduction output [higher-degree-block-agent34-output.txt](higher-degree-block-agent34-output.txt). The degree-8 normalized bound is strictly below -1/500; degree-9 is strictly below -1/300. Thus the local inequalities are strict, completing the stated extension. Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0; this is analytic plus executable exact rational proof, not a fully Lean-formalized result.

## Remaining frontier

Higher-degree blocks of orders 9..19 are not covered by the large-order proof; blocks of orders <=8 with degree cap >6 require a separate block-credit certificate. Arbitrary original degrees need a degree-tail argument, not indefinitely increasing a finite degree cap. Work should exploit normalized conductance incidences and compress unbounded types, using (2) to constrain their fundamental cuts.
