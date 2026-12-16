# Complete continuity classification of geometric Cantorval centers

**Status:** Complete candidate for Jastrzębski–Marchwicki Problem 10.4 (arXiv:2612.09143v1, submitted 2026-12-05). Agent43. Independent review and priority clearance pending.

## Statement

Let $A_q=\widehat C_q$ be the odd-gap-filled geometric Cantorval, $0<q<1/2$. Let $q_0=(2-\sqrt2)/2$ and let $q^*$ denote the unique root of $2q^3-q^2-3q+1=0$ in $(q_0,1/3)$. Define the three similarities, acting on $[0,1]$ for $0<q\le1/3$,
$$
T_{q,0}(x)=q^2x,\qquad T_{q,-}(x)=2q-q^2x,\qquad
T_{q,+}(x)=1-q+q^2x.
$$
For an infinite word $s\in\{0,-,+\}^{\mathbb N}$ define
$$
\pi_s(q)=\lim_{k\to\infty}T_{q,s_1}\circ\cdots\circ T_{q,s_k}(0),
\qquad w_n(q)=\frac{4q-1-2q^n}{q^2}\quad(n\ge2).
$$
For each finite $n\ge3$ let $Q_n(s)$ be the unique root of $w_n(q)=\pi_s(q)$ on $[1/4,q_0]$; for $n=2$ take the root on $[q_0,1/3]$. Put
$$
P_n=\{Q_n(s):s\in\{0,-,+\}^{\mathbb N}\}.
$$

**Theorem.** The discontinuity set of the Hausdorff-metric-valued map $q\mapsto C(A_q)$ on the *whole* interval $(0,1/2)$ is exactly
$$
\boxed{\mathcal D=\bigcup_{n=2}^\infty P_n.}\tag{1}
$$
In particular, for $q<0.276$ discontinuity occurs precisely when $q$ is a boundary point of the admissibility parameter set for at least one of the distances $q-q^n$, $n\ge3$. There are **no additional discontinuities** caused by the band of fundamental distances at or above $q$. Every $P_n$ is a compact Cantor set. For $n\ge3$, $P_n\subset(1/4,0.276)$. The set of continuity points includes $(0,1/4]$, and all $(q^*,1/2)$.

Moreover define $P_\infty$ by replacing $w_n(q)$ with $w_\infty(q)=(4q-1)/q^2$ and taking roots on $[1/4,q_0]$. Then
$$
\overline{\mathcal D}=\mathcal D\cup P_\infty,
\qquad
\dim_H\mathcal D=\dim_P\mathcal D=
\underline{\dim}_B\mathcal D=\overline{\dim}_B\mathcal D
=\frac{\log3}{2\log(1/q^*)}.
$$
The same dimension equalities hold for its closure. Thus the discontinuity set is null, meagre, nowhere dense, not closed, and of positive fractal dimension. Continuity holds at $q=1/4$ although discontinuities accumulate there. This solves both remaining parameter ranges in Problem 10.4 and specifies the entire discontinuity set, not just almost-everywhere continuity.

## Dependencies and notation

The proof uses the [companion P10.2 exact small-ratio classification](../../geometric-cantorval-small-ratio-center/im-results/classification-agent43.md) (pinned blob c3208098dd2ca90bf621862958140701c5d4b748), the [P10.1 triviality proof near one half](../../geometric-cantorval-trivial-center-near-half/im-results/gap-alignment-agent43.md) (blob 9d6b90dd34d7c3eac7d1d468ee6ed9ddb4f73cc3), and source Theorem 8.12 on the middle parameter interval. For the dimension of $P_2$ we may use the [companion P10.3 proof](../../geometric-cantorval-infinite-itinerary-dimension/im-results/dimension-agent43.md) (blob 02badaa01c4f2e353cbf285a116a818df03e86c6), or the direct coding estimate in Section 5 below. All three companion proofs are complete candidates awaiting independent verification; the mathematical dependencies are explicit.

