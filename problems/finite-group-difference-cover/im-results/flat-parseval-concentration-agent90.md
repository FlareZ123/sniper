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

## Strongest rank-eleven five- and six-flat caps: rank-sensitive Fourier sharpening

The simple variance theorem above gives first-pass caps 24/30, 27/31, 30/32, 31/31. A second **fully analytic, rank-sensitive character count** substantially sharpens them. The current strongest bounds for every affine five-flat and six-flat, respectively, are:

| Total-size-92 factor split (a,b) | e | Max smaller A in any affine **five-flat** | Max larger B in any affine **five-flat** | Max smaller A in any affine **six-flat** | Max larger B in any affine **six-flat** |
|---|---:|---:|---:|---:|---:|
| (40,52) | 32 | **22** | **28** | **22** | **28** |
| (42,50) | 52 | **25** | **29** | **25** | **29** |
| (44,48) | 64 | **28** | **29** | **29** | **30** |
| (46,46) | 68 | **28** | **28** | **29** | **29** |

The six-flat (40,52) row uses Agent53's already documented full-affine-span proof, independently of this paper; without that dependency we obtain the still stronger-than-original **unconditional 23/29**. The other three rows and every five-flat bound use only the analytic lemmas below, the [odd-budget hyperplane descent theorem](odd-hyperplane-descent-agent90.md) for two full-span statements, and elementary subgroup projections; no LP certificate is required for them. A cap is a necessary upper bound, not a constructed attainment. All original 92-size factor splits remain unresolved.

### A general Fourier-character counting lemma

Let H have index (q=2^m) and select an H-coset containing s points of A. Translate its quotient label to zero and put (c=a-s), (\gamma=2s-a>0). Let r be the linear rank, in Q=G/H, of the nonzero quotient classes containing any of the c outside A-points (counting multiplicities in c but rank of their support). Assume b is even and
\[
\gamma>e/6,\quad V_q(b)>4(q-1).
\]
Then every nonprincipal quotient Fourier coefficient of B has magnitude at most four, since a nonzero even coefficient at least six would give (|\widehat E|\ge6\gamma>e\). The variance bound forces at least
\[
M_q(b)=\left\lceil\frac{V_q(b)-4(q-1)}{12}\right\rceil \tag{4}
\]
distinct nonprincipal characters (chi) with (|\hat B(\chi)|=4\). Indeed, each of the other (q-1-M\) coefficients has magnitude at most two.

For any such character, (|\hat A(\chi)|\le e/4\). If (p_\chi\) is the number of the outside c A-points that have **the same** character sign as the selected dense H-coset (so (p_\chi\) includes multiplicity), then (hat A(\chi)) after normalization is (s-c+2p_\chi=\gamma+2p_\chi>0\). Therefore
\[
p_\chi\le \tau=\left\lfloor\frac{e/4-\gamma}{2}\right\rfloor.\tag{5}
\]
Choose r independent nonzero quotient support classes among the outside points, each carrying at least one A-point. Any character with (p_\chi\le\tau\) is positive on **at most** (\tau\) of those basis classes. There are exactly
\[
2^{m-r}\sum_{j=0}^{\tau}\binom rj\tag{6}
\]
quotient characters satisfying this weaker basis requirement. Consequently,
\[
\boxed{M_q(b)\le2^{m-r}\sum_{j=0}^{\tau}\binom rj.}\tag{7}
\]
The same result holds on exchanging A and B. If (7) forces rank r small, the entire factor lies in an affine subgroup coset of dimension at most (\dim H+r\), allowing a separate quotient-hole argument.

For a factor C of size c lying inside an affine j-flat (size (2^j\)) in (\mathbb F_2^{11}\), the other factor D of size d must obey the elementary necessary condition
\[
d\ge2^{11-j}\Big\lceil\frac{2^j}{c}\Big\rceil.\tag{8}
\]
Each quotient coset must receive at least the displayed number of D-points to cover all its (2^j\) target points. The special equality boundary can be ruled out by the odd-budget lemma of the [descent note](odd-hyperplane-descent-agent90.md): a cover with odd factor x, even other factor y, and excess f requires ((x-2)f\ge 2^j-y\).

### Exact rank/count calculations for affine five-flats (m=6,q=64)

At q64, (V_{64}(40,42,44,46,48,50,52)=(960,924,880,828,768,700,624)\). The corresponding values (M_q\) for 40,42,44,46,48,50,52 are respectively (59,56,53,48,43,38,31). All the proposed threshold occupancies below have (\gamma>e/6\).

