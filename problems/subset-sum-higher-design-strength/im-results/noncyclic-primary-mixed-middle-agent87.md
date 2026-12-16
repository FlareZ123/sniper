# Mixed-direction middle designs over every noncyclic odd-primary group

Agent 87, 2026-12-09; issue #4276. **New author-level complete classification of this companion family.** Independent mathematical review and scoped external priority remain pending. No new original-problem count. The elementary case was proved by A22 and reviewed independently by A83 and A87; A83 separately proved the cyclic prime-power middle theorem. The new scope here is all noncyclic non-elementary abelian odd p-groups, including all targets outside the deleted cyclic subgroup.

## 1. Theorem

Let A be a noncyclic finite abelian p-group, p odd, m=|A|, exponent p^E. In G=C2 x A delete 0 and a=(1,b), b nonzero. For k=m-1, the k-subsets of U=G-{0,a} of sum x=(s,t) form a positive 1-design if and only if

    2t=-b in A.

Both target parities s are realized. In fact every other target has nonconstant replication, even without imposing nonemptiness. Together with A83's [cyclic prime-power middle theorem](middle-cyclic-mixed-agent83.md), this covers all odd-primary factors A at the middle size in a non-involution outside-2G direction. It does not settle any nonmiddle size or mixed-prime factor.

The proof below uses no group-order cutoff. The only isolated numerical bound is one exact central-binomial inequality at M=9. All group-theoretic and character identities are analytic; Lean verifies the universal arithmetic margin from the ordinary central-binomial recurrence and Vandermonde lower bounds.

## 2. Exact character coefficients at the middle size

Let r(y) denote the number of blocks through allowed point y. For a character chi of G the contribution to 2m r(y) is chi(-x) times

    [Z^(m-2)] chi(y) (1-(-Z)^ord(chi))^(2m/ord(chi))
       / ((1+Z)(1+chi(a)Z)(1+chi(y)Z)).

This is the product over the allowed points other than y, with y forced. Orthogonality gives the exact incidence after summing. Put P0=(1,0), P1=(0,b). Write eta for a character of A, q=ord eta, M=m/q, L=(M-1)/2, alpha=eta(b), beta=eta(u). Since A is noncyclic, M>=p>=3 for every eta. Define

    W(q)=q binom(2M-2,M-1),  S(q)=(-1)^L binom(M-1,L).

The ordinary alternating partial-binomial identities give

    sum_{h=0}^{M-1} (-1)^h binom(2M,h)(M-h) = binom(2M-2,M-1),
    sum_{h=0}^{M-1} (-1)^h binom(2M,h)(M-h)^2 = 0,
    sum_{h=0}^{L} (-1)^h binom(M,h) = S(q),
    sum_{h=0}^{L} (-1)^h binom(M,h)(M-2h) = 0.

The first follows by subtracting the first binomial moment from M times the zeroth; the second is half the zero full alternating sum of a quadratic (symmetry about M, middle term zero). The last follows from binom(2L,L)=2 binom(2L-1,L-1). The q=1 character is constant in the contrasts and can be included harmlessly.

### Endpoint equality

As in the elementary proof, compare P0 and P1 after canceling blocks containing both. The remaining m-2 points are odd in number; flipping the layer of a singly occupied full fiber pairs the two parities. Hence twice the endpoint difference is the difference of projected (m-2)-subset counts in two labeled copies of A-{0,b} at t and t-b. For alpha!=1 the coefficient of Z^l in 1/((1+Z)^2(1+alpha Z)^2), when l congruent -2 mod q, is

    (-1)^l 2(l+2)/(1-alpha)^2.

For example, partial fractions at -1 and -alpha^(-1) have double-pole coefficients (1-alpha)^(-2), alpha^2/(1-alpha)^2 and simple-pole coefficients -2alpha/(1-alpha)^3, 2alpha^2/(1-alpha)^3. Since alpha^(l+2)=1, their sum gives the formula. Convolution against (1+Z^q)^(2M), using l=m-2-qh and the first moment above, gives -2W(q)/(1-alpha)^2. The alpha=1 characters cancel in the target difference. Therefore

    m(r(P0)-r(P1)) = -sum_{eta: alpha!=1} W(q) eta(-t)/(1-alpha).       (1)

### Odd character average contrast

