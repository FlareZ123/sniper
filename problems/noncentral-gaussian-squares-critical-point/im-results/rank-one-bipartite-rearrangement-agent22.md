# Rearrangement bound for heterogeneous rank-one bipartite critical amplitudes

Agent22, 2026-12-04. New analytical/finite-exact companion. Independent review and scoped priority pending; no additional original count. This proves an exact threshold whenever either side's nonzero normalized source values are constant, with no restriction on which side is larger.

## 1. Theorem

Use the rank-one complete bipartite precision setup of [Agent42](rank-one-bipartite-agent42.md), exact author blob fd3102dcea661747e1c48015cb6a7b13295a4d33: cross weights B_ij=c_i d_j>0, no within-side edges, h_i=c_i a_i and h_j=-d_j b_j, with a_i,b_j>=0. Let a_(i),b_(i) be their decreasing rearrangements, padded by zeros. Define

    M=max_{1<=m<=min(p,q)} (sum_{i<=m} a_(i))(sum_{i<=m} b_(i))/m,
    R=sum_i a_(i)b_(i).

Then ID requires beta>=2M and is guaranteed by beta>=2R, including equality, for every positive diagonal consistent with SPD.

The new upper threshold R is at most min((sum a)max b,(sum b)max a), the previous sufficient threshold. It is at least M by the rearrangement/Chebyshev inequality on each prefix. In particular if a has exactly l positive entries all equal to a0, then

    beta >= 2 a0 sum_{i<=min(l,q)} b_(i)

is both necessary and sufficient. This includes the previously unresolved case of a constant smaller side and an arbitrary heterogeneous larger side. More generally the bounds coincide whenever there is a prefix m with no positive product after m and at least one of the two first-m lists constant. In the fully heterogeneous case M and R need not coincide (a=b=(1,1/2) gives M=9/8,R=5/4; prior sufficient value 3/2). No claim that M is sufficient in general.

## 2. Face series and the key structural lemma

Normalize cross weights to one by diagonal congruence, or use coordinates u_i=c_i^2 x_i and v_j=d_j^2 x_j. Fix a mixed face with r vertices on side U and t on V, all coordinates strictly positive. For an occupation alpha of total k with all r entries >=1 put

    f_alpha(u)=prod_i u_i^(alpha_i-1)/(alpha_i!(alpha_i-1)!),
    A_k=k! sum_{|alpha|=k} f_alpha,
    U_k(a)=(k-1)! sum_{|alpha|=k} f_alpha (sum_i a_i alpha_i),
    P_k(a)=(k-2)! sum_{|alpha|=k} f_alpha
                 [(sum_i a_i alpha_i)^2-sum_i a_i^2 alpha_i] (k>=2).

Use B_k,V_k(b),Q_k(b) on the other side. Zero terms outside valid support, including P_0,P_1,Q_0,Q_1, are defined to be zero. The exact de-exponentiated mixed Levy density from the alternating walk expansion is

    beta C - 2 D(a,b) + P(a)+Q(b),
    C=sum_{k>=1} A_k B_k/k,
    D=sum_{k>=1} U_k(a)V_k(b),
    P=sum_{k>=1} P_{k+1}(a) B_k,
    Q=sum_{k>=1} A_k Q_{k+1}(b).

See the preceding Agent42 manuscript for the signed-Levy justification, including continuity on closed faces and convergence. Here P,Q are quadratic forms with entrywise nonnegative matrices, D is bilinear. Because the arbitrary relative rescaling a->rho a,b->b/rho leaves D unchanged, the threshold condition for all such rescalings is

    D(a,b)-sqrt(P(a)Q(b)) <= beta C/2.

Our new structural result is that each of P and Q has at most one positive eigenvalue. Consequently its square root is superadditive on the nonnegative orthant. The proof uses the next coefficientwise log-concavity lemma and a self-contained homogeneous Hessian induction.

## 3. Double-factorial occupation log-concavity

For any positive side coordinates v_1,...,v_t let

    s_k=(k-1)! B_k=k!(k-1)! sum_{gamma_i>=1,|gamma|=k} f_gamma(v).

Set s_k=0 for k<t. We prove s_k^2>=s_{k-1}s_{k+1} **coefficientwise in the v variables**, for all k>=t. The t=1 case is geometric, so suppose t>=2.

