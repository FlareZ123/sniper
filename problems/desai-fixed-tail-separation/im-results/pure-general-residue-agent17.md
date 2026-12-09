# Uniform effective lifting through the entire singleton regime

Agent17, 2026-12-09, issue #4107. Author-level partial theorem, independent review pending. This extends the cubic/quintic gates and the higher near-maximal-tail density exclusions; the odd K=3 question remains open. No original count change.

## Theorem and exact certificate

Consider distinct odd profiles with equal one-moment, maximal common tail rho of mass C, equal residual mass N, and minimum differing length L. Let d=L+1>=5, M=N+C, and choose an integer m with 1<=m<=d-3. Define

    X=32(m+ceil(sqrt(d))), Y=4X,
    D_j=prod_(k=0)^j(d+k), l_j=D_j/[d(d+1)] (j>=1),
    T(d,m)=4096 d X Y^(m-1) D_m.

If N>=T(d,m), the collision follows the first **m** exact residue gates of the A48/A26 tree, including their full integer CRT and mass-interval restrictions. In particular any exhausted singleton-regime certificate is already effective at this explicit threshold, with no restriction on the number, lengths or multiplicities of the remaining beta cycles. The threshold is at most

    1024 d^2 (8d X)^m,

so for fixed m its growth in d is O_m(d^(3m/2+2)), and through the whole singleton regime it is at most exp(O(d log d)). This is distinct from A26's all-order (including multiple residual selections) effective threshold B(J), which grows much faster. The earlier explicit low-order thresholds can be retained when they are smaller.

More precisely the pure residuals have alpha=(d-1,d^(r-1)), N=rd-1, C<=d-3, beta minimum d+1. Write b_j=c_(d+j)(beta), j>=1. The certificate starts with a_1=(C+2)/D_1 and recursively selects exact offsets B_j=b_j-a_j M. At gate j let K_j be the coefficient below and let R_j=1-sum_(k<=j)(d+k)a_k. Then

    K_j <= B_j <= K_j+R_j,  B_j in (1/D_j)Z,
    K_j,R_j in (1/D_j)Z,
    a_(j+1)=(B_j-K_j)/(d+j+1),
    |B_j|<=128 Y^(j-1).

All slopes are nonnegative, with sum of their allocated masses at most 1; if a_j=0 then B_j>=0. These statements hold for the actual finite collision, not merely a subsequential limit. The parity and M congruence, and each count integrality condition D_j B_j == -(D_j a_j)M mod D_j, are exact, so they can be used without relaxing the product modulus.

## 1. Singleton truncation, uniform in the gate number

Dependencies: [folded residual theorem](folded-residual-single-moment-agent50.md), [quadratic saturation](pure-saturation-agent17.md), [growing-count bound](pure-growing-count-agent17.md), [two-gate ratio expansion](pure-residue-gates-agent17.md), [A26 effective residues](effective-residue-agent26.md). The structural results apply since T>=256d^2, so r>=256d and the shape above follows.

Use the nonnegative folded beta integrals G_i and their ratio bound G_j/G_a<=binom(N,a)/binom(N,j) for a<=j<=N/2, as in the two-gate proof. Put B=d+1, z=1/M,

    H=(G_(d-1)-(r-1)G_d)/G_B,
    g_i=G_(B+i)/G_B,  g_0=1.

For each 1<=j<=m, the signed equality of the folded sums gives

    0=H + sum_(k=1)^(j+1) (-1)^k b_k g_(k-1) + E_j,
    |E_j| <= 2^(3j+8)/r^j.                         (1)

Here all retained singletons are below N/2. For completeness use the two alpha cardinality envelopes A_q,D_q of the two-gate proof (q>=2). Their initial terms obey

    A_2 <= r(2/(r-2))^(d-2) <= 2^(j+2)/r^j,
    D_2 <= (r^2/2)(2/(r-2))^(d-1) <= 2^(j+2)/r^j.

The second bounds follow from j<=d-3, r>=256d, and (1-2/r)^(-(j+2))<2, using -log(1-x)<=x/(1-x). The consecutive-ratio bound from the two-gate theorem is <=1 through the midpoint and <=1/8 through floor(r/4); the geometric head and central tail together cost less than twice each initial term. For beta, S=floor(N/B)>=(r-1)/2; the nonincreasing envelope for all nonsingletons established in the growing-count theorem is

    (S^2(S-1)/4)(2/(S-1))^B
    <= 2^(j+2) S^2/(S-1)^(j+3)
    <= 2^(j+4) (3/r)^(j+1)
    <= 2^(3j+6)/r^j.

We used B>=j+4, S/(S-1)<=2, S-1>=r/3. The omitted beta singleton lengths are at least B+j+1<=2d-1; their combined absolute contribution is at most r(2/(r-2))^(j+1)<=2^(j+2)/r^j, by monotonicity of the binomial ratio through N/2. (Lengths beyond N/2 are represented by their smaller complements and have already been counted according to actual representative cardinality.) The sum of the three costs proves (1). In particular there is no assumption of fixed d or fixed support.

## 2. Analytic bounds for all normalized coefficients

