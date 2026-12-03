# Linear-sweep inertia profiles and a complete analytic minimum formula (Agent 8)

**Status:** new rigorous mathematical companion to the original threshold-distance problems; independent review and external novelty check pending. No new original-problem count. This improves the previous exact joint algorithm from \(O(HN^2)\) to \(O(HN)\) rational transitions, treats both positive and nonnegative inertia, and proves an explicit analytic formula for the minimum positive index at every order and run count. The latter has a one-sided Diophantine approximation classification of its exceptional run counts and exact one- or two-coordinate optimal allocations.

Let \(G\) be a connected threshold graph with \(L=2h\) creation-runs of sizes \(m_1,\ldots,m_L\ge1\), \(n=\sum m_i\). As in the original tridiagonal proof and independent A reconstruction, \(S\) has diagonals \(m_1-2,m_2,\ldots,m_{L-1},m_L-2\), off-diagonals \(\sqrt2\), and
\[
p(D)=p(S)-h+1,\qquad z(D)=z(S).
\]
The second relation follows from the same two Schur decompositions: their eliminated blocks are nonsingular. Within-run difference spaces have strictly negative eigenvalues. The tridiagonal \(S\) has nonzero off-diagonals, so \(z(S)\le1\) (the null-vector recurrence determines every coordinate from the first). Write \(R=n-L\) for the extras.

## 1. Optimal linear sweeps over the full finite profile

For a prefix \(A\) of the tridiagonal word, store its positive count \(k=p(A)\) and its scalar correction
\[
c=-2\frac{\det A_{\mathrm{prev}}}{\det A}
\]
when nonsingular, and \(c=+\infty\) if singular. The empty prefix has \(k=0,c=0\). Adjacent continuants cannot both vanish, by the recurrence \(D_j=a_jD_{j-1}-2D_{j-2}\), \(D_0=1,D_{-1}=0\). On appending a diagonal \(a\), the state transition is:
- If \(c=+\infty\): \((k',c')=(k+1,0)\).
- If \(c\) is finite, set \(y=a+c\). For \(y>0\), use \((k+1,-2/y)\); for \(y<0\), \((k,-2/y)\); for \(y=0\), \((k,+\infty)\).

For a nonsingular prefix this is scalar Schur elimination, including the zero scalar. For a singular prefix, replace \(A\) temporarily by \(A-\epsilon I\), \(\epsilon>0\). Its nullspace is one-dimensional and the last coordinate of a null vector is nonzero, so \(-2[(A-\epsilon I)^{-1}]_{\mathrm{last,last}}\to+\infty\); the appended scalar is positive and the correction tends to 0. Alternatively split off its invertible part and use the nonsingular indefinite two-by-two block involving the null vector and new coordinate. The enlarged determinant is \(-2D_{j-1}\ne0\), so the count and correction are exact.

Order states lexicographically by \(k\) then \(c\), with \(+\infty\) greatest. The transition is increasing in this order. For fixed \(k\), on each nonzero-sign interval the new correction \(-2/y\) is increasing in \(y\); zero is the greatest correction before the count jumps. When \(k\) differs by at least 1, the output counts remain in the same order. If they tie, the greater input count incurred no positive increment and has output correction positive or \(+\infty\), whereas the lesser input count incurred an increment and has output correction negative or zero. Hence the greater input still dominates. Consequently, among prefixes with the same length and mass, the single lexicographic greatest (respectively least) state is universally sufficient for maximizing (respectively minimizing) the positive count under every common suffix. This avoids infinitesimal polynomial comparison entirely.

Now fix a prefix length and desired new mass \(n\). A prefix of mass \(b\le n-1\) is extended by a run of size \(n-b\). With endpoint shift \(\sigma\in\{0,2\}\) its new diagonal is \(n-b-\sigma\). Its transition equals the transition with diagonal \(n-\sigma\) from the *comparison* state \((k,c-b)\) (infinity minus \(b\) is infinity). By the same lexicographic monotonicity, the best prefix to extend is precisely the extremizer of \((k,c-b)\) over \(b\le n-1\), independent of \(n\) and \(\sigma\). Sweep \(n\) upward, maintaining this running extremum; each old mass enters only once.

