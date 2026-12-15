# Rank-nine (12,44) obstruction and a new periodic-excess terminal

**Theorem (author-level, exact computation plus analytic proof):** There are no sets A,B of sizes 12,44 covering the order-512 elementary binary group by sums. This auxiliary theorem is independent of the rank-nine minimum proof; it removes the possible proper-span case for the 44-element factor in the rank-ten quotient (24,44). The other factor in (24,44) has full span conditional on the established rank-nine minimum 48. Thus all rank-ten (24,44) searches may enforce full affine span on both factors. The rank-ten pair itself is not yet excluded. No new original problem or solution count.

## Full span and small-profile exhaustion

For any cover with r=1+E and e=sum E, the collision graph and exact profile bounds are as in [rank-ten (22,48)](rank-ten-22-48-agent53.md). For e=8, peak r<=3 gives E<=2, so q=sum E^2<=16. If one factor has size 2 modulo 4, its Walsh coefficients on the annihilator of its XOR sum are nonzero and of absolute value >=2. If the other factor has size b, and h=1 or 2 is the size of the span of that XOR, with M=N/h, quotient Parseval yields
    4(M b-b^2)+e^2 <= M sum F^2 <= N q,
where F is the projected excess. This excludes (6,44) and (12,22) in order 256, by strict inequalities for both h=1,2 (set b=44,12 respectively). Indeed the lower bounds even at h=2 are 14,848 and 5,632, exceeding 4096. If the rank-nine 12-element factor were in a proper affine hyperplane, each 22-element half of the 44-factor would cover that hyperplane; if the 44-factor were in a proper hyperplane, each 6-element half of the 12-factor would cover it. Both impossible.

In order512 with (a,b)=(12,44), e=16, enumerate all partitions p of e with largest part <=4 (collision peak), q+e divisible by4, and all high-degree prefix collision-cap tests from the previous quotient proof. Exactly14 profiles survive; pair each with all five possible XOR images, including both XORs zero, giving70 cases. Enforce full span and use precisely the character column formulas, W, Krawtchouk and weighted moments and exact certificate criteria from the preceding proof (no 22-specific Parseval filter here). All but case66 close by integer certificates: 63 cases at degree3/weighted2; indices49,54,65,67,68 at degree5/weighted4; index69 at degree8/weighted6. Case66 is p=(1 repeated16 times), image {0,1}, so E=1_T, |T|=16, s_A nonzero and s_B=0. It is handled analytically below.

## Exact analytic terminal for case66

Put s=s_A and H=span(s). On the annihilator of s both transforms U,V are divisible by4, since both set sizes are divisible by4 and s_B=0. Project E onto G/H; the nonprincipal Fourier coefficients of F are UV, hence belong to {0,16,-16}, and its principal value is16. A nonnegative F of total mass16 with this spectrum is constant on an affine subspace and zero off it. To see this, translate its support to include0. For every character with modulus16 the sign is constant on the support, hence trivial on its linear span. Conversely every character trivial on the span has coefficient16. All other coefficients vanish; Fourier inversion gives a constant positive value on the span. Since every projected fiber has at most2 points of T, that value is1 or2; consequently the affine dimension of T is at most5.

Translate T into a linear subspace L of dimension4 if affdim(T)<=4, otherwise take its affine span of dimension5 after translation (translate B accordingly). The mod2 group-ring identities 1_A*1_T=1_B*1_T=0 hold, since the square of each even-cardinality indicator is zero. Each L-fiber indicator therefore annihilates the nonzero 1_T in the group ring of L. A fiber of odd size is a unit (its square is1), impossible; a two-point fiber has its difference in the period subspace P={p:T+p=T}.

On Q=G/L put x_i=|A_i|/2, y_i=|B_i|/2, nonnegative integers of masses6,22. As all excess is in one L-coset, we have
    x*y=(|L|/4)1_Q +4 delta_0.
Every nonprincipal Fourier coefficient satisfies X Y=4, and X,Y are even integers. Thus X=Y=2 or X=Y=-2. Fourier inversion gives x-y=-16/|Q| pointwise. If dim L=4, |Q|=32, impossible for integers.

If dim L=5, |Q|=16, y=x+1, and Parseval gives sum x_i^2=(6^2+15*2^2)/16=6=sum x_i. Thus x is the indicator of six quotient elements, and A consists of six two-point fibers in six distinct L-cosets. Their differences are all in P, so P is nontrivial. P is a subspace inside L. If dim P>=3, the 16-point set T is a union of at most two P-cosets, hence its affine span is at most4 (one coset if dim P=4; two if dim P=3). This contradicts the present dimension5 case. Hence p=dim P is1 or2.

Project onto G/P of order N'=512/2^p. Every two-point A-fiber stays inside a single P-coset, and the six resulting cosets are distinct because their L-cosets are distinct. Thus the projected A count is twice a six-point indicator 1_D. Let Z be the projected B count, mass44. Since T is P-invariant, projection of the convolution yields
    1_D*Z = 2^(p-1) 1_{G/P} + F',
    F'=2^(p-1) 1_{T/P}.
Here mass F'=8, q'=sum F'^2=2^(p+2). Apply the same annihilator-of-XOR Parseval inequality to the six-point indicator D (size2 modulo4), allowing integer weights Z. Its proof uses only sum Z^2>=sum Z=44, not that Z is an indicator. With h=1 or2, M=512/(2^p h), it requires
    4(M*44-44^2)+64 <= M h q'.
For (p,h)=(1,1),(1,2),(2,1),(2,2), the left side is respectively37376,14848,14848,3584, whereas the right side is always2048. Contradiction. This closes the last case.

## Exact replay and scope

The separate standard-library verifier passed all69 certificate cases, 17,299 columns, minimum positive integer gap310040, with explicit recognition of the analytic case66. Canonical local JSONL SHA256 0a670a79f54bbfba49af573d286ca8a062b58c1951db90f508777587775e4bd3, 99,635 bytes. Local exact row-weight checks are independent of floating solver correctness. A regeneration run can use:
    python QuotientEvenGenerate53.py 12 44 512 certs.jsonl 0 70 3 2 1 1 1
    python QuotientEvenVerify53.py 12 44 512 certs.jsonl
The last flag selects the exact degree schedule and the analytic exception. Local generation used separate chunks; the cleaned runner selects the same degrees. Six scalar Lean lemmas pass --trust=0 -DwarningAsError=true, five axiom-free and one standard-axiom omega lemma; the group-ring/Fourier arguments remain mathematical, not fully Lean-formalized. [Successful CI run 49426948093](https://github.com/FlareZ123/sniper/actions/runs/49426948093) regenerated and exactly checked all cases; the [gzip/base64 bundle](rank-nine-12-44-certs-agent53.jsonl.gz.b64) is Git blob 9a7e48a25cb270228c16b1a70a03bb75f1bdce6d. The local SHA above refers to the local run. The theorem is new to this dossier, independent agent review and literature priority assessment remain outstanding.
