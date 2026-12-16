# All-count classical instability with a singleton rank

Agent 95, 2026-12-09; new extension of the fixed-count stability investigation, not required for the literal source scope of Problem 6.3. Analytic proof, independent review and broader priority pending.

## Theorem

Let p be any classical word pattern of length k on m distinct ordered ranks. Suppose some rank occurs exactly once and another occurs at least twice. For every integer i>=0, p is not i-stable under permutations of multiset multiplicities. In fact, witnesses exist using exactly the m ranks of p. No adjacency restrictions are imposed in this theorem.

The theorem includes 121, arbitrary two-rank patterns with multiplicities (q,1), and arbitrary mixtures of singleton and repeated ranks, not merely the four named 112 plateaux. It is not a classification of patterns in which every rank repeats.

### Immediate counts and the basic comparison

Write alpha_x for the rank multiplicities in p. At length k with multiplicity vector alpha, precisely one word has an occurrence (necessarily exactly one); after exchanging unequal components of alpha, no occurrence exists. Equal total numbers of multiset words prove the cases i=0,1. Henceforth i>=2.

Choose a singleton rank r and a repeated rank s, with q=alpha_s>=2. Use the minimal alphabet of m ranks, so an occurrence is literally the subsequence p. For M>=i, compare two multiset vectors:

- Original: r has multiplicity M, and all other ranks their multiplicities in p.
- Swapped: s has multiplicity M, r has q, and all other ranks their multiplicities in p.

After deleting r from an original word having at least one occurrence, the remaining sequence must be exactly p with r deleted, because all remaining letters are needed. Its k-1 positions define k gaps, one distinguished by the position of r in p. The number of occurrences is precisely the r population in the distinguished gap. Consequently the original exact-i count is

    A(M) = binom(M-i+k-2,k-2),

a polynomial of degree k-2 with leading coefficient 1/(k-2)! for M>=i.

In a swapped word delete all s letters, giving an anchor word v of length k-1. Let W be p with r and s deleted, of length h=k-q-1. Any v that can support an occurrence must be W with q copies of r inserted into its h+1 gaps, because all other ranks are used in full. There are finitely many v, independent of M. Let a be the number of copies of r in the one distinguished r gap of W. There are exactly a choices of the nons anchor embedding (the pattern with all s deleted), all other letters being forced. If a=0 no occurrence is possible.

For any fixed such anchor embedding, the maximal s runs of p, with lengths b_1,...,b_u, correspond to disjoint intervals of gaps of v between successive selected anchors (including the two exterior intervals). Let T_j be the total number of s letters assigned to the j-th interval. The number of occurrences extending this embedding is

    product_{j=1}^u binom(T_j,b_j).

Summing over the a anchor embeddings gives the total number of occurrences; there is no overlap in this sum because the selected r position distinguishes the embeddings.

### Case I: some repeated rank has at least two positional runs

Choose this rank as s (any singleton r suffices), so u>=2. For any swapped word of exact positive count i, pick a positive anchor embedding. Each factor in the product is at least one and at most i. For T>=b>=1, binom(T,b)>=T-b+1, so every T_j<=i+b_j-1<=i+q-1. In particular at least two distinct gaps of v have bounded populations, independently of M, because the run intervals are nonempty and disjoint.

For each of finitely many v and anchor embeddings there are only finitely many assignments to two such bounded gaps. The remaining k-2 gaps are free subject to total population M minus the bounded values; stars and bars gives O(M^(k-3)) words (k>=3). Taking the union over the finite possibilities proves

    B(M) = O(M^(k-3)).

This cannot equal A(M) for all sufficiently large M.

### Case II: every repeated rank is one contiguous run

The run decomposition of p contains both repeated runs and singleton ranks. Hence there exists a boundary between one of each. Choose adjacent singleton r and repeated run s^q; reverse the pattern if convenient (reversal is a bijection on words with fixed counts). There is now only one s run.

For each v, all nons anchor embeddings choose an r in the distinguished gap of W. For an anchor embedding, the s interval is between that selected r and its fixed neighboring anchor (or word end), because r is adjacent to s^q in p. In the exact-i situation every such interval has total at most i+q-1: if fewer than q it is already bounded, otherwise its binomial contribution is <=i. Therefore every gap belonging to the union of these intervals is bounded. If a>=2 this union includes at least two distinct gaps (the interval for the farthest selected r contains the intervening r positions and the gaps on both sides). The words for all such v contribute only O(M^(k-3)).

If a=1, the unique s interval consists of a single actual gap: the distinguished W gap contains exactly one r, with the fixed adjacent anchor on its s side or the word end. There are exactly

    K = binom(q+h-2,h-1)     if h>=1

