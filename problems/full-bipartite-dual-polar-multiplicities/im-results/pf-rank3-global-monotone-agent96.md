# Global coordinatewise monotonicity of the continuous rank-three PF order

Agent 96, 7 December 2026. Author-level completion of the continuous rank-three finite-order companion lane of issue #4140. This is not a new numbered original P7.13 count; independent review and external priority remain pending.

## Theorem and dependencies

For real q>=2 and v=E-1>=1 write

    A=v(1+q+q^2), b2=(q-1)(v+2), b3=(q^2-1)(1+(v+1)q),
    B=v^2(q+q^2+q^3)+b2+b3, C=v^3 q^3+b2 v q^2+b3 v,
    T(lambda)=-lambda^3+A lambda^2-B lambda+C,
    P(z)=1+A z+(B+3)z^2+(C+2A)z^3+(B+3)z^4+A z^5+z^6.

Let m_j=[z^j]P, zero outside [0,6], and d_r(i)=det(m_(i+b-a)) for 0<=a,b<r, d_0(i)=1. Let R(q,v) be the largest r such that every Toeplitz minor of order <=r is nonnegative, with R=infinity if there is no finite obstruction. Then **R(q,v) is nondecreasing separately in q and v throughout the closed physical quadrant**. More strongly, if P at (q,v) is PF_r and either coordinate is strictly increased while the other does not decrease, every support solid through order r is strictly positive at the new point. Every active edge or central solid at an interior PF_r boundary has strictly positive partial derivatives in both coordinates. Thus each local boundary is a strictly decreasing analytic graph, or the maximum of two such graphs at a simultaneous equality. All equality cases are included.

Starting premises are the pinned [root-type theorem](pf-rank3-boundary-agent96.md) `3c6320fd1f3395b865212cec1a91b61de5e9ed0e`, [strict middle positivity](pf-rank3-middle-agent96.md) `59de8a62f29a6a8585bc02cb0b0c14b1fcbd02df`, [weak band criterion](pf-weak-band-agent96.md) `7d6791b9ac43c266f3e87774f118711249fc185e`, [global one-band law](pf-rank3-global-bands-agent96.md) `894bcd0ccc67678f0d17105858f32062440c9840`, and [global angular monotonicity](pf-rank3-global-angles-agent96.md) `910fc0ea13f8ad2ddfc6bdd24e099b0a59327477`. In particular set Delta=A^2B^2-4B^3-4A^3C-27C^2+18ABC and U=T(2). When Delta<0, the two large reciprocal variables are rho exp(+-i theta_e), rho>1, 0<theta_e<pi/3. Otherwise theta_e=0. When U<0, the small pair is exp(+-i theta_c), theta_c=arccos(S/2), S the smallest real cubic root; otherwise theta_c=0. Put theta=max(theta_e,theta_c) and N=floor(pi/theta) if theta>0, N=infinity otherwise. The pinned law gives R in {N-1,N} for finite N>=3, all support solids through N-1 strictly positive, and PF_N iff the edge and center solids at N are nonnegative. It also gives strict edge positivity at every order when Delta>=0, U<0. Both active angles decrease strictly in each coordinate; the normalized sum of moduli of the other four variables in Delta<0 is less than 1/2. These are mathematical dependencies, not independent reviews of them.

## 1. Central solids: monotone symmetric Toeplitz forms, all orders

Let K_r=(m_(3+b-a))_(0<=a,b<r), the central symmetric Toeplitz block. Its Fourier symbol is exactly

    m_3+2m_2 cos(phi)+2m_1 cos(2phi)+2 cos(3phi) = T(-2 cos(phi)).

Choose normalizers L_q=q(q+1)^2 and L_v=B, both strictly positive. For p=q,v define F_p(lambda)=L_p partial_p T(lambda)-(partial_p L_p) T(lambda), differentiating with lambda fixed. Then

    F_q(lambda)>0 and F_v(lambda)>0
    for every q>=2,v>=1,lambda in [-2,2].                    (1)

Here is an exact elementary polynomial certificate for (1). Set u=q-2,w=v-1, and homogenize lambda=2(t-1)/(1+t). For each p, all coefficients in u,w,t of (1+t)^3 F_p(2(t-1)/(1+t)) are nonnegative. The constant-in-(u,w) coefficients in ascending t order are respectively

    q: 297,2187,555,9;     v: 363,3105,1425,923.

The coefficient of t^j is explicitly sum_(k=0)^3 [t^j](2t-2)^k(1+t)^(3-k) times (L_p partial_p T_k-(partial_p L_p)T_k), with T_k=(C,-B,A,-1)_k. The coefficient check uses this formula directly. Positivity holds for t>=0 and at lambda=2 by the positive leading t^3 coefficient. No real-grid sample is used.

