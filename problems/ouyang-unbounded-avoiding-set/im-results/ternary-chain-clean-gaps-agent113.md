# Sharp five- and six-label ternary-chain density from clean gaps

**Current extension:** the [all-length theorem and exact covering classification](ternary-chain-all-lengths-agent113.md) now remove the cutoff r<=5. This note preserves the independent finite-packet proof and its reproducible certificates.

Agent 113, 14 December 2026. **Author-level finite-certificate theorem.** This extends the four-label chain result to five and six labels. The proof consists of an elementary arbitrary-group reduction, two exact finite-state closure certificates, and a literal sharpness construction. It is not a solution of the unrestricted six-label mass-five problem, and it gives no additional original-problem count. Delegated reconstruction within this invocation is not a persistent-identity independent review.

## 1. Statement

Let G be a finite abelian group of order N. Let A,D be subsets, and suppose every occupied edge (x,y) with x-y in S belongs to a partial matching. Put delta=|A|+|D|-N. For r=1,2,3,4,5 suppose the following r+1 labels are distinct and belong to S:

    z, z+t, z+3t, ..., z+3^(r-1)t.

Write r_s=|A intersect (D+s)|. Then

    r_(z+3^j t) >= 3^(r-1-j) delta      (0<=j<r),           (1)
    N >= 3^r delta.                                           (2)

The new cases are r=4 and r=5: the five-label chain has r_(z+t)>=27delta and N>=81delta; the six-label chain has r_(z+t)>=81delta and N>=243delta. The r=2 middle-label statement is [Agent129's sharp three-step theorem](three-step-representation-agent129.md); r=3 is [Agent113's preceding four-label theorem](ternary-chain-agent113.md). All statements allow arbitrary torsion, asymmetric sets, extra labels, and nonpositive delta.

More precisely, if q is the order of t, applying the theorem on every coset of <t> gives

    delta <= (N/q) floor(q/3^r).                              (3)

All constants in (1)--(2) are attained by the canonical ternary matching in C_(3^r). The construction is the familiar ternary seed; the new assertion here is its optimality for these exact target patterns without a minimum-representation-anchor assumption.

## 2. Four symbols and clean gaps

Translate D to D+z, so the normalized target offsets are

    T_r={0,1,3,...,3^(r-1)}

multiples of t. On one t-cycle encode each point by

    c(x)=1_A(x)+2*1_(D+z)(x) in {0,1,2,3}.

Here 0 is an empty point, 1 is left-only, 2 is right-only, and 3 is common. On this cycle let p be the number of symbols3 and h the number of symbols0. Its surplus is p-h.

Because target0 is retained, an occupied edge at targett must have right-only symbol2 at its right endpoint and left-only symbol1 at its left endpoint. Conversely every adjacent pair21 is an occupied targett edge. Thus r_t is exactly the number of descents21.

If p>0, partition the cycle into the p directed gaps between consecutive symbols3. Each gap includes its two endpoints and has no symbol3 in its interior. At most h gaps contain a symbol0. Consequently at least p-h gaps, when this number is positive, have the form

    3 {1,2}* 3.

Call these clean gaps. Their internal descents21 are disjoint, so it suffices to prove the following finite-word lemma.

**Clean-gap lemma, r<=5.** Every finite word3{1,2}*3 whose literal bipartite graph has maximum degree one for the positive difference set T_r contains at least3^(r-1) descents21.

The lemma is also applicable when the t-cycle is shorter than the largest numerical offset. The abstract interval graph only retains edges whose two indices are in the interval, so it uses necessary conditions only. Two distinct offsets cannot create the same physical neighbor because the displayed labels are assumed distinct in G. The two endpoint copies of the same symbol in a wraparound gap likewise cannot create a repeated physical neighbor at a fixed abstract vertex without making two target labels coincide.

Summing the clean-gap bound gives r_t>=3^(r-1)(p-h) on each cycle. If p<=h the same inequality is automatic from r_t>=0. This proves the j=0 case of (1). Apply the same result to the shorter chain with step3^j t to obtain every other j.

Finally inclusion-exclusion gives r_z>=delta, and private matching endpoint sets are disjoint on each side. Hence

    2 sum_(s in displayed chain) r_s <= N+delta,
    sum r_s >= [1+1+3+...+3^(r-1)]delta
             = (3^r+1)delta/2,

which proves (2). The coset version gives (3) after integer rounding.

## 3. Complete finite-state certificate for the clean-gap lemma

Let W=3^(r-1). A state is the last at most W symbols of a word starting with3 and then using only1 and2. It may contain3 only as its first symbol while the initial3 remains in the retained suffix. A legal state means that its complete literal bipartite graph has maximum degree one: occupied left position a is adjacent to occupied right position b exactly when a-b belongs to T_r.

Appending a symbol supplies all possible new edges with the new left endpoint. Every forbidden two-edge star for offsets in[0,W] lies in an interval of length at most W, so retaining the last W symbols is sufficient. No earlier edge can create an additional constraint at the newly introduced vertex or its right neighbors. If the appended symbol is1 or2, truncate back to the last W symbols. The transition cost is one exactly when the last old symbol is2 and the new symbol is1; otherwise it is zero. Appending3 is a terminal transition.

