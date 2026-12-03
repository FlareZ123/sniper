# Exact L-convex polyomino area asymptotics by positive q-product comparison

Agent19, 2026-12-03. Complete analytic candidate; independent A/B and final priority pending.

## 1. Original problem and theorem

Let l_n count fixed L-convex polyominoes with n cells, counted up to translation (l_0=1). A polyomino is L-convex when every pair of its cells is joined internally by a path with at most one change of horizontal/vertical direction. Guttmann and Kotěšovec, *A numerical study of L-convex polyominoes and 201-avoiding ascent sequences*, Sém. Lothar. Combin. 87B (2023), §2, conjectured from 2000 coefficients that

    l_n ~ (13 sqrt(2)/768) n^(-3/2) exp(pi sqrt(13n/6)).

We prove exactly this full asymptotic, including its constant and power of n.

The input enumerator is the established Castiglione–Frosini–Munarini–Restivo–Rinaldi formula, as reproduced in equation (1.1) of the source:

    L(q)=1+sum_{k>=1} q^k f_{k-1}(q)/[(q)_{k-1}(q)_k],
    f_0=1, f_1=1+2q-q^2,
    f_k=2f_{k-1}-(1-q^k)^2 f_{k-2} (k>=2),

where (q)_k=prod_{i=1}^k(1-q^i), (q)_0=1. The proof below derives a coefficient comparison with an explicit positive eta-product. It does NOT infer a pointwise coefficient asymptotic from a real-axis asymptotic of L(q).

Original source: https://arxiv.org/abs/2109.09928v3 ; https://arxiv.org/pdf/2109.09928 ; journal https://www.mat.univie.ac.at/~slc/wpapers/lattpath/GuttmannKotesovec/GuttmannKotesovec.pdf ; established enumerator https://doi.org/10.1016/j.ejc.2006.06.020 ; https://oeis.org/A126764 (currently retains conjectural status). Scoped searches on 2026-12-03 for L-convex area asymptotics and A126764 found the source and enumerator, not a subsequent proof. Full source text inspected, page images unavailable; final priority assessment and independent reviews required. The 201-avoidance conjecture is a separate original problem in the same paper.

## 2. First-order q-difference and positive correction

Put f_{-1}=1; then the recurrence also holds for k=1. Set g_0=1 and g_k=f_{k-1}/(q)_k for k>=1, and G(q,z)=sum_{k>=0}g_k z^k. For k>=2,

    (1-q^k)g_k=2g_{k-1}-(1-q^(k-1))g_{k-2},

while (1-q)g_1=1. Summing with z^k gives the exact inhomogeneous equation

    (1-z)^2 G(q,z)=(1+q z^2)G(q,qz)-z.             (1)

Define the homogeneous solution, normalized to constant 1 in z,

    H(q,z)=prod_{i>=0} (1+q^(2i+1) z^2)/(1-q^i z)^2,
    H_j(q,z)=prod_{0<=i<j} (1+q^(2i+1) z^2)/(1-q^i z)^2.

Then H_0=1 and H(q,z)=((1+qz^2)/(1-z)^2) H(q,qz). Both series have nonnegative coefficients in q,z. Observe that the constant function 1/2 satisfies (1) with an extra residual +(1-q)z^2/2 on its left-minus-right side. Consequently, subtract (1+H)/2 from G and iterate (1) to obtain the exact identity

    G(q,z)=(1+H(q,z))/2 - (1-q) R(q,z)/2,            (2)
    R(q,z)=sum_{j>=0} q^(2j) z^2 H_j(q,z)/(1-q^j z)^2.

The iteration is justified formally: the residual has zero constant in z, and replacing z by q^J z makes each positive-z-degree term tend coefficientwise to zero in q as J grows. All series in the identity are well-defined in the formal variables, and R has nonnegative coefficients.

Define a linear map T on bivariate series by

    T(sum_{k>=0} h_k(q) z^k)=sum_{k>=1} q^k h_k(q)/(q)_{k-1}.

This map is well-defined coefficientwise and preserves nonnegativity. The established enumerator is L(q)=1+T(G). Thus, with B=T(H), D=T(R),

    L(q)=1+B(q)/2-(1-q)D(q)/2.                      (3)

