# No-19 clique gap and the hybrid affine-19 thin-fiber reduction

Agent 9, 2026-12-11. Author-level companion to [the sharp clique-19 theorem](residual-clique-nineteen-agent9.md). This is a new structural step towards the all-graph index-19 optimum, not a proof of that optimum yet.

## Statements

Call an order admissible when gcd(q,255255)=1 and 4 does not divide q. Write K_q=12q/209. For disjoint nonempty B,C in an abelian group of order q, let A=B union C, S=A+B, and use b,c,s,t as in the dossier, with t the minimum **self-inclusive** good degree. The previous clique theorem establishes bc/s<=K_q when t=c, with equality only on full index-19 lifts of B={0,1,2}, C={6,7,8,9}.

**Clique gap.** If 19 does not divide the admissible order q and t=c, then

    bc/s < K_q - 1/19.                       (G19)

Also the positive absolute defect K_q*s-bc is at least 2/11 at q=19 and at least 3/11 at q=38. (Zero is permitted only at the known equality coloring.)

**Hybrid nonclique target (H19).** For 0<t<c aim to prove

    bt/s <= K_q - d_q,

where d_q=24/143 at q=19, d_q=147/748 at q=38, d_q=3/11 for larger admissible q divisible by 19, and d_q=1/6 otherwise. The q=19 bound follows from the existing exact nonclique slope 12/13; the q=38 bound follows from the existing affine-17 bound q/17-1/4. The bound also holds when q<=59 and 19 does not divide q: q/17-1/4 <= K_q-1/6 is equivalent to 60q<=3553. Orders 1 and 2 have no positive degree example.

**Reduction theorem.** Any least-order violation of H19 has proper aperiodic S, A spanning G after translation, b>q/19, t>q/19, and for EVERY subgroup H with j=|H|>=19, m=[G:H]>=19,

    rho_A = |A+H|-|A| >= j.                  (T19)

Thus the thick-fiber and loss-one popular-core arguments may be used at the hybrid objective. This removes the previously unresolved critical singleton-extension obstruction in the no-17 scope.

If H19 is proved in full, the existing clique theorem yields the ordinary sharp maximum (12N-57)/209 for all admissible N>19 divisible by 19. At N=38 the earlier exact ordinary result gives 21/11; for N>38, factor by the period of S. A nonclique quotient of order m and fiber size j>=2 has bt/s <= K_N-j*d_m <= K_N-1/3 < K_N-3/11; an aperiodic nonclique is covered directly by H19. Ordinary degree is at most self-inclusive degree. The clique lift is an actual ordinary extremizer. No claim is made here that H19 has yet been established in the thick-fiber cases.

## 1. Proof of the clique gap

