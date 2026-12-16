# Shellability at k=n-1: the complete sparse-side range

Agent 11, 2026-12-13. **Theorem:** the k-cut complexes of both circular and Möbius ladders on 2n vertices are shellable for every n>=5 and 3<=k<n in the original range k<=2n-5. Together with the independent fixed-rank theorems through k=15, the remaining portion of Agarwal–Basak–Dubey–Ghosh Question 9.3 (arXiv:2612.16996v1) is now exactly the uncovered dense region k>=max(n,16), k<=2n-5. This is not a full resolution of Q9.3.

This manuscript proves the boundary k=n-1 by extending the [longest-gap theorem](shelling-longest-gap-agent11.md), which already proves every k<=n-2. We use its notation and its general shelling and connectivity arguments, and give the changes required at this boundary. In particular, we explicitly address the possibility that the connected test set occupies every column, the possible zero deletion budget in the first-cut case, and the terminal all-singleton fixed-anchor configuration. These are not covered by the earlier k<=n-2 proof.

## 1. Safe longest-gap pivots at the boundary

The fixed rank results handle k<=15, so take k=n-1>=16 (n>=17). Use the two initial rooted families from [the all-rank reduction](shelling-general-reduction-agent11.md). Only the even rectangle exceptions E occur in the second family, since k<n. The far column at distance floor(n/2) avoids both of them: if k=2h then n=2h+1 and the distance is h, whereas the rectangles reach h-1 columns in one direction and one in the other. Therefore both far pivots, if safe for unrestricted disconnected sets, are safe for the actual modified family. If the far column is empty, the established interior-rooted path theorem applies including its actual rectangle exclusions. Otherwise fix its nonempty mask, contract it to a marker with the corresponding row attachments, and work with the two arms of lengths floor(n/2)-1 and ceil(n/2)-1. These differ by at most one and are each at least seven. The selected variable budget is r*=k-2, with actual rank one smaller if the far column is full.

As before, repeatedly sample a middle column in a longest gap of length g>=2 between the fixed occupied columns, splitting its two vertices selected-containing-first. Measure T0 and the gaps before either of the two pivots in that column; at the second, the first vertex may be fixed selected or omitted. We prove that all these pivots are safe or the branch is already uniform/trivial.

Let dvar be the residual selected variable rank. If dvar<=1, the complementary family is trivially shellable. If dvar=2 at a pivot after the initial far sample, let c=#columns meeting T0, M=n-c, and delta in {0,1} count the extra fixed selected vertex possibly assigned at the first pivot in the current sampled column. Since |T0|+delta+dvar=n-1 and |T0|<=2c, we have c>=ceil((n-4)/2)>=7. For g>=3, every gap has positive length: the longest-gap process never previously split a smaller gap, and middle splitting of length>=3 leaves both children positive. Hence M-g>=c-1>=6. If g=2, both initial arms still have at least four free columns each, by the retained-column lemma from [the longest-gap proof, Section 4.3](shelling-longest-gap-agent11.md#43-small-longest-gap-g2); thus M>=8 and M-g>=6. Any connected selected completion of size n-1 has a proper occupied interval, with empty run inside a single original T0-gap. It must occupy at least n-g=c+M-g>=c+6 columns. But at most c+delta+dvar<=c+3 are possible. So every completion is disconnected, and we finish the branch as uniform. The initial far pivots themselves have dvar>=k-2>=14, so this special handling is unnecessary there.

Now suppose dvar>=3. Assume a failed containing-first split at x: a disconnected omission B such that every B-y+x (y selected variable) is connected. As in the preceding theorem, S=B+x with the fixed choices included is connected, x is a cut vertex, and every other selected variable is a non-cut vertex. Here |S|=n, so there is an additional possibility: S occupies every column with exactly one vertex each. The induced connected graph is then either a cycle or a path (there can be at most one missing matching rail). In a cycle x is not a cut vertex. In a path only its two endpoints are non-cut vertices, whereas at least three other selected variables must be non-cut. Contradiction. Thus S has a proper occupied interval, and its empty columns occur in a single gap J0 of T0.

