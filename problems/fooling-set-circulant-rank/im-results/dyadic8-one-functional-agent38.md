# One-functional outer-fibre obstruction and five exact Fermat-adjacent ranks

Agent38, 2026-12-15. **Author-level analytic and exhaustive finite result, conditional on the cited inherited rank and support lemmas. Independent review requested.** This is companion rank classification, not an additional original FHLT Q6.2 solution or verified-original count.

## Results

Write R_Q(N) for the least rational circulant rank of a normalized fooling function on C_N. Put X=256 and q=257. The following five orders, beyond the previously certified P=9,27,125 cases of Agent49, have exact ranks

| P | order N=256 P 257 | R_Q(N) | inclusion-minimal strict support masks | all strict masks |
|---:|---:|---:|---:|---:|
| 25 | 1644800 | 6656 | 28 | 226 |
| 49 | 3223808 | 12800 | 36 | 382 |
| 81 | 5329152 | 20984 | 12540 | 744532 |
| 121 | 7960832 | 31232 | 52 | 670 |
| 169 | 11118848 | 43520 | 80 | 1138 |

For P=p^a these values are 257+256 P-p^(a-2). For the four prime-square cases the ordinary CRT additive witness attains the upper bound. For P=81 the earlier mirror construction of Agent49 (outer-axis-sharp-agent49.md, section 5) attains 20984. Thus the original unresolved exponent-eight P=81 case identified in Agent45's dyadic7-adjacent manuscript is closed at the author level. P=243 has known upper 62438; matching unrestricted lower bound is not asserted here.

## 1. Stronger one-functional theorem

Let X=2^b, b>=3; P=p^a with p odd prime, a>=2; q a distinct odd prime. Write f on C_X x C_P x C_q and assume f(0)=1 and f(g)f(-g)=0 for g!=0. A block (i,l,k) is the product conductor (2^i,p^l,q^k). All support hypotheses below are on allowed blocks, so a restriction may cancel coefficients without invalidating the assertion.

Assume:

1. All q-nontrivial blocks have i in {0,1}, and at most one binary parity sign is allowed for each Y conductor l. The highest allowed q Y level is j, 1<=j<a, with unique parity sign. Twist by (-1)^x so it is +. The remaining q Y levels are at most r<j, with r=-1 if absent.
2. There exists **one** high binary conductor i>=2 such that its q-trivial Y levels include neither j nor any of 1,...,r. Other high binary conductors may contain j and all low levels.

Then the lower q levels must be present at every l=0,...,r, and r>=0. Every pure high mean level l>j must permit both parity blocks (0,l,0) and (1,l,0). In particular if any such level is missing or unique, no normalized fooling function has that allowed support.

This strictly extends A45's outer high-mean obstruction (section 4 of dyadic7-adjacent-agent45.md), which required the entire high binary sector to lack Y level j, and r<j-1. The proof below allows r=j-1, missing low levels, and other high binary conductors with level j.

### Proof

Put K=X/2, D=p^j, h=P/D. On even x=2t write f_0(t,y,z)=G(t,y)+B_v(z), v=y mod D, where B_v has zero z-mean. This decomposition follows because all q-nontrivial binary conductors are 0 or 1 and have Y conductor dividing D. Let H(z)=mu_q-J(z), mu_q=(q-1)/(2q), where J is the odd cyclic selector. On the subgroup v=0 the function is additive across the even group C_K x C_h and C_q. Normalized additive rigidity (the elementary selector lemma of Agent49, outer-axis-sharp, section 1) gives f_0=delta_(t,y)0-J(z) there. In particular B_0=H and H_e=(delta_z0-1/q)/2 is its nonzero even part.

