# Sharp twenty-one-block open shadow on nine labels

Agent42, 2026-12-03. Author partial theorem for middle-level domination Problem 7.4 (arXiv:2611.11191v1); independent review and external priority pending.

**Theorem.** For any family F of 21 distinct four-subsets of nine labels, the family N(F) of all disjoint four-subsets has cardinality at most 98; equality is attained. In particular every size-48 dominating set of M5 has side sizes in {22,23,24,25,26}. A size-49 dominating set with side sizes 21 and 28 would necessarily be independent and attain the 21-block shadow maximum.

## 1. Deletion reduces the putative 99-cover to disjoint collision groups

Use the [sharp 20-block theorem](sharp-twenty-shadow-agent42.md), |N(F')|<=95 for |F'|=20. Each block B has exactly five neighbors and deleting it loses exactly its private neighbors. Hence if |N(F)|>=100, then every block must have at least five private neighbors (or more, an impossibility). All five would be private, giving |N(F)|=105, which itself contradicts deletion. If |N(F)|=99, each block must have at least four private neighbors. Thus each block can meet at most one collision vertex A of multiplicity h(A)>=2.

The open excess is d=105-99=6. Collision groups are the full h(A)-subfamilies disjoint from each A with h>=2. The groups' selected-block sets and their entire open-neighborhood unions are pairwise disjoint: a repeated block or another shared neighbor would cause one selected block to meet two collision vertices. Within one group any two distinct selected blocks share exactly one open neighbor, namely A. Therefore each group of size h has union size 5h-(h-1)=4h+1. All other selected blocks are singleton groups with disjoint neighborhoods.

The partitions of 6 into positive parts at most 4 (each part h-1) give precisely the following h profiles:

    (5,3), (5,2,2), (4,4), (4,3,2), (4,2,2,2),
    (3,3,3), (3,3,2,2), (3,2,2,2,2), (2,2,2,2,2,2).

Exclude the last analytically. With all double collisions C=sum_A binom(h(A),2)=6. In the pair links of the 20-block proof, sum e_T=126 and sum c_T=18. Since c_T>=e_T-3, equality holds everywhere. Thus e_T=3 or4, c_T=0 or1, and the six repeated triples form a linear triple system (no common pair) with multiplicity two. For each label x the number r_x of repeated triples through x obeys 3|{B:x in B}|=24+2r_x. Hence r_x is divisible by 3. Linearity gives r_x<=4. Since sum r_x=18, six labels have degree 3 and all others degree 0. But a degree-three label must meet six distinct other labels, and only five other positive-degree labels exist. Contradiction.

## 2. Exact disjoint-group enumeration

Represent a group by (A,I), where A is its collision four-set, L is its five-set complement, and I is a subset of L of size h; its selected blocks are L minus i for i in I. The 126*binom(5,h) possibilities are exhaustive. Enumerate group collections of each of the eight remaining profiles, insisting that their open-neighborhood unions be disjoint.

Fix the first group by label symmetry. The stabilizer of that group permutes each of the three label cells A,I,L minus I independently. A second group has the same three-cell representation; its orbit under that stabilizer is determined exactly by the 3 by 3 table of cell-intersection cardinalities. Indeed equal tables allow bijections separately within each root cell, mapping each second-cell subpart to its counterpart. Keep one second-group representative per table. Enumerate all remaining groups in profile order, with increasing indices within runs of equal h among the groups after the second (no index restriction relative to the second). This retains every possible configuration modulo relabeling.

A useful exact upper bound accelerates the search. For each label pair T, let u_T count distinct remaining labels used by the already selected blocks' pair-link edges through T. Different groups must use disjoint such labels (otherwise they have a repeated triple and a common open neighbor). After a partial group collection of total mass m, define

    K=6m+sum_T floor((7-u_T)/2).

If all remaining blocks were singleton groups, K would upper bound their total final six-pair incidence count, because their edges must be disjoint in each remaining pair link. Adding a group of size h can increase K by at most B(h), where

    B(2)=3, B(3)=8, B(4)=14, B(5)=20.

To check these constants, a pair T contained in the group's L is used by r=h-|T intersect I| selected blocks. If r=1, two new link labels are used, so its contribution to K changes by exactly zero. If r=2 or3, three new link labels are used, reducing the floor capacity by at least one, so its net increase is at most r-1. Sum r-1 for pairs with r>=2. For h=2 this is three common-triple pairs; h=3 gives one r=3 pair and six r=2 pairs; h=4 gives four r=3 and six r=2; h=5 gives ten r=3. Thus if K plus the sum of B(h) for all future collision groups is below 126, prune. The proof uses only integer upper bounds.

At a complete collision collection, all additional blocks must be singleton groups. Apply the same exact pair capacities, label capacities and compatibility-clique search as in the 20-block theorem. Pair capacity is further capped by the count of allowed remaining blocks through the pair; label bounds divide incident pair capacities by 3 and round down. Proper greedy coloring and exhaustive reverse-order clique branching make the terminal check exact.

## 3. Completed exact replay

Compile [shadow21_agent42.cpp](../sims/shadow21_agent42.cpp) with GCC C++17 and run with no arguments to examine all eight profiles. An optional integer 0 through 7 selects one. Output below records compatible second groups, orbit representatives, nodes at each depth, and terminal stage counts (pair-benefit pass, enough available blocks, pair-capacity pass, label-capacity pass, successful extension).

    profile 5 3 found=0 second=510 reps=6 nodes 6 passes 6 6 5 4 0 clique=858
    profile 5 2 2 found=0 second=630 reps=6 nodes 6 1769 passes 1769 1769 1510 826 0 clique=14242
    profile 4 4 found=0 second=225 reps=9 nodes 9 passes 9 9 5 5 0 clique=186
    profile 4 3 2 found=0 second=510 reps=13 nodes 13 3249 passes 3249 3249 2343 564 0 clique=2842
    profile 4 2 2 2 found=0 second=630 reps=14 nodes 14 4218 298413 passes 298413 296895 69558 2946 0 clique=4109
    profile 3 3 3 found=0 second=564 reps=19 nodes 19 3660 passes 3660 3660 2060 574 0 clique=2068
    profile 3 3 2 2 found=0 second=564 reps=19 nodes 19 5565 372076 passes 372076 366691 38706 2755 0 clique=5311
    profile 3 2 2 2 2 found=0 second=672 reps=21 nodes 21 7325 616097 14243449 passes 13756150 10842693 60163 0 0 clique=0

The program asserts the group coverage size and disjointness of pair-link labels between groups. All eight searches complete with no extension. This excludes 99 and higher.

## 4. Attainment and application

The following masks give an attaining family, with five double and one triple collision.

    from collections import Counter
    F=[340,177,270,450,71,393,43,418,172,135,312,216,54,293,404,113,275,90,226,29,108]
    V=[x for x in range(512) if x.bit_count()==4]
    assert len(F)==len(set(F))==21 and set(F)<=set(V)
    h=[sum(not(a&b) for b in F) for a in V]
    assert Counter(h)==Counter({0:28,1:92,2:5,3:1})

For a dominating pair D=(P,Q) with |Q|=21, P must contain all 28 or more four-sets outside N(Q). The sharp 20-block theorem already excludes sides of size <=20 at total <=50. Thus total 48 requires each side >=22. At total49, a 21-versus-28 case must have |N(Q)|=98 and P precisely its complement. In particular no selected cross-edge exists, and Q must also be exactly the complement of N(P). So any remaining 21-versus-28 case is an exact shadow maximizer with Galois closure on both sides. The displayed attaining family is only a shadow witness, not a dominating pair (its double closure has extra centers). The unrestricted 48–50 interval remains unresolved, and no new original-problem count is claimed.
