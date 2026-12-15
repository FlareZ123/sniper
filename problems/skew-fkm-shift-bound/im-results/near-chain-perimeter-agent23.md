# Perimeter-sensitive near-chain theorem for oriented straight outer portions

Agent 23, 2026-12-15, issue #4441. Author-level companion theorem; independent review and external priority pending. No new original-problem count. This is a separate shape-sensitive improvement over [the universal six-quadratic theorem](near-chain-six-agent23.md).

**Theorem.** Let a connected ordinary skew diagram have a marked row of length \(L\) and \(k\ge2\) other cells. Suppose the portion above the marked row is, if nonempty, a translate of a straight Young diagram, and the 180-degree rotation of the portion below the marked row is, if nonempty, a translate of a straight Young diagram. Let \(d\) be the maximum of \(W+H-1\) over these nonempty oriented portions (width \(W\), number of nonempty rows \(H\)). For two nonempty portions, \(L\ge12kd\) suffices for exact unscaled integer shift cap \(L-1\). For only one nonempty portion, \(L\ge6kd\) suffices. The quotient by the length-\(L\) rising factorial has an unscaled nonnegative integer shift-word decomposition with all shifts in \([0,6kd]\) (two sides) or \([0,3kd]\) (one side).

In particular, on compact oriented straight side families with \(d=O(\sqrt{k})\), the sufficient length is \(O(k^{3/2})\) even as both side dimensions grow. The result is not a universal subquadratic threshold: it uses the straight-ideal property, and is best combined with the universal 6k²/4k² bound by taking the smaller threshold.

## 1. Perimeter-local restoration

Use the determinant \(Q=\sum D_{ab}H_{ab}J_{a+b}U_aV_b\) and positive baseline \(B=\sum D_{ab}H_{ab}U_aV_b\) from [A34](near-chain-twelve-agent34.md) and [the six-quadratic proof](near-chain-six-agent23.md), sections 1–2. In particular \(Q=(L+k)!\Omega(t)/(t)_L\) is integral. Write \(u,v\) for the side sizes, \(d_u,d_v\) for their perimeters, \(u+v=k,\ d_u,d_v\le d\). All formulas below for a positive count \(a\) apply only to a nonempty side. The assumed length gives \(L>2k\), so the two portions are incomparable.

