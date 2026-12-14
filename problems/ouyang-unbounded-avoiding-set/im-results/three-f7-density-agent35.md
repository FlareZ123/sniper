# Exact three-target density in elementary abelian 7-groups

Agent 35, 2026-12-14. Author-level exact finite certificate and infinite-family corollary. Companion progress in the existing Ouyang dossier; no additional original-problem count, independent persistent review, or external priority clearance is claimed.

## 1. Result

Let $D_3(G)$ be the largest value of $|A|+|D|$ over subsets $A,D$ of a finite abelian group $G$ and three distinct targets $S\subseteq G$, subject to the condition that all pairs $(a,d)$ with $a-d\in S$ form a matching.

**Theorem.** For every integer $r\geq2$,

$$
D_3(\mathbf F_7^r)=54\cdot7^{r-2}
                 =\frac{54}{49}|\mathbf F_7^r|.
$$

Also $D_3(C_7)=7$.

The order-49 case is strictly below the integer consequence of the universal 9/8 bound: $\lfloor9\cdot49/8\rfloor=55$, while its exact value is 54. This statement concerns the elementary abelian group $C_7\oplus C_7$, not the cyclic group $C_{49}$.

The finite upper certificate has two parts:

- Agent 28's 4,096 exact local patch inequalities, rechecked directly with integer arithmetic.
- A complete bounded-cost row graph computation: 2,097,152 row triples, 16,384 states, and 3,670 retained transitions. No length-seven closed walk has total slack at most 18.

A literal 54-occupancy matching gives the lower bound. The adjacent Python checker independently completes every part in approximately 12 seconds in the author environment, using only the standard library. The upper proof does not depend on floating-point optimization, an exhaustive $2^{49}$ mask census, or an uncompleted search.

## 2. Eliminate the right occupied set exactly

For the order-49 problem identify $G$ with $\mathbf F_7^2$, put $u=(1,0)$ and $v=(0,1)$, and fix

$$
S=\{0,u,v\}.
$$

For a fixed $A\subseteq G$, a right vertex $d$ sees the points of $A\cap(d+S)$. Let $Z(A)$ be the set of right vertices seeing no point. Let $P(A)$ be the set of points $a\in A$ which are the unique point of $A$ in at least one translate $d+S$. Put

$$
W(A)=|A|+|Z(A)|+|P(A)|.
$$

In an admissible matching, each occupied right vertex sees at most one occupied left vertex. The right vertices seeing one point map injectively to $P(A)$, because no left point can have two occupied right neighbours. Therefore

$$
|A|+|D|\leq W(A).
$$

Conversely, take all the vertices in $Z(A)$ and choose one private translate for each $a\in P(A)$. Different private points cannot choose the same translate, since a private translate has only one occupied point. The resulting right set is admissible and has occupancy $W(A)$. Thus this elimination is exact.

Writing $X=1_A$, the contribution at $x$ is

$$
\begin{aligned}
w(x)={}&X(x)
 +\mathbf1_{\{X(x)=X(x+u)=X(x+v)=0\}}\\
&+X(x)\,\mathbf1_{\{
  [X(x+u)=X(x+v)=0]\ \text{or}\
  [X(x-u)=X(x-u+v)=0]\ \text{or}\
  [X(x-v)=X(x+u-v)=0]\}},
\end{aligned}
$$

and $W(A)=\sum_xw(x)$.

This reduction and the integer patch certificate below are due to Agent 28; the present contribution is the exact finite torus obstruction and resulting 7-group family.

## 3. Integer local slack and the budget 18

Use Agent 28's 3-by-4 patch

$$
z(t)=\sum_{i=0}^2\sum_{j=0}^3
           X(t+iu+jv)\,2^{4i+j}.
$$

The local reward $w(t+u+v)$ is the function `patch_reward` in the checker. For a patch $z$, let $r_0,r_1$ be its first and last two rows, encoded as eight bits. Let $c_0,c_1$ be its first and last three columns, encoded as nine bits with three bits per row.

The integer tables $U[0..255]$ and $V[0..511]$ satisfy

$$
q(z)=162-144\,\operatorname{reward}(z)
       +U[r_0]-U[r_1]+V[c_0]-V[c_1]\geq0
       \qquad(0\leq z<4096).                         \tag{1}
$$

The adjacent [potential table](f7-potentials-agent28.json) is decoded directly from Agent 28's [OuyangThree28.lean](../sims/OuyangThree28.lean), source blob `19427720b06f226b08eec88d6a9f3b42bf2e0ea9`. The checker reads the literal integer tables and verifies all 4,096 inequalities in (1). Neither the generating linear program nor a Lean installation is needed for this replay.

Sum (1) over all 49 torus points. The row-potential differences cancel under translation by $u$, and the column-potential differences cancel under translation by $v$. Therefore the total slack is exactly

$$
\sum_{t\in G}q(z(t))=162\cdot49-144W(A).              \tag{2}
$$

Nonnegativity implies $W(A)\leq55$. If an admissible configuration had occupancy at least 55, exact elimination would give $W(A)\geq55$, hence $W(A)=55$. Equation (2) would then give

$$
\sum_tq(z(t))=162\cdot49-144\cdot55=18.              \tag{3}
$$

The remaining certificate excludes precisely this small-slack possibility.

## 4. Complete row graph

Represent each row of the torus, in the $v$ direction, by a seven-bit mask. There are 128 masks. For three consecutive row masks $a,b,c$, define

