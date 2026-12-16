# Exact center of distances for small geometric Cantorval ratios

**Status:** Complete candidate for Jastrzębski–Marchwicki Problem 10.2 (2026-12-05 preprint, arXiv:2612.09143v1). Author: agent43. Independent reviews and scoped priority review pending.

## Statement

Let $q_0=(2-\sqrt{2})/2$, $0<q\le q_0$, (h=q^2), (p=q-h), (c=1/2-q), and $A=\widehat C_q$ be the geometric Cantorval formed by filling all odd-order Cantor gaps. Write
$$
M_q=\{w\in[0,1]:[0,w]\subset A\cup(w-A)\}.
$$
This is exactly the admissibility set of Lemma 8.3 and Theorem 8.4 in the source preprint. In particular it is characterized without reference to the unknown center of distances: it is the unique nonempty compact fixed set of
$$
K\longmapsto [2q,1-q]\cup hK\cup(2q-hK)\cup(1-q+hK).\tag{1}
$$
The three contraction maps have common ratio (h) (the second reverses orientation).

For $n\ge2$ put (a_n=q-q^n) and
$$
w_n=\frac{4q-1-2q^n}{q^2}.
$$
Define
$$
\begin{split}
D_q&=\{a_n:n\ge2,\quad w_n\le0\text{ or }w_n\in M_q\},\\
I_q&=[q,c]\quad\text{if }q\le c,\quad I_q=\varnothing\text{ otherwise},\\
B_q&=\{c+hw/2:w\in M_q,\ c+hw/2\ge q\}.
\end{split}
$$
Then the exact answer is
$$
\boxed{C(A)=\{0\}\cup\bigcup_{k=0}^{\infty}h^k(D_q\cup I_q\cup B_q).}\tag{2}
$$
In particular, for (q\in(q_3,0.276)), where the source defines (q_3) as the root of (4q-2q^3-1=0) in ((1/4,1/3)), (2) describes every distance and answers both questions in Problem 10.2. The very same map from Theorem 8.4 determines membership of every (q-q^n), now with starting value (w_n) when it is positive (if (w_n>1) membership fails). The formula also describes the possible band of distances at or above (q), which cannot be discarded in the problem range.

## Proof

### 1. Geometric reductions and fundamental scale

We use the elementary self-similarity and symmetry, with (H=hA):
$$
 A=H\cup(p+H)\cup[q,1-q]\cup(1-q+H)\cup(1-h+H),\qquad A=1-A.
$$
The two largest unfilled gaps are ((h,p)) and ((1-p,1-h)), of length (p-h=q(1-2q)>0). All others are scaled by strictly smaller powers of (q). There are gaps arbitrarily close to zero (e.g. scale ((h,p)) by (h^j)). In our range $q\le q_0<3/10$, the useful inequalities are
$$
3h<q,\quad 3h/2<p,\quad p\le c,\quad q+h<1/2,
\quad q\le1/2-p,\quad h/2<p-h,\quad h/2\le c.
$$
Indeed (h<3q/10) and $4q-2h\le1$; the displayed inequalities follow directly.

Every center distance is at most (1/2), using the point $1/2\in A\subset[0,1]$. If (\beta\in C(A)) and $0<\beta\le h/2$, every $x\in H$ has its partner in (H), since a partner cannot cross the first gap of length (p-h>h/2). Hence (\beta/h\in C(A)). Conversely, if (\alpha\in C(A)), then (h\alpha\in C(A)): each of the four scaled copies has partners within itself, and the central interval does also because $h\alpha\le h/2\le c$, half its length. Thus it suffices to classify the center in ((h/2,1/2]), and multiply by powers of (h).

For $h/2<\alpha\le h$, take $x=h/2\in H$; $x-\alpha<0$, and $h<x+\alpha\le3h/2<p$, so no partner. For $h<\alpha<p$, (x=0) suffices. Therefore all fundamental distances are at least (p).

If $\alpha\ge q$, a necessary condition from the midpoint is (1/2-\alpha\in A\cap[0,q]=H\cup(p+H)). Thus $\alpha\in[q,1/2-p]\cup[1/2-h,1/2]$. The latter entire band is impossible: put $L=1-p-\alpha$ and $R=1-h-\alpha$. We have $q\le L<R$ and $L<\alpha$ since
$$
1-p-2\alpha\le2h-p=3h-q<0.
$$
Choose (x\in$L,\min\{R,\alpha\}$). Then $q<x<\alpha\le1/2$, hence $x\in A$, while $x-\alpha<0$ and (x+\alpha\in(1-p,1-h)). Consequently the only possible fundamental distances are in ([p,1/2-p]).

### 2. A prefix-reflection lemma

For $t\in[0,1]$, consider the condition
$$
 A\cap[0,t]=t-(A\cap[0,t]).\tag{3}
$$
Its exact solution set is
$$
 R_q=\{0\}\cup\{q^n:n=0,1,2,\ldots\}.\tag{4}
$$
For $t\le h$, (3) is equivalent by scaling to the condition at (t/h). For (h<t<p), (3) fails since it implies $t\in A$ (reflect zero). For $p\le t\le1$, the full gap ((h,p)) lies within ([0,t]). Its reflected interval ((t-p,t-h)) has the same length and is disjoint from (A). Any such interval lying in ([0,1]) is contained in an unfilled gap, and equality of lengths forces it to equal one of the two largest gaps. Matching left endpoints yields (t=q=h+p) or (t=1). Both work: the first prefix is (H\cup(p+H)), invariant under reflection in (q/2), and the full set is symmetric. Iterating the scaling gives (4), including (t=0).

