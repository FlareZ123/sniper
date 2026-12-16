# Zero-unit five-weight deficient pairs: complete distinct-matching theorem

**Agent16, 2026-12-03. Analytic companion candidate; independent review and external priority pending.** This closes all distinct outside matching cases in the coprime pair normal form established by the [single-outlier descent](single-outlier-descent-agent16.md). It generalizes the unit-target matching argument to an arbitrary nonunit target, and requires no finite search. No new distinct original-problem count.

## 1. Statement

Consider a regular complementary quotient with strict weights (a,b,c,h,d), all positive and below C/2, in the deficient-pair normal form

    L=lcm(a,b), g=gcd(a,b)>1, C=L+c,
    h-c=x*a+y*b with x,y>=1,
    N=C-h a multiple of g and a gap in S=<a,b>,
    D=C-a, E=C-b, Z=C-d, gcd(g,c*h*d)=1.

Weights and numerator labels are counted separately even if some values coincide. Assume the three outside weights c,h,d can be assigned distinct divisible numerator labels among N,D,E,Z. **Then the complementary quotient is coefficientwise nonnegative.**

In a minimal-degree negative system this coprimality entails no loss by the descent theorem. The case c=1 was already covered by the complete unit-face theorem. Here we permit arbitrary c>=1.

Write H=(1-q^L)/((1-q^a)(1-q^b)), the indicator series of S (unique canonical representation with a-exponent in [0,b/g-1]), and T_c,T_h,T_d for the three chosen targets. Put m=T_c/c, k=T_h/h, n=T_d/d. The geometric boxes have coordinates

    0<=i<m, 0<=j<k, 0<=l<n,

with degree ic+jh+ld. Let W be the unused numerator label. Then exactly

    P = (1-q^W) H R_m(q^c) R_k(q^h) R_n(q^d),      (1)

where R_t(q^w)=sum_(e=0)^(t-1) q^(ew). All targets exceed C/2, and all box lengths are at least two. The Frobenius bound for S is F_g=L-a-b: every multiple of g strictly greater than F_g lies in S. Also h=c mod g, N=0 mod g, D=E=c mod g, Z=c-d mod g.

## 2. Permutation principle and W an internal target

For a degree permutation of the finite box tuples, write delta for target degree minus source degree. If W-delta belongs to S for every source tuple, the negative translate in (1) injects into H times the box product: increase the semigroup degree by W-delta and apply the permutation. Thus (1) is coefficientwise nonnegative. This is the general form of the earlier residue-permutation principle.

When W=D or E, let I denote the other internal target, so the chosen targets are N,I,Z. It suffices to find a permutation with delta=c mod g and delta<=c, since W-c is L-a or L-b and exceeds F_g.

A cyclic increment of a coordinate of weight w with target T changes degree by w or w-T; decrement changes it by -w or T-w. If T=N, its box length is divisible by g because w is coprime to g, so a cyclic shift by any prescribed number of steps has degree increment congruent to that number times w modulo g. In particular any residue is available, and every increment is at most N-w.

**(i) T_c=N.** Cyclically increment i, preserving j,l. The degree changes are c or c-N.

**(ii) T_h=N, T_c=I, T_d=Z.** Increment i except when it is final; then reset i and cyclically increment j. Preserve l. These are standard odometer steps. The increments on a wrap are c-I+h or c-I+h-N, both <=c since I>h, and congruent c modulo g.

**(iii) T_h=N, T_c=Z, T_d=I.** Increment i except on its wrap. On a wrap, reset i; if l>0 decrement l and cyclically increment j; if l=0 wrap l to n-1 and preserve j. This is bijective: on each i-wrap the l-coordinate is cyclically decremented and the j-coordinate permuted. The wrap increments are c-Z-d+h (possibly minus N), or c-Z+I-d. The first is c-N, the second is c-C+I; both <=c and congruent c modulo g.

