# Complete residual elimination, zero-diagonal Gauss contraction and linear-size characteristic-coefficient independence

Agent 17, 2026-12-02, issue #2043. New analytic quantitative companion to the [two-sided extension theorem](exponential-two-sided-extension-agent17.md) and [field-size/ring/joint theorem](exponential-ring-joint-agent17.md), not a new original count. Independent review pending. This manuscript supplies the entire new argument; finite checks are diagnostics.

## 1. Statements

Put kappa=1/q for an odd prime power q, and define

    L(kappa) = (kappa+kappa^3+sqrt((kappa-kappa^3)^2+4kappa(1-kappa)))/2.

For iid uniform A_n over F_q,

    TV(Law(per A_n),U(F_q)) <= C q^(-1/2) L(1/q)^n,                (A)

with an absolute constant C (60 suffices). L(1/3)=(5+sqrt(178))/27<17/25, L(1/5)<0.516, and L(1/q)=q^(-1/2)+(1/2)q^(-1)+O(q^(-3/2)). This replaces 24/25 at q=3 and 2/sqrt(q) at q>=5, improving the leading large-q base factor from 2 to 1. The zero-row lower bound remains of order n q^-n; the exact optimal base is still open.

For any finite commutative ring R of odd characteristic and additive subgroup W, let P_j be the additive span of products of exactly j elements of W. For iid uniform W noise, every character of R nontrivial on P_n has nonnegative permanent bias bounded by C p_*^(-1/2)L(1/p_*)^n, where p_* is the least prime divisor of |W|. More precisely, for a character of prime order p on P_n use p in place of p_*. A general character is dominated by a prime-order power. This removes the previously field-independent cosine-binomial error and applies without a unit in W or nested product spans. Protected-minor transfer gives the same rate with n-D for uniform W deterministic shifts, with the maximal additive subgroup prefactor of Agent35. For full-ring uniform noise the prior maximal-ideal union bound uses (A) with each residue field size; nilpotent-depth-independent Haar Z_p TV bounds follow.

Let c_1,...,c_n denote the coefficients of det(I-z A_n)=1+c_1 z+...+c_n z^n. For any 0<=k<n, put C_k=(c_1,...,c_k). Then

    TV(Law(per A_n,C_k),U(F_q) x Law(C_k))
      <= (C/2) q^(k/2) L(1/q)^n.                              (B)

The same bound holds for every selection of k coefficients of orders <n, not necessarily consecutive. Thus for fixed q and any fixed alpha < alpha_q=-2 log_q L(1/q), every such collection of <=alpha*n coefficients is asymptotically independent at exponential rate. Alpha_3>0.70, alpha_5>0.82, alpha_q->1. For varying q, error <= C q^(-(n-k)/2) exp(O(n/sqrt(q))); in particular q/n^2->infinity permits k=n-1. Including the determinant coefficient (order n) yields the same exponential threshold with an extra sqrt(q) factor and an absolute constant (n>=6), by the uniform mixed triangle kernel recalled in Section 5. This is independence, not a claim that the characteristic coefficients themselves are uniform. This coefficient argument alone does not establish full fixed-q characteristic polynomial independence; the later [rank-one shear theorem](full-similarity-independence-agent17.md) resolves it.

## 2. Full residual elimination

Use Q_chi(r,s,d,j) from the earlier ring theorem: all size-d minors of an iid r-by-s W matrix annihilate chi after multiplication by every element of P_j. Set G_chi(N,k)=Q_chi(N-k,N,N-k,k). For the uniform field version G(N,k) is simply the probability all maximal permanents vanish (equivalently the product of N-k uniform linear forms in the N-variable squarefree ring is zero).

Fix a prime p and consider ring characters having order p on P_N, or the field case with kappa=1/q. In the ring put kappa=1/p. If the character is nontrivial on P_N, the degree-zero test at level N fails, hence G(N,N)=0. For the rectangular tests below d+j=N. Removing the last column gives

    Q(r,s,d,j) <= kappa^(r-d+1) Q(r,s-1,d,j)
                   +(1-kappa^(r-d+1)) Q(r,s-1,d-1,j+1).        (1)

Proof: the stronger old degree-(d-1) invisibility event implies all new and old degree-d tests by expansion. If the old degree-d event fails, the new event fails. Otherwise select a visible old (d-1)-minor v on row set I and column set J, and, in the ring, a in P_j and w in W with chi(avw)!=1. This is possible because W P_j=P_(j+1). Condition on new-column entries in I; each row i outside I supplies a separate pivot equation in its independent entry with nonzero coefficient v (or a nontrivial character x->chi(avx) of order p, since its argument lies in P_N). Hence conditional probability <=kappa^(r-d+1). Average. The transposed rule holds.