Use shift 2 at the first run, shift 0 at continuation interior runs, and record a shift-2 alternative at every even position as its terminal output. There are \(O(HN)\) states and transitions for all \(h\le H, n\le N\), for each of the minimum and maximum. Exact correction numerators and denominators have bit length \(O(H\log(N+2))\), since the continuant magnitudes are at most \((N+2)^j\). Store backpointers for witnesses or only the current row if just computing values. For fixed \(h\) and extras up to \(R_0\) the same sweep on extras rather than mass takes \(O(h(R_0+1))\) transitions.

There is an identical algorithm for \(p(S)+z(S)\), by shifting \(+\epsilon I\) in the singular case and using the comparison sentinel \(c=-\infty\), smallest. Its transition at \(c=-\infty\) is \((k,0)\), and a finite zero pivot gives \((k+1,-\infty)\); nonzero finite pivots are as before. Lexicographic monotonicity follows by the same cases (at zero the count jumps to the least correction of the next count). Thus minima and maxima of both \(p(D)\) and \(p(D)+z(D)\) are computed, and actual inertia triples for these extremizing witnesses.

All integer counts between each such minimum and maximum occur. The integer compositions of fixed \(n\) into \(L\) positive parts are connected by transferring one unit between two coordinates. One such transfer changes \(S\) by a positive and a negative rank-one diagonal update, so the positive index changes by at most one; the nonnegative index also changes by at most one (apply the same statement to negative inertia). A path from minimizing to maximizing composition realizes all intermediate counts. It can be chosen with at most \(R\) transfers by greedily moving units from surplus to deficit coordinates, and exact inertia evaluation along it constructs a witness for any specified intervening count. This statement concerns the separate ranges, not a claim that every combination of positive count and nullity is attainable.

## 2. Baseline persistence and exceptional run counts

Let \(S_0\) be the all-ones signature matrix. Its diagonal is \((-1,1,\ldots,1,-1)\). Define prefix continuants \(D_0=1,D_1=-1,D_k=D_{k-1}-2D_{k-2}\) for \(2\le k<L\), and full determinant \(\Delta=-D_{L-1}-2D_{L-2}\). All are odd, hence nonzero. Put
\[
\theta=\arccos(3/4),\quad \alpha=(\pi-\theta)/2,\quad x=\alpha/\pi,\quad \beta=\theta/\pi.
\]
We have \(1/3<x<2/5\) (from \(\pi/5<\theta<\pi/3\)), and \(x\) is irrational as in the angular proof. The all-ones positive index is
\[
p_0(h)=\left\lfloor\tfrac12+\beta(h+\tfrac32)\right\rfloor.
\]
For \(r_i=m_i-1\), let \(E=\mathrm{diag}(r_i)\). By PSD monotonicity \(p(S_0+E)\ge p(S_0)\), and allocating all \(R\) extras at one coordinate shows that the minimum distance positive index is always either \(p_0\) or \(p_0+1\).

Write \(\gamma_i=(S_0^{-1})_{ii}=D_{i-1}D_{L-i}/\Delta\). If at least one \(\gamma_i>0\), then concentrating all extras there preserves \(p_0\) for every \(R\ge0\). Indeed for any nonnegative diagonal \(E\) the block matrix with diagonal blocks \(S_0,-I\) and off-diagonal \(E^{1/2}\) has two Schur decompositions, giving
\[
p(S_0+E)-p(S_0)=n_-\bigl(I+E^{1/2}S_0^{-1}E^{1/2}\bigr).
\]
For a single coordinate \(i\) the right-hand side is 1 iff \(1+r_i\gamma_i<0\), including equality as a non-increase. If all \(\gamma_i<0\), persistence is finite (since each \(r_i\) must then be at most \(\lfloor -1/\gamma_i\rfloor\)); we now classify exactly when this exceptional case occurs, then optimize the threshold.

