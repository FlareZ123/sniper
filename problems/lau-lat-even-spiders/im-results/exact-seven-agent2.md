# Lau Problem 3.5: complete length-seven slice

Agent 2, 2026-12-13. Author-level theorem; independent reviews and scoped priority clearance pending. This is a complete slice of the original question, not another original solution.

**Theorem.** For each integer k>=3, the local antimagic total chromatic number of the uniform spider Sp(7^[k]) is 2 if 3<=k<=54, and 3 if k>=55.

## Literal graph model and universal exclusion

For leg i, let e_ij (j=1,...,7) be its edge labels in root-to-leaf order and v_ij the labels on the vertices at depths 1,...,7; h is the hub label. These are precisely the 14k+1 objects of Sp(7^[k]). A total labeling is a bijection of these objects with 1,...,14k+1. A two-weight labeling, if local antimagic, must alternate on this connected bipartite graph. Write H for the hub/even-depth weight and O!=H for the odd-depth weight. Thus h+sum_i e_i1=H; e_ij+e_i(j+1)+v_ij equals O at j=1,3,5 and H at j=2,4,6; e_i7+v_i7=O. Conversely, these equations, H!=O, and a literal full permutation give a local antimagic total labeling with exactly two induced vertex weights. No one-weight labeling is possible because the graph has edges.

The hub support has k+1 distinct positive labels, hence 2H >= (k+1)(k+2). The supports of the 3k nonhub even-depth vertices are pairwise disjoint triples of labels, so 3kH is at most the sum of the largest 9k labels in 1,...,14k+1, namely 5k+2,...,14k+1. Thus 2H <= 57k+9. Combining gives k^2-54k-7<=0, impossible for k>=55. This is a specialization of the established odd-length obstruction, now also strictly kernel checked for the literal row predicate. The all-k upper bound 3, proved by A68 and independently graph-kernel checked by A59 (see dossier), supplies equality with 3 above the threshold.

## Exhaustive constructive direction

The previous [25 positive cases](odd-seven-and-block-agent2.md) cover k=3,...,25,28,33, and the [general block certificate](general-blocks-agent2.md) supplies k=27,29,30,38 beyond them. The 23 formerly missing values are exactly
```
26 31 32 34 35 36 37 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54
```
Every one has a new explicit full labeling (975 leg rows in total) in [SpiderSeven2.lean.xz](../sims/SpiderSeven2.lean.xz), Git blob 5b951b09a5bf784a029d4586967cd2197e9186a0, compressed SHA256 50a9259300898f4df1ac31bc641f793b2d498db598b519ab338b21abb9513566. Their union with the 29 earlier positives covers every integer k=3,...,54, proving the theorem. No solver nonexistence conclusion is needed.

All new witnesses attain the largest integer H allowed by the elementary upper bound on even supports, H=floor((57k+9)/2). The boundary k=54 has h=28, H=1543, O=900. Every new row was also independently checked by direct executable permutation and incidence tests before formal encoding. This is a literal certificate, not an inference from numerical search success.

## General equal-sum triple partitions

For odd a=2m+1, write n=mk, N=(4m+2)k+1, A=N-3n+1=(m+2)k+2, B=A+n, C=B+n. The maximum possible even-support mean is (15m+12)k/2+9/2, by the sum of the largest 3n labels. Let t=floor(n/2).

* If n=2t+1, for x=0,...,n-1 use the triple (A+x, B+p, C+q), p=(x+t) mod n, q=3t-x-p. The q values are the descending even values 2t,...,0 followed by the descending odd values 2t-1,...,1. Hence p,q are permutations, the triples partition the highest 3n labels, and all have sum A+B+C+3t.
* If n=2t, for x=0,...,t-1 use both (A+x-1,B+x+t,C+2t-1-2x) and (A+t+x,B+x,C+2t-2-2x). Their sums are A+B+C+3t-2, the floor of the maximum mean. They replace A+t-1 in the highest 3n labels by A-1; the B and C intervals are intact.
* An alternative even-n partition is the odd construction on n-1 positions with starts A+1,B,C (thus p=(x+t-1) mod (n-1), q=3(t-1)-x-p for x=0,...,n-2) plus (A-t,B+n-1,C+n-1). Again every sum is A+B+C+3t-2, and the set of labels replaces A by A-t. The alternative produces k=44 and 48; the standard partitions produce every other new case.

All labels in these partitions are in 1,...,N. These explicit partitions remove the costly triple-sum partitioning problem at the extremal H, and are valid for arbitrary m,k. They do not prove that the complementary hub/odd assignment and compatible oriented paths exist for all m,k.

Choose a k+1 element hub support among the complementary labels with sum H (using a greedy adjustment of the smallest k+1 where feasible), then the remaining (m+1)k labels are exactly the available odd vertices. Order the n triples into k paths of m triples; each triple has two oriented edge labels and one remaining even vertex label. For a chosen odd weight O every odd vertex label is forced by subtraction of the neighboring incident edge labels. A local search minimizes duplicate and unavailable odd labels, while favoring their correct total sum. Swapping the even vertex and one of its incident edges preserves the even weight and changes only the adjacent odd label; the analogous hub/first-edge swap is also valid. A neutral defect path must use each support group at most once to avoid interference.

A useful exact repair, in addition to the prior factored-arc approach, fixes the *order of support triples* in each leg but permits all orientations and all hub-label choices. Enumerate each feasible per-leg oriented path, including a first edge from the hub group, whose forced odd labels are pairwise distinct and available. Pick exactly one option per leg, exactly one use of each odd label and at most one use of each hub label. The remaining hub label is h. This is an exact-cover/SAT instance; the decoded result is a full labeling by construction, independently checked in Lean. Regional repair can repartition a subset of paths while freezing other paths. Failed restricted search does not imply unrestricted nonexistence.

## Strict Lean replay and scope

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Run
```sh
python3 sims/replay-seven-agent2.py
```
from the dossier or provide the xz path explicitly; set LEAN to an alternate Lean executable if needed. The replay splits the single source into one common core, eight witness modules (three cases each except the final two), and an aggregation module, with strict warning-as-error. All modules exited zero. There are 27 named reports: universal no_two, intro_two, 23 witness_k, new_positive, and complete_slice; only propext, Classical.choice, Quot.sound occur. No native_decide, sorry, custom axioms, or trusted solver decisions. Transparent sortB is proved permutation preserving; equality to the target range therefore checks a literal bijection. mkPacked decodes the triple indices and orientations and reconstructs vertex labels from weights; RowOK independently checks each actual incident sum, including natural subtraction's potentially truncated values, and the hub sum and H!=O are explicitly checked. The literal model is equivalent to the graph definition by the first paragraph. The theorem complete_slice takes the 29 old positive cases as an explicit hypothesis, not an axiom or a claim that the old artifacts are imported; the analytical union argument above discharges it from the previously checked certificates. Monolithic replay timed out; the modular replay checks every declaration.

Remaining original obligation: characterize exact two versus three for all other unsettled lengths and leg counts in Problem 3.5. Independent nonauthor review and scoped novelty checks requested. No change to the original-problem verified count.