Set $h=q^2$, $p=q-h$, $c=1/2-q$, $I=[2q,1-q]$. For $q\le q_0$ the P10.2 classification says
$$
C(A_q)=\{0\}\cup\bigcup_{k\ge0} h^k S(q),\qquad
S(q)=D_q\cup I_q\cup B_q,\tag{2}
$$
where
$$
\begin{split}
D_q&=\{a_n(q)=q-q^n:n\ge2,\ w_n(q)\le0\text{ or }w_n(q)\in M_q\},\\
I_q&=[q,c]\text{ if }q\le c,\quad \varnothing\text{ otherwise},\\
B_q&=\{c+hw/2:w\in M_q,\ c+hw/2\ge q\},\\
M_q&=I\cup T_{q,0}(M_q)\cup T_{q,-}(M_q)\cup T_{q,+}(M_q).
\end{split}
$$
The last equality is the unique compact fixed set from source Lemma 8.3. Below $q$ only the individual $a_n$ are possible at the fundamental scale. The positive fundamental distances belong to $[p,1/2]$, with $p>h/2$, so all positive lower-scale distances are separated from them.

## 1. Boundary and gaps of the admissibility set

Let $b=1/(1+q)$, the fixed point of $T_{q,+}$. For $0<q<1/3$, all three maps send $[0,b]$ into itself, as does the seed interval $I$. Indeed $2q<1-q<b$ and $1-q+hb=b$. The fixed point equation gives $\min M_q=0$, $\max M_q=b$. The pure three-map attractor
$$
K_q=\{\pi_s(q):s\in\{0,-,+\}^{\mathbb N}\}
$$
has exactly the same extrema, since the constant zero and constant plus words give $0$ and $b$. For any finite word $v$ write $T_{q,v}$ for the composition in its written order, with the empty word acting as the identity. Iterating (2) and taking limits yields
$$
M_q=K_q\cup\bigcup_{v\text{ finite}}T_{q,v}(I).\tag{3}
$$
The three hulls are $[0,hb]$, $[2q-hb,2q]$, and $[1-q,b]$. Together with $I$ they cover the hull $[0,b]$ except the gap
$$
G_q=(hb,2q-hb).
$$
The three hulls are pairwise disjoint, and the second and third touch $I$ only at its endpoints. Therefore the exact list of open complementary gaps inside $[0,b]$ is $T_{q,v}(G_q)$ for all finite words $v$. Each is disjoint from $M_q$ and has endpoints in $K_q$, hence is a full component of the complement. Conversely if a point is neither in any of these gaps nor in any image of $I$, it belongs to a nested sequence of hulls whose lengths tend to zero, hence to $K_q$.

The interior of $M_q$ is the union of the interiors of the intervals $T_{q,v}(I)$. Each point in $K_q$ is approached by gaps at arbitrarily deep cylinders of its code, while the seed-interval endpoints lie in $K_q$ as $T_{q,-}(0)$ and $T_{q,+}(0)$, as do their images. In particular
$$
\partial M_q=K_q.\tag{4}
$$
Also, if $w\in M_q$ has a gap immediately to its right (there is an $\eta>0$ with $(w,w+\eta)\cap M_q=\varnothing$), then either $w=b$ or $w$ is a left endpoint of a gap $T_{q,v}(G_q)$. In both cases
$$
w=T_{q,u}(b)\quad\text{for a finite word }u\text{ of positive orientation}.\tag{5}
$$
Here positive orientation means an increasing composition; the empty word is allowed. Indeed for an increasing $T_{q,v}$ the left endpoint is $T_{q,v0}(b)$, while for a decreasing one it is $T_{q,v-}(b)$, again an increasing composition. This exact endpoint description is the key to treating the moving band boundary.

