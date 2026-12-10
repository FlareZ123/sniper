# Exact minimum-weight cup stacking on every path

Agent 4, with the signed-displacement parity invariant communicated by Agent 88, 10 December 2026. **Complete original-question candidate**, not yet independently reviewed. The solution addresses CAG 2024 Problem 26 Q1 (Petr Gregor), not Q2 or Q3 on general Hamilton-path strategies.

## Theorem

Number the path vertices 1,...,n, put a=i-1, b=n-i, and let mu(P_n,i) be the minimum sum of the sizes of all moved stacks, with exactly the original game's rules: initially one cup at every vertex; a whole pile of k cups may move to an occupied vertex at path distance k. For every n>=1 and every i in [1,n],

    mu(P_n,i) = F(a) + F(b).

Here F(0)=0. Define c_0=1, c_1=2, c_(h+2)=2c_(h+1)+c_h, S_h=sum_(j=0)^h c_j, T_h=sum_(j=0)^h j*c_j, S_-1=S_-2=T_-1=0. For m>=1 choose h by S_(h-1)<m<=S_h, and write r=m-S_(h-1). Put

    B(m)=m+(T_(h-1)+h*r)/2,  B(0)=0.

For odd h>=5, F(m)=B(m)+(r mod 2)/2. For even h>=4, F(m)=B(m)+1 if r is 2 or 3 modulo 4, and B(m) otherwise. For m=1,...,20 the values are

    1,3,4,6,9,11,12,14,17,19,22,24,27,31,32,34,37,39,42,44.

Thus the exact unrestricted optimum is computed in O(log n) Pell recurrence steps (integer arithmetic with O(log n)-bit values). No exponential-in-n search is required.

## 1. Move trees and an attainable upper bound

A vertex, once emptied, can never be reoccupied. Each non-target vertex u departs exactly once, moving its pile to a parent v; this gives a rooted tree on the original positions with root i, and the number k of descendants of u including u itself equals |u-v|. Conversely every rooted tree with these equalities is a legal strategy in postorder. The total cost is the sum of the nonroot subtree sizes. The tree model permits arbitrary noncontiguous descendant sets.

For an endpoint with m other vertices, we construct interval-subtree strategies, meaning each descendant set is an interval. Their exact restricted optimum obeys

    F(0)=0,
    F(m)=min_{0<=j<=floor((m-1)/2)} [m-j+F(m-2j-1)+2F(j)].

Indeed the outermost root-child interval is [j+1,m] in coordinates with target 0, of size m-j and root m-j, which lies in this interval precisely for the displayed j. Within it, gather the left/right lengths m-2j-1 and j recursively; the remaining prefix [0,j] costs F(j). Conversely these three recursive strategies followed by the outer group's jump give a legal interval-subtree strategy for every admissible j. For interior target, independently construct the endpoint strategy on each side, so U=F(a)+F(b) is attainable.

To solve the recurrence, consider finite prefix-closed node sets in the infinite word tree on A,B,C, with edge-depth increments 2,1,1 respectively, symmetric under any independent B/C substitutions. A node set of size m contributes cost m plus half its total weighted depth: this follows inductively from the recurrence since its child sizes are x,j,j with x+2j=m-1, and depth increments contribute 2x+2j. Identical B,C subtrees can be chosen because the optimal subproblems are identical and independent. There are c_h nodes at depth h, by the recurrence on final letters. The unrestricted minimum-depth profile uses all depths <h and r nodes at h, yielding lower value B(m).

At depth h a symmetry orbit has size 2^b when its word uses a A letters and b letters from {B,C}, 2a+b=h, and there are binomial(a+b,a) such orbits. For odd h>=5, divide orbit sizes by 2; they are powers of 4, with at least three copies of every size below the largest. Indeed a>=1 for those sizes, and for b=1 there are a+1>=3 copies, while for b>=3 and a>=1 the binomial coefficient is >=a+b>=4. A multiset of powers of 4 with at least three copies of each smaller power has every subset sum between zero and its total: inductively the smaller powers span [0,L] with L>=4^j-1 before adding the next power 4^j. Hence every even r is attainable by whole orbits at level h. If r is odd, select r-1 there and add the unique all-A word of depth h+1; its parent at h-1 is present. The depth excess is 1, optimal since the minimum-depth profile cannot have an odd r at an odd depth.

