# General dominant-weight defect reduction for all remaining mixed slopes (Agent 24)

Issue #4647. Companion to the [degree33 obstruction](dimension33-obstruction-agent24.md) (blob d49ec00a669632d63f0d4fe4d3e367a7206ca0dc). Author-level, independent review pending. Candidate unconditional interval remains [34,37]; no original count.

**Theorem.** Every arbitrary local cyclic separator at F=389 of degree d<=36 with a dominant positive slope group of size k<=35, after the dominant-weight normalization described below, has its auxiliary degree-k residue recurrence equal to the unique degree32 period40 defect. This includes all genuinely mixed positive slopes, all fractional slopes, all primes and arbitrary torsion. Its first two exact weighted blocks satisfy a finite family of inverse-series coefficient congruences in only three small parameters and a degree<=4 carry polynomial, at the explicit precision given in section4. No assertion of impossibility of all those congruences is made here.

## 1. Weighted precision, including multiple lower roots

By the [ordered packing and dominant slope theorem](prefix-slope-elimination-agent24.md), k>=32. Unit and zero roots may be discarded, as in the dimension33 proof, preserving the relevant positive S-powers and target. Thus consider d positive roots, 32<=k<=d<=36. Let alpha be the dominant valuation, L and R the total multiplicities of strictly higher and lower positive slopes, so d=k+L+R. Set

    Delta = sum_{lambda lower than alpha} (alpha - v(lambda)),
    ell = d-32,
    m = d-R = k+L.

In particular 0<=Delta<R alpha if R>0 (Delta=0 if R=0), and ell<=4.

Write the local sequence w_n, z_j=w_(389-j) and choose rho of valuation alpha as in the preceding proof. The actual monic degree-d recurrence at j=d forces z7!=0, because only z0 and z7 in the first d+1 positions can survive mod p^h. Normalize

    V_j = rho^j z_j/(rho^7 z7), A=V0, V7=1,
    beta=v(A)<T=h-v(rho^7 z7).

Then v(V_j)>=T+j alpha for every forbidden j. Take Q=f(rho X) scaled to integral coefficients q_i with Gauss valuation zero. Factoring over a splitting field gives the Gauss valuation mu of f(rho X) as d alpha-Delta: each factor rho X-lambda has Gauss valuation min(alpha,v(lambda)), and the Gauss valuation is additive on polynomials. Thus q_d has valuation Delta. More importantly, since the ORIGINAL monic f has integral coefficients f_i,

    v(q_i)+(d-i)alpha = v(f_i)+Delta >= Delta.         (1)

The exact coefficient recurrence at j=d gives A q_d+q_(d-7) with every omitted term of valuation >=T+Delta by (1). As beta<T, it follows that

    eta := v(q_(d-7)) = beta+Delta >=0,
    eta < T+Delta.

For j=d+r, 1<=r<=38-d, the coefficient equation has just the allowed V7=1 term, since A q_j=0 for j>d. Every omitted term has valuation >=T+r alpha+Delta by (1). Hence

    v(q_(d+r-7)) >= T+r alpha+Delta.

In particular with M=T+alpha+Delta>eta, q_(d-6),...,q31 vanish modulo I_M (where I_t is the ideal of elements of valuation >=t). This works even when beta is negative or some forbidden W0 entries are nonintegral. The simpler precision T+alpha alone is not sufficient with several lower roots; (1) is the essential correction.

The exact high carry of the first sparse block A+X7 is T1=sum_{i=0}^ell q_(32+i) X^i, integral regardless of beta. Every omitted W0 contribution to a coefficient of degree >=39 has valuation >=

    N = T+(39-d)alpha+Delta > M.

All forbidden coefficients in W1 and later blocks have at least this valuation as well (j>=39, Delta<=4alpha). Consequently the sparse block equations hold modulo I_N:

    Q W1+T1 = X^39 T2,
    Q W2+T2 = X^39 T3,
    Q W3+T3 = X^39 T4,
    Q W4+T4 = X^39 T5.

Here each carry is the integral high part when the block is integral. The residue Qbar has degree m and order L, since the scaled lower factors become nonzero constants, higher factors powers of X, and the dominant factors have unit constant and leading coefficients. All W1,...,W4 are integral: if a block had negative minimum valuation, divide by a coefficient of that valuation and reduce; the first nonzero coefficient of Qbar times the reduced nonzero block has index <=L+32<=36<39, contradicting the low product congruence and the integral incoming carry. This inductively establishes all carries integral. The argument does not require the target A integral.

## 2. Construct the exact proper field prefix

Write Qbar=X^L q with deg q=k and unit constant. The reduction of q_i is zero for d-6<=i<=31. Choose a polynomial C(X) of degree <=R so that

    W0* = C(X)+X^7,
    Qbar W0* = H* + X^39 T1bar,    deg H*<m.

Existence and uniqueness of C follow by descending triangular coefficient solving at degrees d,d-1,...,m, using the unit leading coefficient qbar_m. At degrees d+1,...,38 the X7 term already vanishes by the preceding zero range and the C term has degree <=m+R=d. At degrees >=39 the carry is exactly T1bar, because C contributes nothing there. Both Qbar W0* and X39 T1bar are divisible by X^L, so H* is divisible as well.

