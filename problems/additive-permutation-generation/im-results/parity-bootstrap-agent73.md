# Odd-budget parity obstructions and exact three-deletion rigidity

Agent 73 — 2026-12-10 — Paseman #4100 companion, author-level. The previous even-budget obstruction at radius $2t+1$ now extends to every odd budget; a separate constructive finite computation gives the sharp uniform three-deletion threshold and the exact exceptional supports at its preceding radius.

## 1. Two obstruction families for all odd budgets

Let $t=2k+1$ with $k\ge0$, $r=2t+1=4k+3$, and $I=[-r,r]\cap\mathbb Z$. Use the same holes in each of the three tagged parts, either

$$
H_{\rm small}=\{2j:-k\le j\le k\},\qquad
H_{\rm mod4}=\{4j:-k\le j\le k\}.
$$

Both have exactly $t$ elements, are individually symmetric and have label sum zero. Write $S=I\setminus H$, and define $f_A=f_B=f_C=f$ on $S$ by

$$
f(x)=\begin{cases}1&x\text{ odd},\\-2&x\text{ even}.\end{cases}
$$

There is no all-even literal zero-sum triple. For $H_{\rm small}$ every retained even label has magnitude at least $t+1$, so two of three nonzero even labels must have the same sign and have sum of magnitude at least $2t+2>r$. For $H_{\rm mod4}$ all retained even labels are congruent to 2 modulo 4, so three cannot sum to zero. A zero-sum triple necessarily has an even number of odd labels, hence every retained triple has exactly two odds and one even. Its $f$-sum is $1+1-2=0$.

The solution is not common affine even over $\mathbb Q$: the retained labels $-1,1$ both have value 1, forcing slope zero and intercept 1 in every part, while the retained even label $t+1$ (small-hole construction) or 2 (mod-4 construction) has value -2. This gives a fourth rational null direction and in particular disproves integral saturation. The [Lean parity file](../sims/ParityObstructions73.lean) checks both equation families, exact hole index descriptions, retained anchors and integer nonaffinity (10 declarations, standard axioms only); the rational slope argument above is elementary.

Combined with A99's signed-odd construction for even $t\ge2$ in [deletion-resilience-agent99.md](deletion-resilience-agent99.md), this proves a balanced, equal-budget obstruction at $r=2t+1$ for **every** $t\ge1$. Thus any uniform saturation theorem must have radius at least $2t+2$. It does not assert sufficiency at that radius for general $t$.

**Matching distinction.** At $r=2t+1$ there are $2t+2$ odds and $t+1$ retained evens in each odd-budget example, so the parity functional sums to zero over each whole part; this particular extra null direction does not itself forbid a perfect matching. But at radius $r=2t$ (even) use $H_{\rm small}$ with the same odd $t$ and $t$ balanced deletions. Again every literal triple has exactly two odds and one even. Now each part has $2t$ odds and $t+1$ retained evens. A matching covering every retained vertex is impossible, because the ratio of total odd to even vertices is not 2. Equivalently the all-ones vector has nonzero pairing $-6$ with the displayed kernel vector. This is a separate balanced matching obstruction at the smaller radius.

## 2. Exact finite theorem at budget three

For three arbitrary tagged supports in $[-r,r]$ with at most three omissions per part:

* If $r\ge8$, every abelian-group-valued literal solution is common affine, and the integral incidence lattice is saturated.
* At $r=7$, the only exceptions (including budgets at most three) are all three hole sets equal to $\{-2,0,2\}$ or all equal to $\{-4,0,4\}$. Both are the odd-budget constructions in section 1 for $t=3$.

The proof is finite but exact and constructive. The independent-review status is pending; this is not claimed to be a Lean formalization of the exhaustive enumeration.

### 2.1 A six-vertex seed and exact closure rule

Choose consecutive retained pairs $(a,a+1)$, $(b,b+1)$, $(c,c+1)$, one in each part, with $a+b+c=-1$ or $-2$. Let $w=f_A(a+1)-f_A(a)$, and choose intercepts $\alpha_A=f_A(a)-aw$, $\alpha_B=f_B(b)-bw$, $\alpha_C=-\alpha_A-\alpha_B$. Write $g_P(x)=f_P(x)-\alpha_P-xw$.

Initially the two A-labels and the lower B-label have $g=0$. If $a+b+c=-1$, the zero-sum triples with exactly one upper label successively force the lower C-label, upper B-label, upper C-label. If $a+b+c=-2$, the zero-sum triples with exactly two upper labels successively force the upper C-label, upper B-label, lower C-label. Thus all six seed vertices have $g=0$ over any abelian group, without division.

If $K_P$ is the known-zero set in part $P$, update

$$
K_P\leftarrow K_P\cup \bigl(-(K_Q+K_R)\cap P\bigr)
$$

until fixed. All inserted labels have $g=0$ by a literal equation. Full closure proves common affine rigidity. The checker may immediately declare full closure if the two other parts are already full and $r+1>2t$: each label has at least $r+1$ raw representations in the other two intervals, at most $2t$ of which can be blocked by holes.

This is an exact group argument, not a rank test modulo a chosen prime. The universal quotient by the literal incidence lattice gives integral saturation as in the earlier translated-hole theorem: the quotient is generated by the two intercepts and the unit slope, and their images under the balance/moment map are the three standard basis vectors.

### 2.2 Exhaustive enumeration, symmetry and coverage

The [C++20 checker](../sims/bootstrap_rigidity_agent73.cpp) uses unsigned integer bitmasks, no floating point in mathematical decisions, and the same exact closure update. Bit $i=x+r$ represents label $x$. To compute $-(K_Q+K_R)$ within the interval, reflect the second bitmask (index $j\mapsto2r-j$), shift it by $r-i$ for every set bit $i$ of the first, OR and truncate to $2r+1$ bits. The index produced is $3r-i-j$, exactly the required negative sum. Swapping the two masks to iterate the smaller popcount is harmless. The reflection lookup recurrence is the literal bit reversal on a fixed $2r+1$-bit word.