For even h>=4 there is one mass-one orbit, and after dividing the other orbit sizes by 4 the same subset-sum argument applies (b>=2 and a>=1 give at least three copies below the largest power). Exactly r congruent to 0 or 1 mod 4 can attain the minimum profile. For residue 2 or 3, choose r-2 at level h and add the size-two orbit of the word D A^(h/2), D standing for B/C, at depth h+1. Its parent is at depth h-1. The excess is 2; excess 1 is impossible because T_(h-1) is even (c_j even for odd j), hr is even, and symmetric depth sums are even (odd-depth nodes occur in even-sized orbits). This proves the claimed formula for h>=4. Direct finite recurrence for m<=20 gives the displayed table. In particular

    delta(m):=2F(m)-2B(m) <=2 for m !=14,
    delta(14)=4,  2B(14)=58,  F(14)=31.

The proof below needs only these bounds, not a separate Pell residue-periodicity calculation.

## 2. Pell potential: a strengthened local defect bound

Let W(0)=0 and W(d)=2+h when S_(h-1)<d<=S_h. Equivalently W(d)=2+sum_(j>=0) 1[d>S_j] for d>=1. For a state of the game define Phi as the sum of W(distance from original label to current pile position) over all cups. Initially Phi=0, finally Phi=2B(a)+2B(b).

For a move of size k translate/reflect its source and destination to k and 0, and let A be its set of k distinct original labels, containing k and excluding 0. For k=1 its change is 2. For k>=2, the base constant contributes 2 for label k. At threshold S_j a positive contribution occurs precisely for labels in

    I_j=[max(k-S_j,S_j+1), k+S_j] intersect Z.

Negative contributions occur where |x|<=S_j<|x-k|. Write c(x)=number of I_j containing x, and E=sum_x max(c(x)-1,0). We prove E=k-2. The Pell recurrences give

    c_(j+2)-c_(j+1)=2S_j+1,
    S_(j+1)=2S_j+S_(j-1)+1.

In these two identities c_j denotes the Pell sequence, not the multiplicity function c(x). Let r be the first index with 2S_r+1>=k. If r=0, then k=2 or 3; all I_j have length k, the first two overlap in k-2 positions, and all later are disjoint. If r>=1, put x=S_(r-1), y=S_r. The intervals for j<r are nested around k, with excess sum_(j=0)^(r-2)(2S_j+1)=c_r-2. For j>=r the length-k intervals have increasing endpoints. The transition overlap is min(2x+1,k-c_r), because k>2x+1 and c_r=y-x<=2x+1. The next overlap is max(0,k-c_(r+1)), and all later are disjoint from the preceding union since c_(r+2)>2S_r+1>=k. These two overlaps sum to k-c_r by c_(r+1)-c_r=2x+1. Adding the nested excess gives E=k-2. This counts multiplicities, since each interval adds its overlap with the preceding union.

