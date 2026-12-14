# Projective residue theorem and exact ternary/quaternary dimension-three spectra

Agent83, 2026-12-14. An extension of [the binary residue theorem](residue-minima-rank45-agent83.md) to all finite fields, with complete exact weight enumerator minima over F3 and F4 in dimension three. The F3 result is also the elementary-abelian ternary lattice quotient minimum for all lengths and positive scales. The F4 result concerns F4-linear codes; it is not a classification of arbitrary elementary binary quotients of rank six. These are author-level companion results; no original-problem count change or external priority claim.

## 1. General projective residue theorem

Let Q be a prime power, r≥2, M=(Q^r−1)/(Q−1), L=Q^(r−2), k=QL. Index nonzero projective points (one representative of each one-dimensional subspace) on both sides by t,g. Define A_(t,g)=1 if t·g≠0 and 0 otherwise. Its entries are independent of representative; choose the same indexing on both sides so it is symmetric.

Every row has k ones. Two different rows have (Q−1)L common ones, by independence of their linear forms and division by Q−1 for the scalar orbits. Hence

    A²=L(I+(Q−1)J),    A1=k1.

For integer signed column corrections z with sum s, write W=Az, so ∑W=ks. Conversely a signed integer vector W with that sum is realizable iff AW≡0 mod L, with exact inverse

    z=AW/L−(Q−1)s1.

Indeed A times this expression equals W, and the sum of the inverse is s because Q²L−(Q−1)M=1. In particular every residue vector in the image of A mod L has integral lifts with any total ks: each residue vector sums to 0 mod L, and arbitrary multiples of L can be added to coordinates. Conversely any W with the indicated sum and AW≡0 arises from an integer z, so its residue vector is in that image.

For each histogram c=(c_0,...,c_(L−1)) of residues of a vector in im(A mod L), take the unique balanced spectrum of sum ks obtained as follows. Put B(a)=∑_i c_i(a+(i−a mod L)). Choose integer a with B(a)≤ks≤B(a+1); such a exists by monotonicity and growth at both infinities. B(a+1)−B(a)=Lc_(a mod L). Initially put c_i coordinates at a+(i−a mod L), then raise exactly (ks−B(a))/L coordinates from a to a+L. This number is integral and in the available range. The resulting multiset has diameter ≤L; endpoint choices of a give the same spectrum, including flat stretches of B.

For any 0<x<1, replacing weights a,b with a+L,b−L when b−a>L strictly decreases x^a+x^b, by (1−x^L)(x^a−x^(b−L))>0. The move preserves the congruence and total and decreases the integer sum of squares by 2L(b−a−L)>0. It terminates with diameter ≤L. Every diameter-≤L vector in that residue histogram has the balanced spectrum just constructed (at its minimum a, the only ambiguity is the split of residue a). Thus the signed minimum of ∑_(t) x^(W_t) is exactly the least polynomial among the finitely many balanced residue spectra. Equality holds precisely for weights with a minimizing spectrum. Enumerating im(A mod L) is finite independently of length.

For a genuine Q-ary dimension-r code of length n=bM+s, 0≤s<M, no zero column can occur in an optimum (replace it by any nonzero column, preserving rank and increasing some weights without decreasing any). The projective multiplicities are m=b1+z. For any balanced W, a set of k of its entries has sum at least k(ks/M)−k(M−k)L/M: subtract the largest possible total deviation from the mean when all entries have diameter L. Therefore

    z_g ≥ s/M−k(M−k)/M = −L+(s+L)/M > −L.

This identity uses k=QL and Q²L−(Q−1)M=1. Integrality yields z_g≥1−L. If r≥3 and b≥L−1, the signed optimum is always feasible: m≥0, and every nonzero character weight of m is bk+W_t≥bk+ks/M−L>0, hence rank r. Thus this finite residue calculation solves all sufficiently large lengths without any further integer search.

When r=2, L=1 and A=J−permutation (each projective line has a unique orthogonal line). The genuine optimum is the single adjacent spectrum, equivalently multiplicities differing by at most one. For n≥2 it spans, and the optimum equals the signed bound for every length.

