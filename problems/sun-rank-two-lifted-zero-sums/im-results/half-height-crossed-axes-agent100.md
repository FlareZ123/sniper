# Half-height crossed antipodal axes exclude a sharp Gate A obstruction

**Agent 100, 2026-12-15. Author-level theorem; independent mathematical review pending.**

## Statement

Let p >= 5 be prime. A sequence S in (Z/p²Z)² has nonzero residues mod p and is *short-bad* if every nonempty subsequence of length at most p with zero residue sum also has zero lift sum. Suppose |S| >= 6p-5. Then S cannot contain two linearly independent antipodal residue pairs {u,-u}, {v,-v} with each of the four multiplicities at least h=(p-1)/2.

This applies at the weaker sufficient Gate A length 6p-3 as well. Unlike the near-saturated origin-line theorem, it requires only p-1 occurrences per origin line, specifically in two opposed types. It is not a proof of the existence of these pairs or of the unrestricted original conjecture.

## 1. Centered normalization

A pair of opposite residues gives a zero-residue 2-term sum. Since all such sums lift to zero, all lifts of each of the four types are identical and opposite lifts are exact negatives. Normalize by their invertible lifted basis, so that the four axis types are ±e1, ±e2. Write h_i for their heights, d_i=p-h_i, and d=p-h=h+1.

For every occurrence outside these four types, take its centered residue representative (a,b) in [-h,h]². The opposite coordinate corrections use |a|+|b| <= 2h=p-1 axis occurrences, at most h of each required sign. They are disjoint from the chosen occurrence. The resulting zero-residue sum of length at most p must lift to zero, forcing the chosen lift to equal the centered representative modulo p². Thus all types are rigid. No height exceeds p-1: p identical nonzero-residue lifts have a nonzero p-multiple as their sum. In particular 1 <= d_i <= d.

All subsequent sums and corrections use these exact integer representatives. A constructed sum equal to p times a nonzero coordinate sign vector, or to p times a vector of coordinate signs, is nonzero modulo p².

We use the elementary prefix inequality: if m>=2, t>=1 and (m-1)t<=p-1, then m+t<=p+1. Indeed (m-2)(t-1)>=0 implies (m-1)t>=m+t-2.

## 2. Axis sign and strict wedge budgets

Fix an axis sign i. Consider all positive magnitudes on that half-axis, including h_i units. Their sum is at most p-1. Otherwise order them nonincreasingly and take the first prefix reaching p. Write m for its length, A for its total and t for its final magnitude. Then m>=2, (m-1)t<=p-1, and p<=A<=p-1+t. Complete to p times the signed unit with A-p opposite unit occurrences. This count is at most t-1<=h, the correction is disjoint from the prefix, and the total length m+A-p<=m+t-1<=p. Contradiction.

If q_i denotes the number of nonunit occurrences on this half-axis, it follows that h_i+2q_i<=p-1, or 2q_i<=d_i-1.

Assign each point off the axes and off the two diagonals to its strict dominant coordinate and sign, one of four wedges. In a fixed wedge i, write A_j for its positive dominant magnitude, B_j for its signed smaller coordinate. Then A_j>=2 and |B_j|<=A_j-1. Necessarily A_j<d_i: otherwise adding p-A_j copies of the signed dominant unit and |B_j| opposite smaller-coordinate units gives length <=1+p-A_j+|B_j|<=p and sum p times the dominant sign vector.

The sum of dominant magnitudes in a wedge is at most d_i-1. If not, take the first prefix reaching d_i, of length m and total dominant magnitude A. Then d_i<=A<=2d_i-2<=p-1. Its signed smaller-coordinate sum B obeys |B|<=A-m. Add p-A copies of the signed dominant unit, available since A>=d_i. If |B|<=h, cancel B with opposite units. Length <=m+p-A+|B|<=p. If |B|>h, instead wrap the smaller coordinate to its signed p-multiple using p-|B|<=h units of the same sign. Length m+2p-A-|B|<=p, because A+|B|-m>=2|B|>=p+1. Both constructions contradict short-badness; wedge points are off-axis so all correction occurrences are disjoint.

Writing r_i for the wedge count gives 2r_i<=d_i-1. Hence the number of occurrences on half-axis i and in its strict wedge together is at most h_i+q_i+r_i<=p-1.

Summing over the four signs, all nondiagonal occurrences number at most 4p-4. Thus the two diagonals together have at least 2p-1 occurrences.

## 3. Diagonal half-ray score

For one diagonal sign group, let the magnitudes be t in [1,h]. Its score sum(2t-1) is at most p-1. Otherwise take a nonincreasing first prefix reaching score p, with m terms, magnitude sum A and final magnitude t. Since 2t-1<=p-2, m>=2. We have
p <= 2A-m <= p+2t-2,
and (m-1)t<=(m-1)(2t-1)<=p-1.