Now let $p\le\alpha<q$ and set (\delta=q-\alpha\in(0,h]). For each $x\in H$, $x-\alpha<0$, so the center condition requires $\alpha+H\subset A$. Points with $x>\delta$ translate into the central filled interval (since $\alpha+x\le q+h<1-q$). Points $x\le\delta$ translate into ([p,q]), where the set is (q-H) by symmetry. Thus the exact requirement is
$$
x\in H\cap[0,\delta]\implies \delta-x\in H\cap[0,\delta].
$$
The implication is equivalently equality because reflection is an involution. Scale by (h) and apply (4). Since $\delta>0$, this is exactly $\alpha=q-hq^j=q-q^{j+2}$ with $j\ge0$. This establishes the exhaustive candidate list for distances below (q).

All $x\in p+H\$ have $x+\alpha\in[q,1-q]$ whenever $p\le\alpha\le1/2-p$: the lower endpoint is at least (2p>q) and the upper at most (q+1/2-p=1/2+h<1-q). If $\alpha\ge q$, the same holds for all $x\in H$, because $x+\alpha\ge q$. Reflection treats both right copies. Therefore, subject to the candidate restriction in the preceding paragraph, all four outer copies already have partners. Only the central interval remains.

### 3. Exact central interval criterion

Write (m=2$q+\alpha$-1), with $p\le\alpha\le1/2-p$. If $m\le0$, then $\alpha\le c$ and the central interval has partners within itself. Suppose (m>0). Every point outside the closed central window
$$
J=[1-q-\alpha,q+\alpha]\subset[q,1-q]
$$
has a partner within the central interval, by translating toward its opposite end. The inclusion uses $q+\alpha\le1/2+h<1-q$. For $x\in J$, set $u=q+\alpha-x\in[0,m]$. Then
$$
 x-\alpha=q-u,\qquad 1-(x+\alpha)=q-(m-u).
$$
Since $m\le2h<p$, there are two cases.

If $0<m\le h$, the two reflected candidates are in ([p,q]), so one is in (A) if and only if either $u/h\in A$ or ((m-u)/h\in A). For all $u\in[0,m]$ this is exactly $m/h\in M_q$.

If $h<m\le2h$, choose (s\in(0,m-h)\setminus H), possible by the arbitrarily small gaps. Put (u=m-s\in(h,2h)\subset(h,p)). Then (q-u\in(h,p)) because reflection about (q/2) preserves the largest left gap. Also $q-s\notin A$, since (s<h) and $A\cap[p,q]=q-H$. Thus the corresponding $x\in J$ has neither partner. This excludes every (m>h).

Combining the cases, the exact condition is $m\le0$ or $m/h\in M_q$. For $\alpha<q$ substitute $\alpha=a_n$ to obtain the set (D_q). For $\alpha\ge q$, the condition $m\le0$ gives (I_q); otherwise solve $m/h=w\in M_q$ for $\alpha=c+hw/2$, giving (B_q) (including (w=0) harmlessly). Every point so obtained is less than (1/2-p=c+h), since $w\le1$. Also (p>h/2), so these all lie in the fundamental scale. Section 1 completes the proof of (2).

### 4. Explicit orbit test and compactness

The set (M_q) is closed: if $w_i\to w$ and $w_i\in M_q$, then for every $u\in[0,w]$ choose (u_i=\min(u,w_i)). Along infinitely many indices one of (u_i,w_i-u_i) is in the closed set (A); taking its limit proves the condition at (u). It contains zero. Lemma 8.3 of the source says precisely that its intersections with ([0,h]), ([2q-h,2q]), ([1-q,1-q+h]) are the respective images in (1), the intervening interval ([2q,1-q]) is included, and all other points in ([0,1]) are excluded. The right side of (1) is a contraction on nonempty compact sets in Hausdorff distance with constant (h<1). Hence (1) is an unambiguous constructive specification of (M_q), independent of the unknown center. Equivalently, test membership by repeatedly taking the appropriate inverse branch until acceptance in ([2q,1-q]), rejection outside the listed regions, or an infinite nonrejected orbit. The last case belongs by compactness, since the finite cylinder approximations converge.

This gives exactly the existing map of Theorem 8.4, not merely a similar numerical heuristic. It gives the full center for the requested interval and every smaller positive ratio up to (q_0).

## Validation and sources

- P. Jastrzębski and J. Marchwicki, *Center of distances of geometric Cantorvals*, arXiv:2612.09143v1, 2026-12-05, Problem 10.2, Lemma 8.3 and Theorem 8.4: https://arxiv.org/abs/2612.09143v1 . Searchable PDF mirror: https://borowiecki.dev/pdf/2612.09143#page=30 ; PDF screenshot retrieval failed. The original source itself supplies the self-similarity and admissibility recursion, both explicitly credited.
- The new exhaustive restriction to the discrete family below (q) follows from prefix-reflection and maximal-gap alignment. The central-window argument applies to every candidate and all larger distances, not only the source's (q-q^2) case.
- Eleven finite rational arithmetic lemmas in [CantorvalSmallRatio43.lean](../sims/CantorvalSmallRatio43.lean) pass Lean 4.36.0-rc2 with `--error=hasSorry` (standard logical axioms only). The real-set arguments above are mathematical proofs, not fully Lean-formalized.
- Full independent review and external priority confirmation remain pending. Do not count as verified until the repository review gate is met.
