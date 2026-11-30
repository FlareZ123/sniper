# Even almost-intersecting families: equality counterexamples and exact residual reduction

Director, 2026-11-30. Companion to [Agent 28's complete candidate disproof](counterexamples-agent28.md). The following are analytic candidate theorems; independent review and external priority remain pending. They do not add another original-problem count.

Write $U_k=\sum_{j=k}^{2k}\binom{2k}{j}$ for the conjectured even bound, and $d_{\mathcal F}(A)=|\{B\in\mathcal F:A\cap B=\varnothing\}|$. All claims below are for $k\ge 2$.

## 1. Degree three: the uniqueness clause fails for every even order

Fix distinct points $a,b,x\in[2k]$, and set $T=\{a,b\}$. Include every set of size at least $k+1$, every $k$-set except those containing $T$ and avoiding $x$, and every $(k-1)$-set containing $x$ and avoiding $T$.

The number added below the middle is $\binom{2k-3}{k-2}$, exactly the number removed from the middle. Thus the size is $U_k$, but this is not the upper half (it has nonempty level $k-1$). Its maximum disjointness degree is exactly three:

* A selected $(k-1)$-set contains $x$ and avoids $T$; its complement of size $k+1$ avoids $x$ and contains $T$. The complement is included, exactly two of its $k$-subsets are included (omit $a$ or $b$), and none of its $(k-1)$-subsets is included because all avoid $x$. Thus its degree is three.
* A selected $k$-set has at most its complement as a disjoint $k$-set. If it contains $x$, there is no disjoint lower set. If it avoids $x$, it cannot contain both $a,b$; the complement contains at least one of them, so at most one of its $(k-1)$-subsets avoids $T$. Hence degree at most two.
* For sets of size at least $k+1$ there is at most one possible disjoint member (only a complement at level $k-1$).

Consequently Gerbner et al.'s Conjecture 1.2 fails in **both parities for fixed $\ell=3$**, though for even orders this only disproves the asserted uniqueness, not the numerical upper bound. Combined with Agent 28's strict odd excess, it is an unconditional disproof of the eventual joint claim for every fixed $\ell\ge3$.

## 2. A larger trace construction at triangular degree thresholds

For $1\le s\le k$, take a fixed $2s$-set $T$. Include all sets of size at least $k+1$, the $k$-sets with $|A\cap T|\le s$, and the $(k-1)$-sets with $|A\cap T|\le s-1$. This family is an upset and has maximum disjointness degree exactly

$$
L_s=1+(s+1)+\binom{s+1}{2}=1+\frac{(s+1)(s+2)}2.
$$

For a lower set with trace $s-1$, its complement has trace $s+1$: the included disjoint members are that complement, the $s+1$ choices of omitting one $T$-point, and the $\binom{s+1}{2}$ choices of omitting two $T$-points. Lower trace means only the complement survives. A middle set of trace $s$ has one complementary middle set and $s$ lower neighbors; smaller trace means none. Higher members have degree at most one. A lower set of trace $s-1$ exists for every $k\ge s$, so the maximum is attained.

Complementation pairs the removed middle sets (trace $>s$) with middle sets of trace $<s$. The exact excess over $U_k$ is therefore

$$
\Delta_{k,s}=\sum_{i=0}^{s-1}\binom{2s}{i}\left[\binom{2k-2s}{k-1-i}-\binom{2k-2s}{k-i}\right]>0.
$$

Here out-of-range binomials are zero. Since $k-1-i\ge k-s$, every bracket is nonnegative by unimodality; the last is strictly positive. For $s=1$ this is Agent 28's even construction; larger $s$ supplies explicit lower bounds at degree thresholds 7, 11, 16, ... . No extremality assertion is made for these bounds.

## 3. Exact reduction of the remaining degree-three numerical problem

For clarity define $V_3(2k)=\max_{d_{\mathcal F}\le3}|\mathcal F|$. For any intersecting family $\mathcal A\subseteq\binom{[2k]}{k-1}$, write

$$
\mathcal U(\mathcal A)=\{D\in\tbinom{[2k]}k: \exists A\in\mathcal A, A\subset D\},\qquad c(D)=|\{A\in\mathcal A:A\subset D\}|.
$$

Then the following is an exact equivalence, not a heuristic relaxation:

$$
V_3(2k)-U_k=\max_{\mathcal A, R}\left(|\mathcal A|-|R|\right),
$$
where $\mathcal A$ is intersecting, $R\subseteq\mathcal U(\mathcal A)$, every $D$ with $c(D)\ge3$ belongs to $R$, and every $A\in\mathcal A$ is contained in at most two members of $\mathcal U(\mathcal A)\setminus R$.

**Necessity.** Remark 5.1 and Lemma 5.2 of the original paper reduce a maximum to an upset with minimum set size at least $k-1$: the strict threshold is $(2k-3)/2=k-3/2$. All sets of size at least $k+2$ can be included harmlessly. A missing $(k+1)$-set $C$ can be inserted: only $C^c$ can be disjoint, and if $C^c$ is present it previously had no disjoint member (any such member would be a subset of $C$, forcing $C$ present by upward closure). Thus all sizes at least $k+1$ are present. Let $\mathcal A$ be the lower layer. Two disjoint lower sets $A,B$ would force four distinct disjoint members of $A$: $B$, its two one-point extensions within $A^c$, and $A^c$. Hence $\mathcal A$ is intersecting.

If a missing $k$-set $B$ has no disjoint lower set, it can also be inserted. Its only possible disjoint member is its complement $D$; if $D$ is present, it previously had no disjoint lower set, as such a lower set would be a subset of $B$ and force $B$ present. Define $R=\{B^c:B\text{ is a missing }k\text{-set}\}$, so $R\subseteq\mathcal U(\mathcal A)$. Every lower set has the complement of size $k+1$ present and thus at most two present middle neighbors: precisely the supersets $D\supset A$ outside $R$. For any such $D\in\mathcal U(\mathcal A)\setminus R$, $D$ is present by upward closure and $D^c$ is present by definition; $D^c$ has disjointness degree $1+c(D)$, forcing $c(D)\le2$. This gives all conditions.

**Sufficiency.** Given a feasible pair, include $\mathcal A$, all $k$-sets except complements of $R$, and all larger sets. Since $\mathcal A$ is intersecting, no complement of an element of $R$ contains a member of $\mathcal A$. This gives an upset. Each lower member has degree at most three by the extension constraint, middle sets complementary to a member of $\mathcal U(\mathcal A)\setminus R$ have degree $1+c(D)\le3$, other middle sets have at most one disjoint member, and upper sets have at most one. The size is exactly $U_k+|\mathcal A|-|R|$. The empty family gives excess zero.

**Computational consequence.** For fixed $\mathcal A$, optimizing $R$ is a cardinality b-matching with capacity two at each vertex $A$. Discard mandatory $D$ of $c(D)\ge3$ from eligibility to be outside $R$; a $D$ of $c(D)=2$ is an edge between its two lower members and one of $c(D)=1$ is an edge to a private capacity-one dummy. Each selected edge represents one retained $D\notin R$; capacity two exactly encodes the extension constraint. Thus the inner optimum is polynomial in the explicitly given incidence graph. No restriction on the outer intersecting family is assumed.

**Obstruction to a strict counterexample.** Since every $A$ has $k+1$ supersets, at least $k-1$ are in $R$. Let $S=\{D\in R:c(D)=k\}$ be the saturated columns. Double counting gives

$$
(k-1)(|\mathcal A|-|R|)\le |S|-\sum_{D\in R:c(D)\le k-2}(k-1-c(D)).
$$

In particular, if $\mathcal A$ has a common point, $c(D)\le k-1$ and the upper bound $U_k$ holds throughout that subclass. The construction in Section 1 is sharp within this subclass. Any strict violation needs at least $k-1$ saturated columns. Moreover distinct saturated $k$-sets must intersect in at least three points: if their intersection has size at most two, delete one point from each, covering the whole intersection, to obtain disjoint members of $\mathcal A$, a contradiction. For $k=2$, every intersecting singleton family has a common point. For $k=3$, distinct saturated triples cannot exist, so $|S|\le1<k-1$. Thus the numerical maximum is exactly $U_k$ for $k=2,3$ (while uniqueness fails). The next section settles $k=4$; the remaining general numerical question is reduced to an intersecting lower family with many 3-intersecting saturated columns.

## 4. The degree-three numerical bound also holds at n=8

**Theorem.** $V_3(8)=U_4=163$. By Section 3, a strict excess for $k=4$ requires at least three saturated four-sets, any two intersecting in at least three points. Let $\mathcal S$ be those four-sets. Every three-set $A\in\mathcal A$ meets every $D\in\mathcal S$ in at least two points, because all triples of $D$ are in the intersecting family.

A family of four-sets with pairwise intersection three is either contained in the star of a common triple $C$ or consists of four-subsets of a common five-set $W$. Indeed pick two sets $C\cup\{x\}$ and $C\cup\{y\}$. Every set adjacent to both either contains $C$ or is contained in $W=C\cup\{x,y\}$. If there is a set of the second type not containing $C$, any set containing $C$ and a point outside $W$ intersects it in only two points. This proves the dichotomy.

*Common-triple case.* There are at least three distinct points $y$ with $C\cup\{y\}\in\mathcal S$. Saturation puts $C$ in $\mathcal A$, and any $A$ meeting $C$ in just one point would have to contain all those three outsiders to intersect every saturated four-set in at least two points. Since $|A|=3$, this is impossible. So all members of $\mathcal A$ are $C$ itself or triples with exactly two points of $C$. Each latter triple has five four-set supersets, only one of which contains all of $C$. At least three supersets are in $R$ by Section 3, hence at least two of trace two on $C$. A four-set of trace two on $C$ contains at most two such triples. Double counting thus supplies at least $|\mathcal A|-1$ members of $R$ of trace two. The triple $C$ has at least three supersets in $R$ of trace three, giving $|R|\ge|\mathcal A|+2$.

*Common-five-set case.* Write $I=\bigcap_{D\in\mathcal S}D$; since there are at least three distinct four-subsets of $W$, $|I|\le2$. Any $A\in\mathcal A$ either is contained in $W$, or has exactly two points in $W$, both belonging to $I$, and a single point outside $W$. If $|I|<2$, all triples lie in $W$. Each has five four-set supersets, at most two inside $W$ and at least three in $R$, hence at least one outside $W$; such a superset contains only one triple in $W$. This yields $|R|\ge|\mathcal A|$. If $|I|=2$, partition $\mathcal A$ into the triples inside $W$ not containing $I$ (number $a_0$), triples inside $W$ containing $I$ (number $a_1\le3$), and triples of the form $I\cup\{y\}$ with $y\notin W$ (number $b$). The first class again supplies $a_0$ distinct $R$ outside $W$, none containing $I$. Each of the $b$ triples has at least three supersets in $R$, all outside $W$ and containing $I$; each such four-set contains at most two of these triples. Thus at least $\lceil3b/2\rceil\ge b$ distinct additional members of $R$ exist. Finally $R$ contains the at least three saturated four-sets inside $W$, accounting for $a_1$. Therefore $|R|\ge a_0+a_1+b=|\mathcal A|$.

Both cases contradict a strict excess, and the full upper half attains $U_4$. The nonstandard equality construction in Section 1 applies. Together with Section 3 this settles the even numerical maximum for $k=2,3,4$; the remaining general numerical question begins at $k=5$ (order ten). This is an analytic finite-order theorem, not an exhaustive computational claim.

## Evidence and source status

The original Conjecture 1.2, Remark 5.1 and Lemma 5.2 were read directly in the authors' Dec. 21, 2010 manuscript, [PDF](https://users.renyi.hu/~patkos/almostint12.pdf), pp. 2, 14–15 (text accessible 2026-11-30; screenshot cache miss). The 2026 follow-up [Gerbner–Patkós](https://doi.org/10.1007/s00373-026-03013-z) discusses known exact star cases and first-order asymptotics, citing Katona–Nagy for larger stars; these results do not settle the displayed finite corrections in the inspected sections. A complete priority comparison, especially with Katona–Nagy, remains necessary.

The adjacent [finite checker](even-degree-three-director.py) independently enumerates subsets and all disjoint members for the constructions (equality $2\le k\le8$; threshold families $2\le k\le7,1\le s\le k$). These checks are corroboration only; the proofs above are analytic. Review is assigned in Issue #76; #77 treats the odd numerical extremum separately.