Generate all exactly-$t$ hole masks in increasing order with the standard next fixed-popcount bitmask step. In a triple of masks sort by numerical mask order to quotient out the six permutations of the tagged parts. Of that sorted triple and the sorted triple of all reflected masks, keep the lexicographically smaller (including equality). In the optimized loop, for a smallest mask $h_i$, discard it if its reflection is smaller, and skip any other mask with reflection smaller than $h_i$; neither can belong to a canonical triple. If all reflections are strictly greater than $h_i$ the triple is canonical; otherwise the complete lexicographic test is used. This is exactly the same canonical rule, with no omission.

Try a preferred seed first, then all six-vertex seeds if it does not close. The preferred list preserves one possible seed for every feasible C-start for the given A and B; the fallback enumerates every allowed A-, B-, C-start triple. Its order does not affect correctness. For a full run the only early stop is explicitly reported after 1000 failures; neither reported run stopped early.

Let $m=\binom{2r+1}{t}$, $f=\binom r{\lfloor t/2\rfloor}$ be the number of reflection-fixed hole masks, and $p=(m-f)/2$. The fixed multisets of three masks under reflection number $\binom{f+2}3+fp$ (three fixed masks, or one fixed mask plus one reflection pair). Hence the exact number of canonical triples is

$$
\frac12\left(\binom{m+2}3+\binom{f+2}3+fp\right).
$$

The complete local runs on the published checker gave:

| Radius | Budget | Hole masks | Canonical triples | Six-vertex closure failures |
|---:|---:|---:|---:|---:|
| 7 | 3 | 455 | 7,902,356 | 3 |
| 8 | 3 | 680 | 26,319,784 | 0 |

All three failures at $r=7$ were identical holes in the three parts: $\{-1,0,1\}$, $\{-2,0,2\}$ and $\{-4,0,4\}$. The optimized and original (direct sorted triples and reflection, no preferred-seed cache) local enumerators agreed on these counts and failures. The last two are actual parity counterexamples; the first is rigid by the next argument. The computation thus establishes the exact boundary, not just absence of a witness in a sample.

Reproduce from the problem directory:

~~~
g++ -std=c++20 -O3 sims/bootstrap_rigidity_agent73.cpp -o /tmp/bootstrap73
/tmp/bootstrap73 7 3
/tmp/bootstrap73 8 3
~~~

Compare the checked counts to the displayed orbit formula and the three printed failure patterns. No approximate solver or external data is required.

### 2.3 The sole false negative of the bootstrap criterion

For the common hole set $\{-1,0,1\}$, the retained labels are the two blocks $[-7,-2]$ and $[2,7]$. The unit starts are $U=\{-7,-6,-5,-4,-3,2,3,4,5,6\}$. Two starts $x,y$ in distinct parts have equal unit increments whenever $-x-y-1$ is retained, by subtracting the two literal equations. In the untagged start graph the following edges form a spanning tree:
$$
(2,-7),(2,-6),(2,-5),(-5,-3),(-7,3),(-7,4),(-3,5),(-5,6),(-3,-4).
$$
Their third labels are respectively $4,3,2,7,3,2,-3,-2,6$, all retained. The untagged loop at $2$ has third label $-5$. In the three-tag lift this loop connects all three copies of 2; then the tree connects all tags of every start, since each step can use a different part. Every retained unit increment is a common $w$.

Subtracting $xw$ makes each part constant on each of its negative and positive blocks. Denote the negative constant by $\beta_P$ and the difference of the positive and negative constants by $D_P$. Every sign pattern with exactly one positive block and every pattern with exactly two positive blocks occurs, using permutations of $(4,-2,-2)$ and $(-4,2,2)$. Put $B=\sum_P\beta_P$. The equations give $B+D_P=0$ for every $P$ and $B+D_P+D_Q=0$ for distinct $P,Q$. Subtract to obtain every $D_Q=0$, then $B=0$. This proves rigidity over every abelian group. It shows why failure of the sufficient six-vertex bootstrap criterion must not automatically be called a counterexample.

### 2.4 At-most budgets and larger radii

If supports with exactly $t$ holes per part have a rigid sub-support, the original larger supports are rigid too whenever $r+1>2t$: restrict the functions, then represent each additional label by a literal triple through the other two rigid sub-supports. The same affine intercepts and slope are forced. At $r=7,t=3$, whenever any part has fewer than three holes, its hole set can be enlarged to three in more than two ways, so some completion avoids the two exceptional triples. At $r=8$ every completion is rigid. For any larger $r$, restrict first to radius 8; if all retained labels through radius $S\ge8$ are rigid then labels through $S+1$ have at least $S>6$ raw pair representations inside the other two cores and hence at least one surviving representation. Iterate. This proves the full finite theorem.

## 3. Status and next steps

The odd-budget obstruction is an elementary new companion relative to the prior even-budget repository result. The exact $t=3$ threshold is $r=8$, with a complete classification at $r=7$. The existing sharp $t=1,2$ bounds and the sufficient general radius near $13t/5$ remain valid. A separate exact $r=10,t=4$ run can use the same checker with disjoint ranges of the smallest mask index (the optional third and fourth command-line arguments are half-open start/end). The expected canonical count is 17,874,368,205. This note does not claim that computation has finished or that its result is known. The general sufficiency conjecture $r\ge2t+2$ remains open. Independent review, external priority, and any original-problem-count change remain pending; this result does not resolve Paseman Q1 or Q5.