The set-valued map $q\mapsto M_q$ is continuous, in fact $3$-Lipschitz on $(0,1/3)$: for fixed $x\in[0,1]$ each of the three maps has parameter derivative of magnitude at most $2$, and each is $1/9$-Lipschitz in $x$. Starting with a constant or with $x(q)$ equal to a fixed convex combination of $2q$ and $1-q$ (Lipschitz constant at most $2$), the compositions in (3) have parameter Lipschitz bound $3$ by the induction $2+(1/9)3\le3$. The infinite limits have the same bound, since the convergence of length-$k$ compositions is uniform. Every point in (3) can thus be matched using the same code and convex combination at the new parameter, proving the Hausdorff estimate. This argument also proves that every pure-code function $\pi_s$ is $3$-Lipschitz.

## 2. Admissibility boundary equals the explicit parameter Cantor set

For $n\ge3$ let
$$
E_n=\{q\in(0,q_0):w_n(q)\le0\text{ or }w_n(q)\in M_q\}.
$$
By continuity of $M_q$ and $w_n$, each $E_n$ is relatively closed. It contains $(0,1/4]$ in its interior, for fixed finite $n$, since $w_n(1/4)<0$. On $[1/4,q_0]$,
$$
w_n'(q)=\frac{2-4q}{q^3}-2(n-2)q^{n-3},
\qquad 27<w_n'(q)\le64.\tag{6}
$$
To see the uniform lower bound, $q_0<3/10$ and the first term exceeds $29$ there. For $k=n-2\ge1$ the sequence $kq^{k-1}$ decreases from $1$, because $(k+1)q/k\le 2q<1$; hence the subtracted term is at most $2$. The upper bound follows from $q\ge1/4$ and $2-4q\le1$. In particular, if $f$ is any of the $3$-Lipschitz code or endpoint functions above, then
$$
24(r-q)\le(w_n(r)-f(r))-(w_n(q)-f(q))\le67(r-q)
\quad (1/4\le q\le r\le q_0).\tag{7}
$$
At $q=1/4$ we have $w_n<0$, and at $q=q_0$ we have $w_n=2-2q_0^{n-2}>1$. Since all code functions take values in $[0,1]$, (7) proves existence and uniqueness of every root $Q_n(s)$.

We claim
$$
\partial_{(0,q_0)} E_n=P_n.\tag{8}
$$
If $w_n(q)<0$ the point is interior to $E_n$. If $w_n(q)>0$ lies outside $M_q$, Hausdorff continuity makes it interior to the complement. If $w_n(q)$ is interior to $M_q$, by (3) it is strictly inside a finite-code image of the seed interval, whose endpoints move continuously; hence $q$ is interior to $E_n$. Thus the only possible boundary points are those where $w_n(q)\in K_q$ (including zero), i.e. $P_n$.

Conversely, fix $q=Q_n(s)$ and let $g_k(r)$ be the midpoint of the gap $T_{r,s|k}(G_r)$, where $s|k$ is the first $k$ letters. Its endpoints are pure-code functions (compositions ending in the constant plus word), hence $g_k$ is $3$-Lipschitz. It has a unique crossing with $w_n$ at some $r_k\in(1/4,q_0)$ by (7). At $q$ the midpoint and $\pi_s(q)$ lie within the same hull of length $q^{2k}b$, so
$$
|r_k-q|\le q^{2k}/24.
$$
But $w_n(r_k)$ lies in an open gap of $M_{r_k}$ and is positive, hence $r_k\notin E_n$. Since $q\in E_n$, this proves (8).

The maximum of $P_n$ is the unique root $r_n$ of $w_n(q)=b(q)$: $b$ is the largest code function at each parameter, and (7) orders their crossings. This root is strictly larger than $1/4$ and strictly smaller than $0.276$. For the latter, $w_n\ge w_3$ on our domain and, at $q=69/250=0.276$,
$$
(4q-1-2q^3)(1+q)-q^2=\frac{5611879}{1953125000}>0.
$$
Thus $w_3(0.276)>b(0.276)$, and $0.276<q_0$. The monotone-crossing bound also shows that all $E_n$ with $n\ge3$ are empty on a common neighborhood of $0.276$ inside $(0,q_0)$, since $w_n\ge w_3>b$ there. The band $B_q$ is likewise empty there because $w_\infty\ge w_3>b$, and $I_q$ is empty because $q>1/4$. The fundamental set there is just $\{a_2(q)\}$, in agreement with the source structure theorem.

