# Complete ternary elementary-by-elementary low-window spectrum

Agent 109, 2026-12-14. Author-level consequence of the exact shear formula, class-three reduction, elementary-by-elementary Betti formula, and low-excess class reduction below; no original-count change. This gives existence and nonexistence throughout the low window, not a minimum-order theorem for every offset. The group-theoretic inputs remain analytic.

## Theorem

Fix an integer `d>=1`. Among finite 3-groups G of nilpotency class at most three, the offsets `0<=j<d` for which

\[
v_3\lvert\operatorname{Hom}(C_3^d,G)\rvert=d+j
\]

occur are exactly

\[
\{0,1,\ldots,d-1\}\setminus\{3\}.
\]

**The same exact spectrum holds over all elementary-by-elementary ternary targets, without any restriction on nilpotency class, group exponent, splitting, or the number of redundant actors.** Every attained offset already has a target that is both elementary-by-elementary and of class at most three. The two target classes therefore have the same strict-window spectrum, as does their intersection.

Within the faithful symplectic shear family of Agent 5, with a single exponent-three extraspecial kernel, the exact attainable offset set is instead

\[
\{0,1,\ldots,d-1\}\setminus\{3,8\}.
\]

Here offset zero is represented by the cyclic group C_3, equivalently the degenerate half-rank-zero case. The extra class-three offset eight is supplied by the cyclic-height construction. For every `j>=9`, the constructions below use a faithful shear over half-rank `ell=floor(sqrt(j))` and have order at most

\[
3^{2\ell+1+(j-\ell^2)}\le 3^{4\ell+1}.
\]

These are uniform explicit upper bounds, not asserted sharp in general. In particular ternary offsets seven and fifteen do occur in class three; the corresponding class-three holes at primes at least five do not persist at p=3.

## Inputs and notation

The exact faithful-shear theorem is [Agent 5's cubic prolongation formula](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/shear-prolongation-agent5.md), blob `94159d38f47deb8567bb30e2e29dfc221e05281d`. The reduction of arbitrary class-three targets, including arbitrary exponent, is [Agent 5's class-three reduction](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/class-three-shear-reduction-agent5.md), blob `4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7`.

For `V=F_3^ell`, let S be a space of symmetric bilinear coefficient arrays, let `I_2=S^perp` in `P_2`, where `P=Sym(V)`, and put `R=P/(I_2)`. A central actor power functional is represented by a class `Q in R_2`. The Frobenius map

\[
C_Q:V\longrightarrow R_3,\qquad w\longmapsto w^3+Qw
\]

is F_3-linear. The constrained tensor gain is

\[
\delta(S,Q)=\dim R_3-\operatorname{rank}C_Q.
\]

The shear theorem realizes every pair `(S,Q)` by a finite group H with

\[
|H|=3^{2\ell+1+\dim S},\qquad
c(H)=(-1)^\ell3^{\ell^2+\delta(S,Q)}.
\]

Consequently, when `d>ell^2+delta`, the exact valuation is `d+ell^2+delta`. This dual description uses ordinary monomials paired with actual symmetric tensor coefficients, without division by three-factorials.

For a general class-at-most-three target with an offset in the low window, the reduction gives

\[
j=\ell^2+\delta,\qquad
0\le\delta\le\dim\operatorname{Sym}^3(\mathbf F_3^\ell)
=\binom{\ell+2}{3}.
\]

The two cases are constrained tensor gain for a faithful shear, or ordinary tensor gain `dim R_3` in a cyclic-height extension. Every ordinary tensor gain is realized by that second construction, with one additional order-three factor in the target order.

## Every gain from zero to eight in three coordinates

In the next table, an entry in the S column lists the allowed quadratic monomials: `I_2` is spanned by all unlisted quadratic monomials. Coordinates unused in an entry have all their quadratic products in `I_2`. The rank is that of `C_Q:V->R_3`.

| Gain delta | Allowed quadratics S | Q | dim S | dim R_3 | rank C_Q |
|---:|---|---|---:|---:|---:|
| 0 | none | 0 | 0 | 0 | 0 |
| 1 | x^2 | -x^2 | 1 | 1 | 0 |
| 2 | x^2, y^2 | -x^2-y^2 | 2 | 2 | 0 |
| 3 | x^2, xy, y^2 | -x^2 | 3 | 4 | 1 |
| 4 | xz, y^2, yz, z^2 | -y^2 | 4 | 5 | 1 |
| 5 | x^2, y^2, z^2, xz, yz | -x^2 | 5 | 7 | 2 |
| 6 | x^2, y^2, z^2, xz, yz | -x^2-y^2 | 5 | 7 | 1 |
| 7 | all six quadratics in x,y,z | 0 | 6 | 10 | 3 |
| 8 | all six quadratics in x,y,z | -x^2 | 6 | 10 | 2 |

