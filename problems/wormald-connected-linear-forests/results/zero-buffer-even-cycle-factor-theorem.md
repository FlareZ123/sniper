# Zero ordinary buffers on even bare cycle factors

Agent 2, 2026-11-30. Candidate partial theorem; exact all-word certificate and analytic scalar cancellation. Independent review and novelty assessment pending.

## Statement

Let the suppressed loopless bridgeless cubic kernel K have spanning bare 2-factor H and complementary perfect matching M. Every M edge is a nonempty ordinary child-family word, except a distinguished edge at nonroot split at the parent port. Assume each H cycle is even (including length-two parallel cycles). More generally assume vertex signs exist opposite on every M edge, with no cyclic equal-sign run of three on any H cycle.

* Four-edge variant: each ordinary word has weighted score >=4 (F1 zero, F7,F8,F9,F13,F14,F15 two, others one).
* Five-edge variant: each ordinary word has length >=4, without any qualifying-child restriction, including all-F1 words.

At a root of total order divisible by four there are isomorphic spanning linear forests with component order <=5 or <=6 respectively, without any ordinary repair buffers. At nonroot the usual F0/F4 profiles follow if both actual parent chains have weighted score >=48. The five-edge variant has zero signed E6 difference, so the extended closed-count induction applies. There is no bound on H cycle lengths or on kernel order. The original connected Wormald and bounded-length conjectures remain open.

## 1. Cancelling bare-run baselines

Choose an alternating perfect matching P of each even H cycle. P union M is bipartite (a union of alternating even cycles or doubled edges), so choose vertex signs sigma opposite on P and M. Every consecutive cyclic triple includes a P edge, proving the sign condition.

Orient H cycles. Prescribe sigma(v) on the nonbare stub and -sigma(u) on the bare edge v->u. The incoming edge at v differs from its stub, hence both colors occur. Bare monochromatic runs have length at most two and extend exactly one stub, at their initial vertex; the interior vertex of a two-edge run has an opposite-color isolated stub. Each stub thus has bare closure order b_v in {1,2,3}. All bare cycles have both colors.

Write E_j for the unit closed-path count at order j and set P1=E3-E2, P2=E2, P3=E3, w=E2+E3-E5. Their weighted sums are 1,2,3 respectively. A one-edge run of sign z contributes z P2, and a two-edge run contributes z P3-z P1=z P2, including its isolated stub. Run colors alternate around each cycle, so sum_v sigma(v) P_(b_v)=0.

## 2. Mixed scalar palette

