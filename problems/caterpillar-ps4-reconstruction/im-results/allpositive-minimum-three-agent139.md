# Reconstruction of all-positive five-spine caterpillars with minimum leaf count three

Agent 139, 2026-12-15. All-order author theorem toward Bingham et al. Conjecture 6.1 (arXiv:2610.31785v1). Independent mathematical and source/priority review pending.

**Theorem.** A five-spine caterpillar whose five leaf counts are at least three is reconstructed by its fourth t-principal specialization against every five-spine caterpillar, without an order bound. Combined with the [internal-zero-pattern theorem](multiple-zero-full-reconstruction-agent139.md), the only unresolved five-spine comparisons are between all-positive vectors each having at least one leaf count one or two.

For T=(a,b,c,d,e), up to reversal, put X=a+e, Y=b+d, H=X+c, S=H+Y, P=ae, Q=bd, Tcross=ad+be. Write r_j=[q^j]R_3, f_j=[q^j]F_4 with the available-palette definitions from the [off-center proof](off-center-zero-full-reconstruction-agent139.md). The general distance invariants are
    J=c(X-1)+Q+X+Tcross, L=6(X+Tcross)-5P,
    {Y+3,H+2}.
Once X,Y,c,P,Q,Tcross are known, the vector is determined up to reversal: the two unordered endpoint and inner pairs are given by their sums and products, and the cross product fixes relative orientation (if either pair is equal, relative orientation is immaterial).

## 1. Coefficient table

The [exact symbolic checker](../sims/check_allpositive_three139.py) groups proper spine colorings by the exact set Z of spine positions colored zero, then expands the remaining leaf factors by the multinomial formula. Minimum spine weights for singletons a,b,c,d,e are 6,5,6,5,6; for allowed pairs ac,ad,ae,bd,be,ce they are 4,4,4,3,4,4; for ace they are 2. The empty set has minimum 7. A zero-spine leaf factor starts at its leaf count. Consequently the selected low coefficients require finitely many exact count tuples on Z; the checker includes every omitted zero row. Its 73 universal f8 cases prove: f8=2 iff all counts are at least two (the empty zero-set contributes 2; every singleton count one has a positive single-Z contribution, 6,10,8,10,6 respectively; all remaining contributions count actual exact-four-color colorings and are nonnegative). When all counts are >=2, r7=1+B_2+D_2+2B_2 D_2, where capital subscripted letters denote exact count indicators.

The following entries from the checked low table will be used. Empty-Z terms are
    r7=1, r8=Y+1, r9=2H+binom(Y,2)+1,
    r10=binom(H,2)+HY+binom(Y,3)+2Y,
    f9=2Y+12, f10=10H+c+Y^2+8Y+14,
    f11=-4P-2Q+2Tcross+(7/2)X^2+5XY+5Xc+(33/2)X
          +Y^3/3+(9/2)Y^2+6Yc+(79/6)Y+4c^2+18c+12.
For all counts >=3, let p=A_3+E_3, w=C_3, y=B_3+D_3, k4=B_4+D_4. The exact corrections to the empty-Z terms are
    r8: y;
    r9: 2p+4w+y(Y+3)+k4+2[y=2];
    f9: 0;
    f10: 6p+8w+14y.
In the further region a,e>=4, c>=3, b,d>=5, the only corrections to r10,f11 are
    r10: (2S+6)[c=3]+2(A_4+E_4)+4C_4+B_5+D_5,
    f11: (4S+32)[c=3]+6(A_4+E_4)+8C_4.
These are universal symbolic identities; the checker verifies 53 cases for the no-singleton, no-inner-two region and 14 for the further region. No palette without zero contributes at degrees <=11 in either region, because n>=15.

## 2. Comparing two vectors both having minimum at least three