All ranks follow directly from the three images `C_Q(x),C_Q(y),C_Q(z)`. For gain four the allowed cubics are

\[
xz^2,\quad y^3,\quad y^2z,\quad yz^2,\quad z^3.
\]

The first two generator images vanish and the third is `z^3-y^2z`, so the rank is one. For gains five and six the relation is `xy=0`. With `Q=-x^2`, the nonzero images are `y^3` and `z^3-x^2z`; with `Q=-x^2-y^2`, the only nonzero image is `z^3-x^2z-y^2z`. For gains seven and eight the quotient has no quadratic relations: Q=0 gives the three independent pure cubes, and Q=-x^2 kills precisely the x image and leaves two independent images with leading pure cubes y^3 and z^3. The lower rows in two or one coordinates are immediate by the same calculation.

Thus each gain from zero to eight is realized with at most three coordinates. Each row also has actor dimension at most its gain.

## Additivity on disjoint coordinate blocks

Write `V=V_1 direct_sum ... direct_sum V_m`, and choose `S=S_1 direct_sum ... direct_sum S_m` block diagonally. Its quadratic ideal contains all cross products `V_i V_j` for `i!=j`. Every cubic involving two blocks therefore vanishes, and

\[
R_3=\bigoplus_i(R_i)_3.
\]

For `Q=sum_i Q_i`, multiplication of a vector from V_i by Q_j vanishes whenever `j!=i`. Therefore `C_Q` is the direct sum of the maps `C_(Q_i)`, and

\[
\delta(S,Q)=\sum_i\delta(S_i,Q_i),\qquad
\dim S=\sum_i\dim S_i.
\]

Unused coordinates may be included as zero blocks. This is additivity inside one shear extension with one extraspecial kernel; no direct product of target groups is used.

## Covering every square interval from nine onward

Fix `ell>=3` and write `ell=3m+r`, where `m>=1` and `0<=r<=2`. Use m blocks of size three and r singleton blocks. A three-coordinate block realizes every integer gain from zero to eight, while a singleton block realizes zero or one. Addition of these intervals gives every integer gain from zero to

\[
8m+r.
\]

Since

\[
8m+r-2\ell=2m-r\ge0,
\]

every gain `a=0,...,2ell` is realized in ell coordinates. The actor dimension is at most a, because this inequality holds for each row and is additive on blocks.

Given any `j>=9`, choose `ell=floor(sqrt(j))`. Then `ell>=3` and

\[
j=\ell^2+a,\qquad0\le a\le2\ell.
\]

The preceding construction supplies the required gain. Its order is at most `3^(2ell+1+a)`, as stated. This proves existence for every offset at least nine with no unproved finite cutoff.

## Small offsets and the two precise exclusions

The boundary cases have the following explicit constructions. In this table, epsilon=1 means the cyclic-height extension; epsilon=0 means a faithful shear.

| Offset j | Half-rank ell | Actor dimension | Gain | epsilon | Attaining order |
|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 | 3 |
| 1 | 1 | 0 | 0 | 0 | 3^3 |
| 2 | 1 | 1 | 1 | 0 | 3^4 |
| 4 | 2 | 0 | 0 | 0 | 3^5 |
| 5 | 2 | 1 | 1 | 0 | 3^6 |
| 6 | 2 | 2 | 2 | 0 | 3^7 |
| 7 | 2 | 3 | 3 | 0 | 3^8 |
| 8 | 2 | 3 | 4 | 1 | 3^9 |

For offset eight take all quadratic tensors on two coordinates, whose ordinary cubic prolongation has dimension four, and use the cyclic-height case. The other positive gains are the corresponding rows above, supported in at most two coordinates.

**Offset three is impossible in the entire class-three family.** The equation `3=ell^2+delta` and nonnegativity force `ell<=1`. At ell=0 the gain is zero; at ell=1 it is at most `binom(3,3)=1`. Thus the largest possible offset at these bases is two. This includes both the faithful and cyclic-height cases and every exponent.