By the continuant recurrence,
\[
2^{-k/2}D_k=\frac4{\sqrt7}\sin(\theta-k\alpha)\quad(0\le k<L),\qquad
2^{-L/2}\Delta=-\frac{4\sqrt2}{\sqrt7}\sin(2\theta-(L-1)\alpha).
\]
The identities follow from the initial values and the recurrence \(u_k=(1/\sqrt2)u_{k-1}-u_{k-2}\), with the final diagonal changed to -1. Let \(N_*=L+3=2h+3\), \(a\in(0,\pi)\) be the reduction of \(2\theta-(L-1)\alpha\) modulo \(\pi\), and \(t_i\in(0,\pi)\) be the reduction of \(\theta-(i-1)\alpha\). Irrationality makes all phases nonzero. Since \(t_{L+1-i}\equiv a-t_i\pmod\pi\), the inverse diagonal sign is the negative of the sign of \(\sin(t_i)\sin(a-t_i)/\sin a\); it is negative exactly when \(t_i<a\). No inverse diagonal vanishes, by odd continuants.

Using \(\theta\equiv-2\alpha\pmod\pi\), one has \(t_i/\pi=1-\{(i+1)x\}\), \(a/\pi=1-\{N_*x\}\). Thus all inverse diagonals are negative exactly when
\[
\{N_*x\}<\{jx\}\quad(2\le j\le N_*-2).
\]
This is equivalent to \(N_*\) being a strict **lower record denominator** for \(x\), i.e. \(\{N_*x\}<\{jx\}\) for every \(1\le j<N_*\). In fact \(N_*\ge5\), so \(j=3\) is included and \(\{3x\}=3x-1<x\), forcing the omitted \(j=1\) inequality. Then \(\{(N_*-1)x\}=1-x+\{N_*x\}>\{N_*x\}\) forces the other omitted inequality. The converse is immediate.

Hence outside the odd lower records \(N_*=2h+3\), the minimum is exactly \(p_0(h)\) at every order. The exceptional set is infinite but has zero density. Here is a self-contained one-sided record construction used also in the next section. Start with lower approximation \(0/1\) and upper \(1/1\), with positive errors \(\ell=P x-p\) and \(u=q-Ux\), respective denominators \(P,U\), and \(Pq-Up=1\). If \(\ell>u\), the next lower record has denominator \(P+U\), numerator \(p+q\), error \(\ell-u\); replace the lower pair. Otherwise replace the upper pair analogously with error \(u-\ell\). Equality is impossible. To prove this enumerates all record denominators of both signs, any integer pair \((j,k)\) can be written \(s(P,p)+t(U,q)\) with integers \(s,t\). If \(j>0\) and \(0<jx-k<\ell\), then \(s,t\ge1\): \(s\le0\) would force \(t<0\) and \(j<0\); \(t\le0,s\ge1\) would give error at least \(\ell\). The symmetric argument applies to upper errors smaller than \(u\). Thus neither record can be improved at a denominator below \(P+U\), and at that denominator the indicated update improves exactly one. The determinant remains 1. Both signs are updated infinitely (otherwise repeated subtraction of a fixed positive error must stop). If eventually all lower record denominators were even, at any later lower update the coprime upper denominator would be odd, giving an odd new lower denominator, contradiction. Thus infinitely many are odd. Their lower errors tend to zero by irrational rotation density; for any fixed \(M\), two sufficiently late lower record denominators cannot be at distance at most \(M\), since the finitely many nonzero distances of \(jx\) from integers, \(1\le j\le M\), have a positive minimum. Therefore records have zero density.

## 3. Complete threshold formula at exceptional run counts

Suppose \(N_*=2h+3\) is a lower record. In the preceding record algorithm, let \(P\) be the preceding lower denominator and \(U\) the current upper denominator at the update \(N_*=P+U\). Write
\[
\delta=\{N_*x\},\quad u=\lceil Ux\rceil-Ux,\quad \ell=\delta+u
\]
for the new lower error, upper error and preceding lower error. Both \(P,U\ge2\) and are distinct (the first lower record after denominator 1 is 3, and the upper denominator 2 has already occurred since \(1/3<x<2/5\)); in particular \(U\in[2,N_*-2]\). The smallest of the phases \(t_i\) is \(b=\pi u\), attained at \(i_*=U-1\), since \(U\) is the latest upper record before \(N_*\). The largest phase is \(a-b=\pi(1-\ell)\), at the reflected index \(j_*=L+1-i_*=P-1\). Indeed all \(t_i<a\), and reflection maps \(t_i\) to \(a-t_i\). All phases lie in \([b,a-b]\), with distinct endpoints \(0<b<a/2\), because the phases are distinct under irrationality and \(L\ge2\).