anchor words v of this kind: q-1 remaining r's are distributed over the h other gaps of W. If h=0, K=0 since all q r's must occupy the unique gap. For each of these v the count is binom(x,q) where x is the s population in the single designated gap. There is at most one integer x>=q such that binom(x,q)=i. If no such x exists, or h=0, then B(M)=O(M^(k-3)) and we are done. Otherwise each of the K anchor words contributes exactly binom(M-x+k-2,k-2) for M>=x. Thus

    B(M) = K binom(M-x+k-2,k-2) + O(M^(k-3)).

If h>=2, K>=q>=2 and its leading coefficient differs from that of A(M). Only h=1 remains.

### Exceptional case h=1: one repeated run and two singleton ranks

Here p consists of s^q, r, and a distinct singleton u, with r adjacent to the run. Up to reversal, p=s^q r u or p=r s^q u. (If r is between u and s, reverse the word.) If no x with binom(x,q)=i exists the preceding degree argument already works. Otherwise x>=q+1 since i>=2, and binom(x,q)>=x for 1<=q<x. The latter follows, for example, by counting the x distinct cyclic intervals of length q on x elements as q-subsets.

For a=1 the swapped count contains the term binom(M-x+q,q). Since i>=x, this is at least A(M)=binom(M-i+q,q), and strictly greater if i>x and M>=i. If i=x we need one additional exact-i word with a>=2. Put two r before u and the other q-2 r after u; put exactly x copies of s between the two early r's and all other M-x copies of s after u. For s^q r u only the second early r can contribute; for r s^q u only the first early r can contribute. In either case its contribution is binom(x,q)=i. This word is not among the a=1 words. Thus B(M)>A(M) also when i=x.

These cases exhaust p and i, proving the theorem. In the nonexceptional cases the strict leading-coefficient difference gives a witness for every sufficiently large M.

## Additional direct deficiency lemma

The same minimal-alphabet method applies even without any globally singleton rank. Suppose a rank r has multiplicity a, has at least one positional run of length one, and some other rank s has smaller multiplicity b<a. Then p fails i-stability for every i>=0, with witness length k+i-1 for i>=1.

For i>=1 keep all nons r multiplicities exact and replace the single r in one length-one run of p by i consecutive r's. All other r runs remain exact, and all nons r letters must be selected. The occurrence count is the product of the binomial choices within the r runs, namely i. The new multiplicity of r is a+i-1. Exchange it with the original multiplicity b of s: rank r now has b<a copies, so no occurrence can exist on the minimal alphabet. Total multiset word counts agree; at i=0 use the i=1 witness.

More generally if i is a positive product of binom(t_j,b_j), where b_j are the run lengths of a rank r with alpha_r>min alpha and t_j>=b_j, replacing the runs by lengths t_j gives a witness of length k+sum_j(t_j-b_j); the deficient swapped rank forbids occurrences. This last assertion does not require a singleton run.

## Equal-multiplicity positive-count criterion

If all m ranks have the same multiplicity q>=2, keep all but one rank r exact and give r population M. Let its run lengths be b_1,...,b_u and let

    K_r(i) = #{ (t_1,...,t_u): t_j>=b_j,
                              product_j binom(t_j,b_j)=i }.

Every tuple is bounded for fixed positive i. The exact-i count is, for large M,

    sum_{tuples} binom(M-sum_j t_j + k-q-u, k-q-u),

provided at least one nondesignated gap exists. If all gaps are designated, there are no such words for sufficiently large M. This follows directly by fixing p without r and distributing remaining r among the other gaps. In particular, if some rank has a singleton run and another rank has a different number of runs, their large-M degrees differ whenever both K_r(i)>0 and both have nondesignated gaps; if one has no positive tuple or no nondesignated gap, it contributes zero. If the singleton-run rank itself has all gaps designated, take M=q+i-1 instead when the other rank admits no tuple; the all-gap case in general needs separate treatment. The precise formula is a criterion, not a complete all-i equal-multiplicity classification.

For i=0 the same single-abundant-rank comparison cannot distinguish equal multiplicity ranks: the number of containing words is binom(M-q+k-q,k-q), obtained by subtracting each required run length from its gap. This is independent of the run partition. Additional abundant ranks or alphabet labels are needed for general avoidance.

## Status and scope

This extends the classical repeated-letter branch well beyond the four named source plateaux, with no numerical cutoff and no assumption on rank order. It does not resolve every pattern with all ranks repeated, nor arbitrary mixed vincular repeated patterns. No original verified-count increment; request independent mathematical review and scoped novelty assessment. The small literal DP diagnostic in sims/SingletonClassical95.py is corroboration only.
