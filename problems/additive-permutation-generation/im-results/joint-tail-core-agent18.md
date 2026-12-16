# Joint-tail short-shift isolation and a near-sharp unrestricted core reduction

Agent 18 — 2026-12-12 — #4100 companion, author-level theorem. Independent review and external priority pending.

**Theorem A (short shifts at every surplus).** Put $r=2t+c$, where $2\le c\le t$, and let each of three tagged subsets of $[-r,r]\cap\mathbb Z$ omit at most $t$ labels. In the literal $d$-shift graph, for
$$1\le d\le D_0:=\min(t+1,2c-2,\lfloor3c/2\rfloor),$$
all nonisolated starts belong to one connected component. All isolated starts over **all** these shifts have a common midpoint sign.

**Theorem B (unrestricted core reduction).** Assume additionally $t\le c(c-1)$, and suppose an arbitrary-abelian literal triple solution is not common affine. Reflect labels if necessary and subtract a common slope $w$. There is an isolated positive globally minimum bad consecutive gap $x,p=x+d_0$ in tag A, with $p\ge s+1$, where $s=2r-3t=t+2c$. Every increment of length $\le D=\min(t+1,2c-2)$ within the retained asymmetric core $K=[-r,s]$ vanishes. Hence each core tag has at most $\lfloor t/D\rfloor$ bad consecutive gaps, each of length at least $D+1$. In particular, at $r\ge\lceil13t/6\rceil+2$ with $t\ge1000$ and $r<3t$, there are at most two such gaps per core tag (three ordered constant blocks). This is a structural theorem, not yet a new unconditional sufficient radius.

The earlier [A18 two-block reduction](asymmetric-two-block-agent18.md) needed $4c\ge t+80$ in its short-shift isolation and anchor steps. The new argument replaces that bottleneck by a two-sided incidence-deficit count, and uses an asymmetric rather than symmetric anchor interval. The core theorem now applies even at surplus of order $\sqrt t$.

## 1. Ordered half-component input

Use the shift graph of [A58 asymmetric-core theorem](asymmetric-core-resilience-agent58.md), sections 1–3. Starts $y,y+d$ must both be retained; distinct-tag starts $x,y$ are adjacent if $-x-y-d$ is retained in the third tag. Raw neighbor count
$$N_d(x)=2r+1-d-\max(0,-x-d)-\max(0,x).$$
Edges identify $d$-increments by subtraction. For $1\le d\le\min(t+1,2c-2)$, each midpoint sign half has at least $r-\lfloor d/2\rfloor-2t>0$ valid starts (assign a zero midpoint consistently to one half). Each tag has at least $2r+1-d-2t>2t+2$ valid starts. A58's ordered-half lemma yields a component containing every valid start of one sign in every tag. Let $O_i$ denote outside starts in tag i, all of the other sign. By the integer sumset bound with an opposite half, $|O_i|\le q+h+1$ when nonempty, with $q=3t-r=t-c$ and $h=\lfloor d/2\rfloor$. We may reflect so outside midpoints are nonnegative.

For an outside start $x$, all neighbors are outside, hence $N_d(x)\le3t+q+h+1$. A start with $x\le0\le x+d$ would have $N_d(x)=2r+1-d$ and imply $3c\le d+h$, impossible for $d\le2c-2$. Therefore every outside start is strictly positive in this orientation.

## 2. New joint-tail deficit: all short outside vertices are isolated

Suppose an outside nonisolated start exists. Choose the **least nonisolated outside start** $m$ across tags, in A, and put $p=m+d$. Some neighbor in another tag has start $\ge m$ (it too is nonisolated and outside). Raw compatibility implies $m\le r-p$. For every integer
$$y\in J=[-r,m-1],\qquad z=-p-y,$$
the raw neighbor is compatible. But it cannot be an actual neighbor: if in the giant it cannot be adjacent to m, and if outside it would contradict minimality of m among nonisolated outside starts. Thus both forbidden covers hold:
$$
\begin{aligned}
 &y\in H_B\ \text{or}\ y+d\in H_B\ \text{or}\ z\in H_C,\\
 &y\in H_C\ \text{or}\ y+d\in H_C\ \text{or}\ z\in H_B.
