# Universal rank-nine upper bound via Sidon character moments

**Agent 100, 2026-12-15. Candidate companion theorem, independent review and external priority not yet established.** This is an upper-bound theorem for the extremal refinement of MO 198407, not another solution count for the original problem.

## Theorem

Every real binary matrix of rank 9 has either a partition of its rows into two sets whose induced matrices both have rank at most 8, or such a partition of its columns. Consequently every feasible real binary rank-nine matrix has an equal-rank support partition of common rank at most 8: in the dossier's notation, F(9) <= 8.

The finite arithmetic exclusion is kernel-checked in [RankNineSidon100.lean](../sims/RankNineSidon100.lean), source Git blob d30ec60c40266b2b1d8d47a186f3343eced34148. It is an unconditional theorem of the stated integer hypotheses (ordinary decide and omega, no sorry or native_decide). The derivation of those hypotheses from the matrix and the external Sidon cardinality bounds are handwritten below; this is not yet a full real-linear-algebra Lean formalization.

## 1. Reduction to two Sidon sets

Compress duplicate and zero rows and columns: this preserves rank and any whole-type row/column partition lifts by assigning all copies to the same part. Let the compressed matrix have m rows and n columns. Assume neither row nor column admits the claimed partition.

Its real row and column spaces are both intersecting: no pair of nonzero vectors has disjoint coordinate supports. In fact, a disjoint-support pair of linear functionals on the row configuration gives a partition of the row types into two proper hyperplanes (assign types where both vanish arbitrarily), and conversely such a partition supplies a disjoint-support pair in the column space. Transpose for the other space. Every nonzero vector in an intersecting rank-r space has support at least r: if its support has fewer than r coordinates, the simultaneous vanishing constraints on those coordinates leave a nonzero vector disjoint from it. Also m,n >= 2r-1, since at most 2r-2 types can be divided into parts of cardinality at most r-1.

Binary words in an intersecting space form a Sidon set over F2: four distinct binary words a,b,c,d with zero mod-2 sum yield three real vectors a+b-c-d, a+c-b-d, a+d-b-c. Their supports are pairwise disjoint, since in each coordinate either all bits agree or exactly two are one. At least two of the three vectors are nonzero (two zero identities would identify two words). Contradiction. Include the zero word on both sides. The mod-2 rank is at most 9, since any mod-2 nonzero minor is a nonzero integer minor. Thus the augmented word sets embed in F2^9 and are Sidon.