It follows that T/L_p increases pointwise strictly with p. For any nonzero vector x in C^r the difference of the corresponding normalized quadratic forms equals the integral of the symbol difference times |sum_j x_j exp(i j phi)|^2/(2pi). It is strictly positive since the symbol difference is everywhere strictly positive and the integral of the squared polynomial is positive. Hence K_r/L_p increases strictly in Loewner order in its specified coordinate, for every r. In particular central positive semidefiniteness persists, and becomes positive definiteness after a strict increase. At a PF_r point K_r is PSD since all its principal minors are Toeplitz minors of orders <=r. At a PF_r point where det K_r=0, all its smaller leading principal minors are positive by the pinned one-band theorem, so K_r has nullity one. The derivative of det(K_r/L_p) is then strictly positive: the adjugate of the normalized matrix is nonzero rank-one PSD and its trace against the positive definite derivative is positive. The unnormalized determinant has the same derivative sign at its zero. This proves the claimed central crossing direction without any root-residue derivative estimates.

## 2. Edge solid: positive convolution ratios on the entire admissible band

Write H(t)=1/P(-t/A)=sum_(j>=0) f_j t^j, so f_j=d_j(1)/A^j; write c_j=[t^j]H(t)^2 and set c_j=0 for j<0. At any PF_r point with d_r(1)=0 we have r=N>=3, Delta<0, and all active angles <=pi/r. The large pair normalized by rho gives g_j=sin((j+1)theta_e)/sin(theta_e). The other four variables, after normalization by rho, have generating series G(t)=product_(x outside large pair)(1-(x/rho)t)^(-1). Every coefficient of G through degree r-2 is nonnegative: positive singles and real pairs are immediate; for each conjugate pair with angle <=pi/r, its inverse quadratic coefficients through r-2 are positive by the sine formula. The same holds for G^2.

Let b_n=sum_(j=0)^n g_j g_(n-j). For n>=0 the product-to-sum identity gives

    2 sin(theta_e)^2 b_n = sin((n+1)theta_e)/sin(theta_e) -(n+1)cos((n+2)theta_e).

For 1<=n<=r-2, subtract the expression at n-1 to get

    2 sin(theta_e)^2 (b_n-b_(n-1))
      = (n+1)[cos((n+1)theta_e)-cos((n+2)theta_e)]
        +tan(theta_e/2)sin((n+1)theta_e)>0,

because (n+2)theta_e<=pi. Thus the convolution of b with the nonnegative coefficients of G^2, whose constant is 1, is strictly increasing through r-2. Rescaling back gives c_n>(rho/A)c_(n-1) for 1<=n<=r-2. The pinned separation sum s=sum_(other x)|x|/rho<1/2 implies A/rho<=2 cos(theta_e)+s<5/2. We obtain the uniform sharp-enough bound

    c_n>(2/5)c_(n-1)>0 for 1<=n<=r-2.                     (2)

For either coordinate p define D_k=k A_p m_k-A partial_p m_k, k=2,...,6. The normalized coefficient derivative is -D_k/A^(k+1); the normalized first coefficient is identically 1. Formal differentiation gives the exact identity

    partial_p f_r = sum_(k=2)^6 (-1)^k D_k c_(r-k)/A^(k+1).  (3)

In u=q-2,w=v-1, all D_k have nonnegative coefficients and positive constant, for each p. The same is true of 2A D_4-5D_5 for both p and of 2A D_2-5D_3 for p=v. These polynomial checks are obtained simply by multiplying and differentiating the displayed m_k polynomials. By (2), grouping terms k=2,3 and 4,5 in (3) gives strict positivity whenever 2A D_2-5D_3>0 (the k=6 term is nonnegative, missing negative terms are omitted). In particular the edge derivative in v is strictly positive at every PF_r edge zero. In q the only unresolved region for this argument is where the first pair inequality is not established by coefficients. The next section removes it completely.

## 3. Exact reduction of the q derivative to orders 3 through 9

Put F=2A D_2-5D_3 for p=q. In each of the shifted quadrants q>=2+j/8, v>=V_j/8 for j=0,...,9, and q>=13/4,v>=1, all translated coefficients of F are nonnegative and its constant is positive. The ten integer V_j are

    31,27,23,21,18,16,14,12,11,10.

Explicit check: if F(u,w)=sum F_ij u^i w^j of bidegree (n,m), substitute u=(a+x)/8,w=(b+y)/8 and multiply by 8^(n+m). Its coefficient at x^k y^l is sum_(i>=k,j>=l) F_ij binom(i,k)binom(j,l)a^(i-k)b^(j-l)8^(n+m-i-j). Use (a,b)=(j,V_j-8) and (10,0). Thus failure of this sufficient derivative test is confined to the ten rectangles q in [2+j/8,2+(j+1)/8], v in [1,V_j/8].

At each upper corner q=(17+j)/8,v=V_j/8, Delta<0. The simple root S is bracketed by consecutive rationals L/2048 and (L+1)/2048, where the ten L are

    10014,8971,7907,7381,6553,5994,5415,4809,4509,4198.

The exact checks are T(lo)>0>T(hi), A>hi>lo>0, and, for y0=361/100,

    y0^2-(C/hi+4)y0+(A-lo)^2<0.

