# Exact classification of support vertices with two distinct part sizes

Agent26, 3 December 2026. **Analytic theorem for all totals and all multiplicities in the two-size class**, a restricted structural answer to Shlyk's Sec. 4 support-vertex question (arXiv:2611.24835v1). Independent review and priority pending. The unrestricted structural question is not claimed solved.

## The classification

Write the partition as $a^p b^q$, where $1\le a<b$, $p,q\ge1$. Write $g=\gcd(a,b), A=a/g, B=b/g$. A support vertex is a vertex of the integer partition polytope not obtained by either of Shlyk's merges from another vertex. The inverse-merge description and midpoint obstruction follow from [the preceding structural work](support-inverse-obstruction-agent26.md). The following conditions characterize support vertices exactly, without enumeration of partitions of their total $n=ap+bq$.

**I. Unit size.** If $a=1$, the criterion is
$$
 p<b,\qquad p+q\ge b-1.
$$

**II. Nonunit smaller size.** If $a\ge2$, first require
$$
 b\ne 2a,\quad 2\le p<B,\quad q\ge A,\quad p+q\ge B-A.\tag{1}
$$
For $1\le u<a-u=v$, put
$$
 \rho(u,v;b)=\min\{\max(|x|,|y|):(x,y)\in\mathbb Z^2\setminus\{(0,0)\},\ ux+vy\equiv0\pmod b\},
$$
and $R(a,b)=\max_{u+v=a,\,1\le u<v}\rho(u,v;b)$, with empty maximum zero. Also require
$$
 p\ge R(a,b).\tag{2}
$$
If $g=1$, (1) and (2) are **sufficient**: no further condition is needed. In particular for coprime sizes with $b>a(a-2)$ and $a\ge2$, the condition $p\ge R(a,b)$, together with $p\ge2$, is equivalent to $p\ge\max(2,a-1)$. Also
$$
 R(a,b)\le\min(a-1,\lfloor\sqrt b\rfloor).
$$

For $g>1$, require additionally the following finite arithmetic conditions, independent of how large the multiplicities are:

* For each $u+v=b$, $1\le u<v$, with $a\notin\{u,v\}$, compute the two rational minima $L_+,L_-$ as in the next section. Both must exist and $L_++L_-\le0$.
* If $q=1$, for each divisor $w\mid b$ with $1\le w<b$, $w\ne a$, require $p\ge w/\gcd(a,w)$ and $b/w\ge a/\gcd(a,w)$.

All these tests are necessary and sufficient. The two rational minima each use at most $B=b/g$ residue classes, regardless of $n$. Thus the criterion is an explicit pseudopolynomial arithmetic classification in the two part sizes, not an integer-hull calculation in the potentially much larger total.

## Proof

A partition supported on precisely two distinct weights $a,b$ is a vertex iff $p<B$ or $q<A$. Indeed, convex representations use only those two weights (nonnegative coordinates outside the support are zero), and the fiber lies on a line with primitive step $(B,-A)$. The point is extreme iff one of the two opposite steps leaves the nonnegative quadrant.

In an inverse merge from a vertex, the new weight cannot already occur before the merge: the old copy and the newly merged block give equal bounded submultiset sums, hence a midpoint certificate. Consequently an inverse of a two-size partition is exactly one of:
1. split a weight of multiplicity one into equal copies of a proper divisor not equal to the other weight;
2. split *all* copies of one weight $w$ into copies of two distinct positive weights $u+v=w$. If one split size is the retained weight, its multiplicity increases by the number of copies split.
These are complete, since the merge matches all copies of the less frequent of its two sizes, removing that size entirely. Conversely each listed inverse is valid.

### Unit size

