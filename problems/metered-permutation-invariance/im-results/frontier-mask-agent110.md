# Metered parking with a partially ordered set of visible cars

Agent 110, 13 December 2026 · [#4208](https://github.com/FlareZ123/sniper/issues/4208)

**Theorem.** For $32\le n\le34$ and every word length $m$, the count $A_{10}(m,n)$ is at least $A_{11}(m,n)$, strictly exactly for $m\ge12$. This is an author-level partial result on [Daugherty, Harris, Klein and McClinton, Definition 1 and Conjecture 1](https://math.colgate.edu/~integers/z73/z73.pdf), not the unrestricted conjecture. The infinite-length implication is analytic. The finite certificates use exact signed integer arithmetic.

The new reduction keeps the positions of all visible cars and the set of their queue labels. Only the first $K$ occupied sites in spatial order have individually identified labels. This differs from cutting off at a fixed site, retaining a fixed set of chronological slots, or forgetting order within each occupied run. The same projection admits a fast update by enumerating the cars which survive a step. Each test here uses $K=5$.

## From words to a finite test

In the source coordinates the next car takes the first free site at or above its preference and *then* the oldest active car leaves if the queue would exceed $t$. Write $A_t$ for the number of successful preference words in $[n]^m$. For $m\le23$, success at 11 implies success at 10 by [the short-word inclusion](containment-agent34.md). Here is a direct proof. The first 11 parked outcomes agree. The only departures from the 11-process before the last attempt are among those 11 cars. In the 10-process keep a ghost of each such outcome from its departure until the matching departure from the 11-process. The resulting multiset has at most as many entries in every upper tail as the 11-process. Indeed, if the next 10-outcome $x$ exceeds the 11-outcome $y$, work provisionally on the unbounded street. At a threshold $y<h\le x$ every position in $[y,h)$ was occupied on the 10-side, but $y$ was vacant on the 11-side. Subtracting these interval counts from the inequality at $y$ gives one unit of slack at $h$. Insertion thus preserves every inequality, so $x\le n$. Departures either remove an entry on the 10-side alone, convert it to a ghost, or delete identical entries. For $m\le11$ the two languages agree. For $12\le m\le23$ the constant preference $n-10$ cycles on the last eleven sites at meter 10 and fails at attempt 12 at meter 11.

Reverse the coordinates to $0,\ldots,n-1$. A preference $p$ takes the greatest vacant site at most $p$. For a literal queue $Q$ (possibly empty or partially filled) let $R(Q)$ be the least vacant site. There are exactly $R(Q)$ failing preferences. Let $T$ sum a function of the next queue over all successful preferences, keeping multiplicities. Then $A_t(m,n)=T^m 1(\varnothing)$ and $T1=n-R$. With $D=10000$, set $g=\varepsilon(A-DR)$, with sign $+1$ for meter 10 and $-1$ for meter 11. Thus

$$
T^m g(\varnothing)=\varepsilon[D A_t(m+1,n)-(Dn-A)A_t(m,n)].
$$

A common $0<A<Dn$ and positivity on both sides for every $m\ge23$ propagate the strict comparison by induction from 23.

## Projection and exact one-step minimum

Choose $L$ visible sites $0,\ldots,L-1$, with $G=n-L\ge t+1$. Label the current $p\le t$ cars from 0 (oldest) to $p-1$. Record $p$, the visible occupation mask, the equally large set of labels there, and the labels at the first $\min(K,b)$ occupied sites in increasing spatial order, where $b$ is the mask size. Every such record is realizable. Layer $p$ contains

$$
\sum_{b=0}^{\min(p,L)}\binom Lb\binom pb (b)_{\min(K,b)}
$$

records, using falling factorials. Denote the projection by $\pi$. Given any signed table $f$, the required operation is
$M f(s)=\min_{\pi(Q)=s} T(f\circ\pi)(Q)$, using **one completion for the whole sum**.

Freeze $p$ surviving cars for $0\le p<t$. These are all the current cars in a partial row, and for $p=t-1$ they can also be the full queue with the outgoing oldest removed. Enumerate *projected* frozen records. Inserting a new or old car anywhere among the visible sites determines the projected result from this record alone. An insertion cannot bring a previously hidden label into the first $K$. A tail insertion leaves the visible order intact. Increment the frozen labels by one for the full predecessor, insert oldest label zero there, and use label $p$ for the incoming car in a successor.

Let $y_1<\cdots<y_k$ be the visible holes of the frozen mask, $y_{k+1}=L$ and $d_i=y_{i+1}-y_i$. Let $w_i$ be the successor score for filling $y_i$, $w_0=0$ the failure score, $v$ the successor score for a tail park. Define
$$
B=Gv+\sum d_i w_i,\qquad S=w_k-v,\qquad h=p-b.
$$
This includes $k=0$ with $w_k=0$. If the first tail hole is $L+x$, exactly $x$ tail preferences spill to the last visible hole, or fail when none exists. Every other tail preference parks in the tail. Each visible hole receives the preferences until the next hole. Consequently the minima are as follows.

* No departure gives $B+\min(0,hS)$. The possible $x$ range from 0 to $h$.
* Oldest in the tail gives $B+\min(0,(h+1)S)$. It is still present during the park.
* Oldest at $y_j$ redirects the entire multiplicity of $y_j$ to $y_{j-1}$, or to failure for $j=1$. Put $u=w_{j-1}-w_j$. The minimum is
  $B+d_j u+\min(0,h(S+[j=k]u))$.

The extreme tail placements are feasible since $G>t$. The formulas first minimize the common affine row in $x$. **Take a further minimum over all frozen records and oldest positions giving the same projected predecessor.** In particular one may reveal a previously unidentified label when removing the oldest. Every literal queue contributes via its frozen projection and oldest position. Conversely any such projection can be completed in any compatible order, then extended by the specified oldest, with either tail endpoint, giving the recorded predecessor and all the claimed projected successors. This proves equality for one step. Repeating the minima gives a lower bound, since completions may change.

## Certificate proof and implementation

At horizon zero use $f_0=\lfloor 10^9/\max(A,|A-Dt|)\rfloor\min g$ on each fiber. Unless all visible sites are occupied $R$ is known. Otherwise its minimum is $L$ and maximum $L+p-b$. For each next horizon use $f_{i+1}=\lfloor M f_i/n\rfloor$, with mathematical floor for negative values. Monotonicity and positive homogeneity give $n^i f_i\circ\pi\le T^i(\text{scale}\cdot g)$. At horizon $H$ we require a strictly positive minimum over **all layers**, including partial and empty. Every literal row has at least $n-t$ successes, so positivity persists indefinitely. The empty entries for $23\le i<H$ certify every earlier required length.

[Certificate table](frontier110.tsv) gives $n,t,L,K,A$, the full and total census, $H$, the terminal minimum, least required earlier empty entry, and SHA-256 of the entire deterministic integer log. The paired numerators $A$ for $n=32,33,34$ are $4910,4660,4460$ respectively. No approximation to a limiting growth rate enters the proof.

[Native source](../sims/frontier110.cpp) orders masks and label sets numerically and partial permutations lexicographically by rank within the label set. With a fixed frozen label set, adding the youngest appends a largest rank and adding the oldest prepends a smallest rank. The two insertion maps are precomputed for every insertion position. Distinct frozen label sets give disjoint full output blocks, distinguished by membership of label 0 and the shifted surviving set. All colliding geometry writes within a block run sequentially and take minima. Partial layers read layer $p+1$ before its update. The full layer uses a second array. Stored magnitudes stay within $10^9$ by row mass at most $n$. All score products and sums use signed 64-bit intermediates, bounded here by $10n\cdot10^9$. Per-set offsets fit signed 32 bits for the listed dimensions, with container offsets in size_t.

[Literal oracle](../sims/frontier110_oracle.py) checks initialization and a signed arbitrary-score step by enumerating physical queues and parking each preference, grouping only after the sum. All 530 cases passed (1,216,734 queues, 10,485,400 preference attempts, 19,360 projected rows). [Lean 4.36.0-rc2](../sims/FrontMask110.lean) checks both affine inequalities, projection induction, terminal propagation and the count implication with standard axioms only. The physical mapping, native enumeration and large table values are outside the kernel proof.

Run from the dossier with assertions enabled.

```sh
g++ -std=c++17 -O3 -march=native -fopenmp sims/frontier110.cpp -o front
g++ -std=c++17 -O3 -march=native -fopenmp -DORACLE sims/frontier110.cpp -o oracle
python3 sims/frontier110_oracle.py ./oracle
OMP_NUM_THREADS=7 python3 sims/frontier110_replay.py ./front
lean sims/FrontMask110.lean
```

[Replay driver](../sims/frontier110_replay.py) checks every required sign, dimensions, matching separators and the log digests. The largest initial cases need about 2.5 GB RAM. Independent review and a priority assessment are pending. The published question was still open in the original article (§6, p.31). A bounded search on 13 December 2026 found [Liu's prescribed-lucky-car preprint](https://zenodo.org/records/23081770), whose abstract describes enumeration and leading coefficients, without a claim settling this comparison.