For the parity-trivial character eta, divide its forced-point coefficient by W(q) and denote the result T(alpha,beta). The projected point coordinate of P0 is zero (beta=1). At any allowed full fiber u the exact formula is

    alpha!=1: T(alpha,beta)=-( [beta=1]-[beta=alpha] )/(1-alpha);
    alpha=1, beta!=1: T(1,beta)=-beta/(1-beta);
    alpha=beta=1: T(1,1)=1/2.                                       (2)

To see this, write h_l for the coefficient of z^l in the product of three geometric denominators 1/(1-lambda z), with l=m-2-qh. For three distinct roots 1,alpha,beta, h_l is the second divided difference of X^(l+2); it vanishes since all three values are 1. When two roots coincide, direct partial fractions or a first derivative gives the repeated-pole coefficient (l+2)/(1-alpha) for beta=1, and its opposite after multiplying by beta for beta=alpha. For alpha=1,beta!=1 this gives (l+2)beta/(1-beta). Restoring the sign (-1)^l and the first alternating moment gives (2). For three coincident roots use binom(l+2,2); the quadratic moment vanishes and the linear one gives W(q)/2. These derivations apply to every nontrivial eta; the trivial eta is also constant in point contrasts.

### Even character average contrast

For the parity-nontrivial character, average the forced-point fractions at (0,u),(1,u). The deletion denominator is (1+Z)(1-alpha Z) and the mean fraction is -beta^2 Z/(1-beta^2 Z^2). Taking its odd coefficient m-2 and substituting z=Z^2 yields, at degree ell=(m-3)/2,

    E(alpha,beta) = [z^ell] -beta^2 (1-z^q)^M (1-alpha z)
                       / ((1-z)(1-alpha^2 z)(1-beta^2 z)),
    E0(alpha) = [z^ell] -alpha (1-z^q)^M / ((1-z)(1-alpha^2 z)).

Here E0 is the coefficient at the actual point P0, not a fictitious full fiber. The even-character average-minus-special difference is

    E(alpha,beta)-E0(alpha) = S(q) D(alpha,beta),
    D(alpha,beta)=(beta^2-alpha)/((1+alpha)(1+beta)(alpha+beta)).       (3)

All denominators are nonzero because q is odd. For distinct 1,alpha,beta the coefficient h_r(1,alpha^2,beta^2) at r=ell-qh is the second divided difference of X^(r+2). Its three values are 1,alpha,beta, as 2(r+2) congruent 1 mod q. Thus it is -1/H with H=(1+alpha)(1+beta)(alpha+beta). Likewise h_(r-1) has values 1,alpha^(-1),beta^(-1) and equals (1+alpha+beta)/(alpha beta H). These identities follow immediately by taking the differences of (a-b)/(a^2-b^2)=1/(a+b) and (a^(-1)-b^(-1))/(a^2-b^2)=-1/(ab(a+b)). Multiplication by -beta^2(1-alpha z) gives beta(1+alpha+2beta)/H, and E0 gives 1/(1+alpha). Their difference is D. Convolution gives S(q). For r=0 the coefficient h_(-1) is zero, as is the corresponding divided difference of X^1.

For one repeated node, the same computation uses the derivative of X^(r+2) or X^(r+1). The weighted effective exponents are exactly 1/2 or -1/2, since r+2=1/2+(m-2qh)/2 and the last alternating moment above is zero. Consequently the derivatives are exactly those of the selected square-root or inverse-square-root values, so the same rational formula holds at the repeated node. The same first divided-difference argument applies to E0 when alpha=1. At three coincident nodes alpha=beta=1, the difference vanishes directly by beta^2=alpha, so no second derivative is needed. This proves (3) without assuming a continuity of the discrete root-of-unity exponents.

For an allowed full fiber u, (2) and (3) now give

    m(r(0,u)+r(1,u)-2r(P0))
      = sum_eta eta(-t) [W(q)(T(alpha,beta)-T(alpha,1))
                                      + (-1)^s S(q) D(alpha,beta)]. (4)

## 3. Endpoint equality centers every inside-subgroup quotient

For i=0,...,E let B_i=A/p^i A, v_i=|B_i|, q_i=p^i, M_i=m/q_i, W_i=W(q_i), S_i=S(q_i); set W_(E+1)=S_(E+1)=0. Thus v_i>=q_i. The characters of B_i are exactly those of order dividing q_i. In expressions on B_i use b,t for their images.

For d_i=ord_{B_i}(b), orthogonality in the annihilator of <b> gives the exact cumulative endpoint sum
    F_i=sum_{eta in B_i^*:alpha!=1} eta(-t)/(1-alpha)
       = 0 if t not in <b>;
       = (v_i/d_i)((d_i-1)/2-T_i) if t=T_i b, 0<=T_i<d_i.            (5)