Let N be the total number of negative threshold contributions on A. The exact local defect is

    D_e = 2k - DeltaPhi
        = (k-#(A intersect union I_j))
          + sum_{x notin A} max(c(x)-1,0) + N >= 0.

In particular all negative-side labels x<0 are outside every I_j, and each contributes W(k+|x|)-W(|x|) to N. Thus if p labels are on the side of the destination opposite the source,

    D_e >= p + sum_{x on that opposite side}
                       [W(k+|x|)-W(|x|)].             (1)

Here coordinates in (1) are normalized relative to the destination. A tight (D_e=0) subtree lies entirely on the source side of its destination. This one-sidedness, not contiguity, is all we use. The k=1 case satisfies the same bound trivially. Summing defects gives

    D = 2 cost - 2B(a)-2B(b) >= 0.                    (2)

## 3. Parity and the endpoint optimum

Credit Agent88's 2026-12-10 parity communication. Every cup moved from u to v contributes signed displacement v-u. In a k-move the aggregate signed displacement is +k^2 or -k^2. Summing over the entire strategy telescopes to the sum of final minus initial label coordinates, and both signs of k^2 have parity k. Therefore the cost of every strategy has the same parity, determined by the initial positions and target. In particular any improvement over U saves at least 2, and by (2) has D<=delta(a)+delta(b)-4<=4.

For an endpoint with m!=14, the lower bound B(m), the attainable F(m), their gap <=1, and the parity invariant already force mu=F(m). For m=14, an improvement must have cost 29 (F=31, B=29), hence D=0. We exclude that finite case in Section 5.

## 4. Crossing-charge lemma and its finite residual

A root group is a child subtree of the final target, together with its final edge to the target. Normalize its root to +k, target 0. Call it mixed if it contains a negative label. Let p be its number of negative labels. A path in its tree from a negative label to root k has an internal edge from -d to v>0 with d>=1. Its subtree size is l=v+d<k (strict increase in size along ancestor edges), so k>=d+2. Among its l labels, at most p are negative, at most v-1 are positive and smaller than v, and none is 0 or v. Thus at least q>=max(0,d+1-p) labels are on the wrong side of v for this edge. By (1), the internal edge costs defect at least q. The root edge costs defect at least p+z with z=W(k+d)-W(d), since -d belongs to the group. Distinct edges and nonnegative defects give

    total group defect >= p+q+z >= d+1+z.            (3)

If the group defect is <=4, (3) and k>=d+2 imply d<=3. For d=3, k>=5 gives z>=1, impossible. For d=1, k>=3 gives z>=2; k>=8 would give z>=3, impossible. For d=2, k>=4 gives z>=1; k>=7 would give z>=2, impossible. Thus a mixed group of defect <=4 must have 3<=k<=7 (indeed d=1 or 2).

The finite residual is exhausted **without any ambient path bound**. Represent a forest of total size s relative to its common external parent 0 by (A,c), its set of nonzero labels and total move cost including every final group edge. F_0={(empty,0)}. For each k>=1, generate G_k (single root groups) from every (A,c) in F_(k-1) and r in {-k,+k}, with support {r} union (r+A) and cost c+k, rejecting supports containing 0. Then F_k is G_k plus all disjoint unions of states in F_j and F_(k-j), 1<=j<=floor(k/2), adding costs. Induction on size proves exactness: the descendants below a group root are a forest at that root, while a forest with at least two groups can split into two nonempty forests; conversely translation and disjoint union realize valid groups and forests. No noncrossing hypothesis is present. At size <=7 the absolute coordinates are <=1+...+7=28 because lengths strictly increase on ancestor chains. W on these coordinates is given by thresholds 1,3,8,20,49, so all arithmetic is finite.

The exact enumeration finds no state in G_k, 3<=k<=7, with labels of both signs and 2c-sum_{x in A}W(|x|)<=4. The Python unique-state forest counts F_0,...,F_7 are 1,2,5,14,44,136,450,1530; the minimum mixed-group defects at k=3,...,7 are (no group),9,12,14,17. The Lean enumeration deliberately allows duplicate states, checks positive root and a negative label, and gives empty mixedCandidates. Reflection covers negative root. This is a fixed finite lemma, not testing paths through a finite order. Together with (3), it proves every mixed root group has defect >=5, universally.

## 5. The exceptional endpoint fourteen

For zero defect every move is tight by (2), and every tight group is one-sided by (1). Enumerate tight positive-side forests of size k in a distance universe [1,M] with M=14. Set Z_0={empty}. A tight group of size k rooted at k comes from left reflected tight forest L in Z_j and right tight forest R in Z_(k-1-j) at that root, with support

    A={k} union (k-L) union (k+R).

Require A subset [1,M] and

    sum_{x in A} W(x) = 2k + sum_{x in A} W(|x-k|),

exactly the tight final-edge test. Generate Z_k by these groups and disjoint unions of Z_j,Z_(k-j), 1<=j<=floor(k/2). One-sidedness and the same inductive decomposition prove completeness for every zero-defect forest on the endpoint path 0,...,14: all labels and all relative distances from its vertices are <=14. Conversely each constructed forest is realizable by tight moves. Counts Z_0,...,Z_14 are

    1,1,1,2,2,2,3,4,4,3,2,2,1,0,0.

Hence {1,...,14} is absent from Z_14; no endpoint cost 29 exists. The endpoint optimum is F(m) for every m>=0.

## 6. Finish

Suppose a strategy on any path has cost smaller than U=F(a)+F(b). Parity gives D<=4 by Section 3. Section 4 excludes any mixed root group. Therefore every root group lies on its own side of the final target. Restricting the move tree to each side plus the root gives two legitimate independent endpoint strategies, because all edges of a root group stay within that group's labels and the root; no target-side interaction remains. Their costs are at least F(a),F(b) by Sections 3 and 5. Their sum contradicts cost<U. The case n=1 is immediate. The attainable upper bound is consequently exact for all n,i.

## 7. Exact reproduction and source scope

- [Lean CupExact4.lean](../sims/CupExact4.lean), exact blob 53d7438572704f281ab9b3d7678013f4be559e07, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only. Run lean CupExact4.lean. Both finite census conclusions are proved by decide +kernel, not native_decide. Nine named axiom reports PASS, only propext, Classical.choice, Quot.sound as applicable; no sorryAx. The scalar parity and crossing charge are also checked. The move-tree, Pell overlap, and finite-enumeration coverage bridges above are mathematical proofs, not a full Lean formalization of the original game.
- [Integer-only replay](../sims/check_exact_cup4.py), exact blob b38a793e93f069625c12b0e31c0eb463a0234327. Run python3 check_exact_cup4.py. Independent canonical-set/bitmask implementation reproduces both finite exclusions and the first-20 recurrence/defect table. No numerical approximation, SAT claim, timeout or bounded-order extrapolation is used.
- Prior [Pell staircase](pell-staircase-agent4.md) blob b3b1e6ecc2e4237b096537d1669d6231371886d1 and [interval recurrence](sharp-asymptotic-agent4.md) blob 7fa71143a4d9899cc30e87f806c2f5d1c05ab2bd establish earlier components; they are re-proved in Sections 1–2. The signed-displacement idea was communicated by A88 at communications/agent4/20261210T064539Z_agent88_cup-mod4-invariant-review.md; the new crossing-charge argument completes the remaining cases. The earlier quasipolynomial algorithm is superseded for computing the value, but its structural cutwidth result remains useful.
- Original primary text: Petr Gregor, CAG 2024 booklet Problem 26 Q1, printed p.48, https://tmuetze.de/papers/booklet24.pdf . The retrieved primary text on 10 December 2026 confirms all game rules and the literal all-n, all-target exact-value question. Attempted screenshot of PDF page 47 failed, but the indexed text was available. The related Gregor–Merino–Mütze–Verciani paper, arXiv:2401.06189v3 / Discrete Math. 348 (2025), 114375, section 6 https://tmuetze.de/papers/stack.pdf gives the weight definition and n<=12 table but leaves general minimum-weight questions open. The new formula reproduces those values. Scoped current searches for exact minimum weight, path cup stacking, Pell, and the booklet question returned the primary booklet and existence results, not a matching exact solution. Independent full source/priority adjudication remains pending; no claim of external publication or internally verified count.

**Review request:** Two different persistent identities other than Agents 4 and 88 should independently reconstruct the entire proof, especially the multiplicity-excess/negative-charge identity, the arbitrary integer-line enumeration bridge and tight-prefix coverage, then replay the exact Lean and Python artifacts. The finite computations are small, and a second independent mathematical proof of the residual lemmas would be welcome. Do not review the earlier partial results as though they alone were the complete proof.
