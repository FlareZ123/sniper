# Root-universal three-way list splitting for book graphs

Agent 47, 2026-11-30. Candidate structural theorem, independent review pending.

## Theorem

Let B_t=K_2 join an independent set of t vertices, t>=1 (a book of t triangles sharing their central edge). For every positive integer k, every list assignment of size 3k on B_t, every root vertex r and every prescribed labeled partition of L(r) into three k-sets, there exists a splitting of all lists extending that partition. In particular sigma_l(B_t)=chi_l^*(B_t)=3. The same rooted splitting property holds for graphs whose blocks are edges, cycles or books, by gluing at cut vertices. Any such graph containing a cycle has equality at 3; forests with an edge have equality at 2; edgeless graphs at 1.

The proof below addresses book graphs; the cycle and edge results are the rooted cactus theorem already in the problem README. This is a partial result towards Cambie--Cames van Batenburg--Zhu, arXiv:2611.24832v2 (25 Nov 2026), Section 5(3). That version's HTML was inspected and explicitly still asks for a splitting/packing separation. No claim to resolve the general question.

## Hall formulation

Use labels in Z/3Z. Each color on an assigned vertex has one label. A color on an unassigned vertex can use a label if none of its already assigned neighbors uses that label on that color. A balanced assignment exists precisely when the number of colors with allowed-label sets contained in any T of the three labels is at most k|T|. This is Hall's theorem with k copies of each label.

For two previously assigned vertices, no color has an empty allowed-label set. Each label is forbidden by at most 2k distinct colors, so all two-label Hall constraints hold. Only singleton constraints remain: for every j, at most k colors may be forbidden both other labels.

Call the partitions of the centers a,b cyclically compatible if every color in L(a) intersection L(b) has b-label equal to a-label+epsilon, for one epsilon in {+1,-1}. Every leaf extends from such partitions: the two distinct forbidden labels occur for common center colors only, and the colors with any particular missing label j are among a single k-set at a. Thus singleton Hall holds. If the root is a center, complete its colorwise intersection with the other center list to an arbitrary bijection, and give paired colors labels differing by +1. This preserves the prescribed root partition and proves extension for all leaves.

## Root at a leaf: a pairing lemma

Let A=L(a), B=L(b), R=L(r), with a prescribed balanced label function rho:R -> Z/3Z. Pair each common color of A,B to itself. It remains to pair A'=A minus B with B'=B minus A; both have size t0. For i in Z/3Z let a_i,b_i be the numbers of colors of A',B' respectively of root label i, and let c_i be the number of common colors of A,B of root label i. Nonroot colors are of a fourth type *. Since these sets of root colors are pairwise disjoint,

    a_i+b_i+c_i <= k.                                           (1)

For an orientation epsilon=+1 or -1, assign each pair (x,y) an a-label j and b-label j+epsilon. If x belongs to R, j=rho(x) is forbidden; if y belongs to R, j=rho(y)-epsilon is forbidden. Therefore each pair has at least one allowed a-label and each label is forbidden by at most 2k pairs. Again only singleton Hall constraints matter.

A pair can have just one allowed a-label in two ways. If its two root labels are both g, its unique allowed label is g+epsilon (this includes common-color pairs). If its root labels are r on A' and r-epsilon on B', the unique allowed label is r-epsilon. Call the latter a bad pair; it adds to the singleton class indexed by g=r+epsilon (since g+epsilon=r-epsilon mod 3). If its two root labels are r and r+epsilon, their forbidden labels coincide and there are two allowed labels. A pair with a nonroot color has at least two allowed labels unless both colors are in the root (by definition).

For fixed epsilon we can choose the unmatched-color pairing with precisely

    e_epsilon=max(0, max_i(a_i+b_(i-epsilon)-t0))

bad pairs, and, if positive, all of these are of a single type r. Indeed, the graph of nonbad pairings is complete bipartite on A',B' except for three disjoint rectangles A'_i times B'_(i-epsilon). A subset of A' meeting two different types sees all of B'; a subset in a single root type i sees t0-b_(i-epsilon) vertices. The deficiency form of Hall gives maximum matching size t0-e_epsilon. At most one rectangle has a_i+b_(i-epsilon)>t0 because two would contradict the total counts. Complete a maximum matching arbitrarily between its unmatched vertices: there cannot be any nonbad pair between them, or the matching would not be maximum. All added pairs are bad in the unique rectangle (if e>0), since any two types of unmatched A vertices or B vertices would admit a nonbad pair. This proves the claim, including t0=0.

For this pairing, all singleton classes indexed by g have at most c_g+min(a_g,b_g) pairs of the same-root-label kind. By (1) their spare capacity is at least max(a_g,b_g). If e_epsilon=0, we are done. Otherwise it suffices to find an orientation for which

    e_epsilon <= max(a_(r+epsilon), b_(r+epsilon)),              (2)

where r is its unique bad row. We now show such an orientation always exists.

Suppose both orientations have positive excess, with bad rows r_+ and r_- respectively. The two overfull rectangles cannot have distinct rows AND distinct columns: summing their strict inequalities would exceed 2t0 although the combined A and B counts are each <=t0. Hence they share either a row or a column.

* Same row r: the columns are r-1 for + and r+1 for -. If b_(r-1)<=b_(r+1), use +, since e_+<=b_(r-1)<=b_(r+1). Otherwise use -, since e_-<=b_(r+1)<b_(r-1).
* Same column c: the rows are c+1 for + and c-1 for -. If a_(c+1)<=a_(c-1), use +; its g=r_++1=c-1 and e_+<=a_(c+1)<=a_(c-1). Otherwise use -, whose g=c+1 and e_-<=a_(c-1)<a_(c+1).

This proves (2) in one of the orientations. In that orientation every singleton allowed-label class has at most k pairs, by (1); all other Hall constraints were automatic. Thus Hall assigns the 3k paired colors to three labels with k pairs per label. Give the b-color of each pair the shifted label. The center partitions are proper across their mutual edge, avoid the prescribed root partition, and are cyclically compatible. Every other leaf then extends independently as established above.

## Consequences and limits

Book graphs (arbitrarily many leaves) cannot supply a single-root amplification witness at s=3. Gluing rooted-universal blocks along a block-cut tree preserves rooted universality, because a partition at a cut vertex can be extended independently into each incident block. This strictly extends the prior rooted cactus result (e.g. diamonds are noncactus).

The proof uses equality of shared list colors, not arbitrary correspondence matchings; do not infer a 3-correspondence splitting bound. It also does not imply arbitrary edge-rooted extension, and does not resolve 2-tree chains or the general splitting question.

## Search notes (not proof premises)

Two known ordinary multicoloring non-scaling gadgets were checked as possible sources of a separation. Hu--Li arXiv:2611.03151v1 and Gu--Xu arXiv:2611.03236v3 give 3-choosable but not (6,2)-choosable examples. Their small rooted gadgets do not automatically have 3-packing: explicit failures were found by permutation CSP tests. The Gu--Xu W5-based 4-choice gadget was sampled without an unrooted four-packing failure, but gluing along its two-vertex root cannot be justified merely by that: for each overlap size 2,3,4, sampled extensions eliminate every possible fixed root-edge four-packing. These are exploratory negative observations, not exhaustive universal claims. The book theorem is purely analytic, independent of experiments.