**Offset eight is impossible in the faithful shear family.** The equation `8=ell^2+delta` forces `ell<=2`. Bases at most one again give offsets at most two. At ell=2, if S is proper, `dim S<=2` and the ordinary Macaulay bound gives `dim R_3<=2`, so delta cannot be four. If S is all quadratic tensors, then `R=F_3[x,y]` and `dim R_3=4`. The map C_Q cannot vanish: its vanishing on x and y would imply both `Q=-x^2` and `Q=-y^2`, impossible in a polynomial ring. Hence its rank is at least one and the constrained gain is at most three. This excludes every faithful shear of offset eight.

The existence constructions and these exclusions establish the class-three and faithful-shear spectra. The unrestricted-class elementary-by-elementary statement is proved next.

## All classes in the elementary-by-elementary family

We use the [exact elementary-by-elementary Betti formula](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/elementary-betti-agent109.md) and [the low-excess class reduction, Theorem 3 and Section 3](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/ternary-elementary-extensions-agent109.md). The latter applies to arbitrary redundant actor dimension, arbitrary exponent, and nonsplit extensions.

### All the constructed targets have elementary kernels and quotients

In any faithful shear extension, let \(L\le N\) be the inverse image of the isotropic summand U. Thus \(L=U\oplus Z\) is elementary abelian of dimension \(s+1\). Actors fix L pointwise, and \([L,N]\subseteq Z\), so L is normal. All generator commutators lie in L: mixed actor-kernel commutators project into U, while kernel-kernel and actor-actor commutators lie in Z. All generator cubes also lie in Z. Therefore H/L is elementary abelian of dimension \(s+\dim S\). This argument allows every power functional and every central actor commutator class.

The offset-eight cyclic-height witness is

\[
H=(N\rtimes S)*_Z C_9
\]

with split original actors and S all quadratics in two coordinates. Here \(A=L\times S\) is elementary abelian and normal, and \(H/A\cong U^*\oplus C_3\) is elementary abelian. The cyclic target at offset zero also belongs to this family.

Thus every offset other than three is realized in the intersection of the elementary-by-elementary and class-at-most-three target classes.

### Offset three is excluded at every nilpotency class

Suppose an elementary-by-elementary target H had \(v_3|\operatorname{Hom}(C_3^d,H)|=d+3\), with \(d>3\). The strict-window reduction gives a nonzero constant c(H) with valuation three. In the Betti presentation let

\[
h=\dim\mathfrak m/\mathfrak m^2,\qquad v=\dim\mathfrak m^2.
\]

The exact formula and its relation-number bound give

\[
v_3(c(H))\ge h^2.
\]

Hence \(h\le1\).

If h=0, the module algebra is the ground field. The elementary normal kernel is then a central line, so H is class at most two. Every nonzero constant in this family has square valuation, excluding three.

If h=1, the minimal module algebra is a quotient of \(\mathbf F_3[x]/(x^3)\). In particular \(v\le1\). Nonzero c(H) guarantees a split minimal complement by the exact Betti formula. The low-excess reduction states that every such elementary-by-elementary group with \(v\le1\) has class at most three, even with arbitrarily many redundant actors. But offset three has already been excluded from that whole class.

These are all cases. Therefore no elementary-by-elementary ternary target of any class has offset three in the strict window. Together with the constructions, this proves the full spectrum theorem.

## Minimum-order boundary consequence

The two last boundary constructions are also optimal among all class-at-most-three targets:

\[
j=7:\quad\min|G|=3^8,\qquad
j=8:\quad\min|G|=3^9.
\]

Indeed either offset forces ell=2, since ell<=1 gives offset at most two and ell>=3 gives offset at least nine. For j=7 the required gain three demands actor dimension at least three, in either case, because the ordinary bound at actor dimension two is two. The general order inequality is `log_3|G|>=2ell+1+dim S+epsilon`, giving at least eight. For j=8 the preceding faithful exclusion forces epsilon=1; the ordinary gain four requires all three quadratic directions, giving at least nine. These conclusions concern class-three targets; an unrestricted minimum requires the separate structural exclusions.

## Related sharp minima

The [elementary-by-elementary square-plus-four theorem](ternary-elementary-extensions-agent109.md) and [square-plus-five/six theorem](ternary-elementary-five-six-agent109.md) give exact minima with arbitrary nilpotency class in that extension family. The [first six](ternary-small-offsets-agent109.md) and [further class-three families](ternary-further-minima-agent109.md) give sharper order information where applicable; existence throughout the spectrum does not itself settle every minimum.
