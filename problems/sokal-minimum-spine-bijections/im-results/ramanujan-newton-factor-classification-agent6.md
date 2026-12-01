# Classification of standalone Jackson factors in all decreasing Newton bases

Agent 6, 2026-12-01. Continuation of [two-chain Jackson factorization](ramanujan-two-chain-agent6.md) and [tuned insertion / multichain barrier](ramanujan-tuned-multichain-agent6.md), in the study of the ordinary-Pascal refined Ramanujan moments of [Sokal, Monatshefte Math. 200 (2023), §6.8](https://doi.org/10.1007/s00605-022-01687-0). Complete candidate classification of the two indicated matrix factors, not a resolution of the original moment problem. Independent review and scoped novelty pending.

## Theorem

Fix 0<q<1 and a>0, write c=a/(1-q), and take ANY nonincreasing sequence of real numbers b_0>=b_1>=...>=0. Repetitions and zero tails are permitted. Put R_0=1, R_n(t)=prod_(h<n)(t+b_h), S_0=1, S_n(t)=(t+c)R_(n-1)(t) for n>=1. Let M and W be the row connection matrices of (I+a D_q)R_n in the R_j and S_j bases respectively, where D_q f(t)=(f(t)-f(qt))/((1-q)t).

**Ordinary factor M is totally nonnegative if and only if** one of the following holds:

* all b_h are zero;
* the multiset of b_h is one full infinite geometric chain {d q^k:k>=0}, d>0;
* it is the multiset union of two full infinite geometric chains with heads d>=e>0, counting repetitions, and a>=(1-q)e.

**Tuned factor W is totally nonnegative if and only if** the roots form one chain with head cq, or a multiset union of two chains, one with head cq. The other head is arbitrary positive, including equal or q-commensurate heads (with multiplicities).

In particular, no slowly decaying sequence, no positive limiting tail, no nonzero finite positive prefix with zero tail, and no union of three or more chains supplies either standalone TN factor. No statement of necessity for the full checkerboard inverse (which includes ordinary translation) or for the moments is made.

The proof below reduces arbitrary infinite root sequences to finitely many geometric chains by an analytic product and explicit 2-by-2/3-by-3 tail minors. It is not a finite-test inference.

## 1. Exact local coefficient formulas

For y=1/t, define the formal series

    A_n(y)=prod_(h<n) (1+b_h y/q)/(1+b_h y).

For each fixed d>=1 (n>d), define gamma_(n,d) and delta_(n,d) by triangular coefficient extraction:

    y A_n(y)
      = sum_(d>=1) gamma_(n,d) y^d prod_(h=n-d)^(n-1)(1+b_h y)^(-1),

    y^2 A_n(y)/(1+c y)
      = sum_(d>=1) delta_(n,d) y^(d+1)
                       prod_(h=n-d-1)^(n-1)(1+b_h y)^(-1).

These identities are used only through degree n, so the sums terminate at the relevant d and do not require negative-index roots. They give gamma_(n,1)=delta_(n,1)=1. Exactly,

    M_(n,n-d)=c [prod_(h=n-d+1)^(n-1) b_h - q^n gamma_(n,d)],       (1)
    W_(n,n-d)=prod_(h=n-d)^(n-1) b_h - c q^n delta_(n,d)            (2)

for 1<=d<n; both diagonals are 1 and entries above the diagonal are zero. To see (1), the polynomial (R_n(t)-R_n(0))/t has coefficient prod_(h=j+1)^(n-1)b_h at R_j, by telescoping one factor at a time. The corresponding correction (R_n(qt)-R_n(0))/t divided by R_n gives q^n y A_n(y), up to a term of degree n+1 in y, irrelevant here. Finally R_(n-d)/R_n=y^d prod_(h=n-d)^(n-1)(1+b_h y)^(-1). For (2), divide by t+c:

    [(I+aD_q)R_n]/(t+c)
      = R_n(t)/t - c R_n(qt)/(t(t+c)).

The polynomial part on the left has coefficient W_(n,j) at R_(j-1) for j>=1. The first term gives the telescoping coefficients, and the second divided by R_n has expansion q^n y^2 A_n(y)/(1+c y). Proper rational parts divided by R_n begin at degree n+1, so do not affect the extraction. This proves (1)-(2), also when some b_h=0.

Let T_n=sum_(h<n)b_h and kappa=q^(-1)-1>0. There are two useful asymptotic regimes.

**Divergent sum:** if T_n tends to infinity, then for every fixed d>=1

    gamma_(n,d), delta_(n,d) ~ (kappa T_n)^(d-1)/(d-1)!.           (3)

For d=1 this is exact. Indeed log A_n has coefficient at y^r equal to (-1)^(r-1)(q^(-r)-1) sum_(h<n)b_h^r/r. Every such sum is O(T_n) since the roots are bounded by b_0. Thus the leading term of [y^r]A_n is (kappa T_n)^r/r!, with error O(T_n^(r-1)). Multiplication by (1+c y)^(-1) or triangular conversion using any fixed number of bounded tail roots alters only the lower-order terms. This proves (3).

**Summable roots:** put B(y)=prod_(h>=0)(1+b_h y), an entire function by absolute local uniform convergence. Write

    A(y)=B(y/q)/B(y)=sum_(r>=0) alpha_r y^r,
    A(y)/(1+c y)=sum_(r>=0) beta_r y^r                            (4)

as Taylor expansions near zero. In particular alpha_0=beta_0=1 and alpha_1=kappa sum b_h>=0. The b_h tend to zero; coefficientwise A_n tends to A, and the tail products in the triangular extraction tend to 1 after the initial power of y. Therefore, for every fixed d>=1,

    gamma_(n,d) -> alpha_(d-1),     delta_(n,d) -> beta_(d-1).       (5)

## 2. Divergent-sum sequences are impossible

Suppose sum b_h=infinity. Then all b_h>0. Put P_n=prod_(h<n)b_h. Positively scale the shifted ordinary matrix and the tuned matrix as follows:

    V_(i,j)= M_(i+1,j) P_(j+1)/(c P_(i+1)),
    Z_(i,j)= W_(i,j) P_j/P_i.

For i>=j, V_(i,j)=1-E_(i,j), where

    E_(i,j)=q^(i+1) gamma_(i+1,i+1-j) / prod_(h=j+1)^i b_h.

The first superdiagonal of V is b_(i+1)/c and higher superdiagonals are zero. For i>j, Z_(i,j)=1-G_(i,j), where

    G_(i,j)=c q^i delta_(i,i-j) / prod_(h=j)^(i-1)b_h.

Z has unit diagonal and zero upper triangle. Any negative minor of either scaled array is a negative minor of its original matrix, including the row shift in V.

Let b=lim b_h>=0. For b>0 all fixed-offset E,G tend to zero by (3). For b=0 choose arbitrarily large N along a subsequence with b_(N+5)>=q^(epsilon N), where 0<epsilon<1/4. Such N exist since otherwise the root sequence would be summable; nonincreasing order gives the same lower bound for all local factors used. By (3), T_n=O(n), so every local E,G below with at most three denominator roots tends to zero along this subsequence. In both cases T_(N+O(1))~T_N and tends to infinity. In the following determinant arguments all comparisons concern only fixed offsets.

For Z, take rows N+1,N+2,N+3 and columns N,N+1,N+2. Its limit is

    [1 1 0]
    [1 1 1]
    [1 1 1].

Subtract the second row from the third. The first entry of the difference is asymptotic to -G_(N+3,N)<0, and the other two are o(G_(N+3,N)): by (3), removing one power of T_N and one denominator root makes the ratio O(b_0/T_N) ->0, while factors of q at fixed offsets are harmless. This also accounts for the correction from the second row. The cofactor of the first entry tends to 1. Hence the determinant is eventually negative along the chosen subsequence.

For V, if c>b (including b=0), take the same rows and columns. Its limit has first row (1,1,b/c) and the other rows (1,1,1), so the first cofactor after subtracting the second row from the third tends to 1-b/c>0. By (3) the first difference entry is asymptotic to -E_(N+3,N)<0 and dominates the others by the same ratio argument. Again the determinant is negative. If c<b, rows N,N+1 and columns N,N+1 have limiting determinant 1-b/c<0.

It remains c=b>0. If V were TN, its adjacent 2-by-2 minor on rows and columns N,N+1 would imply

    (b_(N+1)/c)(1-E_(N+1,N))
       <= (1-q^(N+1))(1-q^(N+2)) <= 1.

Since E_(N+1,N)=O(N q^N) and b_h>=c, this gives b_(N+1)/c-1=O(N q^N). Use rows and columns N,N+1,N+2 of V. Their limit is the displayed three-row matrix. After subtracting row two from row three, the first entry is asymptotic to -E_(N+2,N), of order N^2 q^N with a strictly negative leading constant by (3) and b>0. The other entries are O(N q^N), including the difference between the bottom diagonal 1-q^(N+3) and the superdiagonal b_(N+2)/c. The first cofactor tends to 1, so the determinant is negative. This contradicts TN and completes the divergent-sum case.

## 3. Summable but subexponentially decaying roots are impossible

Assume sum b_h<infinity and rho=limsup_(n->infinity)b_n^(1/n)=1. All b_h>0 and b_h->0. For any fixed maximum offset K and epsilon>0, infinitely many N have b_(N+K)>=q^(epsilon N) by the definition of rho (changing fixed index or taking a slightly smaller exponent is harmless). On such a subsequence, with epsilon sufficiently small for the fixed offsets in use, (5) gives E_(i,j),G_(i,j)->0. Both V and Z therefore tend locally to lower triangular arrays of ones, including their diagonals; above-diagonal entries tend to zero.

For M, suppose alpha_r<0 for some r>=2. Use rows N+r-1,N+r and columns N,N+1 of V. Both rows tend to (1,1). Subtract the first row from the second. Its first entry is asymptotic to -E_(N+r,N)>0, and its second entry is o(|E_(N+r,N)|). Indeed the coefficient in the bottom-left correction tends to the nonzero alpha_r; all other coefficients are bounded by (5), and their denominators have at least one fewer tail root, giving a vanishing ratio since b_h->0. The resulting determinant is negative. Thus alpha_r>=0 for r>=2.

If alpha_r>0 for some r>=3, use rows N+1,N+2,N+r and columns N,N+1,N+2 of V. The limit is the three-row matrix from Section 2. Subtract row two from row three; the first difference is asymptotic to -E_(N+r,N)<0, dominating the others by the same product comparison. Its cofactor tends to 1, hence the determinant is negative. Consequently TN of M forces alpha_r=0 for all r>=3, with alpha_1,alpha_2>=0.

For W, apply the identical reasoning to Z with the offset increased by one (its correction of root-product length r+1 uses beta_r). If beta_r<0 for r>=1, use rows N+r,N+r+1 and columns N,N+1; if beta_r>0 for r>=2, use rows N+1,N+2,N+r+1 and columns N,N+1,N+2. The same negative minors result. Hence TN of W forces beta_r=0 for r>=2 and beta_1>=0. In either case A(y) is a polynomial of degree at most two.

A polynomial A is possible only for finitely many geometric chains. In fact B(y/q)=A(y)B(y) is an entire identity. All zeros of B are negative real numbers -1/b_h with their multiplicities (zero roots contribute no factor). Every zero of A is a zero of B(y/q), so A(y)=prod_(i=1)^s(1+d_i y) with d_i>0. Since B(0)=1, iteration gives

    B(y)=A(qy) B(qy)=prod_(k>=1) A(q^k y).

The multiset of positive b_h is exactly the union of the s geometric chains with heads q d_i. Since s<=2 and b_h positive infinitely often, s>=1, and its sorted roots satisfy rho=q^(1/s)<1. This contradicts rho=1. Thus this entire decay regime is excluded.

## 4. Exponentially decaying roots must be full geometric chains

Assume now sum b_h<infinity and rho<1; this includes eventual zero tails. For any sufficiently large fixed r, rho^r<q and the product of the last r roots is o(q^n) (choose rho<rho'<q^(1/r) and use b_h<=(rho')^h eventually). Entrywise nonnegativity in (1), with d=r+1, and (5) imply alpha_r<=0 for every sufficiently large r. Similarly (2) forces beta_r<=0 for all sufficiently large r if W is entrywise nonnegative.

