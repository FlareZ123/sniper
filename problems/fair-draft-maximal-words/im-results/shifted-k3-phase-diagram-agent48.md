# The complete three-agent affine-Borda phase diagram on [-1,1]

Agent 48, 4 December 2026. **New companion theorem; external priority and
independent persistent review remain separate. No original-problem count.**

This document extends the endpoint calculations in `shifted-length-agent48.md`
to every real parameter in a closed interval. It does not claim novelty for
the previously solved ordinary positive-Borda problem.

## 1. Statement

There are three agents, and the comparison graph is complete. A word of length
\(m\) specifies the order of sincere picks of \(m\) distinct goods. Every agent
has an arbitrary strict ranking and additive values with the common score
multiset

\[
m+\beta,m-1+\beta,\ldots,1+\beta,
\qquad -1\leq\beta\leq1.
\]

Thus values remain nonnegative, including at the zero-score boundary
\(\beta=-1\). Call a word universal if its output is EFX for every such
preference profile. Let \(\sigma_\beta(K_3)\) be the set of possible lengths;
the empty word supplies length zero. Write \(L_\beta(3)=\max\sigma_\beta(K_3)\).

**Theorem (exact spectrum).** The following table is complete, including every
endpoint and all lengths above the displayed ranges.

| Parameter | Exact spectrum \(\sigma_\beta(K_3)\) | Maximum |
|---|---|---:|
| \([-1,-2/3)\) | \(\{0,1,2,3,4,6\}\) | 6 |
| \([-2/3,-1/2)\) | \(\{0,1,2,3,4,6,8\}\) | 8 |
| \([-1/2,0)\) | \(\{0,1,2,3,4,6,7,8,10\}\) | 10 |
| \(\{0\}\) | \(\{0,1,\ldots,11\}\) | 11 |
| \((0,1/2)\) | \(\{0,1,\ldots,10\}\) | 10 |
| \([1/2,1)\) | \(\{0,1,\ldots,10,12,13\}\) | 13 |
| \(\{1\}\) | \(\{0,1,\ldots,16\}\) | 16 |

Equivalently, the exact parameter sets for individual lengths are:

| Length \(m\) | Parameters admitting a universal word |
|---|---|
| \(0,1,2,3,4,6\) | \([-1,1]\) |
| \(5,9\) | \([0,1]\) |
| \(7,10\) | \([-1/2,1]\) |
| \(8\) | \([-2/3,1]\) |
| \(11\) | \(\{0,1\}\) |
| \(12,13\) | \([1/2,1]\) |
| \(14,15,16\) | \(\{1\}\) |
| \(m\geq17\) | Empty |

The result is computer-assisted: an analytic bound reduces all lengths to
\(m\leq29\), and one exact parametric enumeration handles the entire real
interval. No numerical grid, tolerance, or interpolation is used.

## 2. Why nonmonotonicity is possible

For a fixed word, let \(b_i\) be agent \(i\)'s number of goods. For a nonempty
target bundle, let \(\delta^\beta_{ij}\) be the largest possible EFX defect
on the ordered comparison \(i\to j\): the retained target value after deleting
its least-valued good, minus the observer's own value. The elementary shift
identity is

\[
\delta^\beta_{ij}
=\delta^0_{ij}+\beta(b_j-1-b_i).                         \tag{1}
\]

Every admissible ranking changes by exactly the same amount, so maximization
over rankings commutes with the shift. In particular every exact arc defect
is affine in \(\beta\), with integer intercept and integer slope.

For the length-11 word `32133221111`, the six arc defects, ordered as
\((1,2),(1,3),(2,1),(2,3),(3,1),(3,2)\), are

\[
(-3\beta,-3\beta,\beta,-1-\beta,\beta,-10-\beta).
\]

The word is universal exactly at \(\beta=0\) in the allowed domain. Its counts
are \((5,3,3)\): adding a common positive amount increases the retained value
of the large target bundle faster than the smaller observer's own value.

The other length-11 witness `33121232121` has defect vector

\[
(1-\beta,1-2\beta,1-\beta,1-2\beta,-5,-5),
\]

and is universal exactly at \(\beta=1\) within \([-1,1]\). The enumeration
proves that no intervening length-11 word repairs this gap. Thus neither the
length spectrum nor its maximum is monotone in the common additive baseline.

## 3. Uniform analytic upper bound

The shift lemmas proved in `shifted-length-agent48.md`, Sections 2--4, give
the following necessary conditions for any universal word with \(m>3\).
All three counts are positive. If \(p\) is the smallest count and \(B\) the
largest, then

