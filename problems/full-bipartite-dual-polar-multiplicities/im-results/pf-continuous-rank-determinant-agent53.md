# Continuous-rank tail determinant and an explicit analytic disk (Agent 53)

Status: new author-level analytic reduction; not a completed finite-order staircase theorem or a new original problem. Dated 2026-12-11. Dependencies: the normalized Gaussian coefficient continuation and reversed skew-Jacobi determinant in the [rank-step series proof](pf-rank-step-series-agent53.md) and [phase factorization](pf-phase-factorization-agent53.md). All assertions below about the continuation are established directly, without assuming that nonintegral rank has a Pólya-frequency interpretation.

## Theorem

Write r=1/q, A=E-1, Q=r^(D-1) at actual rank D, and K=Q²/A². Use v for the spectral variable. For complex parameters with |r|<1, A≠0 and |Kv²r|<1, define the entire-in-x function

    B(x;v)=sum_(n>=0) c_n x^n,  c_0=1, c_(-1)=0,

by the recurrence (n>=1)

    (1-r^n)(1-Kv²r^n)c_n
      = [-v r^(n-1)+(v²/A²)(1-Er)Q r^(2n-2)]c_(n-1)
        + (Ev²/A²)r^(2n-3)c_(n-2).

The last term is absent at n=1. The coefficient-polynomial continuous-rank generating function G_Q of the earlier proof satisfies, as a formal Taylor series at v=0 and by meromorphic continuation,

    G_Q(-v) = B(1;v)/B(rQ;v).                         (1)

For the complex parameter box |r|<=1/3, |Q|<=1/27, |A|>=2, |v|<=5/2, the series has the explicit majorant

    |c_n| <= 6^n (1/3)^(n(n-1)/2).

Moreover B(x;v) is nonzero for |x|<=1/9, with |B(x;v)-1|<5/6. In particular |B(rQ;v)-1|<1/12 and G_Q(-v) is holomorphic throughout the v disk, uniformly in this rank/parameter box. This contains the whole physical near-resonance rank range 1/4<=r<=2/7, 0<=Q<=r³, A>=2, including open neighborhoods in r,Q of the physical range (and in A when A>2). It includes Q=0 and real nonphysical intermediate ranks.

The formula gives an explicitly bounded analytic continuation on a fixed disk, rather than only a coefficientwise polynomial continuation. The tail and terminal-root factorization below supply a route to quantitative parameter/rank derivative bounds independent of D and of PF order.

## Proof of (1)

The coefficient recurrence is precisely the coefficient expansion of

    B(x)=(1-xv+Kv²)B(rx)
         +(v²/A²)(x-Q)(Er x+Q)B(r²x).                (2)

The constant term equation is automatic; all other diagonal denominators are nonzero on the stated domain. On a compact subset of that domain choose 0<R<1 with |r|<=R. The denominators are uniformly bounded below by (1-R)(1-s)>0, where s is a bound <1 on |Kv²r|. The recurrence then bounds |c_n| by a R^(n-1)|c_(n-1)|+b R^(2n-3)|c_(n-2)| for fixed finite a,b, with the second term omitted at n=1. Choose C>=a with C²>=a C+b. Induction yields |c_n|<=C^n R^(n(n-1)/2). Thus B is entire in x and normally convergent and holomorphic on compact subsets in all the other variables. This also handles r=0 by the polynomial recurrence and continuity.

At Q=r^(D-1), the offdiagonal product in the reversed normalized continuant is

    e_i=(r^i-Q)(E r^(i+1)+Q)/A²  (i=0,...,D-1).

Indeed dividing (q^(D-i-1)-1)(1+E q^(D-i-2)) by A² q^(2(D-1)) gives exactly e_i. It vanishes at i=D-1. Let F_i be the trailing continuant with diagonal 1-r^i v+Kv² and positive recurrence term v²e_i; F_D=1, F_(D-1)=1-Qv+Kv². Then (2), evaluated at x=r^i and iterated from i=D-1 to 0, gives

    B(r^i)=F_i B(rQ),   i=0,...,D.