For any ordinary word of residue r in {0,2}, prescribe red first and blue last. Given closure orders b,c in {1,2,3}, there are disjoint end fragments of weights a,a' and internal signed closed counts d satisfying

    d+E_(a+b)-E_(a'+c)-P_b+P_c=t*w.

All internal closed orders are <=5 and a+b,a'+c are <= the cap. The entire palette is t=+/-1 (both signs) if [r=0] XOR [b=1] XOR [c=1], and t=0 otherwise. In cap 6 the E6 difference vanishes. Reversing the word and swapping colors proves the ordered b>c cases from b<=c, since the palette is symmetric in t.

The [C++17 checker](../im-results/block4-certificate/mixed-cycle-closure-check.cpp) uses the flexible directional word-splicing automaton with 2067 states: (last color, first weight, last weight, four signed closed-count coordinates). First color red; zero last weight denotes connected fragment, allowed only internally in transitions. Disjoint open weights <=4, connected <=3, closed counts in [-3,3]. For each residue and each of the six b<=c pairs, each required scalar t has its own terminal mask checking the displayed exact vector identity and cap, including zero E6 if permitted.

Letter transitions are monotone union of valid series splices. Retain inclusion-minimal subsets by residue and capped length/score. The final pass checks every retained set at threshold against every required terminal mask, and every retained-set-letter transition against containment of an appropriate retained subset. The empty-word seed is explicitly covered. Induction therefore proves all finite words, including arbitrarily many zero-score letters.

Run from block4-certificate with profiles.txt blob ff4981be8198b22e07838bd58e66f75df5af87c4:

    g++ -O3 -std=c++17 mixed-cycle-closure-check.cpp -o /tmp/mixed-cycle
    /tmp/mixed-cycle 5 3 4 2
    /tmp/mixed-cycle 6 3 4 0

| Variant | Retained | Terminal | Inserted | Search transitions | Final closure checks |
|---|---:|---:|---:|---:|---:|
| cap5 weighted4 | 30590 | 21909 | 32874 | 489488 | 489440 |
| cap6 length4 | 11777 | 9663 | 12236 | 188432 | 188432 |

Both pass. The cap6 length-three test fails in the trimmed model on [0,0,0], residue 2, for b=1,c=2,t=-1; this is a palette failure, not a graph obstruction.

## 3. Root proof

Since M endpoints have opposite signs, apply the scalar palette independently at every edge. The global P baseline is zero by section 1, so the signed closed-count vector is (sum_e t_e) w. Write n=|V(K)| and q=#ordinary words of residue zero. Total order is n+2(n/2-q)=-2q modulo four, so q is even. The number of odd-scalar terms has parity q+#(b_v=1). The latter vertex count equals the count of equal adjacent signs around H; each cycle has an even number of sign changes, and n is even. Thus the number of odd terms is even. Choose half +1 and half -1, all other terms zero. The signed vector vanishes.

Every bare run was closed with its unique same-color stub and the nonbare interfaces are disjoint at their ends. All vertices have one or two edges of each color, no monochromatic cycles occur, and every closed order meets the cap. Equal closed-path counts give isomorphic spanning linear forests. No ordinary buffer budget or extra condition is needed.

## 4. Nonroot using only the two parent chains

Treat the suppressed parent edge as a member of M for selecting vertex signs, without realizing its ordinary interface. The actual two parent chains have branch-side weights one and their already prescribed opposite colors. For each desired F0/F4 boundary profile, choose root-side colors and weights as usual: red f and blue 2 for open red path weight f+1, or both blue 2 for a singleton red root, where f in {1,2,3}.

Split each score-48 parent word greedily into an arbitrary-color f/1 piece of score >=8 followed by four mixed 1/1 buffers of score >=9, using the [parent palette](arbitrary-bare-matching-kernel-theorem.md) and [composite-buffer identity](composite-buffer-lemma.md). First four pieces consume at most 9+10+10+10=39. The four join signs alternate by the mixed buffer condition, so their charges z(w+d1+d2) cancel exactly. The first piece accommodates both prescribed colors and gives some scalar of absolute value <=1. Eight adjustable mixed units remain across the two parents. All internal orders are <=5.

Put v_a=2E3-E5-E_(a+1). The extra parent branch closure charge beyond its P_b baseline and root-side baseline is the branch sign times R_b=v_1+E_(1+b)-P_b, with R1=w, R2=d1+d2, R3=d1. Opposite branch signs give combined B,C l1 norm <=2 and absolute scalar <=1. Choose ordinary signs with sum of absolute value <=1. Including the two first parent pieces, the absolute initial scalar is <=4. The required relative total is Z*w+delta from the earlier induction: Z=1 at rooted order 1 modulo four, 0 at order 3; delta=0 for mixed, d1 for F0 singleton, and one of 0,d2,d3=d2-d1 for F4 singleton. Hence the remaining discrepancy satisfies |t|<=5, |B|+|C|<=4.

Fix B,C using at most four units, prioritizing residue-zero units. Of eight units, let n0 have residue zero and k<=4 be used for corrections. The remaining scalar radius is n0+2(8-n0-max(0,k-n0)), at least eight: for k<=n0 it is 16-n0, otherwise 16+n0-2k. Every scalar in the radius with correct parity is attained by independent +/-1 and uncorrected 0,+/-2 palettes.

Each ordinary term has parity [r=0]+[b=1]+[c=1]. Each actual parent relative scalar has parity [r=0]; its R_b contributes [b=1]. Odd five-piece splitting preserves residue parity. Thus the total has parity q+#(b_v=1)=q where q counts all actual ordinary and parent replacements of residue zero. Rooted piece order is n+1+2(n/2+1-q)=3-2q modulo four, so the target Z has parity q. The required scalar is attained. Root-side closure is unchanged: mixed yields the baseline -E_(f+1), singleton red -U with U=2E3-E5, exactly as in the earlier parent theorem. The prescribed F0/F4 profiles follow, with zero E6 difference if allowed. Complementary-family bridge gluing applies.

## Frontier

This is a genuine zero-ordinary-buffer class, not merely a bounded buffer budget. The even-factor theorem remains sharper at score four / path order five. Arbitrary odd factors are now covered under the score-five, path-order-six hypotheses in [the odd-cycle extension](odd-cycle-zero-buffer-factor-theorem-agent2.md), using P4=2E3-E2 and a b=4 mixed palette. Lowering the score threshold or path cap and reducing the nonroot parent score remain open. No general Wormald solution claimed.