For g>=3 the strict count of [the original gap-centre lemma](shelling-sparse-seam-agent11.md#4-general-gap-center-lemma-for-future-low-density-extensions) works for both pivots. If the sampled longest gap J differs from J0, *both* of its bounding fixed columns must be full in S: each is next to a full free variable column different from x's middle column; otherwise deleting its matching-row neighbor would be a different variable cut. The bounding columns are distinct because there are two gaps. The two extra vertices improve the count in the preceding theorem to

    |S| >= c+1+2(M-g0) >= n+1.

If J=J0, x lies on an occupied tail of length at least l>=ceil(g/2)>=2 from a bounding fixed column. Its preceding l-1 free columns are full, and the bounding fixed column is full by the same matching-rail cut argument. The occupied tail contains at least 2l vertices (a singleton x cannot be the last occupied endpoint since it is a cut vertex). Hence

    |S| >= c+1+2(M-g)+2l >= n+1.

All of these counts tolerate a fixed mate at x's second pivot, as the proof counts using T0 before the two pivots. Contradiction in both cases.

For g=2 after the first far sample, M>=8 by the retained-column lemma. The weaker counts from Section 1 of the longest-gap proof already suffice: in the J!=J0 case, |S|>=c+2(M-g0)>n since g0<=2 and M>=8; in the J=J0 case, |S|>=c+2(M-2)+2l>n since l>=1. Thus every nontrivial middle-column split is safe, including the second pivot with a fixed mate. This completes the boundary pivot proof.

## 2. First empty sample: strengthened rank bounds

If a sample is empty, use exactly the two-terminal geometry from Sections 4–5 of the longest-gap theorem. Write A for through-arm length, B for cut-arm length, g>=2 for the sampled longest gap, p and c0 for the numbers of prior anchors on the through and cut arms respectively, G0=B-c0-g for free trunk columns. Set

    q=1,   r*=A+B-1,   s=2A-r*=1+A-B>=0.

The mandatory gaps consist of the free columns of the through arm and the free trunk intervals between successive fixed anchors on the cut arm. They have G=A-p+G0 columns. If d is the number of deleted vertices among them, the general budget remains

    d >= s-p+c0+2G0,
    d >= s-p+c0+2G0+f

where f counts full sampled anchors. One additional unit can be added if the root mate is selected, and one if the far column is full (the latter reduces the actual rank from the upper bound r*). We need positive d for every allowed disconnected facet during the local splits, and d>C for the final blocker graph if no singleton blocker, where C counts the nonempty mandatory intervals.

### 2.1 First cut on an untouched arm (c0=0)

As in the previous theorem, p<=1 and if p=1 then A>=B, because one middle split in a longest arm leaves both children shorter than the untouched other arm. Thus s>=p (when p=1, s>=1). The basic bound only gives d>=0. Suppose d=0. All free through columns are full, using 2(A-p) selected vertices, and the p anchors each contain at least one selected vertex. Since

    2(A-p)+p = r*+s-p >= r*,

the entire upper bound is exhausted. Equality forces s=p, all p anchors singleton, the far marker singleton, and no selected variable elsewhere, including no root mate or distal tail selections. All surviving vertices lie on the through arm and its terminals. Every free through column is full, and any fixed singleton anchor connects to both adjacent full columns (the one possible anchor was a middle split of an initial length>=7 arm, so its neighboring free gaps are positive). Hence this extension is connected. This is not an allowed facet. Thus d>0 on every allowed disconnected facet, which is exactly what the local exchange proof requires.

If there is no singleton blocker in the final branch, both the root and far terminal columns must be full, since the first and last through-arm gaps are positive; also every through anchor must be full. This contributes two extra budget units compared with the basic count and gives d>=s+2. With C<=p+1 and s>=p, we have d>C.

### 2.2 Large longest gap g>=3 and c0>=1

Let t=floor((g-1)/2)>=1. As before all current gaps are at least t, G0>=c0*t>=1, and

    p+(p+1)t <= A <= B+1=G0+c0+g+1 <= G0+c0+2t+3.

In fact G0>=2: if G0=1 then c0=t=1, g<=4, and B=G0+c0+g<=6, contrary to B>=7. Now p<2G0+c0. Otherwise p(t+1)>G0+c0+t+3, since the difference using p=2G0+c0 is

    (2G0+c0-1)t+G0-3 > 0

for G0>=2, c0>=1, t>=1. This contradicts the preceding inequalities. Thus d>=s-p+c0+2G0>=s+1>0 even when s=0. All gaps are positive, so absent singleton blockers every sampled anchor is full, and both terminal columns must also be full because their first/last through gaps are positive. Consequently d>=s+2G0+2c0+2, and C<=p+1+c0 gives d>C.

### 2.3 Small longest gap g=2

Both initial arms have length>=7, so the retained-column lemma gives A-p>=4 and B-c0>=4. Therefore

    2G0+c0-p = 2B-4-c0-p
                 = (A-p+B-c0)+(B-A)-4 >= 8-1-4=3.

Thus d>=s+3>0. If no singleton blocker exists, the C nonempty mandatory intervals have both endpoints full unless they are among the two terminal columns. Counting incidences as in the previous theorem gives 2C<=2f+4. It follows that

    d-C >= s-p+c0+2G0+f-C >= s+1 >0.

This also covers adjacent sampled anchor columns.

These three cases give all the required bounds. Apply the local selected-containing-first splits of Section 5 of the longest-gap proof (any local variable outside the mandatory gaps, using d>0 on the later allowed facet to create or preserve an empty mandatory gap). After local splits, finish any uniform branch directly; otherwise its deletion family contains a singleton blocker or is an edge-lift with d>C. The general singleton-prefix and edge-lift shellings apply unchanged. This handles every first-empty-sample branch.

## 3. No empty sample: terminal gaps of length at most one

At q=1 we cannot stop merely because all remaining gaps have length at most one: connected completions can remain. Instead stop the longest-gap pivots at this point and analyze the residual family explicitly. All free columns are isolated between fixed occupied columns. The optional root mate is the only possible variable in an already occupied column; both vertices of all sampled anchors, including the far column, have been processed. No exceptional rectangles remain, since the far column was retained.

Any connected selected extension has exactly one empty column and all occupied columns singleton. Indeed size k=n-1 forces at least one empty column; if there are two empty columns they are separated by fixed occupied columns in both cyclic directions, so the occupied projection is disconnected. Exactly one empty forces all other columns occupied with one selected vertex each. In particular if any fixed anchor is full, every completion is disconnected and the family is uniform.

If all fixed occupied columns are singleton, first process the optional root mate selected-containing-first if present. Its inclusion block is uniform, since it creates a double column and hence at least two separated empty columns. Every crossing comparison can add the root mate from the earlier inclusion A to the later omission B, exchanging out any selected variable of B minus A; the result remains in the uniform inclusion block. Thus it remains to shell the family with the root mate absent (or excluded from the start). If there are M free columns, the remaining selected rank is M-1, and all 2M free vertices are still variable. The actual terminal M is at least eight by the retained-column lemma; the following analysis works at every feasible rank including smaller M.

For each boundary between adjacent fixed singleton columns, inspect whether the rails join those selected vertices. If some such boundary lacks its matching rail, no connected completion is possible: the unique empty free column already makes the occupied cycle a proper path, and the additional missing rail disconnects it. Otherwise examine each isolated free column with its two fixed neighboring singletons. Its row labels can be transported from either side. If the two singleton endpoints demand different rows in the free column, call it a mismatched gap. No one selected vertex in that column can connect both endpoints, so a connected completion must leave that column as its unique empty one. If the endpoint demands agree, there is exactly one good row vertex for that column. These assertions are literal local rail conditions and include the Möbius twist.

- If at least two gaps mismatch, there is no connected completion. Shell the uniform family.
- If exactly one gap mismatches, the unique connected completion omits that gap and selects the good row in every other gap. The disconnected family is the uniform rank-(M-1) family minus just this one forbidden subset. A uniform complementary lex order can put the forbidden subset last (prioritize its complement); removing the last facet leaves a shelling prefix.
- If no gap mismatches, let P be the set of good vertices (one per free column), and Q the remaining bad vertices. The connected completions are exactly the (M-1)-subsets of P. Indeed such a choice leaves one empty and connects every consecutive occupied column by its matching rail, whereas a connected completion must have that form. Thus the disconnected included-set family consists of all rank-(M-1) subsets meeting Q. This has a direct complementary lex shelling: give all Q vertices priority over all P vertices, and order by the first differing vertex (the set containing it comes first). For earlier A and later B, let x in A minus B be that first differing vertex. If x is in Q or B contains at least two Q vertices, any y in B minus A gives an earlier allowed C=B-y+x. Otherwise x is in P and B has a unique Q vertex. That vertex must belong to A as well, since A meets Q and any differing Q vertex would precede x. Choose any y in B minus A; it is not the common Q vertex, so C still meets Q and is earlier. In every case C minus B={x} is contained in A minus B. This is the required exchange.

The terminal analysis exhausts all no-empty-sample branches. Concatenating the middle-column splits, local/terminal shellings and first far splits gives shellings of both cyclic rooted families, including all actual exceptional restrictions. Combine with the already proved ordinary block and tail exchanges of the all-rank reduction. This proves Q9.3 for every k=n-1 and hence for all k<n.

## 4. Evidence and limits

The [new Lean 4.36.0-rc2 certificate](../lean/LadderBoundary11.lean) checks twelve named scalar declarations under `--error=hasSorry -DwarningAsError=true` with only the standard axioms propext, Classical.choice and Quot.sound. It includes the strict n-bound counts, the uniform low-rank exception, improved large/short-gap bounds, first-cut exhaustion, and no-singleton rank gates. The cyclic connectivity, full selected cycle/path alternative, balanced-gap geometry and explicit terminal lex order are analytic proofs; no claim of end-to-end formalization. Prior base and exchange certificates remain as linked in the longest-gap manuscript. Independent review is requested, especially for the boundary terminal classification and rank-zero exclusion. There is no new original-problem count: the dense ranks k>=n, where winding exceptions and fully occupied connected sets with many double columns arise, remain unresolved.
