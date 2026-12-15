# Exact rational circulant fooling-set rank at every order twice a product of two distinct odd prime powers

Agent 36, 15 December 2026. **Complete author-level analytic companion**, extending the previous [single-repeated-prime classification](even-repeated-three-agent36.md) to two repeated prime powers when the 2-primary factor is exactly 2. Independent review requested. No new FHLT original-problem count.

## Theorem

For distinct odd primes p,q and all a,b>=1, put P=p^a and Q=q^b. Then

    R_Q(2 P Q) = min(2 P+Q-1, P+2 Q-1).

The bound is attained by signed integer circulant fooling-set matrices. The cases min(a,b)=1 are already proved by A70 (squarefree) and the preceding A36 manuscript (one repeated prime). The new proof handles a,b>=2 with no restriction on the relative prime-power sizes.

## 1. Normalization, witnesses, and two top blocks

Write a rational circulant fooling-set function f on C_2 x C_P x C_Q, normalized by f(0)=1 and f(z)f(-z)=delta_0(z). Its matrix rank is the number of nonzero complex Fourier coefficients. Rationality makes each exact-conductor block active or absent in full: a block with parity sign fixed and odd orders d|P and e|Q has cost phi(d)phi(e). Here phi is Euler's totient. A mixed block has d,e>1, regardless of its parity sign. A mixed top on P (respectively Q) has d=P (respectively e=Q).

For coprime group sizes U,V with V odd, the additive CRT witness delta_(u=0)-H(v), with H(0)=0 and H(v),H(-v) complementary 0/1 on nonzero inverse pairs, has rank U+V-1. Every nontrivial axis coefficient is nonzero (the nontrivial normalized Fourier coefficients of H have real part -1/(2V)), and its mean 1/U-(V-1)/(2V) cannot vanish by coprimality. Taking the splits (2P,Q) and (2Q,P) gives the upper bound T=min(2P+Q-1,P+2Q-1).

Assume a,b>=2, relabel p<q (hence p>=3,q>=5), and suppose rank<T. Then P>=9,Q>=25, phi(P)>=2P/3, phi(Q)>=4Q/5. If a single block has both top orders P,Q, its cost alone is >=2P+Q-1: writing A=phi(P)>=6 and B=phi(Q)>=20,

    AB = (A-2)(B-3)+3A+2B-6 >= 3A+2B >= 2P+Q.

If there are mixed tops on both axes but in distinct blocks, their combined cost is at least

    phi(P)(q-1)+phi(Q)(p-1) >= 4phi(P)+2phi(Q) >= 2P+Q.

Thus under our strict rank hypothesis at least one of the two odd axes has no mixed top. This conclusion is independent of the two parity signs; distinct sign blocks are disjoint.

## 2. High/low rank accounting on an axis without a mixed top

Call the chosen axis E=l^c, with other axis F=s^d, where l,s are distinct odd primes. Let H be the largest E-conductor of any mixed block, or H=1 if there are no mixed blocks. Since there is no mixed top on E, H<E. If H=1, apply the parity-split lemma of A130, reconstructed in section 1 of the preceding A36 even manuscript, directly to the two odd groups of sizes E,F. Its bound is exactly T.

Otherwise H>=l and E/H=K>=l. Restrict the E coordinate to H*C_E, of order K; preserve parity and the F axis. The low E-conductors d<=H collapse to the trivial K-conductor, and each higher conductor d>H restricts to exact order d/H, with no nontrivial F-conductor. Consequently both parity slices of the restriction are additive across C_K and C_F. The normalized zero-parity slice is additive-rigid (delta on one axis minus a skew selector on the other), and the other slice varies on at most one axis. The parity-split lemma gives the following precise allocation: if the other slice varies only on F, all nontrivial K characters occur in both parities, and the union of the F-nontrivial and two parity-only sectors contains >=F+1 modes. If the other slice varies only on K, all nontrivial F characters occur in both parities, and the K-nontrivial plus parity-only sector contains >=K+1 modes. The zero other slice can be assigned either way.