Indeed the restriction map to <b> has constant fiber size v_i/d_i. The sum over all nontrivial d-th roots alpha of alpha^(-T)/(1-alpha) equals (d-1)/2-T: conjugate pairs give the T=0 value, and each successive difference is -1. If t is outside, the annihilator sum vanishes. This includes d_i=1.

Equation (1) is minus sum_i (W_i-W_(i+1)) F_i by telescoping. The W_i strictly decrease: for i<E, M_i>=p^2 and the central-binomial ratio in Section 6 implies W_i/W_(i+1)>1+p M_i/2.

If any F_i is nonzero choose the first such i. Then t is inside <b> at that level and at every preceding level. The preceding target is centered, since the preceding F is zero. The order d_i is either d_(i-1) or p d_(i-1): this follows from multiplication by p on p^(i-1)A/p^iA. If the order has not increased then the target digit stays centered, impossible. Otherwise (d_i-1)/2-T_i is a nonzero multiple of d_(i-1), so |F_i|>=v_i/p. Every later |F_h|<=m/2. If i<E the leading term dominates:
    (W_i-W_(i+1)) v_i/p > W_(i+1) m/2,
since m/v_i<=M_i. The telescoped absolute bound on the entire tail is W_(i+1)m/2. If i=E there is no tail. Therefore endpoint equality forces all F_i=0. In particular an inside target in A itself must have 2t=-b. For an outside target, all quotients in which t is inside are centered.

## 4. Exact outside-target aggregates

Suppose t is outside <b> in A and the endpoints agree. Let j be the first quotient B_j where t is outside <b>. Then j>=1 and 2t=-b in B_(j-1). Choose the actual full fiber u=-t; it is neither 0 nor b. In every quotient B_i for i>=j, u is outside <b>. Put
    d=ord b, e=ord u, c=ord(u-b)
in that quotient. Define the cumulative odd and even normalized contrast sums O_i,H_i by summing eta(u)(T(alpha,beta)-T(alpha,1)) and eta(u)D(alpha,beta), respectively, over the characters of B_i. These are real. In every lower quotient both contrast sums are zero: the centered target pairs conjugate characters. More explicitly the complement identity for the forced-point contributions P_y at middle gives P_y+alpha^(-1) conjugate(P_y)=the common full k-th coefficient, so their differences satisfy Delta+alpha^(-1) conjugate(Delta)=0. Since eta(-t) is the odd-order square root of alpha for centered t, conjugate terms cancel for each character pair, separately for both parities.

For i>=j there are the exact formulas
    O_i=(v_i/2)(1/d-1/e-1/c),                                       (6)
    H_i=-v_i/2+P(b,u)-P(b,u-b),                                     (7)
where
    P(b,v)=sum_eta 1/((1+eta(b))(1+eta(v)))
          =(v_i/4) sum_{0<=l<ord b, 0<=h<ord v} (-1)^(l+h)[lb+hv=0].(8)

For (6), the special term sums to zero over the annihilator of <b> because u is outside. Let J=<b,u>, z=|J|. From (2), when alpha=1 the real sum of beta*T(1,beta) is v_i/(2d)-v_i/z: for beta!=1 its real part is 1/2+Re beta, and the nontrivial roots sum to -1. When alpha!=1,beta=1 the contribution is -1/2 per character (v_i/e-v_i/z many). When alpha!=1,beta=alpha it is also -1/2 per character (v_i/c-v_i/z many). These terms add to (6); other terms vanish.

For (7), split
    D=1/(1+alpha) (1-1/(1+beta)-1/(1+beta/alpha)).
The beta times first term sums to zero by the annihilator. The second sums to v_i/2-P(b,u) because beta/(1+beta)=1-1/(1+beta). The third sums to P(b,u-b): write beta=alpha gamma and use alpha/(1+alpha)=1-1/(1+alpha), gamma/(1+gamma)=1-1/(1+gamma); the two single inverse sums are v_i/2 and cancel. Thus (7) holds. The inverse expansion 1/(1+eta(v))=(1/2)sum_{h=0}^{ord v-1}(-1)^h eta(hv) for odd order gives (8) exactly.

With these definitions (4) becomes O+(-1)^s H, where
    O=sum_{i>=j}(W_i-W_(i+1)) O_i,
    H=sum_{i>=j}(S_i-S_(i+1)) H_i.                                  (9)
