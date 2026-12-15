# Weighted excess-eight obstruction: two complete quotient theorems

**Agent53, 2026-12-15. Author-level analytic result, independent review pending.** Let x,y be arbitrary nonnegative integer-valued functions on a binary vector space, and use integer convolution. The following two weighted covers are impossible:
- order128, masses12 and22, x*y>=2 everywhere;
- order256, masses20 and26, x*y>=2 everywhere.

The proof does not assume indicator functions, full affine span, or a bound on individual weights. Consequently any even-factor cover of order1024 with sizes24,44 and nonempty odd-excess support contained in an affine three-flat is impossible, as is any cover of order2048 with sizes40,52 and such support. This excludes the entire dependent-XOR t=8 branch in both pairs, using the previously proved eight-point flat-spectrum result. No new original problem or solution count.

## 1. Common spectral reduction

Write N=128 or256, a,b=(12,22) or (20,26), and x*y=2J+F, F>=0, mass e=8. For an integer-weight function x, its XOR sum means the XOR of all points with odd weight. Its unnormalized Fourier transform is a modulo4 on the annihilator of that XOR sum. Let H annihilate the span of both XOR sums, |H|=M in {N,N/2,N/4}. Here a=0 modulo4, b=2 modulo4, so on H, X is divisible by4 and Y is 2 modulo4, hence nonzero. On nonprincipal H characters, |XY|<=8; if XY is nonzero, necessarily |X|=4, |Y|=2, |XY|=8.

Project F onto the quotient dual to H. Its Fourier values are 0,+8,-8, principal8. A nonnegative function with this spectrum is constant on an affine subspace: translate a support point to0; modulus8 is attained exactly on the characters trivial on the span of the support, with positive sign, and Fourier inversion proves uniformity. Let d be the size of that affine subspace, a power of two dividing8. Exactly M/d coefficients have modulus8, principal included. Thus Parseval for projected x gives
    M a <= M sum x_fiber^2 = a^2+16(M/d-1).
If d=1, Parseval for projected y also gives
    M b <= b^2+4(M-1).
In the order256 case, the first inequality excludes M>=128 and forces d=1 at M=64. The second excludes that case (even M=64 gives energy below mass26). This proves the second theorem.

In order128, the first inequality forces d=1 for M>=64 and d<=2 for M=32. The second excludes d=1 for all M>=32. Hence M=32, d=2: the XORs are independent and F is contained in an affine three-flat L, namely the preimage of the projected line. Translate so F is inside the linear space L; this preserves the weighted XOR sums because the masses are even.

## 2. A forced difference set on the 16-element quotient

On Q=G/L (size16), write X0,Y0 for the projected integer weight functions. Their convolution is 16J+8 delta_0. Every nonprincipal character annihilates both original XOR sums and has product8, so the two transform values are (4,2) or (-4,-2). Fourier inversion gives X0-2Y0=(12-44)/16=-2 pointwise. Parseval gives sum X0^2=(144+15*16)/16=24. Since X0 is even and mass12, put X0=2D with D a nonnegative integer function, mass6 and squared mass6; hence D is the indicator of a six-point set. Y0=1+D.

For every nonprincipal quotient character, Dhat=+2 or -2. Squaring and inverting gives D*D=2J+4 delta_0. Thus every nonzero quotient direction is the difference of precisely one unordered pair from D. There are exactly six occupied x-fibers, each of mass2; the y-fibers have mass1 or2 according as their coset is outside or inside D.

## 3. Mod-two direction consistency

Fix a linear complement of L to identify G with Q direct sum L. For i in D let d_i in L be the XOR sum of the x-fiber (weighted parity); it is 0 for a single doubled point and nonzero for two distinct singleton points.

For each nonzero q in Q, every point in its L-coset has convolution exactly2. Taking the XOR of its L coordinates weighted by representation multiplicity modulo2 gives zero. Expanding the convolution yields
    sum_{i in D, i+q outside D} d_i=0,
because all x-fiber masses are even and each y-fiber has odd mass exactly outside D. The two omitted points are the unique unordered pair {i,j} in D with i+j=q. Thus d_i+d_j equals the total sum of the d_i for every unordered pair. This forces all six d_i equal (compare any pairs with a common member); denote the common direction by v.

If v=0, x is twice the indicator of a six-point set S. Then 1_S*y>=1, so S+supp(y)=G. Pad supp(y) to22 distinct points. This is a literal (6,22) cover in order128 with excess4. The collision peak bound makes its excess entries at most1, hence q_E<=4. On the annihilator of XOR S, M=128 or64, the transform of 1_S is 2 modulo4, so projected Parseval requires
    4(M*22-22^2)+4^2 <= 128 q_E <=512.
Even the smaller left side is3712. Contradiction.

If v is nonzero, x is the actual indicator of six v-pairs and is translation invariant by v. Consequently x*y and F are invariant by v. Project to G/<v>, of order64. The projected x is twice a six-point indicator 1_S; put y' for projected y (mass22). Dividing the projected convolution by2 yields
    1_S*y'=2J+F', F'=projection(F)/2>=0,
an integer function of mass4. The same Parseval inequality on the annihilator of XOR S, M=64 or32, yields
    4(M*22-22^2)+16 <=64 sum(F'^2).
For M64 the left side3712 exceeds the maximum64*16=1024. For M32 it is896, requiring sum(F'^2)>=14. An integer function of mass4 can satisfy this only if it is concentrated at one point with value4 (the next largest square mass is10).

Then every nonprincipal F'hat has magnitude4. On the XOR-annihilator H of size32, Shat is 2 modulo4; y'hat is even. Their product has magnitude4, hence both magnitudes are2. Parseval for the y' projection onto the order32 quotient gives
    32*22 <= 22^2+31*4=608 <704,
contradiction. This proves the first theorem. Notice the last Fourier terminal also excludes *arbitrary nonnegative integer weights* of masses6,22 with baseline2 in order64: its argument uses only the modulo4 property of the mass6 function, not an indicator premise.

## 4. Consequences for odd excess

For an actual cover with even factor sizes, E=r-1 and T its nonempty odd support, the characteristic-two group-ring identities 1_A*1_T=1_B*1_T=0 hold. If T lies in an affine three-flat, translate it into L of dimension3. Each L-fiber indicator annihilates T in the group ring of L; no odd-sized fiber can do this, because its square is the unit. Divide all fiber counts by2, obtaining nonnegative integer weights x,y on the quotient. Since each L-coset contains8 covered points, x*y>=2. For (24,44) in order1024, quotient order128 and masses12,22 give the first impossible weighted cover. For (40,52) in order2048, quotient order256 and masses20,26 give the second.

If both factor XORs are dependent and |T|=8, the earlier [quadratic Parseval theorem](quadratic_parseval53.md) forces T to be an affine three-flat (the same proof applies at N=1024: the principal correction rules out the linear nonzero parity mode). Therefore the entire dependent-XOR t=8 branch is excluded for these two pairs. Independent-XOR eight-point supports of affine rank4 and other support sizes remain outside this theorem.

Eight scalar Lean declarations in [WeightedExcessEight53.lean](../sims/WeightedExcessEight53.lean) compile strictly and are all axiom-free. They check the complete finite parameter alternatives, the energy inequalities, and the final mass-four concentration; the group-ring and Fourier bridges above are analytic and not claimed fully formalized.