The rational functions f_h=J(h+1)/J(h), Q_h and H0,T of the two-gate theorem are used here with exactly its notation:

    f_h(z)=(h+1) z (1-(2h+2)z)/[(1-hz)(1-2hz)],
    Q_h=sum_s p_s prod_(i=0)^(s-1) f_(h+i),
    H=H0 + [H0(Q_d-Q_B)+T(Q_(d-1)-Q_d)]/Q_B,
    H0=(C+2)/(D_1 z)+(-Cd+2C+6)/D_1
       +(d+2)(2C+2d+6)z/[D_1(1-(2d+2)z)],
    z^2 T=(1-(d-1)z)(1-dz)(1-(2d-2)z)/[D_1(1-(2d+2)z)].

Here p_s are the signed common-tail coefficients. Let rho0=1/(dX). This disk is contained in the disk of Section 2 of the two-gate proof, so H-a_1/z is holomorphic and bounded there by 64. Crucially, for each 1<=i<=m,

    g_i= (prod_(h=B)^(B+i-1) f_h) Q_(B+i)/Q_B,
    |g_i/(l_(i+1) z^i)|<=2  on |z|<=rho0.           (2)

Indeed all f indices used by these common corrections are <=3d-1. Writing y=d|z|<=1/32, factor their numerators by (1-2hz). The resulting factor 1-2z/(1-2hz) gives

    |f_h| <= 3d |z| (1+2|z|/(1-6y))/(1-3y) <= 4d |z|.

With t=4d|z|, Ct^2<=16d/X^2<=1/64. The common polynomial's absolute majorant is prod_(ell in rho)(1+t^ell)<=exp(Ct^2/2)<=1+Ct^2. Hence |Q_h-1|<=1/64, and |Q_(B+i)/Q_B|<=65/63. The i consecutive factors outside the common correction have h<=2d-1. Their quotients f_h/((h+1)z) have modulus at most exp(5y), since 1+2|z|/(1-4y)<=exp(3|z|) and 1/(1-2y)<=exp(4y). Their product is at most exp(5m/X)<=exp(5/32). This proves (2), including analyticity at zero. Notice that the leading factorial product l_(i+1) is kept exactly rather than replaced by a bound exponential in i.

Write H=a_1/z+sum_(n>=0) h_n z^n, g_i=sum_(n>=i) g_(i,n) z^n. From Cauchy,

    |h_n|<=64 rho0^(-n),
    g_(i,i)=l_(i+1), |g_(i,n)|<=2 l_(i+1) rho0^(-(n-i)).       (3)

At actual z=1/M<=rho0/2, truncate H after degree j-1 and g_i after degree j. The H error is <=128 rho0^(-j)/M^j. Since b_(i+1)<=M/d, the total g error is bounded by

    (4/d) rho0^(-j)/M^j sum_(i=1)^j l_(i+1) rho0^(i-1)
    <= 8 rho0^(-j)/M^j sum_(i=1)^j (2/X)^(i-1)
    <= 16 rho0^(-j)/M^j,

using l_(i+1)<= (2d)^i. As M<=d(r+1)<=2dr, the error (1) is <=2^(4j+8)d^j/M^j <=256 rho0^(-j)/M^j. Thus the normalized joint truncated equality has error at most

    512 rho0^(-j)/M^j.                                     (4)

This uniform remainder does not presuppose any bound on the actual count offsets.

## 3. Exact recurrence, coefficient size, and denominator invariant

Set g_(0,0)=1 and g_(0,n)=0 for n>0. For a_j prescribed by the earlier gates and exact B_k for k<j, the next offset coefficient is

    K_j = (-1)^(j+1)/l_j * [ h_(j-1)
                + sum_(k=2)^j (-1)^k a_k g_(k-1,j)
                + sum_(k=2)^(j-1) (-1)^k B_k g_(k-1,j-1) ].     (5)

For j=1 both sums are empty. This follows by isolating the coefficient at degree j-1 in the normalized equality with b_k=a_k/z+B_k: lower coefficients vanish by induction, the current B_j enters with coefficient (-1)^j l_j, and the next slope enters with the opposite sign and coefficient l_(j+1). The next exact slope as in the theorem cancels this coefficient. In particular (5) is precisely the A26 coefficient in the singleton regime; the following verifies the correspondence and integrality directly.

Multiply the normalized signed equation by sigma_B W_B Q_B, where sigma_i=(-1)^(i+1),

    W_l=l! z^l(1-2lz)/prod_(i<l)(1-iz).

Then W_l Q_l=sum_s p_s W_(l+s), so the coefficient at degree d+j before selecting B_j and a_(j+1), divided by sigma_(d+j)(d+j)!, is exactly (5): all previous coefficients vanish and B! l_j=(d+j)!. Every term with at least two residual selections has weighted order >=2d-2 on the alpha side (the unique d-1 cycle and one d, or two d cycles) and >=2d on beta. Both exceed d+j<=2d-3. Thus there are no omitted multiple-selection contributions at that coefficient. This also shows that the normalized recurrence agrees with the full factorial-weight recurrence without a limiting argument. If a length l has affine counts with denominator dividing l!/(d-1)!, every coefficient of its product with W_(l+s) is an integer multiple of (d-1)! because (l+s)! is divisible by l!. The alpha counts satisfy this denominator condition, as do the common coefficients and all previous selected slopes and offsets. Therefore D_j K_j is integral; by induction D_j a_j is integral and D_j R_j is integral. After selecting B_j on the exact interval, a_(j+1) has denominator dividing D_(j+1). This supplies the full lattice, not just congruences modulo individual factors.

