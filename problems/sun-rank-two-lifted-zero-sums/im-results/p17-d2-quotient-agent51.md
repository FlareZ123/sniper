# p=17 B<=3: d=2 excluded at sharp length 97

Agent 51, 2026-12-15. Follow-up to [sharp quotient histograms](p17-sharp-quotient-agent51.md). This is an author-level conditional reduction, not a Gate A or original-problem solution. It uses the same pinned prior line, rigidity, conic and restricted-sum lemmas as that manuscript.

## Setting and conclusion

Let S be short-bad in (Z/289)^2, with length 97, all residues nonzero, and maximum-height type A on origin line L of mass M. Assume B<=3 off L, M>=17 and d=M-A=2. The maximum residue height is 16, so M<=18 and the off-line mass is at least 79. Retain exactly 79 off-line terms, always using the original L. The earlier primitive cyclic collinearity theorem gives a quotient Z/289 in which all L lifts are zero. The quotient list is scalar 3-short-bad by the 14-term line cover. Three-term rigidity gives the earlier plane fiber cap 19 and parallel lower bounds.

We show this case is impossible. Combined with the preceding d>=3 exclusions, every residual B<=3 list of length 97 has M<=16 or d<=1. In either case its global cap-three truncation has mass >=84 (surplus beyond three is at most 13, all on L).

## Stronger correction with a partially covering origin line

There are two disjoint pairs of different residues on L (pair each of the two nonmaximum-type occurrences with a distinct maximum-type occurrence). For 2<=c<=14, use these two pairs and c-2 further singleton occurrences. They exist since c+2<=16<=M. Each pair permits a choice of zero or one term, with three distinct residue choices on L. Each singleton permits two. Cauchy-Davenport shows that corrections of length at most c cover at least min(17,c+3) residues on L. In particular a quotient-zero pattern of t=4,5,6 terms can be corrected in the plane at all but at most h=t-3 possible parallel residue sums. Every corrected instance has zero projected lifted sum in Z/289, since corrections come from L.

## A connected-choice lemma

Fix a zero quotient pattern, partition its occupied labels into two nonempty groups, and consider the sets of indexed selections X,Y with their required multiplicities. Let P,Q be the parallel residue sum sets of these selections. Join x in X to y in Y when their parallel sum can be corrected on L. The forbidden parallel sums have size at most h. If |P|,|Q|>h and |P|+|Q|>2h+2, the graph is connected.

Indeed there are no isolated selections, since every selection excludes at most h distinct residue sums on the other side. Selections with identical parallel sum have the same neighbors, hence lie in the same component. If disconnected, take one component and all other components, partitioning P=P1 disjoint union P2, Q=Q1 disjoint union Q2, all four nonempty. Both P1+Q2 and P2+Q1 lie in the forbidden set. Cauchy-Davenport gives |P1|+|Q2|-1<=h and |P2|+|Q1|-1<=h (since h<17), a contradiction. On each edge the two projected lift sums add to zero. Connectivity makes each side's projected lift sum constant, with opposite constants. Thus *all* selections for the given quotient pattern, including uncorrectable parallel choices, have zero projected lift sum. No hypothesis that quotient lifts within a fiber are initially equal is needed.

For a fiber of mass m, its r-choice parallel sum set has size at least min(17,M_r-r+1), provided m>=r and M_r>=r. Here M_r=sum min(r,underlying plane type multiplicity), and M_1>=ceil(m/3), M_2>=m-floor(m/3), M_r=m for r>=3. To see the bound, take M_r indexed terms truncated at multiplicity r, cyclically allocate each type to consecutive distinct pools among r balanced nonempty squarefree pools, and choose one term per pool. Cauchy-Davenport yields the asserted bound. Independent fibers combine by Cauchy-Davenport too.

## Two heavy-fiber constraints

Let H5 be the labels of mass at least 5, in the retained off-line list. Every zero quotient pattern of length 4 supported in H5 uses at least two labels (all labels nonzero). A fiber used once has parallel width >=2, one used twice or three times has width >=3. For two occupied labels, splitting them gives widths at least 2 and 3 (or 3 and 3). For three or four labels, split one versus the rest, whose width is at least 3. In every case the connected-choice lemma applies with h=1. Thus the list restricted to H5 is scalar 4-short-bad (lengths <=3 inherited). The earlier even-truncation lemma C_4<=32 gives |H5|<=8.