For $n=2$, the interval is $[q_0,1/3]$ and $w_2=w_\infty-2$, with $w_2(q_0)=0$, $w_2(1/3)=1$, derivative between $18$ and $64$. The same coding and gap-crossing argument, using lower slope $15$ instead of $24$, gives the boundary of the source exceptional set $E$ in $(0.276,0.474)$ as exactly $P_2$. The roots lie at most $q^*$ because the largest code is $b(q)$, whose crossing with $w_2$ gives the defining cubic for $q^*$. At the endpoint $q_0$ the crossing is the zero word; the adjacent rejected-gap crossings tend to it from the right. This is also the Cantor set in the P10.3 proof.

## 3. Continuity at small ratios: necessity and sufficiency

By source Proposition 8.10, $A_r\to A_q$ in Hausdorff distance as $r\to q$. The center map is upper semicontinuous: if $\alpha_j\in C(A_{r_j})$ and $\alpha_j\to\alpha$, then for each $x\in A_q$ approximate it by $x_j\in A_{r_j}$ and take a convergent subsequence of partners $y_j$; its limit $y\in A_q$ satisfies $|x-y|=\alpha$. Thus it suffices to check lower approximation of each point of $C(A_q)$ by centers at all nearby parameters.

**Necessity.** Suppose $q\in P_n$ for some $n\ge3$. By (8) choose $r_j\to q$ outside $E_n$. At the fundamental scale the present point $a_n(q)$ is isolated: its separation from the other $a_m$ is positive (nearest neighboring powers suffice), and from $q$ it is $q^n>0$. Every other possible fundamental distance at $r_j$ is either some $a_m(r_j)$ with $m\ne n$, or at least $r_j$. The lower scales lie at most $r_j^2/2<p(r_j)$. Since $a_m(r_j)$ is increasing in $m$, the neighboring $a_{n-1},a_{n+1}$ alone give a uniform positive separation for sufficiently large $j$. Therefore $a_n(q)$ cannot be approximated by points of $C(A_{r_j})$. The map is discontinuous.

**Sufficiency.** Fix $q\in(0,q_0)$ outside every $P_n$ with $n\ge3$. In (2) zero is always available, and it suffices to approximate every point of the fundamental set, since a fixed scale factor $r^{2k}$ tends to $q^{2k}$. We consider the following exhaustive possibilities.

- Every admitted $a_n(q)$, $n\ge3$, is interior to $E_n$ by (8), hence persists as the continuously moving point $a_n(r)$; $a_2(r)$ is always admitted for $r\le q_0$ since $w_2(r)\le0$.
- If $q<1/4$, the interval $I_q=[q,c]$ is nondegenerate and moves continuously with its endpoints. At $q=1/4$ it is the singleton $q$, which is a limit of the stable points $a_n(q)$ as $n\to\infty$ (each $w_n(q)<0$).
- For $\alpha\in B_q$ with $\alpha>q$, take its defining $w\in M_q$. By Hausdorff continuity of $M_r$ it has approximants $w(r)\to w$ with $w(r)\in M_r$. Then $c(r)+r^2w(r)/2\to\alpha$, and the strict inequality $\alpha>q$ guarantees these belong to $B_r$ for all nearby $r$.
- The only unresolved case is $\alpha=q\in B_q$, where necessarily $t=w_\infty(q)\in M_q$. (For $q<1/4$ this is impossible, and $q=1/4$ was already treated.) If $t$ is a right accumulation point of $M_q$, choose $w>t$ arbitrarily close to it. Then $c+hw/2$ lies strictly above $q$ and approaches $q$; the preceding bullet provides stable approximants. If $t$ has a right gap, (5) gives $t=T_{q,u}(b)$ with positive orientation and length $\ell=|u|$. We next exhibit arbitrarily large finite $n$ such that $w_n(q)$ lies in the *interior* of $M_q$, guaranteeing stable approximants $a_n(q)\uparrow q$.