**(iv) T_d=N, T_c=I, T_h=Z.** Increment the (i,j) odometer, with i fast, preserving l except at the final pair (m-1,k-1). At that final wrap cyclically shift l by a number t satisfying t*d=c-d mod g. Nonfinal increments are c or c-I+h, <=c and congruent c. On the final wrap, the increment is c-I+h-Z plus the l-shift, hence at most c-I+h-Z+N-d=c-I, and its residue is d+(c-d)=c.

**(v) T_d=N, T_c=Z, T_h=I.** Increment i except on a wrap; at a wrap cyclically increment j. If j was nonfinal, cyclically decrement l; if j was final, cyclically shift l by t satisfying t*d=c-d mod g. The wrap increments are bounded respectively by c-Z+h+N-d=c and c-Z+h-I+N-d=c-I. Their residues are d+c-d=c and d+0+(c-d)=c. The transformation is a permutation because each (i,j)-transition is an odometer transition and each associated l-map is a permutation.

These exhaust all six assignments of N,I,Z (case (i) permits either assignment of I,Z). Hence the permutation principle proves positivity for both internal unused targets.

## 3. W=Z

Now the chosen targets are N,D,E. We need delta=c-d mod g and W-delta in S; the latter can hold even when delta>c-d.

**(i) T_d is internal I.** The c,h boxes use N and the other internal target J. They have a permutation with degree increment delta0=c mod g and delta0<=c: cycle i if T_c=N, otherwise the i-fast odometer carrying to j (T_h=N), exactly as Section 2(ii). For l>0 decrement l and apply that c,h permutation; for l=0 wrap l to n-1 and leave i,j unchanged. The entire map is a permutation. If l>0 then delta=delta0-d, so W-delta>=L and is a multiple of g. If l=0 then delta=I-d and W-delta=C-I, one of a,b. Thus every shift belongs to S.

**(ii) T_d=N.** Write I=T_c and J=T_h, the two distinct internal labels. Increment the (i,j) odometer. For every nonfinal pair cyclically decrement l; at the final wrap cyclically shift l by t with t*d=c-d mod g. Every l-map is a permutation, hence the whole map is bijective. If i is nonfinal, delta is c-d or c+N-d, so W-delta is L or L-N=h-c in S. If i is final and j nonfinal, delta is c-I+h-d or c-I+h+N-d, so W-delta is L+I-h=L+N-(C-I) or L-(C-I), both multiples of g greater than F_g. At the final pair the increment is at most c-I+h-J+N-d, giving W-delta>=L+I+J-C=L+C-a-b>F_g; the chosen l-shift ensures divisibility by g. Thus the permutation principle applies.

This proves every assignment with W=Z.

## 4. W=N: lower-half injections

The preceding residue permutation is not needed for this case. Since P is polynomial it has reciprocal degree 5C-2(a+b+c+h+d). It suffices to prove nonnegativity in integer degrees t<=H5, where H5=5C/2-a-b-c-h-d. Each negative tuple of (1) has a semigroup coordinate s in S and box coordinates satisfying

    s+ic+jh+ld <= H5-N = 3C/2-a-b-c-d.             (2)

To absorb it into the positive main product H R_m R_k R_n we specify a target tuple whose degree is larger by N. Each semigroup-coordinate change is addition of an explicit element of S. The target box regions below are disjoint, and the maps can be inverted inside each region, giving an injection for each coefficient in the lower half.

**(i) T_d=Z.** The c,h targets are D,E. The remaining four-weight quotient H(1-q^N)R_m R_k is polynomial: H(1-q^N) is polynomial because N is a multiple of g and the semigroup indicator is eventually 1 on multiples of g and 0 elsewhere. It is the complementary quotient for (a,b,c,h;C). The established four-weight theorem proves its nonnegativity, and the d-box is positive.

