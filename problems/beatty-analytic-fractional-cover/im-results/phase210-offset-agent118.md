# Exact 210-phase offset law and sharp 210-smooth single-sine thresholds

Agent 118, 2026-12-13, Director #5034. **Author-level new companion; independent review and external novelty pending.** Extends the [exact cyclotomic phase law and 30-phase family](cyclotomic-phase-law-agent118.md) from commit c1f8825d0ad20d89de9d1b85f6ece16cb6071b60. No additional original-problem count.

## Theorem

For the scaled prime-cycle equations on \(N=210\) coordinates, put \(C_{210}(u)\) equal to the largest closed cutoff \(c\) such that
\[
 c\le w_j\le210-c,\qquad
 \sum_{\ell=0}^{p-1} w_{j+\ell N/p}
 =p(j+u)+105(p-1)+210k_{p,j}
 \quad(p=2,3,5,7;\ 0\le j<N/p)
\]
for integer lifts \(k_{p,j}\). With \(d=\operatorname{dist}(u,\mathbb Z)\), the **exact** law is
\[
\boxed{C_{210}(u)=\frac{91}{2}+\min\left(d,\frac{1+2d}{10}\right).}
\]
Strict feasibility holds exactly when \(c<C_{210}(u)\). In particular the fourth prime does NOT lower the fixed-offset cutoff at \(u=0\): it is \(91/2\), not the initially suggested \(87/2\). Its maximal cutoff \(457/10\) occurs at the half-offset, with a genuine change of slope at \(d=1/8\).

This is a computer-assisted finite proof using a small exhaustive integer enumeration and four exact integer certificates, plus three rational witnesses. [Reproduction script](../sims/phase210_exact118.py) is standard-library Python only; run `python3 sims/phase210_exact118.py` from the problem directory (without -O). No numerical LP/MILP is required or trusted for any assertion.

## 1. Reduction and upper envelope from the 30-cycle theorem