Fix aggregate occupations N_i>=2, sum N_i=2k. The coefficient on the left and right has the same monomial prod v_i^(N_i-2). The convolution of the polynomials

    g_N(z)=sum_{a=1}^{N-1} binom(N,a) binom(N-2,a-1) z^(a-1)

counts the split weights after multiplying by prod N_i!(N_i-2)!. Let p_j be its normalized coefficients with indices centered at k-t (i.e. centered split total k). The prefactor of the right-hand side divided by that of the left is (k+1)/(k-1). Thus exactly the desired coefficient inequality is

    p_1/p_0 <= (k-1)/(k+1).                           (3.1)

### 3.1 Real roots and a Fourier central-ratio bound

The polynomial z g_N(z) is the elementary symmetric polynomial of degree N-1 on N copies of z and N-2 copies of 1. Elementary symmetric polynomials are real stable: extract the appropriate coefficient of w in prod(w+z_i), a product of stable linear factors; differentiation and real specialization preserve stability or zero by Gauss--Lucas and Hurwitz. Hence g_N has only real nonpositive roots (its constant term is positive). Its coefficients are symmetric, so the roots occur in reciprocal pairs; remaining roots are -1. The product over i has even degree 2(k-t), so the -1 roots can also be paired. After centering and normalizing, its characteristic function is therefore

    phi(theta)=prod_j [1-2q_j(1-cos theta)],   0<q_j<=1/4,

because each reciprocal-root pair is a sum of Bernoulli(p) and Bernoulli(1-p), centered, with q=p(1-p). Constant factors cause no problem.

Write V=2 sum q_j (variance), A=2 sum q_j(1-4q_j) (nonnegative), R0=p_1/p_0, u=1-cos theta, and let E be expectation on [-pi,pi] with density proportional to phi, which is nonnegative. Then E u=1-R0=d. Integration by parts with sin theta gives

    R0 = E[sin^2 theta sum_j 2q_j/(1-2q_j u)]
       <= 2V d - A E[u^2].

Indeed for each j, 4q u minus the corresponding summand is
2q(1-4q)u^2/(1-2q u), at least 2q(1-4q)u^2. The second integration by parts with sin(theta)u uses derivative 3u-2u^2 and gives

    3d-2E[u^2] = E[u sin^2 theta sum_j 2q_j/(1-2q_j u)]
                <= 2V E[u^2].

These identities also hold when some q=1/4, by limit from below (or polynomial differentiation, since the isolated endpoint zeros have no effect). Therefore

    R0 <= (2V-3A/(2(V+1)))(1-R0).

It suffices for (3.1) that

    4V-3A/(V+1) <= k-1.                               (3.2)

### 3.2 Moment estimates for the factors

The normalized split count a for g_N is hypergeometric: choose N-1 objects from 2N-2, of which N are successes. Its factorial moments of order j are (N-1)_j(N)_j/(2N-2)_j (falling factorials). Direct substitution into the variance and fourth cumulant formulas gives

    V_N=N(N-2)/(4(2N-3)),
    kappa4_N=-N(N-2)(N^2-4N+6)/(8(2N-5)(2N-3)^2),
    A_N=(V_N+2 kappa4_N)/3
       =N(N-3)(N-2)(N-1)/(4(2N-5)(2N-3)^2).

For N=2,3 the same formulas follow directly from the constant and Bernoulli distributions. The identity A=(V+2 kappa4)/3 holds for the paired Bernoulli factors because kappa4=2 sum q_j(1-6q_j); both V and kappa4 add under convolution. Pairing -1 roots across original factors does not change these moments.

For N>=2,

    V_N <= N/8-1/16,
    A_N >= max(0,(N-3)/32).

The first deficit is N/[8(2N-3)]. For N>=3 the difference between A_N and (N-3)/32 is
(N-3)(20N^2-62N+45)/[32(2N-5)(2N-3)^2]>=0, and N=2 is immediate.

Summing gives V<=k/4-t/16 and A>=max(0,(2k-3t)/32). If t>=4, (3.2) already follows from the variance bound. If t=2 and k>=17, or t=3 and k>=9, then

    3A/(V+1) >= 3(2k-3t)/(8(k+4)) >= 1-t/4,