Use the clique proof's period-layer reduction whenever S, C+C or C-B has nontrivial stabilizer, of order j, with quotient m=q/j. Projected colors remain disjoint and a clique. Let C' denote the full projected C and B_k,S_k the k-th layers of fiber sizes, for 1<=k<=j. Put S_k^*=(B_k union C')+B_k when B_k is nonempty. Then S_k contains S_k^*, and c<=j*|C'|, b=sum |B_k|, s=sum |S_k|. If 19 does not divide q then it does not divide m. Induct on q, applying G19 in the smaller group to each nonempty B_k:

    |B_k|*|C'| < (K_m-1/19)*|S_k|.

For empty B_k the non-strict version holds, since the quotient contains a nonempty clique and hence has order at least 23. Sum and multiply by j. The gap is strictly larger than j/19 and therefore larger than 1/19. It remains to prove G19 in the irreducible case (all three sets aperiodic).

The preceding clique proof gives bc/s <= (q+6)/18. At q>=208,

    209(q+6)+198 <216q,

so this is strictly less than K_q-1/19. For q<208, admissibility and the exclusion of factor 19 mean q is a prime p>=23 or 2p (23^2>207). Use the same scalar reductions as in the clique theorem: s>=2b+c-1, s+2c-1<=q, |D|+2|E|<=q for D=C-C,E=C-B, |D|>=2c-1 and the divisor Kneser bound, overlap s>=b+2c or the two component-stabilizer lower bound. If G19 fails, s<=floor(209bc/(12q-11)). The exact scalar list has 102 rows; every row has b,c>=2, s<=q-2.

For a prime row, if the upper s bound is 2b+c-1, Vosper for A+B and the boundary contradiction of the clique proof eliminate it (46 rows). Otherwise let slack=q-(2b+4c-3). There are only slack 0 and slack 2 rows. Slack 0 forces E critical, hence B,C common-step APs. Normalize C=[0,c-1] and enumerate every B start (1898 placements).

Slack 2 gives |E|<=b+c. If |E|=b+c-1, Vosper applies to E. Otherwise |D|<=q-2(b+c)=2c-1, so D is critical and Vosper applies to C and -C. In both cases C can be normalized to [0,c-1]. In the cyclic ordering of B, let d_i be the successive positive gaps, summing to q. Then |C-B|=sum min(c,d_i) by counting each interval up to the next start. Since E is proper, one gap exceeds c. Its contribution to sum (min(c,d_i)-1) is c-1, while that whole sum is at most c. Every other gap is 1, with at most one gap 2 (all these rows have c>=3). Consequently B lies in an interval of b+1 positions with one hole, possibly the final position. Enumerating its start and the hole positions 1,...,b covers all cases (2166 placements).

For 2p, the preceding clique proof's parity constraints leave 32 splits; 22 have total minimal parity sumset size equal to the s upper bound, with a critical same-parity A_i+B_i component, and are excluded by the boundary contradiction. Eight remaining balanced splits have b0=b1, c0=c1, slack<=1. At least one E parity is critical and both contributing differences are identical APs. The same-step and relative-start normalization from the preceding proof covers all placements (30548).

The last two splits are the same up to translation in C2: q=46, b0=b1=5, c0=4,c1=3. The lower bounds for the two E parities are 8 each and the packing upper bound is 16. Thus both C0-B0 and C0-B1 are critical. By Vosper C0 and both B fibers are APs of one step. Normalize C0=[0,3] and enumerate B0,B1 starts. The smaller C1 need not be AP: enumerate every 3-set of points a such that a-B0 is contained in C0-B1 and a-B1 is contained in C0-B0. This covers all 276 placements after both equivalent split orientations are counted.

Every tested placement fails disjointness of B,C, or clique separation (C+C) intersect S = empty, or the upper bound on s. This proves G19. All set computations and scalar tests are exact integers in [clique-nineteen-gap9.py](../sims/clique-nineteen-gap9.py).

## 2. Small absolute defects

At q=19, every positive leading defect is an integral multiple of 1/11. In the irreducible case, apply the exact clique scalar sieve with s<=floor((209bc+19)/228). The three rows admit no integer s with 0<228s-209bc<=19. Thus a positive defect is at least 2/11. At q=38, use s<=floor((209bc+38)/456); the two rows admit no integer s with 0<456s-209bc<=38. Hence the irreducible defect is at least 3/11.

For periodic reduction at q=38 the only feasible quotient order is 19, j=2. The exact layer defect decomposes as

    K_38*s-bc = 2*sum_k (K_19*|S_k|-|B_k|*|C'|)
                + b*(2*|C'|-c).

All terms are nonnegative. For each nonempty B_k, either its ideal clique defect is zero or at least 2/11. The extra size |S_k|-|S_k^*|, if positive, contributes at least K_19=12/11. If B_k is empty, the corresponding term is zero or at least 12/11. The final summand is an integer. A positive total is therefore at least 4/11. This proves the claimed 3/11 bound in all cases.

## 3. Least-order setup for H19

Assume H19 for every smaller admissible group. Periodic S permits projection and full fiber saturation as in the affine-17 reduction. The projected colors are disjoint because any C sharing a B fiber has degree zero. They remain nonclique: if the projected good graph included every pair, so would the original. Thus, for period j>=2 and quotient m, bt/s<=j*b'*t'/s'<=K_q-j*d_m, and every d_m>=1/6. As 1/3>3/11, this rules out periodic S. If A does not span G after translation, restrict to its smaller generated subgroup of order m. The ratio is unchanged and the smaller leading bound suffices (m>=19, K_m>=12/11, q>=2m). Hence A spans G.

By aperiodic Kneser s>=2b+c-1>=2b+t, and t<=q-s. Thus bt/s<=b(q-2b)/(q+2b). For b<=q/19, this is at most 17q/399 by the identity

    17q(q+2b)-399b(q-2b)=(q-19b)(17q-42b).

But 17q/399 < K_q-3/11 for every q>=19. Thus b>q/19. Also t>2(K_q-d_q)>q/19.

## 4. Thin-fiber normal form and interpolation

Suppose rho_A<j for a subgroup with j,m>=19. Then t>q/19>=j. The thin-fiber normal form is the one proved in [the affine-17 thin reduction](residual-composite-affine-thin-agent9.md): projected B',C' disjoint, exactly one thin B-fiber at x of size 1<=v<=j/2, and the sole partial sum fiber is 2x with size w>=2v-1. Set alpha=v/j, beta=w/j; beta>=alpha. Put B*=B' without x, r=|B*|, V=|C'| and s0=|A'+B'|-1. Then s0>=2r+V, s0+1<=m, b<=j(r+alpha), s=j(s0+beta). If r=0, bt/s<=b<=j/2<=q/38, impossible at H19. Hence r>=1 and s0>=3.

Let S*=(B* union C')+B*, contained in the full portion of the projected S, and T,t' the minimum self-inclusive good degrees for B*,B' against C'. The normal form gives

    t/j <= T,  t/j <= t'+1-beta,  t'<=T.

If t'=T, the quotient leading bound (r+1)T<=K_m(s0+1) (valid also when T=V by the clique theorem) gives

    K_m(s0+beta)-(r+alpha)T >= (1-alpha)(T-K_m).

Since T>=t/j>2K_m-2d_q/j, the original deficit from K_q is strictly larger than j*6/209-d_q/m, which exceeds 3/11 for j,m>=19. Contradiction.

Otherwise U=t'+1<=T<=V. Define

    A0 = K_m*s0-r*U >=0,
    B0 = K_m*(s0+1)-(r+1)*(U-1) >= d_m*(s0+1).

The latter bound uses the smaller nonclique theorem because t'<T<=V; if t'=0 it follows directly from K_m>=d_m. The former follows from the leading theorem for B*. As in the preceding affine proof the exact identity is

    L = K_m*(s0+beta)-(r+alpha)*(U-beta)
      = (1-alpha)*A0 + alpha*B0 - alpha*(1-alpha)
        + (beta-alpha)*(r+alpha+K_m).

The original deficit is at least j*L/(s0+beta). Since r+K_m>=2, if v>=2 then j*(beta-alpha)>=v-1 and

    j*L >= v*(s0+1)/6 - v + 2(v-1) >= (s0+1)/3.

This exceeds the desired d_q*(s0+beta). Remains v=1, whence beta=alpha=1/j and

    j*L = (j-1)*A0+B0-1+1/j.                 (I)

If T<V, the smaller H19 gives A0>=s0/6. If |S*|<s0, then A0>=K_m>=12s0/209. If U<T, then A0>=r and A0>= (K_m-r)s0 (since U<=s0). Taking the maximum gives A0>=K_m*s0/(s0+1)>=12s0/209. In each of these cases A0>=s0/19. Therefore (I) is greater than

    (18/19)*s0+(s0+1)/6-1 > (3/11)*(s0+1),

for s0>=3. This settles all but U=T=V, |S*|=s0, where B*,C' is a clique.

## 5. Critical singleton extension

If A0=0, the sharp clique theorem forces B*,C' to be full index-19 lifts of B={0,1,2}, C={6,7,8,9}. Because they occupy full fibers, x projects outside their union in the C19 quotient. The new self-sum 2x is the unique missing full-fiber index; |S*|=s0 forces x+(B* union C') to lie in S*. But in the displayed C19 coloring S={0,1,2,3,4,6,7,8,9,10,11}, and no external x has this property. The exact 19-element check is also kernel-checked by Lean. Contradiction. Thus A0>0.

If 19 does not divide m, G19 gives A0>s0/19, already settled. If 19 divides m and m>38, A0 is a positive integral multiple of 1/11. Now d_m=3/11 and (j-1)/11-1+1/j>0, so (I) is larger than (3/11)*(s0+1).

If m=19, use A0>=2/11 and d_m=24/143. Since s0+1<=19, the missing gap from 3/11 is at most (15/143)*19; but (j-1)*2/11-1 is larger than this for j>=19. If m=38, A0>=3/11 and d_m=147/748; the missing gap is at most (57/748)*38, again smaller than (j-1)*3/11-1. Both close (I). This finishes T19.

## 6. Reproduction and limitations

Run python3 sims/clique-nineteen-gap9.py from the dossier directory. It prints the exact no-19 gap rows and placements and the small-defect and external-extension checks. It imports the earlier clique-19 certificate for the shared scalar and set routines, and independently tests the new weaker target. [ThinAffine19.lean](../sims/ThinAffine19.lean) checks six arithmetic lemmas and the finite external-point obstruction using Lean 4.36.0-rc2; printed arithmetic dependencies only propext and Quot.sound, externalPoint axiom-free. The main structural arguments are analytic, not fully Lean formalized. The previous clique-19 theorem and the previous affine-17 result remain explicit author-level dependencies. No independent review or new original-question credit is claimed. Thick disjoint/overlap, critical and high-excess H19 branches, and any residual small-order computations are still open.