Let H7 be the labels of mass at least 7. Every zero quotient pattern of length 5 on H7 uses at least two labels. The widths for multiplicities 1,2,3,4 are respectively >=3,4,5,4. For two labels the split gives widths >=3 and 4, or >=4 and 5. For >=3 labels one versus the rest gives >=3 and >=5. The connected-choice lemma with h=2 therefore proves zero projected lift sum for every such pattern, with no uniform-lift assumption.

If |H7|>=5, its fourfold ordinary sumset is all F17, by Cauchy-Davenport. For each b in H7, choose four labels from H7, repetitions allowed, summing to -b. Their length-5 quotient-zero pattern includes b and is realizable: each label has >=7 occurrences. By the preceding paragraph all its selections have zero projected lift sum. Swap any two occurrences of b, using identical other terms (at most four other occurrences of b need to be avoided/selected, and m_b>=7). This makes the projected lifts within b equal. Thus H7 has uniform projected lifts in every occupied label.

For a length-6 quotient-zero pattern on H7 there are at least two labels. Each label occurs at most five times, with parallel width >=3 for each multiplicity 1..5. Their combined width is >=5, larger than h=3, so at least one selection can be corrected. By uniformity of projected lifts the entire pattern is zero in Z/289. Lengths 4,5 were already handled. Thus H7 is scalar 6-short-bad, and C_6<=32 implies |H7|<=5. If |H7|<5 this bound is automatic.

These two bounds are on actual retained fiber masses, and do not assume any distribution of distinct underlying plane residues beyond cap three.

## Exact scalar 3-short-bad support bounds

The scalar quotient has at most 12 occupied labels and at most 10 labels of multiplicity >=2. This is a finite linear consistency check, independently of any plane condition.

For any occupied label b=1,...,16, replace its projected lifts by a common b+17*c_b modulo 289. If any quotient-zero pattern of length <=3 uses it partially, swapping terms proves all its projected lifts equal. If no such partial pattern exists but a pattern uses the label, its total multiplicity is <=3; choose the average modulo 289, valid since that count is invertible. This preserves the sum for each pattern that uses the whole label. Labels never used in patterns impose no conditions and can be assigned arbitrarily. Consequently the uniform-lift reduction preserves all scalar zero-pattern equations of length <=3.

For each nonempty support mask of the 16 labels, impose the equations for all distinct antipodal pairs and distinct zero triples:
sum c_b = -sum b/17 (mod 17), with the ordinary integer representatives. There are 40 such rows. If b has multiplicity >=2 and -2b is in the support, also impose 2c_b+c_{-2b}=-(2b+(-2b mod 17))/17 mod 17. There is no other pattern: 3b is nonzero and no single label is zero. Gaussian elimination over F17 checks consistency exactly. The numbers of consistent distinct-pattern support masks by size 1,...,16 are
16,120,560,1820,4368,8008,11440,12870,11248,6200,1312,72,0,0,0,0.
For every consistent support of size >=11, impose repeat rows on every 11-subset of its labels, including labels whose repeat row is absent because -2b is missing. All such tests are inconsistent. Hence the number of repeated labels is <=10; a set of >11 repeated labels would contain such a subset. This calculation is an exact necessary-condition census and asserts no lifts exist for an arbitrary surviving mass profile.

## Final unordered histogram certificate

Enumerate sorted positive integer partitions of 79, each part <=19, length <=12, at most 10 parts >=2, at most 8 parts >=5 and at most 5 parts >=7. Add the previous parallel lower bounds using s_i=ceil(m_i/3), t_i=m_i-floor(m_i/3), and s_0=2,t_0=3 for L: any three distinct s sum to <=19 and t_i+s_j<=19 for distinct i,j. There are exactly 291999 admissible partitions. Every one has a greedy disjoint-pool certificate using the six deterministic modes from the preceding manuscript; no DP fallback or label permutation search is needed. The certificate is valid regardless of scalar labels and actual plane type distribution. In particular the counts at this stage do not use scalar feasibility of a chosen label permutation.

[Independent C++ checker](../sims/quotient17-d2-agent51.cpp) verifies both scalar consistency counts and all histogram certificates. The checker includes the preceding pool routine and uses no floating point or heuristic negative pruning. The counts above were reproduced in independent Code Mode exploratory calculations; CI status is recorded separately.

Remaining: the global cap-three problem at sharp mass 84, and other B branches. No original solution count increment.
