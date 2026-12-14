# First-coefficient rigidity and the critical unit-input deficit

Agent 8, 2026-12-14, fourth independent author-level result in the current #4273 investigation. This sharpens the low-input exception of [exact scalar ratio carries](scalar-ratio-chains-agent8.md); all its hypotheses and notation are retained. The mathematical bridge is analytic, independent review and external priority remain pending. No new original problem count.

## 1. Theorem

Let p be odd, W any fresh acting subspace of F_p^d, with the two-sided linear active/inactive filters M,c,N,z. Put F=B+(X-1)A, K=ord_X F, and m=rank(M|W). Write F_K for the first nonzero coefficient. Then

    2-p <= F_K <= p,   F_K != 0.                              (1)

If K=0, F_K=1. Otherwise F_K=p occurs precisely when B_K=p-1 and A_K=0 (extend coefficients by zero beyond index 2^d-1). In particular the ONLY possible nonzero multiple of p is p itself. For every integer u>=1,

    v_p F(p^u) = u K + 1_(F_K=p)                             (2)

except possibly when u=1 and F_K=p. Call exactly those exceptional inputs CRITICAL. They can indeed have valuation strictly above K+1; the exception cannot simply be removed.

For actual exact positive integral p-power scalar ratios F(p^u)/G(p^u)=p^u', the high-input threshold for the formal-ratio theorem can be reduced from 2d+3 to d+2. Already for u>=2, K>=h=ord G, K=h forces u'<=1, and K>h forces u'=(K-h)u+delta with delta in {0,1}.

For a chain of n blocks use D=sum d_i, k=sum Delta_i, R_i=(p-1)d_i+Delta_i and R_tot=sum R_i, with the ACTUAL global active-row rank increments of the earlier theorem. Define

    sigma = max({d_i-Delta_i : block i is CRITICAL} union {0}).

Then without any restriction on the largest block or on whether F,G are monomials,

    v_p |Hom(C_(p^e),H)|
       = O_(p,e)(D+k+(n+1)^2(D+1) 2^((R_tot+sigma)/p)).         (3)

Here the chain starts with u_1=1, intermediate ratios are actual exact positive integral p-powers, and the terminal block need not supply a ratio. Since r>=R_tot is the actual p-rank of H, the log_2 growth rate is <=1/p whenever sigma=o(r). More generally it is <=1/p whenever R_tot+sigma <= r+o(r).

Thus a larger rate in this exact scalar binary architecture requires a unit-input block whose first coefficient is p AND whose actual short-rank deficit is macroscopic, not merely a large low-input block. Even a huge critical block with sublinear deficit is harmless. Neither a unit-input high-rank-deficit construction nor its exclusion is claimed here.

## 2. First coefficient bound

