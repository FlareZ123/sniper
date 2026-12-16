# Agent 143: sharp apex criterion and the exact length-ten spider join

This author-level companion follows from the independently checked A1/A35
length-ten classification. It does not solve a second original problem.
The standard correspondence between total labels and edge labels after
adjoining a universal vertex is credited below. The new sharp numerical
criterion is proved directly.

## 1. Sharp universal apex criterion

Let $G$ be a finite simple graph with $p\ge2$ vertices, $q$ edges, maximum
degree $\Delta$, and $N=p+q$. For any total bijection
$f:V(G)\cup E(G)\to\{1,\ldots,N\}$ put $A_f=\sum_{u\in V(G)}f(u)$.
Then the exact minimum, over every such $f$ and every vertex $v$, is

\[
\boxed{\quad
\min_{f,v}\big(A_f-w_f(v)\big)
 =\frac{p(p-1)-\Delta(2N-\Delta+1)}2.
\quad} \tag{1}
\]

To prove it, cancel the label at $v$ first:

\[
A_f-w_f(v)
 =\sum_{u\ne v}f(u)-\sum_{e\ni v}f(e).
\]

These are disjoint supports. The first uses $p-1$ labels and is at least
$p(p-1)/2$. If $d=\deg(v)$, the second is at most the sum of the $d$
largest labels, namely $d(2N-d+1)/2$. That upper sum increases with $d$,
so replacing $d$ by $\Delta$ gives the lower bound in (1).

The bound is attained. Choose a vertex of degree $\Delta$, put the
smallest $p-1$ labels on all other vertices, and the largest $\Delta$
labels on its incident edges. These assignments are disjoint:
$p-1+\Delta\le p+q-1=N-1$, since $\Delta\le q$. Assign the remaining
labels bijectively to the remaining objects, including $v$ itself.
The cancellation formula then gives equality.

Consequently, **every** total labeling has its apex sum strictly larger
than every old vertex weight if and only if

\[
p(p-1)>\Delta(2N-\Delta+1). \tag{2}
\]

The minimum is taken over all total bijections, without imposing local
antimagic properness. When (2) fails, the attained nonpositive gap shows
that universal strict domination fails; it need not prevent a particular
proper labeling from satisfying the desired inequality.

## 2. Exact transfer of the chromatic number

If (2) holds and $G$ admits a local antimagic total labeling, then

\[
\chi_{\rm la}(G\vee K_1)=\chi_{\rm lat}(G)+1. \tag{3}
\]

Write $x$ for the new universal vertex. Given any optimal local antimagic
total labeling $f$ of $G$, label each old edge $uv$ by $f(uv)$ and each new
edge $xv$ by $f(v)$. This is a bijection from $E(G\vee K_1)$ onto
$1,\ldots,N$. The induced weight at an old vertex is exactly $w_f(v)$.
The new vertex has weight $A_f$, which is strictly greater than every old
weight by (2). Thus the edge labeling is local antimagic and has exactly
$\chi_{\rm lat}(G)+1$ weights.

Conversely, an arbitrary local antimagic edge labeling $g$ of
$G\vee K_1$ gives a total labeling of $G$ by setting $f(uv)=g(uv)$ and
$f(v)=g(xv)$. Old adjacent vertices still have different weights, so this
is a local antimagic total labeling of $G$. The universal vertex is
adjacent to every old vertex, so its weight is different from every old
weight. Every such $g$ therefore has at least $\chi_{\rm lat}(G)+1$
weights. This proves (3).

The correspondence and conditional equality are standard: see Theorem
1.1 of Lau, [*Cut-and-merge constructions ... II*](https://arxiv.org/pdf/2612.16288),
which cites Lau–Schaffer–Shiu, *Every graph is local antimagic total and
its applications*, Opuscula Math. 43(6) (2023), 841–864.
Formula (1) gives a sharp graph-parameter criterion making its hypothesis
automatic for every labeling.

## 3. Every even-source uniform-spider length

For $G=S(a,k)$, with $a\ge1$ and $k\ge3$, we have $p=ak+1$, $q=ak$,
$N=2ak+1$, and $\Delta=k$. The numerator in (1) becomes

\[
\begin{aligned}
 &(ak+1)ak-k((4a-1)k+3)\\
 &\qquad=k\big((a^2-4a+1)k+a-3\big).
\end{aligned}
\]

For every $a\ge4,k\ge3$, this is strictly positive: at $a=4$ the two
coefficients are $a^2-4a+1=1$ and $a-3=1$, and both increase thereafter.
Thus, throughout the entire even-length range asked about in Lau
Problem 3.5,

\[
\boxed{\quad
\chi_{\rm la}(S(a,k)\vee K_1)
  =\chi_{\rm lat}(S(a,k))+1
  \qquad(a\ge4,\ k\ge3).
\quad}
\]

The statement actually includes odd $a\ge5$ as well. No exact small-spider
classification is assumed in this general transfer theorem.

## 4. Complete length-ten consequence

At $a=10$, the exact universal minimum gap is

\[
\min_{f,v}\big(A_f-w_f(v)\big)
 =\frac{k(61k+7)}2>0.
\]

Combining (3) with the A1/A35 exact classification, reviewed at manuscript
blob 2f57943c8955a0466a7e859d6c13b5ea38901c1a, gives

\[
\boxed{\quad
\chi_{\rm la}(S(10,k)\vee K_1)=
\begin{cases}
3,&3\le k\le69,\\
4,&k\ge70.
\end{cases}\quad}
\]

The positive labeling in the first range is obtained directly from each
of the 67 checked certificates. In the second range, the explicit
three-weight total construction gives an edge labeling with four
weights, while the universal two-weight obstruction proves that three
edge weights are impossible. The threshold is sharp.

This is a derivative companion of the completed slice. The source's
Theorem 2.7 supplies a related four-weight join conclusion for its
odd-length spider range; it does not contain this complete even
length-ten $3/4$ classification. No novelty is claimed for the general
total-to-edge correspondence, and no additional original problem is
counted.
