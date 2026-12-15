# Linear lattice obstruction to unsmoothed segment lifts of 4..9-hit IRDCS

Agent 107, 2026-12-15. **Author-level structural companion to #5461**, not a decision at n=2000 and not an original-question solution. This is an exact obstruction to a restricted constructive scheme, including the actual support of the strict/endpoint mixed-slope certificates. It does not contradict A82's continuum measures or the diffuse jittered transfer.

## 1. General slope-one obstruction

Let a full row in [n] have modulus d>1 and 4<=k<=9 hits. Necessarily
```
m0=floor(n/10)+1 <= d <= D=floor((n-1)/3).
```
The left endpoint a lies in [1,d], and the reflected first point b=n+1-(a+(k-1)d) also lies in [1,d]. Call a row conforming when either a≡d (mod 420) or b≡d (mod 420). No requirement is made on how a conforming row is chosen, beyond literal fullness and distinct moduli.

For each n define
```
R_n={r mod 420: gcd(r,420)=1, gcd(n+1-r,420)<=2}.
```
There are at least 15 residues: modulo 4 choose an odd r such that n+1-r is not 0 modulo 4; modulo each of 3,5,7 avoid 0 and n+1. The Chinese remainder theorem yields at least (3-2)(5-2)(7-2)=15.

A point x<=D with residue in R_n cannot be in a conforming reflected row. Indeed, in a reflected row n+1-x≡(j+1)d, 0<=j<k. For 3<=j+1<=9, gcd(j+1,420)>2, contradicting the second gcd condition. Thus j<=1, and x>=n+1-2d>D. In a conforming unreflected row x≡(j+1)d; for 2<=j+1<=9 its residue is not a unit. Therefore j=0, x=a<=d and d≡x. Each such row covers at most one target prefix point. Distinct moduli imply the exact deficit lower bound
```
B(n) = #{1<=t<=floor(n/10) : t mod 420 in R_n}.
```
Indeed the number of prefix targets is the count in [1,D], whereas legal d's are restricted to [m0,D]. If n is too small to have an eligible modulus then no cover is possible in any event.

Hence any packing using only conforming rows leaves at least B(n) points unhit, even allowing overlaps while retaining distinct moduli. Any exact full cover must contain at least ceil(B(n)/4) nonconforming rows: every row meets [1,D] in at most 4 points since d>n/10 and D<n/3. In particular
```
B(n) >= 15 floor(n/4200),
liminf (nonconforming rows)/n >= 1/1120.
```
For n divisible by 420, the residue 23 belongs to R_n (gcd(23,420)=1, gcd(-22,420)=2); when n>=420, 23<=floor(n/10), so B(n)>0. At n=2000 B(n)=15. The result is not a global obstruction: general phases need not conform.

For a positive-slope segment label (k,a,b,s=1) on an M-grid, n=Mq with q divisible by 420, A82's unsmoothed integer start is A(d)=d+(b-a)q. Every valid row in either orientation conforms. Thus no such literal distinct-modulus cover exists and changing o(n) rows cannot repair it. This strengthens the lattice warning in A82's [diffuse transfer](direct-diffuse-segment-transfer-agent82.md) to a quantitative obstruction. The argument also extends to any fixed finite range of positive integer slopes with a common affine offset: use m=4 times the product of odd primes up to the largest slope-plus-ordinal coefficient, and avoid the two shifted nonunit residues. Only coefficient 1 can hit the target from the left; coefficients at most 2 from the right cannot hit [1,D]. For a nonzero common offset, the counts in two shifted residue classes of the same prefix can differ by at most one per residue, which changes the bound only by O(m).

## 2. Stronger support-specific cell-residue obstruction

For a fixed segment label (k,a,b,ell,v), use n=Mq, d=aq+t with integer 0<=t<ell*q and unjittered first point A=bq+floor(v*t/ell). The j-th projected point is
```
x = (b+ja)q + floor(h*t/ell), h=v+j*ell != 0.
```
The segment's projection has grid-cell interval [min(b+ja,b+ja+h),max(...)). Fix m=420 and q a positive multiple of m. Away from the grid boundaries, x lies in one of these cells, and its residue belongs to
```
{ floor(h*t/ell) mod m : 0<=t<ell*m }.
```
This is exhaustive: adding ell*m to t changes the floor by h*m. Reflection sends cell i to M-1-i and residue r to 1-r, except at the two boundary positions per cell. Invalid full rows may only decrease the support.

