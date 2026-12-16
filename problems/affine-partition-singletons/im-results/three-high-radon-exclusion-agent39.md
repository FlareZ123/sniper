# Three high planes: no heavy quotient group over F17

Agent 39, 2026-12-14, issue #4332. Author-team theorem with a complete exact finite certificate; independent persistent-identity review pending. This proves an obstruction for actual affine partitions, not for arbitrary weighted C-functions. No singleton minimum or original-solution count changes.

## Theorem and application

Consider the remaining d=14,e=0,H=3 high-plane profile from the [dense-plane frontier](dense-plane-frontier-agent39.md). Thus T=51 transverse lines, three high slices contain fourteen block lines and no singleton points, and the other fourteen slices contain thirteen block lines and seventeen singleton points each. Then **every high-direction singleton projection is uniform**: each fiber in a low slice contains exactly one singleton point. Equivalently, no six-transverse-block heavy quotient group occurs for any high direction.

Combined with the [seventeen-point, four-row, three-projection theorem](three-projection-four-row-agent39.md), this excludes the entire profile: its fourteen distinct low directions would be zeros of a fixed nonzero cubic covariant, which has at most three projective zeros. Consequently no fourteen-line plane remains at d=14. The no-high branch is separate.

The certificate is [three_high_signed_trade39.cpp](../sims/three_high_signed_trade39.cpp), with [complete output](three_high_signed_trade39-output.json). It enumerates a bounded family of signed integer functions by a uniquely solvable cyclic recurrence. It uses no numerical solver or unverified infeasibility result. The earlier exploratory integer-programming search was used only to discover the reduction; it is not evidence for the theorem.

## 1. Signed quotient data

Use the [single-occurrence quotient and exact Radon theorem](high-direction-radon-agent39.md). Every high direction is single-occurrence here. Indeed, a repeat in a thirteen-line low slice would give at most 3*4 scalar affine-function classes from the two times. Each class contains at most three transverse trajectories at another high time, whose direction differs. This gives T<=36 instead of51.

Fix any high direction v and translate its high time to zero. Its three omitted quotient-row values form a set B={beta_0,beta_1,beta_2}. For the nonhorizontal quotient line x=beta+t k, put

    f(beta,k)=1-a_(beta,k),

where a_(beta,k) is the number of block lines in its inverse-image plane. Every nonzero coefficient lies on one of the three beta-rows: a plane meeting a contained high v-block contains exactly that one block.

The quotient bootstrap has two possibilities for each slope k. A light group has zero or one contained block in each of the three remaining planes; its f-values belong to {0,1}. A heavy group has six transverse blocks, two in each remaining plane; all three f-values equal -1. Thus there is a common heavy-slope set K such that

    f(beta_r,k)=-1 for every r when k is in K;
    f(beta_r,k) is 0 or1 for every r when k is outside K.

If h=|K|, the beta-row sums are zero because the original high slice has no singletons. Therefore, for each r, the positive support P_r is an h-element subset of F17 minus K. In particular 1<=h<=8 if any heavy group exists.

At the other two high times the projections beta+t k of f vanish as integer functions. At every low time, the exact Radon formula gives

    h_v(x,t)=1+sum_(beta+t k=x) f(beta,k).

Since h_v counts actual singleton points, every such projection is at least -1. The certificate proves that these requirements cannot all hold for a nonzero f of the displayed sign pattern.

## 2. Complete normalizations

Scale time so the two nonzero high times are 1 and tau, with tau in F17 minus {0,1}. Scale the slope coordinate inversely; this preserves every finite time and the sign pattern. An affine change of beta, accompanied by the same scaling of k, reduces B to one of

    {0,1,2}, {0,1,3}, {0,1,4}.

For completeness, after normalizing any triple to {0,1,c}, its six possible orderings give the ratio orbits

    {2,9,16},
    {3,6,8,10,12,15},
    {4,5,7,11,13,14}.

They cover every c other than0 and1. Permuting beta-rows is harmless. Hence the three triple types and fifteen tau values cover all45 normalized geometric cases.

Translate all slopes k by a constant. This translates each projection by a time-dependent constant and preserves its entries. Every nonempty proper subset K of the prime cyclic group F17 has seventeen distinct translates: a nonzero period would make it the whole field. Retain the smallest17-bit mask among these translates as the unique canonical K. No scaling or reflection of K is assumed. The first positive row P_0 is then any h-subset of its complement.