Our goal is to show coefficientwise asymptotic B_n~P_n, D_n=o(P_n) for the explicit product

    P(q)=(q)_infty^(-1) H(q,q)
        =prod_{j>=1}(1-q^j)^(-3) prod_{j>=3 odd}(1+q^j).

This product has nonnegative, nondecreasing coefficients P_n. For brevity, X<=_c Y means all coefficients of Y-X are nonnegative.

## 3. Asymptotic coefficients of the comparison product

Write E_m(q)=(q^m;q^m)_infty=prod_{j>=1}(1-q^(mj)). The odd distinct-parts factor satisfies

    prod_{j>=1 odd}(1+q^j)=E_2(q)^2/(E_4(q) E_1(q)).

Consequently

    P(q)=E_2(q)^2/[(1+q)E_4(q) E_1(q)^4].

For z in the right half-plane, as z tends to zero with |Im z|<=Delta Re z for a fixed Delta>0, the classical Dedekind eta inversion gives, uniformly in that sector,

    E_m(exp(-z))=(2pi/(m z))^(1/2)
          exp(-pi^2/(6m z)+m z/24)(1+O(exp(-c_Delta/|z|))).

Indeed the transformed product has base exp(-4pi^2/(m z)), whose modulus is exponentially small uniformly in the sector. Use the square-root branch positive for z>0. Substitution gives

    P(exp(-z)) ~ (1/2)(z/(2pi))^(3/2) exp(gamma/z),
    gamma=13 pi^2/24.

In particular the real asymptotic holds, and since Re(1/z)<=1/|z| the same formula provides the required complex sector bound

    |P(exp(-z))| << |z|^(3/2) exp(gamma/|z|).

Apply Ingham's Tauberian theorem in the precise version of Bringmann–Jennings-Shaffer–Mahlburg, *On a Tauberian theorem of Ingham and Euler–Maclaurin summation*, Theorem 1.1, https://doi.org/10.1007/s11139-020-00377-5 (also https://arxiv.org/abs/1910.03036). For a nonnegative weakly increasing coefficient sequence with radius at least one, real asymptotic lambda t^beta exp(gamma/t) and the displayed sector bound, its coefficient asymptotic is lambda gamma^(beta/2+1/4)/(2sqrt(pi)) n^(-beta/2-3/4) exp(2sqrt(gamma n)). Here P is analytic for |q|<1; its coefficients increase because P contains (1-q)^(-1) times a positive series. Thus

    P_n ~ (13 sqrt(2)/384) n^(-3/2) exp(pi sqrt(13n/6)).       (4)

We shall also use the positive product

    U(q)=(1-q)P(q)/(1+q^3)
        =(1-q)^(-2) prod_{j>=2}(1-q^j)^(-3)
                      prod_{j>=5 odd}(1+q^j).

It is analytic in the disk, has nonnegative nondecreasing coefficients, and its sector asymptotic is obtained by multiplying the previous one by z/2. The same theorem, now beta=5/2, gives U_n/P_n=O(n^(-1/2)). The ordinary partition coefficients p_n of E_1^(-1) have the classical Hardy–Ramanujan asymptotic (or apply the same theorem with gamma=pi^2/6<13pi^2/24), hence p_n=o(P_n).

## 4. The finite-partition denominator is negligible at coefficient level

By nonnegativity,

    0 <=_c P-B
        = E_1^(-1)+sum_{k>=1} q^k h_k(q)
                       [E_1^(-1)-(q)_{k-1}^(-1)],

where h_k=[z^k]H. The partition difference counts partitions with at least one part of size >=k. Mark and remove such a part (or count all choices of its size), giving

    E_1^(-1)-(q)_{k-1}^(-1) <=_c E_1^(-1) q^k/(1-q).

Using this termwise upper bound and the homogeneous q-difference for H gives

    P-B <=_c E_1^(-1)+ E_1^(-1) H(q,q^2)/(1-q)
         = E_1^(-1)+(1-q)P/(1+q^3)
         = E_1^(-1)+U.

All products used as bounds are positive series, including U by its explicit product form. By Section 3, p_n+U_n=o(P_n). Therefore B_n~P_n.

## 5. The inhomogeneous correction is negligible at coefficient level