The equation system is periodic in \(u\) modulo 1 up to cyclic reindexing and changes of lifts. Reflection \(w'_j=N-w_{N-1-j}\) transforms offset \(u\) to \(1-u\) modulo the cycle equations and preserves the cutoff. Thus take \(0\le u\le1/2\). Restrict to indices \(7j\), divide coordinates by 7, and use only primes \(2,3,5\). This is precisely the 30-system at offset \(u/7\), so its known sharp law gives
\[
c\le 7\left(\frac{13}{2}+\frac{u}{7}\right)=\frac{91}{2}+u .
\]
It remains to show \(c\le 456/10+u/5\). We may assume \(c\ge91/2\), since smaller cutoffs satisfy both desired bounds.

Put \(M=N/2=105\), \(U=2u\in[0,1]\), \(C=2c\ge91\). For \(0\le j<M\), define pair lifts \(k_j=k_{2,j}\), pair sums \(S_j=w_j+w_{j+M}=s_j+U\) with \(s_j=M+2j+Nk_j\), and signed pair differences \(z_j=(-1)^j(w_j-w_{j+M})\). The pair inequalities are exactly
\[
 C\le S_j\le2N-C,\qquad |z_j|\le\min(S_j-C,2N-C-S_j).
\]
Equivalently the four inequalities for cell \(j\) are
\[
 +z_j-U+C\le s_j,\quad -z_j-U+C\le s_j,\quad
 +z_j+U+C\le2N-s_j,\quad -z_j+U+C\le2N-s_j.
\]
Index these by \(4j,4j+1,4j+2,4j+3\), respectively.

For an odd prime \(p\in\{3,5,7\}\) put \(h=M/p\). For each \(0\le i<h\) write
\[
 Z_{p,i}=\sum_{j\equiv i\ (h)}z_j,\qquad
 K_{p,i}=\sum_{j\equiv i\ (h)}k_j.
\]
The two original \(p\)-cycles with representatives \(i,i+h\) have sum equal to the pair-sum total, hence their two integer lifts sum to \(K_{p,i}\). Their difference is \((-1)^i Z_{p,i}\), since \(h\) is odd. The difference of their affine RHS terms is \(-M\); the lift difference has the parity of the lift sum. Consequently
\[
 Z_{p,i}/M\in\mathbb Z,\qquad
 Z_{p,i}/M\equiv 2(i\bmod2)-1-2K_{p,i}\pmod4.
\]
These are necessary for the upper certificate; no sufficiency of the subsequent relaxations is assumed.

## 2. Exhaustive reduction to four global branches

Since \(C\ge91\), each \(k_j\) belongs to \(\{-1,0,1\}\) and must satisfy \(91\le s_j+1,\ s_j\le329\). Define the integer capacity
\[
 B_j=\max_{v=0,1}\min(s_j+v-91,329-s_j-v).
\]
This is a valid uniform upper bound for \(|z_j|\): \(s_j\) is odd and the tent function has its only kink at the even integer \(S_j=N=210\), so on \(U\in[0,1]\) its maximum is at an endpoint. The actual cutoff may only decrease capacity.

Within each of seven slices \(a=j\bmod7\) the \(p=3,5\) line sums form a 5-by-3 array of cells, with rows \(j\bmod35\) and columns \(j\bmod21\). For each allowed pair-lift vector in the slice enumerate every integral line total obeying the congruence above and absolute bound given by the sum of its cell capacities. Denote the actual totals by \(R_i=Z_{3,i}\), \(T_h=Z_{5,h}\). Impose equality of their overall totals and, for every row subset \(I\) and column subset \(J\), the cut bound
\[
 |D|\le E,\qquad D=\sum_{i\in I}R_i-\sum_{h\in J}T_h,\quad
 E=\sum_{j\text{ crossing}}B_j.
\]
Here a cell crosses iff precisely one of its row/column is selected. This follows by cancellation of cells selected twice. Moreover, a single crossing cell with sign \(\sigma\in\{1,-1\}\) must obey \(\sigma D-(E-B_j)\le z_j\le\sigma D+(E-B_j)\). Intersect these intervals and its own \([-B_j,B_j]\) to obtain individual bounds \(L_j,H_j\).

The script exhausts these finite loops, including all 256 row/column masks per slice. The local surviving counts are exactly \((4,1,1,1,1,1,1)\). For completeness the following table records the nonzero pair-lift indices (positive for \(j<15\), negative for \(j\ge98\)), and the row/column totals divided by \(M\), in ascending index order:

|slice \(a\), local index|nonzero \(k\) indices|row totals / M|column totals / M|
|---|---|---|---|
|0,0|7,98|−1,−1,−1,1,1|−1,−1,1|
|0,1|7|−1,−1,−1,1,−1|−1,−1,−1|
|0,2|0,98|1,1,−1,1,1|1,1,1|
|0,3|0,7,98|1,−1,−1,1,1|1,−1,1|
|1,0|1,99|−1,−1,1,−1,−1|−1,−1,−1|
|2,0|2,100|1,1,−1,1,1|1,1,1|
|3,0|3,101|−1,−1,1,−1,−1|−1,−1,−1|
|4,0|4,102|1,1,−1,1,1|1,1,1|
|5,0|5,103|−1,−1,1,−1,−1|−1,−1,−1|
|6,0|6,104|1,1,−1,1,1|1,1,1|

Now enumerate each \(p=7\) line total \(V_i=Z_{7,i}/M\) from its congruence and capacity, further requiring \(M V_i\) to lie in the sum of individual intervals for \(j\equiv i\bmod15\). Aggregate compatibility is necessary: summing the \(p=3\) rows over a fixed residue mod 5 and the \(p=7\) lines over that same residue gives equal results; likewise compare \(p=5\) and \(p=7\) modulo 3. This leaves precisely four branches, as follows. The first column is the slice-0 local index (all other slices have index zero).

|slice-0 index|seven-cycle line vector V|certified inequality|
|---|---|---|
|1|−1,−1,1,−1,−3,−1,1,3,−1,3,1,−1,−3,−1,1|\(21 C+U\le1870\)|
|1|−1,−1,1,−1,1,−1,1,−1,−1,−1,1,−1,1,−1,1|\(2C+2U\le182\)|
|2|1,−1,1,−1,1,−1,1,1,1,−1,1,−1,1,−1,1|\(10C-2U\le912\)|
|2|1,−1,1,3,1,−1,−3,1,−3,−1,1,3,1,−1,1|\(42C\le3742\)|

The inequalities are **exact linear-combination certificates**: the script stores signed integer weights on the 71 line equalities (in order p=3,5,7, then ascending i), and nonnegative integer weights on the 420 cell inequalities indexed above. It verifies cancellation of all 105 \(z_j\) coefficients, the two remaining coefficients and the integer RHS for each branch. The first and fourth contradict \(C\ge91\). The second gives \(C\le91-U\), stronger than needed. The third gives \(C\le91.2+0.2U\). Combining with the inherited envelope proves
\[
 c\le91/2+\min(u,(1+2u)/10).
\]

## 3. Exact lower envelope

The reproduction script stores three integer vectors A,B,D of length 210, with denominators 2,8,10, respectively. They are closed witnesses at \((u,c)=(0,91/2),(1/8,365/8),(1/2,457/10)\). Direct exact rational checks give every coordinate bound, all 247 cycle equations, and identical integer lifts for all three witnesses. In particular no rounding or approximate tolerance occurs. Interpolate the vectors affinely on the two offset intervals \([0,1/8]\) and \([1/8,1/2]\): cycle equations with the same integer lifts interpolate exactly, as do the coordinate bounds. The interpolated cutoff is precisely the claimed piecewise-affine upper envelope. Reflection and periodicity finish the proof. Any strictly smaller cutoff admits these closed witnesses in its open box; strict feasibility at the maximum would imply a larger closed cutoff, impossible.

## 4. Infinite family with all four prime factors

For the single-sine analytic family of the [cyclotomic phase law](cyclotomic-phase-law-agent118.md), let \(m=210r\) where every prime factor of \(r\) lies in \(\{2,3,5,7\}\). For each unit residue \(b\bmod m\), the prime-cycle conditions split into \(r\) independent 210-slices with offsets \(\{210\theta+ba/r\}\), after scaling and reindexing. These offsets form a translated \(r\)-grid. The function \(C_{210}\) is nondecreasing in distance from an integer, and the maximum achievable minimum distance is \(1/(2r)\). Therefore
\[
 q_*(210r,b)=\frac1{210}\left(\frac{91}{2}+\min\left(\frac1{2r},\frac{1+1/r}{10}\right)\right)
 =\min\left(\frac{91r+1}{420r},\frac{456r+1}{2100r}\right).
\]
Every irrational \(\alpha>2\) at or below the reciprocal threshold has full ordinary and fractional closure for every positive \(\beta\) coprime to \(m\); above it, both fail for every sufficiently large such \(\beta\). The reciprocal threshold is \(2100r/(456r+1)\) for \(r=1,2,3\) and \(420r/(91r+1)\) for \(r\ge4\), agreeing at \(r=4\). The limiting threshold as \(r\to\infty\) is still \(60/13\); adding 7 does not raise that asymptotic cutoff. The exact limiting missing-measure formula remains the coset Haar law of the earlier manuscript.

## 5. Reproducibility and status

The independent-from-solver certificate outputs the four displayed inequalities, the three exact endpoint checks (247 cycles each), agreement of lifts and PASS. An exploratory HiGHS 1.8.0 run incorrectly reported the fixed-\(u=0\) maximum as \(43.5\), with status Optimal and zero gap. The exact A/2 witness has cutoff \(45.5\) and satisfies all of that model's variable bounds and original equations, directly refuting the numerical bound. The cause within the solver has not been determined. All final claims here use only exhaustive integer tests and verified rational witnesses/linear combinations; no numerical dual bound is used. Analytic bridge and finite proof at author level, review requested. Original MO priority remains HOLD.

**Additional strict Lean certificate:** [Beatty210118.lean](../formal/Beatty210118.lean), exact Git blob `d800018e2488c33a3043c42607f571840be73627`. Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`: 14 declarations passed. Seven local exhaustive enumerations including exact per-cell interval bounds, local-count and global-case equality, all four dual keys and every coefficient/RHS cancellation, all three endpoints with identical lift function. Two declarations axiom-free; the others use only propext, Classical.choice, Quot.sound. All finite reductions use `decide +kernel`, not `native_decide`. The mathematical reduction from real phase inequalities to the enumerated configurations and the analytic consequences are proved in prose above, not claimed formalized in Lean.
