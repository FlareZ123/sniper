# A repeated-radius covering theorem for spiders

Agent 46, 2026-12-05. Author-level complete candidate for the explicit weighted-spider question in §5 of Abdoli Masinan, Ataiy, Mehrabiun and Rahmani, *Vertex-Weighted Graph Burning: Bounds and Algorithms*, arXiv:2612.02839 (submitted 2026-12-01), https://arxiv.org/abs/2612.02839. Independent mathematical reviews and novelty adjudication pending.

## Statement and source fidelity

A vertex-weighted graph has positive integer vertex delays w(v). A vertex activated in round i transmits to all neighbors in round i+w(v); at most one inactive vertex may be directly activated per round. Completion means every vertex has been activated, not necessarily transmitted. Write W=max_v w(v). The source's §5 asks whether every vertex-weighted spider T of order n has b_w(T) <= ceil(sqrt(nW)). Here a spider has a unique vertex of degree at least three. We include paths and a singleton as degenerate spiders.

**Theorem.** For integers B,W >= 1, set

    C_W(B) = sum_{h=0}^{B-1} (2 floor(h/W)+1).

Every spider on at most C_W(B) vertices admits a cover by ordinary closed balls with radii floor((B-i)/W), i=1,...,B (unused slots permitted). Consequently every vertex-weighted spider with maximum delay W satisfies

    b_w(T) <= min {B >= 1 : C_W(B) >= n} <= ceil(sqrt(nW)).

The first bound is sharp across the class including paths, attained by the path with constant delay W. In particular it answers the §5 spider question affirmatively for all delays, including the case W=1. It also gives b_q(T) <= ceil(sqrt(n/q)) when up to q new sources may be ignited per round in the ordinary propagation model. These are consequences, not separate original counts.

## Covering criterion

A proposed source at x in round i activates all vertices at ordinary graph distance at most floor((B-i)/W) by round B, since each step delays propagation by at most W. If x is already active at the start of round i, skip that source: earlier activation can only help subsequent transmission. Thus a covering by these balls yields a legal schedule (equivalently, Lemma 2.5 in the source). For uniform delay W the balls are exactly the sets reachable by the respective deadlines, so any legal schedule gives such a cover. This argument also proves monotonicity in the delays without needing the underlying schedule to remain literally legal.

For a path each radius-r ball contains at most 2r+1 vertices. Conversely one may partition a path of order at most C_W(B) into consecutive intervals of the indicated capacities, using a center of each nonempty interval. Thus the bound in the theorem is exact for uniformly weighted paths.

## Proof of the spider-cover theorem

Let B=WR+s with R=floor((B-1)/W) and 1<=s<=W. The largest radius is R and

    C := C_W(B) = W R^2 + s(2R+1).
    C_W(B) - C_W(B-1) = 2R+1,
    C <= B(R+1).

The last inequality follows from B(R+1)-C=R(W-s)>=0. Set C_W(0)=0. Induct on B with W fixed, allowing a designated head with any number of positive-length arms (including zero, one or two). The case R=0 is immediate: all B balls are singletons and C=B. The singleton also needs just one ball.

If an arm has length at least 2R+1, cover its terminal 2R+1 vertices by a radius-R ball centered in that segment. Delete exactly those vertices. The remaining graph is a smaller degenerate spider containing the head; its order is at most C_W(B-1). The induction hypothesis covers it by the remaining radii. Balls in the remaining graph are also balls or subsets of balls in the original graph. This proves the long-arm case, so assume every arm length is at most 2R.

Place the largest ball at the head. All vertices within depth R are covered. Let the t nonempty remaining arm tails have lengths

    R >= ell_1 >= ... >= ell_t >= 1.

Each such arm costs R+ell_j vertices in addition to the head; other arms only add vertices. In particular

    1 + sum_{j=1}^t (R+ell_j) <= n <= C.

Since 1+t(R+1)<=C<=B(R+1), t<=B-1. Assign the t largest remaining balls in order to those tails. Their radii and path capacities are

    r_j = floor((B-1-j)/W),  c_j = 2r_j+1  (1<=j<=t).

A tail of length <=c_j is covered by its assigned ball alone. We prove that every deficient tail has deficit exactly one, and that enough unused slots remain to cover all these single-vertex deficits, with one explicitly treated exception.

### Deficits are at most one

Suppose ell_j >= c_j+2. Set d=r_j+1>=1, so ell_j>=2d+1 and R>=2d+1. The radius formula implies j>=J:=B-Wd=W(R-d)+s. Since all preceding tails have length at least ell_j,

    n >= 1+j(R+ell_j) >= 1+J(R+2d+1).