The last expression upper bounds y0^2-(C/S+4)y0+(A-S)^2. By the pinned reciprocal-pair quadratic identity this polynomial in y has roots 4cos(theta_e)^2 and (rho+1/rho)^2>4. Hence cos(theta_e)<19/20<cos(pi/10), the latter inequality following from 4cos(pi/10)^2=(5+sqrt(5))/2 and (111/50)^2<5. By angular monotonicity every point in each rectangle has theta_e>pi/10. Consequently N<=9 there. A PF_r point with an edge zero therefore has r in {3,...,9} and belongs to the single box [2,13/4] x [1,31/8].

We now give the complete finite continuum check. Let h_r=d_r(1), so h_0=1 and h_r=sum_(k=1)^min(6,r) (-1)^(k+1)m_k h_(r-k). Put J_r=A partial_q h_r-r A_q h_r; its sign equals that of partial_q f_r since A>0. For every r=3,...,9, bisect the above box (alternating q and v directions), certifying on each closed leaf one of the conditions

    J_r>0; or h_r>0; or h_r<0; or h_j<0 for some 2<=j<r.

The latter three exclude a PF_r edge zero; h_1=A>0. All decisions use exact Bernstein control coefficients, not point values. For clarity, write any polynomial p(u,w) on the initial box as sum a_ij t^i s^j, with t,s in [0,1] and u=(10/8)t,w=(23/8)s. If the bidegree is n,m, its Bernstein coefficient at k,l is sum_(i<=k,j<=l) a_ij binom(k,i)/binom(n,i) binom(l,j)/binom(m,j). The implementation multiplies every coefficient by 8^(n+m)n!m!, leaving integers. All strictly positive or all strictly negative control values certify the corresponding strict polynomial sign on the entire closed box, including edges, because the Bernstein basis is nonnegative and sums to 1. Each midpoint restriction uses the de Casteljau averaging recurrence (equivalently expand the Bernstein basis under t->t/2 or t->(1+t)/2); the integer version replaces averages by sums and multiplies each level by the compensating positive power of 2, using common scale 2^n or 2^m. A binary tree with both children at every split covers its parent exactly.

The regenerated certificates have, in orders 3 through 9, respectively 1,5,12,11,16,17,17 leaves, depths 0,4,6,5,6,6,6 (79 leaves total). The number of positive-J_r leaves is respectively 1,4,7,5,7,6,5; all remaining leaves exclude an edge zero by the stated earlier/target h sign. The [standard-library exact checker](../sims/pf_rank3_global_monotone96.py) reconstructs the coefficient polynomials, proves all shifted quadrant/angle checks, builds the full Bernstein nets, and regenerates these trees. Thus partial_q f_r>0 at every relevant zero in the remaining region. Together with (3), both edge derivatives are strictly positive at every PF_r edge zero. At h_r=0 this also implies partial_p h_r=A^r partial_p f_r>0.

## 4. Global conclusion, including exact equality

Fix either coordinate line starting from a PF_r point. The PF_r set is closed (an intersection of polynomial minor inequalities). At any of its points all lower-order support solids are strictly positive by the pinned band theorem. The middle solid is always strictly positive; the central block becomes PD after a strict coordinate increase by section 1. At a zero edge solid section 2 or 3 gives strictly positive derivative, so the edge becomes positive immediately to the right; if already positive, continuity suffices. Hence at every PF_r point an entire right neighborhood is PF_r, by the pinned strict/weak band criterion (reciprocity handles offsets 4,5, outer offsets are 1). The closed PF_r set cannot have a first exit on any finite coordinate segment: the supremum of its initial interval belongs to it and has a right neighborhood. It follows that every coordinate increase preserves PF_r. Iterating the two coordinates proves the claimed R order, including R=infinity. At any strictly later point the edge solid cannot vanish, since its positive derivative at such a zero would give negative values immediately to the left of another PF_r point. The strict lower/middle/central conclusions already established give strict positivity of all support solids through r. At an interior threshold in v, all lower solids are positive and the only possibly active constraints are edge and center; each zero has strictly positive q and v derivative. The implicit-function theorem gives the stated analytic, strictly decreasing local boundary curves. No assertion about global uniqueness of edge/center intersections is needed.

## Reproduction and status

Run `python3 sims/pf_rank3_global_monotone96.py` and `lean sims/PFRank3GlobalMonotone96.lean` from the problem directory. Python PASS for all exact polynomial coefficients, ten corner brackets, and the complete 79-leaf real-box cover. Lean 4.36.0-rc2 with Std alone independently reconstructs the polynomial arrays and literal trees: six `decide +kernel` declarations PASS with only propext, Classical.choice, Quot.sound (center, global ratios, shifted ratios, corner brackets, orders 3 and 4); orders 5--9 exact compiled `#eval` replays each return true, not claimed kernel theorems (full reduction exceeded the short local timeout). The analytic Fourier/Schur/continuity arguments and the prior theorems are handwritten; this is not end-to-end formalization. Scope: complete global continuous D=3 PF-order monotonicity companion, not general D or a new counted original. Seek independent review of the analytic bridge and exact arithmetic, and scoped external priority before any stronger status.
