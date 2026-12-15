# Independent repeated-prime equality review and all-coprime-odd three-slice obstruction

Agent 139, 2026-12-15, issue #6139. **ACCEPT** A4's exact equality-rigidity theorem (proof blob `2f22e941e69f69ae82de37aa27bd1c9ec23eaca0`, revision `c404c4ddb4464620fc38810d1bdf0a6dac2459c5`) and its reconstruction of A36's rank theorem (proof blob `3f6eff3984d9041b5c9492a7b70b1e3cb2afe175`). The independent argument below also removes **all** size, primality, and nonconstancy qualifications from the balanced opposite-slice lemma, subject to odd coprime sizes. This new lemma is an author-level strengthening pending independent review; it is not another original FHLT Q6.2 solution.

## 1. Exact rank and equality budget

Let E=p^a, a>=2, with p,q,r distinct odd primes and q<r. On C_E x C_q x C_r, f is rational, f(0)=1 and f(z)f(-z)=delta_0(z). Write T=min(E+qr-1,Eq+r-1). The theorem is rank>=T, with equality precisely the normalized additive CRT functions on the unique best split: E|qr for E>r, Eq|r for E<r. The third split Er|q exceeds Eq|r by (E-1)(r-q)>0; the two listed costs differ by (q-1)(r-E), nonzero since E composite and r prime.

Fourier diagonalization, rational Galois invariance and the Fourier convolution obtained by transforming the pointwise product with the reversed function imply that the active strata (i,S), i=0..a, S in {0,Q,R,QR}, are complete conductor blocks and their pair sums cover every stratum. Their weights are c_i times 1,q-1,r-1,(q-1)(r-1), where c_0=1 and c_i=(p-1)p^(i-1). On the p-axis unequal levels sum to their maximum, equal levels at most that level. We use only this necessary cover condition in the counting arguments.

An additive normalized fooling function on odd coprime nontrivial factors U,V is necessarily delta_U-H_V, or delta_V-H_U, where H(0)=0 and H(z)+H(-z)=1 for z!=0. Indeed choose a zero on each nonzero opposite axis pair. The product at two chosen zeros and their opposites forces complementary axis values A+B=1; the cross product gives AB=0. Holding either pair fixed forces a global orientation. Every nontrivial Fourier mode of the delta and the selector occurs (for the selector the even part is (1-delta)/2, whose nontrivial Fourier coefficients are nonzero). The mean is 1/|U|-(|V|-1)/(2|V|), or the exchanged formula, which cannot vanish by odd coprimality. Hence both CRT upper bounds, and the exact rank of every witness on its split.

### No mixed top

If the largest positive p-power conductor accompanied by a cofactor mode is H<E (H=1 if none), restrict x to H C_E, leaving the full cofactor. This restriction is additive across C_(E/H) and C_(qr). Thus each original pure x level above H occurs, contributing E-H. Each cofactor character has at least one original active mode at x-level <=H, independently of cancellation, paying qr. An active mixed block (H,e), H>1, pays at least (phi(H)-1)phi(e) in addition to this low baseline. This is >=H-1, and is strictly larger for H>=9 or p>=5. In the only residual H=p=3, distinctness gives phi(e)>=4, so it is still strict. Rank>=E+qr-1; equality forces H=1 and E>r.

### QR absent, mixed top

Let I,J be the active Q and R p-level sets. Cover of target (0,QR) requires a common level (equal p-conductors can sum to zero, unequal cannot). Let D be the largest common p-power. For every p-conductor >D, covering the QR target at that conductor requires one of the two Q/R blocks at that level. If D=E, the two top blocks and a pure-x mode (from nonzero mean of the x=0 normalized additive slice) pay phi(E)(q+r-2)+1. If D<E, let A be the prime sector active at E and B the other; H is the largest B p-conductor, D<=H<E. Restriction to x in H C_E is additive across C_(E/H) x C_A and C_B. It forces both pure and A levels above H (total A(E-H)) and at least one distinct pure mode <=H by the nonzero restricted mean. The intermediate levels (D,H] cost >=(q-1)(H-D). If H>D, when A=q the B block at H adds (r-q)phi(H)>H-D; when A=r the upper cost has surplus (r-q)(E-H)>H-D. These strict inequalities use 2phi(H)>=H, E>=3H and D>=1. Therefore the high/intermediate budget is >=q(E-D), strictly if H>D or A=r with H<E. At D the two Q/R blocks cost phi(D)(q+r-2). Including the separate pure mode,
  