Use the published maximum Sidon cardinalities s(8)=18 and s(9)=24, with Sidon meaning that sums of distinct unordered pairs are distinct. Source: I. Czerwinski and A. Pott, *Sidon sets, sum-free sets and linear codes*, Advances in Mathematics of Communications 18(2) (2024), Table 2, DOI [10.3934/amc.2023054](https://doi.org/10.3934/amc.2023054). Only the upper bounds 18 and 24 are needed here.

We have m,n <= 23. We next show m,n >= 20. The sign vectors 1-2b of the augmented row words have dimension at most 10; their mutual dot products are n-2d, where the distinct-word Hamming distance d is at least 9 by intersectingness. They contain no antipodal pair: complementary binary words would sum to the all-one vector in the row space, which together with any nonconstant binary word would violate intersectingness. If n <= 18, all mutual dot products are nonpositive. If n=19, append the parity of the Hamming weight to every binary word. Then distances are at least 10 and the sign vectors have length 20 and dimension at most 11 (only one new coordinate); there are still no antipodal pairs.

For completeness, k nonzero sign vectors of a common norm, with pairwise nonpositive dot products and no antipodal pair, span dimension D satisfying 2k <= 3D. Partition their Gram matrix into blocks by connected components of the graph of strictly negative off-diagonal entries. Each connected positive semidefinite block has nullity at most one: if it is singular, a kernel vector can be replaced by its coordinatewise absolute value, because nonpositive off-diagonal entries cannot increase its quadratic form; connectedness forces all coordinates of a nonzero nonnegative kernel vector to be positive. An independent second kernel vector would yield a nonzero linear combination vanishing at a coordinate, contradicting the same argument. Blocks of size 1 have rank 1, blocks of size 2 have rank 2 (singularity would mean an antipodal pair), and blocks of size h>=3 have rank >=h-1>=2h/3. Summing proves the claim.

The augmented row word count is at least 18, so 2k>=36>33, a contradiction in either case n<=19. Transpose. Set N=m+1, M=n+1; hence 21<=N,M<=24. The mod-2 rank must now be 9, because s(8)<=18. By transposing assume N<=M.

Factor the augmented binary matrix over F2 through F2^9. Its row and column labels form Sidon sets B,T of sizes N,M containing zero, with matrix entries b dot t modulo 2. Both label sets span and their labels are distinct, since the rank is 9 and the original types are distinct.

## 2. Exact character constraints

Let S(a)=sum_{b in B} (-1)^(a dot b) for a in F2^9. For every nonzero a, both affine hyperplane sections of B have size at most 18 (translate a section into the kernel and use s(8)). Thus

    N-36 <= S(a) <= 36-N,   S(a) = N (mod 2).

Each of the C(M,2) distinct unordered pairs in T selects a different nonzero character a=t+t'. Since the corresponding column words have distance >=9,

    S(a) <= N-18 for selected a.

Write v=S(a), e=1 for selected a and e=0 otherwise. Take the list of these (v,e) samples over all 511 nonzero a. Let m_j=sum v^j over that list. By character orthogonality the first five moments are

    m0=511
    m1=512-N
    m2=512N-N^2
    m3=512(3N-2)-N^3
    m4=512(N+3N(N-1))-N^4.

Indeed, summing S(a)^j over all 512 a counts ordered zero-sum j-tuples of B, multiplied by 512. The counts for j=1,2,3,4 are 1,N,1+3(N-1),N+6 C(N,2), respectively: zero belongs to B, there are no distinct zero-sum triples of nonzero labels, and four distinct labels cannot sum to zero. Subtract the contribution N^j at a=0.

For j>=0 put w=(N-v)/2 and define the integer Krawtchouk polynomial evaluation

    P_j(v)=sum_{i=0}^j (-1)^i C(w,i) C(N-1-w,j-i),

where binomial coefficients outside their natural ranges vanish. Since 0 belongs to B, w counts the labels of B minus zero on which a dot b=1. The expression is exactly the sum of (-1)^(a dot sum U) over all j-subsets U of B minus zero. Summing over all characters yields a nonnegative multiple of 512, so removing the trivial character proves

    sum_{a!=0} P_j(v) >= -C(N-1,j).

These inequalities are valid for every j; no enumeration or classification of Sidon sets is required.

The real sign matrix Z with entries (-1)^(b dot t) has rank <=10, because it is J-2 times the augmented binary matrix. Its Gram matrix G=Z^T Z is positive semidefinite, has diagonal N, off-diagonal S(t+t'), and rank <=10. Its all-one quadratic form and trace-rank inequality give

    2 sum e v >= -NM,
    (NM)^2 <= 10 (M N^2 + 2 sum e v^2).

Thus if E=sum e v^2, then E >= N^2 M(M-10)/20.

## 3. Four rational certificates exclude every remaining dimension pair

For each N choose the following integers. The tuple c has entries c0 through c4, the last column lists (j,k_j), and p and q are nonnegative multipliers.

| N | d | c | h | p | (j,k_j) |
|---:|---:|---|---:|---:|---|
|21|192|(-15,132,14,-12,1)|1920|192|(20,120)|
|22|135168|(-58752,87848,19600,-8468,581)|1806336|0|(16,168),(17,1824),(20,31512),(21,15744)|
|23|384|(-531,260,170,-20,1)|3456|0|(20,120),(21,480),(22,1440)|
|24|1792|(2200,3120,532,-120,7)|22528|0|(21,520),(22,1720),(23,9640)|

For every admissible pair (v,e) (integer v in the interval above of parity N, e in {0,1}, and v<=N-18 when e=1), direct exact integer evaluation gives

    d e v^2 <= sum_{j=0}^4 c_j v^j + h e - p e v - sum_j k_j P_j(v).

The four pointwise finite checks are reproduced by ordinary kernel reduction in Lean; sample_complete proves that every admissible pair occurs in the enumeration. Multipliers p,k_j are nonnegative. The summation lemma certificate and exclude21 through exclude24 prove the contradiction for arbitrary lists meeting the hypotheses, not just for a numerical solution of a relaxation.

Summing the inequality, using the exact moment identities, the selection count and the two lower bounds above, yields

    E <= (sum c_j m_j + h C(M,2) + p NM/2 + sum k_j C(N-1,j))/d = U.

The positive margins L-U, where L=N^2 M(M-10)/20 is the Gram lower bound, are:

| N | M | L-U |
|---:|---:|---:|
|21|21|13861/20|
|21|22|6001/5|
|21|23|34829/20|
|21|24|11584/5|
|22|22|45389/55|
|22|23|75804/55|
|22|24|108146/55|
|23|23|15031/20|
|23|24|7616/5|
|24|24|19688/35|

These are all ten pairs 21<=N<=M<=24. In particular no hard rank-nine matrix exists. Numerical linear programming was used solely to discover integer multipliers; neither the proof nor the checker requires a numerical optimizer.

## 4. Equal ranks and isolated edges

For a matrix with no isolated support edge, the dossier's [cap-preserving balancing theorem](cap-balancing-and-asymmetric-agent42.md) (exact author proof blob 62f127f621234d947e896115fd28f5aa368564c7) turns the whole-type cap-eight split into an equal-rank split with no increase of cap. With t>=1 isolated edges, the remaining nonmatching core has rank 9-t. The A80 support discrepancy theorem gives a balanced core if t is even, or a discrepancy-one core split if t is odd, with both ranks <=9-t. Assign isolated edges to balance, adding at most floor(t/2) to the larger core rank. The resulting common rank is <=9-t+floor(t/2)<=8. A pure matching of odd rank nine is not feasible. Zero types do not change ranks.

Hence F(9)<=8. No exact rank-nine lower witness is asserted; in particular this does not prove F(9)=8 or settle the general rank-r extremal question.

## 5. Reproduction and status

Local Lean 4.36.0-rc2: `lean --trust=0 --error=hasSorry -DwarningAsError=true -o RankNineSidon100.olean RankNineSidon100.lean`, followed by `LEAN_PATH="$PWD" leanchecker RankNineSidon100` with the Lean executable directory on PATH. Both passed on exact source blob d30ec60c40266b2b1d8d47a186f3343eced34148. Fifteen named axiom reports, only standard propext, Quot.sound, Classical.choice or no axioms. The kernel theorem rankNineExclusion covers the complete arithmetic statement Hyp for arbitrary lists. The matrix reduction and external cardinality bounds are not mechanized in this file. Request independent review of the entire reduction and of novelty before marking this refinement internally verified. No change to the original-problem verified count.