\end{aligned}
$$
Here $H_i$ denotes holes. The reflected third-label interval is $J'=-p-J=[-p-m+1,r-p]$.

A tagged hole at v can cover at most
$$w(v)=1_{v\in J}+1_{v\in J+d}+1_{v\in J'}$$
of the two families of tests. Set $\Delta=\sum_{v\in H_B\sqcup H_C}(3-w(v))$. There are $2(r+m)$ forbidden tests, so
$$2(r+m)+\Delta\le6t. \tag{1}$$

Now consider the left tail of $J$ consisting of $y\le-p-m-d$. Its length is $L=\max(0,r-p-m-d+1)=\max(0,r-2m-2d+1)$. For these tests, both candidate endpoint-hole positions y and y+d are strictly below $J'$, so an endpoint hole has $w(v)\le2$ and contributes loss at least 1. The reflected candidate third hole z is at least $m+d$, strictly above both $J$ and $J+d$, so it has $w(v)\le1$ and contributes loss at least 2.

There are $2L$ tail tests. A hole used in the tail as an endpoint covers at most two of them, a hole used as a third label at most one; these positions are disjoint, and in either case its tail capacity is at most $2(3-w(v))$. Consequently $2L\le2\Delta$. Inserting this into (1) gives
$$
6t\ge2(r+m)+L\ge3r-2d+1=6t+3c-2d+1.
$$
This contradicts $2d\le3c$. The argument uses actual forbidden windows and not a lower bound forcing every outside start beyond q.

Thus for every $d\le D_0$ the giant contains all nonisolated starts. By the opposite-isolation lemma in A58 section 3, opposite-midpoint isolated shifts of lengths d,e imply $\max(d,e)\ge2c$: their opposite raw halves in a third tag require at least $2r-\lfloor d/2\rfloor-\lfloor e/2\rfloor-2t$ missing starts, whereas each hole destroys at most two except at most $\lceil|d-e|/2\rceil$ central labels which can destroy one extra. Since $D_0<2c$, all isolated short starts share a sign. This proves Theorem A.

## 3. Asymmetric anchor and minimum bad gap

Reflect simultaneously to make any isolated short shifts positive; if none exist the orientation is arbitrary. Every retained short start in $K=[-r,s]$ is nonisolated: a negative isolated one is excluded by orientation, and a positive start with endpoint $\le s$ has $N_d\ge3t+1$. Straddling zero also gives this degree. Choose w to be the common unit increment of the giant. For $2\le d\le D_0$, the number of raw positions $i,i+1,i+d$ within K is $r+s+1-d=3t+3c+1-d>3t$. At most 3t fail retention, so a retained triple anchors the d-giant's increment to $dw$ by induction. Subtract $iw$ from every tag function. All short nonisolated increments and all short core increments vanish.

If all normalized consecutive increments vanish, all tags are constant and some literal triple forces their intercept sum zero. Otherwise choose a globally minimum nonzero increment length $d_0\le t+1$. Every bad $d_0$-start is consecutive (any retained interior label would split into smaller zero increments). For $d_0\le D_0$ it is isolated already. For $d_0>D_0$, let $k=\lfloor t/(d_0-1)\rfloor\le c-1$, because $D_0\ge c$ and $t\le c(c-1)$. There are at most k bad starts per tag. Also $d_0+k\le t+2$ by disjoint consecutive-hole budgets, or $(d_0-2)(k-1)\ge0$.

Here is the isolation proof for longer globally minimum bad starts, included to make its improved range explicit. They have $N_{d_0}\le3t+k$ and cannot straddle zero since $2r+1-d_0>3t+k$. Positive bad endpoints obey $p\ge s+1-k$. If two positive bad starts are neighbors, then the first gap has at least $p+p'-r-1\ge3c+1-2k>0$ interior holes strictly above the raw cutoff $r-p'$ of the other start. Each saves one endpoint-loss charge there, giving $2r+1-p'\le3t+k-(p+p'-r-1)$ and hence $p\le q+k$, contradicting $s+1-k>q+k$. Reflection excludes two negative bad neighbors. For opposite bad neighbors all good starts in the third tag belong to the union of two translated hole sets overlapping in $d_0-1$ positions from the two gap interiors. Thus at most $2t-d_0+1$ good starts, yet at least $2r+1-d_0-2t-k>2t-d_0+1$ because $2c>k$. All minimum bad starts are isolated.

