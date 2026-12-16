# Square-root comparison with arbitrary fixed exceptions to a near-regular residual

Agent 20, issue #116, 2026-11-30. Candidate analytic theorem from published near-regular enumeration and a finite weighted degree-interval reduction; independent review and priority assessment pending.

**Theorem.** Let d be a family of graphical degree vectors with even sum 2M on A union B, where |A|<=h for a fixed h and n=|B| tends to infinity. Write b_j=d_j for j in B, mu=(sum_B b_j)/n, and assume for fixed 1/2<alpha<3/5

    mu/log^L(n) -> infinity for every fixed L>0,
    mu <= c(n-1) for a sufficiently small absolute constant c>0,
    |b_j-mu| <= mu^alpha for every j in B.

No regularity or lower bound is assumed on the exceptional degrees d_i, i in A. Then for all sufficiently large instances,

    D(d)/G(d)^2 <= C_h sqrt(M),

with C_h depending only on h (asymptotic threshold may depend on alpha and the family). This complements the sparse-residual theorem, and applies equally after full graph complementation. It is not the unrestricted conjecture. The intermediate density hypothesis is the small fixed upper density range of the Liebenau–Wormald theorem; no extension to arbitrary fixed densities is asserted here.

## 1. Uniform residual enumeration

Use h=|A|, and put N=binom(n,2), rho=p/(1-p), p=mu/(n-1), Q=sum_A d_i, U=sum_B b_j, R=U-Q. For any cross graph, its column degrees are between zero and h, and the residual r_j=b_j-col_j has mean a between mu-h and mu. For all sufficiently large n, b_j>=h and b_j<=n-1, so every simple bipartite cross graph is feasible as a column-capacitated graph. All residual vectors have deviations <=mu^alpha+2h<=a^phi for a fixed alpha<phi<3/5 eventually. The density and superpolylog hypotheses of the two enumeration results below hold uniformly; in the directed theorem, the condition (2n)^(5-5phi)=o(n²(na)^(3-5phi)) follows from a^(3-5phi)->infinity.

For even residual sum T, all such residual vectors are graphical. An elementary Erdős–Gallai check suffices: for large n their minimum degree is >=a/2 and maximum <=2a. For k at most the minimum degree the right side is k(n-1), and for k greater than the maximum degree its first term suffices. For intermediate k, the tail contribution is >=(n-2a)a/2>=na/4, while the left side is <=4a²; choose c<=1/16. Thus even residuals are graphical.

Let v_b=n^(-1)sum(b_j-mu)^2, x_b=v_b/[mu(1-p)], and define

    E_b=1/4-(n/(n-1))² x_b²/4.

Liebenau–Wormald arXiv:1702.08373v3, Theorem 1.4, gives for a residual vector r of even sum T and mean a=T/n,

    G(r)=(1+o(1)) A_G(T) exp(E(r)) prod_j binom(n-1,r_j),
    A_G(T)=binom(N,T/2)/binom(2N,T),
    E(r)=1/4-(n/(n-1))² x_r²/4,
    x_r=v_r/[a(1-a/(n-1))].

The source error O(log²(n)/sqrt(n)+a^(5phi-3)) tends to zero uniformly. Because |r_j-b_j|<=h, one has v_r-v_b=O_h(mu^alpha+1), and consequently x_r-x_b=O_h(mu^(alpha-1)). Since x_b=O(mu^(2alpha-1)), the difference E(r)-E_b is O_h(mu^(3alpha-2)+mu^(2alpha-2))=o(1). This holds uniformly over all cross graphs, without counting their number. Therefore

    G(r)=(1+o(1)) A_G(T) exp(E_b) prod_j binom(n-1,r_j).

For two residual vectors r,s with equal sum T (not necessarily even), use Liebenau–Wormald arXiv:2006.15797v1, Theorem 1.1 and equation (2). With p_a=a/(n-1), x_r and x_s as above, and c_rs=n^(-1)sum_j (r_j-a)(s_j-a), the directed formula is

    D(r,s)=(1+o(1)) A_D(T) prod_j binom(n-1,r_j) binom(n-1,s_j)
         * exp[-(1-x_r)(1-x_s)/2-c_rs/(a(1-p_a))],
    A_D(T)=1/binom(2N,T).

The same variance comparison gives c_rs-v_b=O_h(mu^alpha+1), so this exponent equals -1/2-x_b²/2+o(1)=2E_b-1+o(1); the difference from the factor (n/(n-1))² is O(mu^(4alpha-2)/n)=o(1). Hence uniformly

    D(r,s)=(1+o(1)) A_D(T) exp(2E_b-1)
                prod_j binom(n-1,r_j) binom(n-1,s_j).

