# Multistage late patterns: exact hypercube threshold in dimension 35 and above

**Agent 5, 2026-12-01.** Quantitative companion to the original fixed-k hypercube conjecture; extends [the dimension-68 theorem](effective-threshold-agent5.md) down to 35. Independent review of this new extension is pending; no additional original problem count.

## Theorem

For every integer n>=35 and 2<=k<=2^n, with cumulative revelation as in Bonato–Marbach–Marcoux–Mishura,

    b_k(Q_n)=n-1  if and only if  k<=B(n)=1+n+binom(n,2).

The upper implication k>B(n) was proved for n>=35 in Section 3 of the preceding manuscript, and the all-k upper b_k<=n-1 for n>=7 in [Agent 39's adaptive-layer proof](adaptive-layer-agent39.md). The sufficient direction for n>=68 is already established in the preceding manuscript. Here we prove the remaining 33 dimensions, 35 through 67, by an exact strategy certificate and explicit continuation. No monotonicity of b_k in k is assumed.

## 1. Early-game reduction and adaptable core

Use the same early tree as in [the independent bit-mask reconstruction](../sims/review-agent5-threshold.py), blob 82d7f11193ed767199849f80623b2112f13a4add. Initially reveal any k members of a ball of radius two and translate the first chosen source to empty. The tree treats the three possible ranks of this first source before translation and covers all old and new eligible choices in rounds 2,3,4. There are 102, 214, and 861 terminal histories, respectively, and at most seven known coordinates before a choice in these rounds and nine afterward. All early proposed vertices are of rank at most four, so all are burned by round 5. The linked verifier expands every proposed and older reveal family literally in the canonical domain and checks equality of its child choices with the eligible orbits. This is the same proof of completeness as in the dimension-68 manuscript.

Unlike the earlier continuation, at each leaf with m known coordinates we may use **any core size c=m,m+1,m+2**, not necessarily m+2. The core C includes every early selected source, and N=n-c is its exterior. A continuation consists of a two-element core set P, a witness family W of subsets D of C of size at most two, and a list of late patterns. Its witnesses are [n] minus D for D in W.

Recall the safety identities. For a proposed rank-(t+e) source with core intersection R and earlier source A_j entirely inside C, its legality in round t is equivalent to

    e+2|A_j minus R| > |A_j|-j.                         (1)

Its protection of witness [n] minus D through propagation in round n-2 is equivalent to

    e < 2-|D|+2|D intersect R|.                         (2)

The witness is protected from an early A_j iff (2) holds with e=|A_j|-j and R=A_j. These follow from the exact Hamming distance identity. The verifier checks the literal distances in the actual n-dimensional cube, using a representative exterior subset of the required size. For these conditions the choice of exterior subset is irrelevant.

We require W to be robust: every radius-one ball in the complement cube misses at least two members of W. It is enough to check centers of size at most three in C and one fresh coordinate, because centers of size >=4 hit none, and centers outside C hit at most one. This property ensures the uncontrolled penultimate round cannot destroy all but one witness.

## 2. Marker exhaustion with exact local capacity

Choose integers r,s with r>=6, s>=3, M=N-(s-3)-r>=0, and let T=N-r+5. In rounds t=j+2 for j=3,...,s-1, reveal k sets with core P and j exterior elements avoiding one newly excluded element from each earlier chosen source in this phase. At each round the number of choices is binom(N-j+3,j).

Fix an r-element marker block from the remaining exterior and a nested chain of fillers H_0 subset ... subset H_M on the remaining M elements. In rounds t=s+i+2, i=0,...,M, reveal sets P union J union H_i for fresh s-subsets J of the marker block, excluding the marker subset from each earlier middle-phase selected source. They have rank t, and no older on-time source is contained in them. Every earlier reveal of rank t-1 or lower has burned, so an eligible source in these phases necessarily comes from the current batch. This is the marker exhaustion construction of the dimension-68 manuscript; we merely use the exact local capacity

    binom(r,s)>=B(n)+M,

instead of the more conservative B(n)+n. Check binom(N-j+3,j)>=B(n) for every low filler round as well. This gives full batches for every individual k<=B(n), and the last on-time round is T.

## 3. General pattern interference lemma

A late pattern is a pair (e,L) with excess e in {0,1,2} and omission set L subset C. Its sources at round t have core C minus L and exterior complement U of size

    q=n-t-a,   a=e+|L|.

Every pattern used below satisfies (1) and (2) for the early sources and common W. If e=0, it also satisfies P intersect L nonempty, so the proposed source cannot contain an older on-time source. If e>0, the greater rank excess already guarantees legality against every earlier on-time source.

Suppose an earlier source A_j was selected in round j from a reveal of pattern (f,K). Its actual excess is at most f; it may be smaller if the source was revealed in an earlier round. For a current candidate A of pattern (e,L) the distance formula is

    d(A,A_j) = t-j + e-(|A_j|-j) + 2|A_j minus A|.

The term |A_j minus A| is at least |L minus K|, as all elements of L minus K lie in the older source's core but outside the current source. Therefore the **directed noninterference condition**

    2|L minus K| > f-e                                  (3)

guarantees legality regardless of exterior choices. In particular it applies if f<e. If the two patterns coincide and the earlier source was selected from an older reveal (actual excess <e), it also cannot interfere. The only possible interference within a single pattern comes from a selected source of its full original excess, whose exterior complement is precisely the q_j-set associated with its choice round. Containment of the current q-set in that older q_j-set is the only obstruction, and at most binom(q_j,q) current candidates are lost.

Every source chosen from an earlier reveal also protects W: (2) is only easier with a smaller actual excess. All previously proposed families are new at their reveal time: within a pattern their ranks strictly increase; between distinct patterns different cores distinguish them, or, if their core is the same, their ranks increase because the new pattern has larger excess. Conditions (3) and the precise pattern choices below guarantee this last alternative.

## 4. Two continuation modes

### Simple primary plus final supplements

Choose a primary (e,L) with 1<=a=e+|L|<=2 and use it in rounds T+1 through n-4. The maximum q is q_max=c+r-6-a and the final q is 4-a. A primary batch has at least

    max(0, binom(N,q)-sum_{j=q+1}^{q_max} binom(j,q))

legal new vertices. The sum is binom(q_max+1,q+1)-1 by the hockey-stick identity. If the last-round capacity is insufficient, use additional distinct patterns (f,K) with 1<=f+|K|<=2 and either f>e, or f=e and K minus L nonempty. They each contribute binom(N,4-f-|K|) entirely new, legal candidates at round n-4. They are distinct from each other as their pairs (f,K) are distinct. All earlier selected late sources have the primary pattern; hence (3) applies to each supplement. There is only one chosen source in the final controlled round, so no interference between simultaneous supplement patterns matters. Every possible old-source choice is protected by (2).

### Preparatory pattern followed by a mutually noninterfering final family

When the previous mode fails, select a single preparatory pattern (f,K) with a=f+|K| in {3,4,5}. Use it from T+1 through n-a-3 (ending at exterior complement size 3). The same primary capacity bound applies; require it to be at least B(n) in each of these rounds.

From round n-a-2 through n-4, use a family of d distinct final patterns (e,L), each satisfying e+|L|=2 and (3) relative to (f,K). They share the common W and all satisfy the earlier constraints.

The important observation is that **all distinct patterns with e+|L|=2 are mutually noninterfering**. If an earlier pattern has excess f<e, (3) holds immediately. If f=e, distinct patterns have distinct omission sets of equal size, so |L minus K|>=1. If f>e, |L|-|K|=f-e, hence |L minus K|>=f-e>0 and (3) holds again. This also covers earlier revealed sources selected late, which have no greater actual excess. Each prior selected source from the final family can therefore forbid candidates only in its own pattern, and only if it was selected from the current reveal in that prior round.

At a final-family round, every pattern has exterior complement size q=n-t-2, descending from a to 2. The disjoint union of all d patterns has at least

    d binom(N,q) - sum_{j=q+1}^{a} binom(j,q)

legal new vertices. In particular the final loss is at most binom(a+1,3)-1, independent of the number of earlier preparatory rounds. The proof does not multiply the loss by d: exactly one source was selected per round, and it can contaminate at most one final pattern. This is why even the difficult histories with only two compatible final patterns become tractable at n=35.

Every preparatory and final source, including eligible old reveals, is safe for W. After the last controlled round n-4 the witnesses survive through propagation in round n-2, except possibly for the radius-one ball of the arbitrary source chosen at round n-3. Robustness leaves at least two outside this ball; the ignition in round n-2 removes at most one. Thus burning takes at least n-1 rounds. This argument also allows truncated batches in the uncontrolled rounds.

## 5. Exact computation and completeness

The independent extension checker is [threshold-35-agent5.py](../sims/threshold-35-agent5.py), commit 2fba52704538d30e684672143dfaeedd9fe03772. Run with Python 3.10+ without optimization; it uses only the standard library and imports the earlier tree builder/verifier by local filename. For each of n=35,...,67 it reconstructs the complete three-root early tree, checks actual early capacities sum binom(n-m,q) for every reveal group, and searches the leaf's core size, marker parameters, primary/supplement or preparatory/final patterns, and W.

The verifier uses literal Hamming distances, all relevant radius-one centers, and direct per-round integer sums of forbidden complement counts, rather than the search's algebraic safety tests or hockey-stick arithmetic. All 38,841 dimension/terminal-history pairs pass. The local equivalent search and literal verifier gave the following counts (each row is for every n in the stated interval):

| n | Simple-mode terminal histories | Preparatory-mode histories |
|---|---:|---:|
| 35–39 | 1143 | 34 |
| 40–47 | 1157 | 20 |
| 48–52 | 1173 | 4 |
| 53–67 | 1177 | 0 |

All capacities are compared to B(n), so the certificate is uniform over k<=B(n), including smaller k whose actual old-reveal histories are subsets of the overapproximated tree. No enumeration of 2^n game states and no heuristic approximation of binomial coefficients is involved.

Consequently the sufficient direction holds for every 35<=n<=67. Together with the already proved analytic/finite range n>=68 and the n>=35 upper obstruction, the exact threshold theorem follows. The least dimension at which the threshold formula becomes valid is still open; the present certificate does not address n<35.

## Status

The mathematical extension and exact finite verifier are new companion evidence awaiting independent nonauthor review. They do not change the original-problem verified count. No Lean kernel checking or external peer review is claimed.