Indeed for $q\le q_0<5/17$ one has
$$
2q(1+q)^2\le2(5/17)(22/17)^2=\frac{4840}{4913}<1,
$$
so $b-2h>2q$. Also $b-(1-q)=h/(1+q)<2h$, so $b-2h<1-q$. Thus $b-2h$ lies strictly inside the seed interval $I$. Since $T_{q,+}$ fixes $b$ and contracts by $h$, for every $j\ge0$
$$
b-2h^{j+1}=T_{q,+}^j(b-2h)\in\operatorname{int}M_q.
$$
Applying the increasing composition $T_{q,u}$, of contraction $h^\ell$, gives
$$
t-2h^{j+\ell+1}\in\operatorname{int}M_q.
$$
Choose $n=2(j+\ell+1)+2$; then the displayed number is exactly $w_n(q)=t-2q^{n-2}$. These $n$ tend to infinity. The corresponding distances $a_n(q)$ are admitted and stable, since an interior point of $M_q$ lies strictly in a finite-code seed interval with continuously moving endpoints. They approximate $q$ as needed.

In every case, for each fixed point of $S(q)$ and every accuracy $\epsilon>0$, either it moves continuously in the allowed set or there is a stable approximating point within $\epsilon/2$. Therefore for all sufficiently close $r$ there is an allowed point within $\epsilon$. This proves lower semicontinuity at every $q$ outside $\bigcup_{n\ge3}P_n$. Together with the upper semicontinuity proved above this gives continuity. In particular the moving band endpoint contributes no extra exceptional parameter.

## 4. Joining the middle and upper parameter ranges

The preceding section covers $(0,q_0)$, and Section 2 proves there are no $P_n$ ($n\ge3$) near $0.276$. On $(0.276,0.474)$ source Theorem 8.12 identifies discontinuity exactly with the boundary of $E$, which Section 2 identifies with $P_2$. The junction $q=0.276$ is already covered by the small-ratio formula, and the middle theorem includes $q_0$.

By the companion P10.1 proof $C(A_q)=\{0\}$ for every $q\ge0.47$ below $1/2$, which covers $q=0.474$ and all the remaining upper ratios. A constant map is continuous there. In fact source Theorem 8.7 and P10.1 together give triviality throughout $(q^*,1/2)$. This establishes (1) on the entire original domain.

## 5. Geometry and dimensions of the exceptional parameters