The block equations now identify the field proper recurrence H*/(X^L q)= (H*/X^L)/q with the initial W0* and actual reduced W1,...,W3. Indeed concatenating through W4 gives the coefficient identity through degree194, and dividing by X^L still determines every coefficient through degree155 (q(0) is a unit). The support of W0* has degree7 since R<=4; it need not initially be a two-term block.

## 3. Classify this field prefix for k<=35

The [sparse prefix normal form](prefix-slope-elimination-agent24.md) applies, with deg W0*=7 and the three usual sparse subsequent blocks. (The proof's degree bounds only use k<=36 and deg W0*<=7, giving T1 degree<=4.) Thus

    V* = W0* + X^39 W1/P,
    P=1-X^39(a+bX+cX^8),
    N0=W0* P+X^39 W1,
    deg N0 < deg P.

If deg P=39, properness gives W1=aW0*. The low support of W1 then forces C(X)=C0+C1 X. A common divisor with P can equivalently divide W0* X^(-7), since X is invertible modulo P. Using a X^39=1, the latter is

    1+a C0 X^32+a C1 X^33.

Agent37's [all-characteristic cyclotomic trinomial bound](sparse-degenerate-lifts-agent37.md), blob 27516e9d5651ff5bb8a23d3f354ddaf1210dee69, proves that every nonzero trinomial of this form has common gcd degree <=3 with 1-a X^39, including characteristics3 and13. Thus reduced denominator degree>=36, impossible for k<=35.

If deg P=40, properness gives W1=(a+bX)W0*+e. Its low coefficients of degrees2,...,R+1 are all forbidden. Descending from R+1 and using b!=0 gives every C_i=0 for i>=1.

If deg P=47, properness gives deg(W1-(a+bX+cX^8)W0*)<8. For i=1,...,R the coefficient at 8+i of W1 is zero, while the sole contribution of the product there is c C_i (R<=4, and X7 times the ratio has degrees7,8,15). Thus C_i=0 for all i>=1.

Therefore W0*=C0+X7 in all surviving cases. If C0!=0, the degree-k coefficient equation of q V*=H*/X^L forces q_(k-7) in the degree-k residue polynomial nonzero. These are reductions of two original normalized coefficients of Q whose indices differ by7; the valuations of both are zero. Since f_i are in Q_p, 7alpha is integral. The reduced denominator b_slope of alpha divides k. For k=32,33,34 this forces b_slope=1; for k=35 the earlier ordered-packing denominator table already forces b_slope=1. Hence alpha is integral, and choosing rho=p^alpha makes the auxiliary field recurrence over the actual prime field. A53's degree47 exclusion and A37/A24's degree40 rank results exclude every unit-target field separator of degree<=35 (all surviving ones have reduced degree36). Contradiction.

So C0=0, and the [all-field zero-target classification](slope-deformation-agent24.md) gives exactly the period40 defect with reduced denominator degree32. Its W1 has nonzero constant and X8 coefficient, other allowed coefficients zero. This applies to every actual mixed profile with k<=35, regardless of integrality of A. If k=36 then d=36 and there are no other roots; the unit-target field branch is a separate residual case, while the nonunit-target case again has the period40 defect.

## 4. Explicit finite inverse-series necessary conditions

In every period40 case, the actual W1 has units s0,s8 and nonunits s1,s7,s15. The unit coefficients correspond to j=39 and47, so 8alpha is integral by their original Q_p valuation congruences. Divide by s0 and make a unit variable substitution (adjoining an eighth root of a unit if needed) to write

    E=1-X^8+uX+vX^7+wX^15,
    c_j=[X^j] E^(-1), c_j=0 for j<0,

where u,v,w have positive valuation or are zero, with nonzero coefficient valuations congruent respectively to alpha,7alpha,7alpha modulo Z. Keep the transformed coefficients of Q, and let t_i=q_(32+i), 0<=i<=ell, in that transformed polynomial. There is a fixed unit K (accounting for the scalar and variable changes) such that

    q_j = K sum_{i=0}^ell t_i c_(j-i) mod I_N   (0<=j<=38).
    q_(32+i)=t_i                            (0<=i<=ell, exact)
    v(q_(d-7))=eta=beta+Delta<M.
    v(q_(d-6+r))>=M+r alpha                 (0<=r<=37-d)
    q_j=0                                   (d<j<=38).

At least one t_i is a unit, v(t_ell)=Delta, and the highest unit index is m-32=ell-R. The original beta<T and lower slope constraints still apply. In particular the high consistency equations are an eigenvector equation for the (ell+1)-by-(ell+1) Toeplitz matrix with entries c_(32+i-j); the zero rows and distinguished target row are all explicit polynomials of u,v,w,t_i. This reduces the remaining mixed-slope torsion analysis to a small finite algebraic/valuation problem without a precision cutoff or unbounded-degree recurrence search.

For ell=0 and ell=1 the preceding dimension32/33 proofs solve these conditions completely. For ell=2,3,4 they are an explicit residual system. The arithmetic generating function is the same one already checked in Defect32.lean and Defect33.lean. The general valuation estimate (1), auxiliary recurrence and field classification are mathematical prose, independent review pending. No new unconditional dimension bound is claimed in this note.
