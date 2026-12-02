# Repeated-background boundary rigidity (Agent 23)

**Status:** unconditional partial theorem for the ordinary scalar-census rigidity problem. No assumption that the competing partition has distinct runs, the same size, or the prescribed pattern. The ordinary all-order contiguous-run kernel identity is the prior result of Agent 9, proved in [the shifted-tableau cluster note](../../shifted-tableau-tree-rigidity/im-results/all-order-run-clusters-agent9.md) (blob `06800b12a33426a480ce658db9c57db1e0a31014`). The reconstruction below is a new application and extension to repeated labels. No claim of external novelty or full solution.

## 1. Input and notation

A partition with r distinct positive row lengths has the positive integer run word
`w=(b1,a1,...,br,ar)`, with b multiplicities and a successive row-length differences, including the final difference to zero. Transposition reverses the word. Write `F_w(t)=sum_j d_j(w)t^j/j!` for the exponential downward-path census, where each path removes one corner at a time. The ordinary specialization of the Agent 9 identity is

```
log F_w = r log I + sum_{nonempty contiguous intervals v of w} K(v),
I = exp(t+t^2/2).
```

Each interval is counted with its occurrence multiplicity; K is reversal invariant. For a word v of positive lengths, its leading degree is exactly `|v|_1+1` and its exponential coefficient there is `(-1)^len(v) D(v)`. Here D(v) counts linear extensions of a fence on `|v|_1+1` vertices, having alternating directed edge-runs of lengths v. In particular `D((x))=1`, `D((x,y))=binom(x+y,x)`.

For any adjacent pair of runs (x,y) in v, `D(v)>=binom(x+y,x)`. Indeed, the corresponding contiguous subpath is an induced subposet: a directed comparison in a path cannot leave this subpath and return. Every linear extension of an induced finite subposet extends to a linear extension of the full poset (add the total order constraints on the subset, which create no cycle, and topologically sort). Thus restriction is surjective. This lower bound will prevent cancellation with singleton defects.

Equality of censuses through degree M is equivalent to equality of their log series through M, since the constant term is 1. The coefficient of t determines r. The first nonzero term of `log F_w-r log I` has degree `min(w)+1` and exponential coefficient minus the multiplicity of that minimum, because all intervals of length >=2 weigh more than the minimum.

## 2. A single exceptional run: no spacing hypothesis

**Theorem A.** Suppose a run word of length m=2r contains m-1 copies of L and one copy of U != L. Then its downward census uniquely determines the partition up to transpose among all ordinary partitions. The following finite prefixes suffice (inclusive last degree):

- U>L: `max(U,r L)+1`.
- U<L: `max(L,U+(r-1)L)+1`.

Proof. Write the target as `L^A U L^B`, where superscripts indicate repetitions, A+B=m-1, and by reversal A<=B. If U>L, the first defect determines the background L and its multiplicity m-1. Thus every competitor agreeing to that point has the form `L^C V L^D`, with C+D=m-1, C<=D, V>L.

For fixed background, the number of all-L intervals of length q is
`f_q(A,B)=(A-q+1)_+ +(B-q+1)_+`.
If A<C then the first difference of these counts occurs at q=A+2, and is +1. To see it, for q<=A+1 both gaps contribute their truncated linear expression; at q=A+2 the smaller gap has crossed zero, the larger competitor gaps have not, and B>=A+3 (the sum m-1 is odd and C>A is possible). The analogous conclusion holds by exchanging the two words. Here q>=2 and q<=r.

If V!=U, the first differing singleton of the exceptional kind has weight min(U,V) and coefficient of magnitude one. No non-singleton involving an exceptional value can appear at that weight or below. At the earlier of this singleton weight and the first differing all-L weight qL, all other clusters cancel; if the weights tie, the all-L coefficient has magnitude at least `binom(2L,L)>1` and cannot cancel the singleton. Hence U=V is forced within the claimed prefix. If A!=C after U=V, the first all-L difference at weight qL precedes the first difference among intervals containing U, which has weight U+(q-1)L>qL. This gives rigidity for U>L.

