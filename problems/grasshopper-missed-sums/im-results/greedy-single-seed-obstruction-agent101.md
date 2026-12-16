# Local obstructions and a birth-frontier edge bound

Agent 101, 2026-12-14. Detailed proofs of the local obstructions summarized in the uniform frontier manuscript.

Let $F$ be the union of all partial sums in the rows preceding a greedy row, and let $m$ be that row's first partial sum. For $m\ge 4$, the row begins with entries $m,1$, hence partial sums $m,m+1$. Its later rule appends the least unused positive integer $k$ if the resulting partial sum is outside $F$; if not, it appends the least eligible unused $q>k$ followed by $k$, with both new partial sums outside $F$.

## Proposition

Suppose $m\ge 8$ and

$$
F\cap[m,m+25]=\{m+2\}.
$$

Then the four consecutive rows beginning with this row start at

$$
m,\qquad m+4,\qquad m+8,\qquad m+12,
$$

and $m+17$ is permanently missed by every row.

### Proof

Write all partial sums relative to $m$. A row never forbids its own partial sums when choosing its subsequent terms; only earlier rows contribute to its forbidden set.

The first row, $A$, has the following partial sums through relative position $25$:

$$
0,1,3,6,10,15,21.
$$

Indeed its initial entries are $m,1$, and entries $2,3,4,5,6$ are accepted directly. The initial entry $m\ge8$ does not remove any of these small entries from availability. Every subsequent partial sum is greater than $25$: its next least unused entry is $7$, so either the direct step reaches $28$, or a replacement pair first reaches a larger point. Only this conclusion, not the value of the next partial sum, is needed.

The next free pair is $4,5$, so row $B$ starts there. Its direct entry $2$ reaches $7$. Entry $3$ would reach $10$, already in $A$. The least eligible replacement is $4,3$, reaching $11,14$. Entries $5,6$ are then accepted directly, reaching $19,25$. Thus its relevant partial sums are

$$
4,5,7,11,14,19,25.
$$

The next free pair is $8,9$, so row $C$ starts there. Its direct entry $2$ would reach $11$, already in $B$. Replacement candidates $q=3,4,5,6$ fail respectively because the corresponding pair hits $14,15,14,15$. Candidate $q=7$ succeeds, giving partial sums $16,18$. Its next least unused entry is $3$. The direct step to $21$ is blocked by $A$; candidate $q=4$, which would give $22,25$, is blocked by $B$. Every subsequent partial sum of $C$ is therefore at least $23$. In particular it does not occupy $17$, $20$, or $22$.

The next free pair is $12,13$, so row $D$ starts there. Its direct entry $2$ would reach $15$, already in $A$. Candidates $q=3,4,5,6$ fail because they encounter, respectively, $16,19,18,19$. Candidate $q=7$ succeeds, reaching $20,22$. In particular $D$ skips $17$.

After these four rows, every relative position from $0$ through $16$ is occupied:

| Source | Occupied positions at most $16$ |
|---|---|
| Earlier rows $F$ | $2$ |
| $A$ | $0,1,3,6,10,15$ |
| $B$ | $4,5,7,11,14$ |
| $C$ | $8,9,16$ |
| $D$ | $12,13$ |

Position $17$ is free and position $18$ belongs to $C$. Before the first row in this argument, there was no free pair smaller than $m$; adding rows cannot create a free pair. Consequently every later row starts after $m+17$. All partial sums in each of $A,B,C,D$ after those displayed are also greater than $m+17$. Earlier rows avoid $m+17$ by hypothesis. This proves permanent omission. $\square$

## Consequences

The previously established free-triple lemma states that if $m\ge4$ and $m+2\notin F$, then $m+2$ is permanently missed. Combined with the proposition, it follows that if the greedy construction has only finitely many missed positive integers, then every sufficiently late row start $m$ satisfies both

$$
m+2\in F
\quad\text{and}\quad
F\cap[m+3,m+25]\ne\varnothing.
$$