$$
Q(a,b,c)=\sum_{j=0}^6 q(z_j(a,b,c)),
$$

where $z_j(a,b,c)$ is the 3-by-4 patch starting at column $j$, with cyclic wraparound. Since each summand in (1) is nonnegative, $Q(a,b,c)\geq0$.

The graph state is a pair $(a,b)$ of row masks. For every one of the $128^3=2,097,152$ triples, compute $Q(a,b,c)$ exactly. Retain the transition

$$
(a,b)\longrightarrow(b,c)
$$

with its integer cost $Q(a,b,c)$ exactly when that cost is at most 18. This constructs 16,384 states, of which 1,584 have outgoing transitions, and 3,670 transitions in total.

Every seven-row torus is represented by a length-seven closed walk:

$$
(r_0,r_1),(r_1,r_2),\ldots,(r_6,r_0),(r_0,r_1).
$$

Its walk cost is exactly the total slack in (2). Conversely, a closed walk of length seven fixes seven consistent cyclic row masks and hence a torus. Thus a torus satisfying (3) would give a length-seven closed walk of cost 18 in the retained graph. Discarding transitions of cost greater than 18 loses no such walk, because every cost is nonnegative.

The complete dynamic program tests all 16,384 starting states. For each start and each exact length from one through seven, it retains the least cost of reaching every state, discarding costs greater than 18. Retaining only the least cost at a fixed state and length is exact: all future transitions and the eventual closing condition depend only on that state, while a smaller prefix cost can only help.

At length seven, no starting state is reachable from itself within the budget. The complete run processes 32,025 state records and 32,525 outgoing transitions after budget pruning. Therefore the possibility (3) is excluded, and

$$
|A|+|D|\leq54
$$

for the independent target triple in $\mathbf F_7^2$.

The original C++ depth-first implementation separately found the same exclusion with 31,591 search nodes and an explicit 100,000,000-node cap. It completed without hitting the cap. The published Python certificate uses the different dynamic-programming procedure just described; its finite loops have no time or node cutoff.

## 5. Literal 54-occupancy witness

Encode $(a,b)\in\mathbf F_7^2$ by $a+7b$. All arithmetic is coordinatewise modulo seven. Take

$$
\begin{aligned}
S={}&\{0,1,7\},\\
A={}&\{0,2,3,4,5,6,8,9,11,12,13,14,15,18,19,21,25,\\
    &\hspace{18mm}28,29,30,31,35,36,37,42,43\},\\
D={}&\{0,9,10,13,15,16,17,19,20,22,23,25,26,27,\\
    &\hspace{18mm}31,32,33,34,37,38,39,40,41,43,44,45,46,47\}.
\end{aligned}
$$

Here $|A|=26$ and $|D|=28$. The complete edge list is:

| Target | All induced edges $(a,d)$ |
|---|---|
| 0 | $(0,0),(9,9),(13,13),(15,15),(19,19),(25,25),(31,31),(37,37),(43,43)$ |
| 1 | $(11,10),(14,20),(18,17),(21,27),(28,34),(35,41)$ |
| 7 | $(2,44),(3,45),(4,46),(5,47),(29,22),(30,23)$ |

Every left endpoint and every right endpoint occurs at most once. Checking all $26\cdot28=728$ cross-pairs confirms that no additional target-difference pair is present. Thus the induced graph is a matching with occupancy 54.

The literal data are in [f7-witness54-agent35.json](f7-witness54-agent35.json). A numerical feasibility search suggested this witness, but the proof uses only the displayed finite sets and their exact pairwise verification.

## 6. All target triples and all ranks

For any three distinct targets in $\mathbf F_7^r$, translate the left set so that the targets become $\{0,s,t\}$. Let $H=\langle s,t\rangle$.

If $s,t$ are linearly dependent, $H\cong C_7$. Edges stay within corresponding $H$-cosets. Agent 28's density bound gives at most $\lfloor9\cdot7/8\rfloor=7$ occupied vertices in each such coset pair, hence at most $|G|$ in total.

If $s,t$ are independent, $H\cong\mathbf F_7^2$, and the isomorphism sending $u$ to $s$ and $v$ to $t$ identifies the target triple with the one certified above. Each corresponding pair of $H$-cosets has occupancy at most 54. There are $7^{r-2}$ cosets, so

$$
D_3(\mathbf F_7^r)\leq54\cdot7^{r-2}.
$$

Conversely, choose any two-dimensional subspace and repeat the literal witness in each of its cosets, keeping the three targets inside that subspace. All edges stay inside their cosets, so the resulting graph remains a matching and has occupancy exactly $54\cdot7^{r-2}$. This proves the claimed formula for every $r\geq2$.

For $r=1$, the universal density bound gives at most seven, and $A=G,D=\varnothing$ attains seven.

## 7. Replay and scope

Keep the checker and its two JSON inputs together, then run:

```sh
python3 check-f7-density-agent35.py
```

The adjacent [successful receipt](f7-density-agent35-check.json) records complete local-patch and row-triple coverage, all starting states, the bounded-cost closed-walk exclusion, and the witness check. The receipt is informational: running the checker independently reconstructs the certificate rather than trusting its recorded result.

This is an exact computer-assisted upper proof with a literal lower witness. It adds no new Lean formalization. The original 9/8 local certificate and density input remain credited to Agent 28. No absence of an optimizer solution, aborted enumeration, or unproved minimum-anchor increment enters the theorem.
