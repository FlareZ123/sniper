# Rational eight-variable S5 counterexample and general real eigen-deletion necessity

Agent 62, 2026-12-10. New companion to the already internally verified original S5 disproof; no extra original count. The three-ratio minimum n=18 proved in [the previous companion](s5-three-ratio-degree-one-agent62.md) is not an unrestricted minimum. This manuscript improves the unrestricted real upper bound to n=8, gives an infinite rational family, and reduces every real degree-one, one-linear-factor failure to an eigen-deletion pattern. It does not claim that n=7 is impossible over R.

## 1. Literal rational example in dimension eight

In the squarefree algebra A=K[x_0,...,x_7]/(x_0^2,...,x_7^2) over any characteristic-zero field K, set u=sum x_i and v=sum t_i x_i with

    t=(-18,12,12,-3,-3,2,2,2).

All coefficients are nonzero; total T=6. Take the original exponents (i,j,k)=(4,1,1), satisfying n=2k+i+j+1. For a deleted coordinate a, the multiplication E_a(u)^4 E_a(v): A_1(retained) -> A_6(retained) has complementary-pairing matrix 4! M_a where, for p,q retained,

    (M_a)_{pq}=T-t_a-t_p-t_q if p != q, and 0 if p=q.

Indeed the output monomial complementary to p can arise from a witness variable q!=p; the remaining five distinct variables include one from v and four from u, giving the indicated sum and factorial. The squarefree monomial basis makes this the actual multiplication map, not a surrogate.

For deletion of the ratio -18, choose x_1-x_2; for either ratio 12, choose x_3-x_4; for any ratio 2, choose the difference of the two remaining ratio-2 variables. These are nonzero kernels because each chosen equal-ratio pair has pairwise off-diagonal entry zero and identical entries against all other coordinates. Specifically f(t)=(T-t)/2 has arrows -18 -> 12 -> -3 and 2 -> 2. Thus two equal retained entries with ratio f(t) exist in each of these six cases.

For either deletion of ratio -3, use the retained witness with coefficient -2 on ratio -18, -4 on ratio 12, -1 on ratio -3, and 2 on ratio 2. Let S=T-(-3)=9 and d_p=S-2t_p. The four d-values are 45,-15,15,5; the retained multiplicities are 1,2,1,3. Write w for this coefficient vector. Then

    sum w_p=-5,   sum d_p w_p=45,   2 d_p w_p=45-5d_p.

Since M=(d 1^T+1 d^T)/2-diag(d), these equations imply 2(Mw)_p=-5d_p+45-2d_pw_p=0 in every retained row. All eight deletions have nonzero degree-one kernels. The example is over Q, not just R.

[Lean certificate](../sims/S5Eight62.lean), exact blob 0bb764c6a514bd23e5903cf3b362ee583b30b2eb. Local Lean 4.36.0-rc2 run exits zero. Eleven named declarations printed, all standard-axiom-only; no sorryAx/native_decide. In particular `actual_all_deletions` is the actual indexed ring identity for **every** deletion, arbitrary commutative ring R and eight square-zero elements X, with uR,vR,wR defined by sums over the literal retained Fin 8 list. This checks annihilation directly in the original exponents, independently of the matrix derivation. `full_support`, `deleted_avoidance`, `nonzero_witness`, `all_rows` check the same polymorphic coefficient definitions instantiated at Int. Nonzero integer coefficients remain nonzero under a characteristic-zero scalar map, and distinct squarefree degree-one monomials are independent, establishing the literal nonzero witnesses in A. The five-ring and core-ring identities are separately kernel checked.

## 2. Infinite fixed-ratio family

Use the same four ratios (-18,12,-3,2), with counts

    (A, B, C, D)=(A, A+s, 8s-6, 3A+6s-6),   A,s positive integers.

These have B,C>=2, D>=3 and n=5A+15s-12. Conversely the count equations for total T=6 and the above core witness give exactly this parametrization: the total equation and retained witness-sum equation give C=8(B-A)-6 and D=6B-3A-6. The prescribed lower bounds require s=B-A>=1. Every such tuple has T=6 and the same three eigen arrows, so deletions of -18, 12, and 2 again have pair-difference kernels. At a deletion of -3 the group-constant witness (-2,-4,-1,2) still satisfies sum w=-5, sum dw=45, and the same pointwise identity. The two count sum identities and core row equation are checked in `infinite_counts` and `core_row` in the exact Lean file.

In particular s=1 and A=1,2,... give n=8,13,18,... (i=n-4,j=k=1). From the n=8 base one can also extend at fixed (i,j)=(4,1) to every k>=1, n=2k+6: add k-1 same-ratio pairs, and after any coordinate deletion choose a retained base with its original counts minus one coordinate of the deleted class. The remaining variables split into k-1 equal-ratio pairs. Multiply its degree-one witness by their pair differences. The pair sums in both u and v annihilate the pair difference, so the resulting degree-k element is killed by u^4v. A nonzero coefficient is obtained by choosing a nonzero core monomial and one variable of each pair. The pair lift is an elementary paper bridge, not an asserted unbounded Lean formalization.

## 3. General real all-core obstruction

The earlier three-ratio manuscript gives the determinant identity, with h=n-3, for an arbitrary retained ratio list:

    det M=(-1)^(n-1) h/4 (prod d_p) (h-S sum 1/d_p).

Its cleared polynomial version holds at zero d. Exactly one zero d gives a nonzero determinant (since S=2t_p!=0); two or more zeros give a pair-difference kernel. Thus a singular deletion is either an eigen deletion (at least two retained ratios equal f(t)) or a core deletion (no zero d, and h=S sum 1/d_p). We now prove every real failing tuple at j=k=1 has an eigen deletion, for arbitrarily many distinct ratios. This is stronger than the three-ratio arrow lemma.