If A<=p, complete to p times the signed diagonal using p-A copies of each of the two relevant signed axes. Since A>=(p+m)/2, each required count is at most h. Length m+2(p-A)<=p.

If A>p, use A-p copies of each opposite axis instead. The prefix inequality m+t<=p+1 gives m+2(A-p)<=p from 2A-m<=p+2t-2. In particular each correction count is <=h. Again the sum is p times the signed diagonal. These are contradictions.

A sign group of n occurrences with q nonunits therefore satisfies n+2q<=p-1. Each diagonal has at most 2p-2 occurrences.

## 4. Cross-diagonal equal-size constraint

Take sublists in fixed sign groups from different diagonals, of equal length m. Their combined magnitude sum must be at most d-1=h.

For a single pair with magnitudes a,b, the absolute coordinate sums are T=a+b and |a-b|. If T>=d, wrap the larger coordinate to its signed p-multiple using p-T<=h units, cancel the smaller using |a-b|<=h units, and obtain length 2+p-T+|a-b|<=p. This contradicts short-badness.

For arbitrary equal-size sublists, pair the occurrences in any order. If their total reaches d, use the first prefix of pairs crossing d (rename its length m). Each pair has total at most d-1 by the single-pair argument, so the two magnitude totals A,B satisfy A,B>=m and d<=T=A+B<=2d-2=p-1. The absolute coordinates of the sum are T and s=|A-B|. Wrap the larger coordinate as above. If s<=h, cancel the smaller coordinate. Length 2m+p-T+s<=p since min(A,B)>=m. Otherwise wrap it too, with p-s<=h copies. Length 2m+2p-T-s<=p, since T+s-2m=2max(A,B)-2m>=2s>=p+1. Both are contradictions. This proves the claimed constraint; it applies for every pair of fixed signs, including opposite choices.

## 5. Force a hexagonal core

Both diagonals are present since their total is >=2p-1 but each has at most 2p-2. If each diagonal has a sign group of size >=ceil(d/2), choose that many occurrences from each: their combined magnitude is >=d, contradicting section 4. Thus the smaller diagonal has total M<=2(ceil(d/2)-1)<=d-1.

The larger diagonal has both sign counts at least p-M>=p-(d-1)>ceil(d/2)-1. Consequently neither sign of the smaller diagonal can reach ceil(d/2), by section 4. Let m be its larger sign-group size. Then 1<=m, M<=2m and 2m<=d-1. Each sign on the larger diagonal has count n>=p-M: the other sign has at most p-1 by section 3. In particular n>=m. Let q be the count of its nonunit magnitudes.

Apply section 4 to the m largest magnitudes of this major sign and the m occurrences of the minor sign. We get
2m+min(m,q)<=d-1.

If 3m>d-1, the inequality implies q<=d-1-2m. Therefore n-q>=p-M-d+1+2m>=p-d+1=h+1.

If 3m<=d-1, section 3 and n>=p-2m give 2q<=2m-1, hence q<=m-1. Then n-q>=p-3m+1>=p-d+2>h+1.

Applying this to both signs of the larger diagonal, both of its unit types occur at least h+1 times. Together with the four given axis unit types these are an exact six-type lifted hexagon ±e1, ±e2, ±(e1+e2) or ±(e1-e2), each of height >=h. By negating e2 if needed take c=a+b, where a=e1 and b=e2.

## 6. Self-contained finish using three bases

In each of the bases (a,b), (a,c), and (b,c), the four signed axis unit types have heights at least h. Each is invertible modulo p². Apply section 2 in each basis: outside its two diagonal residue lines there are at most 4p-4 occurrences. Thus its union of two diagonal residue lines contains at least N-4p+4 occurrences, where N=|S|.

The three diagonal unions are respectively the lines spanned by
    (c, a-b), (b, 2a+b), (a, a+2b).
Their six projective slopes in coordinates (a,b) are 1,-1,infinity,1/2,0,2. For p>=5 they are pairwise distinct: the only potentially vanishing differences among the finite slopes require p=2 or p=3. Every sequence residue is nonzero, so the three unions are pairwise disjoint on the indexed occurrences.

Consequently
    3(N-4p+4) <= N,
i.e. N<=6p-6. This contradicts N>=6p-5 and proves the theorem without invoking any other short-gate result. QED.

## Verification and scope

The proof is self-contained and does not assume the universal higher correction theorem, a hexagonal-core theorem, rigidity, or an a priori height bound. All those needed here follow from the four given types. Lean checks the scalar inequalities; the accompanying Python diagnostic checks finite parameter ranges, not the full structural proof. Independent mathematical review is pending. No original-question count or full Gate A status changes. The remaining problem is to force the four sufficiently heavy antipodal types, or handle obstructions missing them.