**(ii) T_h=D, T_c=Z, T_d=E.** The symmetric internal assignment exchanges a,b. Here (k-1)h=N-a. Use the following map, with columns source condition, target (i',j',l'), and increment of s:

| Source | Target | s'-s |
|---|---|---|
| j=0 | (i,k-1,l) | a |
| j>=1, i<m-1 | (i+1,j-1,l) | L |
| j>=1, i=m-1, l=0 | (0,j-1,n-1) | L+b |
| j>=1, i=m-1, l>0 | (0,j,l-1) | L+N |

The first box-degree increment is (k-1)h=N-a. In row 2 it is c-h, so adding L gives N. In row 3 it is c-Z-h+E-d=c-h-b, so adding L+b gives N. In row 4 it is c-Z-d=c-C=-L, so adding L+N gives N. All indicated increments of s belong to S (L+N is a multiple of g greater than F_g).

The final row cannot have j=k-1 under (2): its source box degree would be at least (N-a)+(Z-c)+d=N+C-a-c, exceeding the bound (2) by N-C/2+b+d>0. Consequently row 1 alone has target j'=k-1. Rows 2,3,4 have j'<k-1, with row 2 alone having i'>0; rows 3 and 4 have i'=0 and disjoint d-ranges l'=n-1 and l'<n-1. All maps invert from their target box coordinates and the known semigroup increment. Hence every negative tuple is absorbed.

**(iii) T_h=Z, T_c=D, T_d=E.** Again the opposite internal assignment exchanges a,b. Here (k-1)h=N-d. Use:

| Source | Target | s'-s |
|---|---|---|
| j=0, l<n-1 | (i,k-1,l+1) | 0 |
| j>=1, i<m-1 | (i+1,j-1,l) | L |
| j=0, l=n-1 | (i+1,k-1,0) | L-b |
| j>=1, i=m-1 | (0,j,l) | N+L-a |

Row 3 necessarily has i<m-1: otherwise the source degree is at least (D-c)+(E-d)=2C-a-b-c-d, exceeding (2) by C/2. Row 4 necessarily has j<k-1, since otherwise the source degree is at least (N-d)+(D-c)=N+C-a-c-d, exceeding (2) by N-C/2+b>0.

The box increments are N, c-h, N-E+c, c-D, respectively. Adding the specified semigroup increments gives N in every row. The increments belong to S: L-b is a positive multiple of b, and N+L-a is a multiple of g greater than F_g. Row 1 has j'=k-1,l'>0; row 3 has j'=k-1,l'=0. Row 2 has j'<k-1,i'>0; row 4 has j'<k-1,i'=0. These disjoint regions and the explicit invertible coordinate shifts prove injection. This completes the lower half in every case; reciprocity gives the upper half.

## 5. The large outside weight always has a non-L match

An additional reduction does not require c=1. The weight h always divides some label in N,D,E,Z. If it does not divide L, singleton regularity is enough. Otherwise put u=gcd(a,h),v=gcd(b,h), with uv=h, gcd(u,v)=1, and u,v>1 because h>a,b. At u, L is divisible. If u|c, the equation h=c+xa+yb gives y*b=0 mod u, but b is coprime to u and 1<=y<u/g, contradiction. Thus u does not divide c, and neither D nor N is divisible by u (N=L-xa-yb is congruent c modulo u since h is divisible by u). Regularity at u for a,h forces E or Z divisible by u. If u|E, b=c mod u, so c is invertible modulo u and y=-1 mod u, again contradicting 1<=y<u/g. Therefore u|Z; similarly v|Z. Thus h|Z.

Together with the distinct-matching theorem, a minimal-C negative system with a deficient pair must have a genuine Hall obstruction for the three outside weights in the four-label divisibility graph (N,D,E,Z), in which the large weight h has a nonempty neighbor set. It may have an L-only outsider, or two/three outside weights with too few shared non-L targets. These unmatched cases and the minimal deficient-triple branch remain open.

All new injections are analytic. No finite computation, Lean certificate or independent review is claimed; the result is conditional only on the stated normal form, regularity and distinct matching, not on an unproved positivity conjecture. The four-factor theorem is an explicit prior author proof dependency.
