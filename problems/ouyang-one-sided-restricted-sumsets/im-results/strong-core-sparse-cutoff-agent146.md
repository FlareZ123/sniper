# Stronger core rectification and effective sparse-prime cutoffs (A146)

**Author-level partial theorem, 2026-12-15.** For Ouyang Conjecture 1.13, the earlier effective sparse range n >= 3,000,000, p >= 5n-12 can be replaced by n >= 360,000, p >= 5n-12. Additional ranges are n >= 36,500 and p >= 8n; n >= 18,000 and p >= 10n; n >= 8,400 and p >= 40n; n >= 7,400 and p >= 400n. These are sufficient exclusion regions, not a resolution of the original conjecture. The proof uses A97's support inequality, A3's minimal normalization and gap charge, the standard integer Lev–Smeliansky difference-set inverse theorem, and the Fourier semicircle argument in [A146's previous proof](fourier-rectification-agent146.md). No modular inverse theorem or linear-hole theorem is needed.

## 1. Rectifying an integer core at p > 3(D-t)

Let B be a subset of F_p, n=|B|, D=|B-B|. Suppose U is a t-point subset which has integer representatives in a semicircle (span at most (p-1)/2), D <= 3t-4, and p > 3(D-t). Then B has an affine integer model of span at most D-n.

Indeed, the signed differences of U inject into F_p. Divide the integer representatives by their difference gcd and translate. This is a legitimate affine change modulo p (the gcd is positive and less than p). By the integer Lev–Smeliansky theorem, after normalization U lies in [0,d], contains both endpoints, and |U-U| >= d+t, with d <= D-t. In particular p > 3d. Cauchy–Davenport (or the integer difference lower bound) gives |U-U| >= 2t-1. For each x in B, x-U and U-U are subsets of B-B and their sizes sum to at least 3t-1 > D. They intersect, so B is contained modulo p in U+(U-U), hence in [-d,2d]. This gives distinct integer representatives of B since p > 3d.

Write the extreme representatives as -s and d+u, where 0 <= s,u <= d; put h=d+1-t. The positive extreme-tail differences
L = {s+b : b in U, b>d-s},
R = {d+u-b : b in U, b<u}
lie in [d+1,d+s] and [d+1,d+u] respectively. Both tails and their negatives modulo p are disjoint from U-U: p>3d ensures that [d+1,2d] does not meet the residues of [-d,d].

First show both tails have upper endpoint less than p/2. If v=max(s,u) and 2(d+v)>=p, the corresponding positive tail has at least v-h elements. Its possible overlap with its negative modulo p is at most 2(d+v)-p+1 (the entire overlapping interval). Thus the signed tail contributes at least
  2(v-h) - (2(d+v)-p+1) = p-4d+2t-3
new residues beyond U-U. But
  p > 3(D-t) >= D+3d-3t+3
since d<=D-t and D<=3t-4. Consequently p-4d+2t-3 > D-d-t >= D-|U-U|, impossible. Therefore the positive tails and their negative tails are disjoint.

We now have D-|U-U| >= 2|L union R| >= |L|+|R|. If s+u>=d+1, the last s and first u positions of [0,d] cover all U; hence |L|+|R|>=t > D-|U-U|, a contradiction. Otherwise those two position intervals are disjoint, and their total size s+u contains at most h holes. Thus
  s+u <= h+D-|U-U| <= D-2t+1.
The span of B is at most d+s+u <= 2D-3t+1 < p/2, by p>3(D-t), D<=3t-4. The signed differences of all B therefore inject. Apply Lev–Smeliansky again (D<=3n-4) and divide the gcd of B's integer representatives to obtain span <=D-n.

This improves the previous sufficient lifting hypothesis p>6(D-t) to p>3(D-t).

## 2. A linear gap estimate for holey intervals

Suppose B has an affine integer model in [0,d] with both endpoints occupied, n points, h=d+1-n holes. For a gap of length g, 0<=g<d, define the endpoint charge
  F_B(g) = number of (b,j) with b in B, 1<=j<=g and either b+j or b+j-g-1 in B.
At least one of the two indicated locations belongs to [0,d]: both cannot lie outside because g<d. If neither belongs to B, at least one is a hole. Each hole is responsible for at most 2g such pairs. Hence F_B(g)>=g(n-2h).

Use the avoiding-set normalization of Conjecture 1.13: n<=m<=c, m<=2n-4 for a minimal counterexample, C=F_p minus X, |X|=m+n-4, and at most one pair per b lands outside X. The usual cyclic gap argument (see A3 and [the exact gap lemma](long-gap-charge-agent146.md)) implies no gap of A can have length g>=d, since it would lift the configuration to the integer degree-one theorem. The endpoint charge budget over the m cyclic gaps is <=n(2n-4); the sum of their lengths is p-m. Therefore
  (p-m)(n-2h) <= n(2n-4).
This linear inequality is useful when p is at least about 5n and h is bounded using D.

## 3. Support, Fourier concentration, and the numerical table

In the counterexample range p>=5n-12, A97's [symmetric Pollard transfer](symmetric-pollard-effective-agent97.md) gives, with r=(D-1)/2,
  (r-n)^2+7r-n <= 4 sqrt(r n(n-1)).
If r >= (1+q)n for q>0, write r=(1+z)n, z>=q. Dropping the positive linear term and squaring gives n<16(1+z)/z^4 <=16(1+q)/q^4. Thus for n>=N with N>16(1+q)/q^4, we have r<(1+q)n.

Let w_i be the unsigned difference multiplicities, with sum binom(n,2), and E=n^2+2 sum w_i^2. Cauchy–Schwarz gives
  E >= n^2+n(n-1)^2/(2(1+q)) >= n^3/(2(1+q)).
Parseval and the Fourier fourth moment imply that some nonzero frequency has Fourier magnitude R_actual with
  R_actual^2 >= (p E-n^4)/(pn-n^2).
For p>=c n, c>1, we obtain
  R_actual^2/n^2 >= (c/(2(1+q))-1)/(c-1).
Here the right-hand expression is increasing in c. The semicircle lemma in the previous proof gives an affine semicircle containing t >= (n+R_actual)/2 elements of B. To recall its short proof: rotate the Fourier vector sum to the positive real axis. If M is the maximum number of points in a rotating semicircle, then |N(theta)-n/2|<=M-n/2 and the integral of N(theta) cos(theta) equals 2 R_actual. Since the integral of |cos(theta)| is 4, M >= (n+R_actual)/2.

Use the following rational parameters. The prime bound means p>=c0*n+off; c is a lower bound for p/n over n>=N; R0 is a strict lower bound for R_actual/n. Put sigma=(1+R0)/2.

| N | prime bound | q | c | R0 |
|---:|---|---:|---:|---:|
|360000|5n-12|833/10000|4999/1000|57/100|
|36500|8n|15/100|8|59/100|
|18000|10n|18/100|10|598/1000|
|8400|40n|22/100|40|628/1000|
|7400|400n|227/1000|400|637/1000|

All rows satisfy N>16(1+q)/q^4, c/(2(1+q))-1>(c-1)R0^2, (3 sigma-2(1+q))N>5, and (c0-3(2(1+q)-sigma))N+off-3>0. The slopes of the last two expressions are positive (off<=0), so they hold throughout n>=N. Therefore D<=3t-4 and p>3(D-t). Section 1 rectifies B to span d<=D-n. Its holes satisfy h<=D-2n+1<=2q n+2. With m<=2n-4, Section 2 yields
  ((c0-2)n+off+4)((1-4q)n-4) <= n(2n-4).
The two factors on the left are positive. Subtract the right side, writing the result as A n^2+B n+C, where
  A=(c0-2)(1-4q)-2,
  B=(off+4)(1-4q)-4(c0-2)+4,
  C=-4(off+4).
Every row has A>0, 2AN+B>0, AN^2+BN+C>0, so the difference at n=N+z is strictly positive for all z>=0. Contradiction.

All table inequalities are independently kernel-checked in [OuyangRectificationCutoffs146.lean](../sims/OuyangRectificationCutoffs146.lean), five theorems, zero axioms, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true --trust=0. The general cyclic and inverse-theorem reasoning above is mathematical prose, not Lean formalized. The Fourier and hole arguments avoid dependence on the external modular inverse theorem previously used for the sparse range. The dense-prime asymptotic range p<5n-12 is not improved by this theorem.

## Scope and next work

Source: Minghui Ouyang, Mathematika 71(4), e70045, Conjecture 1.13, arXiv:2503.09121v3. The integer difference-set theorem used here is the Lev–Smeliansky 3k-4 theorem in its equal-cardinality form: for a normalized integer set S of gcd 1 and diameter d, if |S-S|<=3|S|-4 then |S-S|>=d+|S| (see the source citations in the preceding Fourier proof). This is an author-level improvement; independent review and external priority not cleared. No original count change.