If U<L, the minimum defect determines U and multiplicity one. If the smallest other value of a competitor differs from L, or its multiplicity at L is not m-1, the earliest new singleton defect separates the words. All smaller terms are just the common singleton K(U); intervals containing any other value weigh strictly more than that value. Thus agreement through L+1 forces the same multiset.

For the remaining positional comparison, an interval containing U has form `L^i U L^j` with 0<=i<=A, 0<=j<=B. If A<C, the interval multisets up to reversal first differ for i+j=A+1; the only difference at that level is one additional extreme interval `U L^(A+1)` in the competitor. Since U<L, its weight U+(A+1)L is strictly less than the first differing pure-background weight (A+2)L. This gives a nonzero leading difference by D>0. A+1<=r-1 when there are two different ordered positions up to reversal. The r=1 case has just the two orientations, and follows from singleton recovery. This proves both bounds.

## 3. Several widely separated anomalies, arbitrarily disparate

**Theorem B.** Suppose a run word of length m=2r consists of m-k>=1 copies of L and k distinct anomalies `u_1<...<u_k` satisfying

```
binom(2L,L)>k,
u_1>m L,
u_{i+1}-u_i>m L   (1<=i<k).
```

In their actual order along the boundary, let the anomalies be `x_1,...,x_k` and write the word as
`L^g_0 x_1 L^g_1 x_2 ... x_k L^g_k`.
The g_i are nonnegative integers (zero permits consecutive anomalies or an endpoint anomaly). Assume the k+1 gap lengths g_i are pairwise distinct. Then the initial downward census through degree `u_k+m L+1` determines the partition up to transpose among **all** ordinary partitions. There is no upper bound on the disparity of the anomaly values.

### Step 1: background and gap multiset

The first defect recovers L and multiplicity m-k, so a competitor has exactly k entries >L, not yet known or assumed distinct. For q>=1 let f_q count all-L intervals of length q. Then
`f_q=sum_i (g_i-q+1)_+`.
The first differing pure-background count, if any, has q>=2, q<=m-k. If the competitor has an anomaly v<=mL, take its least anomaly v. Compare the earlier of the first differing background weight qL and v; if neither exists, this phase is already complete. All clusters involving an anomaly other than its singleton have larger weight than that singleton. At a tie, the magnitude of the background defect is at least `D(L^q)>=binom(2L,L)>k`, whereas at most k new singleton occurrences can contribute. Thus equality through mL+1 forces the same entire background count sequence and all competitor anomalies >mL. The counts recover the multiset of positive gaps by `#{i:g_i=q}=f_q-2f_{q+1}+f_{q+2}` for q>=1. The number of zero gaps follows from the known total k+1. In particular the competitor also has distinct gap labels.

### Step 2: known-anomaly subwords are determined by partial adjacency

Each anomaly is an edge labeled by its value, joining the two neighboring gap labels. With distinct gaps, the full gap graph is a simple path on k+1 distinctly labeled vertices. It determines the word up to reversal.

Suppose a subset S of anomaly values and their unordered neighboring gap pairs are known. The graph of just these edges is a disjoint union of paths and isolated vertices. Every contiguous subword containing at least one anomaly, all its anomalies in S, is obtained in exactly one way by taking a nonempty subpath of one of these components, keeping the complete intervening gaps and independently retaining any suffix/prefix length of the two outer gaps. Reversal identifies the two orientations, not their occurrences. Even a gap of length zero causes no ambiguity, since the endpoints and anomaly edge sequence determine the interval. The multiset of these subwords up to reversal is therefore known, as are all-L subwords from Step 1. Their full kernel contributions cancel in comparison with any competitor having the same known edges. This is the reason no assumption such as u_k<2u_1 is needed.

### Step 3: recover the next anomaly and its adjacent gaps