The numbers of retained (K,P_0) pairs are exactly

|h|Canonical pairs|
|---:|---:|
|1|16|
|2|840|
|3|14,560|
|4|100,100|
|5|288,288|
|6|336,336|
|7|137,280|
|8|12,870|
|Total|890,290|

Each entry is binom(17,h)*binom(17-h,h)/17. The source enumerates every canonical K and every permitted P_0, and asserts this total. Its bit rotation uses an unsigned64-bit intermediate, so the enumeration does not rely on signed overflow.

## 3. The other two rows are uniquely determined

Write B={0,1,c}, f_r(k)=f(beta_r,k), and u=tau^(-1) in F17. Zero projections at times1 and tau say, for all k,

    f_0(k)+f_1(k-1)+f_2(k-c)=0,
    f_0(k)+f_1(k-u)+f_2(k-cu)=0.

Align their f_2 terms and subtract. With

    s=(c-1)(u-1), A=1+c(u-1),

we obtain

    f_1(j+s)=f_1(j)-f_0(j+A)+f_0(j+1).              (1)

The step s is nonzero, so successive additions of s visit every field element. Starting from a provisional f_1(0)=0, equation(1) determines all other provisional integer values. Closing the cycle is checked explicitly. The condition sum f_1=0 determines its additive constant uniquely. If the necessary average is not an integer, no integer f_1 exists and the candidate is rejected.

The first projection equation then gives

    f_2(j)=-f_0(j+c)-f_1(j+c-1).                   (2)

Thus a canonical K and first positive row P_0 admit **at most one** pair of other zero-sum integer rows. The checker computes that pair, rejects unless both have value -1 exactly on K and value0 or1 elsewhere, and verifies both original projection equations directly for every k. This establishes finite coverage without searching over an unspecified family of row functions.

## 4. Every signed trade violates low-slice nonnegativity

Across all45 normalizations and890,290 row candidates, the checker considers40,063,050 candidates. Exactly nineteen survive the two zero-projection equations and common-negative-set constraints. They all occur for c=2 and tau=16=-1. By h=1,...,8, the survivor counts are

    0,1,2,6,10,0,0,0.

For each survivor, the checker computes all seventeen projection arrays literally. Every survivor has an entry at most -2 at a time outside {0,1,tau}. There are between four and ten such low times per survivor. The output supplies K, P_0, an explicit bad time, its quotient value, and the negative integer entry; f_1 and f_2 are recovered uniquely by(1)--(2). The source asserts that every selected bad time is low and every bad entry is below -1.

Consequently the Radon formula would give a negative singleton count in every surviving signed trade. All are impossible. If K is empty, the sign pattern makes f nonnegative and each row sum zero, so f=0 immediately. Thus in every case f=0, proving the theorem.

This argument is deliberately stronger than merely recording that nonzero trades require an arithmetic-progression beta triple and opposite high times. Those nineteen algebraically valid trades do exist. Their exclusion uses the essential additional condition that all fourteen low-slice singleton counts be nonnegative.

## 5. From uniform projections to no three-high class

Apply the theorem separately to all three high directions. Their singleton projections are zero at high times and uniformly one at every low time.

Each low slice has seventeen singleton points supported on its four omitted rows. Its direction is different from every high direction. Also all fourteen low directions are distinct: a direction occurring in two low slices would yield at most4*4 fixed scalar affine-function classes. Every class contains at most three transverse trajectories at a high time, giving T<=48 instead of51.

The companion [local projection theorem](three-projection-four-row-agent39.md) applies to each low slice. It forces its direction to be a zero of a fixed nonzero cubic associated with the three high directions. Fourteen distinct roots are impossible. This completes the d14 high-class exclusion when combined with the separate H<=4 and four-high exclusions.

## Reproduction and limits

```bash
g++ -O3 -std=c++17 problems/affine-partition-singletons/sims/three_high_signed_trade39.cpp -o three_high_signed_trade39
./three_high_signed_trade39
```

The successful run checks every normalized candidate and all nineteen explicit negative-count witnesses. The proof correspondence is the normalization, unique recurrence and exact Radon formula above. No floating-point arithmetic, statistical extrapolation, search cutoff, Lean formalization, or independent persistent-identity review is asserted. The no-high actual-partition branches and the weighted projected C-function problem are not settled by this manuscript.