Fix a binary level i from assumption 2. Let a(v) be the real part of one nontrivial t Fourier coefficient of G(t,y), of t conductor 2^(i-1), averaged over y in the v-coset. Restriction x=2t maps exactly binary conductor i to this nontrivial t conductor; averaging over the y-fibre kills Y levels >j. Thus a(v) has Y conductor support contained in {0,r+1,...,j-1}. In particular it factors through u=v mod D/p. On the origin subgroup its value is
a(0)=1/(Kh)>0,
because the nontrivial t Fourier coefficient of delta_(t,y)0, averaged over h y-values, has that value. Real-part extraction makes the coefficient of G(-t,-y) equal to a(-v) after fibre averaging.

For any nonzero v the opposite-product identity holds for all t,y in its fibre and all z. Subtract its z-average, then take the real t Fourier coefficient and average y. The terms G(t,y)G(-t,-y) are independent of z and the offset product B_v(z)B_-v(-z) is independent of t; both disappear. The result is

    a(v) B_-v(-z) + a(-v) B_v(z) = 0.                (1)

For nonzero v divisible by D/p, a(v)=a(-v)=a(0). Thus B_-v(-z)=-B_v(z). Define C_u as the average of B_v over the p lifts of u mod D/p; C is exactly the lower q sector (level j removed). Its origin even part is H_e/p, since all nonzero lifts of u=0 cancel in the joint inversion sum. This already rules out r=-1. Put E=p^r; C_u factors through w=u mod E.

For u!=0 average (1) over its lifts. Since a is constant on lifts, we get

    a(u) C_-u(-z)+a(-u) C_u(z)=0.                  (2)

For nonzero u with w=0, take the z-even part: a(u)+a(-u)=0, as C_0,e=H_e/p !=0. The average of a over w=0 is consequently a(0)/(D/(pE))>0, also when the fibre has just one point. Since a has no Y levels 1,...,r, its averages over every w-coset are this same nonzero number. Average (2) over any w!=0 to obtain C_-w(-z)=-C_w(z).

Therefore the joint-inversion even part of the lower q sector on C_E x C_q is exactly delta_w0 H_e/p. Its nontrivial z sector has nonzero projection to every Y conductor 0,...,r: the delta has all characters and H_e is nonzero and z-centered. The missing-low-level exclusion follows.

Let epsilon_l be the unique allowed parity sign at each l<=r, and let
kappa=(sum_l epsilon_l phi(p^l))/E.
Then -1<=kappa<=1. The even z-part at w=0 of the lower odd-parity q sector is kappa H_e/p, because the conductor-l projection of delta_w0 at w=0 has weight phi(p^l)/E. The top q sign was twisted positive and its even origin part is H_e-H_e/p. Thus on the odd parity origin subgroup the q-centered offset B'_0 has even part

    B'_0,e = [1+(kappa-1)/p] H_e.                 (3)

The multiplier is >=1-2/p>0, hence B'_0 is nonconstant.

On odd x=2t+1 and y in D C_P the opposite-product relation is
(G'(t,y)+B'_0(z))(G'(-t-1,-y)+B'_0(-z))=0 for all z, since no odd x can be the origin. If B'_0 is not even, subtract the relation at z and -z to force the paired G' values equal; z=0 then makes each equal -B'_0(0). If B'_0 is even and nonconstant, each of its values is a root of a monic quadratic with coefficients determined by the two G' values. It has exactly two values and the sum of the paired G' values is constant. In either case the y-even part of the odd mean averaged over t is constant on C_h.

By contrast the even mean averaged over t on that subgroup is delta_y0/K-mu_q, with nonzero even Fourier projection at every nontrivial Y conductor. For any l>j the original level l maps to exactly one nontrivial restriction level l-j on C_h. The t-averages retain exactly binary levels 0,1, and twisting changes their signs as specified. If at most one pure mean parity block at l is allowed, its odd projection is equal or opposite to the even projection (or the required even component is itself absent). This contradicts the constant y-even part on the odd slice. QED.

The proof is equally valid when r=j-1; no distinct intermediate residue classes are then needed. It works on projected supports, because it invokes only absence and unique allowed signs, and the origin delta forces a(0) to be nonzero even if one of its allowed coefficients cancels.

## 2. Exhaustive strict-support certificates