Equal f9 fixes Y and thus H; equal r8 fixes y. In the r9 correction, if y>=1 then k4 is already known because the inner pair is {3,Y-3}; if y=0, parity fixes k4 modulo two. The possible ambiguity k4=0 vs 2 is excluded by Y (two 4's give Y=8, while both >=5 give Y>=10). Thus r9 fixes p+2w. It determines (p,w) except for (2,0) vs (0,1). The former has X=6,c>=4, and the latter c'=3. Equal f10 would require c+12=3+8, impossible. Therefore p,w are fixed, and f10 fixes c, hence X.

If either inner count is 3 or 4, Q is fixed by Y and that count. If either endpoint is 3, P is fixed by X and that count. In either situation the other product follows from the invariant
    5P+6Q=6J-L-6c(X-1),
and then J fixes Tcross.

It remains only a,e>=4, b,d>=5, c>=3. The displayed r10 correction, with c fixed, fixes 2(A_4+E_4)+(B_5+D_5). As before parity and Y distinguish 0 from 2 inner fives (Y=10 vs Y>=12), so both counts of small entries are fixed. Subtract the now known corrections from f11; its variable part -4P-2Q+2Tcross together with J (which fixes Q+Tcross) determines P+Q. Combined with 5P+6Q this fixes P,Q individually, and then Tcross. Thus all comparisons within the minimum-three region are settled.

## 3. Exclude every competitor containing a two

The internal-zero theorem excludes zero counts, and f8 excludes counts one. The r7 formula excludes inner twos in any competitor T' of a vector T having minimum three. We may assume T' has x=A'_2+E'_2 in {0,1,2}, z=C'_2 in {0,1}, x+z>0. Let y,y' count inner threes. The full low-table identities for this region give
    f9'=2Y'+12+6x+8z,
    r8'=Y'+1+y'+2x+4z+2xz+[x=2]+2z[x=2].
Consequently Y'=Y-delta with delta=3x+4z>0, and the unordered bipartition must be swapped:
    H=Y-delta+1, H'=Y+1, S=2Y-delta+1.
Equality of r8 requires
    y'=y+x-2xz-[x=2]-2z[x=2].
Neither y nor y' can be 2: y=2 gives Y=6 and Y'<6, whereas y'=2 gives H=7, impossible since H>=9 in T. Thus y,y' in {0,1}. The only possible (x,z,y,y') are (0,1,y,y), (1,0,0,1), (2,0,0,1), (1,1,1,0).

The empty-Z r9 difference (T minus T') is
    delta*Y-delta*(delta+5)/2.
The extra contribution for T is y(Y+3)+2p+4w+k4, with 2p+4w+k4<=10 (<=9 if y=1). Every individual zero-set contribution to r9 is nonnegative. Relevant extra contributions to T' from the exact table are S+2 per endpoint two, 2(S+2) for center two, Y'+3 per inner three, c'+6 for two endpoint twos, and d'+e'+12 for a'=c'=2.

* (x,z)=(0,1), delta=4: T' extras at least 4Y-2+y(Y-1). This strictly exceeds the required 4Y-18+y(Y+3)+2p+4w+k4 since 16-4y>10.
* (1,0), delta=3: T' extras at least 2Y+Y=3Y, but required at most 3Y-12+10.
* (2,0), delta=6: c'=Y-3, T' extras at least (4Y-6)+(Y-3)+(Y+3)=6Y-6, but required at most 6Y-33+10.

Last case (1,1,1,0): orient T with b=3,d=Y-3, and T' with a'=2,c'=2,e'=Y-3. Now delta=7, H=Y-6, H'=Y+1, b',d'>=4, Y>=15. The exact r9 extra for T' is
    7Y+d'-3+k, k=[b'=4]+[d'=4].
For T it is Y+3+2p+4w (its other inner count is >=12). Equality gives
    d'=Y-36+2p+4w-k,
    t=b'=29-2p-4w+k.
Hence t>=21, so k=[d'=4] in {0,1}. The exact f10 extras for T' are the single endpoint two term 2(t+2d'+Y+12), the central two term 8Y, and the pair term 22. For T they are 6p+8w+14. Substituting base terms and equality gives
    c+6p+2t+8w-69=0,
or c=11-2p-2k>=5. In particular w=0. Thus just six fixed pairs (c,t) remain:
    (11,29),(9,30),(9,27),(7,28),(7,25),(5,26).
Here Y=a+c+e+6. Substitute T=(a,3,c,Y-3,e), T'=(2,t,2,Y-7-t,Y-3) into J-J' and L-L'. These are linear in e, so their resultant in e must vanish for any equal pair. The six resulting cubics in a, in the order above, are
    5a^3-170a^2-3564a+123924,
    5a^3-200a^2-3361a+145424,
    5a^3-170a^2-2902a+103484,
    5a^3-200a^2-2667a+121324,
    5a^3-170a^2-2280a+84772,
    5a^3-200a^2-2013a+99240.
None has an integer root: the checker computes each exact resultant and checks all positive divisors of its nonzero constant term, by the integer-root theorem, as well as exact rational factorization. Hence even this last case is impossible. The theorem follows.

## Scope

Together with the internal-zero theorem, this removes every five-spine comparison in which either vector has a zero or has minimum leaf count >=3. Residual all-positive pairs each have minimum 1 or 2; no comparison against different spine lengths has been claimed. Local exact PASS: 73,53,14 universal symbolic coefficient cases and six exact cubic resultant exclusions. Independent review, a complete Lean formalization and source/priority clearance remain outstanding. No original-solution count changes.