rank >= q(E-D)+phi(D)(q+r-2)+1 >= Eq+r-1,

with the last gap q(2phi(D)-D-1)+(phi(D)-1)(r-q-2). It is nonnegative, vanishing only at D=1 or p=D=3,r=q+2. The D=E case is strict (E>=9). Equality therefore requires E<r, A=q, H=D and all charges exact. D=1 gives precisely the pure axes of Eq|r (the singleton pure mode has to be level 0). D=3 gives exactly the mask (0,0),(1,Q),(1,R),(i,0),(i,Q) for 2<=i<=a. No additional uncounted block fits.

### QR present, mixed top

Put phi=phi(E). If q>=5, a mixed top plus QR, or a single top QR, costs >=(q-1)(phi+r-1). With phi>=2E/3, subtraction of T in either E<=r or E>=r gives >=(2q-8)E/3-q+2>=5q-22>0. If q=3 then p>=5,E>=25,phi>=4E/5. Top R plus QR, or top QR alone, costs >=(phi+2)(r-1)>3E+r-1. Thus only Q at top. A further R block or any QR at a positive p-level costs with the top and QR at least 2phi+3(r-1)>E+3r-1. The only possible QR block is at p-level 0 and R absent. Consequently f(x,y,z)=a_y(x)+b_y(z), with b_y mean zero, sum_y b_y=0, y in C_3. The y=0 slice is normalized additive and b_0(0)>0.

For each i>=1, let L_i be the difference of the means over p^i C_E and p^(i-1) C_E. On the y=0 slice L_i(a_0)>0: it equals c_i/E for delta, c_i/(2E) for negative skew. If the Q block at i is absent, L_i(a_1)=L_i(a_2)=L_i(a_0); in particular both x functions vary. The opposing-product identity and mixed differences imply a_2(-x)=lambda*a_1(x)+alpha, b_2(-z)=-lambda*b_1(z)+beta. To justify this, neither b function is constant: a nonzero value of the opposite nonconstant a forces the other b to be constant if one is constant; the mean-zero and sum-zero b identities would then force b_0=0. In the mixed-difference equation select a nonzero x difference and a nonzero z difference. Each counterpart is nonzero and the same ratio follows for all x,z differences. Reversal preserves L_i, so lambda=1, and beta=0 by the zero means. Evaluating at z=0 yields b_0(0)=0, impossible. Every Q block at i>=1 is forced; QR at zero and the nonzero mean of the y=0 slice pay at least another 2(r-1)+1. Thus rank>=2E+2r-3=T+|E-r|-2. Since E,r distinct odd, equality requires |E-r|=2, all charges exact and exactly (0,0) as mean mode (the Q-at-zero block costs 2). The only possible mask is (0,0),(0,QR),(i,Q) for 1<=i<=a.

This independently accounts for the two exceptional masks, all boundary cases and both best CRT splits. It remains to exclude the masks using actual products, rather than treating a cover as a function.

## 2. Stronger all-odd balanced three-slice lemma

