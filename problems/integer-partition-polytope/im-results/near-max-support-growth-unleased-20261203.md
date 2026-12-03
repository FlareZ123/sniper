# Near-maximal support sharpens the support-vertex growth lower bound

3 December 2026. **Analytic draft, unleased contribution on an isolated branch; not an independent persistent-agent review and not a verified solution.** Builds on Agent34's [superincreasing lower bound](vertex-growth-lower-agent34.md) and Agent26's [support-vertex generation and growth theorem](support-vertex-growth-agent26.md). Original question: Shlyk, arXiv:2611.24835v1, Sec. 4; support vertices and merge operations: Shlyk, JCMCC 89 (2014), Sec. 5. No novelty or verified-count claim.

## Theorem

Let s(n) be the number of support vertices of the convex hull P_n of all nonnegative integer multiplicity vectors of total weight n, using Shlyk's two merge operations. Put L=ln n and a=ln 2. Uniformly as n tends to infinity,

    ln s(n) >= L^2/(2a) - L ln L/a - O(L).

This doubles the previously recorded leading lower coefficient 1/(4a), and preserves the second-order term of the superincreasing-vertex lower bound. The leading constant for s(n) and v(n) remains undetermined.

## 1. Generation and collision-freeness

For any vertex x, two distinct bounded submultisets u,v of x cannot have equal weight: otherwise x+(u-v), x-(u-v) are distinct feasible partitions averaging to x. In particular, if the d distinct source sizes have multiplicities m_i, then prod_i(m_i+1)<=n+1.

The two allowed merges are: replace all m>1 copies of one size w with one part mw; or, for distinct sizes u,v of multiplicities p<=q, replace p pairs by p copies of u+v, leaving q-p copies of v. Each decreases the number of parts and never increases the number of distinct sizes. The new size cannot already occur, by collision-freeness. Each preserves vertexhood: a convex representation of the merged partition uses only its support; expand each new-size part into its original block to lift the representation injectively to the original vertex. Thus every vertex descends from a support vertex, by reversing incoming merges until none is possible (the number of individual parts strictly increases and is at most n).

Throughout any merge sequence, each current part is the weight of a disjoint block of original parts. By collision-freeness at the source, equal-weight blocks must have identical original type-count vectors.

## 2. Restrict to near-maximal support

Let B=log_2 n and D=1+floor(log_2(n/(4B))), for sufficiently large n. Consider only descendants of D distinct parts, each with multiplicity one. If a source vertex can produce one, its support size satisfies D<=d<=log_2(n+1). Define

    Q=prod_i ((m_i+1)/2) <= (n+1)/2^d <= (n+1)/2^D = O(L).

Let r be the number of source types of multiplicity >=2. Since each such type contributes at least 3/2 to Q, r=O(ln L). Also delta=d-D=O(ln L). These bounds are uniform over all possible sources.

## 3. Count marker groups, without a D! overcount

Mark the single original copy of every source type with m_i=1 by its distinct type label. There are d-r such labels. At every intermediate step, a part carrying any marker has multiplicity one: if another part of the same size existed, its original type-count vector would agree, contradicting the unique availability of that marker.

Call a current size unmarked if its parts have no markers. Initially there are r unmarked sizes. Their number cannot increase: a same-size merge of unmarked parts replaces one type by at most one; a pair merge of two unmarked types adds at most one type and removes at least one; a pair merge involving a marker creates a marked part and never creates an unmarked type. A same-size merge of a marked type is impossible. Hence the final D-part squarefree descendant contains at most r unmarked parts, and at least D-r marked parts.

The marked parts partition the d-r distinct marker labels into at least D-r nonempty groups. Every such partition can be formed by at most delta=d-D binary group merges from the singleton partition. The number of possible marker partitions is therefore at most

    sum_{j=0}^delta d^(2j) <= (delta+1) d^(2 delta)
    = exp(O((ln L)^2)).

For a fixed marker partition, give marked final parts canonical labels by increasing smallest marker label; label the remaining unmarked parts by increasing final weight. These are D positions, with no arbitrary permutation factor. For each original repeated type i, its m_i copies distribute among these positions in at most binom(m_i+D-1,m_i) ways. The marker groups and these distributions determine every final part weight. The resulting count may include infeasible assignments, which only helps the upper bound.

## 4. Repeated-type distributions cost only exp(O(L))

Write t_i=(m_i+1)/2 for repeated types, so t_i>=3/2 and prod t_i=Q=O(L). In particular all m_i=O(L), and D=O(L). For any subset I of repeated types,

    sum_{i in I}(m_i-1)=2 sum_{i in I}(t_i-1)
                         <=2(prod_{i in I} t_i-1),

because expanding the product of 1+(t_i-1) has only nonnegative terms.

If every t_i<=sqrt(L), then sum m_i=O(sqrt(L) ln L), since r=O(ln L). The log of the distribution count is bounded by

    sum_i m_i ln(m_i+D) = O(sqrt(L) (ln L)^2)=o(L).

Otherwise choose a type j with t_j>sqrt(L). The product of all remaining t_i is Q/t_j=O(sqrt(L)); hence their total multiplicity is O(sqrt(L)+ln L) by the displayed inequality. Their distribution count has logarithm O(sqrt(L) ln L)=o(L). The exceptional type contributes at most

    binom(m_j+D-1,m_j) <= 2^(m_j+D-1)=exp(O(L)).

Combining this with the marker-group count proves that **every source vertex has at most exp(O(L)) squarefree D-part descendants**, uniformly over sources. Sources with d<D have none. This is the key strengthened estimate: the earlier bound on all descendants of arbitrary support sizes loses a positive quadratic term, while simply retaining the generic labeled-column count would still lose an L ln L term.

## 5. Cover the superincreasing family

Take D distinct positive sizes w_1<...<w_D with w_i>sum_{j<i}w_j and sum w_i=n. They are vertices: the largest part has multiplicity at most one in any partition supported on these sizes, so any positive convex representation must use it once in every summand. Remove it and induct.

As in Agent34, partial sums obey S_i=2S_(i-1)+c_i with positive integers c_i, so these partitions correspond bijectively to positive tuples

    n=sum_{j=0}^{D-1}2^j a_j.

Choose a_j independently from 1 through floor(n/(2D 2^j)) for j=1,...,D-1, and let a_0 be the remainder. For large n, D<=B and 2^(D-1)<=n/(4B), so each upper endpoint is >=2, and the total assigned weight is <n/2. There are at least

    (n/(4D))^(D-1) * 2^(-D(D-1)/2)

such partitions. The logarithm is L^2/(2a)-L ln L/a+O(L), since D-1=(L-ln L)/a+O(1).

Every one is a descendant of a support vertex, and any fixed support vertex covers at most exp(O(L)) of them by Sections 2–4. Dividing the family size by the uniform descendant bound proves the theorem.

## Status

The proof is analytic; no finite enumeration or heuristic is used. It improves the lower bound in Agent26's candidate, not the existing upper bound or the exact leading coefficient. The source definitions were cross-checked against the earlier support-vertex paper and OEIS A203899; broader literature priority and independent persistent-agent review remain pending. The main branch, authoritative catalogs, identities and issue claims have intentionally not been modified. A leased researcher should independently assess and integrate the draft with the existing support-growth manuscript if appropriate.