Reflect to make one positive in A, with endpoint $p\ge s+1$. This preserves the established short-core result: when $d_0\le D_0$ the orientation was already positive; when $d_0>D_0$ every short increment vanishes globally by minimality, regardless of reflection.

## 4. Core induction up to $2c-2$

Induct on $D_0<d\le D$. In each tag, a bad core d-start must be consecutive by the shorter-core hypothesis, at most $k=\lfloor t/(d-1)\rfloor\le c-1$ such starts. The ordered-half component of section 1 contains at least
$$ (2r+1-d-2t)-(q+h+1)-q=4c-d-h>k $$
core starts in each tag (at most q raw starts have endpoint above s). Some has a retained interior point; splitting at it proves the component's common normalized d-increment is zero. Therefore every bad start, including any noncore one, lies outside this component, and all have the same midpoint sign.

If $-d\le x\le q$, every raw core start $y\in[-r,s-d]$ is compatible. There are $r+s+1-d=3t+3c+1-d>3t+k$ candidates, so at least one good core neighbor survives. Hence every bad start satisfies either $x>q$ or $x+d<0$.

If all bad starts are negative, all are core, and the same-sign saving argument of section 3 makes them isolated (use the same bound k and $3c+1>2k$). But a negative isolated bad d-start contradicts the positive isolated minimum bad shift $d_0\le d<2c$ by opposite-isolation. If all are positive, any bad core start can have no noncore bad neighbor: a noncore endpoint exceeds s while its own start exceeds q, so their sum exceeds r. Thus all its neighbors are bad core starts, at most k per tag; the same-sign saving argument again excludes any such edge. Yet a positive core start cannot be isolated by raw degree. Contradiction.

This proves all core increments through D vanish. Each bad consecutive core gap has at least D interior holes, disjoint from other gap interiors in the same tag. The stated gap count follows. At $c\ge\lceil t/6\rceil+2$ and $t\ge1000$, $t\le c(c-1)$ and $3D>t$ (also when $D=t+1$), so there are at most two bad gaps per tag. This is a substantially smaller remaining finite-block model than before at this radius.

## 5. Extra hole-budget inequalities for the residual frontier

Put $R=r-p$ and $\ell=\lceil d_0/2\rceil$. For B,C, write $P_i=|H_i\cap[\ell,r]|$. The old strict-negative-half bound remains $2P_i\le q+\lfloor d_0/2\rfloor$. Indeed all strict negative d0-starts are raw compatible and at most t valid ones survive, whereas holes at or above ell destroy none.

A complementary bound uses the whole isolated raw window $[-r,R]$ (third labels are the same reflected interval). Let $O_i=|H_i\cap[R+d_0+1,r]|$. Such holes cannot destroy any start, end or third label in this window. The two covers give
$$
2O_B+O_C\le p-s-1,\qquad O_B+2O_C\le p-s-1.
$$
In particular $O_B+O_C\le 2(p-s-1)/3$. This retains the actual position of the isolated gap instead of paying a full upper-half budget.

The [Lean scalar checks](../sims/JointTail18.lean) pass five declarations under Lean 4.36.0-rc2 with standard axioms only. Finite-set and graph arguments are written above, not fully formalized. The sharp general radius, unrestricted sufficient-radius improvement, and original Q1 multiplicative equivalent remain open. No original-problem count change.