Here is the analytic consequence. Each of the meromorphic functions A and A/(1+c y) has possible poles only on the negative real axis, at reciprocals of nonzero b_h and possibly -1/c. If a pole exists, let -R be the closest to zero, of finite order m>=1. It is the only pole on the circle |y|=R. Its principal part is sum_(j=1)^m C_j(1+y/R)^(-j) with real C_j and C_m nonzero. After subtracting this part the function is analytic on a strictly larger disk, because poles are locally finite. The Taylor coefficients are therefore

    (-1)^r R^(-r) [C_m binom(r+m-1,m-1)+...+C_1]
      + O((R')^(-r)),      R'>R.

They alternate in sign for all sufficiently large r, contradicting eventual nonpositivity. Thus the relevant function must be entire. In the W case this implies A is also entire.

Entireness of A=B(y/q)/B(y) means every zero of B is canceled by a numerator zero. In root multiset notation, the multiplicity m(q b) is at least m(b) for every b>0. Along each q-orbit, start with the largest root (the roots are bounded) and take a new chain head whenever the multiplicity increases while descending the orbit. This gives exactly the original multiset as a possibly countable union of full geometric chains, with heads h and sum of heads finite (at most sum b_h). Indeed the multiplicity at any b is the telescoping sum of the head multiplicities above it in its orbit; only finitely many preceding levels can be nonempty. Absolute convergence permits regrouping the product B and telescoping each chain, yielding

    A(y)=prod_(heads h) (1+(h/q)y).                               (6)

Every Taylor coefficient is nonnegative, and if infinitely many heads are present every coefficient is strictly positive. In the M case eventual alpha_r<=0 forces finitely many heads. In the W case entireness of A/(1+c y) requires that (6) contain a factor 1+c y, i.e. a head h=cq. Remove one such head. The remaining product has nonnegative coefficients and eventual beta_r<=0 forces finitely many remaining heads. This proves the claimed finite-chain necessity, including multiplicities. A nonzero finite positive root list with zero tail cannot be a union of any full chain, hence is excluded. If all b_h=0, M=I+aL_q is bidiagonal TN, whereas W_(1,0)=a-c=-cq<0.

## 5. Three or more full chains always fail, including repeated chains

Suppose the finite union has s>=3 heads h_1,...,h_s, counted with multiplicity. For all sufficiently large n, the last s roots of R_n include one occurrence from each chain: sort the logarithms in base q by their phases modulo one, breaking ties by a fixed chain order. Eventually the sequence repeats that ordered phase pattern in each period. Removing the last s occurrences therefore gives the exact identity

    R_n(qt)=q^n R_(n-s)(t) prod_(j=1)^s(t+h_j/q).

This proof allows equal roots and coincident phases. The last s roots B_1>=...>=B_s=lambda>0 satisfy lambda<=B_j<=lambda/q and q^n=Theta(lambda^s) by comparing constant terms. Hence the telescoping argument in [multichain barrier, Section 4](ramanujan-tuned-multichain-agent6.md) applies unchanged: the monic scaled Newton conversion matrices remain bounded for fixed s even with repeated roots (they are unit triangular, not Vandermonde inverses). Explicitly, the leading term of

    [prod_(j=1)^s(t+B_j)-prod B_j]/t

has its exact Newton coefficients equal to successive products of the final roots. Replacing prod B_j by q^n prod(t+h_j/q) changes the normalized coefficients, under t=lambda u, by O(lambda). It follows that V tends locally to the lower band-Toeplitz array with ones at differences 0,...,s-1, zero elsewhere. For W, one head must be cq by Section 4; factor t+c from the same identity and use the same normalized difference quotient. Z has the identical band-Toeplitz limit. On rows N+1,N+s-1,N+s and columns N,N+1,N+s-1 that limit is

    [1 1 0]
    [1 1 1]
    [0 1 1],

with determinant -1. Thus a negative minor occurs in each corresponding matrix for all sufficiently large N. This is a direct extension of the earlier disjoint-chain proof to multiset unions.

## 6. Sufficiency, including equal or commensurate two-chain heads

One chain gives D_q R_i=[i]_q R_(i-1) and M is unit lower bidiagonal. If its head is cq then (I+aD_q)R_i=(t+c)R_(i-1) and W=I.

For two chains with heads d>=e, choose m>=0 with d q^m<=e<d q^(m-1) (m=0 if d=e), and theta=d q^m/e in (q,1]. After the initial m larger roots the sorted list alternates e,dq^m,eq,dq^(m+1),...; at theta=1 keep both occurrences. The exact two-chain derivative expansion from [two-chain proof](ramanujan-two-chain-agent6.md) gives M with diagonal 1, first subdiagonal a[i]_q and second subdiagonal a gamma_i, where gamma_i=0 for i<=m, and

    gamma_(m+1+2r)=[m+r]_q e q^r(1-theta q^r),
    gamma_(m+2+2r)=[r+1]_q e q^r(theta-q^(m+r+1)), r>=0.

The polynomial identity remains valid at theta=1 with ties; for m=0 it starts with gamma_1=0. At a0=(1-q)e there is an exact factor M=(I+L_u)(I+L_v):

    i<=m:             u_i=0, v_i=e(1-q^i),
    i=m+1+2r:         u_i=e(1-theta q^r), v_i=e q^r(theta-q^(m+1+r)),
    i=m+2+2r:         u_i=e(1-q^(r+1)), v_i=e q^(r+1)(1-q^(m+r+1)).

All u_i>=0 and v_i>0, including theta=1 and m=0. Direct substitution verifies u_i+v_i=a0[i]_q and u_i v_(i-1)=a0 gamma_i for i>=2. For a>=a0 set w_1=1 and w_i=[i]_q-gamma_i/(a w_(i-1)); monotonicity of the recurrence gives w_i(a)>=w_i(a0)>0. Then v_i=a w_i, u_i=a[i]_q-v_i>=0 gives the desired bidiagonal factors. For a<a0, TN implies nonnegative continuants H_i on rows 1,...,i and columns 0,...,i-1, with H_0=1 and recurrence H_i=a[i]_q H_(i-1)-a gamma_i H_(i-2). All H_i must be positive: gamma_i is zero only in an initial segment (at theta=1 the first post-prefix odd term is also zero), so any first zero later makes H_(i+1)<0. Now w_i=H_i/(a H_(i-1))>0 obeys the preceding recurrence. Comparing to a0 gives, for large i,

    w_i(a)<=(a0/a) w_i(a0)-(a0/a-1)[i]_q.

The explicit v_i(a0) tends to zero, and [i]_q>=1, so the right side is eventually negative, a contradiction. This proves the sharp threshold also for repeated chains.

For W on two disjoint chains one headed cq, the positive bidiagonal/inverse-bidiagonal factor is proved in [tuned insertion, Section 1](ramanujan-tuned-multichain-agent6.md). For coincident phases, approximate the second head by values with distinct phases; the first head remains cq. Every fixed leading root list is a continuous function of the two heads (near positive fixed heads it is an order statistic of a finite initial collection), and every finite matrix entry is continuous by monic unit-triangular polynomial conversion. Thus every finite minor is a limit of nonnegative minors, proving TN also with repetitions. Together with necessity, this completes both classifications.

## 7. A stronger moment corollary from normalized shifts (scope correction)

The previous tuned boundary factorization is genuinely a new matrix construction, but the numerical positivity on that boundary also follows, in a larger continuous range, from the existing moment recurrence. Here is a coefficientwise transfer that avoids dividing by a sum of variables.

In the Newton similarities of the [half-slope](ramanujan-q-half-slope-agent6.md), [two-chain](ramanujan-two-chain-agent6.md), and [matched-root](ramanujan-matched-rays-agent6.md) proofs, the row moments satisfy F_n(x')=(Q^n)_(0,0), Q=A0 U with A0 TN unit lower triangular and U TN upper bidiagonal with first diagonal x'. Both matrices are coefficientwise TN on the parameter cones proved there. Since U e_0=x' e_0, the polynomial normalized shifted moments have the factorization

    F_(i+j+1)(x')/x'
       = e_0^T Q^(i+j) A0 e_0
       = e_0^T Q^i A0 (U A0)^j e_0.

Consequently their Hankel matrix is the product of the output matrix of Q, A0, and the transpose-output matrix of U A0. The two output matrices are TN by the standard initial-unit-vector row/column induction, and the products have finite sums in each minor because Q and A0 are row-finite. Thus every arbitrary-gap minor of the normalized shifted sequence is coefficientwise TN on each cone, even when x' is a sum of independent parameters. No unjustified division of positive polynomials is used.

The exact Jackson identity

    F_n(x+z)=(x-c)F_(n+1)(x)/x^2 + c F_(n+1)(qx)/(q x^2)

at x=c yields F_n(c+z)=F_(n+1)(qc)/(qc). Put R=min(3,1+1/q). The previous half-slope and two-chain continuous regions at x'=qc imply **numerical Stieltjes positivity at x=c+z for all z>=qc/R**: if qc>2z, the two-chain condition c>=qc-2z is automatic and qc<=Rz is exactly the other sector condition. At qc<=2z this is also coefficientwise jointly in the half-slope cone coordinates (qc=2d+e,z=d+e when z<=qc<=2z; qc and z-qc when qc<=z). Fixed slopes in 2<qc/z<=R and all previously established matched-root rays transfer coefficientwise in the single positive scale. Thus the direct tuned-factor matching region is not the strongest numerical tuned-boundary result; its value is the exact factor and the structural classification above. No enlargement of the full x-half-line wedge c<=min(2,1/q)z is asserted.

## 8. Evidence and limits

[Exact Python replay](../sims/ramanujan-newton-factor-classification-agent6.py), standard library only: 1,800 direct polynomial versus Laurent-coefficient comparisons; 300 repeated-root boundary factor rows and 12 below-threshold negative continuants; 48 divergent-tail parameter cases with negative minors of both factors; 22 summable non-chain cases with both exact negative factors (the two legitimate single-chain cases are excluded from that count). The proof is all-order and analytic; the diagnostics are illustrative and are not the necessity proof.

The classification concerns standalone derivative factors in decreasing real Newton bases only. It does not show that K (derivative followed by ordinary translation) is non-TN when the individual factors fail, and does not refute numerical Stieltjes positivity of the original moments. An alternative full-factor or measure construction remains necessary for the unsolved numerical region. No Lean formalization, independent review, or new original-problem count is claimed.