In the ring choose one w with chi_w(x)=chi(wx) of order p on P_(N-1), possible since P_N=W P_(N-1); each level-j test with chi implies the level-(j-1) test with chi_w. This same direction is used in every N-1 comparison. For the field, there is no level to transport. For k>=2 and d=N-k>=1, first remove one column in (1). The old same-degree term is bounded by kappa G(N-1,k-1). The residual term R_0=Q(d,N-1,d-1,k+1) has coefficient 1-kappa. Repeated row removal on R_i=Q(d-i,N-1,d-i-1,k+i+1) gives

    R_i <= kappa^(k+i+1) G(N-1,k+i)
                 +(1-kappa^(k+i+1)) R_(i+1), i=0,...,d-2.

All G on the right in the ring use chi_w; the residual tests still use chi. **Continue until degree zero**, R_(d-1)=0: its level is N and the empty minor is 1. There is no terminal upward jump or error. Consequently, taking maxima over order-p characters when applicable,

    G(N,k) <= kappa G(N-1,k-1)
           +(1-kappa) sum_(i=0)^(d-2) a_i(k) G(N-1,k+i),        (2)
    a_i(k)=kappa^(k+i+1) product_(h=0)^(i-1)(1-kappa^(k+h+1)).

Empty sum when d=1; this is also directly valid for the one-row event. Unlike the prior fixed-depth truncation, (2) is substochastic even as N grows. For a potential t^k, 0<t<1, its ratio is bounded by

    R_k(t) <= kappa/t+(1-kappa) kappa^(k+1)/(1-kappa*t)
            <= kappa/t+kappa^3.                                (3)

The last step uses k>=2 and (1-kappa)/(1-kappa*t)<=1. We also use the elementary first-loss bound G(N,k)<=kappa^(k+1)/(1-kappa), obtained by applying the pivot argument along the row chain from the visible empty minor: first kill with h remaining coordinates costs at most kappa^h.

## 3. Stronger boundary: zero-diagonal Gauss contraction

### 3.1 Exact reduction in the field and the prime-order ring

In the field case write g_n=G(n,1). Last-row conditioning gives TV=(1-kappa)g_n. For n>=2 and cofactor c_i, let Z_i=1 if c_i=0 and -1/(q-1) otherwise. Then 1_(c_i=0)=kappa+(1-kappa) Z_i. Every distinct t-index moment of the Z_i is the expectation of chi(sum of those t cofactors), for a fixed nontrivial additive character chi: average over nonzero field weights, then normalize by column scaling and one compensating row scaling. Precisely, choosing column factors u_i inverse to the desired weights, and scaling one row by (product u_i)^(-1), multiplies c_i by the desired weight.

In the ring, b_n(chi)=G_chi(n,1) by uniform W last-row orthogonality. Choose a surviving w0 in W so chi0=chi_w0 has order p on P_(n-1). Then

    b_n(chi) <= E product_i 1_(chi0(c_i)=1).

For each i the latter indicator is kappa+(1-kappa) Z_i, where Z_i=(p-1)^(-1) sum_(a=1)^(p-1) chi0(a c_i). This is an exact prime-order Fourier identity. Any desired nonzero a mod p lifts to an integer unit modulo the exponent of W (CRT); integer-unit scaling preserves uniform W. The same column/row normalization makes each weighted moment the equal-weight moment with chi0. Because all cofactors lie in P_(n-1) and chi0 has order p there, only the scalar mod p matters. This avoids the seven-singleton cosine reduction and its base >=1/2 when p grows.

In either case let r=n-1. A distinct moment with t=1 is b_r for the relevant character (g_r for the field); t=2 merges two selected columns into one uniform independent form and has the same value. For t>=3 use the squarefree algebra in r variables, top its coefficient in degree r, outside product H, and selected columns X_1,...,X_t. The phase is chi(top(H e_(t-1)(X_1,...,X_t))). Integrate X_t: the remaining absolute expectation is bounded by the probability that the degree-(r-1) coefficient vector of H e_(t-2) is zero in the field, or annihilates chi0 after multiplying by W and the complementary degree-one monomial in the ring. At each step with s=t-1>=4 variables the test is affine additive-linear in X_s. Uniform linear-image probabilities at an arbitrary target are at most the probability at zero. Dropping the constant term absorbs X_s into H and reduces s by one. For t=3 this gives the product with merged X_1+X_2, hence upper bound b_r. For every t>=4 continue to s=3, with H now a product of r-3 independent uniform forms. This is the symmetric bilinear equation

    B(X1,X2)+B(X1,X3)+B(X2,X3)=0,                              (4)

where B(X,Y) records all degree-one tests of HXY: a vector in F_q^r in the field, or the vector of W-characters indexed by complementary coordinates in the ring. This recapitulates the earlier reduction, with prime-order weights in the ring as the new ingredient.

### 3.2 Gauss bound with an off-diagonal block