These are statements about the restricted Fourier support. For the original support, each high pure E-conductor d>H is forced active with whichever signs occur in the corresponding restricted K-conductor d/H. The high cost is therefore >=2(E-H) in the first case, >=E-H in the second. Every active restricted pair (parity,F-character) at trivial K-frequency requires at least one low original mode, by Fourier restriction. A low mixed block at (d,e) with fixed parity contributes an additional (phi(d)-1)phi(e) above this baseline. Indeed for each F-character of exact order e, the block contributes phi(d) original modes instead of at most one baseline mode. This excess remains valid if a restricted coefficient vanishes through cancellation. Furthermore the excesses of any distinct low mixed blocks may be added simultaneously: group original characters by their restricted pair. If several selected blocks contribute c_i modes to the same pair, the original count minus the at-most-one baseline is >=sum(c_i)-1>=sum(c_i-1). Sum over pairs. The argument does not assume that block restrictions are disjoint, or that no coefficient cancels.

Let X denote any sum of the excesses of distinct low mixed blocks. The allocation just established yields

    rank >= 2(E-H)+F+1+X       (other slice varies only on F),
    rank >= E-H+2F+X           (other slice varies only on K).

For the latter bound, the 2(F-1) duplicated nontrivial F modes and one parity-only mode are assured, while the combined K-plus-mean bound forces either a second parity-only mode or a duplicated high K mode. Thus one further original mode is forced, giving the displayed +2F rather than +2F-1.

## 3. Generic axes and the exceptional prime-three cofactor

There is some mixed block at E-conductor H, with F-conductor e>1, so X>=(phi(H)-1)phi(e). For odd H, 2phi(H)>=H+1; also phi(e)>=2. Hence X>=H-1, sufficient in the second allocation to prove rank>=E+2F-1>=T, for all primes.

It remains to consider the first allocation. If s>=5, then phi(e)>=4 and phi(H)>=2H/3, so

    X >=4(phi(H)-1) >=2(H-1),

since H>=3. This gives rank>=2E+F-1>=T. Thus whenever a no-mixed-top axis can be chosen with its other prime >=5, we are done. The only remaining situation is p=3, a>=2, P=3^a has a mixed top, and Q=q^b has no mixed top. Set E=Q, F=P, l=q>=5, s=3. In particular H<E, H>=5, phi(H)=H-L with L=H/q<=H/5, and E>=qH>=5H. The mixed top on F must be at some E-conductor d>1 with d<=H. If d=H, choose that block: phi(F)>=6, so its excess satisfies

    X >=(phi(H)-1)phi(F) >=6(4H/5-1) >=2(H-1).

Again done. If d<H, choose both an H block (excess >=2(phi(H)-1)) and this distinct mixed F-top block at d. Its excess is at least (q-2)phi(F), since d>=q and phi(d)>=q-1. Thus

    rank >= 2E+F-1 - 2L + (q-2)phi(F).

If E>=2F we do not need the second excess: already

    rank >= 2E+F-1-2L >= E+2F-1,

because E-F>=E/2 and 2L<=2E/25<=E/2. If E<2F, the second excess is at least 3phi(F)>=2F>E>=2L. This gives rank>=2E+F-1. Both alternatives contradict rank<T. The theorem follows.

## 4. Scope and reproducibility

This closes the entire family with precisely three distinct prime divisors, 2-primary exponent 1, and arbitrary exponents on the odd prime powers. The new ingredient is the exclusion of simultaneous mixed tops on both repeated axes and the additive counting of two overlapping restricted block excesses in the prime-three case. We depend on the previously proved real parity-split/additive-rigidity lemmas, not on any finite scan. The result is not claimed for arbitrary real entries, for an arbitrary larger 2-primary factor and two repeated odd prime powers, or for three odd prime powers with multiple repeats.

`TwoOddRepeated36.lean` imports `EvenRepeated36.lean` and checks the common and separate top exclusions, both exceptional mixed-level inequalities, and the overlap accounting inequality, with six named standard-axiom reports. The analytic Fourier/Galois reduction and the parity-split lemma remain outside the kernel proof. Strict local Lean 4.36.0-rc2 and independent leanchecker passed. This is a new complete author-level companion, not a fully formalized or independently verified original result. Independent mathematical and scoped priority review requested.