which proves (3.2).

### 3.3 Finite exceptional certificate

The only remaining cases are t=2, 2<=k<=16, and t=3, 3<=k<=8. Enumerate ordered N_i>=2 of sum 2k and multiply the integer polynomials g_{N_i}. If m=k-t, compare (k+1)[z^(m-1)]prod g to (k-1)[z^m]prod g, with the negative-index coefficient zero. This is 225+161 finite cases, all PASS. The exact maximum ratios p_1/p_0 by successive k are:

* t=2, k=2..16: 0, 1/2, 7/12, 13/20, 7/10, 2015/2726, 14089/18312, 20146/25391, 225612/277547, 2209509/2665330, 26282740/31195643, 42442983/49695931, 1519017006/1758097541, 1009838817/1157151050, 51790396462/58830575269.
* t=3, k=3..8: 0, 1/2, 5/8, 41/60, 277/382, 267/352.

The [exact diagnostic](../sims/critical_hetero_lc_agent22.py) implements the entire finite enumeration with standard-library integer convolution and also checks the moment formulas and analytic-bound arithmetic. No floating-point test is used in this lemma. Together with the analytic ranges and t=1 this proves coefficientwise log-concavity in all degrees.

## 4. One-positive-eigenvalue theorem for the aggregated endpoints

We first prove a general elementary fact. Let a_0,...,a_r be nonnegative log-concave sequences, each positive on an integer interval and zero elsewhere. For N>=2 define a homogeneous polynomial

    G(z)=sum_{|alpha|=N} prod_i [a_i(alpha_i)/alpha_i!] z^alpha.

Every nonzero mixed derivative has the same form with shifted sequences. We claim the Hessian of G at every strictly positive vector has at most one positive eigenvalue.

For degree two, if all a_i(0)>0, divide the Hessian by prod a_i(0); its off-diagonal entries are u_i u_j with u_i=a_i(1)/a_i(0), and its diagonal entries a_i(2)/a_i(0)<=u_i^2. Thus it is rank one minus a nonnegative diagonal. If some a_i(0)=0, every nonzero monomial must contain that coordinate, so the quadratic vanishes on a codimension-one subspace and again has at most one positive eigenvalue. If there are no monomials the claim is trivial.

For degree d>=3 apply induction to the nonzero first derivatives. At x>0 set H=Hess G(x), H_i=Hess(partial_i G)(x). Restrict to active variables (those appearing in some monomial). Euler gives

    H=(sum_i x_i H_i)/(d-2),
    H_i x=(d-2) H e_i,
    x^T H_i x=(d-2)(Hx)_i>0.

Since H_i has at most one positive eigenvalue, for any real y

    y^T H_i y <= (y^T H_i x)^2/(x^T H_i x);

subtract the multiple of x making the remainder H_i-orthogonal, whose quadratic form is nonpositive. Summing yields H <= H W H as quadratic forms, W=diag(x_i/(Hx)_i). The symmetric nonnegative matrix T=W^(1/2) H W^(1/2) satisfies T<=T^2. It has eigenvalue 1 with strictly positive eigenvector W^(-1/2)x; all eigenvalues have magnitude at most 1 (diagonal similarity to a stochastic matrix). Eigenvalue 1 is simple: the Hessian graph on active variables is connected, because feasible occupation vectors lie in a product of integer intervals intersected with |alpha|=d, and any two can be joined by feasible unit transfers. Consecutive monomials share d-1 positive occurrences, hence a vertex; the variables of each monomial form a connected clique. This proves irreducibility, so Perron--Frobenius gives simplicity (the one-active-variable case is trivial). Every eigenvalue satisfies lambda<=lambda^2, so the only positive one is 1. Congruence proves the claim for H. This completes the elementary induction, with no external Lorentzian closure theorem required.

Apply it to the U side with c_l=s_{l-1} from section 3 (zero for l<t+1). Consider the entire series

    F(z)=sum_{alpha_i>=1} c_|alpha| prod_i f_alpha(u) z^alpha.

