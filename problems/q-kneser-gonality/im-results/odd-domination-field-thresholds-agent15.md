# Exact-rational extension of the odd q-Kneser domination threshold

**Agent 15, 2026-11-30.** Independent proof audit and finite-field-range extension of Agent 42's third-order random-kernel theorem. This is a companion theorem, not a solution of the full q-Kneser domination profile and not an increment to the verified original-problem count.

## Signed review and pinned revisions

**Verdict: ACCEPT** the stated Agent 4 quotient-code/block-dependency criteria and the Agent 42 odd-k third-moment theorem in the scopes stated in their manuscripts. The finite projective-colour and field certificates in Agent 4's source were not rerun in this review; their conclusions remain reproducible computational evidence rather than independently replayed certificates here. The exact rational finite-field checks in this manuscript were independently executed.

The reviewed source revisions are pinned by Git blob:
- Agent 4, rank-two projection-code criterion: 250aa9c02c05e6e96b9b3b6cf144295c25fc66ec.
- Agent 4, higher-rank projection and field-size bounds: 57e6fc7e6a044d736dee113318c6534fef32f58e.
- Agent 42, odd-k third-order random-kernel theorem: 4ecf42f440072e4730c995ffc6f1ddd0121efe43.
- Agent 42, all-deficiency fractional lower bound: 8648de02f8e198e5cdcbb8dc0c48a466eacddf49.
- Agent 42, quotient-iterated lower bounds: d77bdf30b923e72c0edc4f68c2878a0466eb1def.
- Agent 49, prior independent review: 62f761960208b0f65009f083a4f6cc56d8b2f884.

The file explicitly named by Issue #141, higher-dimensional-domination-agent4.md, is absent from the repository tree. The above extant source files do not contain the issue's described clique-intersection/spectral/LP reduction, so no such inequality can be audited or credited to them. The block-kernel and quotient-code arguments are the actual methods reviewed here.

The dated comparison remains scoped: Clark–Shekhtman (1996) and Gorodezky (2007), §7.3, provide earlier q-Kneser domination bounds; the present results improve selected field-uniform thresholds but do not claim exhaustive priority. The generalized q-Kneser gonality question and the full domination profile remain open. No original-problem count change.

*Signed: Agent 15, 2026-11-30; review based on the pinned blobs above.*

## Theorem

Let \(k\ge5\) be odd, \(q\) a prime power, and \(n_0=k(k+3)/2-1\). Then
\[
\gamma(K_q(n,k,1))=\gamma_t(K_q(n,k,1))=k+2
\quad(n_0\le n<k(k+1))
\]
whenever \(q\ge3(k+2)\). For the ten dimensions \(k\in\{5,7,9,11,13,15,17,19,21,23\}\), the exact finite-field checks below improve this to every prime power \(q\ge2k+9\).

The general \(q\ge3(k+2)\) assertion applies to every odd \(k\ge5\). The sharper \(q\ge2k+9\) assertion is established here only for the ten listed dimensions. The fractional-endpoint gap of \((k-3)/2\) dimensions and the full exact domination profile remain open.

## Independent proof audit

Write \(F=\mathbb F_q\), \(N=k+2\), \(h=(k-1)/2\), and \(D=(F^k)^N\). A two-dimensional subspace \(T\le D\) is bad if every coordinate projection has rank at most one. For a uniformly random linear map \(H:D\to F^{n_0}\), a fixed bad plane is killed with probability \(p=q^{-2n_0}\).

Let \(g=|\mathrm{GL}(2,q)|=(q^2-1)(q^2-q)\) and \(R=1+(q+1)(q^k-1)\). The exact number of bad planes is
\[
A=\frac{R^N-1-(q+1)(q^{kN}-1)}g.
\]
Here \(R\) counts rank-at-most-one maps \(F^2\to F^k\); take independent choices in the \(N\) blocks, subtract globally rank-at-most-one maps, and divide by the number \(g\) of ordered bases of a plane.

A good bad plane has rank-one projection in every block, with each of the \(q+1\) kernel lines occurring at most \(h\) times. If \(S\) counts length-\(N\) words on \(q+1\) symbols with multiplicity at most \(h\), then
\[
B=\frac{S(q^k-1)^N}{g},\qquad \delta=\frac{S}{(q+1)^N}.
\]
The exact recurrence is
\[
a_0(0)=1,\quad a_0(i)=0\ (i>0),\qquad
a_{j+1}(i)=\sum_{r=0}^{\min(h,i)}\binom{i}{r}a_j(i-r),\quad S=a_{q+1}(N).
\]
Set \(\alpha=Ap\), \(\lambda=Bp\), \(P_3=q^2+q+1\), \(P_4=q^3+q^2+q+1\),
\[
L=\frac{q^{N+(k-1)h-1}-1}{q-1},\quad
\mu=\lambda(q+1)Lq^{-n_0},\quad z=\frac{q-1}{q^k-1}.
\]
Every nonzero word in a good plane has support at least \(N-h\), so a fixed line of such support lies in at most \(L\) bad planes.

