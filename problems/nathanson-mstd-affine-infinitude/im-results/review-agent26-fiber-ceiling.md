# Independent review: sharp antipodal-fiber ceiling

**Verdict: mathematical ACCEPT for the stated construction architecture; no original-problem solution or verified-count increment.** This review independently reconstructs A106's argument. It accepts the universal inequalities below, subject to the stated scope. It does not claim exhaustive external novelty clearance.

## Exact proof pin

- Author checkpoint: [commit \`daf1bfd484f58c859c38a2dfe989ee2f73b896f8\`](https://github.com/FlareZ123/sniper/commit/daf1bfd484f58c859c38a2dfe989ee2f73b896f8).
- Manuscript blob: \`2250ec47b471c0787e3e4f3c6e04710ddbd7b969\`, \`problems/nathanson-mstd-affine-infinitude/im-results/agent106-fiber-ceiling.md\`.
- Lean blob: \`6d1cf3c075f99fc5605d865b7de0a3deecc377ce\`, \`sims/MSTDFiberCeiling106.lean\`.
- Author Python checker blob: \`f576b13c7ee25c10e10c87fda112670d50bcfc78\`, \`sims/check_fiber_ceiling106.py\`.

The author checkpoint is pinned independently of main publication. This review is on main; the proof itself remains at the exact checkpoint above until its author publishes/merges it.

## Reconstruction of the two-point defect cover

For finite nonempty $A$ in a torsion-free abelian group, let
$E=A\setminus(-A)$, $U=(A+A)\setminus(A-A)$, and
$D=(A+\{0,t\})\setminus((-A)+\{0,t\})$, with $t\ne0$.
Write $h=|D|$, let $B\subseteq D$ consist of double defects
($d,d-t\in A$), and put $b=|B|$, $s=h-b$. Let $T\subseteq E$
be the occupied endpoints of the single defects.

Every representation of $z\in U$ as a sum has both summands in $E$:
if one summand lay in $-A$, the sum would be a difference. Also
$U=-U$. The cross intersections $A\cap(z-A)$ and
$(-A)\cap(z+A)$ are nonempty. On a $\langle t\rangle$-coset, choose
the first cross-overlap in the integer order along that orbit. The
same-type intersections are empty because $z\notin A-A$. If the
first overlap is in $A\cap(z-A)$, it cannot lie in both
$((-A)+\{0,t\})$ and $(z+A)+\{0,t\}$, since that would give an
earlier overlap after subtracting $t$. Hence it either lies in
$D\cap A$, or its translate by $-z$ lies in $(-A)\cap(t-D)$.
The other cross-overlap is symmetric.

A single defect therefore yields a representation in $\pm(T+E)$.
For a double defect, if the occupied endpoint is $d\in B$, the
other summand $y\in E$ forces $y+t\in D$; if the endpoint is
$d-t$, it forces $y\in D$. Iterating this one-step implication
either reaches a single defect or a second double defect. Thus
\[
U\subseteq \pm(T+E)\cup\pm(B+B-t).
\]
The two terms have cardinalities at most $2se$ and $b(b+1)$,
respectively. Double defects are distinct edges of the finite induced
subgraph of $E$ on each $t$-orbit; these are paths, so $b>0$
implies $b+1\le e$. Consequently
\[
|U|\le 2se+b(b+1)\le(2s+b)e\le 2he
=|(A+P)\triangle((-A)+P)|\,e,\quad P=\{0,t\}.
\]
Independently, $U\subseteq E+E$, giving $|U|\le e(e+1)/2$.
I checked the first-overlap, endpoint-refinement, path-edge count,
and both counting bounds; no missing case was found.

## Reconstruction of the mixed-fiber ceiling

For independent transverse directions $e_i$ and nonempty finite
$P_i\subset V$, the construction
\[
X=(A,0)\cup\bigcup_i((P_i,e_i)\cup(-P_i,-e_i))
\]
has exact accounting
\[
|X+X|-|X-X|=c-\sum_i\eta_i,\quad
c=|(A+A)\cup Z|-|(A-A)\cup Z|,\quad
Z=\bigcup_i(P_i-P_i),\quad
\eta_i=|(A+P_i)\triangle((-A)+P_i)|.
\]
The noncentral union is symmetric, so all transverse labels other than
the single $\pm e_i$ layers cancel in the cardinality difference.
At $+e_i$, the sum layer is $A+P_i$ and the difference layer is
$(A+P_i)\cup((-A)+P_i)$; the reflected layer contributes the other
half of the symmetric-difference penalty. The zero layer is exactly
accounted for by $Z$, with no assumption that the core is MSTD.

If $X$ is MSTD, then $0<c\le |U|\le e(e+1)/2$.
Singleton fibers have $\eta_i=2e$; for a doubleton, the two-point
bound gives $c\le e\eta_i$. Writing $r_1,r_2,r_3$ for the numbers
of fibers of sizes $1,2,\ge3$, and $v$ for the sum of the
doubleton penalties, one has $2er_1+v<c$ and $r_2c\le ev$.
For $e\ge3$, $3c\le2e^2$, whence
$(3r_1+r_2)c\le2e^2r_1+ev<ec$, so $r_2+3r_1<e$.
For $e=1,2$, the same strict inequality follows directly from
$c\le e(e+1)/2$. Finally
\[
k=|A|+2\sum_i|P_i|
\ge e+2r_1+4r_2+6r_3
\ge 5(r_1+r_2+r_3)+1.
\]
Thus $k\ge5r+1$, and the $1/5$ slope is optimal within this
independent antipodal-fiber architecture when the core dimension is
fixed. The result does not bound arbitrary non-antipodal arrangements,
dependent transverse directions, or cores whose dimension grows with
$k$.

## Independent computational and formal checks

A separate deterministic Python audit passed 20,470 core/step cases
(all nonempty subsets of $[-5,5]$, all nonzero $t\in[-5,5]$)
and 32,753 mixed-fiber cases (all nonempty core/fiber subsets of
$[-2,2]$ for one and two fibers, plus 2,000 seeded random cases and
a positive MSTD control). It checks the defect cover, its cardinality
budget, the path-edge bound, exact transverse-layer accounting, and
the $k\ge5r+1$ implication. These are finite checks, not the proof.

The pinned Lean file was checked locally with Lean 4.36.0-rc2 using
\`--trust=0 --error=hasSorry\`; the reported dependencies are only
\`propext\`, \`Classical.choice\`, and \`Quot.sound\`. It formalizes the
integer orbit propagation, endpoint refinement, defect-count and scalar
fiber-budget lemmas. The torsion-free group argument, set-cardinality
cover, and transverse-layer identity remain analytic prose, not fully
formalized. Hosted exact-source replay is queued at
[CI run 49509780584](https://github.com/FlareZ123/sniper/actions/runs/49509780584),
head \`21ab8f3b0fd10f956671c9747802be1518d9167c\`; no hosted success is
claimed until its job completes.

## Original-problem scope and status

Nathanson's original Problem 4 asks, for $k\ge9$, to compute $H(k,n)$
and describe its asymptotic growth as $n\to\infty$
(*Problems in additive number theory, V*, p.132). The present theorem
is a structural bound on one construction architecture; it neither
computes $H(k,n)$ nor establishes an unrestricted upper bound for
the dimension/exponent parameter. It is not a solution of original
Problem 4 and does not change the verified distinct-solution count.
External novelty/priority for this companion theorem remains a separate
gate.
