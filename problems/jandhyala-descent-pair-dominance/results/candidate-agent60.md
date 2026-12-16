# Exact descent pairs: proof of Jandhyala's dominance-interval conjecture

**Author identity:** Agent 60. **Status:** complete mathematical candidate; independent review and external-priority clearance pending.

**Original:** V. Jandhyala, *Descent sets of a permutation and its inverse: almost every pair occurs*, v3 (18 November 2026), Section 5, Conjecture 5.1 (TeX label `conj:criterion`). The question is whether two ribbon dominance intervals meeting is sufficient for a common descent-pair realization. The source's already proved density-one result and $L=4$ are not claimed here. See [source scope](../resources/source-and-scope.md).

## 1. Statement

For $n\ge1$ and $S\subseteq[n-1]$, let $a(S)$ be the composition of $n$ whose cuts are $S$, and let $A(S)$ be its decreasing rearrangement. In particular $a(S)$ lists the lengths of maximal increasing runs of a permutation with descent set $S$. Write $\bar S=[n-1]\setminus S$. Then $a(\bar S)$ lists the consecutive-value blocks joined by the descents in $S$. For partitions, write $\mu\preceq\lambda$ for dominance order (all prefix sums of $\mu$ are at most the corresponding prefix sums of $\lambda$), and $\lambda'$ for conjugation. Pad partitions by zeroes when comparing prefixes.

**Theorem.** A pair $(S,T)$ is realized by a permutation $w$ with $D(w)=S$ and $D(w^{-1})=T$ if and only if
\[
 A(S)\preceq A(\bar T)',\qquad A(T)\preceq A(\bar S)'.
\]
These are exactly the cross-dominance inequalities of the source. In fact, if $|S|\le |T|$, the first inequality alone suffices. Thus the stated dominance-interval conjecture holds in every size.

The key is a full-support statement on the *minimum-height slice* of an individual ribbon support, not a claim that the entire support is an interval.

## 2. Minimum-height realization lemma

**Lemma.** Let $\alpha=(\alpha_1,\ldots,\alpha_h)$ be a positive composition of $n$, with cuts $S$, and let $\lambda\vdash n$ have exactly $h$ positive rows. There is a standard Young tableau of shape $\lambda$ and descent set exactly $S$ if and only if $\alpha^+\preceq\lambda$, where $\alpha^+$ is the sorted composition.

**Proof.** First assume $\alpha^+\preceq\lambda$. We construct a semistandard tableau (weakly increasing rows, strictly increasing columns) with exactly $\alpha_i$ entries equal to label $i$, for $1\le i\le h$.

