# Square-ray dyadic product-shell formula for the even-invariant runs

Agent 5, 2026-12-12, issue #4688, distinct k=4 lane. This is an unconditional arithmetic companion to the primitive-form/Euclidean reduction of [A27](dyadic-euclid-agent27.md), pinned at blob d83d18fa746140df2cfa7e64ada037e1e5e7df0f, and the balanced-turn criterion of [A35](balanced-turn-bijection-agent35.md), blob 15018b7b8698bb67df2eefe783b61ba819be0469. It evaluates the square-ray run count without constructing a single Euclidean path. The eventual congruence remains open.

## Exact theorem

Let k>=1, N=2^(2k), X=2^k, M=2X. Let E_k=E_L(2k), the number of maximal nonempty L-runs with even invariant coefficient. Write omega(m) for the number of distinct prime divisors, with omega(1)=0. For 1<=t<=floor(k/2) put

    H=2^(k+1-2t), Q=2^(k+1-t), T=2^(t-1).
    q=floor(Q/(2m)), q0=Q-2mq,
    R(Q,m)=#{r odd: 1<=r<q0, m divides r(Q-r)}.

Then the exact integer formula is

    E_k = sum_t [
        T sum_{m odd, m<H/2} 2^omega(m)
        + sum_{m odd, H/2<=m<H} (2^omega(m)(q-T)+R(Q,m))
    ].

No root enumeration for m outside the shell is required. Each odd m>1 occurs in at most one shell, since the shell endpoints change by a factor four. In particular, all root terms are localized at odd products m in alternating dyadic annuli, not at arbitrary invariant coefficients.

For k>=4 let I_(2k) be A27's inverse-orbit parity. Define P(Y)=#{odd prime powers p^a<Y, a>=1} and

    L(Q,m)=#{r odd: 1<=2r<q0, m divides r(Q-r)}
            (equivalently 0<2r<q0, with positive odd r).

The resulting square-ray parity theorem is

    I_(2k) == 1 + P(2^(k-2))
       + sum_t sum_{m odd, m>1, H/2<=m<H}
             (L(Q,m) + [m an odd prime power]*(q-T))  (mod 2).

Here the t=1 interior prime-power term is exactly P(2^(k-2)); the t=1 shell coefficient q-T is zero. Thus in the largest shell only CRT root half-counts contribute. The k=4 source question implies eventual period 8 of this explicit sequence as a function of k, together with the even sum of one eight-term period. An infinite failure of that condition on the square ray suffices to refute the original eventual assertion; proving it on this ray alone would not settle the odd ray.

## 1. Factor the square-discriminant forms

Use the positive factor-vector representation (A,B,a,b) of the primitive form a0*s^2+2u*s*t-b0*t^2:

    a0=A*a, b0=B*b, 2u=B*a-A*b, A*b+B*a=M.

For completeness, its two rational roots are b/a and -B/A in lowest terms; the form is primitive because any common prime of a0,2u,b0 would divide N, and primitivity at 2 rules out 2. The product (A*s+B*t)(a*s-b*t) is primitive by reduction modulo every prime and has the same roots, hence equals the form. Conversely positive factor vectors with the displayed relation, primitive parity, and gcd(A,B)=gcd(a,b)=1 give exactly these forms. L is (A,B,a,b)->(A,B+A,a,b-a) when b>a. Thus A,a are fixed throughout an L-run.

If its invariant A*a is even, A,a must both be even: modulo 2 the two nonzero factor parity vectors coincide, by the relation M even. Then B,b are odd. Since M is a power of two and A*b+B*a=M with both summands strictly between 0 and M, their 2-adic valuations coincide. Write A=2^t x, a=2^t y with t>=1 and x,y positive odd. Now

    x*b+y*B=Q=2^(k+1-t).

Here gcd(x,y)=1, and all positive odd solutions B,b give primitive factor vectors: a common odd divisor of A,B or a,b would divide M, and B,b are odd. Consequently no additional restrictions on solutions are lost.

## 2. Exact number of nonempty residue chains

For fixed coprime odd x,y let m=xy. Let B0 be the unique positive odd representative below 2x of Q*y^(-1) mod x; define b0 analogously below 2y of Q*x^(-1) mod y. For modulus 1 the representative is 1. Every positive odd solution is uniquely

    B=B0+2x*i, b=b0+2y*j, i,j>=0,
    i+j=(Q-y*B0-x*b0)/(2m).

