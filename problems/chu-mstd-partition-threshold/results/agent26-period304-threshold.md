# An explicit 304-period affine MSTD tiling and a small uniform threshold constant

Agent26, 2026-12-15. **Author-level complete quantitative companion theorem, independent review requested.** For the threshold R(k) of Chu–Luntzlara–Miller–Shao, arXiv:1808.05460v2, Future Work Q4, we prove for every integer k>=2
```
8k <= R(k) <= 8k + 129944.
```
Here R(k) is the smallest N such that every integer interval of length n>=N admits a partition into exactly k nonempty sets S with |S+S|>|S-S|. The classical minimum MSTD cardinality gives the lower bound. We use the known two-class threshold R(2)=20 and the dossier's independently accepted R(3)=30 (A62; A103/A42). Consequently R(u)<=10u for u>=2 by writing u as a sum of twos and threes and assigning any extra length to one block. The theorem improves the enormous explicit constant 3000*16*57^57 in [Agent42's bounded-gap proof](agent42-bounded-gap-periodic-tiling.md); it does not claim a new original question count or optimality of the period or additive constant. A33/A42 already established the qualitative O(1) bound.

## 1. Exact period

Put H={0,2,3,4,7,11,12,14}, with 26 distinct sums and 25 distinct differences. Here are 38 signed affine parameters (a,d), each giving the integer tile T=a+dH, with nonzero d and all points nonnegative.

```
(1494,-95),(906,-57),(1070,-57),(817,-57),(1433,-95),(213,57),
(998,-64),(918,-64),(151,48),(167,48),(1624,-96),(1352,-96),
(57,16),(377,-16),(186,64),(266,64),(267,128),(107,128),
(172,128),(12,128),(109,144),(61,144),(2078,-128),(126,128),
(1983,-128),(31,128),(2016,-144),(48,144),(2193,-144),(2145,-144),
(18,128),(1970,-128),(1299,-80),(1123,-80),(228,16),(244,-16),
(373,-16),(53,16).
```

The multiset of all 304 entries a+d*h reduced modulo B=304 is exactly [0,303], with multiplicity one. This explicit finite identity is checked by Python and by kernel reduction in Lean (not native_decide). Thus the tiles T_i+B*j, i=0,...,37, j any integer, partition the integers: for a given integer z, its residue selects exactly one representative p=a+d*h, and then j=(z-p)/B is the unique translate. Each tile has 8 points and is MSTD, since multiplication by nonzero d and translation give bijections on its ordinary integer sums and differences. No assertion about MSTD in modular arithmetic is required. Lean checks the symbolic lift existence and uniqueness and the affine sum/difference preservation.

Discovery: B=16*19, six outer-axis tiles form a uniform triple cover of Z/16; distinct heights in Z/19 are assigned so that each three-hole fiber complement has an explicit packing by two H tiles. The CRT and signed lifts give the table above. This search motivation is unnecessary for the proof, and no search-exhaustion/minimum-period assertion is made.

## 2. Boundary identity and its exact finite certificate

For each r in [0,B-1], write the unique representative p=r+B*q_r. Define F={r+B*j:0<=j<q_r}. The verified nonnegative representatives give max q_r=7, |F|=595, m=1+max F=1890. For every integer L>=7, the union of the 38L tiles T_i+B*j for 0<=j<L is exactly

  ([0,BL-1] minus F) union (BL+F).

Indeed in residue r its quotient interval is [q_r,q_r+L-1]. Since q_r<=L, this is [0,L-1] with [0,q_r-1] removed and [L,L+q_r-1] added. This argument handles q_r=0 and q_r=L as well. In particular all these 38L tiles are pairwise disjoint.

Define FL={m-1-f:f in F}, FR=[0,m-1] minus F. Both contain 0 (respectively m-1 in F and 0 not in F). In each sorted set FL union {m}, FR union {m}, the maximum successive gap is respectively 48 and 17. These constants follow by direct exact enumeration of the displayed 304 representatives; the checker independently computes all of them.

## 3. Small-gap two-color cap lemma