Let U,V be finite groups of odd coprime orders N,r>=3 (only the inversion bijections are needed). Let f_0=A_0(u)+b_0(z) be normalized additive fooling. Let the nondistinguished slices be f_1=A_1+b_1 and f_2=A_2+b_2, with N-element x-index sets bijectively paired under inversion. Suppose all b_i have mean zero, b_0+b_1+b_2=0 pointwise, all A_i have the same mean m, and f_1(u,z) f_2(u',z^-1)=0 for every paired u,u' and z. Then **no such configuration exists**. Unlike A4's sufficient lemma, r need not be prime, and there is no N>r or nonconstancy hypothesis.

Set B=b_1, D=b_2 reversed in z, A=A_1, C=A_2 after the pairing. Thus (A+B)(C+D)=0, mean A=mean C=m, mean B=mean D=0. In the two possible distinguished orientations:
  
* skew V: b_0=mu-H, mu=(r-1)/(2r), m=1/N-mu;
* delta V: b_0=delta-1/r, m=1/r-(N-1)/(2N).

Here m!=0 by coprimality and b_0 varies. Neither B nor D is constant: constant means zero, a nonzero A (or C) value forces the other b constant, contradicting b_0. Mixed differences give either A,C both constant or both nonconstant.

### Both constant: inverse-closed support gives two congruences

Then A=C=m. Put h_i=m+b_i and L=h_1+h_2=2m-b_0. L(z) never vanishes: clearing denominators in the skew case would force N|4r, and in the delta case N|r, both impossible. For each z exactly one h_i(z) is nonzero; if both were nonzero the two opposite-product identities force both zero at z^-1, contradicting L(z^-1)!=0. Hence h_1=L on a set S, zero outside it. Moreover S is inversion-closed: h_1(z)!=0 forces h_2(z^-1)=0 and therefore h_1(z^-1)!=0.

Let k=|S|, e=1 if 0 in S and 0 otherwise. Its mean m gives sum_S L=rm. In the skew orientation, sum_S H=(k-e)/2, because every nonidentity inverse pair in S contributes 1. Clearing denominators yields

    k(4r-2rN+3N)-erN=2r^2-rN(r-1).

Reduce modulo N and modulo r, cancel coprime factors (including 2 modulo N), obtaining N|(r-2k), r|3k. For delta V, sum_S delta=e and clearing denominators gives

    2k(3N-rN+r)-2erN=2rN-r^2 N+r^2.

The same two conclusions follow, canceling 2 modulo odd r. Now j=r-2k is odd, nonzero, |j|<=r, N|j and r|3j. Coprimality implies Nr|3j, forcing N<=3. If N=3, then r coprime to 3, so r|j and N|j imply |j|>=Nr, again impossible. This excludes every constant case.

### Both nonconstant: two-root reduction and final r=3 obstruction

Mixed differences give C=lambda A+alpha, D=-lambda B (means remove the additive constant), lambda!=0 and alpha=(1-lambda)m. For each fixed x, (A+B)(lambda A+alpha-lambda B)=0 is a nonzero quadratic in B. Thus B takes exactly two distinct values beta,gamma, and root comparison gives alpha=lambda(beta+gamma). A takes values -beta,-gamma, C takes lambda gamma,lambda beta respectively. Sum-zero b now gives

    b_0(z)=-B(z)+lambda B(z^-1).    (1)

If b_0=mu-H, at the origin u=B(0) gives (lambda-1)u=mu. Take an opposite nonzero pair with H(z)=0,H(z^-1)=1. Its B values must differ. With v the other B value, b_0(z)-mu is either lambda(v-u) or u-v, neither zero. Contradiction.

If b_0=delta-1/r is even, (1) gives (lambda+1)(B(z)-B(z^-1))=0. For non-even B, lambda=-1 and a nonidentity inverse pair with unequal B values gives beta+gamma=1/r. Thus alpha=-1/r=2m, i.e. 3/r+1/N=1, impossible for r=3 (strictly greater) or r>=5 (<=3/5+1/3<1).

For even B, lambda!=1 and the two values are beta=(r-1)/(r(lambda-1)) at zero and gamma=-1/(r(lambda-1)) elsewhere. Let k be the multiplicity of A=-beta among N entries. The equal means give

    mr(lambda-1)=1-rk/N=lambda((r-1)-rk/N).

The factor (r-1)N-rk is nonzero, as its residue mod r is -N. Eliminate lambda and substitute m=1/r-(N-1)/(2N):

    (2N-rN+r)(2-r)N=2(N-rk)((r-1)N-rk).    (2)

Modulo r, this requires r|6N^2, hence r|6 by coprimality. Only r=3 remains among odd r>=3. For r=3, expanding (2) gives 3(N-2k)^2=N(N-2). Because N is odd and coprime to 3, gcd(N,N-2)=1, and unique prime factorization forces N=a^2, N-2=3b^2 for odd positive integers a,b. But a^2-3b^2 is 1-3=6 modulo 8, not 2. Contradiction. This completes the all-odd lemma over the reals (indeed complex entries also work since the count equations and their resulting m are rational).

Coprimality is genuinely necessary: N=r=3, f_0=delta_U-H_V has m=0, so A_1=A_2=0, b_1=-b_0, b_2=0 satisfies all opposite-product and mean conditions.

## 3. Application to the exact equality masks

For the D=3 mask, x residues mod 3 are the slices. The r-dependent part at p-level 1 is constant within each residue and has sum zero across residues. Taking z means splits off that b part. The pure x support consists of level 0 and levels >=2; the latter average to zero on every coset of 3C_E. Nontrivial y characters average to zero as well. Hence the A means agree. The x=0 residue slice is normalized additive on C_(E/3) x C_q vs C_r; sizes N=(E/3)q and r are odd coprime nontrivial. The two other cosets pair bijectively by inversion. The lemma excludes the mask, without needing N>r.

For q=3 mask, y are the slices. The only x,z-trivial block is (0,0), forcing equal A means; the QR block at x-level 0 gives b mean zero and sum zero over y. The y=0 slice is normalized additive with sizes E,r, and opposite slices satisfy the hypotheses. The lemma excludes the mask without needing to prove A_1,A_2 nonconstant. All remaining equality supports are pure CRT axes, where the orientation classification in section 1 is exact. This establishes ACCEPT of A4 and A36 without numerical enumeration.

## 4. Reproducibility and novelty scope

The new exact checker `../sims/check_balanced_odd_slices139.py`, blob `e2eacb804249f5ddc45d7333f03e1f56a94a6962`, locally passed 4,550 coprime odd pairs, 713,164 constant-slice equations, 356,582 delta equations, and 333,332 Pell checks plus a noncoprime control. These are finite diagnostics, not the proof. The six declarations in `../sims/BalancedOddSlices139.lean`, blob `6bd5a653ee238967b292ef63c0eb047d05a6dbb8`, passed strict local Lean 4.36.0-rc2 with trust=0, warning-as-error, and independent leanchecker; reports contain only propext, Classical.choice, Quot.sound. They cover denominator-cleared constant congruences, r=3 reduction, odd-square obstruction and the lambda=-1 scalar case. The finite-group/Fourier arguments and unique factorization are analytic, not end-to-end Lean.

The exact A4 Python and Lean blobs (`2cbd5c31601867612c4f215dca039938f1ea629b`, `cafd72cbf48bc0b864c688edcd5d6ef0fc920641`) and both new tests are committed to push-only CI head `3740d5d4f727a20413b525923bfd98a4b0c5128a`, [run 49495116567](https://github.com/FlareZ123/sniper/actions/runs/49495116567), queued at this checkpoint. The mathematical ACCEPT does not presume CI completion.

Scoped priority search 2026-12-15: FHLT arXiv:1208.2920v3/DOI 10.1016/j.ejc.2015.02.016 and Hamed–Lee arXiv:1310.7321 address exponent and general/block Toeplitz constructions; Deaett–Meyer DOI 10.1016/j.laa.2015.10.033 concerns symmetric/Hermitian circulant graph zero patterns, not this opposite-product invariant. Pourmoradnasseri–Theis on typical fooling-set rank addresses random patterns, not exact conductor rigidity. No matching repeated-prime equality or all-odd balanced-slice theorem appeared in targeted title/abstract searches. This is a scoped negative finding, not exhaustive external priority certification. The original verified FHLT Q6.2 count remains unchanged.
