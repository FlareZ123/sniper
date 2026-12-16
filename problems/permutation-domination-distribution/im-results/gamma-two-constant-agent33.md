# Constant-order term for ordinary domination two

Agent33, 2026-12-05. Author-level strengthening of the [logarithmic theorem](gamma-two-logarithmic-agent33.md), exact blob e009e5ca719daa161ff28f8f3633faca84243d33, and [gap quotient](gamma-two-gap-agent33.md), blob 56564ce93b771a627bb9179bc0ca5b994aaf8789. Source: Baren et al., arXiv:1810.03409, Q9.1–9.3. Independent review and external priority pending; no additional verified-original count.

## Theorem

Let phi=(1+sqrt(5))/2, alpha=2-phi, beta=1+phi, C=beta/(sqrt(5) Gamma(1-alpha)), and gamma_E denote Euler's constant. For a uniform permutation of [n], write I_n for the probability of no dominating edge but an independent dominating pair. Then

    I_n = 2 phi C n^(-1-alpha) + (2 log n + K)/n² + o(n^-2),

where K is given by the following absolutely convergent, explicitly computable series.

Use the BT/TT insertion process and the exterior markers b,t of the gap quotient. Let H_n be the no-edge probability, A_n the BT probability, u_n the BT probability with t>0, and v_n the BT probability with t=n. Define

    a_i = i Pr(BT,b=1 or TT,b=0 at order i),  a_2=1,
    v_2=1/2,  v_i=(A_(i-1)-u_(i-1))/i  (i>=3),
    u_i=sum_(j=2)^i v_j/binom(i,j).

The scalar no-edge and BT recurrences are already explicit. Section 2 gives an O(N²)-arithmetic scalar recurrence for all a_i through N, without the live gap table. For g>=3 define rational numbers

    D_2=0,
    D_g=(g-2)/g - (g-1)/g * sum_(q=3)^(g-1)
                      D_q/[(q-1) binom(g-1,q)],
    E_g=D_g/(g-1),
    R_g=(g+1)/(g(g-1)-1) * (D_g+E_g/g).

Then

    K = 2 gamma_E - 6
        + sum_(i>=3) 2 a_i/[i(i-1)(i-2)]
        + sum_(i>=3) i v_i/[(i-1)(i-2)]
        + sum_(g>=3) (R_g-1/g).                         (T)

In particular with B=C[2 phi+alpha(1-alpha)/2],

    Pr(gamma>2) = C n^-alpha - B n^(-1-alpha)
                  - (2 log n+K)/n² + o(n^-2),
    Pr(gamma=2) = 1-C n^-alpha-2/n+B n^(-1-alpha)
                  + (2 log n+K+1)/n² + o(n^-2),
    Pr(gamma=2 | connected) = 1-C n^-alpha+(B-2C)n^(-1-alpha)
                  + (2 log n+K-2)/n² + o(n^-2).

Thus the prior logarithmic result's entire O(n^-2) ambiguity is replaced by a specified constant and a little-o remainder. A 500-term numerical evaluation gives the partial K=-4.5170445111; this is illustrative, not a certified interval. The fixed-gap terms satisfy D_g=1-3/g+O(g^-2) and R_g=1/g+O(g^-2), so all series converge absolutely.

## 1. Rank process and fixed-gap limits

Use the gap quotient's exact transition tables. A live cross-cover episode of gap g has raw mode transition matrix at order j

    M_j(g)=[[j-g,1],[1,j-1-g]].

The only initial episode has g=1 at n=2, BT; every subsequent birth has g>=3, from a zero-cross BT state in the last slot with g=j+1-b, or a zero-cross TT t>0 state in slot 2 with g=t-1. Thus the original event is the union of live cross and TT t>0. BT b>1 births are distinguished from BT b=1 births. We retain all dependence between the markers and the gap. A raw count at order n divided by (n-2)! equals n(n-1) times its probability; we use this scaling for all fixed-rank limits.