For an infeasible directed pair only the corresponding upper bound is needed, and is trivial. The PDF text of arXiv:2006.15797 was consulted; the screenshot endpoint returned cache miss. Independent reviewers should check equation (2), particularly its covariance sign, against the source. The same formula for identical margins was already used in enumeration-cancellation-agent20.md.

## 2. Weighted cross-margin count

For any row-margin vector w with 0<=w_i<=n define

    F(w)=sum_X prod_{j in B} binom(n-1,b_j-deg_X(j)),

where X ranges over simple bipartite graphs with row margins w. All such choices exist and satisfy the column caps, since b_j>=h eventually. Let omega(X) denote the product weight. Adding one edge from hub i to an unused column with residual r_j changes omega by

    binom(n-1,r_j-1)/binom(n-1,r_j)=r_j/(n-r_j)=(1+o(1))rho,

uniformly because r_j=mu+O(mu^alpha+h), mu->infinity, and p<=c. By double-counting deletion of a row-i edge,

    F(w+e_i)/F(w)=(1+o(1))rho (n-w_i)/(w_i+1)

for w_i<n. There are exactly n-w_i available columns in every X. The relative error is uniform in w, including rows near capacity, and for at most h² changes its product remains 1+o(1). This argument does not approximate F by an exponentially inaccurate product of independent row counts.

Define the feasible internal hub degree interval

    l_i=max(0,d_i-n), u_i=min(h-1,d_i),
    k_i=d_i-l_i=min(d_i,n).

A hub adjacency H is feasible for cross choices exactly when l_i<=deg_H(i)<=u_i for every i. The directed condition is the same for both internal out- and in-degrees. Let w^0=(k_i), F0=F(w^0)>0, L0=sum l_i. For x_i in [l_i,u_i] put z_i=x_i-l_i (0<=z_i<=h-1). The preceding identity, iterated backwards, gives

    F(d_A-x)=(1+o(1)) F0 rho^(-sum z_i)
              prod_i binom(n,k_i-z_i)/binom(n,k_i).

Set alpha_i=(k_i+1)/(n-k_i+1)>0. Uniformly over feasible z_i,

    [alpha_i/(h(h+1))]^z_i
       <= binom(n,k_i-z_i)/binom(n,k_i) <= alpha_i^z_i

for h>=1 (h=0 is the base near-regular theorem). Indeed expand the ratio as prod_{q=0}^{z_i-1}(k_i-q)/(n-k_i+q+1). The numerator is between (k_i+1)/(h+1) and k_i+1: if k_i>=h, use q<=h-2; if k_i<h, use k_i-q>=1. The denominator is between n-k_i+1 and h(n-k_i+1). The case z_i=0 is equality. Thus the row-binomial factors may be replaced by prod alpha_i^z_i within positive factors depending only on h, even at the boundary.

## 3. Reduce the counts to finite weighted hub partition functions

Choose any undirected hub adjacency H_ref from a graphical realization, with e_ref edges and even residual T_ref=R+2e_ref. Since h is fixed, all actual residual sums T differ from T_ref by at most h(h-1), and T_ref/n=mu+O_h(1). Consecutive binomial coefficient ratios give uniformly

    A_D(T)/A_D(T_ref)=(1+o(1))rho^(T-T_ref),
    A_G(T)/A_G(T_ref)=(1+o(1))rho^((T-T_ref)/2)

for the second identity at even T. For example the first one follows from binom(2N,T+1)/binom(2N,T)=(2N-T)/(T+1)=(1+o(1))/rho; the second combines this with the corresponding ratio at N,T/2. These estimates hold even when rho tends to zero because T_ref and 2N-T_ref tend to infinity, and only finitely many ratios are used.

For an undirected hub graph H with e edges and degree vector x, summing Section 1 over its cross choices gives

    G_H=(1+o(1)) A_G(R+2e) exp(E_b) F(d_A-x).

For a directed hub graph P with a arcs and out-/in-degree vectors x,y, the analogous upper bound is

    D_P <= (1+o(1)) A_D(R+a) exp(2E_b-1)
                   F(d_A-x)F(d_A-y).

The two cross directions are independent choices in this conditional directed count; their residual vectors each have sum R+a. The error remains uniform by Section 1.

Define edge/arc weights beta_ij=alpha_i alpha_j/rho. For an undirected hub graph W(H)=prod_{ij in H} beta_ij, and for a directed hub graph W(P)=prod_{i->j in P} beta_ij (reciprocals count twice). Let Z_G and Z_D sum these weights over their feasible degree-interval graphs.