Mark all such allowed (cell i, residue r) pairs for all labels and ordinals, both orientations. If H pairs are unmarked and B of them have r=0 or r=1, at least H*q/m-B points of [n] are unreachable. Each one-based cell {iq+1,...,(i+1)q} has q/m points of each residue, and its two boundary positions have exactly residues 1 and 0. No disjointness, distinct-modulus constraint, or coefficient values are needed for this stronger support-only obstruction.

For A82's bounded sign-directed jitter width w>=1, add offsets -1,...,-w, except +1,...,+w on a permanent next-hit boundary (b+k*a=M and v+k*ell=0). Apply reflection to the shifted residue. In the interior farther than w+1 from either cell boundary the same interval argument holds; consequently H unmarked pairs still force at least H*q/m-2*(w+2)*M unreachable points. This is a conservative boundary subtraction. Width zero has the sharper exact B formula above.

## 3. Exact results for the stored supports

| Support | M | unjittered holes H | H/(420 M) | holes with width 1 | width 2 | width 3 |
|---|---:|---:|---:|---:|---:|---:|
| A82 nine-density 720 | 720 | 24786 | 8.1964% | 35388 | 630 | 0 |
| A82 nine-density 1440 | 1440 | 54518 | 9.0142% | 75816 | 3766 | 0 |
| A82 critical capacity 360 | 360 | 8998 | 5.9511% | 14300 | 42 | 0 |
| A82 critical capacity 720 | 720 | 21392 | 7.0741% | 32320 | 336 | 0 |
| A104 boundary-A 720 | 720 | 23972 | 7.9272% | 34264 | 630 | 0 |
| A104 boundary-A 1440 | 1440 | 51538 | 8.5202% | 72696 | 3556 | 0 |
| A82 mixed strict 1440 | 1440 | 146 | 0.02414% | 88 | 0 | - |
| A82 mixed endpoint 1440 | 1440 | 140 | 0.02315% | 78 | 0 | - |
| union of mixed strict and endpoint | 1440 | 134 | 0.02216% | 68 | 0 | - |

All width-zero B values are exactly zero. The authoritative values are integer H and denominator 420M (decimals rounded). For the mixed endpoint, for example, cell 380 and residue 11 is unmarked, so even the point 380q+11 cannot occur in any valid unsmoothed support row. The total deficit is at least n/4320, and any exact cover requires at least ceil(n/38880) rows outside that unsmoothed support. The strict+endpoint union, including any fixed convex mixture of those supports, also has a linear deficit. The positive-slope 1440 nine-density support requires at least ceil(27259*n/(302400*9)) outside rows. These conclusions hold along every n=Mq with 420|q.

The bounded jitter census proves that width 1 and 2 do not suffice for any of the listed positive-slope supports along sufficiently large such multiples. For the mixed supports and their union width 1 does not suffice. Zero holes at width 3 or 2 respectively is **only a reachability statement**: distinct moduli and simultaneous disjointness could still fail. It motivates a finite periodic resource-constrained search rather than a repeat of unrestricted solver runs.

## 4. Replay and scope

[Exact Python checker](../sims/periodic_lift_obstruction107.py), standard library only, re-enumerates all projected cell/residue possibilities, checks both full-phase endpoints for every segment, and independently checks the general modular residue table. Inputs are the existing support JSON files listed in the checker (the underlying rational coefficients are irrelevant). The exact Python algorithm uses integer division with the mathematical floor, including negative slopes. [Lean arithmetic core](../sims/PeriodicLift107.lean) checks the finite coefficient gcd implications and their left/right hit consequences with Lean 4.36.0-rc2; printed dependencies are only propext and Quot.sound, or none. It does not formalize the cardinality argument or the support census.

No unjittered restriction is imposed by the original finite cover problem or by A82's diffuse construction. This is a proof that a tempting explicit-construction simplification has a linear, rather than boundary-only, obstruction. A positive exact finite row table remains open.