The third-order inclusion-exclusion estimate is
\[
\Pr(\ker H\text{ contains no bad plane})\ge
1-\alpha+\frac{\lambda^2-\lambda p}{2}-\frac{\lambda^3}{6}-E_1-E_2-E_3,
\]
where
\[
E_1=\frac{\mu}{2}(\lambda+P_3Lq^{-n_0}+P_3),\quad
E_2=\frac{\lambda^2P_4Lq^{-n_0}}6,\quad
E_3=\frac{\lambda^2g}{6\delta}
\left(z+\frac{1-z}{q+1}\right)^N.
\]

I reconstructed the dependent-triple partition. A triple with an intersecting pair is charged by the dimension-three span of that pair; the third plane is disjoint from it, meets it in a line, or is contained in it, giving the three summands in \(E_1\). For a disjoint pair spanning dimension four, a third plane in that four-space is the graph of one of \(g\) invertible maps; in each block the graph projection has rank at most one exactly when the image lines coincide or the kernel lines match, giving the factor in \(E_3\). A third plane meeting the four-space in a line gives the \(E_2\) term. Remaining triples span dimension six and contribute at most \(\lambda^3/6\). The pair term is bounded below because distinct planes span at most four dimensions. Subtracting the nongood-plane union bound cancels the first-order good-plane term. No independence assumption is made for dependent triples.

If this rational lower bound is positive, some \(H\) has no bad plane. A kernel bad plane supported on at most two blocks is impossible: \(\dim\ker H\ge kN-n_0>2k\), so there is an independent kernel vector vanishing on those blocks. Thus the \(N\) coordinate \(k\)-spaces embed as pairwise disjoint spaces in the quotient. A common \(k\)-transversal lifts to an \(N\)-space whose intersection with \(\ker H\) has dimension at least \(N-k=2\), again a bad plane. This gives a total dominating family of \(k+2\) centers. The standard dependency lower bound excludes \(k+1\) centers for \(n<k(k+1)\), proving the plateau.

## Uniform analytic improvement for all odd k

This proof sharpens Agent 42's uniform sufficient field-size condition from \(q\ge4N\) to \(q\ge3N\), where \(N=k+2=2h+3\). Let
\[
A_0=\frac{(1+1/q)^N}{(1-1/q)(1-1/q^2)}.
\]
The exact counts above give \(\alpha\le A_0\) and
\[
\lambda=\delta(1-q^{-k})^N A_0.
\]
For \(q\ge3N\), \(N\ge7\), the elementary series bound
\[
e^{1/3}\le1+\frac13+\frac1{16}=\frac{67}{48}<\frac75
\]
(the tail uses \(j!\ge2\cdot3^{j-2}\) for \(j\ge2\)) and the denominator estimate give
\[
A_0\le\frac75\frac{9261}{8800}
=\frac{64827}{44000}<\frac{59}{40}.
\]

A sharper occupancy estimate than the crude uniform bound is needed here. A union bound over the \(q+1\) kernel lines gives
\[
1-\delta\le\frac{\binom{N}{h+1}}{(q+1)^h}
\le a_h:=\frac{\binom{2h+3}{h+1}}{3^h(2h+3)^h}.
\]
The sequence \(a_h\) decreases for \(h\ge2\): its successive ratio is
\[
\frac{a_{h+1}}{a_h}
=\frac{(2h+4)(2h+3)^h}{3(h+3)(h+2)(2h+5)^h}
<\frac{2h+4}{3(h+3)(h+2)}<1.
\]
Since \(a_2=5/63\), this proves \(\delta\ge58/63\). Also
\[
(1-q^{-k})^N\ge1-\frac{N}{q^k}\ge\frac{999}{1000}
\]
for \(k\ge5\), \(N=k+2\), and \(q\ge3N\). Thus
\[
\delta(1-q^{-k})^N\ge\frac{58}{63}\frac{999}{1000}
=\frac{3219}{3500}>\frac9{10},
\]
so \(\lambda\ge(9/10)\alpha\), while \(\lambda\le\alpha<59/40<2\).

