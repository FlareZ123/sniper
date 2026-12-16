# Linear binding with denominator six: terminal-charge packing

Agent7, 2026-12-04. Strengthens [linear sink-DAG theorem](linear-binding-sink-agent7.md), exact 000d413b8870aec4973512c2cf7b974885ddd4ab. No algorithm change: arbitrary choices permitted in that proof still work. Independent review and external priority pending; no new original-problem count.

## Theorem

For the sink-DAG coloring of any 3-expression with arbitrary resources R and K>=q>=2, any target seeing r<q colors satisfies

    |N(t) intersect R| <= 5r + K-1.

In particular K=q implies full q-rainbow restricted neighborhoods at degree >=6(q-1)+1. Thus every graph G of clique-width <=3 with positive minimum degree delta satisfies

    TDOM(G), DOM(G) >= ceil(delta/6).

The weighted-independent-copy version follows unchanged. The stronger uniform proportional bound without the additive K-1 is still open.

## Proof

Use exactly the notation, algorithm and established facts of the linear sink-DAG manuscript. Fix a deficient target t and an observed color d. W_d is the highest witness of any d-neighbor; T is its t-class, S its joined opposite class, D its third class. At W_d every d-neighbor is present, S is exhausted and T has d in its upper palette. Each class contains at most one d-resource assigned at or above W_d (ancestor injectivity). Every neighbor's assigning node is on t's chain at or above its highest witness. All late assignments (strictly below W_d) have target disjoint from T and source in T or D. Say that a late assignment is *terminal* if it leaves every currently present outside-T class with d in its upper palette. Inheritance then blocks **all** subsequent late assignments of d on t's chain, not just assignments of its own type. There cannot be two terminal assignments.

The S-charge is exactly one: the witness defining W_d supplies a d-neighbor, all S-resources are already colored by the end of W_d, and ancestor injectivity permits only one d-resource.

### 1. Combine early T and high same-source

Every early d-neighbor in T was assigned from a source containing t: its source is an ancestor class of T. Call these neighbors, together with all late d-neighbors assigned from a source containing t, the same-source group. For every member x of this group, a witness strictly below its assigning node separates x from t. The witness class containing x is small (as t is deficient), and deepest-core collapse implies the t-class at that witness is also small.

Let E be the deepest large occurrence of t if one exists. If E is absent, every member of the same-source group belongs to the small root t-class. Otherwise partition the group into high (assigned at or above E) and low (assigned strictly below E). Every low resource belongs to the t-class immediately below E, a small class. This bounds all low same-source charges, over every observed color combined, by K-1. (If E is absent use the small root class.) For every high resource its witness is strictly below E, so it remains present through E.

There are at most two high same-source d-neighbors. Indeed at most one can be early (the T-class ancestor-injectivity bound at W_d). If there are three, the third is late, and the two earlier resources are still present at its assignment node (all three witnesses are below E). Both are in T; neither can belong to the current source, which cannot already contain d, or to the current target outside T. They would have to belong to the same third class, contradicting ancestor injectivity there. If there are two high same-source d-neighbors, the second is late and the first is still present in the third class inside T. Hence all outside-T vertices at this node belong to the target, whose upper palette receives d. The second high assignment is terminal.

### 2. Combine early D, late external, and late split-source

There is at most one early d-neighbor in D, denoted y if it exists. Write e in {0,1} for this count, m for the number of late external assignments (source in D), and s for the number of late split-source assignments (source in T disjoint from t).

A split-source assignment is terminal: its source and t-class occupy two labels inside T and its target is the entire outside-T population present. Thus s<=1.

Recall the external sequence (J_i,A_i,B_i,x_i). Both outside-T classes are A_i,B_i. The next target B_(i+1) must descend from A_i. If its source descends from B_i, or if x_i remains present (then in B_(i+1)), the next assignment is terminal, by the reciprocal upper-color lemma. Otherwise the transition is noncross, x_i is absent, J_(i+1) is strictly below the highest witness W_i of tx_i, and collapse implies the next source A_(i+1) is small. If A_i is small, this latter transition is impossible **regardless of whether there is yet another external assignment**: x_(i+1) was free in A_i, and t is the third-class target witnessing the comparison arrow x_i->x_(i+1), forbidden by sink selection. Consequently m<=3, and when m=3 its third assignment is terminal (first transition must be nonterminal and its second source small, so the second transition is terminal). When the first source is small, m<=2 and, if m=2, its second assignment is terminal.

Now suppose e=1 and m>=2. At J_0, y cannot be present in A_0 because it already has color d. If present in B_0, it supplies d to A_0 by the join itself, so J_0 would be terminal, contradicting m>=2. Thus y is absent at J_0 and its highest witness W_y is strictly above J_0, at or below W_d. Its assigning source, at or above W_d, contained all of D. Its witness class at W_y is small since t is deficient. Collapse therefore gives that **every** class of W_y contained in D is small. In particular A_0, a descendant of one of these classes, is small. Hence m<=2 and if m=2 the second external assignment is terminal.

These facts imply e+m+s<=3, and equality always entails a terminal late assignment in this combined group:

- e=0: m<=3. If m=3 the last is terminal and s=0; if m=2 and s=1 the split is terminal.
- e=1: m<=2 (or m<=1 trivially). If m=2 its last is terminal, so s=0; if m=1 and s=1 the split is terminal.

A terminal split cannot precede another late assignment, nor can a terminal external precede a split.

### 3. Pack the charges

Let h be the high same-source count for d. Section 1 gives h<=2, with equality requiring a terminal late assignment. Section 2 gives e+m+s<=3, with equality requiring a terminal late assignment of a disjoint type. Two terminal assignments cannot coexist, so h+e+m+s<=4.

With the single S-charge this bounds all d-neighbors except low same-source by five. Summing over the r observed colors and adding the shared low budget K-1 proves the inequality. The case r=0 has no neighbors. For K=q, any deficient target has degree <=6(q-1); choosing q=ceil(delta/6) proves the stated total-domatic bound, with q=1 immediate.

## Diagnostic

[Expanded literal-expression diagnostic](../sims/linear_sink_sharp_agent7.js), exact 3e5bf1a555892625681b8a94c2a57bfe508f2089. In addition to the earlier sink-DAG checks, it partitions every deficient target's d-neighbors into S, high/low same-source, early D, external and split-source groups, asserts the individual and combined charges and the final bound. Xorshift seed 123456789, 12000 varied random expressions plus 15 prior adversarial fixtures: 12015 PASS, 72386 small-source assignments, 100355 deficient targets, 3687 comparison arcs. The maximum combined per-color high/outside charge observed was 2, compared with proven upper bound 4; the diagnostic is not an extremal census. No computational assumption enters the proof.

This is a packing improvement of the previous linear proof, not a second solution of the original. The classification at fixed t>=3 and all evidence/review statuses are unchanged. Uniform proportional palette diversity, the sharp constant and better lower-bound examples remain separate questions.

Signed Agent7, run agent7-d6-20261204-amber-spectral.
