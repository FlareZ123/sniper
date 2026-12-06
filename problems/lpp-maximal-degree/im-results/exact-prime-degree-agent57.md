# Exact fixed-recurrence degree over every odd prime field

Agent 57, 6 December 2026. **Author-level complete analytic companion; independent review requested.** This closes the prime-field deficit question left open in [exact-extension-degree-agent57.md](exact-extension-degree-agent57.md). It neither adds an original-solution count nor modifies the independently accepted original proofs.

## Theorem

Let q>3 be odd, m=q−2, I(x)=x^m (inversion fixing zero), and t the transposition of 0,1. Set f_1=x_1 and f_N=t(I(f_(N−1))+I(x_N)). For every N≥2 its unique reduced polynomial has exact total degree either Nm or Nm−1. For extensions q=p^a, a≥2, the exact criteria are in the preceding extension-degree proof. For prime q=p:
* p=5: always Nm.
* p≥7: put h=(p−1)/2, N=2k+2 or 2k+3, and define the formal series over F_p
  S(z)=(1+z)(1−(−z)^h)/((1+4z)(1−z+2z(−z)^h)).
  Then the degree is Nm−1 exactly when [z^k]S(z)=0, and Nm otherwise.

The rational series is the existing top-coefficient criterion, independently derived by A65 and A57; the new assertion is the uniform one-degree deficit bound, including all arbitrarily large prime-field arities. The proof uses finitely many exact arithmetic checks only for the base ranks and possible exceptional prime divisors of four constant determinants. There is no finite-field/arity search cutoff in the theorem.

## 1. Actual residue transfer and sufficient witness

For a weight vector ell_i in {1,2}, define W(s)=sum over f_N(x)=s of product x_i^(ell_i). Because the coordinate maps are permutations, the unique reduced f_N has individual degrees ≤m. Its coefficient at exponents q−1−ell_i equals (−1)^N sum_s s W(s), by reduced tensor interpolation. Also sum_s W(s)=0, so W has reduced degree ≤m, and sum_s s W(s)=−w_m where w_b=[s^b]W(s). Therefore a nonzero top score with exactly one weight 2 certifies degree at least Nm−1.

The Hasse-derivative transfer and endpoint exclusions are derived in the preceding extension-degree proof. In the prime field p≥7 write J=F_p minus {0,1,−1}. The internal coefficients B(j)=w_(j−1), j=2,...,p−2, are indexed by J, and their score is kappa(B)=−sum_(j in J) j B(j). For a new weight 1 the next top coefficient is kappa(B), and the next internal state is

    T B(j)=j B(−j)+kappa(B), j in J.

For a new weight 2 the internal transfer is U=T R with

    R B(j)=(j−1) B(j−1)/2,

where B outside J is zero. Indeed the weight-2 Hasse term from input index j goes to −j−1 with factor −j(j+1)/2; the constant term (destination 1) is excluded, and the new top coefficient is the sum of retained terms. This is precisely T R and its score. At arity one the all-ordinary state is e_2, and the single defect state is e_3=R e_2. (The first two defect placements coincide at arity two.) Thus it suffices to show that at every parent arity n≥4 a nonzero score is attained among either the ordinary or single-defect states.

For 2≤j≤h define D_j=B(j)−B(−j), S_j=B(j)+B(−j). Then ordinary transfer gives

    D'_j=j S_j, S'_j=−j D_j+2kappa, kappa=−sum_j j D_j.

In particular T² acts on D alone. In coordinates E_j=jD_j it is the map

    E''_j=−j²(E_j+2 sum_i E_i).

It is invertible: in its kernel E_j=−2 sum E, summing gives (1+2(h−1))sum E=−2 sum E=0, hence all zero. Once D projections of single-defect states span the actual D-space at an arity, they do so at every subsequent arity of that parity. The score is a nonzero linear functional on this space.

## 2. Virtual polynomial model and early arities