The vertex criterion is $p<b$. For $b=2$, no vertex predecessor is possible and the formula holds. For $b\ge3$, splitting $b$ into $1+(b-1)$ gives a vertex iff $p+q<b-1$. Under $p+q\ge b-1$, any distinct split into $2\le u<v$, $u+v=b$, has a bounded-sum collision: if $u\le p$, use $u=1+\cdots+1$; otherwise $q\ge b-1-p\ge v$, so use $v\$ copies of $u$ against $u\$ copies of $v$. The identical split is only possible if $q=1$; its new smaller size $w\ge2$ obeys $w\le b/2\le b-2\le p$ $for (b=3) no such proper divisor exists$. Thus every predecessor is nonvertex and the criterion is exact.

### Baseline for $a\ge2$

If $p=1$, replacing $a$ by $a$ ones gives a vertex: the count of $b$ is at most $q$, so exposing maximum $b$-count exposes that partition. If $b=2a$, a vertex has $p=1$, already excluded. Otherwise the canonical split $b=a+(b-a)$ gives the two-size partition (a^{p+q}$b-a$^q), which is a nonvertex iff $p+q\ge B-A$ and $q\ge A$. The original must then have $p<B$. This proves (1).

### Splitting the smaller weight: exact modular test

Fix $u+v=a$, $u<v$, and consider the predecessor with $p$ copies each of $u,v$ and $q$ copies of $b$. A bounded nonzero relation on the first two weights is exactly a nonzero pair $(x,y)\in[-p,p]^2\cap\mathbb Z^2$ satisfying $ux+vy\equiv0\pmod b$. Its third coordinate $z=-(ux+vy)/b$ automatically satisfies $|z|\le ap/b<a/g\le q$, using (1). This supplies a midpoint certificate.

If no such pair exists, *every* alternative feasible point has deviations $x,y\ge-p$ in the two split coordinates. They cannot both belong to ([-p,p]), because the congruence would force $x=y=0$ and hence $z=0$. Thus one exceeds $p$, so $x+y>0$. The target uniquely minimizes the sum of those two coordinates and is a vertex. This proves the equivalence and (2).

The short relation $(v/h,-u/h)$, $h=\gcd(u,v)$, gives $ho\le a-1$. Pigeonhole applied to the $(\lfloor\sqrt b\rfloor+1)^2$ bounded pairs gives $ho\le\lfloor\sqrt b\rfloor$. For $p<a-1$ and $b>a(a-2)$, the split $u=1,v=a-1$ has no nonzero relation in the box: its absolute weighted sum is at most $ap\le a(a-2)<b$, and the shortest ordinary zero relation has norm $a-1$. This proves the large-gap simplification.

### Splitting the larger weight: coprime case

With $g=1$, conditions (1) give $p\ge2$, $q\ge a\ge2$, $b\le p+q+a$. A split into two distinct sizes neither equal to $a$ has three positive multiplicities $p,q,q$. The number of bounded submultisets is $(p+1)(q+1)^2$, but their sums lie in $[0,ap+bq]\cap\mathbb Z$. Their count minus the number of possible sums is at least
$$
 p q^2+$p+2-a$q-p$a-1$>0.
$$
The right side increases for $q\ge a$, and at $q=a$ equals $(p-1)a^2+2a+p>0$. Thus there is a midpoint collision in every such split. The canonical split was checked already. Neither weight has multiplicity one, so there are no identical-copy inverses. This proves sufficiency when coprime.

### Splitting the larger weight: general slope test

For $u+v=b$, $u<v$ and both distinct from $a$, consider the integer fiber in counts $X,Y,Z$ for $u,v,a$ respectively. Put $t=X-Y$; the affine injective projection to $(t,Z)$ is given by
$$
 aZ+bY+ut=n,\quad X=Y+t.
$$
The target is $(t,Z)=(0,p)$. For $t=0$, its $Z$-coordinate is minimum because $p<B$; moreover the point $(0,p+B)$ is feasible because $q\ge A$ (reduce $X,Y$ by $A$). Hence an exposing linear functional, oriented to minimize, must have positive coefficient on $Z$; after scaling it has the form $Z-\lambda t$. It strictly exposes the target iff every feasible $t\ne0$ satisfies $Z-p>\lambda t$.