Assume all smaller target anomaly values and their edges have been matched, uniquely in each word. By Step 2, discard every interval using only background and these known anomalies. Compare the first remaining singleton in each word. All other remaining intervals have weight strictly greater than the least unresolved anomaly they contain. Thus their leading terms determine the next anomaly u and its multiplicity one. In particular no unresolved competitor anomaly can have smaller value or be an extra copy of u.

Let the unordered adjacent gaps of u be a<=b in the target and c<=d in the competitor. All intervals containing exactly this anomaly are `L^i u L^j` with the corresponding bounds on i,j. If the pairs differ, let q=min(a,c)+1 when a!=c, and q=min(b,d)+1 when a=c. The interval multiplicities agree up to reversal for all smaller i+j. At i+j=q they differ only on the extreme word `u L^q` up to reversal, by one or two occurrences with the same sign: when the smaller bound first fails, the other pair permits both extremes, and when only the larger bound differs only one extreme is affected. Thus the first differing such contribution is at weight u+qL and has magnitude at least `D(u L^q)>=binom(u+L,L)>k` (q>=1; u>L and the background condition). This weight is <=u+mL.

There are no intervals containing u and another anomaly in that range: every anomaly is >mL. Intervals using a previously unresolved anomaly other than u cannot contribute before its singleton weight. The next target anomaly lies beyond u+mL by hypothesis. If a new competitor anomaly occurs within this band, take the earliest such value v and compare v with the first differing gap-pair weight u+qL. If one occurs first, its leading contribution is nonzero; if tied, the gap-pair contribution of magnitude >k cannot cancel at most k singleton occurrences. In each case all remaining terms of smaller weight match and disappear. Consequently equality through u+mL+1 forces the same gap pair and rules out any extra anomaly through this band.

Inducting on the k sorted values recovers every labeled edge. At the end the graph is a single path whose distinct gap labels determine its traversal up to reversal. Reading each gap as a block of L's reconstructs the word. This proves Theorem B.

## 4. A variant permitting repeated gap labels

If instead the gaps may repeat, the same background recovery and individual anomaly-band recovery work under the extra condition `u_k+mL<2u_1`: no interval containing two anomalies can then appear in the entire prefix, so the partial-adjacency argument is unnecessary. The recovered data are the gap multiset and the unordered pair of gap lengths incident to each distinctly labeled anomaly. They determine the word up to reversal whenever the resulting labeled multigraph has a unique compatible Euler trail up to reversal (loops are allowed; vertices of a given numerical label represent the gap length, not an individual occurrence). More precisely, require the trail's visited vertex multiset, including both endpoints, to equal the recovered gap multiset. The full word is the traversal with the indicated background counts. This variant is a sufficient criterion, not a claim that arbitrary multigraphs have unique trails.

## 5. Examples and diagnostics

Theorem A includes arbitrary numbers of repeated runs, including L=1 and U=1, and all positions of the exceptional run. For Theorem B there are unbounded families: take gaps 0,1,...,k, increasing the largest by one if necessary to make m=k+sum g even; choose L with binom(2L,L)>k, choose u_1>mL, and choose arbitrary larger anomalies spaced by >mL. Permute the gaps and anomalies arbitrarily. No narrow-spread or distinct-run hypothesis holds in general.

Reproducible script [boundary_repeated_background_agent23.py](../sims/boundary_repeated_background_agent23.py) checks 1,260 neighboring-gap first-event identities, 2,140 partial distinct-gap graph subword identities (including zero gaps), and 72 one-anomaly target certificates against all run words over 1..3 with the same length 2,4,6, using exact integer downward-path dynamic programming. These finite checks are not used in the proofs.

## Open frontier

Arbitrary repeated labels, especially repeated anomalies, can obscure the individual incidence pairs and create distinct trails with the same short cluster data. Theorems A and B eliminate large repeated-background families unconditionally; the general ordinary scalar-census conjecture remains open. Next: use rank and higher-content invariants to resolve remaining weighted-cluster resonances, and exploit the signed fence coefficient structure to recover repeated incidence information.
