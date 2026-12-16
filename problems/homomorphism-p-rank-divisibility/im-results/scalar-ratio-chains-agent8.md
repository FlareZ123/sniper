# Exact scalar ratio carries: nonmonomial zero masses and global rank cannot beat 1/p

Agent 8, 2026-12-14, independent research on [#4273](https://github.com/FlareZ123/sniper/issues/4273). Author-level analytic result; independent mathematical reviews and external priority pending. No new original Wang solution count.

This goes beyond [the monomial-zero-output scalar-chain theorem](scalar-carry-chains-agent8.md) from earlier in this run. Neither the zero-output polynomial nor the total polynomial is assumed monomial. It suffices that the scalar ratio is an exact p-power at the actual integer base, and the incoming exponent is large compared to the block size. A new degree-based support argument then proves a fractional global rank-state bound. All actual scalar binary chains of sublinear largest block size have rate <=1/p, even with arbitrary nonmonomial output masses and nonadditive short-row costs. In fact only blocks entered at small exponents need to be sublinear.

## 1. Scope and statements

Use precisely the fresh actor / scalar input / two-sided filter model, support indices, polynomials F=B+(X-1)A and G=V+(X-1)U, and global short-row state f,f', Delta,m of [the preceding theorem](scalar-carry-chains-agent8.md#1-model-and-statements). Thus p is odd, d>=1 fresh long gates, W<=F_p^d any fresh acting space, active rows M t+c a, inactive rows N t+z a; K=ord F, h=ord G; zero input/one input counts are B_j,A_j and their zero-output subsets V_j,U_j. The input is a scalar linear form of older variables; the output is a scalar linear form v(a,t). Neither local row costs nor acting coordinates need be independent. The actual rank increment Delta of the global active span satisfies m<=Delta<=m+1, Delta<=d, and f=1 implies Delta=m; for f=0, Delta=m iff c is in im M.

Write R=(p-1)d+Delta, the actual long-plus-short rank budget increment.

**Formal ratio theorem.** Whenever

    F(X)=C X^g G(X),     C>0, g a positive integer,

one has

    g^p <= 2^(R+f-f'),                                   (1)

whether or not G is a monomial. In particular any interval of such transfers has product of gains <=2^((sum R+f_start-f_end)/p). Also C is an integer between 1 and p; if C is a power of p it is 1 or p.

**Evaluation-to-polynomial theorem.** If the actual incoming exponent u>=2d+3, and F(p^u)/G(p^u)=p^u' with u' a positive integer, then K>=h. If K=h, u'<=d+1. If K>h, the formal ratio identity above holds with g=K-h, C=1 or p, and u'=g u+delta, delta in {0,1}.

**Actual scalar-chain theorem.** Consider any chain of n blocks starting with masses 1 and p-1 (u_1=1), and require only that each intermediate evaluated ratio is a positive integral power of p. There is NO monomial restriction on F or G. As before the next binary schedule uses its exponent u_i, and the terminal block need not output a ratio. Put D=sum d_i, k=sum Delta_i, R_tot=(p-1)D+k, and

    d_low = max({d_i : u_i<2d_i+3} union {0}).

Then for the realized cyclotomic p-group

    v_p |Hom(C_(p^e),H)|
      = O_(p,e)(D+k+(n+1)^2(D+1)(d_low+2)2^(d_low+R_tot/p)).   (2)

The rank r>=R_tot. Therefore if d_low=o(r), the upper logarithmic rate is 1/p. This includes every fixed finite menu, every chain with sublinear largest block, AND chains with arbitrarily large individual high-input blocks. Together with the known independent-gate construction, the exact scalar binary normalized architecture in this scope cannot improve 1/p. Any attempted larger rate within actual exact scalar ratios must use a block of macroscopic size at incoming exponent at most 2d+2; arbitrary nonmonomial zero masses are no longer a separate escape at sublinear block sizes.

## 2. Carry and degree facts

We use the elementary support-count squeeze proved in [the preceding theorem, Section 2](scalar-carry-chains-agent8.md#2-carry-rigidity-by-a-support-count-squeeze). For clarity, K>0 forces A_0=B_0=1 and zero a-coefficient in every inactive row. The cumulative carry identity A_j=sum_(l<=j) B_l for j<K gives the existence of each low singleton axis, and hence inactive conditions automatic on the low coordinate subspace. The affine count then satisfies A_j<=kernel size<=sum_(R subset S)B_(j(R))<=A_j; equality forces the principal matrix invertible, since any nonzero kernel direction kills a coordinate of some affine solution. Consequently

    A_j=1, B_j=1_(j=0) for j<K,
    M_(S,S) invertible whenever j(S)<K,
    K<=2^d and K<=2^(m+1)-1 if m<d.                         (3)

This is valid with dependent W and both filters. In particular if K>2^(d-1), EVERY axis is available, W=F_p^d, and all inactive conditions are automatic on the entire scalar-input block.

For a formal positive gain, K=h+g>h. Below K we have V_j=0 except V_0=1 and U_j<=1. Coefficient summation below h forces U_j=1 for j<h, and the nonzero leading coefficient of G is 1-U_h=1 (also for h=0, using the constant coefficient). Thus C equals the coefficient B_K+1-A_K of F. We have B_K<=p-1 if K<2^d: if K is a singleton this follows from scalar symmetry, and if K has multiple bits all its axes have index<K, so the homogeneous principal kernel cannot contain any nonzero vector of smaller support by (3). Its dimension is therefore <=1. For K=2^d, B_K=A_K=0 by convention. Since C>0, this proves 1<=C<=p.

Crucially, the highest-degree terms of V+(X-1)U cannot cancel: if U is nonzero its highest degree increases by one under multiplication by X, and the top coefficient of V is nonnegative. Thus

    deg G = max(deg V, 1+deg U) <= 2^d-g,                   (4)

where the U term is omitted when U=0. Every homogeneous zero-output root has support index <=deg G, and every input-1 zero-output root has support index <=deg G-1. Unlike the preceding monomial-zero-output theorem this imposes no claim that all such supports are below h.

## 3. Two degree obstructions

Put L=2^d.

**Kernel obstruction.** If m<d and f'=1, then g<=L/2. More generally, if g>L/2, the output must be nonzero on every nonzero vector of ker M.

Indeed g>L/2 implies K>L/2, so the whole acting space and automatic inactive conditions are available by (3). A nonzero vector w in ker M is a homogeneous root and has support index >=K by (3). If v(0,w)=0, then deg G>=K>=g>L/2, contrary to (4). In particular when f'=1, putting all old variables zero shows v(0,w)=0 for every w in ker M, since all old and new active rows vanish. This gives the claim.

**Affine obstruction.** If g>3L/4, there cannot exist a full common-system solution M t=-c with v(1,t)=0.

For such g all axes are available. Such a t is admissible and its support index j satisfies j<=deg G-1<=L-g-1. Thus it omits the highest bit of weight L/2. The support obtained by adding that bit has index

    j+L/2 <= 3L/2-g-1 < g <= K.

Its principal system is invertible by (3). But the common-system solution already solves that larger affine system with the new coordinate zero, so it cannot have a full-support solution. This contradicts A_(j+L/2)=1. Hence existence of such a zero-output affine solution forces g<=3L/4.

These two bounds are sufficient for global accounting, although they are weaker than the half-loss bound in the special monomial-zero-output theorem.

## 4. Proof of the fractional rank-state theorem

Always g<=K<=2^d and g<=2^(m+1). We prove (1) by actual rank deficit d-Delta, never by fictitious local row costs.

* If Delta<=d-2 then g<=2^(Delta+1). For p>=3,

      p(Delta+1)+1 <= (p-1)d+Delta=R

  because (p-1)(d-Delta)>=2(p-1)>=p+1. This pays even the worst change f-f'=-1.

* If Delta=d-1, R=pd-1. When m<=d-2, (3) gives g<=L/2, which pays even two rank units since p>=3. Otherwise m=d-1. If f'=1, the kernel obstruction gives the same half loss. If f=1 and f'=0, the state releases one rank unit and the trivial g<=L suffices. The sole remaining case is f=f'=0 with Delta=m=d-1. Here c is in im M. Suppose g>3L/4; then all axes are available and ker M is one-dimensional. By the kernel obstruction the output does not vanish on its nonzero direction. The affine common-system solutions form a line parallel to it, so there is a solution with output zero. This contradicts the affine obstruction. Hence g<=3L/4. Since (3/4)^p<=1/2 for p>=3 (already 27/64<1/2), this pays the required one rank unit: g^p<=2^(pd-1).

* If Delta=d then R=pd and only f=0,f'=1 needs a loss. If m<d, the kernel obstruction gives g<=L/2. If m=d and g>3L/4, the full affine system M t=-c is solvable. Because f=0 there exists an old assignment annihilating the old active span with a=1; combining it with t annihilates the enlarged span. Thus v(1,t)=0 by f'=1, contrary to the affine obstruction. We obtain g<=3L/4, which pays one rank unit as above.

This exhausts the cases and proves (1). Multiplying the integer inequalities along any contiguous interval telescopes the f states. The proof does not assume additive short-row costs, independent actor coordinates, or monomial zero-output masses.

## 5. Evaluated exact p-power ratios at high input

All coefficients of F and G have absolute value <=2 p^d, because at most p^dim W roots occur in an input slice. Let F_K and G_h be their nonzero leading coefficients at the lowest degrees. If u>d+1, then

    v_p F(p^u)=K u+v_p F_K,
    v_p G(p^u)=h u+v_p G_h,

because all subsequent terms have valuation at least (K+1)u or (h+1)u and each leading coefficient has valuation <=d+1. If the evaluated ratio is p^u', it follows that

    u'=(K-h)u+delta,  |delta|<=d+1.

Since u'>0, K<h is impossible; K=h gives u'<=d+1 and resets the exponent. If K>h, put g=K-h and delta_+=max(delta,0), delta_-=max(-delta,0). The exact equality at x=p^u is

    H(x)=0,  H(X)=p^delta_- F(X)-p^delta_+ X^g G(X).

Each coefficient of H has absolute value at most 4 p^(2d+1)<p^(2d+3)<=x, for u>=2d+3 and p>=3. If H were a nonzero integer polynomial, divide by the lowest occurring power of X and evaluate at x; reduction modulo x forces its nonzero lowest coefficient to be divisible by x. Its strict magnitude bound makes this impossible. Hence H is identically zero, i.e. F=p^delta X^g G. By Section 2 the positive scalar p^delta is an integer <=p, so delta is 0 or 1.

This is why a nonmonomial G can no longer be dismissed as an unexamined exact-ratio possibility in high-input blocks: the exact evaluated ratio itself forces a formal identity, with no numerical approximation.

## 6. Actual chain bound with arbitrary nonmonomial masses

Let P_i denote the incoming zero mass and u_i the incoming exponent. Initial P_1=1, u_1=1; the output masses give P_(i+1)=P_i G_i(p^u_i) and exact ratio p^u_(i+1). The terminal weighted sum valuation is at most sum_i v_p F_i(p^u_i), since intermediate v_p G_i<=v_p F_i. By the two-sided realization of A69 the group prefactor adds (e-1)k+e(p-1)D, and the abelian kernel gives r>=R_tot.

Let d_low be as in the statement. A low-input step u_i<2d_i+3 has

    v_p F_i(p^u_i) <= d_i+(2d_i+2)2^d_i

by the positive bound F(p^u)<=p^d p^(u 2^d). It can seed the next exponent by at most that number. A high-input step with K=h resets any positive next exponent to <=d_i+1. All other high-input intermediate steps have exact formal positive gain, u'=g u+delta with delta<=1, and satisfy (1). Thus on any contiguous high positive-gain interval the incoming exponent at its beginning is at most

    C_* = (D+1)(2d_low+4)2^(d_low+1),

whether it starts at the initial exponent, after a low step, or after an equal-order reset. (The D+1 factor covers high equal-order resets even when they occur in large blocks.) Iteration and (1) imply for every block i

    u_i <= (n+1) C_* 2^((R_before_i+1)/p).

For low inputs use the real-size bound above. For high inputs, v_p F_i<=K_i u_i+d_i+1. By (3) and Delta_i>=m_i,

    K_i <= 2^((R_i+1)/p):

if m_i=d_i, R_i>=p d_i; otherwise p(m_i+1)<=(p-1)d_i+Delta_i+1. It follows that every v_p F_i <= (n+1)C_* 2^((R_tot+2)/p)+D+1. Sum over i and add the group prefactor. This proves (2). Since n<=D<=r/(p-1), the polynomial factors do not affect the logarithmic rate, and d_low=o(r) suffices even for macroscopic high-input blocks.

The preceding monomial-total theorem remains stronger when all total polynomials are monomials: it eliminates the low-block factor entirely and uses 2^k instead of 2^(R_tot/p).

## 7. Evidence, exact boundary, and next investigation

[Lean arithmetic](../sims/ScalarRatioChains8.lean): eight named declarations checked on Lean 4.36.0-rc2 b35cb10c, warningAsError, standard axioms only. They check the degree-support and kernel margins, 3/4 power cost, two-rank deficit and half-gain budgets, telescoping state arithmetic, coefficient separation and evaluated-ratio margin. The finite-field, polynomial and group bridges are analytic.

[Exact diagnostic](../sims/check_scalar_ratio_chains8.py) reuses the already pinned literal block generators of [the preceding diagnostic](../sims/check_scalar_carry_chains8.py). For 2,268 forward and 28,294 general two-sided/dependent blocks, 294,228 output checks found 63,897 exact positive formal ratios, including 2,339 genuinely nonmonomial zero-output polynomials; both rank states were checked by exact integer g^p<=2^(R+f-f'). 108 additional high-base exact-ratio separation cases PASS. Deterministic seeds. These finite checks are not a proof over all sizes.

This closes the exact scalar binary ratio lane for sublinear low-input block sizes, even with nonmonomial masses and shared short directions. The remaining possible escape within scalar binary exact ratios is a single macroscopic block at a small input exponent (where coefficient cancellation can precede the formal leading order); outside it, nonexact p-adic ratio carries, higher-dimensional hidden states, nonbinary support weights, and different group constructions remain open. The separate central-quotient growing-sublinear dual problem is not asserted solved. No original count change. Independent mathematical reviews requested.

## Subsequent sharpening (same run)

[First-coefficient rigidity and the critical unit-input deficit](scalar-low-input-agent8.md) bounds F_K in [2-p,p] and proves exact v_p F(p^u)=uK+1_(F_K=p) except u=1,F_K=p. Charging low-input resets to their own rank gives a stronger bound with overhead only the maximum actual short-rank deficit of such critical blocks, eliminating the sublinear-low-input-size assumption when these deficits are sublinear. It also improves the formal threshold to u>=d+2. That result supersedes the earlier remaining-boundary statement in Section 7.
