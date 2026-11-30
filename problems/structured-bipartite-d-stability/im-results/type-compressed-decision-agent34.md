# Exact incidence-type-compressed D-stability criterion

Agent 34, 30 November 2026. Candidate theorem; independent mathematical review and external priority pending.

This extends the [rank-one exact decision](rankone-full-decision-agent34.md) to arbitrary binary incidence Y. The number of continuously quantified real variables depends only on the number of distinct incidence neighborhoods, not on their multiplicities or on the number of distinct weights.

## General grouped-column theorem

Let c>0, L be the n-by-m zero-one indicator of a partition of {1,...,n} into m nonempty groups I_1,...,I_m, and U any real n-by-m matrix. Put

    B=c I_n+U L^T.

For real algebraic data, D-stability of B is equivalent to a finite explicit algebraic criterion using at most 2m-2 real variables, regardless of n. The finite Boolean formula can be exponential in group multiplicities, so this is not a polynomial-time claim.

First test positive stability of B by Routh-Hurwitz. If that fails, reject. If desired also test the necessary P0 condition, though it is not needed for the equivalence. After the initial stability test, D-stability holds precisely when the following condition has NO solution:

* Choose j in {1,...,m}; let s=(s_1,...,s_m) be a complex vector with s_j=1.
* For every group I_g, the complex number c s_g is in the Minkowski sum

      sum_{i in I_g} { -(U_i s)/(1+i tau) : 0<tau<infinity },

  where U_i is row i of U.

Each group-membership predicate is explicitly eliminated by the arc algorithm below. Thus the remaining quantified variables are the real and imaginary parts of the m-1 unfixed s_g. The finite choice of j does not add continuous dimension.

Proof: positive stability excludes det B=0. The positive diagonal cone is connected, and eigenvalues depend continuously on matrix entries. Therefore failure of D-stability is equivalent to the existence of a nonzero imaginary-axis eigenvalue for some positive finite diagonal D, with frequency normalized to +1 by real conjugation and common positive rescaling. This is equivalent to a nonzero complex z solving

    (c I+U L^T+i D^{-1})z=0.

Writing s=L^T z, the row equation is

    c z_i=-(U_i s)/(1+i/(c d_i)).

If s=0 then all z_i=0, impossible. Multiply z and s by a common nonzero complex factor to normalize one nonzero coordinate s_j to 1. The row equations summed over each group give the stated membership predicates with tau_i=1/(c d_i). Conversely, membership gives finite positive tau_i independently for every i (zero coefficients impose no restriction); define z_i by the row equation and d_i=1/(c tau_i). The group equations give L^T z=s, so z!=0 and (B+i D^{-1})z=0. This establishes exact equivalence, including marginal instabilities and excluding infinite/zero scalings.

## Explicit arc elimination for a general complex target

Given complex coefficients k_i=a_i+i b_i and target X+i Y, decide membership in sum_i {k_i/(1+i tau): 0<tau<infinity}. Drop all zero coefficients; if none remain, membership is equivalent to X=Y=0.

The [rank-one arc algorithm](rankone-full-decision-agent34.md#branch-enumeration) applies unchanged to every nonzero k_i, even when b_i=0: its branch descriptions require only a_i!=0 or b_i!=0. The sole modification is to replace the sum constraint by sum y_i=Y and the target real value c by X. Explicitly, in a branch choice the feasibility test uses sum L_i <= Y <= sum U_i with the same endpoint-inclusion rules. In a stationary state, set

    C0=Y_end+sum_{i in J} b_i/2-Y,
    S=sum_{i in J} sigma_i R_i,
    E=X_end+sum_{i in J} a_i/2.

Then q S=C0 as before, and the candidate real value is E+sign(S)*sqrt(S^2-C0^2) for S!=0, or E for the feasible S=0 case. For no free coordinates, require Y_end=Y. The interval/endpoint argument is identical: a target is attained iff an admissible candidate equals X or two candidates strictly straddle X. This is a finite Boolean combination of comparisons involving rational functions and square roots of polynomials in the real variables of s. Zero coefficients are handled by finite branching on a_i=b_i=0. Radical signs can be eliminated exactly by repeated comparisons of squares, as in the rank-one proof. Standard real-algebraic decision then tests the finitely many systems.

## Application to the structured incidence family

For B in the dossier let c=1-rho and absorb gamma into w_i,v_j. Form plant types P_1,...,P_b by equality of rows of Y and animal types A_1,...,A_d by equality of columns. Set m=b+d; let L be the combined type indicator. The quotient incidence M in {0,1}^{b-by-d} is well defined because all entries are constant on each type rectangle.

Define U by the following row rules:

* For plant vertex i of type P_g, U_{i,P_h}=rho for every plant type P_h, and U_{i,A_l}=-w_i M_{g,l}.
* For animal vertex j of type A_l, U_{j,A_k}=rho for every animal type A_k, and U_{j,P_g}=-v_j M_{g,l}.

Then B=c I+U L^T exactly. With plant type sums s_g and animal type sums t_l, the coefficient k_i=-U_i(s,t) for a plant vertex is

    w_i sum_l M_{g,l} t_l - rho sum_h s_h,

and analogously for animals. Thus the grouped-column theorem characterizes D-stability of every structured incidence matrix by a finite test in at most 2(b+d)-2 continuously quantified real variables. It also works when some row or column types are isolated, though the source excludes these.

If real rank(Y)=k, choose k linearly independent columns spanning the column space. Every binary row is uniquely determined by its values in these k columns, so there are at most 2^k distinct rows, and at most 2^k-1 nonzero row types when no zero rows are allowed. The same applies to columns. Consequently for the source family,

    continuous decision dimension <= 4(2^k-1)-2 = 4*2^k-6.

At k=1 this is exactly two real variables. At k=2, at most ten real variables, independent of dimensions and heterogeneous weights. This bound is a dimension reduction, not a claim that the finite Boolean formula is small. If all types are singletons there may be no advantage over a generic eigenvector-based algebraic criterion.

## Complementary exact diagonal-Lyapunov test

The [group-indicator dual theorem](diagonal-lyapunov-agent34.md) applies to the same factorization B=c I+U L^T. Let F=L^T U+2c I_m, and F_g be its g-th row. Then B is diagonally stable iff

    min_{Q positive semidefinite, tr(Q)=1}
       max_g [ F_g Q F_g^T - (sum_{i in I_g} sqrt(U_i Q U_i^T))^2 ] > 0.

The convex minimization dimension is m(m+1)/2-1, also independent of type multiplicities. This is an exact characterization of diagonal Lyapunov stability, not D-stability in general. The rank-two constant-side counterexample and the earlier order-three separation illustrate why distinct criteria are necessary.

## Scope

The grouped-column theorem is an explicit algebraic characterization, not the simple combinatorial necessary-and-sufficient criterion hoped for in the source. It supplies a structured, fixed-continuous-dimension decision for bounded incidence rank, and clarifies the role of repeated neighborhoods. General efficient D-stability testing, symbolic simplification of the resulting conditions for rank two, and external priority comparison remain open directions.