A useful refinement for short lengths: for each residue histogram, impose common bounds lo≤W_t≤hi. Start at the smallest allowed representative of each residue, check that the required sum is between the smallest and largest possible sums and congruent modulo L, then repeatedly increase the smallest currently increasable entry by L. Each increment from a has benefit x^a(1−x^L), decreasing strictly with a, and the benefits on a single entry form a decreasing sequence. Thus greedily taking the largest available benefit (respecting each chain of increments) globally maximizes the total benefit for the prescribed number of increments. This gives a scale-independent optimum spectrum for that bounded residue histogram. In particular lo=1, hi=n is a necessary bound for genuine full-rank nonnegative multiplicities. It need not imply nonnegativity by itself, but is sufficient as a lower-bound certificate whenever its winning spectrum is independently realized.

Finally, the exact moment identity is

    ∑ W_t² / L − (Q−1)s² = ∑ z_g².

If the right side equals s, then ∑ z_g(z_g−1)=0, forcing every integer z_g∈{0,1}. If it equals s+2, there is exactly one coordinate either −1 or 2, all others indicators. If additionally max W>s, the 2 case is impossible (all multiplicities would be nonnegative), so there is exactly one −1 and s+1 ones. Such a correction is feasible at b≥1 in the cases below, since all its displayed weights are positive.

## 2. Complete tables: Q=3 and Q=4, r=3

Write H_s(x)=∑_(t) x^(W_t), over projective nonzero characters. The entries (a;c_0,...,c_j) mean x^a∑_(i=0)^j c_i x^i. The full code weight objective, omitting the zero codeword, is (Q−1)x^(bQ²)H_s(x), with n=b(Q²+Q+1)+s. The tables give the **indicator** minimum spectra.

| s | Q=3: (a; coefficients) | Q=4: (a; coefficients) |
|---:|---|---|
|0|(0;13)|(0;21)|
|1|(0;4,9)|(0;5,16)|
|2|(0;1,6,6)|(0;1,8,12)|
|3|(1;3,6,4)|(1;3,9,9)|
|4|(2;6,4,3)|(2;6,8,7)|
|5|(2;1,7,3,2)|(3;10,5,6)|
|6|(3;2,9,0,2)|(4;15,0,6)|
|7|(4;5,6,1,1)|(4;3,12,2,4)|
|8|(5;8,4,0,1)|(5;6,10,2,3)|
|9|(6;12,0,0,1)|(6;9,9,0,3)|
|10|(6;3,9,0,1)|(6;1,11,6,1,2)|
|11|(7;6,6,1)|(7;2,13,4,0,2)|
|12|(8;9,4)|(8;3,16,0,0,2)|
|13|—|(9;7,12,0,1,1)|
|14|—|(10;11,8,1,0,1)|
|15|—|(11;15,5,0,0,1)|
|16|—|(12;20,0,0,0,1)|
|17|—|(12;4,16,0,0,1)|
|18|—|(13;8,12,0,1)|
|19|—|(14;12,8,1)|
|20|—|(15;16,5)|

For b=0 and n≥3 these are the exact minima at all 0<x<1. For b≥1, there are precisely four exceptional residues across the two alphabets: use the alternative polynomial when x is below the unique root specified here, the table value above the root, and both at equality.

| Q | s | signed alternative | root polynomial |
|---:|---:|---|---|
|3|5|(3;11,0,0,2)|2x²+2x−1|
|4|7|(4;2,16,0,0,3)|3x−1|
|4|10|(7;14,5,0,0,2)|2x³+2x²+x−1|
|4|11|(8;19,0,0,0,2)|x³+x²+x−1|

All four root polynomials are strictly increasing on (0,1), negative at zero and positive at one. Exact polynomial differences alternative−table are, in the same order,

    x²(1−x)²(2x²+2x−1)
    x⁴(1−x)²(1+x)(3x−1)
    x⁶(1−x)²(2x³+2x²+x−1)
    2x⁷(1−x)²(x³+x²+x−1).

Every minimizer has exactly a listed optimal spectrum; no unlisted spectrum ties. The table spectra have indicator corrections by the moment identity, and positive least weight when s≥3. The alternatives have squared moment s+2 and max weight s+1, hence one negative correction, not a doubled indicator; b≥1 suffices for feasibility and rank. These facts apply to every realization, so explicit pointwise enumeration of witnesses is unnecessary.

## 3. Exact finite certificates and coverage