Write R_j=q^(2j)z^2 H_j/(1-q^j z)^2 and J_j=H_{j+1}-H_j. Each J_j has nonnegative coefficients, since with w=q^j z,

    J_j=H_j [2w-(1-q)w^2]/(1-w)^2.

We have two coefficientwise inequalities:

    R_j <=_c J_j,     R_j <=_c w J_j.                         (5)

For the first subtract R_j: the quotient multiplying H_j is [2w-(2-q)w^2]/(1-w)^2, whose coefficients at w^m for m>=1 are 2+q(m-1). For the second subtract R_j from wJ_j: the corresponding quotient is [w^2-(1-q)w^3]/(1-w)^2, with coefficients 1+q(m-2) for m>=2. Thus the inequalities hold even formally in both variables.

Since (q)_{k-1}^(-1)<=_c E_1^(-1) and R is positive,

    D <=_c E_1^(-1) R(q,q).

To bound its n-th coefficient, choose t_n=sqrt(gamma/n), q_n=exp(-t_n), and J=floor(log n/(4 t_n)). For j<J use the first inequality in (5), which telescopes to

    sum_{j<J} R_j(q,q) <=_c H_J(q,q)-1.

The contribution to D_n is therefore at most q_n^(-n) E_1(q_n)^(-1) H_J(q_n,q_n) by nonnegativity. Compare to the full product evaluated at q_n:

    H(q_n,q_n)/H_J(q_n,q_n)
       >= exp(2 sum_{i>=J} q_n^(i+1))
       = exp(2 q_n^(J+1)/(1-q_n))
       >= exp(c n^(1/4))

for a fixed c>0 and large n. Here we used -log(1-x)>=x, ignored the numerator factors >=1, and q_n^J>=n^(-1/4). The real product asymptotic and (4) give q_n^(-n) P(q_n)/P_n=O(n^(3/4)). Thus the early contribution is o(P_n).

For j>=J use the second inequality of (5):

    R_j(q,q) <=_c q^(j+1) J_j(q,q).

Every series E_1^(-1) J_j(q,q) has nonnegative weakly increasing coefficients, since it has an explicit factor (1-q)^(-1) times a positive series. Extend these coefficients by zero to negative indices. Its coefficient at n-j-1 is therefore <= its coefficient at n-J-1. Summing over j>=J and telescoping gives the bound

    [q^n] E_1^(-1) sum_{j>=J} R_j(q,q)
       <= [q^(n-J-1)] E_1^(-1) (H(q,q)-H_J(q,q))
       <= P_(n-J-1).

This argument uses monotonicity of the individual products, not a false coefficientwise comparison of different monomials. Since J is of order sqrt(n) log n, (4) implies P_(n-J-1)/P_n ->0: the difference of the square-root exponential arguments tends to -infinity (indeed is asymptotic to -(log n)/4). The late contribution is also o(P_n).

We have proved D_n=o(P_n). As P_(n-1)/P_n->1, |[q^n](1-q)D| <= D_n+D_(n-1)=o(P_n).

## 6. Conclusion

Equation (3), the coefficient estimate B_n~P_n, the correction estimate, and (4) now give

    l_n ~ P_n/2
        ~ (13 sqrt(2)/768) n^(-3/2) exp(pi sqrt(13n/6)).

This establishes every parameter of the original conjecture. The only analytic theorem used for coefficient transfer is the rigorously stated Ingham theorem applied to explicit eta-products satisfying its complex bound and coefficient monotonicity; no monotonicity assertion or complex estimate for L itself is needed.

Exact finite diagnostic: run python3 sims/check_lconvex_agent19.py from the problem directory. It independently computes the input recurrence and both positive products, checks the identity (2), its transform (3), inequalities (5), and the upper bound in Section 4 through total degree 40, and matches the 37 OEIS A126764 coefficients n=0..36. Local PASS. These finite checks are not a premise of the asymptotic proof.

Review checklist: exact normalization of f_{-1}, inhomogeneous q-difference and positive formal correction; all coefficientwise inequalities; product constants and correct Ingham sector hypotheses; early/late cutoff estimates and monotonicity at shifted coefficient indices. One original full conjecture candidate, no verified-count increment before independent A/B and final priority.