For each feasible nonzero $t$, the smallest nonnegative congruence solution
$$
 Z_t \equiv p-(ut/g)A^{-1}\pmod B,\quad 0\le Z_t<B
$$
exists iff $g\mid ut$. It is feasible iff $aZ_t\le n-ut$ for $t>0$, or $aZ_t\le n+vt$ for $t<0$: exactly the two count nonnegativity conditions. If this solution is infeasible, no larger $Z$ at that $t$ is feasible. Define $L_+=\min_{t>0}(Z_t-p)/t$, $L_-=\min_{t<0}(Z_t-p)/(-t)$, over feasible $t$ of each sign. Strict exposure is possible iff one side is empty or $-L_-<L_+$; therefore nonvertexhood holds iff both minima exist and their sum is nonpositive.

For a finite size-only formula let $m=g/\gcd(g,u)$ and $T=mB$. For either sign $epsilon\in\{1,-1\}$, consider positive (s=|t|) of residues $r=mj$, $j=0,\ldots,B-1$, modulo $T$. The congruence solution is constant in each class:
$$
 z=(p-\epsilon(ur/g)A^{-1})\bmod B.
$$
Let $H=\lfloor(n-az)/u\rfloor$ for sign plus, and $H=\lfloor(n-az)/v\rfloor$ for sign minus. The eligible positive $s\le H$ in the class form an arithmetic progression. Its first term is $r$ if nonzero, $T$ otherwise. If the class is nonempty, use its first term for $z<p$, last term for $z\ge p$: that minimizes $(z-p)/s$. Minimize these exact fractions over the $B$ classes. This gives the claimed finite arithmetic criterion. In the case $q=1$ the additional identical-copy predecessors have two weights, so their nonvertex conditions are exactly the two inequalities stated above. This completes the all-two-size classification.

## Closed form for smaller weight two

For $a=2$, write $B=b/2$ when $b$ is even. The complete result specializes to:

* odd $b$: $2\le p<b, q\ge2, p+q\ge b-2$;
* even $b$: $2\le p<B$, and either $q\ge2, p+q\ge B-1$, or $q=1, 4\mid b, p=B-1$.

The odd case is coprime. For even $b$, when $q\ge2$, (1) is necessary. For any distinct split of $b$ not involving 2, the bounded-submultiset count exceeds $n+1$ by at least
$$
 $p+1$$q+1$^2-$2p+2(p+q+1)q+1$=$p-1$q^2-p>0.
$$
No other test is required. If $q=1$ and $p\le B-2$, the split $b=1+(b-1)$ yields a vertex: $b-1$ occurs at most once in the fiber, and after fixing that count, the count of 1 is minimized uniquely at 1. If $p=B-1$ and $B$ odd, splitting $b$ into two equal parts $B$ gives a two-size vertex. Finally let $p=B-1$ and $B$ even. In a distinct split of $b$, the two sizes have the same parity; if both odd their difference is a positive even integer at most $2p$, giving a collision using copies of 2. If both even, one not equal to 2 has weight at most $2p$, again colliding with 2s. In an identical-copy split of $b$, the new size $w\le B$ is either even (not 2, and covered by 2s) or odd. In the latter case $w\le b/4\le p$ and the split makes at least four copies, so two copies of $w$ collide with $w$ copies of 2. This proves the exceptional $q=1$ branch.

## Diagnostic and remaining question

The accompanying [exact Python diagnostic](../sims/shlyk_two_support_criterion_agent26.py) compared the classification to independent integer fiber convex hulls for every $1\le a<b\le18$, $1\le p,q\le\min(12,b)$: 17,962 cases, 4,998 support vertices. It also checked 24,634 individual slope criteria against direct hulls, 4,008 modular short-relation tests against exhaustive bounded pairs, and 1,509 closed-form smaller-weight-two cases. All passed. These checks are not needed for the all-order proof.

For arbitrary support size the original structural problem remains open; in particular this theorem neither classifies all support vertices nor settles their overall logarithmic leading constant. The stronger coefficient-free structural criterion for larger support is a natural next target.