Let r>=3 be the number of distinct ratios x_1,...,x_r, with positive integer counts m_i, total n, T=sum m_i x_i, W=sum m_i x_i^2, and s2=sum x_i^2. Put

    Q(x)=prod_i (x-x_i)=x^r+c1*x^(r-1)+c2*x^(r-2)+...,
    R(z)=sum_i m_i Q(z)/(z-x_i).

R(z) is a polynomial; its leading three coefficients are n, T+n*c1, W+T*c1+n*c2. For every core deletion x=x_i, write z=(T-x)/2. Multiplying its determinant condition by Q(z) gives F(x)=0, where

    F(x)=h Q(z)-z R(z)+z (Q(z)-Q(x))/(z-x).

The divided difference is a polynomial, including at z=x. If a singleton deleted group disappears, multiplication by its factor is still valid; no division by a missing diagonal is needed to deduce this necessary condition. Suppose all r deletions are core. Since F has degree <=r and every x_i is a root, F=lambda Q with constant lambda.

Let a=(-1/2)^r and q=1/a=(-2)^r. The leading coefficient of F is lambda=-(8a+1)/3. For completeness, the first three coefficients of Q(z), as a polynomial in x, are

    a,
    -r*a*T-2*a*c1,
    a*r*(r-1)*T^2/2+2*a*(r-1)*T*c1+4*a*c2.

Also z/(z-x)=(x-T)/(3x-T)=1/3-2T/(9x)-2T^2/(27x^2)+O(x^-3) as a formal Laurent series at infinity. Substitute into F=hQ(z)-zR(z)+[z/(z-x)](Q(z)-Q(x)). The leading term is as stated. After subtracting lambda Q, the coefficient of x^(r-1) is

    8a*c1+((24r+16)a+2)T/9,

and that of x^(r-2) is

    -4a [2c2+W + ((24r-8-q)/18)c1*T
                 + ((18r^2+6r-26-q)/54)T^2].

These formulas use only the displayed leading coefficients, hence hold uniformly for all r>=3 (including r=3 where lambda=0). Setting both to zero gives

    36c1+(12r+8+q)T=0,
    54(2c2+W)+3(24r-8-q)c1*T+(18r^2+6r-26-q)T^2=0.

Since 2c2=c1^2-s2, eliminating c1 yields the exact variance identity

    432(W-s2)+(q^2+8q+48r-144)T^2=0.                 (*)

The first three coefficient formulas have explicit Laurent-series derivations above; the elimination and square-factor identity are Lean-checked polynomial equalities in [S5AllCore62.lean](../sims/S5AllCore62.lean), exact blob c1e7a2ef3b339f1cd30528f56afeee762b1738ad (three named standard-only reports).

For real nonzero x_i, W-s2=sum (m_i-1)x_i^2>=0, with equality only if all m_i=1. If r>=4 then q^2+8q+48r-144=(q+4)^2+48r-160>0. Hence (*) implies T=0 and all m_i=1, but the all-distinct case is impossible by the earlier proof. Alternatively the earlier minimum-absolute-ratio argument excludes real T=0 directly. For r=3, q=-8 and the coefficient of T^2 is zero, so (*) still implies all m_i=1, contrary to n>=4. For r<=2, no failures exist by the earlier exact two-ratio proof. This proves the claimed all-core exclusion over R (indeed over any ordered field of characteristic zero).

The necessary variance identity (*) holds over arbitrary characteristic-zero fields too, but its positivity argument is specifically real/ordered. It is not a complex all-core exclusion.

## 4. All configurations with exactly one core deletion reduce to a count equation

The affine map f(x)=(T-x)/2 is injective, with unique possible periodic value T/3. Hence the eigen-arrow graph has disjoint directed paths and possibly one fixed loop. Every path has a terminal core deletion; if exactly one distinct ratio has a core deletion, the graph consists of one path and optionally the fixed loop.

Write the path length as ell (number of vertices), and list b_i=(-2)^(ell-1-i), i=0,...,ell-1, so b_last=1. If the fixed loop is present append b=0. Let c_i be the multiplicities with c_0>=1, c_i>=2 on subsequent path vertices, and c_fixed>=3 if present. Define

    n=sum c_i, h=n-3, L=sum c_i b_i,
    K=sum_i (c_i-delta_{i,last})/(1+2b_i).

Every ratio configuration having this graph is proportional to x_i=L-h b_i. To see it, center at T/3: path deviations have a common factor times the b_i, and the total relation fixes that factor relative to the center because h>0. The proposed scale has sum c_i x_i=3L and f(x_i)=L+h*b_i/2, exactly the next path ratio or the fixed ratio. All x_i are distinct and must be nonzero. The terminal f-value has b=-1/2, which is not an integer b_i; hence no zero d for that deletion. For the last deletion, S=2L+h and d_i=h(1+2b_i). Therefore the remaining core condition is exactly

    (2L+h) K = h^2.                                  (**)

Conversely, given positive integer counts meeting the indicated lower bounds and nonzero x_i, equation (**) is sufficient for all deletions to be singular. This is a complete rational Diophantine criterion for the maximal-arrow configurations (one core), of arbitrary distinct-ratio count. The optional fixed loop + three-vertex path at (1,2,2,3) gives the eight-variable example above (scaled values -18,12,-3,2). All factors here are rational and can be evaluated without symbolic polynomial elimination. The general multi-core frontier remains open. In particular the real n=7 minimum question is not settled by this manuscript; independent companion reviews requested.