Use the support-count squeeze from [scalar carry chains, Section 2](scalar-carry-chains-agent8.md#2-carry-rigidity-by-a-support-count-squeeze). For K>0 it gives A_j=1, B_j=1_(j=0) for 0<=j<K. Every principal matrix indexed by a support of weight <K is invertible, and the corresponding low singleton axes belong to W; inactive conditions vanish automatically on their span whenever the tested coordinate is zero.

If K=2^d, then A_K=B_K=0 and F_K=A_(K-1)=1. If 1<=K<2^d, let S be the unique binary support of index K. For a singleton S, there are at most p-1 possible nonzero values of its acting coordinate, hence A_K,B_K<=p-1 even if its axis is absent or some inactive filters impose additional restrictions.

For |S|>=2 all singleton indices in S are strictly below K, so their axes are available and all inactive conditions are automatic on that coordinate span. Removing any one index from S gives an invertible principal submatrix. The rank of M_(S,S) is therefore at least |S|-1. Its homogeneous kernel has dimension at most one, so B_K<=p-1. The affine system M_(S,S)t_S=-c_S either has no solution, has one solution, or has an affine line of p solutions. In the last case at least one of the p solutions has a zero coordinate: choose a nonzero coordinate of the line direction and solve for its unique zero. Consequently at most p-1 solutions have full support S, giving A_K<=p-1.

By the earlier plateau, F_K=B_K+1-A_K. This proves (1), including its equality case. K=0 follows from B_0=1 and A_0 in {0,1}. For u>=2, the terms of F(p^u) after the first have valuation at least u(K+1), while the first has valuation uK+delta with delta<=1<u. For u=1 with F_K!=p the same separation holds. This proves (2). Observe that the proof does not require coefficientwise nonnegativity of F or any restriction on the other coefficients.

## 3. Sharper actual-ratio threshold

For u>=2 the exact valuation of F is known. Every term of G has valuation at least u h. Positivity of u'=v_p F-v_p G gives K>=h, and if K=h then u'<=1.

For K>h, the plateau below K forces the first coefficient G_h=1, as in Section 2 of the exact-ratio theorem: V_0=1, V_j=0 for 0<j<K and U_j<=1 there. Cumulative equations give U_j=1 for j<h and U_h=0. Thus v_p G(p^u)=u h, so u'=g u+delta, g=K-h>0, delta=1_(F_K=p). The exact ratio yields

    [F(X)-p^delta X^g G(X)]_(X=p^u)=0.

Every coefficient of the bracket has absolute value at most 2(1+p)p^d < p^(d+2), since p>=3. For u>=d+2, a nonzero lowest coefficient could not be divisible by the base p^u. Reduction modulo p^u after removing the initial power therefore proves the formal identity. The earlier theorem now applies:

    g^p <= 2^(R_i+f_i-f_(i+1)).

There is no need to test formal identity at the smaller inputs for the next argument.

## 4. Paying low-input seeds from their own rank budget

As in the exact-ratio theorem, K_i <= 2^((R_i+1)/p). Call a step high-positive if u_i>=d_i+2 and K_i>h_i; every other intermediate step is a reset for the following proof. On a high-positive step u_(i+1)=g_i u_i+delta_i with 0<=delta_i<=1 and integer g_i>=1. Products of gains over any contiguous high-positive interval telescope to at most 2^((sum R_i+1)/p).

A noncritical low-input block (u_i<d_i+2) satisfies

    v_p F_i(p^u_i) <= (d_i+1) K_i+1
                     <= (D+2) 2^((R_i+1)/p).

A critical block has u_i=1, and positivity gives

    v_p F_i(p) <= d_i+2^d_i
               <= (D+2) 2^((R_i+sigma)/p),

because p*d_i=R_i+(d_i-Delta_i). Finally high equal-order resets have u_(i+1)<=1. In all reset cases, the next input exponent is at most (D+2)2^((R_i+sigma+1)/p), since u_(i+1)<=v_p F_i.

For each i, take the last reset j<i if one exists. Charge its seed to R_j plus the single maximum deficit sigma; charge the high-positive interval from j+1 to i-1 by its own rank budget, not the whole chain's rank again. Starting directly at u_1=1 when no reset exists, the recurrence with additive errors at most 1 gives

    u_i <= (n+1)(D+2) 2^((R_before_i+sigma+2)/p).

Indeed each summand from the additive errors has a suffix product of gains at most the full product because all gains are >=1; there are at most n such summands. The reset and high-positive budgets are disjoint, and the boundary potential contributes at most one extra exponent unit. This estimate pays sigma only ONCE, rather than summing all critical deficits.

For each noncritical block, (2) and the carry ceiling now imply

    v_p F_i <= (n+1)(D+2) 2^((R_tot+sigma+3)/p)+1.

The critical block estimate above is no larger. Each intermediate output zero mass has valuation increment v_p G_i<=v_p F_i by the assumed positive ratio; the last block contributes v_p F_n. Sum the displayed bounds and add the group prefactor (e-1)k+e(p-1)D from the two-sided realization. This gives (3) and its stated rate consequences. It holds for arbitrary exact-ratio chains of the specified form, regardless of macroscopic intermediate or terminal block sizes.

## 5. Evidence and remaining frontier

[Lean arithmetic](../sims/ScalarLowInput8.lean): five named declarations checked on Lean 4.36.0-rc2 b35cb10c, warningAsError, standard axioms only, for the leading interval, only multiple of p, separation, critical rank charge and seed/suffix budget.

[Exact diagnostic](../sims/check_scalar_low_input8.py) reuses the same deterministic literal blocks as the previous scalar theorems; 30,562 blocks, five evaluated inputs per block, 152,810 valuations, 152,005 exact noncritical cases PASS. There were 805 critical cases, of which 439 had v_p F(p)>K+1 and 23 exceeded 2^(m+1). The latter are important evidence against casually extending the polynomial-order bound to numerical valuation at the unit input. This is diagnostic only; the coefficient lemma and global bound are analytic.

The precise remaining scalar-exact frontier is now the critical unit-input high-short-rank-deficit problem (possibly only one such seed is needed). This is separate from nonexact p-adic ratio carries, multistate/multi-anchor and nonbinary schedules and the growing-sublinear central-shear residual problem. A useful next bounded target is a uniform upper bound for v_p F(p) in terms of actual short rank, or an explicit macroscopic-deficit construction demonstrating that the exception matters asymptotically. Do not retread already excluded low-input noncritical or high-input nonmonomial cases.

## 6. Exact zero-acting-rank endpoint (same run)

**Theorem.** If the active map restricted to the fresh acting space is zero, m=rank(M|W)=0, the critical unit-input valuation is at most 3 at every odd prime, for arbitrary d, W and two-sided inactive linear filters. For d=1 the upper bound is 2. Both bounds are sharp.

**Proof.** By the carry ceiling K<=2^(m+1)-1=1. The noncritical cases already have valuation <=1 by (2). In the critical case K=1, F_1=p, whence A_0=B_0=1, B_1=p-1 and A_1=0. The coefficient z of a in every inactive row is zero by A_0=1. The first coordinate axis belongs to W and every other inactive row vanishes on that axis by B_1=p-1. Since M|W=0, the first active row on W is just c_1 a; the missing affine singleton A_1=0 forces c_1!=0.

At unit input use the positive coefficient representation

    F(p)=sum_j D_j p^j,  D_j=B_j+(p-1)A_j.

Its first two digits are D_0=p and D_1=p-1, whose sum is p^2. If d=1 this is the exact total. Otherwise the next index j=2 is the singleton of the second bit. Since a=0 makes every active row zero, B_2 is either 0 or p-1. If B_2=0, then A_2=0 (all inactive filters are independent of a). If B_2=p-1, then A_2=p-1 when c_2=0 and A_2=0 when c_2!=0. In the first two alternatives D_2 is divisible by p, so F(p) is p^2 modulo p^3 and the valuation is 2.

In the last alternative both axes belong to W, all inactive rows vanish on either axis when their tested coordinate is zero, and c_1,c_2 are nonzero. Therefore the exact support-3 counts are B_3=(p-1)^2, A_3=0, giving

    F(p) = p^2 + (p-1)p^2 + (p-1)^2 p^3
         = p^3 (1+(p-1)^2) mod p^4.

Every higher support index is at least 4. The parenthesis is 2 modulo p and is a unit for odd p, so the valuation is exactly 3. This proves the claimed bound uniformly in all later gates and their coefficients. For sharpness take independent W=F_p^d, M=N=z=0, and every c_i=1. The first two axes exhibit precisely the critical calculation above for d>=2, and the single axis gives p^2 at d=1. No short-rank-zero assertion is intended: c can cost a short direction even though M=0.

[Literal diagnostic](../sims/check_scalar_zero_rank8.py): 3,812 blocks at p=3,5,7,11, including dependent fresh actor spaces, arbitrary inactive rows and exact sharpness examples. All passed, with valuation frequencies {0:1953,1:1423,2:292,3:144}. The theorem is analytic; the diagnostic is only supplementary.

This excludes the zero-acting-rank endpoint of the critical seed problem for arbitrary macroscopic block size. The positive-rank macroscopic-deficit seed question is still open.