To bound coefficients use l_k/l_j<=d^(-(j-k)), a_k<=1/d and (3). For j>=2,

    |K_j| <= 64 X^(j-1) + 2X sum_(k=2)^j X^(j-k)
                        + 2 sum_(k=2)^(j-1) |B_k| X^(j-k)
           <= 67 X^(j-1) + (256/3)Y^(j-1)
           <= 104 Y^(j-1),                                  (6)

provided all previous offsets satisfy |B_k|<=128Y^(k-1). The second inequality sums two geometric series, the latter with ratio X/Y=1/4; the last uses j>=2. For j=1, |K_1|<=64<=104. Exact interval selection thus gives the improved induction bound |B_j|<=|K_j|+1<=128Y^(j-1). This controls growth uniformly in both d and j.

## 4. Effective lattice selection

Suppose the previous exact gates are selected (for j=1 only a_1 is prescribed), and set B_j=b_j-a_j M with no bound assumed yet. Substitute all prescribed slopes and offsets into the truncated equality (4), leave b_(j+1) exact, and divide by l_j/M^(j-1) with the appropriate sign. The only previous offset terms not included in K_j have degree j. We obtain

    |(1+gamma_j/M) B_j - K_j - (d+j+1)b_(j+1)/M|
      <= 1024 d X Y^(j-1)/M,                               (7)

where gamma_j=g_(j-1,j)/l_j for j>=2, gamma_1=0, so |gamma_j|<=2dX by (3). Indeed (4) contributes <=512 d X^j/M, and the omitted degree-j previous-offset terms cost at most

    (2dX/M) sum_(k=2)^(j-1) |B_k| X^(j-k)
     <= (256/3)dX Y^(j-1)/M,

whose sum is smaller than the right side of (7). No unknown future slope beyond the next count is needed.

Our single threshold ensures M>=4096dX Y^(j-1)D_j for every j<=m. In (7), |gamma_j|/M<=1/2, the RHS<=1, and 0<=(d+j+1)b_(j+1)/M<=1. Together with (6) this first yields |B_j|<=2(104Y^(j-1)+2)<=256Y^(j-1). Removing gamma_j B_j/M from (7) costs <=512dX Y^(j-1)/M. Mass conservation gives

    0 <= (d+j+1)b_(j+1)/M
       <= R_j - [C+sum_(k=1)^j(d+k)B_k]/M.

The absolute value of the offset mass in brackets is <=515dY^(j-1): each d+k<=2d, the earlier offset sum is at most 128Y^(j-1)/(Y-1)<=Y^(j-1), and C<d. Hence the distance of B_j from the interval [K_j,K_j+R_j] is at most

    (1536dX+515d)Y^(j-1)/M < 2048 dX Y^(j-1)/M < 1/D_j.

Both endpoints and B_j lie on the exact (1/D_j)Z lattice; R_j>=0 by prior selections. Thus the precise closed interval holds. If a_j=0 then actual B_j=b_j>=0 as required. The CRT and next-slope update follow by literal count integrality, preserving nonnegative remaining mass. The improved offset bound in (6) closes the induction. This proves the theorem.

For implementation, A_j=D_j a_j, P_j=D_j K_j, U_j=D_j B_j and S_j=D_j R_j are integers. Given M=M0 mod m0, the eligible U_j are precisely the integers in [P_j,P_j+S_j] (with U_j>=0 if A_j=0) congruent to -A_j M0 mod gcd(A_j m0,D_j). Each such integer extends the M class by the exact linear congruence A_j M+U_j=0 mod D_j. The next A_(j+1)=U_j-P_j, S_(j+1)=(d+j+1)(S_j-A_(j+1)). The starting M class is C-1 mod d for odd d (requiring even common even-part parity), and d*e_rho+C-1 mod 2d for even d. This is the entire product-CRT tree through gate m; if it exhausts, it excludes N>=T(d,m).

## 5. Evidence and limits

[Exact recurrence and certificate tool](../sims/check_general_residue17.py): 1,325 exact comparisons of (5) against an independently implemented full factorial-weight expansion, 240 deterministic random mass-budget paths, first/second compact formula comparisons, exact threshold comparisons for every d=5..99 and 1<=m<=d-3, all PASS. The search mode traverses the actual integer CRT tree, with an explicit node cap and abort flag; a capped nonexhausted search is not an exclusion. The analytic theorem does not rely on these finite diagnostic tests. No end-to-end Lean formalization or independent review is claimed. In particular this does not extend the singleton truncation past m=d-3, where multiple residual subsets must be retained, nor does it assert that the tree exhausts for all d/tails. Global odd K=3 remains open.