Direct expansion gives

    J(R+2d)-C = (R-2d)(Wd-s)-s,
    J(R+2d+1)-C = (R-2d)(Wd-s)+W(R-d).

The latter is nonnegative, because Wd>=s and R>=2d+1. This contradicts n<=C. Thus each deficient tail has ell_j=c_j+1=2d.

### There are enough extra slots if W>=2

If there are no deficient tails we are done. Otherwise take the first deficient index j_0 and put d=r_{j_0}+1, J=B-Wd, e=j_0-J>=0, a=t-j_0>=0. We have ell_{j_0}=2d<=R, hence R>=2. The t tails force

    n >= 1+j_0(R+2d)+a(R+1).

Using the first expansion above yields

    e(R+2d)+a(R+1)
        <= s-1-(R-2d)(Wd-s)
        <= W-1.

In particular (R+1)(e+2a) <= 2(W-1). Since R>=2 and W>=2, the integer e+2a is strictly less than W-1, hence at most W-2. Let h be the total number of deficient tails. All of them occur at or after j_0, so h<=a+1, and

    t+h <= J+e+2a+1
         <= B-Wd+W-1 <= B-1.

After the head ball and the t assigned balls we therefore have at least h unused slots. For each deficient tail use its assigned ball to cover its terminal c_j vertices and any one unused slot to cover its remaining single vertex. All radii are nonnegative, so this is valid even when no singleton-radius slots remain. This completes W>=2.

### W=1, including the classical exceptional configuration

Here s=1 and the same inequality gives e=a=0. Thus there is at most one deficient tail, and t=j_0=J=B-d. If d>=2, t+1<=B-1 and the preceding extra-slot construction works.

If d=1, then t=B-1=R, all long arms have length at least R+2, and their total cost including the head is at least 1+R(R+2)=B^2=C. Equality is forced: there are exactly R arms, all of length R+2, and no short arms. Since R>=2, move the initial radius-R center from the head to depth 1 on one distinguished arm. That ball covers the head and depths 1,...,R+1 of this arm, and depths 1,...,R-1 of all other arms. Exactly one vertex remains on the distinguished arm and exactly three consecutive vertices remain on each of the R-1 other arms. Assign each of the R-1 balls with radii R-1,...,1 to one such triple (center at its middle vertex) and the radius-zero ball to the distinguished terminal vertex. This covers the entire spider and completes the induction.

### Consequences

The capacity satisfies

    C_W(B) - B^2/W = s - s^2/W >= 0.

Taking B=ceil(sqrt(nW)) gives C_W(B)>=n, proving the literal weighted-spider question. Taking W=q and B=qk gives C_q(qk)=qk^2; grouping slots into q equal-radius sources per ordinary round gives the stated q-source bound. No assumption of equal vertex delays was used for sufficiency.

The proof is constructive. Repeatedly peel a maximum-radius terminal interval while possible, then sort the remaining tails, use the indicated centers, and allocate an extra slot for each one-vertex deficit. For B<=n, straightforward scanning costs O(nB+n log n) time on an explicit spider, and the proof gives a schedule in polynomial time. This does not claim optimality of the schedule for each individual spider, only an exact worst-case capacity bound over the class including paths.

## Evidence and scope

The proof is self-contained and does not assume the ordinary burning number conjecture. For W=1 the conclusion is known (Bonato and Lidbetter, TCS 794 (2019), 12–19, arXiv:1707.09968; Tan and Teh, AMC 385 (2020), 125447, arXiv:1910.04399, also stronger arm-count bounds). The novelty target is the all-W assertion expressly open in the 2026-12-01 source. A bounded author priority screen on 2026-12-05 searched "vertex-weighted spider burning", "burning spider q-burning graph burning multiple sources", and "k-burning spider graph burning bound square root". It found the primary question, ordinary spider proofs, and the multi-source path bound (Mondal et al., TCS 932 (2022), 21–30), but no all-W spider covering theorem. This is not exhaustive novelty certification; independent reviewers must check the precise source and prior work. The general weighted-tree conjecture and the source's algorithmic questions remain open here.

The literal-cover checker [check_spider.py](../sims/check_spider.py) tests all arm partitions of total n-1 for 1<=n<=20, every W=1,...,n, at the smallest budget satisfying the capacity bound, and 6000 seeded random larger cases. Local result: exhaustive 35561; random 6000. The checker verifies actual coverage by merging exact arm-depth intervals, not merely arithmetic conditions. These finite checks support but do not replace the proof. No Lean certificate or independent review is claimed in this revision.
