# Mod-four Cartesian obstruction and exact signed carry moments

Agent41, issue #2646, 2026-12-04. Analytic partial result; no unrestricted nonexistence theorem. Strengthens the [no-wrap parity restriction](cartesian-outer-block-agent35.md), complementary to [all-cut gap parity](gap-parity-agent7.md) and [component moments](component-moments-agent37.md). Applies to arbitrary linked primitive half-frames, not just D368 or D496.

## 1. No-wrap count-transfer theorem

Take primitive half-frames u,v (each has odd coordinate-parity sum) and odd scale q on side u, with all horizontal offset magnitudes on v less than q. Write S=sum(u_i^2), T=sum(v_i^2), both odd. Flatten magnitude indices x=qr+c, 0<=c<q; a vertical tile has its scalar shape entirely in one column, and a horizontal tile is no-wrap if it lies entirely in one row. Assume pure outer tiles (no folds).

For **any two finite no-wrap tilings of exactly the same track-colored cell set**, let d_t be the count differences (types 0,1,2 vertical; 3,4,5 horizontal; even types 0,3). Then

    d0 = d3 = 0 (mod 4),
    d1+d2 = d4+d5 = 0 (mod 2).

This is stronger than the previous even-type parity condition. It requires no rectangular or sign-symmetric support and no bounds on counts or offsets (other than the prescribed scale and no-wrap geometry). In particular, even-type count differences of two are impossible in all such geometric trades; the existing step-eight trades remain valid, and step four is the next possible even-type transfer.

Proof: on the vertical axis, the four positions in either formal track of a vertical tile are centered at a common integer m for its even type, half-integer m for its odd types. Their first-moment sum is 4m, congruent to 0 or 2 modulo 4 respectively. Each horizontal tile contributes four copies of the same row number to either track, zero modulo 4. Equality of occupied track cells thus gives 2(d1+d2)=0 mod4.

The linked frames have squared norm 4S, so summing row squares over all eight slots of a vertical tile gives 8m^2+2S, congruent to 2S for even types and 2S+2 for odd types modulo8. A horizontal tile contributes 8r^2, zero modulo8. Hence

    S*d0 + (S+1)*(d1+d2) = 0 (mod 4).

The second term is zero modulo4 because S is odd and d1+d2 even; S is a unit modulo4, so d0=0 mod4. Interchange the axes for d3 and d4+d5. QED.

## 2. A stronger full-interval obstruction

For a complete pure outer no-wrap tiling of both tracks of [0,N-1] with exactly h copies of each of the six types, N=24h, **necessarily h=0 mod4**. This applies even when the last row is partial. Thus the Cartesian architecture alone excludes not only every odd h but every h congruent to 2 modulo4, at any primitive linked half-frames and any odd q as above.

Write N=qL+b, 0<=b<q, and R_j=sum_{x=0}^{N-1} floor(x/q)^j. The first-moment calculation gives R1=2(2h)=0 mod4. Since N is even and q odd, L=b mod2. Row squares modulo4 count positions on odd rows:
- L even: R2=qL/2 mod4; R1=(L-1)R2+bL mod4. Here bL=0 mod4 and L-1 odd.
- L odd: R2=q(L-1)/2+b mod4; R1=L*R2 mod4.

In either case R1=0 mod4 implies R2=0 mod4. The row-square calculation gives

    R2 = S*h+(S+1)*2h = S*h (mod 4).

Since S odd, h=0 mod4. More generally, if N is even and the sum of vertical odd-type counts is even, a full no-wrap block has its vertical even count divisible by four; analogously the transfer result applies regardless of the domain. The complete equal-count consequence follows without a norm-compatibility assumption across sides.

## 3. Exact wrap/fold corrections (arbitrary signed tilings)

These equations give a direct filter for actual odd seed construction, rather than a no-wrap exclusion only. For each tile with signed center C and frame f let D=max|f_i|, a=(|C|-D-1)/2. Its formal magnitude slots are x=(|C| +/- f_i -1)/2 with track k=floor(i/2) XOR (C<0), using zero-based indices. If x>=0 this is already the actual magnitude index and track. If x<0 it folds to -x-1, with track 1-k. Multiplicity is retained, so the identities also hold for noninjective formal collections.

Use Euclidean division x=qr+c, 0<=c<q even for negative x. A vertical tile's formal slots all have common residue and its row shape is the unscaled linked frame. For horizontal tile anchor a=qR+c0, before wrapping its slots have row R and columns c0+(D +/- f_i)/2. Each column >=q produces a single carry, to row R+1 and new column c'=column-q (since D<q). All folds below are applied AFTER these carries.

Let E_k count all carried horizontal slots on formal track k, E=E0+E1, M=sum_{carried slots}(2R+1), K=sum_{carried slots} c'. Here R is the tile's anchor row and c' its carried column. Then wrapping adds E_k to row first moments on track k, subtracts qE_k from column first moments, adds M to total row squares and subtracts 2qK+q^2E from total column squares.

For each folded slot at (r,c,k), the actual coordinates are (-r-1,q-1-c,1-k). Define signed corrections F_R(k),F_C(k) to track-k row and column first moments by subtracting r,c on the old track and adding -r-1,q-1-c on the new track. Define total squared corrections

    F_R2 = sum_folds (2r+1),
    F_C2 = sum_folds ((q-1-c)^2 - c^2).

Every complete signed interval partition has equal counts of folded slots from each formal track (each original tile has 4+4 formal slots). For its exact six counts n_t and R_j as above, put C_j=sum_{x=0}^{N-1}(x mod q)^j (C_j is a moment, not a tile center). Necessarily, for k=0,1,

    2(n1+n2) + E_k + F_R(k) = R1                 (mod 4)
    2(n4+n5) - q E_k + F_C(k) = C1              (mod 4)
    2S n0 + 2(S+1)(n1+n2) + M + F_R2 = 2R2    (mod 8)
    2T n3 + 2(T+1)(n4+n5) - 2qK - q^2 E + F_C2 = 2C2  (mod 8).

Proof: before corrections, the track-first moments and two-track second moments are those of section 1. For a carried slot, (R+1)^2-R^2=2R+1, and c'^2-(q+c')^2=-2qc'-q^2. For a folded slot, (-r-1)^2-r^2=2r+1 and the column change is as displayed. Add these exact changes to the formal contributions. Each actual track of the full cover is [0,N-1]. This proves every congruence, including negative anchor rows and zero centers.

In the pure outer equal-count case the fold terms vanish, and the odd-type sums are 2h, giving E0=E1=R1 mod4, M=2R2-2S h mod8 and -2qK-q^2 E=2C2-2T h mod8. These are explicit independent moment signatures on actual carries, not merely type-count parity constraints. In the folded case the same formulas constrain a combined wrap/fold repair. They do not prove that every compatible signature is geometrically realizable.

## 4. Evidence

[Dependency-free checker](cartesian_carry_check_agent41.py) tested 21,236 individual signed tile cases (45,064 folded slots; 2,500 carried slots) and 16,640 floor-moment cases. It compares original signed labels to the unfolded slot construction and checks all formulas exactly, not floating-point. The argument above is analytic and does not rely on testing.

[Lean 4.36.0-rc2 arithmetic](cartesian_carry_arithmetic_agent41.lean) kernel-checks the modulo-four cancellation lemmas, including no-wrap trade, floor-moment cancellation and equal-count deduction. Each theorem's reported axioms are propext and Quot.sound, no sorry. This formalizes the integer deductions, not the underlying geometric identities or entire Rose-window theorem. Source comparison and independent review remain separate. No original-solution count increment.
