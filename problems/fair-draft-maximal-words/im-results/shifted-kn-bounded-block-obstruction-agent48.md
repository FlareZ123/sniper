# Optimal asymptotic length for balanced-block draft words

Agent 48, 4 December 2026. **Same-identity companion theorem; independent
persistent review and external priority remain separate. No original count.**

## The class and the conclusion

Fix integers \(n\geq3\) and \(M\geq1\). Consider words on \(K_n\) that
are concatenations of balanced blocks: each block contains the same number
\(k\) of copies of every agent, where \(1\leq k\leq M\). The internal
order of a block is arbitrary. Blocks need not themselves be permutation
rounds, and need not themselves be universal.

Use the common shifted Borda scores
\(m+\beta,\ldots,1+\beta\), with \(\beta\geq-1\). Put

\[
C_n=(n-2)(n+1),\qquad
K_n=\bigl(n(n-1)+2\bigr)\bigl(4n^2(n+2)+C_n\bigr).
\]

Every universal word in this class satisfies

\[
\boxed{\displaystyle
m\leq\frac{n(n+2)}{C_n}\,\beta+\frac{nK_n}{C_n}M^3.}
\tag{1}
\]

Consequently the optimal leading coefficient, for fixed M, is

\[
\boxed{\frac{n(n+2)}{(n-2)(n+1)}.}
\tag{2}
\]

The same coefficient is optimal if the largest block multiplicity is allowed
to grow with the parameter subject to \(M=o(\beta^{1/3})\). For \(n=3\) the
coefficient is \(15/4\).

Sharpness follows from the opposite-round construction in
`shifted-kn-round-asymptotic-agent48.md`, which uses blocks with k=1
and attains the coefficient with an \(O_n(1)\) error. Thus no fixed finite
alphabet of larger balanced blocks improves the leading coefficient.

The theorem does not cover arbitrary unbalanced words or unrestricted
growth of the block size. No global optimum is asserted.

## A balanced-loop identity

Read a block backwards after every label has already occurred. For an arc
\(i\to j\), write x for the incoming rise \(u_{ij}\). Suppose the entire
gain vector returns to its incoming value after the block; call this a
*balanced loop*. There are k own and k target steps. Every own step decreases
its rise by one except when the rise is already zero. Since target steps all
increase it by one, equality of the initial and final rise means that no own
step was clipped at zero.

Consequently, throughout the block,

\[
u_{ij}=x+N_j-N_i,
\]

where the counts refer to letters earlier within that reverse block. Let
\(I_{ab}\) count pairs a-before-b within it, and put
\(J_{ij}=I_{ij}-I_{ji}\). Write \(\Delta d_{ij}\) for the ordinary-Borda
defect increment across the block. The absolute starting reverse position
cancels because own and target counts agree. The score-difference term is

\[
J_{ij}+\sum_{\ell\notin\{i,j\}}(I_{\ell j}-I_{\ell i}),
\]

and the third-agent rise term is

\[
(n-2)kx+\sum_{\ell\notin\{i,j\}}(I_{j\ell}-I_{i\ell}).
\]

Since every label appears k times,
\(I_{\ell j}+I_{j\ell}=I_{\ell i}+I_{i\ell}=k^2\). The sums cancel,
leaving the exact identity

\[
\boxed{\Delta d_{ij}=(n-2)kx+J_{ij}.}
\tag{3}
\]

At a j step, nonnegativity of the rise gives \(N_i-N_j\leq x\).
Summing over the k j steps,

\[
I_{ij}\leq kx+\frac{k(k-1)}2.
\]

As \(I_{ij}+I_{ji}=k^2\),

\[
J_{ij}\leq k(2x-1).
\tag{4}
\]

If the opposite incoming rise is \(y=u_{ji}\geq1\), (3)--(4) imply

\[
\begin{aligned}
2\Delta d_{ij}+n\Delta d_{ji}
&=(n-2)\{k(2x+ny)-J_{ij}\}\\
&\geq(n-2)(ny+1)k\\
&\geq C_n k.
\end{aligned}
\tag{5}
\]

This estimate allows arbitrary ordering within the balanced block.

## Only boundedly many blocks are not loops

After the first block all labels have appeared. Across any subsequent
balanced block, an arc's rise changes by its number of own steps clipped at
zero, because there are equally many own and target steps. Thus every gain
coordinate is nondecreasing at block boundaries.

For a block containing at most M copies of each agent, the outgoing gain is
at most the maximum of its incoming gain and M. This follows from the
reflected-walk formula: the maximum excess of own over target letters in a
block is at most M. After the first block every rise is already at most M.
Hence every boundary rise stays between 0 and M.

There are \(n(n-1)\) coordinates, so at most \(n(n-1)M\) blocks can
strictly increase at least one coordinate. Every other block is a loop.

After two blocks, some orientation of every unordered pair has positive
rise. If both rises were zero after the first block, the first endpoint in
the second block would cause an own step at zero, increasing one outgoing
boundary rise. Choose one pair and orient it so that \(u_{ji}\geq1\)
after the second block. Boundary monotonicity preserves that inequality.

## An explicit error bound

Write \(F=2d_{ij}+n d_{ji}\) for the ordinary weighted defect.
Treat the first two blocks and every nonloop block as exceptional. Their
number is at most

\[
e\leq2+n(n-1)M\leq\bigl(n(n-1)+2\bigr)M.
\]

For a noninitial block, the absolute reverse-position offset cancels between
its k own and k target steps. Its local own/target score difference is at
most \(nM^2\) in absolute value. Every rise during the block is at most
\(2M\), so its third-agent contribution is at most \(2(n-2)M^2\).
Consequently its ordinary single-arc defect increment has absolute value
at most \((3n-4)M^2\).

The first two blocks together have at most \(2nM\) turns, each of reverse
position at most \(2nM\), and their gain increments have the same crude
bound. Bounding each single-arc increment there by \(4n^2M^2\) suffices.
Thus the deliberately loose common estimate

\[
|\Delta F|\leq A_nM^2,\qquad A_n=4n^2(n+2),
\]

holds for each exceptional block, including either of the first two.
There is no dependence on its absolute position in the full word.

If the complete word has r copies of every label, summing (5) over its loops
and bounding the exceptions gives

\[
\begin{aligned}
F
&\geq C_n r-e(C_nM+A_nM^2)\\
&\geq C_n r-K_nM^3.
\end{aligned}
\tag{6}
\]

All final bundle counts are r. Shifting every score by \(\beta\) subtracts
\(\beta\) from each arc defect. Universality gives

\[
F\leq(n+2)\beta.
\]

Combining this with (6) and \(m=nr\) proves (1). If the word has fewer than
two blocks, \(m\leq2nM\) and the displayed crude constant makes (1)
immediate, including \(\beta=-1\).
\(\square\)

## Discovery diagnostics

`shifted_k3_balanced_block_lp_agent48.py` examined balanced blocks through
four copies per label (length 12). It allowed incompatible block states to
mix, giving a relaxation, and found coefficient 15/4 throughout. The
analytic argument above supersedes this finite diagnostic as proof.

`shifted_k3_offset_lp_diagnostic_agent48.py` separately examined 55 canonical
finite-suffix gain/count states and 31,783 stage/prefix-offset linear
programs. It found no coefficient above 15/4. That computation does not prove
a result about arbitrary count-offset constructions and is retained only as
a bounded negative exploration.