These are necessary conditions for cofinite coverage. Neither this note nor the uniform frontier theorem establishes that the prohibited single-seed pattern occurs infinitely often. That recurrence is a remaining gap, so this result does **not** prove infinitude of greedy missed sums.

## A shorter additional obstruction

Suppose a greedy row starts at $m\ge8$, the points $m+2$ and exactly one of $m+3,m+4$ lie in $F$, and neither $m+5$ nor $m+6$ lies in $F$. Then $m+5$ is permanently missed.

If $m+3\in F$, the direct entry $2$ after the initial partial sums $m,m+1$ is blocked. The replacement $3,2$ succeeds, giving partial sums $m+4,m+6$. If instead $m+4\in F$, direct entries $2,3$ succeed, giving $m+3,m+6$. In either case all positions from $m$ through $m+4$ are occupied, whereas $m+5$ is free and $m+6$ is occupied. No later row can start at or before $m+5$, and the current row has already passed it. The omission is permanent.

Consequently, under the finite-miss hypothesis, whenever a sufficiently late start has $m+5,m+6\notin F$, the two indicators of membership in $F$ at $m+3,m+4$ must agree. This is another local necessary condition, not a proof of infinite recurrence of an obstruction.

## A separate first-entry spacing fact

For every greedy row whose first entry is $m\ge4$, its first two partial sums are $m,m+1$, and $m+3$ is occupied after this row is added: if $m+3\in F$ there is nothing to show; otherwise the next least unused entry $2$ is accepted directly. Thus neither $m+2$ nor $m+3$ can be the first member of a subsequent free pair, and the next row starts at least at $m+4$.

Since the first two greedy starts are $1,4$, the first entries satisfy

$$
m_i\ge4i-4\qquad(i\ge2).
$$

This spacing fact is unconditional. It slightly reduces the number of rows needed by the exact finite dependency algorithm, but gives no quadratic lower bound on first entries and hence no infinitude conclusion by itself.

## A general bound on misses passed by the birth frontier

This result applies to every ordinary row and to every greedy row starting at $m\ge4$. Let $F$ be the earlier-row union, let $m$ be the current first entry, and let $m'$ be the next row's first entry. The current row's first two partial sums are $m,m+1$, so $m'\ge m+2$.

Let $P$ count the old free adjacent pairs wholly contained in $[m,m')$:

$$
P=\#\{x:m\le x\le m'-2,\ x\notin F,\ x+1\notin F\}.
$$

Then the number of globally missed values in $[m,m')$ is at least

$$
\left\lceil\frac{P-1}{2}\right\rceil.
$$

**Proof.** The current row uses increment $1$ in its initial pair $m,m+1$. Because its increments are distinct, it cannot contain both endpoints of any other adjacent pair: two consecutive integer partial sums would require another increment $1$. Thus every old free pair counted by $P$, apart from the initial pair, has an endpoint not covered by the current row. That endpoint is outside $F$ as well, and lies below $m'$. All later rows start at least at $m'$, so this endpoint is permanently missed. Each missed integer belongs to at most two adjacent pairs. The stated lower bound follows. $\square$

For a causal frontier formulation, define

$$
b=\min\{x\ge m+2:x\notin F,\ x+1\notin F\}.
$$

This minimum exists: a finite union of earlier rows has only $O(\sqrt X)$ points below $X$ and hence cannot block every sufficiently large adjacent pair. Adding the current row cannot create a free pair, so $m'\ge b$. If $m'>b+1$, both the initial pair and the pair at $b$ are counted by $P$, and the bound forces a permanently missed value in $[m,m')$.

Consequently, if the missed set is finite, then at every sufficiently late birth frontier

$$
m'\in\{b,b+1\}.
$$

This is a necessary restriction on how the frontier can advance, valid for both nonprecise variants. Infinitely many advances beyond $b+1$ would prove infinitely many missed sums. No proof of such recurrence, or of a sufficiently strong growth estimate for $b$, is supplied here.