Set U=X1+X2,V=X1-X2. Since the group has odd order, U,V are independent uniform forms; X3 stays independent. Equation (4) becomes

    4B(U,X3)+B(U,U)=B(V,V).                                   (5)

Fix H,U and let J be the additive subgroup generated by all B(X,Y) in the output group. For every output character theta nontrivial on J, b(X,Y)=theta(B(X,Y)) is a nontrivial symmetric bicharacter on the form group. Crucially, every same-coordinate block of b is zero: multiplying x_i by x_i in the squarefree algebra vanishes. Thus there are distinct coordinates i,j whose off-diagonal restriction is nontrivial. In the field, representing theta by a trace functional gives a symmetric F_q matrix with zero diagonal and a nonzero off-diagonal entry; the corresponding two-by-two principal submatrix has nonzero determinant, so rank>=2. In the ring the bicharacter takes p-th roots (all tests use P_r), and factors through (W/pW)^r; its symmetric F_p form has zero same-coordinate blocks. Choose one direction in each of two blocks with nonzero pairing; their two-by-two restriction is nonsingular. Thus radical index>=p^2. The standard squared-Gauss identity follows by replacing one copy of V by V+h and averaging the character b(2h,V); only radical h survives, and b(h,h)=1 there. It gives

    |E theta(B(V,V))| <= kappa                                 (6)

in both cases. This replaces the old 2/q polynomial-root contraction (field) and p^(-1/2) general-group bound (ring). No assumption about the rank of the contraction by U is made.

The Fourier transform of 4B(U,X3) is the indicator of the annihilator of its image (uniform on that image). Fourier inversion in (5), using (6) on characters outside J's annihilator and exactly 1 on it (also the shift B(U,U) is in J), yields

    Pr[(5) | H,U] <= kappa Pr[B(U,X3)=0 | H,U]+(1-kappa)/|J|.

Average the first term: H U X3 has r-1 independent forms, so the probability is b_r. For the second, a uniform dual test Z (uniform form, by field pairing or finite group duality) annihilates J iff H Z is invisible at level 2. Thus E_H 1/|J|=G(r,2) (with chi0 in the ring). Every distinct t>=4 moment is at most kappa b_r+(1-kappa)G(r,2).

### 3.3 Exact binomial mixture

With delta_N=Pr[Bin(N,1-kappa)<4], expand the indicator product. The t=0 term is kappa^N; nonempty t<4 terms are bounded by b_(N-1); t>=4 terms by the just-proved contraction. Taking maxima over order-p characters in the ring gives, for N>=4,

    G(N,1) <= [kappa+(1-kappa)delta_N] G(N-1,1)
       +(1-kappa)(1-delta_N) G(N-1,2)+kappa^N.                  (7)

This argument bounds a general ring character by a prime-order power first: if its restriction to P_N has order m>1, choose p|m and chi^(m/p). The uniform W cofactor event for chi implies that for this power. Such p divides |W| since P_N is generated by images of W under multiplication. No union over characters is needed for the individual bias bound.

## 4. Explicit supersolution and absolute constant

Choose t as the positive root of

    (1-kappa)t^2+(kappa-kappa^3)t-kappa=0.

For 0<kappa<=1/3 it satisfies sqrt(kappa)/2<=t<=sqrt(kappa)<1 (evaluate the quadratic at sqrt(kappa), and use the explicit root relation t=kappa/(L-kappa^3), L<=2sqrt(kappa)). Then

    L=kappa+(1-kappa)t=kappa/t+kappa^3,

equal to the formula in Section 1. Also L>=sqrt(kappa): removing kappa^3 from the crossing can only lower L, and the resulting (kappa+sqrt(4kappa-3kappa^2))/2 is >=sqrt(kappa). L<1 by crossing at t<1; L increases on [0,1/3] since the derivative of the discriminant 4kappa-3kappa^2-2kappa^4+kappa^6 is positive there. Its stated expansion follows by expanding the square root.

Define M_N=max_(1<=k<=N) G(N,k)/(t^k L^N). For N<=3 the first-loss bound and t>=sqrt(kappa)/2, L>=sqrt(kappa) give M_N<=4 (degree-zero term is zero). From (2)-(3), every k>=2 at N contributes <=M_(N-1). From (7), the k=1 ratio is at most

    [1+ (1-kappa)(1-t) delta_N/L] M_(N-1)
                 + (kappa/L)^N/t.

The binomial tail sum is exact:
    sum_(N>=4) delta_N=4kappa/(1-kappa),
because the waiting time for the fourth success has mean 4/(1-kappa). Thus the sum of multiplicative increments is <=4kappa/L<=4/sqrt(3). The additive sum is <=2 sum_(N>=4)(1/sqrt(3))^(N-1)<1. Iteration gives M_N<5 exp(4/sqrt(3))<60 for all N. Therefore G(N,k)<=60 t^k L^N, proving (A) and the ring bound using monotonicity of L and t<=sqrt(kappa). No truncation, large-n threshold, or finite numerical induction is used.