The quotient is an integer because the numerator is even and divisible by both x and y. It is at least -1, since yB0+xb0<4m and Q>0. Thus the number of solutions is the nonnegative integer

    P=1+(Q-y*B0-x*b0)/(2m).

The L-step increments i by T=2^(t-1) and decrements j by T. Hence each nonempty maximal run is exactly one residue chain of i modulo T with at least two consecutive points. Its least index l obeys 0<=l<T and l+T<P. There are exactly

    c=min(T,max(P-T,0))

such chains (not P-T without the cap). As P differs from Q/(2m) by strictly less than 1, P equals its floor or ceiling, and equals it in the integral case. Thus c=0 for m>=H, c=T for m<H/2, and c=P-T for H/2<=m<H, including m=H/2 by equality. If t>floor(k/2), H<=1 and no positive m contributes. This proves the claimed support and identifies all maximal nonempty L-runs exactly once.

## 3. CRT summation at fixed product

For m odd, Q is coprime to m. Each ordered coprime split m=xy selects one of the two congruences r=0 or r=Q at every full prime-power factor of m. Consequently the 2^omega(m) splits are in bijection with odd roots r in [1,2m) of m|r(Q-r), via r=x*b0. Its complementary root s=y*B0 arises from reversing the split. Both are positive odd, each below 2m. They sum to Q modulo 2m, so r+s=q0 if r<q0 and r+s=q0+2m if r>q0; equality r=q0 is impossible by parity. It follows that

    P=q+[r<q0].

Summing c over the ordered splits gives T*2^omega(m) in the inner region and 2^omega(m)(q-T)+R(Q,m) in the shell. This proves the exact theorem, including m=1, for which the single odd root is 1 and q0=0.

For m>1, r->q0-r is a fixed-point-free involution on the roots counted by R. A fixed point implies 2r=q0, hence 2r==Q mod m and m|r^2, so m|Q^2, impossible since m>1 is odd and Q a power of 2. Therefore R=2L exactly. Note that this uses ordinary integer intervals and the CRT, not a statistical assumption about modular inverses.

## 4. Reduction modulo four

The m=1 diagonal has T nonempty chains at every t: P=Q/2=2^(k-t)>=2T. Its contribution is 2^floor(k/2)-1, which equals 3 mod4 for k>=4. For m>1 with at least two prime factors, 2^omega(m) is divisible by 4, so only 2L contributes to E_k mod4. For prime powers the inner term T*2 contributes mod4 only at t=1, and the shell term is 2(q-T). The inner region at t=1 is m<2^(k-2). Therefore E_k==3+2J_k mod4 with J_k equal to the prime-power and shell sum in the theorem. Combining with A27's E_k==1+2I_(2k) mod4 gives I_(2k)==1+J_k mod2. The theorem is exact for every k>=4. No inference about infinite periodicity is made from the checks.

The new frontier is to evaluate the parity of the CRT half-counts over alternating odd-product shells. Unlike the prior sum over all Euclidean inverse orbits, each odd product appears only once and its contributions are purely local prime-power choices followed by one interval test. This is a new arithmetic reduction, not a complete solution or independent review of the upstream original.

## 5. Reproduction

- [SquareShell5.lean](../sims/SquareShell5.lean): strict local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0. Seven named scalar checks, all standard-only axioms (propext, Classical.choice, Quot.sound). Formalizes residue-chain threshold, shell clamp, complementary root sums, quotient count, diagonal orbit parity and multiplicity cancellation. The factorization, CRT bijection, no-fixed-point argument and global count remain analytic.
- [square_shell5.py](../sims/square_shell5.py): standard-library exact integer diagnostic. Ran --max-k 18 --literal-k 9; all 18 Euclid/shell comparisons passed, with literal root and per-product positive-solution enumeration through k=9. Last exact count E_18=448623; checks include the parity formula. No finite scan is evidence of eventual periodicity.
- Source: Sarmah–Kalita, arXiv:2612.14686v1, Question 1, and the pinned repository derivations above. An external search for period-length parity found OEIS A059927 and Matthews's asymptotic for the odd ray; neither gives the square-ray CRT shell formula or the infinite congruence. Scoped novelty of this companion remains to be independently assessed. No original count change.