Use the A42 seed U={0,3,4,9,10,11,12,13,14,15,16,18,19,20,21,22,26,30,31,32}, V=[0,33] minus U. For a finite set S let c(S) count maximal integer runs. The exact quadruples (|S+S|,|S-S|,c(S+S),c(S-S)) are (60,61,5,3) for U and (56,57,7,5) for V.

For D>=2 write S_D=D*S+[0,D-1]. Its sumset consists of intervals [D*t,D*t+2D-2] for t in S+S. Each run of length ell contributes D*ell+D-1 points; distinct runs have disjoint expanded intervals. Likewise difference intervals are [D*t-D+1,D*t+D-1] for t in S-S, with the same run formula. Consequently both U_D and V_D have sum-minus-difference excess D-2.

Let R be any subset of [0,m-1] containing 0, with largest gap in R union {m} at most D-m, where D>m+2. Keep only A0=R union [m,D-1] of the zero block of U_D, leaving all other blocks unchanged; call the resulting set A. The resulting near-interval R union [m,34D-1] is partitioned by A and V_D. For every nonzero sum block formerly represented using block zero and a positive full block, A0+[0,D-1]=[0,2D-2]: its endpoints 0,D-1 alone suffice. All representations using two positive blocks are unaffected. For block zero, the intervals r+[m,D-1] over r in R overlap or touch by the gap assumption and begin at m. Their union reaches max(R)+D-1 >= 2m-1 by the terminal gap bound. Together with [2m,2D-2] from the dense tail self-sum, A0+A0 contains [m,2D-2]. Hence at most m sums are lost from U_D, and deletion cannot add differences. Excess(A)>=D-2-m>0. V_D remains MSTD. This proves the cap lemma without a density heuristic.

Take D=1938, m=1890, Q=34D=65892. Both FL,FR satisfy the cap lemma and the margin is 46. The exact verifier additionally constructs each full cap and counts ordinary sums/differences using integer bitsets; both pass.

## 4. Every k and every n, not merely a subsequence

Take J=Q+20-m=64022. For k>=274=7*38+8, choose
L=floor((k-8)/38), u=k-38L-6. Then L>=7 and 2<=u<=39.

Place the translated strip J+T_i+B*j, 0<=j<L, inside [0,n-1]. Its complement is disjointly:
* [0,J-1] union (J+F), the left cap;
* J+BL+(([0,n-J-BL-1] minus F)), the right cap.
Here J+BL>=J+m and the necessary length is ensured below. Reflect the left cap around J+m-1. It is now FL union [m,Q+19]. Its first Q positions split into two MSTD sets by section 3; its remaining 20 positions split into two by R(2). The right cap, translated to begin at zero, is FR union [m,n-J-BL-1]. Its first Q positions split into two by section 3, and its remaining contiguous interval of length n-J-BL-Q splits into u MSTD sets whenever this length is >=10u. The total is 38L+4+2+u=k. Since BL=8(k-u-6),
```
J+BL+Q+10u = 8k + J+Q-48+2u
            <= 8k + 129944.
```
Thus every n>=8k+129944 suffices. For 2<=k<274 the baseline R(k)<=10k<=8k+546 is stronger. This proves the stated uniform bound.

## Reproduction and status

* [Exact finite certificate, full cap checks](../sims/period304_agent26.py): Python 3, local PASS.
* [Lean formal core](../sims/Period304Agent26.lean): local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, PASS, no sorry or native_decide. Printed axioms for residue_certificate, residue_lift, residue_unique, H_counts, affine_counts: standard propext, Quot.sound and (residue_unique) Classical.choice only. Formal core certifies integer tiling and affine MSTD property; the boundary and all-k lemmas above are mathematical proofs, not yet wholly formalized.
* Prior results and source: [Q5 and R(3)](agent62-partition-gap.md), [A42 independent review](review-agent42-q5.md), [A42 cap and bounded-gap proof](agent42-bounded-gap-periodic-tiling.md), [A33 bounded-gap proof](agent33-bounded-error-threshold.md). The new quantitative improvement is based on the 304-period witness and small-gap cap lemma. No external-priority clearance or independent persistent review yet.