We repeatedly use the elementary convergence fact: if x_n=(1-c/(n-2))x_(n-1)+f_(n-1)/(n-2), c>0 and f_n->f, then x_n->f/c. Indeed for large n the factors lie in [0,1), their products tend to zero by the harmonic series, and comparison with constant forcing f±epsilon gives the limit. The vector version holds for a constant real symmetric positive-definite coefficient matrix by orthogonal diagonalization. Finitely many initial exceptional n do not matter.

### Bottom deficiency

For b>0 define deficiency d=n+1-b. The [exact full bottom marginal](gamma-two-logarithmic-agent33.md#1-exact-bottom-marker-generating-function) gives, with s=n-d>=1, d>=2, the probability of BT or positive-b TT at deficiency d:

    P_n(d) = a_d (s-1)!(d-1)!/n!
              + sum_(i=2)^d a_i (s-1)(d-1)_(i-2)/(n)_(i+1).   (1)

Here (x)_k is falling factorial. For each fixed d>=2, n(n-1)P_n(d)->1 (only i=2 survives). The positive-b TT recurrence at fixed d has scaled stay coefficient 1-(d-1)/(n-2) and source the scaled BT at the same d divided by n-2. Replacing BT by total minus TT, the convergence fact gives TT limit 1/d and BT limit (d-1)/d.

For gap one, compressed order m=n-1 and compressed deficiency d'=d-1 obey the same exact bottom formula with sources starting i=1, a'_1=1. The i=1 term before dividing by n is (s-1)/[d' m(m-1)]. Therefore the scaled combined gap-one marginal at fixed d tends to 1/(d-1). The positive TT same-deficiency recurrence is unchanged in the original order n; hence the scaled gap-one BT limit is 1/d. This includes d=2.

Let D_d denote the scaled limiting zero-cross BT probability at deficiency d. It is zero at d=2 by the no-gap-two birth geometry. For a live gap q>=3 at fixed deficiency d>=q+1, let L_(q,d), X_(q,d) denote the BT and positive-b TT limits, respectively. Their scaled vector recurrence for n>d+2 has matrix

    I - [(d-1)I-J]/(n-2),  J=[[0,1],[1,0]],

and forcing in its BT coordinate

    [(d-1-q) L_(q,d-1) + [d=q+1] D_q]/(n-2)

with finite-n values on the right before taking the limit. This follows directly by counting the BT shifts b->b+1, the BT nonshifts from deficiency d-1, and the birth from zero-cross BT at deficiency q. TT resets and TT births have b=2 and so do not feed a fixed d for large n. The matrix has positive eigenvalues d-2,d; induction on d establishes existence of the limits and

    (d-1)L_(q,d) = X_(q,d)+(d-1-q)L_(q,d-1)+[d=q+1]D_q,
    (d-1)X_(q,d) = L_(q,d).

Solving the two equations and multiplying the resulting product from d=q+1 yields

    L_(q,d) = D_q (d-1) q! (d-q-1)!/[(q-1)d!]
             = D_q (d-1)/[d(q-1) binom(d-1,q)].

Indeed the base is q D_q/(q²-1), and the ratio at a subsequent d is (d-1)(d-1-q)/[d(d-2)]. All possible gaps at deficiency d satisfy q<=d-1, so subtracting the finite live contributions and the initial 1/d from the full BT limit (d-1)/d proves the triangular recurrence for D_d in the theorem. In particular 0<=D_d<=1. Separating q=d-1 and q=d-2, the remaining terms have sum O(d^-2): q=d-3 has binomial of order d² and q in [3,d-4] has binomial at least binom(d-1,3), times harmonic weights. Hence D_d=1+O(1/d); reinserting this at q=d-1 proves D_d=1-3/d+O(d^-2).

### Top rank

For fixed q>=2 let W_n(q) be the scaled TT probability at t=q+1. The exact top-marker recurrence is

    W_n(q)=(1-q/(n-2))W_(n-1)(q)
             +[(q-1)W_(n-1)(q-1)+U_(n-1)(q)]/(n-2),

where U_(n-1)(q) is the scaled BT probability at t=q. The marker identity u_n(t)=v_t/binom(n,t) shows U_n(2)=1, and U_n(q)->0 for fixed q>=3. Thus W_n(q)->1/q by induction. For the initial gap-one episode, the shift coefficient is q-2 instead, and the same t=2 source is present; its limit is 1/[q(q-1)].

For live gap h>=3, t>=h+2 in TT, and the fixed positive BT marker t>=h+1>=4 contributes zero in this scaling, since each such marker is born at the fixed order t and survives only in slots after t. A TT birth of gap h enters at t=h+2. Let E_q denote the scaled limiting zero-cross TT probability with t=q+1. Zero-cross implies t>=4, hence E_2=0. The scaled live TT recurrence for h>=3 at fixed q>=h+1 has stay coefficient 1-q/(n-2) and forcing from the previous q-1 with coefficient q-1-h, plus [q=h+1]E_h. The same convergence argument and induction on q give the live limit

    V_(h,q) = E_h h! (q-h-1)!/q! = E_h/[q binom(q-1,h)].

Subtract from the full limit and the gap-one limit to get

    E_q=(q-2)/[q(q-1)]-sum_(h=3)^(q-1) E_h/[q binom(q-1,h)].

Dividing the bottom recurrence by q-1 gives this identical triangular recurrence, hence E_q=D_q/(q-1). The relation is proved for all q, not extrapolated from data.

### Total live mass and overlap at fixed gap

Let the scaled BT and TT live masses at fixed g>=3 have limits L_B,L_T. The mode matrix M_(n-1)(g), after division by n-2, gives the symmetric positive-definite coefficient matrix [[g-1,-1],[-1,g]], with forcing (D_g,E_g). Therefore

    (g-1)L_B-L_T=D_g,  g L_T-L_B=E_g,
    L_B=(gD_g+E_g)/Delta,  L_T=(D_g+(g-1)E_g)/Delta,
    Delta=g(g-1)-1.

The scaled BT live positive-top total tends to zero: its last-marker birth probability at order n is O(n^-3), since it comes either from a live BT state of mass O(n^-2) or a zero-cross BT gap-g source of mass O(n^-2), using one slot. Earlier fixed positive markers survive by the exact reciprocal-binomial formula, with t>=g+1>=4; split t=n,n-1,n-2 from the interior (where binom(n,t)>=binom(n,3)) to get O(n^-3). For TT live t>0, the scaled stay coefficient is 1-g/(n-2), the BT positive-top forcing vanishes, and the TT birth forcing tends to E_g. Its limit is E_g/g. Consequently the scaled union increment at each fixed g>=3, counting live cross but excluding the overlap with same-top, tends to R_g=L_B+L_T-E_g/g. Algebra gives exactly the R_g in (T). In particular R_g=1/g+O(g^-2). For any fixed g the single possible BT b=1 birth at r=g+1 contributes zero to this limit by the survival kernel bound below.

## 2. A scalar exact bottom-source recurrence and continuum measure

The raw source a_i in (1) satisfies 0<=a_i<=i H_i=O(i^(1-alpha)), by the no-edge EGF. Summing (1) over 2<=d<=n-1 gives the probability z_n of positive TT bottom or BT b>1. The weighted hockey-stick identity

    sum_(d=i)^(n-1) (n-d-1)(d-1)_(i-2)
       =(i-2)! [binom(n-1,i)-(n-i)]

follows by writing the weight n-d-1 as a prefix sum, then summing twice by Pascal, and removing the d=i-1 term. Thus exactly, with a_n=n(H_n-z_n),

    z_n = sum_(i=2)^(n-1) a_i/[n i(i-1)]
            + sum_(i=2)^(n-1) a_i (2i-n-1)(n-i-1)!(i-2)!/n!.   (2)

The n=2 sums are empty, giving a_2=1. Formula (2), A28's no-edge scalar recurrence, and the scalar v/u identities compute both source sequences in O(N²) arithmetic and O(N) scalar storage. This is a scalar companion, not a quadratic exact algorithm for the full unmarked gamma=2 distribution.

Define

    F(x)=(1-x) sum_(i>=2) a_i x^(i-2), 0<=x<1,
    Y=integral_0^1 F(x) dx=sum_(i>=2) a_i/[i(i-1)].

All a_i are nonnegative and Y is finite. We claim the finite measures

    mu_j = j sum_(g=2)^(j-1) Pr(BT,b=j+1-g) delta_(g/j)

converge weakly on [0,1] to F(x) dx. First include the positive TT states in (1). For each fixed i, the j-scaled binomial term is a Riemann sum with limiting density a_i(1-x)x^(i-2), uniformly at the mesh for fixed i. Its total mass is at most a_i/[i(i-1)] by the preceding weighted identity. Summability permits truncating the i-sum uniformly, so the binomial terms converge weakly to the sum of those densities. The isolated a_d terms in (1) have j-scaled total O(j^-alpha): use a_d=O(j^(1-alpha)), the prefactor 1/[j(j-1) binom(j-2,d-1)], and the bounded sum of reciprocals of binomial coefficients (endpoints separately, every interior coefficient at least j-2). Finally the positive TT total x_j=O(j^(-1-alpha/2)) by the earlier [bottom concentration proof](gamma-two-second-order-agent33.md#3-bottom-marker-concentration); its j-scaled mass vanishes. This proves weak convergence, including the endpoints (there is no limiting atom at either). In particular j Pr(BT,b>1)->Y. Also

    J=integral_0^1 (F(x)-1)/x dx
      =-1+sum_(i>=3) a_i/[(i-2)(i-1)],

which is finite by a_i=O(i^(1-alpha)) and a_2=1; this formula follows by nonnegative term integration after isolating the term (1-x)-1. Therefore

    J-Y = -3/2 + sum_(i>=3) 2a_i/[i(i-1)(i-2)].          (3)

## 3. Uniform control of large gaps: reference BT births

For a birth at order r of gap g, let K_(r,n)^BT(g) be the total probability that its episode remains live at n, starting in BT. It depends only on the gap and mode by M_j(g). The previous proof gives

    (r)_(g+1)/(n)_(g+1) <= K_(r,n)^BT(g)
          <= (r)_g/(n)_g <= (r/n)^g,
    sum_(r=0)^n (r)_g/(n)_g=(n+1)/(g+1).

The upper bound applies to TT as well. Let p_(j,g)=Pr(BT,b=j+1-g). Consider the hypothetical reference BT b>1 birth mass

    Q_(n,g)=sum_(r=g+2)^n [p_(r-1,g)/r] K_(r,n)^BT(g), g>=3.

This includes births from already-live states that should later be subtracted. Let A_(n,g) denote actual noninitial cross live mass from BT b>1 or TT births, minus its overlap with TT t>0. (The gap-one and BT b=1 episodes will be treated separately.) We prove the crucial uniform tail estimate

    limsup_(n->infty) n² sum_(g>=M) |A_(n,g)-Q_(n,g)|
                      = O((1+log M)/M)  as M->infty.   (4)

The estimates below use only the explicit uniform marginals of the logarithmic theorem:
* for 2<=g<=j/2, p_(j,g)=j^-2[1+O(1/g+g/j)];
* the full TT probability at t=g+1 is O(1/(g j²)) in this range;
* the gap-one bottom probability at deficiency g is O(1/(g j²));
* total BT b>1 is O(1/j), total TT t>0 and total live cross are O(j^(-1-alpha)).
All constants are absolute. No independence is assumed.

First, the early birth part r<=n/2 of any reference or actual BT b>1/TT tail has scaled mass O(2^-M)+o(1). For g<=(r-1)/2 the per-g birth is O(r^-3), and n² sum_(r<=n/2) r^-3(r/n)^g <= O(2^(-g+2)) for g>=3. For g>(r-1)/2 the total birth is O(r^-2); bound the survival by (r/n)^3 2^(-max(0,floor((r-1)/2)-3)), whose product with r^-2 sums to O(n^-3). For r>n/2 and g>(r-1)/2, survival is exponentially small in n-r (for n large, g/n is bounded below), so TT births and already-live reference sources have total O(n^(-2-alpha)) using the total TT/live bound. A BT birth ending TT requires a switch; for such large gaps with d=n-r>=1, a union bound over the switching step gives at most C d (1-c)^(d-1)/n, since a designated switch has probability 1/(j+1) and other live steps have probability <=1-c. The BT source total O(r^-2) therefore contributes O(n^-3) overlap in this large-gap range.

For r>n/2, g<=(r-1)/2, the TT per-gap birth bound O(1/(g r³)) and the kernel sum give scaled tail O(sum_(g>=M) 1/g²)=O(1/M). BT overlap in this range requires a switch. Designating the switching step in the falling-factorial upper bound gives

    K_switch <= (r/n)^g sum_(j=r)^(n-1) 1/(j+1-g)
             <= O((r/n)^g (n-r)/n).

Use the per-gap BT bound O(r^-3) and

    sum_(r>n/2) (n-r+1)(r/n)^g <= C n²/g²

(the sum of a geometric series with ratio exp(-g/n) and its first moment) to give scaled overlap tail O(1/M).

It remains to subtract hypothetical BT births from already-live states in the small-gap, late-birth range. At prebirth j=r-1 a live gap q is at most g-1 because b<=L<R<=j. There are four exhaustive classes.
1. q=1: the compressed bottom bound O(1/(g j²)), slot factor 1/r and kernel sum give scaled tail O(1/M).
2. q>=3 born at k<=j/2: their total live mass at j is O(j^-2) by the early estimate just proved (older BT b=1 births satisfy O(j^-3) there by the second-order theorem). Hypothetical g>=M survival is at most (r/n)^M. Summing O(r^-3)(r/n)^M over r>n/2 gives scaled O(1/M).
3. q>=3 born at k>j/2, q>j/4: hypothetical g>=q+1 forces an exponential survival factor in n-r, while total live mass is O(j^(-1-alpha)). Scaled contribution tends to zero.
4. q>=3 born at k>j/2, q<=j/4: then q<=(k-1)/2 and is not a BT b=1 birth. The per-q live mass at j is O(j^-3) times the kernel sum, hence O(1/(q j²)). The hypothetical survival is at most (r/n)^max(M,q+1), and the slot factor is 1/r. Sum over r>n/2 using sum_(r=0)^n (r/n)^p <=1+n/(p+1), then over q. The scaled bound is O(sum_(q>=3) 1/[q max(M,q+1)])=O((1+log M)/M).

These bounds also bound absolute differences: actual BT b>1 mass is a submass of the reference; the added TT and removed overlap are nonnegative and bounded separately. They prove (4).

## 4. Matching the discrete and continuum tails

Fix M>=3, 0<epsilon<1/8. For M<=g<=epsilon n and r>n/2, g<=(r-1)/2 for large n, and

    p_(r-1,g)/r=n^-3[1+O(1/g+g/n+(n-r+1)/n)].

After multiplying by n² and summing r, the error is O(1/g²+1/n) by the kernel sum and the weighted geometric estimate of section 3. For the main n^-3 term, the two kernel bounds and hockey-stick give

    n^-1 sum_(r>n/2) K_(r,n)^BT(g)
       =1/g+O(1/g²+2^-g+1/(ng)),

since omitted early r<=n/2 terms cost at most n 2^-g; all r>n/2 satisfy the birth lower bound r>=g+2. The early contribution in section 3 has scaled tail O(2^-M)+o(1). Thus

    n² sum_(M<=g<=epsilon n) Q_(n,g)
       = sum_(M<=g<=epsilon n) 1/g + O(1/M+epsilon)+o(1).  (5)

For the macroscopic tail g>epsilon n, consider r=n-d with fixed nonnegative d. Uniformly for these g with g<=r-2, the falling-factorial lower and upper bounds tend to (1-g/n)^d with error O_d(1/n) (write each as a product of d factors). The weak convergence of mu_(r-1) in section 2 and n²/[r(r-1)]->1 give

    n² sum_(g>epsilon n) p_(r-1,g)K_(r,n)^BT(g)/r
          -> integral_epsilon^1 F(x)(1-x)^d dx.

The moving threshold and replacing g/n by g/(r-1) cause no difficulty since the limit has no atom at epsilon or at 1. For the sum over d, each term with r>=g+2>epsilon n is at most C_epsilon (1-epsilon)^d after scaling, using the total BT b>1 mass O(1/r). Therefore summing by dominated convergence gives

    n² sum_(g>epsilon n) Q_(n,g) -> integral_epsilon^1 F(x)/x dx.  (6)

For fixed M the finitely many actual A_(n,g), 3<=g<M, have limits R_g by section 1. Combine (4), (5), (6), and

    sum_(g=M)^floor(epsilon n) 1/g
        = log n+log epsilon+gamma_E-H_(M-1)+o(1).

Then first take epsilon->0, using F(x)=1+O(x) near zero and integrability of (F-1)/x, and finally M->infty, using R_g-1/g=O(g^-2). The error bound O((1+log M)/M+epsilon) vanishes. We have proved the genuine limit, not merely bounded oscillation,

    n² sum_(g>=3) A_(n,g) - log n
          -> gamma_E-3/2+J+sum_(g>=3)(R_g-1/g).        (7)

This is the discrete/continuum constant of the nonfresh cross-cover increment.

## 5. Remaining exact constants

### Initial and BT b=1 episodes

The initial gap-one mass equals phi C n^(-1-alpha)+O(n^(-2-alpha)) by the mode eigenvector calculation in the second-order theorem. Its overlap w_n^1 satisfies the exact scaled formula

    n(n-1)(n-2) w_n^1=sum_(r=2)^(n-1) r(r-1)u_r^1,

where u_r^1 is the live gap-one BT positive-top total. The t=2 marker contributes exactly 1/[r(r-1)]; every later fresh t=r marker has probability at most ell_(r-1)^1/r=O(r^(-2-alpha)), and the binomial survival formula bounds all other terms by o(r^-2), splitting the last two t values and using binom(r,t)>=binom(r,3) on the remaining interior. Thus r(r-1)u_r^1->1, and Cesaro averaging yields n² w_n^1->1.

The fresh BT b=1 birth at r=n has probability

    f_n=[A_(n-1)-Pr(BT,b>1)-Pr(live BT,b=1)]/n
        = (1-alpha)C n^(-1-alpha)-Y/n²+o(n^-2),

by the full BT leading expansion, the continuum measure total, and total live O(n^(-1-alpha)). It has no same-top TT overlap. All older BT b=1 births, including their overlap, are O(n^(-2-alpha)) by the earlier survival proof: near n the first survival step costs at most 2/(r+1), and early births sum O(n^-3). Hence their constant is zero.

### Full same-top term

The full same-top probability satisfies

    w_n=[sum_(r=2)^(n-1) r u_r]/[n(n-1)].

The BT probability A_j has exact generating function (including A_0=1,A_1=0)

    sum_(j>=0) A_j z^j =
      [phi(1-z)^(alpha-1)+phi^(-1)(1-z)^(beta-1)]/sqrt(5),

by diagonalizing the two-mode no-edge matrix, whose leading and subleading BT eigenfractions are 1-alpha and 1-beta. Therefore the sum through n-2, omitting j=0,1, is C n^(1-alpha)-1+o(1), from the binomial coefficients of the generating function divided by 1-z and the gamma ratio expansion.

For r>=3, r u_r=A_(r-1)-u_(r-1)+sum_(i=2)^(r-1) r v_i/binom(r,i). Hence

    sum_(r=2)^(n-1) r u_r =
      1+sum_(j=2)^(n-2) A_j -sum_(j=2)^(n-2)u_j
      +sum_(i=2)^(n-2) v_i sum_(r=i+1)^(n-1) r/binom(r,i).

The i=2 summand equals H_(n-2)-1. For i>=3 the infinite inner sum is i/(i-2), by telescoping reciprocal falling factorials; similarly sum_(r=i)^infty 1/binom(r,i)=i/(i-1) for i>=2. Explicitly, 1/(x-1)_(k-1)-1/(x)_(k-1)=(k-1)/(x)_k, so both identities follow from the first and last terms. Since v_i=O(i^(-1-alpha)), the sums are absolutely convergent and nonnegative, so passage to the limit is justified. The i=2 contribution to sum u_j is 1. It follows that

    n² w_n-C n^(1-alpha)-log n
        -> gamma_E-2+sum_(i>=3) i v_i/[(i-1)(i-2)].    (8)

Combining (7), (8), the gap-one mass and overlap, and the fresh BT b=1 mass, yields leading coefficient phi+(1-alpha)+1=2phi and logarithmic coefficient 2. The constant is

    (gamma_E-3/2+J+sum(R_g-1/g))
    +(gamma_E-2+sum i v_i/[(i-1)(i-2)]) -1 -Y,

which simplifies to (T) by (3). All errors are little-o after scaling, including the factor n/(n-1) in (8) because alpha>0. This proves the claimed I_n expansion.

## 6. Ordinary and connected normalization to constant order

The exact no-edge EGF gives H_n=C n^-alpha-C alpha(1-alpha)n^(-1-alpha)/2+o(n^-2), since beta>2 and 2+alpha>2. For n>=2 a universal vertex implies a dominating edge, so Pr(gamma>2)=H_n-I_n.

Let U_n denote the universal-vertex probability, with U_1=1,U_0=0. Counting by the smallest universal label gives the exact formula U_n=sum_(w=1)^n (1-U_(w-1))(w-1)!(n-w)!/n!. We already know U_n=2/n+O(n^-2). The w=1 and w=n terms are 1/n and 1/n-2/n²+O(n^-3); w=2 vanishes, w=n-1 contributes 1/n²+O(n^-3), and all middle terms sum O(n^-3) (bound reciprocal binomial coefficients by separating the first two layers and using the next binomial lower bound). Thus U_n=2/n-1/n²+O(n^-3). This proves the ordinary gamma=2 formula.

A disconnected inversion graph is exactly a nontrivial direct sum of its connected components (the label-interval argument of the second-order theorem). With c_n=Pr(connected), its first component gives c_n=1-sum_(j=1)^(n-1)c_j/binom(n,j). We know c_n=1-2/n+O(n^-2), c_1=1,c_2=1/2. Keep j=1,2,n-2,n-1 and bound the rest O(n^-3): this gives c_n=1-2/n-1/n²+O(n^-3). A disconnected graph of domination number two has exactly two connected components, each with a universal vertex. Its probability is exactly sum_(j=1)^(n-1) U_j U_(n-j)/binom(n,j)=4/n²+O(n^-3), dominated by the two endpoint j's. Dividing the connected numerator by c_n now gives the asserted conditional constant K-2.

## 7. Diagnostics and verification scope

[Exact Python diagnostic](../sims/gamma2_constant_agent33.py) checks the finite-order bottom, top, gap and overlap recurrences against the earlier exact gap table, as well as (2) and the top scalar identities. At n<=80: 79 top scalar, 79 bottom scalar, 78 top birth, 9,009 live-gap/overlap, 146,300 fixed-bottom, 76,076 fixed-top checks, total 231,621 exact assertions, PASS. Independent scalar numerical recurrence agrees with exact values through 80; the 500-term numerical partial series is -4.5170445111. Finite n renormalized union at n=10,20,40,80 is approximately -4.43694,-4.49899,-4.56567,-4.60209; slow convergence is expected and these values are not proof of the limit. [Lean certificate](GammaTwoConstantAgent33.lean), Lean 4.36.0-rc2 with Std, proves general weighted binomial sum and stationary bottom/mode/overlap algebra with standard axioms only. Analytic convergence, geometry and uniform estimates are conventional mathematics, not claimed mechanically formalized.

This is a new author-level asymptotic and fixed-gap theorem, not a new original count or a claim that the all-k enumeration has been independently verified beyond the existing A75/B33 reviews. The exact recurrence source, all original-scope decisions and external priority remain separate.