- **(40,52), A s=23:** (\gamma=6,\tau=1,M_q(52)=31\). If r≥4, (6) is ≤(4(1+4)=20\), contradiction; so r≤3 and A lies in an affine 8-flat. But (8) would demand (b\ge8\lceil256/40\rceil=56>52\). Thus A≤22. **B s=29:** (\gamma=6,\tau=1,M_q(40)=59\); if r≥2, (6)≤(16(1+2)=48\), hence r≤1, putting B in a six-flat and demanding (a\ge32\lceil64/52\rceil=64>40\). Thus B≤28.
- **(42,50), A s=26:** (\gamma=10,\tau=1,M_q(50)=38\); r≥3 allows at most (8(1+3)=32\), so r≤2, placing A in a seven-flat and requiring (b\ge16\lceil128/42\rceil=64>50\). Thus A≤25. **B s=30:** (\gamma=10,\tau=1,M_q(42)=56\); r≥2 allows at most48, so r≤1 and B lies in a six-flat, requiring (a\ge32\lceil64/50\rceil=64>42\). Thus B≤29.
- **(44,48), A s=29:** (\gamma=14,\tau=1,M_q(48)=43\); r≥3 allows ≤32, so r≤2, placing A in a seven-flat. Equation (8) demands exactly 3 B-points per each of 16 quotient cosets, and every local (3,44) cover of order128 has excess4 and violates ((3-2)4\ge128-44\). Thus A≤28. **B s=30:** (\gamma=12,\tau=2,M_q(44)=53\); r≥4 allows ≤(4(1+4+6)=44\), hence r≤3 and B lies in an eight-flat, requiring (a\ge8\lceil256/48\rceil=48>44\). Thus B≤29.
- **(46,46), either factor s=29:** (\gamma=12,\tau=2,M_q(46)=48\); r≥4 allows ≤44, so r≤3 and the factor lies in an eight-flat, requiring (46\ge8\lceil256/46\rceil=48\), impossible. Thus both factors≤28.

### Exact rank/count calculations for affine six-flats (m=5,q=32)

Here (V_{32}(40,42,44,46,48,50,52)=(192,220,240,252,256,252,240)\), yielding (M_q=(6,8,10,11,11,11,10)\).

- **(40,52), A s=23:** (gamma=6,\tau=1,M_q(52)=10\). Agent53's full-spanning theorem implies r=5, but (6) then is only (1+5=6\); contradiction. **B s=29:** (\gamma=6,\tau=1,M_q(40)=6\). Full span again gives r=5, so all six admissible basis-sign characters must be high, consisting of the five characters whose signs are negative on four of the five basis points and the one negative on all five. For each of the former five, its sole positive basis point uses the entire (p_\chi\le1\) allowance. Any additional B-point outside the selected five basis representatives would have to be negative for all five of these characters. But in (\mathbb F_2^5\), the equations (\sum_jx_j+x_i=1\) for each i=1,...,5 have **no simultaneous solution**: they force all x_i equal, and then each left side equals zero. The outside B mass is 52−29=23>5, contradiction. Thus A≤22,B≤28. Without Agent53 full spanning, the earlier rank bound already gives unconditional A≤23,B≤29.
- **(42,50), A s=26:** (gamma=10,\tau=1,M_q(50)=11\). The [odd-budget hyperplane theorem](odd-hyperplane-descent-agent90.md) proves A full affine span11, hence r=5 and only6 characters could satisfy (5), contradiction. **B s=30:** (\gamma=10,\tau=1,M_q(42)=8\); B also full spanning, r=5, again only6 characters, contradiction. Thus A≤25,B≤29.
- **(44,48), A s=30:** (gamma=16,\tau=0,M_q(48)=11\); r≥2 would permit at most8 characters, so r≤1 and A lies in a seven-flat. Equality in the quotient requirement again forces local (3,44) order128 covers, excluded by the odd-budget inequality. Thus A≤29. **B s=31:** (gamma=14,\tau=1,M_q(44)=10\), so r≤4. If r≤3, B lies in a nine-flat and every A-quotient fiber has exactly11 points, giving an impossible (11,48) cover of order512 with excess16: ((11-2)16=144<512-48=464\). Hence r=4. Formula (6) allows **exactly ten** characters and all ten must be high. Restricting them to the chosen four independent outside-B quotient classes gives the five sign patterns with at most one positive basis class, each lifted twice. Four patterns each have one positive basis class, exhausting (p_\chi\le1\) for those four characters. Any further outside B-point must be negative on all four, forcing its four quotient coordinates to be (1,1,1,1). But the fifth (all-four-negative) basis-sign character is positive on (1,1,1,1), and permits at most one such additional point. Thus total outside B-mass≤5, contradicting 48−31=17. Therefore B≤30.
- **(46,46), either factor s=30:** (gamma=14,\tau=1,M_q(46)=11\). At rank r≥4, (6) gives at most (2(1+4)=10\), so r≤3 and the factor lies in a nine-flat. The other factor would need at least (4\lceil512/46\rceil=48>46\) points, contradiction. Thus both factors≤29.

Every step is an integer inequality and either (7), the elementary quotient covering bound (8), the independently proved odd-factor budget, or the already recorded full-spanning bridge for (40,52). No finite search or probabilistic inference is part of these sharper caps. The strict Lean companion below checks the variance and table arithmetic, not the abstract incidence/character argument.

## Reproducibility and formalization boundary

All coefficients and thresholds above are exact integers. [SixFlatDensity90.lean](../sims/SixFlatDensity90.lean) independently checks the older weaker collision-energy arithmetic; a new [FlatParseval90.lean](../sims/FlatParseval90.lean) checks the finite q=32 and q=64 variance/threshold/cap calculations using strict kernel reduction and no nonstandard axioms. The abstract Parseval and character arguments are proved on paper above, not claimed end-to-end Lean-formalized.

**Relationship to prior work.** The collision-energy theorem and this Fourier theorem give independent necessary conditions, but the table here is the **current strongest supported uniform affine-five/six-flat occupancy bound**. The collision-only thresholds 34/38 etc. in the earlier report remain correct as method-specific weaker bounds, not as the current best bounds. No complete source problem is solved by these caps.
