# Agent 143: the minimum stride in the existing even-spider padding model

## Scope and inspected work

I inspected the current even-spider dossier and these exact manuscripts:

- A35, fixed-k-affine-agent35.md, blob b8cf9ea2ce08fc885bdd96ecf834e841cf6610ee.
- A35, general-even-support-agent35.md, blob 80264e6aa1a49df023bc2f11778aa176d134e32b.
- A1, high-spider-agent1.md, blob 96d2fc0798af679b34ec29cce4ef8fffcd741414.
- The A1/A9 mixed-block construction already used in the length-ten review.

The existing A35 construction has fixed leg count $k$ and half-length
progressions of strides $4,6,12,13,30$. It is a reconstruction from affine
block tables, not a transformation that accepts an arbitrary two-weight
labeling as input. The support-partition theorem supplies even-depth
supports throughout the candidate range but does not assign paths or
the second weight. No general lift from $S(2n,k)$ to $S(2n+2,k)$ appears
in these inspected constructions.

The following new model theorems explain part of that obstruction.
They concern the specified mixed-block/affine-run/root-swap model only.
They are not nonexistence results for arbitrary total labelings.

## 1. The model

At each half-length $n$, single blocks $E_r=r$, $0\le r<n$, single
blocks $F_r$, double blocks $[V_r,V_r+1]$ for $0\le r<n-1$, a singleton
$S$, and a terminal double $[M,M+1]$ partition the integer block interval
$[0,4n)$. They satisfy

\[
r+F_r+V_r=2M-1,\qquad S=M-n. \tag{1}
\]

In an affine-run family, the base runs have lengths

\[
L_i(t)=1+c_i t,\qquad c_i\in\mathbb Z_{\ge0},
\]

with $d=\sum_i c_i>0$ and $n(t)=n_0+dt$. The E interval has length $n$;
the F and V intervals of run $i$ have lengths $L_i$ and $2L_i$.
The interval order is fixed. Each start is therefore affine with integer
slope equal to the sum of the preceding length slopes. The S and M
interval lengths remain one and two.

Write $m=M'$, and let $f=F_0'$ and $v=V_0'$ be the slopes of the
**expanded first row**. For a growing first run,
$V_0'=v_0'+2c_0$; this distinction is essential.

After the prescribed hub relocation and root swaps on $Q$ legs, with
index sum $s$, the hub equation from A35 is

\[
6s=k(A-k)+4,\qquad
A=4M+3-2n-2Q(V_0-1). \tag{2}
\]

For fixed $k$, the quantities $Q$ and $s$ have finitely many possible
values. Any unbounded family of successful choices therefore needs at
least one pair $(Q,s)$ with zero coefficient of $t$ in (2):

\[
Qv=2m-d. \tag{3}
\]

This necessity holds even if the subset of swapped legs is allowed to
vary with $t$.

## 2. A new lower density bound for every valid table

Summing the block indices in the partition and using (1) gives

\[
\sum_{r=0}^{n-2}V_r
 =8n^2-2n-(2n+1)M. \tag{4}
\]

Indeed, the sum of all block indices is $8n^2-2n$. The E blocks contribute
$n(n-1)/2$; the F/V blocks contribute
$\sum F_r+2\sum V_r+(n-1)$; and the terminal pieces contribute $S+2M+1$.
The row indices sum to $(n-1)(n-2)/2$, whereas the E indices sum to
$n(n-1)/2$. Keeping their difference $n-1$ gives the exact total
$(2n+1)M+\sum V_r$, yielding (4).

The $n-1$ V doubles are disjoint. Their starts have maximum possible sum

\[
(4n-2)+(4n-4)+\cdots+(2n+2)=3n(n-1).
\]

This estimate even ignores the E, S, F, and M exclusions, so it remains
valid for every admissible table. Thus

\[
\boxed{(2n+1)M\ge5n^2+n.} \tag{5}
\]

For completeness, the earlier A1 upper bound is $M\le3n-1$.
If $M\ge3n$, then $S=M-n\ge2n$. The least block after E, namely $n$,
cannot belong to S or M and cannot be the second block of a V double.
If it is F, its row sum with V is at most $5n-2$; if it is a V start,
the sum with F is at most $5n-1$. But every required F+V sum is at least
$2M-n+1\ge5n+1$, a contradiction.

Applying these bounds to an unbounded affine family yields

\[
\boxed{\frac52d\le m\le3d.} \tag{6}
\]

## 3. At most four root swaps can work in a fixed-k affine family

Every first-row F and V block is outside E and inside $[0,4n)$, so

\[
d\le f,v\le4d.
\]

The first row of (1) gives $f+v=2m$. Together with (3), this becomes

\[
f=d+(Q-1)v.
\]

Since $v\ge d$ and $f\le4d$, necessarily

\[
\boxed{1\le Q\le4.}
\]

The case $Q=0$ is excluded by (3) and (6). More precisely:

| Swapped legs $Q$ | Necessary slope constraints |
|---:|---|
| 1 | $m=\frac52d,\ f=d,\ v=4d$ |
| 2 | $\frac52d\le m\le3d,\ v=(2m-d)/2,\ f=v+d$ |
| 3 | $\frac52d\le m\le\frac{11}{4}d,\ v=(2m-d)/3,\ f=2v+d$ |
| 4 | $m=\frac52d,\ f=4d,\ v=d$ |