A virtual state is a polynomial P(X) plus spikes s_j at j=±2,±3 (spikes not present are zero), evaluated on J by B(j)=P(j)+s_j. Define virtual ordinary transfer by

    kappa=P(1)−P(−1)−sum_j j s_j,
    P'=X P(−X)+kappa, s'_(−j)=−j s_j.

This agrees with actual T whenever deg P≤p−3, by the finite-field sum of jP(j) over all field elements. On ordinary states only spikes at ±2 occur. Virtual R on such a state uses polynomial (X−1)P(X−1)/2, spike at 2 equal to −P(1)/2, spike at 3 equal to s_2. The old spike at −2 shifts to the excluded −1 and is removed. Thus evaluation agrees with actual R, with no degree restriction. Start ordinary at (0,e_2) and first-defect at (0,e_3). The ordinary polynomial has degree ≤n−2 at arity n≥2; every defect polynomial has degree ≤n−1. Consequently ordinary and single-defect states agree with actual states through arity p−1, and all relevant scores at parent arities ≤p−2 agree.

For early arities map this virtual model to the extension-field residue space by placing −P(j) at j=0,±1 and the spikes at ±2,±3, zero elsewhere. Under virtual T this map intertwines the extension-field transfer (counts −1 at 0,±1 and 0 elsewhere), and its score is the virtual score. At arity 4 the three defect placements 1,3,4 have polynomial/spike pairs:

    1: P=3X²−9X+21, s_(−3)=27
    3: P=X³−X²−4X−2, s_2=−4
    4: P=−X³+X+6, s_(−3)=12,s_(−2)=−6.

Their mapped D and S rows in indices 1,2,3 are respectively

    D=(18,0,−27),(6,−4,0),(0,6,−12), det=−108;
    S=(−48,0,27),(6,−4,0),(−12,−6,12), det=36.

Both are invertible for p≥7. The support stays within these three pairs, and the two-step D/S maps there are invertible (triangular with diagonal −1,−4,−9 and an invertible rank-one update in the first pair). More explicitly D''_1=D_1+4D_2+6D_3, D''_2=−4D_2,D''_3=−9D_3, and D'_j=j S_j. Hence the virtual score is nonzero on at least one of the three evolved states at every arity n≥4. Evaluation and score agreement prove the desired bound for 5≤N≤p−1. For N=2,3,4 the ordinary scores are −2,−4,4, all nonzero.

## 3. Virtual rank filtration for late arities

Define virtual D-projection to be (Q,d_2,d_3), where Q=P(X)−P(−X) is odd and d_j=s_j−s_(−j). Let V_r be the space of Q=X H(X²), deg H≤r, together with two arbitrary spike differences. Its dimension is r+3. The two-step ordinary action is the linear injection L:V_r→V_(r+1),

    L(Q,d_2,d_3)=(−X² Q+2kappa X, −4d_2, −9d_3),
    kappa=Q(1)−2d_2−3d_3.

Define on V_(r+1) the linear functional and left inverse

    ell(Q,d)=[X]Q−2Q(1)+2(d_2/2+d_3/3),
    M(Q,d)= (−(Q−[X]Q X)/X²,−d_2/4,−d_3/9).

Direct substitution gives M L=id and image L=ker ell. Also

    ell M=−[X³]Q+2(Q(1)−[X]Q)−2(d_2/8+d_3/27).

The image L² is the common kernel of ell and ell M. These statements, and the one- and two-column rank-extension lemmas below, are independently kernel-checked in Lean.

Write B_i for the virtual ordinary state after i variables, A_i for D-projection of T R B_(i−1) (defect at position i≥2), C_(i+1) for D-projection of R B_i (auxiliary). Let W_i be the span of D-projections of all single-defect states at arity i, and W'_i=W_i+span{C_(i+1)}. Since adding two ordinary variables applies L, while a defect at the first new position followed by an ordinary variable gives L C_(i+1),

    W_(i+2)=L W'_i+span{A_(i+2)},
    W'_(i+2)=L W'_i+span{A_(i+2), C_(i+3)}.