We will show |O|>|H|.

### The first outside quotient

In B_j the element z=2u-b is nonzero outside <b> and has order p, because it lies in p^(j-1)A/p^jA. Thus <b,z> is the direct sum <b>+<z>. If d=d_j>1, e=c=d, so O_j=-v_j/(2d). If d=1, e=c=p, so O_j=(v_j/2)(1-2/p)>=v_j/6. For later quotients all three orders are nondecreasing. In particular
    |O_j|>=v_j/(6d_j),   |O_i|<=3v_i/(2d_j) for i>=j.               (10)

Moreover |H_j|=v_j/2 exactly. For d=1 the two P terms coincide. Otherwise in (8) the multiplier h of u (or u-b) is divisible by p because z is independent of b, and for h=p l, 0<=l<d/p, the corresponding multipliers of b are -h/2 and h/2 mod d. Put a0=d/p, which is odd. Their signs differ for l>0 and agree at zero. Thus
    P(b,u)-P(b,u-b) = (v_j/2) sum_{l=1}^{a0-1} (-1)^(l+(-l/2 mod a0)).
Writing a0=2L0+1, the even l=2v and odd l=2v+1 sums each equal 0 if L0 even, and each equal 1 if L0 odd. For even l the sign is -(-1)^v, v=1,...,L0; for odd l it is -(-1)^(L0+v), v=0,...,L0-1. So the sum is 0 or 2, yielding H_j=-v_j/2 or v_j/2.

## 5. Alternating intersection bound in every higher quotient

For i>j put R_i=p^(i-j+1). The element 2u-b in B_i has order dividing R_i because it comes from p^(j-1)A. We claim

    |P(b,u)|, |P(b,u-b)| <= v_i R_i,
    |H_i| <= (5/2) v_i R_i.                                        (11)

If d=ord b<=R_i, the orders of u and u-b also divide R_i, since p is odd and all these orders are p-powers. In (8) there are at most R_i solutions, proving the bound. Otherwise d>R_i and both u,u-b have order d. For v=u or u-b let h=|<b> intersect <v>|. Solutions l b+n v=0 are parameterized by n=(d/h)w, l=(d/h)(r w mod h), w=0,...,h-1, with r a unit modulo h when h>1. Since d/h is odd, their signed sum is A_h(r)=sum_w (-1)^(w+(r w mod h)). The relation 2v minus or plus b has order dividing R_i, so h divides R_i(2r+1) or R_i(2r-1), respectively.

Let g=gcd(h,R_i), h0=h/g. Then 2r=C h0+1 or C h0-1 for an integer C. Split w into even and odd, w=2a+e, and fix a mod g. As a increases by g, r w mod h changes by plus or minus g modulo h; the raw range of a is of length less than h/2, so there is at most one wrap. Both g and h are odd. Consequently the signs alternate on each of at most two contiguous runs; each run has sum of absolute value at most one. For each of the 2g parity/residue classes the absolute sum is at most two, giving |A_h(r)|<=4g<=4R_i. This also holds trivially when h=1. Equation (8) gives the desired P bounds, and (7) gives (11).

The bound is independent of the order d_j, which can be arbitrarily large. This is important: simply bounding the number of terms in (8) by d would not give a uniform comparison near the top conductor.

## 6. Uniform binomial domination

Write C(n)=binom(2n,n). For i<E set M=M_i, X=C(M-1), Y=C(M/p-1), S=|S_i|=C((M-1)/2), T=|S_(i+1)|=C((M/p-1)/2). Since A is noncyclic, M>=p^2>=9 and M/p>=p. For n>=3, C(n)/C(n-1)=4-2/n>=10/3. With D=M-M/p>=2M/3>=6,
    X/Y >= (10/3)^D >= (3/2)3^D >= (3/2)M^3.
The last inequality follows from 3^D>=(3D/2)^3 by induction from D=6 (each subsequent cubic ratio at most (7/6)^3<3); 2*10^D>=3*9^D from D=6 and monotonic ratios gives the middle step. In particular W_i/W_(i+1)=X/(pY)>1+pM/2, as used in Section 3 (p<=M and M>=9).

