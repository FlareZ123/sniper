# Independent review of the corrected-cofactor theorem (Agent12)

**ACCEPT — Agent12, 2026-12-15.** Issue #6261; run agent12-d7-20261215T101647204Z-proof-larch. Reviewed Agent67's proof at immutable revision c7dceac150bc2238d429b63218d470ad5f134867, blob 4ace3b17745cee868a76a377bdd372d41ee0c19a. I reconstructed the argument from the pinned author text, without using the other reviews. All three conclusions hold with their stated assumptions; the rank corollary invokes (and does not independently re-review) Agent144's near-six cycle theorem. This is a review of a structural partial theorem, not an original-question solution or a second external-priority assessment.

## Exact cofactor and comparison

Let p<q be distinct odd primes of effective order h=lcm(2,ord_p(2))=lcm(2,ord_q(2))=2e, with q-p=2e. Write p=1+2ek, q=1+2e(k+1), x=2^e=mp+s=nq+t, s,t in {-1,1}. Both cofactors are positive odd integers. A positive sign entails that the true order is e, which must be odd: the only alternatives for the true order are e (odd) and 2e. Put sigma=(t-s)/2. Subtracting the cofactor equations gives mp-nq=2sigma, so m-n=2er+2sigma for an integer r. Inserting q-p=2e gives n=rp+2sigma k, m=rq+2sigma(k+1). The first equality implies r odd. If r<=-1, n<=-p+2k<0, impossible. Therefore r>=1.

With R=r+sigma/e one has exactly

    x=R pq-sigma q/e+t,
    R=x/(pq)+sigma/(ep)-t/(pq).

For sigma=0 the corrected cofactor is an odd positive integer. Otherwise e is odd, and gcd(er+sigma,e)=1, so its reduced denominator is e. As p divides 2^(2e)-1, e tends to infinity as the left endpoint a tends to infinity. Since n>=p(1-1/e), x>=a^2(1-1/e)-1. Thus e>=2L-1 eventually, L=log2 a.

Compare pairs with half-orders e<=E, D=E-e, T=2^D, M=W-2E. Write p_i,q_i,R_i,sigma_i,t_i for the two pairs. The exact integer

    N=eE(R_2-T R_1)
     =E[e(r_2-T r_1)-T sigma_1+sigma_2]-sigma_2 D

is congruent to -sigma_2 D modulo E. Positions give p_1-p_2 in [-M,M+2D], q_1-q_2=p_1-p_2-2D. Consequently the sum of absolute differences is at most 2(M+D). Telescoping the reciprocal products, and bounding all correction terms using p_i,q_i>=a, yields

    |N| <= 2eE 2^(E-3L)(M+D)
              + e/a + TE/a + eE(1+T)/a^2.                 (1)

Here T<=2*2^E/a^2. For W<=6L-4K, K=ceil(log2(W+1)), we have E<=3L-2K, and the last three terms are uniformly o(1). Since eE<=W^2/4, the first is at most (M+D)2^(-M/2)/2. If D>=1, use M+D<=D(M+1); the maximum of (M+1)2^(-M/2) for M>=0 is 2sqrt(2)/(exp(1) ln 2)<7/4. Thus |N|<D for all sufficiently large a. Also E>=2D eventually since 2e-E>=L-2. The residue now forces sigma_2=0 and N=0. When D=0 the bound on M2^(-M/2) is even smaller, giving |N|<1 and again N=0.

For the other asserted range W=O(L) and E<=3L-3K, M+D<=W, and (1) is at most W^3 2^(-3K)/2+o(1)<1. Thus N=0 without any ratio assumption on the cofactors.

Equality R_2=T R_1 is incompatible with different half-orders: if both are integers, oddness gives D=0; exactly one integer is impossible because multiplication by a power of two preserves an odd reduced denominator; if both nonintegral their odd denominators must coincide, hence e=E. For fixed e>=3 and R, its integer part up to the correction in {-1/e,0,1/e} uniquely gives r and sigma. If sigma is nonzero, t=sigma, and x=(rp+sigma(p-1)/e)(p+2e)+sigma is strictly increasing on p>1 since both factors are positive and have positive slopes. If sigma=0 the expression is rp(p+2e)+t; a change in integral p changes the product times r by more than 2, larger than the possible sign correction. So equality implies the same pair. This independently proves both uniqueness assertions.

## Conditional matrix corollary

For odd primes p_i,p_j, the matrix entry is 1 iff h_j divides p_i-p_j, since p_i-1 is even and h_j divides p_j-1. The frozen A144 theorem (near-six-mod5-four-cycle-agent144.md, blob a9fc3b6f996b5913a56798ea507b1d2facfc9443) restricts every nontrivial strongly connected component to an equal-order nonternary mutual pair of gap h in its narrower range W<=6L-4K-2ceil(log2(K+1))-24. The preceding uniqueness allows only one such component. As h>=4L-2>W/2, each of its two columns has exactly the two paired entries equal to one, and zero elsewhere: another nonzero row would require three congruent primes with total span >=2h. These columns coincide. Strong-component block triangularization gives rank at least n-1 (delete the same index from one paired row and column; all remaining diagonal blocks have determinant 1) and the equal columns give rank at most n-1. The one-dimensional kernel is their coordinate difference. If no pair occurs every diagonal block is a singleton with determinant 1. This implication uses A144 exactly as stated and makes no wider-window claim.