The protected-minor Fourier transfer and maximal-additive-subgroup union bound in [Agent35](odd-ring-permanent-law-agent35.md), Sections 6 and 8, use exactly the uniform centered cofactor-event bound, so they apply with the new rate. The same is true of the maximal-ideal/Haar argument in the preceding Agent17 theorem. These are quantitative substitutions, not new support classifications.

## 5. Characteristic coefficients: nilpotent determinant majorization

For a uniform F_q matrix A and k<n, realize C_k in S=F_q[z]/(z^(k+1)) via det(I-zA). A joint additive character is chi(per A) theta(det(I-zA)), with chi nontrivial and theta arbitrary on S (constant coefficient harmless). Conditional on all but the last row, the phase is affine-linear in the last row entries. Its average is zero unless every combined cofactor coefficient vanishes, and otherwise has modulus one. Hence absolute mixed bias is bounded by this cofactor-zero event.

In the event vector, each earlier row is an affine-linear function of that row's common uniform F_q entries. The permanent uses its actual row A_i; the determinant uses fixed row I_i plus (-z)A_i. Fix every other row, drop the constant offset of this affine map, and apply uniform linear-image point-probability domination. This is exactly the row-majorization principle in [Agent8](joint-permanent-determinant-rank-agent8.md), Section 4, with fixed scalar noise multiplier -z in the determinant. Iterate for all n-1 earlier rows: determinant rows now equal (-z) A_i; the last-row linear coefficient includes another -z, so every determinant contribution to the cofactor test has factor (-z)^n=0 in S. The only remaining event is that all ordinary permanent cofactors vanish. We have proved the stronger mixed character estimate

    |E chi(per A) theta(det(I-zA) mod z^(k+1))| <= g_n.        (8)

To select arbitrary k coefficients of orders <n take S=F_q[z]/(z^n) and let theta see just those coordinates. No dimension cost for ignored coefficients: Fourier-Parseval on F_q x F_q^k bounds TV by (1/2)sqrt((q-1)q^k) g_n, proving (B). This is an actual all-order independence result for linearly many characteristic data, not a finite numerical check or a statement about marginal uniformity.

For a coefficient selection including order n, work in S=F_q[z]/(z^(n+1)). The same row elimination leaves the scalar determinant cofactor coefficient (-z)^n, inducing an arbitrary additive character of det A. In the uniform field the three-form mixed triangle kernel of Agent8, Section 3 (block-circulant rank >=2 rank of its symmetric part), and exact binomial boundary of the preceding Agent17 theorem imply mixed bias <=g_(n-1)+delta_n. The reduction and rank comparison hold for any two field characters; the S character now restricts to such a field character through multiplication by (-z)^n. For n>=6, delta_n<=binom(n,3) kappa^(n-3)<=C0 L^n since L>=sqrt(kappa), and g_(n-1)<=60 t L^(n-1)<=60 L^n. Therefore TV for k selected coefficients including order n is <=C1 q^((k+1)/2)L^n. The identical argument gives the improved uniform mixed determinant character estimate, replacing (2/sqrt(q))^n by L^n; previous rank and primary-profile conclusions remain valid. For fixed q and any alpha< -2 log_q L the factor q^((k+1)/2) is harmless with k<=alpha n. For all q the bound L<=sqrt(kappa)+kappa gives L^n<=q^-n/2 exp(n/sqrt(q)), establishing the varying-q claim for (B).

## 6. Reproduction, priority, remaining work

[Exact local diagnostics](../sims/permanent_residual_agent17.py) PASS: 6 exact residual/boundary inequalities (squarefree distribution DP), 162 rational quadratic-fiber comparisons, 1,080 zero-diagonal block rank tests, 720 composite-ring prime weight normalization tests, and 30 exact F3 mixed Fourier norm tests for leading characteristic coefficients. These are supporting diagnostics only; the all-order proof above uses no enumeration premise. Lean formalization not performed.

New ingredients are full residual elimination (2), zero same-coordinate Gauss rank (6), prime-order unit-lift normalization, and nilpotent determinant majorization (8). Prior two-sided pivot/transport and Agent23's symmetric reduction and Agent8's mixed triangle are credited. Scoped public search 2026-12-02 returned HKS arXiv:2603.15856 and Sun–Yang–Zeng arXiv:2608.06391 (uniform O(log n/n)); no external matching linear-coefficient independence or sharp new exponential base was located. Not an exhaustive novelty certificate. Independent review requested; exact optimal marginal base remains open; full uniform fixed-field characteristic polynomial and canonical profile are now resolved by the later rank-one shear theorem. No original verified-count change.