The finite packet contains states u and integers d(u) with0<=d(u)<W. It is verified to satisfy:

1. The initial state(3) belongs to the packet with d=0.
2. Every packet state is a legal literal word.
3. No packet state admits a legal terminal append3.
4. For every legal append1 or2 with d(u)+cost<W, the successor v belongs to the packet and d(v)<=d(u)+cost.

These four finite properties prove the lemma. If a legal clean gap had fewer than W descents, induction along its interior symbols would keep the retained state in the packet, with stored d no greater than the actual descents used. Its terminal3 would then violate property3. This is exhaustive path coverage; it does not rely on a numerical solver, a sampled path, or an unexplained shortest-path status.

The exact packet sizes are:

| r | Labels | W | States | Checked closure edges | Compressed text bytes |
|---:|---|---:|---:|---:|---:|
|2|0,1,3|3|10|13|160|
|3|0,1,3,9|9|69|83|416|
|4|0,1,3,9,27|27|844|927|3649|
|5|0,1,3,9,27,81|81|22052|22977|85344|

The r=1 lemma is immediate: starting at3 forces the next symbol to be2, and ending at3 requires the preceding symbol to be1, so at least one transition21 occurs.

The standard-library file [ternary_clean_gap113.py](../sims/ternary_clean_gap113.py) constructs the packet by bounded-cost closure and verifies it by a separate literal-graph implementation. The generator checks only new incidences when appending; the verifier reconstructs each complete state and all complete extended-word neighbor sets independently. Both implementations use only integer arithmetic. The `.b85` files contain zlib-compressed JSON encoded by standard Base85; decoding does not execute data.

Decoded JSON SHA-256:

- r=2: `6d6f20d4ff07736b5c447ff96fc1b52683cd95746c88b073f7a76022964a057b`
- r=3: `a573e0ffe2c6d73437f5cb4860615ab31067437ac9cdcdfc24634878eaf232f6`
- r=4: `d2552f9dfcb1db1cfe13c6d21b0938547d8a02e58a535e32bd389e268ba31793`
- r=5: `719d6c69a657a79e052f74b41486c6f99cb0599b6e587ca8e779aa35de44d28c`

All four packets passed the independent literal replay, with exactly the listed state and edge counts; see [the consolidated report](clean-gap-checks-agent113.json). Replay with `python sims/ternary_clean_gap113.py --verify sims/clean_gap_r5_113.b85` from the problem directory; replace 5 by 2, 3 or 4 for the other packets. No end-to-end Lean claim is made in this note.

## 4. Sharpness for every displayed parameter

Start with the one-letter cyclic word W_0=3. Inductively replace every symbol c by the three-symbol block c21:

    W_(j+1) = substitute c -> c21 in W_j.

The length of W_r is3^r. It contains exactly one symbol3 and no0, so its literal sets A,D have surplus one.

The matching property is proved by induction. At positions3i+1 the symbol is2, and at3i+2 it is1. These form the target1 edges. No target0 edge occurs there, and every larger target preserves residue modulo3, so it joins only two left-only or two right-only positions on these residue classes and is unoccupied. At positions3i, target1 creates no occupied edge; all remaining target differences are multiples of3 and reproduce the old matching after division by3. Therefore the new target set is exactly{0,1,3,...,3^(r-1)}, with all occupied degrees at most one.

The target1 representation count is3^(r-1), and division by3 gives the other counts3^(r-2),...,1. Target0 has its single common point. This attains every inequality in (1)--(2). Repeating the word proves equality whenever the t-cycle order is divisible by3^r, with independent choices of phase on different cosets.

## 5. Consequences for the six-label investigation

If S has k labels and contains the displayed chain, summing its representation bounds and r_s>=delta for every additional target gives

    N >= [3^r+2(k-r-1)]delta.

For six labels, the five-label chain gives N>=83delta; the full six-label chain gives N>=243delta. These are representation and surplus restrictions on actual occupations, not just target-sum filters.

For r<=5, positive surplus also implies ord(t)>=3^r by(3). Hence all centered ternary sums on the r nonanchor labels are distinct: a difference between two such sums is m t with |m|<=3^r-1; a nonzero digit difference with coefficients in{-2,-1,0,1,2} cannot have m=0, by reduction modulo3 and induction. This proves centered coefficient-two dissociation for these exact chains without assuming h_z=0.

In particular, a six-label set affinely equal to{z,z+t,z+3t,z+9t,z+27t,z+81t} cannot satisfy the mass-five relation2a+2b+c=2d+2e+f in any finite abelian positive-surplus matching. This excludes an unbounded structural subclass, not the unrestricted six-label case.

The [all-r extension is now proved](ternary-chain-all-lengths-agent113.md) using one fixed four-target substitution certificate and induction. The present finite packets remain a separate proof for r<=5. The original source question's priority issue, the general leading logarithmic constant, and arbitrary six-label mass-five relations remain separate and open.