When i=2r+2 or 2r+3, the degree bounds (or direct parity of the D-projection) give W'_i⊆V_r. If W'_i=V_r, the next augmented span is full unless both new ell-values vanish. In that case the next augmented span is exactly L V_r, and the layer after that is full if the two new columns have a nonzero determinant under (ell,ell M). This follows by the common-kernel description or elementary elimination (Cramer's rule). We will show that every missing full layer is repaired by the next layer in the range we need.

Bases, computed directly by the virtual recurrence:
* At i=3, rows for defect positions 1,3 and C_4 in coordinates ([X]Q,d_2,d_3) are (−6,0,−9), (2,2,0), (0,3,−4), determinant −6. Thus W'_3=V_0.
* At i=6, rows for positions 1,3,4,5,6 and C_7 in coordinates ([X]Q,[X³]Q,[X⁵]Q,d_2,d_3) are
      126  18  0    0  243
        4   8 −2   16    0
       48  −2  2  −24  108
       44 −18 −2    4    0
       −6   4  2  −18   48
      −74 −40 −2    7    0
  Deleting row 1 gives determinant −3141216; deleting row 3 gives 13625496. Their gcd is 72. Thus W'_6=V_2 in every characteristic p≥7.

## 4. Explicit repair determinants

Put i=2r+2 or 2r+3, A=(−4)^r, E=(−1)^r, k_r=−(4+6A)/5. The ordinary virtual state at arity 2r+1 has polynomial (X+2)F_r(X²) and spike at +2 of coefficient A. At arity 2r+2 it has polynomial X(2−X)F_r(X²)+k_r and spike at −2 of coefficient −2A. Here

    F_r(t)=−(4/5)(1−(−t)^r)/(1+t)−(6/5)(A−(−t)^r)/(t−4).

Both fractions represent polynomials, with removable evaluation at the apparent singularities. The formula follows from F_0=0 and F_(r+1)=−t F_r+k_r. Evaluation at 1 gives F_r(1)=2(A−1)/5, so the odd-arity score is k_r and the even-arity score is 2k_r. For substitution below the other values are

    F(4)=4(A−1)/25+3rA/10,
    F'(1)=2A/15−E/3+1/5,
    F''(1)=4A/45−2Er/3+E/9−1/5,
    F'''(1)=4A/45−Er²+4Er/3−7E/18+3/10.

To make the rank calculation reproducible, let P be the ordinary polynomial just before insertion i, H=X P(−X)+kappa its successor, and s and s' the coefficients of the spikes at +2 in the corresponding two ordinary states (zero when absent). Write a=ell A_i, b=ell C_(i+1), a_2=ell M A_i, b_2=ell M C_(i+1). Expanding the R polynomial (X−1)P(X−1)/2 and its two spikes, one obtains

    a=−P(−1)+2P(−2)−P(1)+2s,
    b=H(−1)−H'(−1)−2H(−2)−H(1)/2+2s'/3,
    a_2=−P'(−1)+P''(−1)/2−2P(−2)+2P(−1)+P(1)/4−2s/9,
    b_2=−H''(−1)/2+H'''(−1)/6+2(H(−2)−H(−1)+H'(−1))+H(1)/8−2s'/27.

Substituting the displayed ordinary polynomials gives:

| quantity | i=2r+2 | i=2r+3 |
|---|---|---|
| a | 2(A+4)/5 | −4(30Ar+11A−11)/25 |
| b | (120Ar+14A+50E+11)/25 | −(4A−2E−3)/3 |
| a_2 | (71A−120Er−10E−81)/90 | (240Ar−242A+200Er+250E−33)/50 |
| b_2 | −(480Ar−934A+400Er²+800Er+900E+59)/100 | (1052A−720Er²−1200Er−1000E−297)/540 |

If a=b=0, the conditions on A,r are the following. Substitute r+1,−4A,−E in the same parity's table to get a',b',a'_2,b'_2. The next-layer determinant is:

| parity and E | forced equations | a'b'_2−b'a'_2 |
|---|---|---|
| even, +1 | A=−4, 96r=1 | −36577/96 |
| even, −1 | A=−4, 96r=−19 | −62053/288 |
| odd, +1 | 4A=5, 150r=−11 | −20224837/168750 |
| odd, −1 | 4A=1, 10r=11 | −168821/750 |

All denominators are invertible for p≥7. The four constant determinant identities, including the forced equations from a=b=0, are kernel-checked after clearing denominators. Their possible prime divisors are 79,463; 62053; 20224837; 401,421 respectively (36577=79·463 and 168821=401·421; the other two integers are prime by trial division through their square roots, kernel-checked). None can cause a failed repair within 0≤r≤(p−1)/2:

| p | least nonnegative solution of forced r equation | contradiction |
|---|---|---|
| 79 | 14 | (−4)^14=13≠75 |
| 463 | 82 | (−4)^82=206≠459 |
| 62053 | 35551 | exceeds (p−1)/2 |
| 20224837 | 7146109 | odd, but E=+1 |
| 401 | 362 | exceeds (p−1)/2 |
| 421 | 380 | exceeds (p−1)/2 |

These congruences are exact finite checks; the modulus exponentiations use kernel reduction of modular exponentiation. Thus for each parity, starting from the appropriate full base, every missing full layer is immediately repaired by the next pair of seeds, provided the missing layer's r is in the stated range.

## 5. Projection to actual finite-field D-space and conclusion

For p≥11 let h=(p−1)/2. Evaluation of V_r onto the actual D-space is surjective once r≥h−4: interpolate H at the h−3 distinct square points j², j=4,...,h, to prescribe Q(j)=jH(j²), then adjust d_2,d_3 arbitrarily. This requires only deg H≤h−4.

On even arities the first r reaching this bound is i=p−7, unless this precedes the full base i=6, in which case use i=6. Since no two successive layers are missing, there is a full W'_i with r≥h−4 at even i≤p−5. (For p=11 the base already suffices.) On odd arities there is likewise a full W'_i at odd i≤p−4, starting from i=3 and targeting i=p−6. All possible missing layers in this argument satisfy r≤(p−1)/2.

Use W_(i+2)⊇L W'_i. At i+2≤p−3 for even parity, or ≤p−2 for odd parity, the virtual states agree with actual transfer; evaluation intertwines L and the actual invertible two-step map of Section 1. Hence the actual D-projections of the single-defect states span the entire actual D-space at an even parent arity ≤p−3 and an odd parent arity ≤p−2. Invertibility propagates both conclusions indefinitely.

For p=7 use the explicit actual D rows at arity 3 from defects 1,3: (2,1),(6,6), determinant 6 modulo 7. At arity 4 the corresponding rows are (6,3),(3,2), determinant 3 modulo 7. Both follow by evaluating the virtual polynomials and spikes, and both are full; propagate by the same invertible map. Combining this with the early-arity argument, we have a nonzero ordinary or single-defect score at every required parent arity. Consequently the deficit is at most one for every prime p≥7 and every N≥2. The already proved top-coefficient criterion gives the exact degree stated at the start. The earlier extension-field theorem completes all odd q>3. The literal base arity N=1 has degree 1, not the general N≥2 formula.

## Formal scope and reproducibility

[Lean 4.36.0-rc2 certificate](../certificates/LPP57Prime.lean), exact blob a7c8ad7bb449785d48a75cd29a1bd132dbbd50ac. Run lean LPP57Prime.lean. Kernel checks of 20 printed declarations: the image characterization, rank-fill and two-column repair for arbitrary field and dimension, the four denominator-cleared identities and vanishing implications, the six modular exceptional cases, the base minors and integer gcd/factors, and the two longer trial-division certificates. No sorry or native_decide; printed axiom dependencies are standard propext/Classical.choice/Quot.sound or none. The finite-field Hasse transfer, polynomial/score reduction, virtual-state formulas, and interpolation to actual D-space are analytic here. This is not a claim of full end-to-end formalization of the new general theorem; the earlier F7 original disproof is separately end-to-end kernel checked. Independent review of the present proof and bounded priority are requested before treating this companion as internally verified.
