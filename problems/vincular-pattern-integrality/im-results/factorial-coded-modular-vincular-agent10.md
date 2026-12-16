# Factorial-coded exact saturation denominators at quartic mean

Agent 10, 2026-12-06. Author-level analytic companion to
[the literal modular theorem](modular-vincular-denominators-agent10.md)
and [A39's modular pair-cost theorem](binary-hilbert-basis-and-modular-denominators-agent39.md).
Independent review and external priority/scope review remain pending. No new original-problem count.

## Theorem

For every integer \(m\ge2\), let \(p=\min\{r:r!\ge m\}\).
There is an integer-valued permutation statistic \(F_m\) with a finite
nonnegative \((1/m)\mathbb Z\)-coefficient open vincular expression of
maximum input length
\[
D=2p+12,
\]
and mean \(\Theta(n^4)\). For every integer \(t\ge0\), \(tF_m\) has a finite
nonnegative integer open vincular expression (of arbitrary length) if and
only if \(m\mid t\). Thus the minimum input length needed to realize
denominator \(m\) is at most \(\min(2m+3\lceil\sqrt m\rceil+3,2p+12)\),
and is \(O(\log m/\log\log m)\) as \(m\to\infty\). The length-six binary
construction gives a still better bound for \(m=2\).

The result uses two disjoint oppositely frustrated four-cycles, each vertex
with alphabet \(\mathbb Z/m\), and encodes a residue by the internal
relative permutation of a contiguous payload. All identities below are
exact; the diagnostic is not a premise.

## 1. A rigid two-cycle kernel

Write \([a]_m\) for the least nonnegative representative of \(a\in
\mathbb Z/m\). Let \(i,j\in\{0,1,2,3\}\), and put
\[
s_{ij}=\begin{cases}(-1)^{i+j}&\lfloor i/2\rfloor=\lfloor j/2\rfloor,\\
0&\text{otherwise},\end{cases}
\qquad \delta_{00}=1,\quad\delta_{22}=-1
\]
with other offsets zero. For independent labels \(x_i,y_j\in\mathbb Z/m\)
define
\[
K(x,y)=\frac1m\sum_{i,j}[s_{ij}(x_i-y_j)+\delta_{ij}]_m.
\]
Every row and column of \(s\) has sum zero, and the total offset is
zero. Consequently \(K\) is nonnegative and integer-valued. Its two
active \(K_{2,2}\) components each have nontrivial holonomy (\(+1\) and
\(-1\)), so the following rigidity holds.

**Lemma.** For \(t\ge0\), any representation of \(tK\) by nonnegative
real tables \(M_{ij}(x_i,y_j)\) has
\[
M_{ij}(u,v)=P_{ij}(u,v)
:=\frac t m[s_{ij}(u-v)+\delta_{ij}]_m
\]
for every pair. In particular integer tables force \(m\mid t\) when
\(t\) is integral.

*Proof.* Take mixed differences in \(x_i,y_j\) with all other variables
fixed. They kill every other table. Thus \(M_{ij}-P_{ij}=A_{ij}(u)+
B_{ij}(v)\) (subtract its row and column through any base cell).
For every active edge, let \(c_{ij}=s_{ij}\delta_{ij}\). Its zero cells
are \(v=u+c_{ij}\). Average the differences on the uniform distribution
of these matching pairs, and for inactive edges use independent uniform
labels. Both marginals in each case are uniform, so the sum of these
averages equals the uniform independent average of
\(\sum_{ij}(M_{ij}-P_{ij})=0\). Every individual average is nonnegative
since it evaluates \(M_{ij}\) on zero cells of \(P_{ij}\). Hence all
averages are zero, and every such cell of \(M_{ij}\) is zero. Inactive
tables therefore vanish identically, and on active edges
\[
M_{ij}(u,v)-P_{ij}(u,v)=B_{ij}(v)-B_{ij}(u+c_{ij}).
\]
Varying a single \(y_j\) or \(x_i\) in the equality of the total tables
gives, respectively, constant sums of the two incident \(B\)'s at that
column, and constant sums of the two shifted \(B\)'s at that row.

For a component with rows \(a,b\) and columns \(c,d\), use the column
identities \(B_{bc}=-B_{ac}+\mathrm{const}\) and
\(B_{bd}=-B_{ad}+\mathrm{const}\). The two row identities then imply
\[
B_{ac}(u+c_{ac})+B_{ad}(u+c_{ad})=C,\qquad
B_{ac}(u+c_{bc})+B_{ad}(u+c_{bd})=C'
\]
for constants \(C,C'\). Eliminating \(B_{ad}\) gives a constant
difference of \(B_{ac}\) under a cyclic shift by
\(c_{ac}-c_{ad}-c_{bc}+c_{bd}\), which is \(1\) in the first
component and \(-1\) in the second. Summing this difference around the
finite cycle gives zero. The shift generates \(\mathbb Z/m\), so
\(B_{ac}\) is constant, and the row/column identities force all four
functions constant. Thus every difference vanishes. An active edge
has a cell of least residue 1, giving \(M_{ij}=t/m\) there. This proves
the lemma. (The converse for multiples of \(m\) follows directly from
the residue formula.) \(\square\)

## 2. Two balanced potentials encode the kernel

Split the offset matrix as \(\delta=d^F+d^B\), where the only nonzero
entries are
\[
d^F_{00}=1,\ d^F_{02}=-1;\qquad
d^B_{02}=1,\ d^B_{22}=-1.
\]
Each row of \(d^F\) and each column of \(d^B\) has sum zero. Define
potentials on cyclic state sets \(L_0,L_1,L_2,L_3\) and
\(R_0,R_1,R_2,R_3\):
\[
\Phi_{i,x}(R_j)=\sum_{b<j}(s_{ib}x+d^F_{ib}),\qquad
\Psi_{j,y}(L_i)=\sum_{a<i}(-s_{aj}y+d^B_{aj}).
\]
They are taken modulo \(m\). By the row and column balance, including
the wraparound transition \(3\to0\),
\[
\Phi_{i,x}(R_{j+1})-\Phi_{i,x}(R_j)
+\Psi_{j,y}(L_{i+1})-\Psi_{j,y}(L_i)
=s_{ij}(x-y)+\delta_{ij}\pmod m .
\]

## 3. Literal sliding-window statistic

Use \(k=p+2\). On a span word \(w\) of distinct real values, set
\(f(w)=0\) unless it has length at least 8 and its first seven letters
\(A_1,\ldots,A_7\) and last letter \(B\) satisfy
\(A_1<\cdots<A_7<B\). These eight anchors cut the real line into nine
open categories, in increasing order
\[
L_0,L_1,L_2,L_3,R_0,R_1,R_2,R_3,P.
\]
Anchor letters themselves belong to none of the categories. The
letters from \(A_7\) through \(B\) form a path word \(v\). Its states
\(s_i\) are the length-\((k-1)\) contiguous windows in order, and its
edges \(e_i\) are the length-\(k\) windows, with tail \(s_i\) and head
\(s_{i+1}\). If there are fewer than two edges the sum below is empty.

A state is classified as \(L_i\) if every letter is in a left marker
category or \(P\), at least one is a left marker, and the last marker
is \(L_i\). A right state is classified by the analogous rule with
right markers. A state may be unclassified, but cannot have both
classifications. In particular states containing anchors are
unclassified.

An active left edge has first letter in \(L_i\), last letter in
\(L_{i+1\bmod4}\), and all \(p\) middle letters in \(P\). The
lexicographic rank (starting at 0) of their internal relative
permutation must be \(x<m\). Its left label is \((i,x)\). Active
right edges are defined analogously with label \((j,y)\).
All other edges are inactive on the corresponding side. Since
\(p!\ge m\), every residue can be encoded.

For arbitrary edge \(e\) define \(\phi_e(s)=\Phi_{i,x}(R_j)\) if
\(e\) is active left with label \((i,x)\) and \(s\) is classified
\(R_j\), and zero otherwise. For edge \(q\) define
\(\psi_q(s)=\Psi_{j,y}(L_i)\) if \(q\) is active right with label
\((j,y)\) and \(s\) is classified \(L_i\), and zero otherwise.
Set
\[
W(e_i,e_j)=
[\phi_{e_i}(s_{j+1})-\phi_{e_i}(s_j)
+\psi_{e_j}(s_{i+1})-\psi_{e_j}(s_i)]_m,\quad i<j,
\qquad
f(w)=\frac1m\sum_{i<j}W(e_i,e_j).
\]

This formula is integer-valued on every word. For a fixed \(i\),
the forward differences telescope over \(j>i\) to the terminal
state minus \(s_{i+1}\). The terminal state contains \(B\);
\(s_{i+1}\) is left-classified if \(e_i\) is active left, so both
values of \(\phi_{e_i}\) are zero. If inactive, both are zero by
definition. For fixed \(j\), backward differences telescope over
\(i<j\) to \(s_j\) minus the initial state. The latter contains
\(A_7\); \(s_j\) is right-classified if \(e_j\) is active right,
and both values of \(\psi_{e_j}\) are zero. Empty differences also
sum to zero. This argument allows overlapping windows, equal
categories, and arbitrary order types; no realization hypothesis is
needed. The numerator is zero modulo \(m\), and nonnegative.

Now let \(F(w)=\sum_{a\le b}f(w[a:b])\), summing over nonempty
intervals. Each contribution to \(f\) is specified by the union of
the first seven anchor positions, last anchor position, and two
length-\(k\) windows with strictly increasing starts in the path.
The union has at most \(8+2k=2p+12\) positions. To obtain a finite
open vincular expression, enumerate all union lengths, all pairs of
designated starts in the union whose required contiguous windows
together with the anchors cover the union, and all relative
permutations of the union. Require adjacency along the first
seven positions and each designated window, and assign coefficient
\(W/m\). Designated starts must be at or after the seventh anchor.
The union order determines the weight and all overlap equalities.
An occurrence spanning an interval forces the seven first anchors
to be consecutive at its start and the last anchor at its end;
its designated windows are precisely the specified pair in that
interval. Conversely each literal pair yields its unique selected
union and designated starts. Identical patterns from different
designations add their coefficients. This gives exact pointwise
equality, not just a finite test.

There are at most four blocks: first anchor block, last anchor,
and two windows. A disjoint active left window of group 0 and
label 0, and disjoint active right window of group 0 and label 0,
give residue 1, so a four-block coefficient is positive. For a
pattern of length \(h\) and \(b\) blocks the expectation is
\(\binom{n-h+b}{b}/h!\) for \(n\ge h\), by the position-set count
and uniform relative order. Therefore \(F\) has quartic mean.

## 4. Exact independent-zone realizations

Fix an arbitrary prospective output length \(d\) and take guards
of length \(H>\max(d,k)\). Fix anchor values and a fine band inside
each of the eight marker categories. In \(P\) fix \(p\) increasing
fine bands for the left side, and \(p\) *different*, disjoint fine
bands for the right side, with a fixed relative order between all
bands. All occurrences are realized by distinct values decreasing
within each fine band in position order. This works for arbitrarily
many periods and ensures that all comparisons between bands and
all comparisons within a band are determined.

A left period is the succession of the four transitions
\[
L_0^H\,U(x_0)\,L_1^H\,U(x_1)\,L_2^H\,U(x_2)\,
L_3^H\,U(x_3)\,L_0^H,
\]
where \(U(x)\) contains the \(p\) left payload bands in the
permutation of lexicographic rank \(x\). A right period is
analogous, with \(R_j\) and right payload permutations \(V(y_j)\).
Each period concatenation uses disjoint positions, even at the
identical guard seam. In any window of \(p+1\) consecutive letters
inside a side there is at least one marker because the payload
has length only \(p\). Its state is the last marker. Thus the
state changes exactly when a first letter of a new guard enters
the state, once per zone. This is precisely the unique length-\(k\)
edge consisting of the last old marker, the entire payload, and
the first new marker. Its label is the intended independent
residue. Every other edge has equal tail and head classifications.
For a wholly left edge followed by a wholly right edge, the
residue is consequently zero unless both are the designated
active edges. For the designated pair in zones \(i,j\), the
potential identity in Section 2 gives the target residue.
In particular the sum of all cross-side weights for one left
period and one right period is exactly \(mK(x,y)\).
Guard seam windows have no state change.

Use words with the fixed first and last anchors, fixed guards
near their ends, and \(u\) left periods followed by \(v\) right
periods. Fine bands for fixed end padding are fixed as well.
Form the mixed difference of span values at \((u,v)=(n,n),
(n,0),(0,n),(0,0)\), with signs \(+,-,-,+\). All wholly same-side
pairs cancel exactly, because the period interiors and anchor
comparisons are unchanged when the opposite side is deleted.
Pairs touching a seam or fixed end padding contribute \(O(n)\)
for fixed \(H,k\). Hence the mixed difference divided by \(n^2\)
tends to \(K(x,y)\).

## 5. Exclusion of every finite positive integer output

Suppose \(tF\), for positive integer \(t\), has a finite nonnegative
integer open vincular expression of maximum length \(d\). Quartic
mean and positivity force each positive term to have at most
four blocks. The span function of an interval-summed statistic is
unique by endpoint deletion, so the span equality is with \(tf\).

Use the preceding independent-zone fixtures with \(H>d\). In the
normalized mixed difference, patterns with at most three blocks
give zero in the limit: the first and last blocks are at the
span endpoints, and at most one block can have \(O(n)\) starts.
For four blocks, pairs whose two interior blocks are wholly on
one side cancel, and pairs touching a seam or fixed end region
have only \(O(n)\) possibilities. Thus only an interior block
wholly on each side contributes to the limit. The outer blocks
are fixed by end padding. For any prescribed local type of an
interior block (including its fine-band sequence), its count in a
period is a sum of nonnegative integer functions of the individual
zone labels: assign every start that sees a payload to that zone,
and assign every fixed guard-only start to a fixed term or to any
one zone. A block of length at most \(d<H\) cannot see two payloads.
Cyclic seam starts are constant. The number of occurrences in
\(n\) periods differs from \(n\) times this count by \(O(1)\).
The relative order of a selected left and right block is determined
by their fine bands, since their bands are disjoint; comparisons
with outer blocks are likewise fixed by fine bands and position.
All of the contributing pattern coefficients are nonnegative
integers. Their normalized mixed difference is therefore a sum of
nonnegative integer pair tables \(M_{ij}(x_i,y_j)\), expanding the
two additive counts and absorbing constant terms into any pair.
It equals \(tK(x,y)\) by the analytic span limit. The rigidity
lemma now gives \(m\mid t\).

Conversely if \(m\mid t\), multiply the literal \((1/m)\)-integral
expression by \(t\), yielding a finite nonnegative integer
expression already at length \(D\). The zero multiplier is
trivial. This proves the theorem.

## 6. Effective finite-length multiplier bound (comparison)

For any fixed maximum input length \(D\), exact saturation
denominators cannot be unbounded. Here is a crude explicit bound
using [A63's sharp finite-test theorem](sharp-finite-test-agent63.md).
For expressions with at most four blocks per positive term put
\[
M_D=\sum_{h=1}^D h!\sum_{b=1}^{\min(4,h)}\binom{h-1}{b-1},
\quad
B_D=\left\lceil (4^D\sqrt{M_D})^{M_D}\right\rceil .
\]
Let \(A\) be the integer evaluation matrix of these patterns on all
permutations through length \(2D-1\). Its entries are at most
\(4^D\). For any integer-valued statistic in this nonnegative
cone, choose a nonnegative solution of \(Ac=F\) with minimum
support. Its positive columns are linearly independent: a
dependence permits moving along one sign of the kernel direction
until a positive coefficient reaches zero without changing \(Ac\).
If there are \(r\) such columns, choose a nonsingular \(r\)-row
minor. Cramer's rule gives an integral vector after multiplying
by its nonzero absolute determinant \(q\). Hadamard gives
\(q\le (4^D\sqrt r)^r\le B_D\). The finite-test equality theorem
extends the equality on the rows to every permutation. Thus
\(qF\) has a nonnegative integer expression at the original length,
and \(\mathrm{lcm}(1,\ldots,B_D)\) is a universal multiplier for
this finite-length quartic cone. If \(F\) has exact denominator
\(m\) in the strong sense of this theorem, \(m\mid q\), so
\(m\le B_D\). In particular as \(m\to\infty\), its minimum input
length is \(\Omega(\log\log m/\log\log\log m)\), using
\(\log B_D=\exp(O(D\log D))\). There is a gap to the factorial
upper bound; no matching lower bound is claimed.

## Exact diagnostic

[Python diagnostic](../sims/factorial_vincular_agent10.py) uses
only exact integer arithmetic: PASS 2,750 arbitrary distinct-rank
word parity checks, 9,984 exact zone costs, 330 whole-period cross
identities, 330 distinct-rank realizations, 1,100 permutation-rank
roundtrips, for \(m=2,3,4,5,7,11,16,23,101,1000,10^{12}\).
The largest tested \(m\) has \(p=15\), \(D=42\).
The arbitrary-output exclusion and uniform-in-\(m\) theorem are
analytic, not inferred from diagnostics. Formalization of the
full argument is not claimed.