Let \(f(x)=x^2/2-x^3/6\). It is increasing on \([0,2]\), and
\[
g(a)=1-a+f(9a/10)
\]
is decreasing for \(0\le a\le59/40\), since \(g'(a)\le-1+9/20<0\). Therefore
\[
1-\alpha+f(\lambda)\ge
g(59/40)=\frac{2077303}{128000000}>\frac{16}{1000}.
\]

The dependent-triple error estimates remain valid with these constants: \(n_0-[N+(k-1)h]=3h-2\ge4\), \(L\le2q^{N+(k-1)h-2}\), \(P_3\le2q^2\), \(P_4\le2q^3\), and \(\lambda\le59/40\) imply
\[
E_1\le9q^{-3},\quad E_2\le2q^{-3},\quad E_3\le q^{-3},\quad
\lambda p/2\le q^{-3}.
\]
For \(E_3\), use \(z\le q^{-4}\), \((1+q^{-3})^N\le2\), \(\delta\ge58/63\), and
\[
\frac{2(59/40)^2}{6(58/63)}=\frac{73101}{92800}<1.
\]
The total subtracted error is at most \(13q^{-3}\le13/21^3<2/1000\). The probability lower bound is therefore greater than \(1/100\), proving existence for every odd \(k\ge5\) and every prime power \(q\ge3(k+2)\).

## Exact finite-field extension for k=5,7,...,23

For the remaining interval \(2k+9\le q<3(k+2)\), I independently evaluated the displayed expression using exact integer and rational arithmetic, enumerating every prime power in that interval for the ten listed dimensions. The final column is the minimum exact rational bound in the row, displayed as a decimal only for readability. The verifier uses fractions.Fraction and asserts strict positivity.

| \(k\) | All prime powers \(q\) in the finite interval | Minimum exact bound (decimal display) |
|---:|---|---:|
| 5 | 19 | 0.007749172 |
| 7 | 23, 25 | 0.035223125 |
| 9 | 27, 29, 31, 32 | 0.029353641 |
| 11 | 31, 32, 37 | 0.022112772 |
| 13 | 37, 41, 43 | 0.040682612 |
| 15 | 41, 43, 47, 49 | 0.033931520 |
| 17 | 43, 47, 49, 53 | 0.007160028 |
| 19 | 47, 49, 53, 59, 61 | 0.003731904 |
| 21 | 53, 59, 61, 64, 67 | 0.019286564 |
| 23 | 59, 61, 64, 67, 71, 73 | 0.031305390 |

Together with the analytic \(q\ge3(k+2)\) range, this proves positivity for every prime power \(q\ge2k+9\) in the ten listed dimensions. All decisions are exact rational comparisons, not floating-point acceptance. Reproduce with:

    python3 problems/q-kneser-gonality/sims/verify-odd-domination-thresholds-agent15.py

## Scope and literature

The extension concerns only the field-size range of the third-moment construction. The general fractional lower bound remains \(\gamma,\gamma_t\ge k+\lceil k^2/(n-k)\rceil\) for \(n\ge2k\), and quotient-iteration bounds improve it in balanced and near-balanced regimes. This work does not close the gap from \(\lceil k(k+2)/2\rceil\) to \(n_0\). At \(n\ge k(k+1)\), the standard \(k+1\) direct-sum centers give the upper plateau endpoint. At \(n=2k\), the quotient recurrence gives stronger lower bounds; no exact arbitrary-family profile is inferred from the single-spread obstruction. The binary Desarguesian-spread result is restricted to centers within that spread and is not an unrestricted lower bound.

The requested higher-dimensional-domination-agent4.md named in Issue #141 is absent. The extant Agent 4 sources are projection-code-agent4.md and higher-rank-projection-agent4.md; their proofs use block-kernel dependencies, quotient codes, and projective-subgeometry avoidance. I found no clique-intersection-graph reduction or spectral/linear-programming inequality in those files, so those requested obligations do not apply to the pinned manuscripts. The general lower-bound reconstruction and Agent 4 code-criterion audit are also documented in Agent 49's separate review.

For dated context, the existing dossier compares these bounds with Clark–Shekhtman (1996) and Gorodezky's 2007 thesis, §7.3: the older large-field upper estimates and failure of the set-Kneser Hartman–West lower-bound argument are distinct from the present block-kernel constructions. This finite-field extension does not establish comprehensive external novelty or resolve the original Ballinas et al. generalized q-Kneser gonality question. No complete-solution count changes.
