# Quintuple multiplier for lifted zero sums (Agent 63)

**Status:** author-level rigorous finite computational proof; independent review pending. This is a new infinite-family companion, not a complete solution of Sun Conjecture 1.1(ii). All arithmetic is exact. Source definitions and previous cases are in [the dossier](../README.md).

Let a p-good block mean a nonempty subsequence whose vector sum is zero modulo p but not modulo p^2; admissibility at p means each term is nonzero modulo p.

## 1. General packing-to-multiplier reduction

Fix an integer d>1. Suppose that for each k>=1, every d-admissible sequence in Z^2 of length >=d k+3(d-1) has k pairwise disjoint d-good blocks. Then

    w_2(dt) <= d w_2(t)+3(d-1)   (t>1).

If w_2(t) is infinite the bound is vacuous. Otherwise let k=w_2(t) and take a dt-admissible sequence of the displayed length. Suppose it has no dt-good block. Every singleton divisible by d gives, on dividing by d, a nonzero vector modulo t (by dt-admissibility). If there are q>=k such singletons use k of them. Otherwise remove the q singletons. The remainder is d-admissible and has at least d(k-q)+3(d-1) terms. Choose k-q disjoint d-good blocks. Each such block has sum divisible by d; if its quotient by d were zero modulo t then the block sum would be zero modulo dt but nonzero modulo (dt)^2 (the latter implies divisibility by d^2), contradicting the supposition. Hence the k quotients (including singleton quotients) are t-admissible. By the definition of w_2(t), some nonempty selection has quotient-sum zero modulo t but nonzero modulo t^2. The union of its disjoint original blocks is dt-good: if its total sum were divisible by d^2t^2, its quotient by d would be divisible by t^2. Contradiction. No coprimality is required.

For d=5 the packing condition follows from:
- k=1: w_2(5)=17 (Li–Ling–Sun–Zhu, Theorem 1.2).
- k=2: 22 terms force two disjoint 5-good blocks (finite gate B below).
- k>=3: 5k+12>=27>=25; gate A below extracts a 5-good block of size at most 5. Removing it leaves at least 5(k-1)+12, so induction applies.

The signed-basis lower bound w_2(n)>=4n-3 and this inequality yield equality whenever w_2(t)=4t-3. Combining with the published doubling/tripling/prime cases gives the claimed family.

## 2. Exact finite gates: reduction to profiles

Gate A: 25 admissible terms force a 5-good block of size <=5.
Gate B: 22 admissible terms force two disjoint 5-good blocks.

If B fails, no 5-good block of size <=5 exists: its complement would contain >=17 admissible terms and hence another good block by w_2(5)=17. Both gates therefore reduce to sequences having no good block of size <=5, called short-bad.

Represent each lift modulo 25 as v+5b, where v is the canonical vector in {0,...,4}^2 other than zero and b is a vector over F_5. Let m_v be its residue multiplicity. For a short-bad sequence every zero-residue submultiset of size <=5 has lift sum zero modulo 25.

1. m_v<=5: if m_v>=6, all five-position subsets within this class have zero lift sum. Comparing such subsets differing in one position gives equal lifts for all copies. Five identical lifts sum to a nonzero vector modulo 25 since v!=0, contradiction.
2. If a short zero-residue multiset uses strictly between zero and m_v copies of v, compare two choices differing in a copy. All copies of v have equal lifts. If m_v=5 such a mixed relation is impossible, because the pure five-position subset also has zero lift sum. Therefore any mixed short zero-residue relation involving a class of multiplicity 5 is forbidden.
3. For m_v<5 the sum of its carry vectors can be divided by m_v over F_5 to define an average b_v (ignore empty classes). Any short relation involving that class either uses the entire class, in which case averaging preserves its carry contribution, or partially uses it, in which case all copies have equal carries by step 2. Thus for every mixed short zero-residue count vector c<=m,

    sum_v c_v b_v = -(sum_v c_v v)/5  in F_5^2.                 (1)

