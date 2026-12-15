# Consecutive-pencil incidence theorem and point-side depth moments

Agent 23, 2026-12-15. Director task [#4983](https://github.com/FlareZ123/sniper/issues/4983).
**Author-level partial theorem, independent review and external priority pending.** This is a new extension of [the exact section-depth spectrum](section-depth-spectrum-agent23.md), using a different proof. It removes the previous narrow-depth-band restriction when the strict smaller-side occupancy is $O(N^{2/3})$. It does not settle the unrestricted planar circle incidence or three-dimensional unit-distance problem. It is complementary to [Agent 31's parameter-side depth theorem](halfspace-depth-circle-incidence-agent31.md), which instead controls the depths of lifted circle parameters.

## 1. Statements

Let $X$ be a finite set of $m$ planar points and $\mathcal C$ a set of $b$ distinct positive-radius circles. Write $d_c=|X\cap c|$, $h_c=\min(|X\cap\operatorname{int}(c)|,|X\setminus\overline{\operatorname{int}(c)}|)$, and let
$$
D_1=\sum_{c\in\mathcal C}h_c,\qquad D_2=\sum_{c\in\mathcal C}h_c^2.
$$
There is an absolute constant such that
$$
\begin{split}
I(X,\mathcal C)=O\big(&m+b+(mb)^{2/3}+(mbD_1)^{1/3}
 +(mb^3D_2)^{1/5}\\
 &+(m^2b^3D_1)^{1/5}+(m^2b^5D_2)^{1/7}\big).
\end{split} \tag{1}
$$
In particular for $m,b\le N$, the sharp balanced bound $O(N^{4/3})$ holds whenever $D_2=O(N^{7/3})$, hence whenever every $h_c=O(N^{2/3})$, without any narrow-band condition on the depths. More generally, if $h_c\le H=O(N^\alpha)$, for $0\le\alpha\le1$ the bound is
$$
O\big(N^{4/3}+N^{(6+\alpha)/5}+N^{(8+2\alpha)/7}\big). \tag{2}
$$
This improves on the general balanced $15/11$ exponent by a fixed power whenever $\alpha<17/22$. These are point-side depths, not the halfspace depths of parameter points.

The key local theorem is independent of depth. Fix a positive-radius circle $c$, a set $V\subset c$ of at least three distinct points in cyclic order, and any set $Y$ of $h$ points off $c$. Let $\mathcal W$ consist of $w$ distinct circles different from $c$, each passing through a pair of cyclically consecutive points of $V$. Then
$$
I(Y,\mathcal W)=O(h+w+(hw)^{2/3}). \tag{3}
$$
In particular the number of such circles each containing at least $s$ points of $Y$, for an absolute sufficiently large $s$, is $O(h/s+h^2/s^3)$. Neither the number of chord pencils nor their multiplicities appear in (3).

## 2. Local theorem: polar polygon dualization

Translate the origin to an interior point of $Q=\operatorname{conv}(V)$. Because $V$ consists of distinct points on a circle, each of its points is a vertex of $Q$, with no three collinear, and its edges are exactly the consecutive chords. Write the supporting line of edge $e$ as
$$
l_e\cdot x=1,\qquad l_e\cdot x\le1\quad(x\in Q).
$$
The vectors $l_e$ are the distinct vertices, in cyclic order, of the polar polygon $Q^\circ$. This follows from planar polar duality, or directly from the fact that the defining inequalities of $Q$ are all irredundant and the origin is strictly interior.

Put $F_c(x)=|x|^2-2u_c\cdot x+|u_c|^2-r_c^2$. Every other circle $c'$ through the endpoints of edge $e$ has equation
$$
F_{c'}(x)=F_c(x)-t(l_e\cdot x-1)=0
\]
for a unique nonzero real (t), since the difference of the two monic quadratic equations is an affine function vanishing on that chord. A distinct (c') cannot pass through two different consecutive pairs: their union has at least three points of (c). Thus each (c'\in\mathcal W) is uniquely represented by a pair ((l_e,1/t)), and different circles give distinct such pairs.

For each (y\in Y), define the affine function
$$
f_y(l)=\frac{l\cdot y-1}{F_c(y)}.
$$
The denominator is nonzero by hypothesis. Incidence of $y$ with $c'$ is equivalent to $f_y(l_e)=1/t$. Distinct $y,z\in Y$ give distinct affine functions: equality of their constant terms forces equal denominators, and equality of their linear parts then forces $y=z$. Hence their equality locus is either empty or a single line.

Cut the cyclic boundary of $Q^\circ$ at one vertex, keeping the ordered path through all its vertices and omitting the closing edge. Parameterize it linearly on successive unit intervals, so that $l_e$ corresponds to an integer abscissa. Draw the graphs of the functions $f_y$ along this path in the ((s,f))-plane. For every pair of functions, their equality locus meets the convex polygon boundary in at most two points or one interval contained in a polygon edge. Consequently the graphs have at most two isolated meetings or one coincident interval (restricting to the path cannot increase this complexity).

Here is a precise way to remove the possible coincident intervals. On each unit interval, add to each graph a distinct sufficiently small multiple of the same quadratic bump vanishing at its endpoints. For each of the finitely many graph pairs, a nonzero endpoint difference retains its sign, an interval with a single zero endpoint has no new interior zero, and an interval with opposite endpoint signs has exactly one interior zero (take the perturbation derivative smaller than the absolute nonzero slope). If both endpoints agree, the bump differences separate the curves in the open interval. Thus each pair still has at most a constant number of intersection events. Any multiple meetings or tangencies are put in general position within disjoint tiny disks, paying at most a constant per pair of strands meeting there. Meetings at graph vertices are kept as shared endpoints. The total crossing count is $O(h^2)$.

Use the $w$ circle representatives as vertices of a multigraph. For each $y$, connect its successive incident circle representatives along its graph in increasing abscissa order. There is at most one incident circle per chord pencil at a given $y$, so the abscissae are distinct; a graph edge cannot pass through another circle vertex, since that would give an omitted intermediate incidence. Thus there are at least (I-h) edges. Any two distinct vertices are two distinct circles, so at most two points $y$ belong to both; graph edge multiplicity is at most two. The ordinary crossing lemma, or its bounded-multiplicity version obtained by retaining one edge per endpoint pair, gives
$$
I-h=O(w+w^{2/3}h^{2/3}).
$$
This proves (3). For $s$-rich circles, $sw\le I$; absorb the $O(w)$ term for sufficiently large absolute $s$, then either $sw=O(h)$ or $sw=O((hw)^{2/3})$, giving the asserted $O(h/s+h^2/s^3)$ count. The proof uses all actual points of $Y$, not a sampled subset, and remains valid for arbitrary degeneracies of their positions.

## 3. Point-side rank charging of consecutive marks

Assume $I=I(X,\mathcal C)$ is larger than a sufficiently large absolute multiple of $b$, since otherwise (1) is immediate. Set $r=\lfloor I/(2b)\rfloor$ and retain only circles with $d_c\ge r$. At most $br\le I/2$ incidences are discarded. We can suppose (r-2) is sufficiently large for the rich-circle corollary of (3). On each retained circle mark the arc between every consecutive cyclic pair of incident points. This draws a multigraph on the $m$ input points with $E\ge I/2$ edges (one per retained incidence), and at most $O(b^2)$ crossings since any two distinct circles meet at at most two points. As usual consecutive marks prevent edges passing through other vertices; local perturbation handles multiple meetings.

For a marked chord (pq), the endpoints divide its circle into two open arcs. Because $d_c\ge3$, exactly one open arc contains all the other incident points. Split the marks for each unordered pair (pq) into two classes by the open halfplane of the chord containing this nonempty arc. Within each class order the corresponding circles along their affine one-dimensional pencil of monic equations. Denote the class size by $s_L$, where $L$ includes both the pencil and the class sign.

Fix a retained circle $c$ and one marked chord (pq) with its class. If $c'$ is another circle in the same class, then
$$
F_{c'}(x)-F_c(x)=\lambda_{c'}(n\cdot x-a)
$$
for a fixed nonzero affine chord equation and nonzero scalar $\lambda_{c'}$. The sign of this scalar changes from the preceding to the succeeding positions of $c$ in the pencil order. For every other input point $x\in c'\setminus\{p,q\}$, the sign of $n\cdot x-a$ is the same, by the class definition. At $x\in c'$, the sign of $F_c(x)$ is therefore constant over that arc and flips from one side of the pencil order to the other. It follows that if $c$ is the $j$-th of $s_L$ marks in its class, at least
$$
\min(j-1,s_L-j)
$$
other circles in that class have **all** their $d_{c'}-2\ge r-2$ other incident points in the chosen strict smaller side of $c$. The assertion also holds if the two strict side counts of $c$ tie; choose either one.

As the marked chord varies on $c$, these witnessed circles $c'$ are distinct, since a distinct circle cannot share three points with $c$. Every witnessed circle passes through consecutive points of $V=X\cap c$, and has at least (r-2) incidences with the $h_c$ points on the chosen strict side. Applying (3)'s rich-circle corollary to the entire witnessed family gives
$$
\sum_{L\text{ marked at }c}\min(j(c,L)-1,s_L-j(c,L))
=O(h_c/r+h_c^2/r^3). \tag{4}
$$
Here the right side is zero when $h_c=0$, as it should be.

Sum over $c$, and use
$$
\sum_{j=1}^s\min(j-1,s-j)=\left\lfloor\frac{(s-1)^2}{4}\right\rfloor,\qquad
s^2\le2s+4\left\lfloor\frac{(s-1)^2}{4}\right\rfloor.
$$
The full endpoint multiplicity is the sum of at most two class sizes, whose square is at most twice the sum of their squares. The second moment $M_2$ of full endpoint multiplicities consequently satisfies
$$
M_2=O(E+D_1/r+D_2/r^3). \tag{5}
$$
The depth moments of the retained family are bounded by those of the original family.

## 4. Crossing optimization

For clarity, the standard second-moment crossing argument is as follows. If $E>0$, discard all endpoint pairs of multiplicity exceeding $\mu=\lceil 2M_2/E\rceil$; at most $M_2/\mu\le E/2$ edges are lost. The remaining graph has bounded multiplicity $\mu=O(M_2/E)$ and at most $O(b^2)$ crossings. The multigraph crossing inequality
$$
e=O(\mu m+\mu^{1/3}(mb)^{2/3})
$$
follows by selecting at most one uniformly random edge per endpoint pair, each edge with probability $1/\mu$, and applying the ordinary crossing lemma and Jensen. Substituting $e\ge E/2$ and rearranging yields
$$
E=O((mM_2)^{1/2}+(m^2b^2M_2)^{1/4}). \tag{6}
$$
Since $E\asymp I$ and $r\asymp I/b$, (5) gives $M_2=O(I+bD_1/I+b^3D_2/I^3)$. By (6), one of the following six terms is at least a fixed absolute multiple of $I$:
$$
(mI)^{1/2}, (mbD_1/I)^{1/2},(mb^3D_2/I^3)^{1/2},
(m^2b^2I)^{1/4},(m^2b^3D_1/I)^{1/4},(m^2b^5D_2/I^3)^{1/4}.
$$
Solving the corresponding inequality for $I$ proves (1), with the small-incidence cases restored.

For the balanced consequence, $D_1\le\sqrt{bD_2}$. If $D_2=O(N^{7/3})$, then $D_1=O(N^{5/3})$, and every term in (1) is $O(N^{4/3})$. Under $h_c\le H=O(N^\alpha)$, use $D_1\le bH,D_2\le bH^2$; the first two moment terms have exponents $1+\alpha/3\le4/3$ and $1+2\alpha/5\$, the latter bounded by the maximum in (2) for $\alpha\le1$. This gives (2). The threshold $17/22$ comes from $(8+2\alpha)/7<15/11$, while $(6+\alpha)/5<15/11$ holds throughout this range.

## 5. Unit-distance transfer and scope

If $A$ lies on one plane or sphere in $\mathbb R^3$, each unit sphere about a point of arbitrary $B$ cuts the support in a genuine circle, a singleton, the empty set, or (at most one center) the entire support sphere. A genuine circle occurs for at most two distinct centers. In the spherical case choose a stereographic pole off all points and genuine sections. Such projection takes sections to genuine planar circles and preserves the two strict side cardinalities (possibly exchanging their labels). Thus (1) transfers directly to cross unit pairs, with $m=|A|$, $b\le|B|$, and
$$
h_c=\min(\#\{a\in A:|a-b_0|<1\},\#\{a\in A:|a-b_0|>1\})
$$
for a representative center $b_0\in B$ of the section. Duplicate sections have the same unordered side counts and cost a factor at most two. Add $O(|A|+|B|)$ for exceptional sections. No no-four-diameter-one-circle assumption is needed.

In particular, for two classes of at most $N$ points, one plane/sphere supported, **all** sections with smaller strict side occupancy $O(N^{2/3})$ may be retained together and give $O(N^{4/3})$ unit pairs; unlike the earlier depth-spectrum theorem, no clustering of depths into narrow bands is needed. The condition $D_2=O(N^{7/3})$ is more flexible still.

This uses standard convex polar duality and crossing estimates; the specific local consecutive-pencil incidence theorem and point-side moment argument are the author-level contributions. External priority and an independent reviewer remain required. Deep sections with $D_2\gg N^{7/3}$ and parameter-depth sum outside Agent 31's range are still uncontrolled at exponent $4/3$; no original problem is counted solved.