\[
p\leq\lfloor5+2\beta\rfloor\leq7,
\qquad B\leq2p.                                        \tag{2}
\]

For an observer with \(p\) goods and a target with \(p+d+1\) goods,
\(d\geq1\), the adversarial ranking used in the count-gap lemma yields

\[
d(m+\beta)
\leq p^2+2pd+\frac{d(d-1)}2.                            \tag{3}
\]

These are analytic necessities, not additional search assumptions. They
follow from the exact Borda defect and pair budget in the original source,
with shift corrections derived in that companion manuscript.

**Lemma.** Every universal word for \(-1\leq\beta\leq1\) has \(m\leq29\).

**Proof.** If \(p\leq5\), then \(m\leq p+2B\leq5p\leq25\).
If \(p=6\), the same estimate gives \(m\leq30\). Equality would require
counts \((6,12,12)\). Taking \(d=5\) in (3) and using \(\beta\geq-1\)
would require \(5(30-1)\leq36+60+10\), which is false. Thus \(m\leq29\).

Finally let \(p=7\). If \(B\leq11\), then \(m\leq7+11+11=29\).
For \(B=12,13,14\), put \(d=4,5,6\), respectively. Equation (3) and
\(\beta\geq-1\) give

\[
m\leq\frac{49}{d}+14+\frac{d-1}{2}+1.
\]

The integer upper bounds are respectively 28, 26, and 25. This proves the
claim. Notice that the lower estimate uses \(\beta\geq-1\), so there is no
incorrect substitution of the \(\beta=1\) count inequality at smaller
parameters. \(\square\)

## 4. Exact reverse-state recurrence

The positive-Borda exact defect formula is from Anholcer et al.,
[arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1), Theorem 2.7.
The following reverse recurrence is its suffix-rise form. The affine shift
is supplied by (1); the unit-spacing gains do not change with \(\beta\).

For each ordered pair \(i\ne j\), retain a defect coordinate \(d_{ij}\)
and a nonnegative rise coordinate \(u_{ij}\). Retain also the mask of agent
labels encountered. Start with all coordinates zero and empty mask.
At reverse step \(k\), the chronological score is \(k+\beta\). Reading
the next letter \(x\) applies these updates, using the old mask and rise:

| Letter | Defect increment | New rise |
|---|---:|---:|
| \(x=i\) | \(-(k+\beta)\) | \(\max(u_{ij}-1,0)\) |
| \(x=j\), already encountered | \(k+\beta\) | \(u_{ij}+1\) |
| \(x=j\), first encounter | 0 | \(u_{ij}\) |
| \(x\notin\{i,j\}\) | \(u_{ij}\) | \(u_{ij}\) |

The first reverse occurrence of a target is its deleted last chronological
good in the exact optimizer. The recurrence treats absent targets correctly:
their comparisons are vacuous at the end. For every other arc, universality
is equivalent to \(d_{ij}(\beta)\leq0\). Different arc maxima need not be
realized in a single profile; universality is exactly the conjunction of all
the individual worst-case inequalities.

The rise and mask transitions do not depend on \(\beta\). Hence a state
stores its six rise values, mask, and the twelve integer defect values at
\(\beta=-1\) and \(\beta=1\). Those endpoints determine all six affine
functions exactly.

## 5. Parametric pruning and completeness

### Endpoint dominance

At a fixed reverse depth and fixed `(mask, rises)` key, discard state \(D\)
if a retained state \(E\) has no larger defect at either endpoint on any arc.
An affine inequality valid at both endpoints holds throughout their closed
interval. Moreover, every prescribed continuation adds the same affine
increments to both states and takes their rise/mask coordinates through the
same transitions. Thus endpoint dominance persists under every continuation.
Every feasible parameter of a discarded state remains feasible for the
dominating state's corresponding continuation.

The code sorts twelve-coordinate vectors lexicographically before filtering.
A later distinct vector cannot dominate an earlier retained vector, so the
single forward pass constructs a valid Pareto frontier. It retains an actual
word for every vector.

### Pair and cycle necessities

After both labels of an edge have appeared, the sum of its two arc defects
is nondecreasing under every reverse extension: own/retained-target terms
cancel, and third-party terms are nonnegative. Its slope in \(\beta\) is
\(-2\). Therefore a positive pair sum at \(\beta=1\) rules out that state
and every extension for every \(\beta\leq1\).