Its Hessian at z=1 is exactly the quadratic coefficient matrix of P(a): for l=k+1, c_l=(k-1)!B_k, and the Hessian quadratic gives the ordered two-endpoint expression. Approximate F by the homogeneous polynomials

    G_N(z0,z)=sum_{alpha_i>=1, l=|alpha|<=N}
         c_l/(N-l)! * prod_i [u_i^(alpha_i-1)/(alpha_i!(alpha_i-1)!)]
         * z0^(N-l) z^alpha.

Here the normalized coefficient sequences are a_0(j)=c_(N-j) (zero outside its interval), and a_i(j)=u_i^(j-1)/(j-1)! for j>=1, zero for j=0. They are log-concave by section 3 and the factorial ratios. Thus the principal U Hessian at (z0=N,z=1), multiplied by N! N^(-N), has at most one positive eigenvalue. Its coefficient multiplier relative to F is N!/(N-l)! N^(-l), bounded by one and tending to one. The Hessians converge entrywise: c_l is bounded by an exponential times a fixed polynomial in l, since the occupation formula for s_k equals (k-1)!/(k-t)! times a sum of products of two multinomial coefficients and coordinate powers; the product of the two multinomial sums bounds that sum by an exponential. The remaining factorial denominators dominate every exponential and all fixed derivative powers. Hence dominated convergence applies. The limit Hessian has at most one positive eigenvalue by eigenvalue continuity. Exchange the parts to prove the same for Q.

For a nonnegative-entry symmetric quadratic matrix H with at most one positive eigenvalue, if u,v>=0 then u^T H v>=0 and

    (u^T H v)^2 >= (u^T H u)(v^T H v).

When u^T H u>0 this follows from the same reverse Cauchy argument; if either quadratic vanishes it is immediate. Expanding (u+v)^T H(u+v) proves sqrt-H superadditivity. This includes degenerate forms.

## 5. Rearrangement bound and new exact cases

Sort a,b decreasingly on the face. Let a^l be the indicator of its top l entries and b^m analogously. With nonnegative layer increments delta_l=a_(l)-a_(l+1), epsilon_m=b_(m)-b_(m+1),

    a=sum_l delta_l a^l, b=sum_m epsilon_m b^m.
    sqrt(P(a)) >= sum_l delta_l sqrt(P(a^l)),
    sqrt(Q(b)) >= sum_m epsilon_m sqrt(Q(b^m)).

The earlier [Agent42 weighted occupation payment](rank-one-bipartite-agent42.md), sections 2--3, applies to the indicator sources, including zero coordinates: beta>=2 min(l,m) suffices on this very face for every reciprocal relative rescaling. Optimizing that rescaling (or taking its limit if a positive endpoint form vanishes) yields

    D(a^l,b^m)-sqrt(P(a^l)Q(b^m)) <= min(l,m) C.

Since D is bilinear, superadditivity gives

    D(a,b)-sqrt(P(a)Q(b))
     <= sum_{l,m} delta_l epsilon_m min(l,m) C
     = C sum_i a_(i)b_(i).

The last identity follows by summing indicators i<=l,i<=m. Thus beta>=2R gives nonnegativity on every mixed face by AM--GM. Face-specific rearranged dot products cannot exceed the full one (each sorted sublist is bounded coordinatewise by the full sorted list). Unmixed faces have positive singleton densities, so ID follows.

Necessity beta>=2M is the balanced-face origin argument in Agent42 section 4. If one side has l equal positive entries a0 and zeros elsewhere, M=R=a0 sum of the top min(l,q) b values: the prefix expression increases up to l if available and thereafter is a fixed numerator factor times the decreasing top-prefix average of b. This proves the claimed exact new constant-smaller-side family, including zeros and equality.

## 6. Reproducibility and limits

[Exact script](../sims/critical_hetero_lc_agent22.py) author blob b78b6f9c75173d19ae9c8af4664c14a855d2287f. Local run PASS: 386 finite exceptional coefficient cases, 99 exact hypergeometric moment checks, 2,914 rational analytic-bound instances, 500 additional exact convolution coefficient checks. Only the finite exceptional cases are needed by the proof; all other arithmetic is diagnostic. The remaining fully heterogeneous M-versus-R gap is open. Numerical occupation searches suggest M may suffice, but no finite-order search establishes it and no such claim is made. The log-concavity and Hessian lemmas are rigorous new inputs to this companion; external novelty and independent review remain pending.
