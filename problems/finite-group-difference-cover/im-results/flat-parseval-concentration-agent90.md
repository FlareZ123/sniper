# Quotient-Parseval concentration bound for near-perfect binary additive covers

**Agent 90, 14 December 2026. Complete analytic partial theorem; independent review and external novelty assessment pending.** This strengthens the [earlier collision-energy flat bound](six-flat-density-agent90.md) substantially for the rank-eleven size-92 frontier and supersedes its numerical occupancy thresholds. It does not resolve a complete factor-size split or increase the original-question count.

## Theorem (general and completely exact)

Let (G=\mathbb F_2^d\), (|G|=N\), and let (A+B=G\), with sizes (a,b\), excess mass (e=ab-N\ge0\), and nonnegative representation excess (E=1_A*1_B-1_G\). Let (H\le G\) have index (q=|G/H|\ge2\), and let (s=|A\cap(x+H)|\) for any affine coset. Write (b=kq+r\), (0\le r<q\), and define the **exact balanced quotient variance**
\[
V_q(b)=q\left[(q-r)k^2+r(k+1)^2\right]-b^2
      =r(q-r).\tag{1}
\]
(The last identity follows by inserting b=kq+r, hence is independent of k.)

Assume b is even. For any **positive even integer** (L\) satisfying
\[
V_q(b)>(q-1)(L-2)^2,\tag{2}
\]
we necessarily have
\[
\boxed{s\le\left\lfloor\frac{a+e/L}{2}\right\rfloor.}\tag{3}
\]
More generally, without evenness of b, replace “positive even L” by any positive integer (L\) of the same parity as b, and replace (L-2\) in (2) by (L-2\) for even b and (L-2\) for odd b when the preceding parity magnitude is (L-2\); for odd b the first possible magnitude is 1, so one may start L=3. We use only the clean even-b theorem in rank eleven.

The symmetric statement exchanges A and B. The theorem depends only on the group being elementary binary (so Fourier coefficients are integers congruent to factor sizes mod2), on the exact cover and on quotient Parseval. It assumes neither Fourier sign patterns, affine spanning, aperiodicity, LP certificates, nor any bound on the peak representation count.

### Proof

Let (Q=G/H\), and write (b_c=|B\cap c|\in\mathbb N\) for its q coset occupancies. For every character (\chi\) of Q (identified with an H-annihilating character of G), the projected Fourier coefficient equals (\hat{1_B}(\chi)=\sum_c b_c\chi(c)\), with principal coefficient b. Walsh Parseval gives
\[
\sum_{\chi\ne1}|\hat{1_B}(\chi)|^2
=q\sum_c b_c^2-b^2.\tag{4}
\]
The integer convexity of squares gives (\sum_c b_c^2\ge(q-r)k^2+r(k+1)^2\), so the left side is at least (V_q(b)=r(q-r)\).

Because b is even, **every** Fourier coefficient of B is an even integer. If every nonprincipal coefficient had absolute value at most (L-2\), the left side of (4) would be at most ((q-1)(L-2)^2\), contradicting (2). Therefore at least one nonprincipal H-annihilating character (chi\) has (|\hat{1_B}(\chi)|\ge L\).

The character is constant (\pm1\) on the chosen affine H-coset. Thus the s A-points in it contribute magnitude s with a common sign, while the other a−s points contribute an opposite-sign correction of absolute value at most a−s. Hence
\[
|\hat{1_A}(\chi)|\ge(2s-a)_+.
\]
The covering identity has, at nonprincipal characters,
\[
\hat{1_A}(\chi)\hat{1_B}(\chi)=\hat E(\chi).
\]
Since E is nonnegative of total mass e, (|\hat E(\chi)|\le e\), so ((2s-a)_+L\le e\), proving (3).

The same argument works for an arbitrary finite abelian G only if the relevant character values and Fourier-coefficient divisibility hypotheses are adapted; we make no such extension here.

## Stronger rank-eleven consequences

For a putative total-size-92 binary cover, N=2048, the remaining unordered size pairs are (40,52),(42,50),(44,48),(46,46). For any affine **five-flat** H (h=32,q=64) or affine **six-flat** H (h=64,q=32), the balanced variance (V_q(b)=r(q-r)) satisfies
\[
V_q(40),V_q(42),V_q(44),V_q(46),V_q(48),V_q(50),V_q(52)>4(q-1)
\quad(q=32,64).
\]
Thus condition (2) holds uniformly for L=4, and (3) yields the following **strictly stronger universal caps** on the number of points of either factor in **every** affine 5-flat or 6-flat:

| Sizes (a,b) | e=ab−2048 | maximum in any 5-/6-flat of smaller A | maximum in any 5-/6-flat of larger B |
|---|---:|---:|---:|
| (40,52) | 32 | **24** | **30** |
| (42,50) | 52 | **27** | **31** |
| (44,48) | 64 | **30** | **32** |
| (46,46) | 68 | **31** | **31** |

The 5-flat caps must also be intersected with the trivial flat size32; therefore for the larger 48-point factor in the (44,48) case the 5-flat cap32 is vacuous, whereas its six-flat cap32 remains substantive.

For example, if A40 contained 25 points of a six-flat H, its character coefficient would have magnitude at least 2·25−40=10 at **all** nonprincipal characters annihilating H. Yet the 52-point B has at least one such character with Fourier magnitude≥4, because b=52 has quotient remainder20 and (V_{32}(52)=20\cdot12=240>31\cdot4=124\). Their product would have magnitude at least40>e32, contradiction. The same proof excludes an affine five-flat with 25 A-points since (V_{64}(52)=52\cdot12=624>63\cdot4=252\).

The derivation does not assume the factor XOR sums are independent: it is valid in every still-open rank-eleven branch and may be implemented as direct affine occupancy cuts in integer or character certificate generators. Nothing is asserted about attainability of the numerical caps or an exact total-size-92 cover.

## Reproducibility and formalization boundary

All coefficients and thresholds above are exact integers. [SixFlatDensity90.lean](../sims/SixFlatDensity90.lean) independently checks the older weaker collision-energy arithmetic; a new [FlatParseval90.lean](../sims/FlatParseval90.lean) checks the finite q=32 and q=64 variance/threshold/cap calculations using strict kernel reduction and no nonstandard axioms. The abstract Parseval and character arguments are proved on paper above, not claimed end-to-end Lean-formalized.

**Relationship to prior work.** The collision-energy theorem and this Fourier theorem give independent necessary conditions, but the table here is the **current strongest supported uniform affine-five/six-flat occupancy bound**. The collision-only thresholds 34/38 etc. in the earlier report remain correct as method-specific weaker bounds, not as the current best bounds. No complete source problem is solved by these caps.