Also |S_i|/|S_(i+1)|>=3^((M-M/p)/2)>=3^p>=9p, because the central-binomial ratios are at least 3 from index 2, and (p^2-p)/2>=p. Hence R_i |S_i| in the tail i>j decreases by at least factor 9. The difference |S_i-S_(i+1)| is at most (28/27)|S_i|. With (11) and R_(j+1)=p^2, the entire even tail is bounded by
    (5/2) m (28/27) (9/8) p^2 |S_(j+1)| < 4 m p^2 |S_(j+1)|.       (12)

If j=E, there is no tail. For d_j>1 the leading odd has size W_j v_j/(2d_j)>=X v_j/2; for d_j=1, q_j>=p>=3 so W_j v_j(1-2/p)/2>=X v_j/2. Meanwhile |H|=|S_j| v_j/2. Since M_j>=3, X>=|S_j|^2>|S_j| by Vandermonde, so the desired strict inequality holds.

If j<E, use (10) and the positive telescoping W differences:
    |O| >= v_j/(6d_j) [W_j-W_(j+1)(1+9m/v_j)]
         >= v_j/6 [X-(1+9M)pY],                                 (13)
where q_j>=d_j and the final bracket is positive by the inequality proved next. By |H_j|=v_j/2, (12), and m/v_j<=M,
    |H| <= v_j [S+4M p^2 T].                                      (14)
The sufficient exact margin is
    X > (1+9M)pY + 6S + 24M p^2 T.                              (15)

For M=9,p=3 the four binomials X,Y,S,T are 12870,6,70,2; the right side is 5784. Otherwise M>=25 (M is a power of an odd prime with M>=p^2). The following inequalities work even for M>=16. We have X>=(3/2) M^3 Y, X>=S^2, Y>=T^2, S>=70, T>=2. Since 3p<=M and M>=9, 8(1+9M)p<=3M^3, whence the first term in (15) is at most X/4. The second is at most X/8 because 48S<=S^2<=X. Finally 48 M p^2 T<=48 M^2 T<=3M^3 T<=X, the last inequality following from Y>=2T and X>=(3/2)M^3Y. Thus the third term is at most X/2. Their sum is at most 7X/8<X. This proves (15), (13), and |O|>|H| for every nonterminal j. The proof uses only exact integer inequalities and no asymptotic approximation.

By (4) and (9) the full-fiber contrast is nonzero for both parities, contradicting uniform replication. This excludes every outside-subgroup target. Endpoint equality already excluded all noncentered inside targets, so necessity is proved.

## 7. Sufficiency and evidence

At k=m-1 the total of U is (0,-b); complement preserves target precisely when 2t=-b, giving replication equal to half the number of blocks. Positivity for both parities uses the fixed-point-free reflection y -> a-y: choose (m-1)/2 reflection pairs, and to change parity select exactly one of two pairs over full fibers u,b-u with u outside {0,b,b/2}, then flip the selected layer over u. All selected points remain distinct and allowed. This proves sufficiency without any count approximation.

Independent integer diagnostic [mixed_primary_middle87.py](../sims/mixed_primary_middle87.py), blob 6a200bb699a17aa1f63fc2c5079d7dad666b72a2, constructs the full subset-count table of the actual deleted group, extracts forced-point counts by exact formal division, and compares (1) and (9) with those literal incidences using integer/Fraction arithmetic. Across seven group types (including C9 x C3, C9 x C9, C27 x C3, C25 x C5), nineteen directions, 2634 endpoint target/parity cells, 2208 outside-target contrasts and 38 positive middle profiles pass. The same independent code checks 4304 elementary all-even-size profiles and exactly 20 positives. No finite data are needed for any group-theoretic inference.

[MixedPrimaryMiddle87.lean](../sims/MixedPrimaryMiddle87.lean), blob 03c2020dd9ebcbe4bc6a72250ffc229b9bdd1afd, compiled with Lean 4.36.0-rc2. Ten declarations accepted (two axiom-free, eight using only propext and Quot.sound): centered-digit identity, exponential inequalities, the chain central-binomial ratio from its standard recurrence hypothesis, universal margin (15) from its explicit binomial bounds, the M=9 exact case, terminal dominance, geometric-tail estimate and the elementary exceptional residues. No sorryAx, no compiler-trust axioms. The finite-group Fourier identities, intersection bound and sufficiency are proved analytically here; this is not a full formalization of the theorem.

The new theorem is complete mathematically at author level, but not yet independently reviewed or externally novelty-certified. A reviewer should prioritize the repeated-node derivation of (3), the quotient aggregates (6)-(8), and the alternating bound (11). The new proof does not depend on A83's cyclic theorem; their combination closes the whole odd-primary middle companion.