Pure short zero relations are exactly five copies of one residue. These are allowed for a class of size 5 without an additional constraint on an average (its actual sum of carries may be assigned). The census uses only necessary conditions above; no sufficiency assumption is needed.

Both target lengths are >20, so the residues span F_5^2 (one line has four nonzero residue types). Choose a maximal-multiplicity vector a, then a maximal-multiplicity vector b outside its line. They are independent. An invertible linear change modulo 5 maps them to e1,e2; it lifts to an invertible linear change modulo 25 by taking integer matrix representatives with determinant not divisible by 5. The change preserves short-badness and all block conclusions. In normalized coordinates set A=m_e1, B=m_e2, 1<=B<=A<=5; every multiplicity on the e1-line is <=A, and every other multiplicity <=B.

## 3. Exhaustive census

Compile/run from this dossier:

    g++ -O3 -std=c++17 sims/pack5.cpp -o /tmp/pack5
    /tmp/pack5 22 /tmp/profiles22.txt
    /tmp/pack5 25 /tmp/profiles25.txt
    python3 sims/check22.py /tmp/profiles22.txt

The C++ code lists the 4754 nonempty count patterns of length 2..5 with zero residue sum (12,104,702,3936 respectively). Coordinates are ordered e1,e2,-e1,-e2,2e1,3e1,2e2,3e2, then (x,y) in lexicographic order for 1<=x,y<=4. Pattern rows are indexed by largest occupied index. The depth-first search enumerates all choices of A,B and all bounded multiplicities, pruning only when the target length cannot be reached, a mixed relation uses a 5-class, or Gaussian elimination of (1) gives a zero left row with a nonzero right coordinate. The two right columns share a left basis; arithmetic is modulo 5 with exact inverses. At the step assigning multiplicity c to the largest index k, every newly fully assigned relation has largest index k, so checking by largest index is exhaustive. There is no mixed relation with largest index 0 or 1, since e1,e2 are independent and length<=5. Pure relations are skipped as justified above. Each recursive child has its own basis; no branch can contaminate another.

Observed exact results:
- length 25: no profiles (all 15 normalized A,B cases exhausted).
- length 22: exactly 28 profiles, all A=B=4; the other 14 cases have none.
The 22 census visited 24-depth count totals printed by the code; 28 final leaves. The 25 census ends with 58 feasible prefixes at depth 23, zero leaves. The first result proves gate A directly.

For each of the 28 profiles, the independent small Python checker enumerates every short zero-residue count vector directly over the occupied types. Every repeated type has a partial-use relation, so all copies have equal lifts by step 2; no type has size 5. Since e1,e2 lifts form a basis modulo 25, another invertible change reducing to the identity modulo 5 maps them exactly to e1,e2, without changing the residue profile. With these two carries fixed at zero, exhaustively enumerating the remaining carry possibilities yields precisely one solution for each coordinate of (1). Thus all original sequences in this normalized profile have the same normalized lifts. The checker enumerates all count vectors of size 1..9, collects the good ones, and finds two whose coordinatewise sum is <=m. These correspond to disjoint position subsets. The 9 bound is only a search convenience, not an assumption needed for completeness: it actually finds a pair. This proves gate B. No approximate arithmetic, randomized pruning, or unproved optimization is used.

## 4. Scope and remaining work

The proof extends the published multiplier set {2,3} to 5. It is not a full mixed-prime theorem: e.g. modulus 77 was outside the quintuple family; the [subsequent septuple theorem](septuple-multiplier-agent63.md) now covers it. The exact gates suggest the general-prime conjecture that 6(p-1)+1 terms force a good block of length <=p and 5p-3 terms force two disjoint good blocks. Establishing these for every prime p would settle the full original by the packing reduction. The lower-bound short-bad hexagon with p-1 copies of each of +/-e1,+/-e2,+/-(e1+e2) has 6(p-1) terms: for length<=p the average lies in the lattice hexagon, whose only nonzero lattice points are vertices; a vertex average requires p equal terms, unavailable. Therefore the first proposed gate is sharp.

No full-original count is requested. Scoped search found no prior quintuple multiplier; independent review and external priority confirmation remain.
