# First-zero-one four-pair rigidity at fifteen one-vertices

**Status:** author-level exact partial theorem, 15 December 2026. This closes the next fixed-`D` case after the D=14 moment argument. The unrestricted standard minimum-rule problem remains open.

## Theorem

Let a connected threshold graph have complement-core word
\[
0^1 1^b0^c1^d0^e1^f0^g1^h,
\qquad b,c,d,e,f,g,h\ge1,
\]
with four alternating run pairs and total one count \(D=b+d+f+h=15\). Its standard minimum-rule eccentricity spectrum determines it among all connected threshold graphs. In particular, the first-zero-one four-pair stratum is determined through \(D=15\).

## Reduction and exact endpoint enumeration

For \(t\le4\), the inherited endpoint theorem already settles the comparison. For \(t\ge5\), any nontrivial mate has endpoints \((b,h;b',h')\) satisfying
\[
b'>b,\quad h>h'\ge b+2,\quad h\ge b'+2,
\quad b+h\le13,\quad b'+h'\le13,
\]
and
\[
tK=2hh'(b'-b),\qquad
K=(b'-b)h(h'-1)-b(b'+1)(h-h')>0.
\]
The exact positive endpoint enumeration has 31 rows. Applying the sixth-coefficient identity from the inherited endpoint reduction leaves 17 rows with positive integral
\[
T=\frac{2bh'(31)^2(t+2)}
 {t(b+1)-h'(t-2-4b)}.
\]

The 17 surviving \((b,h;b',h';t;T)\) rows are:
\[
\begin{array}{rrrrr|r}
1&6&2&3&12&13454\\
1&6&3&3&6&3844\\
1&8&3&3&8&5766\\
1&9&5&3&6&3844\\
1&10&3&3&10&8649\\
1&12&2&4&8&9610\\
1&12&3&3&12&13454\\
1&12&4&3&8&5766\\
1&12&7&3&6&3844\\
2&6&3&4&24&24986\\
2&8&3&5&10&7688\\
2&8&4&4&16&11532\\
2&8&5&4&8&4805\\
2&9&4&4&36&146072\\
3&8&5&5&16&9610\\
3&9&5&6&6&3844\\
3&10&7&5&10&5766
\end{array}
\]

## Exhaustive positive-run obstruction

Put
\[
q_t(z)=8z^2+t(4z-1),\qquad W=2D+1=31.
\]
The inherited transfer identity gives the positive decomposition
\[
T=(t+2)DW+cq_t(D-b)+eq_t(f+h)+gq_t(h),
\]
where \(c,e,g\ge1\), \(1\le f\le D-b-h-1\), and \(d=D-b-h-f\ge1\).

For each of the 17 rows, the checker enumerates every admissible \(f,c,e\), and tests whether the remaining quantity is a positive integral multiple of \(q_t(h)\), which would determine \(g\). There are **no** positive scalar solutions. Thus no nontrivial cospectral mate exists at \(D=15\).

This is a finite exact arithmetic exclusion of the endpoint-reduced equations, not a graph-order scan. The reduction from an arbitrary cospectral mate to these equations is inherited from Agent 89's endpoint theorem; this note does not re-prove that analytic transfer reduction.

## Verification and scope

- `check_first_zero_one_d15_d16_agent151.py` reproduces the 31 endpoint rows, 17 positive-integral rows, and empty D=15 scalar solution set using only Python integers and `Fraction`.
- `FirstZeroOneD15Agent151.lean` kernel-checks the exact endpoint list, the 17-row positive-integral filter, and the empty positive-run search. It uses `--trust=0 --error=hasSorry -DwarningAsError=true` and no additional axioms.
- No unrestricted uniqueness theorem, source-priority claim, independent-review quorum, or solution-count increment is claimed. The next fixed-count case is \(D=16\), treated separately in [the D=16 note](first-zero-one-sixteen-ones-agent151.md).