In particular F_0=G_Q(-v), giving (1) at every integral rank D. For fixed real 0<r<1 and A>0, the Taylor coefficient of B(1;v)/B(rQ;v) at v=0 is holomorphic in Q near 0 (B(x;0)=1); the previously established Gaussian coefficient of G_Q(-v) is polynomial in Q. Their difference vanishes at all Q=r^(D-1), accumulating at zero. The identity theorem proves equality of every coefficient. Since the identities are holomorphic in r,A and agree on real intervals, they hold throughout the complex parameter domain by the coefficient recurrences and analytic continuation. Equivalently, formal inversion with constant term 1 makes each Taylor coefficient a rational function of r,A and a polynomial in Q, so polynomial identity suffices. The resulting meromorphic continuation is (1). No limit interchange involving the PF order has been used.

## Explicit nonzero disk and truncation certificate

Set R=1/3. In the box in the theorem, |K|<=1/2916, |Kv²r|<=25/34992, |E/A²|<=3/4, |(1-Er)/A²|<=1/2. Hence every recurrence denominator has modulus >=(2/3)(1-25/34992)> 33/50. The first coefficient multiplier after factoring R^(n-1) is at most (5/2+25/216)/(33/50)<4; the second after factoring R^(2n-3) is at most (75/16)/(33/50)<8. Since 6²>=4*6+8, induction gives the asserted envelope. For x with |x|<=1/9 put b=6|x|<=2/3. The first three positive majorant terms are bounded by 2/3,4/27,8/729. Ratios after the third are at most b R³<=2/81, so

    |B(x)-1| <= 2/3+4/27+(8/729)/(1-2/81) < 5/6.

For |x|<=1/81 (in particular x=rQ), b<=2/27; the bound b/(1-bR) <= (2/27)/(1-2/81)<1/12 proves the sharper denominator assertion. For arbitrary truncation N>=0 with bR^(N+1)<1,

    |B(x)-sum_(n=0)^N c_n x^n|
       <= b^(N+1) R^((N+1)N/2)/(1-b R^(N+1)).      (3)

This follows from the same successive-ratio bound. The bound decays superexponentially even at x=1; combined with complex Cauchy estimates on sub-boxes it gives rigorous derivative truncations without differentiating rank-dependent finite continuants.

## Continuous terminal-root and residue factorization

With a=1-r and z=(v^(-1)+Kv-r)/a, let

    t_j=(r^(j+1)-Q)(Er^(j+2)+Q)/(A²a²)  (j>=-1),
    V_0= a v t_0 B(r³;v)/B(r²;v),
    F(z)=z(1-z)-t_(-1)+(1-z)V_0.

These definitions and (2) give the exact identity

    G_Q(-v)=-a²v² [B(r²;v)/B(rQ;v)] F(z).          (4)

To check it, expand (2) at x=1, then at x=r. The first diagonal is av(z-1), the second avz, and e_i=a²t_(i-1). The coefficient of B(r³)/B(r²) is consequently a³v³(z-1)t_0. Factoring -a²v² produces (4). In the explicit disk, the two B denominators are nonzero; therefore nonzero terminal zeros are exactly zeros of F. The notation F(z) here is local on a branch of the relation between z and v; at physical rank it reduces to the usual continued fraction independent of that choice of v. At nonphysical rank no assertion that F is globally single-valued in z is needed.

At physical rank, B(r²)/B(rQ) is exactly the finite trailing determinant starting at index 2. Formula (4) replaces it by the same holomorphic expression at all intermediate Q. For a conjugate pair v_0=e^(-iθ)/σ, v_1=e^(iθ)/σ of zeros of B(1;v), put V(ζ)=G_Q(-ζ/σ)/(1-2cosθ ζ+ζ²). At either simple pair root, Newton's exact divided-difference formula gives

    V(e^(-iθ))=B(1;·)[v_0,v_0,v_1]/(σ² B(rQ;v_0)). (5)

Indeed B(1;v)=(v-v_0)(v-v_1) times its second divided difference; the quadratic in ζ=σv equals σ²(v-v_0)(v-v_1). The repeated-node interpretation extends to a coalescing double root, where the second divided difference is one half the second derivative. Formula (5) is nonsingular as θ→0 and bypasses division by sinθ. It is not necessary to compute any other roots for this boundary residue.

## Remaining work

(1)-(5) are a new effective analytic tool for the rank-staircase proof: the implicit root and phase can now be differentiated on a genuinely continuous complex-rank domain with explicit series tails, including near Q=0. They do not alone establish the signs of the threshold rank curvature or its mixed q derivative, nor do they give an effective high-order cutoff. Those sign bounds and global clipping arguments remain open. No original-count change.