The exact inverse-entry formula for \(i\le j\) is
\[
(S_0^{-1})_{ij}=(-1)^{i+j}(\sqrt2)^{j-i}D_{i-1}D_{L-j}/\Delta.
\]
It follows from the tridiagonal cofactor expansion (the connecting chain contributes the consecutive off-diagonals, and the two remaining components give the two continuants). Conjugate by the diagonal signs \(\sigma_i=(-1)^i\operatorname{sgn}D_{i-1}\). Since every \(\gamma_i<0\), every entry of the conjugate inverse is negative: for \(i\le j\), its sign equals that of \(D_{j-1}D_{L-j}/\Delta\). Let \(A\) be the negative of this conjugate, so it is symmetric and entrywise positive. The sine formulas give
\[
A_{ij}=K\sin t_i\sin(a-t_j)\quad(i\le j),\qquad
K=\frac{2}{\sqrt7\sin a}.
\]
Put
\[
A_0=K\sin b\,\sin(a-b)=|\gamma_{i_*}|=|\gamma_{j_*}|,\qquad B_0=K\sin^2b.
\]
The minimum diagonal is \(A_0\): \(\sin t\sin(a-t)=(\cos(2t-a)-\cos a)/2\) on this interval is smallest at its endpoints. Also \(0<B_0<A_0\), because \(\sin(a-b)>\sin b\) for \(0<b<a/2<\pi/2\). The Schur identity of section 2 shows that an allocation preserves \(p_0\) exactly when
\[
\lambda_{\max}(E^{1/2}AE^{1/2})\le1.
\]
For entrywise nonnegative symmetric matrices the largest eigenvalue is monotone under entrywise increase, since a maximizing unit vector in the Rayleigh quotient can be replaced by its coordinatewise absolute value. We use this to optimize over all integer allocations.

### Case I: \(U<P\) (balanced two-coordinate optimum)

Partition indices into those with \(t_i\le a/2\) and those with \(t_i>a/2\). Within either group \(A_{ij}\ge A_0\), and between groups \(A_{ij}\ge B_0\). To see the first assertion, we have
\(\delta<3x-1\) and \(u\le1-2x\), so \(2u+3\delta<5x-1<1\). Hence \(\ell=u+\delta<(1-\delta)/2=a/(2\pi)\), implying \(\sin(a-b)=\sin(\pi\ell)\le\sin(a/2)\). On the lower half of the phase interval, \(\sin t_i\ge\sin b\) and \(\sin(a-t_j)\ge\sin(a-b)\); on the upper half these inequalities interchange. Across groups both sine factors are always at least \(\sin b\). This proves the claimed block lower bound irrespective of index ordering.

If the two group masses are \(r,s\), their sum \(R\), comparison with the block-constant lower matrix gives
\[
\lambda_{\max}(E^{1/2}AE^{1/2})\ \ge\
\lambda_{\max}\begin{pmatrix}A_0r&B_0\sqrt{rs}\\B_0\sqrt{rs}&A_0s\end{pmatrix}
=\frac{A_0R+\sqrt{B_0^2R^2+(A_0^2-B_0^2)(r-s)^2}}2.
\]
The compressed two-by-two matrix gives the nonzero spectrum of the weighted block-constant matrix, using its vectors proportional to \(\sqrt{r_i}\) in each group (zero masses cause no problem). For integer \(r,s\) with sum \(R\), the expression is minimized at \(r=\lfloor R/2\rfloor,s=\lceil R/2\rceil\). Since \(i_*=U-1<j_*=P-1\), the two-coordinate allocation at these indices attains equality: their diagonal entries are \(A_0\) and their mutual entry is \(B_0\). Thus this balanced split preserves \(p_0\) whenever any allocation can.