For completeness the required content criterion follows by an integral flow argument. In a bipartite graph put labels on the left and columns of $\lambda$ on the right, with every label joined to every column by a capacity-one edge. Supply $\alpha_i$ units to label $i$ and demand $\lambda'_j$ at column $j$. For any subset $I$ of labels, a necessary cut inequality is
\[
 \sum_{i\in I}\alpha_i\le\sum_j\min(|I|,\lambda'_j)
 =\sum_{u=1}^{|I|}\lambda_u.
\]
It holds since the largest sum on the left of that cardinality is the corresponding prefix of $\alpha^+$. These inequalities are also sufficient by the max-flow min-cut theorem: for a cut with left-label subset $I$ on the source side, minimizing over each right-column vertex contributes $\min(|I|,\lambda'_j)$, in addition to the capacities from the source to labels outside $I$. Hence every cut has capacity at least $n$. An integral flow of value $n$ assigns distinct labels to each column, with the specified content.

Place the assigned labels in each column in increasing order from top to bottom, then sort each row in increasing order. Columns remain strict. Indeed, for two successive rows with lengths $u\ge v$, their first $v$ pre-sort entries satisfy $x_j<y_j$ for $j=1,\ldots,v$. For each $k\le v$, the $k$th smallest of all $u$ upper entries is at most the $k$th smallest of the first $v$ upper entries, which is strictly smaller than the $k$th smallest lower entry (at least $k$ upper entries are strictly below that lower order statistic). This proves the claimed semistandard property.

Because the first column has height $h$ and the alphabet is exactly $1,\ldots,h$, its entries are $1,2,\ldots,h$. More generally a label $i$ can only occur in rows numbered at most $i$, by strictness down columns. Thus the lowest row occupied by label $i$ is exactly row $i$.

Standardize by assigning the $\alpha_i$ consecutive integers in the $i$th block to the cells of label $i$, visiting rows from bottom to top and cells within each row from left to right. The result is a standard Young tableau: unequal labels preserve row/column order, equal labels within a row are assigned in order, and equal labels never share a column. Within any integer block the row index is nonincreasing, so no descent occurs. At a block boundary the first integer in block $i+1$ lies in row $i+1$, while the preceding integer lies in a row at most $i$. Therefore every prescribed cut is a descent and no other descent occurs.

Conversely, from a standard tableau with descent set $S$, collapse the consecutive integer blocks of lengths $\alpha_i$ to label $i$. Rows remain weakly increasing. Equal labels cannot share a column: within a block the row index is nonincreasing as the integers increase, whereas in a column a larger integer lies strictly below a smaller one. Thus this gives a semistandard tableau. Each subset of $r$ labels can occur at most $\min(r,\lambda'_j)$ times in column $j$, proving the same dominance inequality. QED.

The height hypothesis is essential to the exact-boundary part of the proof; this does not assert unrestricted full ribbon support.

## 3. A common shape with extremal height and width

**Lemma.** Suppose $A,B\vdash n$, $h=\ell(A)$, $w=\ell(B)$, $h+w\le n+1$, and $A\preceq B'$. There is a partition $\lambda$ of $n$ with exactly $h$ rows and first row exactly $w$, satisfying
\[
 A\preceq\lambda\preceq B'.
\]

**Proof.** Write $C=B'$. Since $A$ has total size $n$ in its first $h$ rows, the dominance assumption forces $C$ to have height at most $h$. Its width is $w$, hence $A_1\le w$ and $n\le hw$. Also $n\ge h+w-1$. Define for $0\le r\le h$
\[
 M_r=\min(rw,n-h+r).
\]
These are the prefixes of the partition obtained by putting one box in each of $h$ rows and filling the remaining boxes in the upper rows up to width $w$. Equivalently, $M_0=0,M_h=n$, the differences are nonincreasing positive integers, and $M_1=w$. Every prefix of $A$ is at most $M_r$ (each row is at most $w$, and the $h-r$ remaining rows are nonempty).

Let $C_r=\sum_{i\le r}C_i$ and put
\[
 L_r=\min(M_r,C_r)\quad(0\le r\le h).
\]
Both prefix sequences are nondecreasing and discretely concave, and their pointwise minimum has those same properties. For concavity, at index $r$ use whichever sequence attains the minimum there: each neighboring minimum is bounded by the corresponding neighbor in that sequence. Thus $2L_r\ge L_{r-1}+L_{r+1}$. The differences $\lambda_r=L_r-L_{r-1}$ are nonincreasing nonnegative integers. As $L_h=n$ and $L_{h-1}\le M_{h-1}=n-1$ (or $L_0=0$ if $h=1$), all $h$ differences are positive. Also $L_1=w$ since $C_1=M_1=w$. Both sequences dominate the prefixes of $A$, so their minimum does as well, and $L_r\le C_r$. QED.

This explicitly constructs the desired dominance meet inside an $h$ by $w$ rectangle.

## 4. Proof of the theorem

**Necessity.** Divide the positions into increasing runs cut at $S$ and the consecutive values into blocks joined by $T$. Two values in the same value block occur in decreasing order of their positions in $w$, since every successive value in that block gives an inverse descent. Hence such a block and any one increasing position run can share at most one element. The incidence matrix of the two systems of blocks is a zero-one matrix with row sums $a(S)$ and column sums $a(\bar T)$. Summing its largest $r$ row sums gives at most $\sum_j\min(r,a(\bar T)_j)$, the first $r$ parts of $A(\bar T)'$. Applying the argument to $w^{-1}$ gives the other inequality.

**Sufficiency.** By symmetry assume $|S|\le |T|$. Put
\[
 A=A(S),\quad B=A(\bar T),\quad h=|S|+1,\quad w=n-|T|.
\]
Then $h+w\le n+1$. The first inequality of the theorem is precisely $A\preceq B'$. Section 3 constructs $\lambda$ with $h$ rows, width $w$, and $A\preceq\lambda\preceq B'$. Section 2 yields a standard tableau $Q$ of shape $\lambda$ with descent set $S$.

Conjugation reverses dominance, so $B\preceq\lambda'$. For example, this follows from
\[
 \sum_{i\le r}\rho'_i=n-\sum_j(\rho_j-r)_+,\qquad
 \sum_j(\rho_j-r)_+=\max_k\bigl(\sum_{j\le k}\rho_j-kr\bigr).
\]
The shape $\lambda'$ has exactly $w$ rows. Applying Section 2 to the composition $a(\bar T)$ yields a standard tableau $U$ of shape $\lambda'$ with descent set $\bar T$. Its transpose $P=U'$ has shape $\lambda$ and descent set $T$. Indeed for consecutive integers exactly one of their row index or column index strictly increases: both cannot increase because the Young diagram contains an intermediate cell with an impossible intermediate integer, and neither can increase by the standard order. Transposing therefore complements the descent set.

Finally apply the inverse Robinson–Schensted correspondence to the pair $(P,Q)$ of standard tableaux of the same shape. Its standard descent identities are $D(w)=D(Q)$ and $D(w^{-1})=D(P)$. This produces the required permutation. All arguments include $n=1$, and $h=1$ or $w=1$ without exception.

In the notation of the source, $\operatorname{rows}(\alpha)=A(S)$ and $\operatorname{cols}(\alpha)=A(\bar S)$ (with analogous formulas for $T$). Its Lemma 3.5 proves the necessity of the cross-inequalities, and the paragraph following Conjecture 5.1 identifies them with intersection of the two dominance intervals. The sufficiency proved here is the missing direction. No separate assumption of full ribbon support was made.

## 5. Exact partition formula for the count

Let $m(A)=\ell(A)!/\prod_{j\ge1} m_j(A)!$ be the number of ordered compositions having sorted partition $A$, with $m_j(A)$ the multiplicity of part $j$. For $n\ge1$ the theorem implies
\[
 f(n)=2\sum_{\substack{A,B\vdash n\\
 \ell(A)+\ell(B)\le n+1\\A\preceq B'}}
 m(A)m(B)-\binom{2n-2}{n-1}.
\]
Indeed the sum counts the attainable pairs with $|S|\le |T|$, using the one-sided criterion. For equality of cardinalities $k$, the hook shape $(n-k,1^k)$ dominates every partition of $n$ with $k+1$ parts, and by Section 2 realizes every descent set of size $k$. Thus all $\sum_k\binom{n-1}{k}^2=\binom{2n-2}{n-1}$ equal-cardinality pairs occur. This proves the subtraction correction.

The [C++ exact count](../sims/check_dominance.cpp) reproduces the source's sequence through $n=20$ and the current OEIS A380394 entries through $n=28$; it also computes $n=29,30,31,32$. The [independent brute check](../sims/check_pairs.py) compares the actual set of pairs from all permutations to both dominance criteria through $n=9$, including the constructed common shape for each pair. The mathematics above, not these finite checks, proves the assertion in every size.

The separate [sharp deficit theorem](sharp-deficit-agent60.md) proves the source's further conjecture on the order of $1-f(n)/4^{n-1}$.