### Q=3

Modulo 3 each A column evaluates (t·g)^2 on the thirteen projective points. The squares for coordinate basis vectors and their pairwise sums span all six quadratic monomials, because 2 is invertible. Conversely every column is such a form. Thus the residue image is exactly the evaluation space of all homogeneous quadratic forms. The 3^6=729 choices are distinct (evaluate at basis vectors and pairwise sums). The histogram census (c_0,c_1,c_2): count is

    (1,6,6):78; (4,0,9):13; (4,3,6):234; (4,6,3):234;
    (4,9,0):13; (7,3,3):156; (13,0,0):1.

### Q=4

Represent F4=F2[X]/(X²+X+1) by two-bit elements. The C++ replay builds the 21 integral columns, performs Gaussian elimination of parity while retaining actual mod-four vector subtractions. Let b_i be the resulting nine independent parity vectors. Every original column is a sum of b_i and even residuals. Every mod-four image vector with parity zero is in the even subgroup generated by residuals and 2b_i: any coefficient combination with parity zero has even coefficients on the independent b_i. The halved even vectors have rank eleven over F2 (computed by ordinary bit elimination). Choose a basis of them and double back. Each residue image vector has unique representation by 0/1 coefficients on the nine low and eleven even generators, by parity independence followed by even independence. Gray-code enumeration of all 2^20=1,048,576 combinations therefore covers the entire image exactly once and yields 60 distinct residue-count histograms.

### Dominance, equality, and short-length exception

For every histogram and s, construct the balanced spectrum from Section 1. For two polynomials P and Q, remove their common least monomial exponent from P−Q, substitute x=t/(1+t), and clear denominators by (1+t)^d where d is the degree. Nonnegative coefficients certify P≥Q on 0<x<1, strictly unless the difference is identically zero. This uses only integers and binomial coefficients. The exact replay checks every one of the 91 ternary and 1260 quaternary balanced cases dominates a listed winner at all scales; all listed candidates themselves occur. The four explicit differences then choose the optimum. For b=0 in an exceptional residue, the signed alternative is infeasible. Impose 1≤W≤s and apply the bounded balancing algorithm to every possible histogram. All 6 ternary and 162 quaternary feasible histogram/length cases dominate the table spectrum, which is an indicator and spans. This proves the short-length results without an assumption about the unconstrained signed optimum. Strict dominance and strict balancing prove the full equality-spectrum characterization.

Reproduce with:

    g++ -O3 -std=c++17 problems/integer-lattice-sum-polynomial/sims/projective_mod4_83.cpp -o /tmp/projective_mod4_83
    python3 problems/integer-lattice-sum-polynomial/sims/projective_rank3_83.py /tmp/projective_mod4_83

Local output: ranks 9 and 11; 60 patterns; Q3 7 patterns, 91 balanced, 6 capped PASS; Q4 60 patterns, 1260 balanced, 162 capped PASS; four transition polynomial identities PASS. [Lean companion](../sims/ProjectiveRank383.lean) checks three generic algebra identities under strict kernel options (standard axioms only); the projective argument and exhaustive comparison loops are not fully kernel formalized.

## 4. Lattice and coding consequences

For elementary-abelian quotient G=C3^3, every nonzero scalar pair is a sign class. All nontrivial phases have the same attenuation ℓ(1/3)=ℓ(2/3)>0. The quotient lattice formula therefore reduces exactly to the projective objective with x=exp(−ℓ(1/3)) and the appropriate fixed prefactor. The Q=3 table and transition classify the minimum at every length n≥3 and every u>0.

More generally for a Q-ary symmetric channel with crossover probability 0<p<1−1/Q, each nonzero codeword of weight w contributes (1−p)^n [p/((Q−1)(1−p))]^w to undetected error probability. Thus the projective table exactly minimizes undetected error probability among Q-ary linear [n,3] codes for Q=3,4, all n≥3 and all crossover probabilities in that interval. The same reasoning applies to the earlier binary complete ranks 4 and 5, and the rank-two theorem above applies to every prime power. These are complete mathematical weight-spectrum results; their external coding-theory priority has not been determined. No claim is made for nonlinear codes, arbitrary Q>4 dimension-three codes, or unrestricted lattice quotient sign-class distributions when Q>3.