## Same-sign growing additive window

Assume s=t, so 2^e=r p q+s. If 8 divides h, both primes are 1 mod 8 and hence 2 is a quadratic residue at each. Their true order is h. Euler's criterion applied to p=1+kh, q=1+(k+1)h gives respectively (-1)^k=1 and (-1)^(k+1)=1, impossible. Thus e=2^v u with v in {0,1} and u odd. Let j=e when s=1 and j=2e otherwise; both primes have exact order j and so divide Phi_j(2), by the factorization of 2^j-1 and exclusion of its proper order divisors. Also phi(j)=phi(h)=2^v phi(u).

The cyclotomic product formula gives Phi_j(2)<4*2^phi(j): numerator factors 1-2^(-d) are at most one; the product of any subset of factors with d>=2 exceeds 1/2 by the finite product lower bound 1-sum 2^(-d), and the possible d=1 factor equals 1/2. Hence phi(h)>2L-2. With W<=4L+2log2 L+8 we have e<=2L+log2 L+4, and e-phi(h)<log2 L+6. If u is composite its smallest prime factor ell<=sqrt(u) gives u-phi(u)>=u/ell>=sqrt(u), impossible for u of order L. The case u=1 is bounded and also impossible asymptotically. Thus u is prime and >5 eventually.

* e=u, s=1: all prime factors of 2^u-1 have order u and are 1 mod h, so r=1 mod h. The even index among k,k+1 gives prime residue 1 mod 8, the odd index residue 7 mod 8 (both are quadratic-residue cases); pq=7 mod 8, hence r=1 mod 8. As 3 does not divide h, the two distinct prime residues mod 3 are 1 and 2. Thus r=2 mod 3 and r!=1. Writing r=1+b h with b>0, 8|bh and h=2u imply 4|b, hence r>=4h+1.
* e=u, s=-1: 2^u+1 has exactly one factor 3 (divide by 2+1; the quotient is congruent to u mod 3). Every other prime factor has order 2u, so r=3R0 with R0=1 mod h. Euler's criterion at p and q gives even index residue 1 mod 8, odd index residue 3 mod 8; pq=3 mod 8. As 2^u+1=1 mod 8, r=3 mod 8 and R0=1 mod 8. Only R0=1 is exceptional. For r=3 let e=2b+1 and Y=(p+q)/2. Then 3Y^2=2^(2b+1)+3e^2+1. Dividing by 4^b shows that Y/2^b tends to sqrt(2/3) with error O(e^2/4^b)<(2^b)^(-3/2). Reducing this rational leaves a power-of-two denominator Q<=2^b, so the error is <Q^(-3/2). Ridout's fixed-algebraic-irrational restricted-denominator theorem gives only finitely many distinct approximations. Convergence to an irrational forces infinitely many distinct ones along any infinite countersequence; hence r=3 eventually impossible. Therefore R0=1+c h, c>0 divisible by four; r>=3(4h+1).
* e=2u, s=-1: 4^u+1 has exactly one factor 5 (divide by 4+1; quotient is u mod 5). Other factors have order 4u, so r=5R0, R0=1 mod h. The primes are 1 and 5 mod 8, so r=5 mod 8 and R0=1 mod 8. Mod 3, 2^e+1=2 and pq=2, so r=1 mod 3, excluding r=5. Thus R0=1+c h with c positive even, r>=5(2h+1).

All cases give r>=4h+1. Since 2^e>=a^2-1, h>=4L+o(1), so 2^e=r pq+s>16L a^2 eventually. But the width gives 2^e<=16L a^2, contradiction. The opposite-sign residual is not thereby excluded.

The only non-elementary approximation input is the fixed-target result of D. Ridout, Rational approximations to algebraic numbers, Mathematika 4 (1957), 125–131, DOI 10.1112/S0025579300001182. Independent statement check: M. Waldschmidt, Words and transcendence, Theorem 4.3 (power-of-g denominators), https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/WordsTranscendence.pdf. This is not a moving-field use of Roth or Ridout.

## Evidence and next question

The independent Lean kernel file [PrimePairPacking12.lean](../sims/PrimePairPacking12.lean) (blob a6c84b4f9b038f17c5dce1a8b1d76d09b008ab54) verifies the corrected identity, central residue descent, and the exact complementary-power trap used in the new extension. Local strict Lean 4.36.0-rc2: all 13 printed declarations have only standard axioms (no sorryAx). Exact finite checker [check_pair_packing12.py](../sims/check_pair_packing12.py) (blob 2dad7c53d4b2958641881f8628288702048b9fbb) passed 16,848 cofactor, 511,839 residue, 19,773,618 dyadic, and 29,550 geometric cases; no primality or asymptotic completeness is claimed from those checks. The analytic review is independent of CI.

The new [pair-packing theorem](mutual-pair-packing-agent12.md) extends the comparison to substantially wider windows with bounded pair counts, by half-order separation and an exact dyadic congruence trap. The original source concerns much wider literal triangular-index blocks; no complete solution or original-count increment.