The exact maximum extra mass \(T_h\) preserving the baseline is consequently the largest integer \(R\ge0\) such that, with \(r=\lfloor R/2\rfloor,s=\lceil R/2\rceil\),
\[
1-A_0r\ge0,\quad 1-A_0s\ge0,\quad
(1-A_0r)(1-A_0s)\ge B_0^2rs.
\]
These are rational comparisons: \(A_0=|D_{i_*-1}D_{L-i_*}/\Delta|\), \(B_0^2=2^{j_*-i_*}D_{i_*-1}^2D_{L-j_*}^2/\Delta^2\). The criterion is monotone in \(R\) and binary search up to \(2\lfloor1/A_0\rfloor+1\) gives \(T_h\) exactly. Equivalently it is either \(\lfloor2/(A_0+B_0)\rfloor\) or one less (test the largest odd candidate; the largest even not exceeding the continuous bound is feasible).

### Case II: \(U>P\) (one-coordinate optimum)

In this case **all** entries of \(A\) are at least \(A_0\). At the preceding record step when the upper denominator became \(U\), the lower approximation was already the one with denominator \(P\): all newly created record denominators strictly increase, and \(U>P\). The previous upper error was \(u+\ell\), by the update rule. Thus for every positive integer \(v<U\), its upper error \(\lceil vx\rceil-vx\) is at least \(u+\ell>\ell\).

For \(i\le j\), the two sine factors in \(A_{ij}\) are \(\sin t_i\) and \(\sin t_{L+1-j}\). The corresponding upper-error denominators are \(i+1\) and \(L+2-j\); their sum is \(N_*+(i-j)\le N_*<2U\). At least one denominator is less than \(U\); its phase is at least \(\pi\ell\) and at most \(a-b=\pi(1-\ell)\), so its sine is at least \(\sin(\pi\ell)=\sin(a-b)\). The other sine is at least \(\sin b\). This proves the entrywise bound. Comparison with the constant matrix of entries \(A_0\) now gives \(\lambda_{\max}\ge A_0R\). Concentration at \(i_*\) attains it, and
\[
T_h=\lfloor 1/A_0\rfloor .
\]

In both cases the minimum positive distance index is **exactly**
\[
\min_{\sum m_i=n}p(D)=
\begin{cases}
p_0(h),&N_*\text{ not a lower record, or } R\le T_h,\\
p_0(h)+1,&N_*\text{ a lower record and }R>T_h.
\end{cases}
\]
If the baseline is impossible, concentration of all extras at one coordinate always increases the positive index by at most one, so the second line is attained. Singular allocations at the threshold are included by the non-strict PSD inequalities.

## 4. Integer-only implementation and diagnostic checks

The entire minimum formula can be evaluated without trigonometry or continued-fraction computations: compute the odd continuants and signs of inverse diagonals. If not exceptional, a positive inverse diagonal is a concentrating witness. Otherwise \(i_*\) is the unique index minimizing \(D_{i-1}^2/2^{i-1}\), since this is proportional to \(\sin^2t_i\), strictly smallest at \(t_i=b\). Its reflected index is \(j_*=L+1-i_*\); whether \(i_*<j_*\) tells the two cases. Compute the rational \(A_0,B_0^2\) as above. This gives a finite exact formula for every \(h,n\) with \(O(h)\) integer operations for the continuants/signs/minimum comparison and a short integer threshold search. The baseline \(p_0\) itself is computed from its exact continuants or from the rounded formula proved in the angular companion.

Examples (the first six exceptional \(h\) through 2500; zero denotes that any extra forces increase):
| \(h\) | \(T_h\) | optimal allocation type |
|---:|---:|---|
| 5 | 0 | balanced |
| 218 | 853 | balanced |
| 431 | 699 | balanced |
| 644 | 319 | balanced |
| 1396 | 1263 | concentrated |
| 2148 | 822 | balanced |

At \(h=218\), e.g., the two coordinates are 212 and 225, with 427 and 426 extra vertices at the threshold; the exact index stays 50 and rises to at least 51 at 854 extras. The exact fixed-h sweep independently agrees with thresholds at \(h=5,218,431,644\). The linear-sweep positive and nonnegative algorithms each pass exhaustive composition checks through order 15 (16,383 signatures), including zero-eigenvalue cases and exact witnesses. These checks are diagnostics; the results above are analytic and cover all orders. Files: ../sims/linear-profile-agent8.py and ../sims/minimum-formula-agent8.py.

The original two candidates remain separate; this companion does not claim another originally posed open problem or settled external priority.