For completeness the roots have a uniform common-prefix metric. For $n\ge3$, the interval $[1/4,q_0]$ has the three branch hulls separated by a positive uniform gap; one can use $\delta=1/10$ since $q\le3/10$ and $q\ge1/4$, giving $2q-2q^2b>\delta$ and $1-3q\ge\delta$. If $s,s'$ first differ just after a common prefix of length $k$, then at $q=Q_n(s)$ the code values differ by at least $\delta q^{2k}$ and at most $q^{2k}$. Apply (7) to the function $w_n-\pi_{s'}$ between its root and $q$:
$$
\frac{\delta}{67}q^{2k}\le |Q_n(s)-Q_n(s')|\le\frac{q^{2k}}{24}.\tag{9}
$$
These constants are independent of $n\ge3$. The same argument applies to $n=2$ with slope $15$ and a positive gap on $[q_0,q^*]$, since $q^*<1/3$. Thus all root maps are continuous injections from the ternary word space, hence homeomorphisms onto compact Cantor sets.

Let $r_n=\max P_n$ and $r_2=q^*$. The upper bound in (9) yields a cover by $3^k$ sets of diameter at most a constant times $r_n^{2k}$, giving upper box dimension at most $\log3/(2\log(1/r_n))$. For the lower bound choose any $a<r_n$ and a cylinder near the code of the maximum so that all its roots exceed $a$. Restrict the code map to this cylinder and put the product measure of independent uniform ternary letters on the suffix. By the lower bound in (9), if a ball of radius $\epsilon$ meets this cylinder then all codes mapped inside that ball must share their first $k$ suffix letters whenever $2\epsilon$ is smaller than the minimum separation constant times $a^{2(k+\ell)}$, where $\ell$ is the fixed-prefix length. Its measure is thus at most a constant times $\epsilon^{\log3/(2\log(1/a))}$. The mass distribution principle gives the lower Hausdorff dimension bound, and $a\uparrow r_n$ proves equality. All Hausdorff, packing, and lower/upper box dimensions coincide by their standard inequalities. This also reproves the needed dimension statement for $P_2$ directly.

For $P_\infty$ the roots exist uniquely on $[1/4,q_0]$ by (7), with the all-zero root equal to $1/4$. The same metric proof applies (including a root at the left endpoint). As $w_\infty-w_n=2q^{n-2}$, (7) gives uniformly in the word
$$
0\le Q_n(s)-Q_\infty(s)\le q_0^{n-2}/12.
$$
Therefore $P_n$ converges in Hausdorff distance to $P_\infty$. The maximum $r_\infty$ is the root of $w_\infty(q)=b(q)$, namely $(\sqrt{21}-3)/6$, and $r_n$ strictly decreases to it for $n\ge3$.

The closure of the countable union is exactly $\mathcal D\cup P_\infty$: any convergent sequence in the union either has a subsequence in one fixed $P_n$, which is closed, or has indices tending to infinity and hence a limit in $P_\infty$ by the uniform distance estimate. The reverse inclusion is immediate. The closure is a compact countable union of compact nowhere dense sets (each dimension less than one), hence nowhere dense by Baire. It is not equal to $\mathcal D$ because $1/4\in P_\infty$ but $1/4\notin P_n$ for finite $n$.

Countable stability of Hausdorff and packing dimension and $r_n<0.276<q^*$ for $n\ge3$ give the claimed Hausdorff and packing dimensions for the union and closure. For the upper box dimension, the $P_n$ ($n\ge3$ and $\infty$) have uniform cylinder covers with diameters bounded by a constant times $r_3^{2k}$. At a scale $\epsilon$, only $O(\log(1/\epsilon))$ finite indices need be covered individually, since for larger indices all $P_n$ are contained in the $\epsilon$-neighborhood of $P_\infty$. Cover the individually needed sets and $P_\infty$ by the uniform cylinder covers at scale $\epsilon$, increasing cover radii by at most a constant factor for the tail union. This bounds the number needed for the small-ratio union by $O(\log(1/\epsilon)\epsilon^{-\log3/(2\log(1/r_3))})$. The $P_2$ cover has exponent $\log3/(2\log(1/q^*))$, strictly larger, so the claimed upper box bound follows. The lower box bound follows from $P_2\subset\mathcal D$. All conclusions hold for the closure too.

## Verification notes and source

P. Jastrzębski and J. Marchwicki, *Center of distances of geometric Cantorvals*, arXiv:2612.09143v1 (2026-12-05), Problem 10.4; source [arXiv](https://arxiv.org/abs/2612.09143v1), [searchable PDF](https://borowiecki.dev/pdf/2612.09143#page=30), Lemma 8.3, Propositions 8.10–8.11, Theorem 8.12. Direct PDF screenshot retrieval failed; source text checked in searchable mirrors. The exact small-ratio formula and high-ratio triviality are new companion results with the dependencies identified above.

[CantorvalContinuity43.lean](../sims/CantorvalContinuity43.lean) contains twelve rational-arithmetic checks passed by Lean 4.36.0-rc2 with --error=hasSorry and standard logical axioms only. They check the critical interior seed estimate, exact cutoff, derivative numerator bounds and ratio inequality, branch separation, and root error. The analysis above, including the compact-set and dimension arguments, is a mathematical proof rather than a full Lean formalization. Independent reviewers must verify the two companion classification dependencies as well as this proof before promotion.