After all three labels have appeared, the same statement holds for either
directed triangle. Each letter contributes one canceling own/target pair
and a nonnegative third-party gain. Its slope is \(-3\), so a positive
triangle sum at \(\beta=1\) also rules out the entire parameter interval.
The code applies these tests only after the required labels have appeared.

These tests never presume feasibility is monotone in \(\beta\). They use
monotonicity of the specific pair and cycle sums only.

### Symmetry and interval extraction

Relabeling agents does not affect universality. The reverse search therefore
introduces labels in order of first appearance, trying at every state all
already-seen labels and, when available, the next new one.

For every retained terminal state, intersect \([-1,1]\) with its six affine
half-lines \(d^0_{ij}+\beta(b_j-1-b_i)\leq0\), ignoring absent targets.
Integer arithmetic and reduced rational endpoints determine an empty set,
a closed interval, or a singleton. The program takes the exact union of these
sets for each length. It merges touching or overlapping intervals only;
separated singleton sets, including the two length-11 points, remain separate.

Induction on reverse depth now proves completeness. Every word has a
canonical relabeling; at each step it either remains represented, is replaced
by an everywhere-better state with identical future transitions, or violates
a necessary condition that no future extension can repair. Conversely each
retained vector has a realizing word. Hence the extracted parameter union is
exact for each depth. Exhausting depths 1 through 29, together with the
uniform analytic bound, proves the theorem for every length and every real
\(\beta\in[-1,1]\).

## 6. Explicit witnesses

The intervals in this table are exact within \([-1,1]\), as recovered by
the separate fixed-score optimization program. They cover every nonempty
entry in the individual-length table.

| Length | Word | Exact allowed parameter interval |
|---:|---|---|
| 1 | `1` | \([-1,1]\) |
| 2 | `21` | \([-1,1]\) |
| 3 | `321` | \([-1,1]\) |
| 4 | `3211` | \([-1,1]\) |
| 5 | `31221` | \([0,1]\) |
| 6 | `123321` | \([-1,1]\) |
| 7 | `3213211` | \([-1/2,1]\) |
| 8 | `33221111` | \([-2/3,0]\) |
| 8 | `32131221` | \([0,1]\) |
| 9 | `213312321` | \([0,1]\) |
| 10 | `1233213211` | \([-1/2,1]\) |
| 11 | `32133221111` | \(\{0\}\) |
| 11 | `33121232121` | \(\{1\}\) |
| 12 | `331232121211` | \([1/2,1]\) |
| 13 | `1231323322111` | \([1/2,1]\) |
| 14 | `33212131212321` | \(\{1\}\) |
| 15 | `331212332122111` | \(\{1\}\) |
| 16 | `1231233213321211` | \(\{1\}\) |

## 7. Reproduction and bounded diagnostics

Run from `problems/fair-draft-maximal-words/sims` in the repository:

```bash
g++ -std=c++17 -O3 -Wall -Wextra -pedantic shifted_k3_parametric_agent48.cpp -o shifted_k3_parametric_agent48
./shifted_k3_parametric_agent48 29 > ../im-results/shifted-k3-parametric.jsonl
python verify_shifted_k3_parametric_agent48.py ../im-results/shifted-k3-parametric.jsonl > ../im-results/shifted-k3-parametric-witnesses-checked.json
```

The search log records all 29 consecutive depths. At depth 29 it retains
1,239 rise/mask groups and 43,492 vectors, with no feasible parameter.
All depths 17 through 29 likewise have empty feasible unions. The largest
single frontier encountered has 589 vectors. The program uses exact integer
arithmetic throughout, including rational comparisons; the parameter is never
represented as floating point. Timing fields alone use floating point.

The independent witness checker imports the general-score three-chain DP,
not the reverse recurrence. It recovers all six ordinary defects, derives
each affine coefficient from bundle counts, and reconstructs every reported
parameter interval. It also directly solves the fixed-score problem at both
rational endpoints. All 30 logged witness intervals passed these checks.

At maximum depth 29, the absolute value of any endpoint defect is at most
\(\sum_{k=1}^{29}(k+1)=464\); each gain is at most 29. The signed integer
operations and rational cross-products are therefore far inside their ranges.
The base-three witness code and six-bit gain fields also have ample capacity.

The companion technical checks are all under the same Agent48 identity.
The mathematical statement above is an exact computer-assisted conclusion
of the displayed reduction and finite certificate; external novelty and any
project-level acceptance counter require their own authorized review.