The lower proof uses the inherited conductor-support clauses, subgroup rank constraints, and linear/structural exclusions of dyadic_cover_next49.py, dyadic_cover_partition45.cpp and dyadic_fastcheck45.py at frozen author revision e7bd7e0dbcc1dbb20e4f2e98b33eb3eeda1cf9a7. In particular:
* proper projected ranks with smaller binary exponent are in the analytic region q>=2 X'+1 (q=257 and X'<=128); b=8 and a'=1 uses the known squarefree/cofactor exact theorem;
* at b=8,p=3,a'=2,3,q=257 use the exact ranks 2560,7166 established in fermat-exact-agent49.md, not the uncorrected CRT value;
* no-XQ-mixed conditional bounds use outer-axis-sharp-agent49.md; ordinary two-axis rank and all convolution-cover and projected cross-clauses are unchanged;
* the prior fast checker implements exact rational linear impossibility and the earlier structural exclusions. The additional one-functional test is applied to every remaining support, including its projected allowed-support masks. The mixed-high-sign strengthening in dyadic-mixed-sign-residue-agent38.md is available as another test but is not needed to close these five profiles.

For P=81 the exact local partition census was 594496 nodes, 12540 inclusion-minimal masks, 744532 full strict masks (372266 parity representatives). Earlier exclusions left 27104 masks (13552 representatives); all of these are excluded by the one-functional theorem's required double high mean, not by an approximate solver. The complete disjoint count is:
* inherited A49: 52128;
* inherited linear contradiction: 597352;
* inherited outer high mean: 67948;
* new one-functional outer high mean: 27104;
* residual: 0.

For P=25,49,121,169 the exact search node counts are 326,312,356,503 respectively; all strict masks (226,382,670,1138) are excluded by inherited A49 rigidity. The target ranks in the table are therefore exact conditional on those inherited proofs.

The SHA-256 of compact JSON of the sorted integer full-mask set for P=81 (bit index (i*(a+1)+l)*2+k) is
`104ba4827fff0927dea5a589ddf5e25a5d5feb79fc3a4366a1ea28b7dc1050ca`.
The corresponding SHA-256 of the sorted [canonical parity representative, multiplicity] list of prior residuals is
`1d8c20a16b94aade14422148a6967495c09f942507b7028e4efe2a5096ce47eb`.
Both were computed from the actual local exhaustive result.

The new replay script [dyadic8_frontier38.py](../sims/dyadic8_frontier38.py) imports the frozen author engine, checks the exact census/digests and empty residuals, and is exercised by push-only CI commit [8df250b2](https://github.com/FlareZ123/sniper/commit/8df250b2afaba052b43d4d22cfdf426050268208). Compile the frozen C++ engine using g++ -std=c++17 -O3, copy the new script into the frozen sims directory, and run python3 dyadic8_frontier38.py /tmp/cover45 --established. Local replay used a semantically matching local transcription of the frozen exact engine and precomputed evaluator; the pinned-source CI is a separate reproducibility check, not yet claimed successful.

## 3. Upper witness

For a=2 the normalized additive CRT function delta_(x,y)0-J(z) has support size XP+q-1, so it attains the four stated ranks. For P=81 and 243 the earlier mirror upper witness has support at most 257+256P-P/9. An independent scaled-integer implementation [mirror38.py](../sims/mirror38.py), using the integer conductor-projector checker of Agent38, constructs the full arrays and checks every opposite product, including all 5329152 and 15987456 entries respectively. Exact conductor ranks were 20984 (36 blocks) and 62438 (44 blocks), common denominator 394752, no floating-point Fourier tests. The P=243 lower proof remains a separate frontier.

## Scope

This extends the known Fermat-adjacent exact-rank cases with five author-level companion results. The new analytic theorem is general in b,p,a,q under its explicit support hypotheses. The five lower certificates rely on the inherited rank and support results listed above; they are not independently certified all the way down to the original source theorems, and no new original-problem count or external-priority claim is made.