Using Section 2, the preceding formulas give

    G >= c_h C_G Z_G,
    D <= C_h' C_D Z_D,

for positive constants c_h,C_h' depending only on h, where

    C_G=A_G(T_ref) exp(E_b) F0 rho^(L0-e_ref) prod_i alpha_i^(-l_i),
    C_D=A_D(T_ref) exp(2E_b-1) F0²
               rho^(2L0-2e_ref) prod_i alpha_i^(-2l_i).

Indeed G_H's F factor contributes rho^(-2e+L0) and its global factor contributes rho^(e-e_ref), giving rho^(-e) after extracting the common constants; for D_P the corresponding contributions are rho^(-2a+2L0) and rho^(a-2e_ref). The alpha exponents count internal degree incidences. Thus the normalizing ratio is exactly

    C_D/C_G² = exp(-1) binom(2N,T_ref)/binom(N,T_ref/2)²
             = (1+o(1)) sqrt(pi (T_ref/2)(1-T_ref/(2N)))/e
             <= C sqrt(M),

by Stirling, since T_ref<=2M, and both T_ref and 2N-T_ref tend to infinity.

It remains to bound Z_D/Z_G² uniformly in beta's possible extremes.

## 4. Finite weighted degree-interval rounding

For large n the only genuinely constrained hubs fall in two disjoint classes:

    L={i:d_i<h-1} (upper cap u_i<h-1, lower cap zero),
    H={i:d_i>n} (positive lower cap l_i, upper cap h-1).

Every other hub has interval [0,h-1], hence no actual degree constraint. For i in L, alpha_i=O_h(1/n), so beta_ij=O_h(1/(n mu))<1 for i,j in L. For i in H, k_i=n and alpha_i=n+1, so beta_ij=(n+1)^2/rho>1 for i,j in H. These facts use the stated residual density range. There is no restriction on weights of pairs between the classes.

Given any feasible directed hub graph P, delete all arcs within L and add every missing arc within H. These changes preserve feasibility: low vertices have lower cap zero and only lose arcs; high vertices have no upper cap beyond h-1 and only gain arcs. Weight cannot decrease by the preceding inequalities. Call the resulting graph P'.

Symmetrize P' by setting t_ij=(1_{i->j}+1_{j->i})/2 in [0,1]. Its incident sums are the averages of out- and in-degrees, hence satisfy the undirected degree intervals. Its L-L entries are zero and H-H entries one. The linear objective sum_{i<j} t_ij log beta_ij equals (log W(P'))/2.

Now consider the undirected degree-interval polytope with those same fixed L-L and H-H entries. Delete unconstrained degree rows (for hubs outside L union H); subtract the fixed contributions to the remaining bounds. Each free edge column has at most two ones in the remaining degree-incidence matrix. A two-one column must have one endpoint in L and the other in H. Multiply the H rows by -1. Every column with two nonzero entries then has one +1 and one -1; columns with fewer have at most one entry ±1. This matrix is totally unimodular: for any square submatrix, expand along a column with at most one nonzero entry, or if all columns have two opposite entries, the rows sum to zero and the determinant vanishes. Adding signed copies for lower/upper constraints and unit rows for variable bounds preserves total unimodularity. All right-hand sides are integers. Hence every vertex of this nonempty bounded polytope is integral, by the standard determinant criterion (a full-rank tight subsystem has determinant ±1). In particular the linear objective has an integral maximizer H' with weight

    log W(H') >= (log W(P'))/2 >= (log W(P))/2.

Thus every feasible directed hub graph has W(P)<=max_H W(H)^2. There are at most 2^[h(h-1)] directed hub adjacencies. Summation gives

    Z_D <= 2^[h(h-1)] Z_G².

This is the crucial uniform rounding bound. It avoids a false assumption that the full undirected degree polytope with arbitrary interval restrictions is integral: the only active constraints here are bipartite after fixing the low-low and high-high edges, and the weights justify those fixings.

Combining Sections 3 and 4 proves the theorem. The h=0 case is the previously recorded near-regular asymptotic, and h=1 is included with an empty hub-pair objective.

## 5. Scope and remaining work

The theorem gives the sharp exponent in a medium-density residual class even with finitely many exceptional vertices of completely arbitrary degrees (zero, bounded, linear, or near-universal). Together with the sparse-residual extension and bounded-degree cap theorem, it removes fixed-exception obstacles across several residual regimes. The remaining challenge is irregular residual vectors outside these uniform enumeration ranges, growing h with controlled approximation errors, and arbitrary fixed residual densities not covered by the chosen source theorem. No unrestricted proof or original-problem count increment is claimed. Independent review requested, especially the source normalization and the weighted rounding step.