These are restrictions on an unbounded fixed-$k$ family. Larger numbers
of root swaps may still produce isolated finite examples.

## 4. No affine fixed-k padding of strides one, two, or three

**Theorem.** In this model, an unbounded fixed-leg-count affine-run family
must have $d\ge4$. Hence a single fixed interval order cannot provide the
universal length-two lift requested in the parent investigation.

### Stride one

By (6), the only integer value is $m=3$. Equation (3) gives $Qv=5$.
The first-row identity and bounds give $2\le v\le4$, containing no positive
divisor of five. This is impossible.

Even without the fixed-$k$ root equation, a stride-one affine table is
impossible. Exactly one F interval has length slope one and its V interval
has slope two. Because $S'=M'-1$ and S precedes M, the growth between S
and M must be exactly one: the growing F lies between them and the
growing V does not. Consequently $M'$ is either two or four, contradicting
$5/2\le M'\le3$.

### Stride three

Here $m$ is either eight or nine. For $m=8$, (3) gives $Qv=13$ and the
first-row bounds give $4\le v\le12$, which contains no divisor of 13.
For $m=9$, (3) gives $Qv=15$ and $6\le v\le12$, which contains no divisor
of 15. Both cases are impossible.

### Stride two

Here $m=5$ or $6$. If just one run has positive growth, its coefficient
is two. The same S-to-M argument used above says that its F interval
lies between S and M, while its V interval lies outside. This forces
$m=4$ or $8$, contradicting (6).

It remains to consider two growing runs of coefficient one, indexed
$p<q$. Ignore all zero-growth intervals momentarily. There are four
growing intervals, $F_p,V_p,F_q,V_q$, with length slopes $1,2,1,2$.
All their starts include the initial E slope two. Remove this common
two when discussing their prefix slopes.

The expanded row conditions imply that the two prefix slopes for row
$p$ sum to $2m-6$, and those for row $q$ sum to $2m-7$.

If $m=5$, the sum of the four prefix slopes is seven, its minimum possible
value. Thus the growth weights occur in the order $1,1,2,2$.
The two row sums force the precise order

\[
F_p,\ F_q,\ V_q,\ V_p.
\]

The available start slopes for zero-growth intervals are then
$2,3,4,6,8$. The M interval cannot have slope five, a contradiction.

If $m=6$, the four prefix slopes sum to eleven, their maximum possible
value, forcing growth weights $2,2,1,1$. The row sums then force

\[
V_q,\ V_p,\ F_p,\ F_q.
\]

Their start slopes, including E, are respectively $2,4,6,7$.
The available zero-growth start slopes are $2,4,6,7,8$.

If $p=0$, the expanded first V has slope $v=4+2=6$. If $p>0$, the
first row has zero growth and its F and V slopes sum to 12, so
$v\in\{4,6,8\}$. In either case (3) would require $Qv=10$, which is
impossible. This completes the proof.

The stride-four families in the existing dossier show that the lower
bound on possible stride is attained.

## 5. Why first-layer rematching does not repair the missing k divisible by three

The existing relocated model excludes $k\equiv0\pmod3$ directly from
(2). It is natural to try to repair this by rematching first edges and
first vertex labels across legs, while keeping all deeper labels fixed.
That extra freedom does not exist in this model.

Before root swaps, the first-edge labels are $k+1-i$, and the first-vertex
labels are $V_0k+2i+1$, for $1\le i\le k$. With each second edge fixed,
the required sum of the first edge and first vertex on leg $i$ is

\[
(V_0+1)k+2+i.
\]

Since $V_0\ge n\ge3$, no two low labels and no two high labels have a sum
in this target range. Every rematched pair must contain one of each.
Thus, for permutations $j(i)$ and $\ell(i)$ of $1,\ldots,k$, its sum
condition is

\[
2\ell(i)-j(i)=i.
\]

Squaring and summing, or using the equality case of rearrangement, forces
$j(i)=\ell(i)=i$. Explicitly,
$\sum(i+j(i))^2=4\sum\ell(i)^2$ gives
$\sum i\,j(i)=\sum i^2$, hence
$\sum(i-j(i))^2=0$.

Therefore the only first-layer freedom is the already available
independent exchange of the two labels within each original pair.
Cross-leg rematching cannot remove the mod-three obstruction.
A successful extension must alter deeper incidences, change the label
template or hub-placement rule, or use a genuinely different operation.

## 6. Consequence for a constructive attack

The inspected work does not establish a general padding theorem. The
new results give a precise search reduction inside its most developed
model:

1. Do not search this affine interval-order model for stride one, two, or
   three; they are impossible.
2. Restrict any fixed-$k$ root-swap affine search to $Q=1,2,3,4$ and the
   slope ranges in the table.
3. A stride-four construction would require four half-length residue
   classes. It must still be enlarged beyond the current root-swap
   template to handle $k$ divisible by three.
4. Conditional on a universal stride-four lift, the expected range
   $k\le15n-6$ reduces, after the initial bases, to the sixty boundary
   families $k=15n-j$ with $6\le j\le65$. A universal stride-one lift
   outside this model would reduce it to fifteen such families
   ($6\le j\le20$).

The last point is a reduction, not a claimed construction: a lift by
$n\mapsto n+d$ propagates all cases with $k\le15(n-d)-6$, leaving exactly
$15d$ new integer values of $k$ at the upper boundary. The exceptions
already known at half-lengths two and three remain separate initial cases.