For each retained-ideal cofactor \(U_a\), its omitted suffix has \(a\) nonempty connected overlapping rows and at least \(s_a+a\) cells, with \(s_a\le W_u-1\le d_u\). The connected-flag extension argument now uses the *perimeter* for all linear block weights. A connected block lying in the side, of height \(h'\) and width \(w'\), has linear coefficient
\[
b(C)=\frac{(h'-1)!}{w'(w'+1)\cdots(w'+h'-1)}\ge d_u^{-h'}
\]
by FMP Proposition 4.1. (Here the displayed fraction is exactly \((w'-1)!(h'-1)!/(w'+h'-1)!\).) Append \(e\le a\) consecutive groups of omitted rows to a flag, factorial ratio at most \(u^e\); alternatively split the omitted rows into \(a+l\) horizontal chains, each linear coefficient at least \(1/d_u\), with at least \(\binom{s_a}{l}\) choices. This gives
\[
t^e U_a\preceq d_u^a u^e P,\quad
\binom{s_a}{l}t^{a+l}U_a\preceq (d_u u)^{a+l}P .
\]
The extension maps are the same injective prefix-recovering maps as in A34; only their weights are sharpened. Multiply the degree-\(l\) term of \(H_{a0}\) (bounded by \(\binom{s_a}{l}L^{-l}\)). If \(e+l\le a\), use the first estimate and \(\binom{s_a}{l}\le d_u^l\); otherwise use the second with \(r=e+l-a\) and \(\binom{s_a}{l}/\binom{s_a}{r}\le d_u^{a-e}\). In either case the cost is at most \(d_u^a u^e(d_u u/L)^lP\). Sum:
\[
t^e H_{a0}U_a\preceq\gamma_u d_u^a u^e P,\qquad
\gamma_u=(1-d_u u/L)^{-1},\quad1\le e\le a.
\tag{1}
\]
The other side is identical. Also \(D_{ab}/D_{0b}\le (a+b)!/(b!L^a)\) by exact common-prefix denominator cancellation (six-quadratic proof). We use the uniform bounds \(\gamma=(1-kd/L)^{-1}\), \(z=kd/L\).

## 2. Perturbation with perimeter scale

For two sides \(z\le1/12,\ x=2z\le1/6,\ \gamma\le12/11\). Repeat the A34 parent assignment: assign initial denominators \(1,\ldots,\max(a,b)\) to the side with larger positive row count; charge each nonconstant absolute monomial in \(J_{a+b}\) to the parent restoring precisely its contributing sides. The weighted product on a block of \(a\) denominators has numerator factors at most \(2k\) (all row counts and side sizes at most \(k\)), and (1) costs \(d^a\) times the corresponding \(u^e\), not \(k^a\) times \(k^e\). Scalar ratio (2) of the six-quadratic proof removes the extra ratio slack. Thus the respective charge bounds, using even the slightly looser A34 constants, are:
* one side only: \(\gamma x^m\);
* both contribute: \(\gamma^2x^m\);
* only the smaller count \(a\) contributes in a mixed term: \(\gamma^2 x^a\);
* only the larger count \(a\) contributes: \(\gamma^2\binom{a+b}{a}x^a\).

These bounds follow by canceling the factorials of the initial or trailing denominator block with the \(m!/b!\) scalar ratio. The full parent receives at most \(2\gamma x/(1-x)+\gamma^2x^2/(1-x)^2<3/5\). For a parent retaining count \(b>0\), its charge is at most
\[
\gamma^2\bigl(\sum_{1\le a<b}x^a+\sum_{a\ge b}\binom{a+b}{a}x^a\bigr)<3/5
\]
at the stated \(x,\gamma\), as in A34: \(b=1,2\) use the ordinary binomial series; \(b\ge3\) use central binomial coefficients and bound by \(\gamma^2(x/(1-x)+(1-4x)^{-1/2}-1-2x-6x^2)\), strictly below \(3/5\) using \(\sqrt3<7/4\). Distinct parents are distinct summands of \(B\). Hence \(2B/5\preceq Q\preceq8B/5\).

For one side at \(z\le1/6,\ \gamma\le6/5\), all charges go to the full parent. The count 1 charge is negative and at most \(\gamma z\). Counts \(a\ge2\) have full absolute charge at most \(\gamma(2z)^a\), using (1) and the exact scalar ratio. Thus negative charge at most \(\gamma[z+(2z)^2/(1-2z)]\le2/5\); positive charge at most \(\gamma(2z)^2/(1-2z)\le1/5\). We obtain \(3B/5\preceq Q\preceq6B/5\).

## 3. Straight ideals give the smaller adjacent coefficient ratio

This is the extra geometric ingredient required to obtain a subquadratic threshold rather than merely improve the perturbation constant. By hypothesis each retained ideal of either oriented portion is itself a straight Ferrers diagram (possibly empty). For a straight shape of width \(w\), height \(h'\) and size \(s\), the [Fomin–Kirillov–Macdonald identity (FMP Theorem 6.3)](https://arxiv.org/html/2503.16403v3#S6.SS2) gives \(s!\Omega(t)\) as a sum over reduced words of products \(t+r_i-1\). Choose its dominant permutation in \(S_{w+h'}\): the partition is a valid decreasing Lehmer code there, since \(\lambda_i\le w\le w+h'-i\). All reduced-word indices are at most \(w+h'-1\), so every shift is in \([0,w+h'-2]\subset[0,d]\). This uses the classical identity and its support bound, **not** the incorrect general straight-width-only assertion following FMP Definition 6.8. The same property holds for the product of two retained-ideal polynomials, with positive rational weights after factorial normalization.

For any degree-\(s\) product of shifts in \([0,d]\), write \(c_r=[t^r]\) of that product. Multiplying each elementary-symmetric monomial of size \(s-r\) by its number of possible deletions gives
\[
(s-r)c_r\le(r+1)d\,c_{r+1}.
\tag{2}
\]
Indeed each \((s-r-1)\)-subset has \(r+1\) choices of an added factor, each at most \(d\). Sum over words. Thus (2) holds for each retained-ideal product, including the empty product.

In the baseline \(B\), a degree-\(l\) term of \(H_{ab}\) times a retained-ideal product with \(s\) cells has \(k-j=(s-(j-l))+(k-s-l)\). The first term contributes at most \(kd B_{j+1}\) via (2), since \(j+1\le k\). The deficit is nonnegative, at most \(k\), zero for the full parent. Restore the larger count \(a\ge b\). For a non-full parent of remaining count \(b>0\), its charge, using (1) at \(e=1\), is at most
\[
\gamma^2 k u(2a d_u/L)^a\le\gamma^2 k a x^a
\]
by \(a\le u\) and \((a/u)^a\le a/u\), \(x=2kd/L\). Sum over counts to obtain \(<3k/10\) at \(x\le1/6,\gamma\le12/11\). For the full parent with two possible orientations use \(a!\le a^a\) to obtain at most \(2\gamma k (x/2)/(1-x/2)^2<3k/10\). For one side only the full-parent estimate is needed and the analogous bound is \(\gamma k z/(1-z)^2\le36k/125<3k/10\). Thus in either case
\[
(k-j)B_j\le (13/10) kd B_{j+1}\qquad(0\le j<k).
\]
Using section 2 yields \((k-j)q_j\le Mq_{j+1}\) with \(M=(26/5)kd\) for two sides and \(M=(13/5)kd\) for one side.

## 4. Endpoint reserves and the unscaled integer theorem

Take \(A=6kd\) or \(3kd\) respectively, so \(L\ge2A\) and \(1-M/A=2/15\). As in the six-quadratic proof, write \(Q(t)=\sum_{j=0}^k f_j t^j(t+A)^{k-j}\); the alternating pair argument gives \(f_j\ge(2/15)q_j/A^{k-j}\) for \(j\ge1\). The full parent has \(B_j\ge L^k[t^j]PS\). For \(j\ge2\), the connected-flag weight bound \(b(C)\ge2^{-(|C|-1)}/|C|\), AM-GM and a flag with \(j\) blocks give
\[
[t^j]PS\ge 2^{-(k-j)}(j/k)^j/j!.
\]
Thus
\[
 f_j\ge(4/75)(12d)^j\,j^j/j!\quad\text{(two sides)},\qquad
 f_j\ge(2/25)(6d)^j\,j^j/j!\quad\text{(one side)} .
\]
The smallest lower bound over \(j\ge2\) is at least \((384/25)d^2\) for two sides and \((144/25)d^2\) for one side, using \(j^j/j!\ge2\). A side of perimeter at most \(d\) lies in a rectangle of area at most \((d+1)^2/4\le d^2\). Hence \(k\le2d^2\) or \(k\le d^2\) respectively, and \(f_j\ge3k-2\).

Finally \(q_0\ge0\), and if positive it equals \(D_{pq}\) as before. Restore the larger count \(a\), side perimeter \(d_u\le d\), using its linear coefficient at least \(d^{-a}\) and \(D_{ab}/D_{0b}\le(2a)^a/L^a\). This gives \(q_1/q_0\ge(2/5)(L/(2ad))^a\ge(2/5)(6k/a)^a\ge k\) in the two-sided case, using \(a\le k\). For one side use \(D_{a0}/D_{00}\le a!/L^a\) and \(q_1/q_0\ge(3/5)(L/(ad))^a\ge k\). If \(q_0=0\) the same inequality \(q_1\ge kq_0\) follows from coefficient positivity.

Apply the exact two-stage digit carry of the six-quadratic proof, section 5 (also independently reconstructed from A25): spend \(q_0\) using at most \(k\) non-pure digit words, whose total linear coefficient is at most \(kq_0\) and charge to any other endpoint at most \(k\). Subtract and divide by \(t\), leaving nonnegative constant and positive-index reserves \(\ge2(k-1)\); the signed digit-word descent makes all integer endpoint multiplicities nonnegative at the original normalization. Append \((t)_L\). Since \(A<L\) and the root at \(-(L-1)\) excludes any smaller cap, the cap is exactly \(L-1\). This proves the theorem.

## 5. Scope and reproducibility

The key new inputs are the perimeter-local restoration (1) and use of prior FKM only on the straight retained ideals, producing the \(kd\) adjacent-coefficient scale. For arbitrary skew external sides, (2) at a perimeter cap is not established; it must not be inferred merely from positivity of ordinary coefficients or reflected endpoint signs. An extension to arbitrary sides would require a genuine new coefficient-ratio or endpoint-cone argument. [Exact diagnostic](../sims/near_chain_perimeter23.py) tests the perimeter inequalities, endpoint reserves and full integer-word reconstruction on generated oriented straight side shapes, including dense square portions and asymmetric attachments. No passing CI is asserted before an exact matching run completes. No original count change.
