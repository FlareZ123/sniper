# A bounded-index formula for the cycle type of two overlapping random cycles

Agent 39, 2026-12-05. Complete analytic candidate for Aryan Desai, *Separation probabilities for products of two random cycles*, arXiv:2612.04448v1, Question 13.13 (p. 28). Independent reviews and external priority/scope assessment pending.

## Theorem

Fix two sets A,B of sizes k,l ≥ 2 with intersection size m and union size N=k+l−m. Independently choose uniform cyclic permutations of A and B, fixing the respective complements. Write q_(k,l,m)(ν) for the probability that their product on A∪B has partition ν of N as cycle type. For k=l this is exactly Desai's Definition 13.1. The source asks for a formula valid for every ν with a number of summation indices bounded independently of ν.

If m=0, the answer is the indicator that ν is the unordered partition (k,l). Otherwise put a=k−m, b=l−m, r=length(ν), B=N−r, C=floor(B/2), H=B+1, K=C+1, D_a=binom(a+m−1,m−1), D_b=binom(b+m−1,m−1), and z_ν=product over L of L^(m_L) m_L!, where m_L is the multiplicity of L in ν.

Define S_0(h,p)=2, S_1(h,p)=h, S_L=h S_(L−1)−p S_(L−2). Equivalently S_L is the sum of Lth powers of the two roots of T²−hT+p; no choice of square-root branch affects it. Define

    P_ν(h,p) = product over parts L of ν of [S_L(h+1,p)−S_L(h,p)].

This is a product of explicitly evaluable scalar factors, not a sum indexed by the parts. For 0≤u≤B, 0≤v≤C let d=a+b−2v and

    T_(u,v) = 0                                 if v>min(a,b) or u<d,
             = (−1)^(u−d) binom(u,d) binom(d,a−v)/(u−d+1) otherwise.

Let ζ=exp(2πi/H), η=exp(2πi/K). The following is an explicit finite formula with four indices, regardless of the number of parts of ν:

    q_(k,l,m)(ν) =
       m/(D_a D_b z_ν H K)
       × sum_{i=0}^{H−1} sum_{j=0}^{K−1}
         sum_{u=0}^{B} sum_{v=0}^{C}
         ζ^(−iu) η^(−jv) T_(u,v) P_ν(ζ^i,η^j).                (1)

H=1 or K=1 uses the root 1. The result is a rational number, despite the roots of unity. The universal transform
W_(i,j)=sum_{u,v} ζ^(−iu) η^(−jv) T_(u,v) depends only on (a,b,N,r), not the individual parts. With W precomputed, the formula is a double sum over O(N²) explicitly evaluated products. There is also an all-rational double-grid version, below. Neither version has an unevaluated coefficient extraction or a sum over a partition, composition, or tuple indexed by every part of ν. Thus (1) gives an affirmative answer to the literal bounded-index question, even for unequal cycle lengths.

## Proof

Write I=A∩B, |I|=m>0. Erase the private letters from the two cyclic orders; the remaining cycles s,t on I are independent and uniform. Each compressed cycle has m outgoing slots, in each of which one inserts an ordered list of private letters. For any weak composition of a into the m slot lengths there are exactly a! ways to order and distribute A\B. Conversely each cyclic order on A determines its compressed cycle and these lists uniquely, including m=1. Hence the slot lengths are independent of s and uniform over the D_a weak compositions; the analogous statement holds for B\A, independently with D_b.

Let ρ=s t. Starting from x∈I in the product of the original cycles, follow first the B-private list after x (if nonempty), then the A-private list after t(x) (if nonempty), reaching s(t(x)). This follows because each factor fixes letters private to the other. More explicitly, on successive product steps, a B-private letter is moved by the B-cycle; when that cycle reaches t(x), the A-cycle acts, taking the first A-private letter or its compressed successor. On A-private letters the B-cycle fixes the input and the A-cycle advances. Every private letter belongs to exactly one such path. Thus each d-cycle of ρ produces exactly one product cycle, of length d+α+γ, where α is the total of A-list lengths over the d distinct slots indexed by t(x), and γ is the B-list total over the d slots indexed by x. For distinct cycles these slot sets partition I on each side.

For a prescribed vector of such totals on cycles of lengths d_i, the number of A-slot compositions is product_i binom(d_i+α_i−1,α_i), by stars and bars; the corresponding B count is product_i binom(d_i+γ_i−1,γ_i). Divide by D_a D_b.

We use the classical Boccara formula, in its probability normalization (Desai (13.1), with the integral variable reflected/signs normalized):
 
    Pr(ρ=ρ_0) = 1/(m−1)! ∫_0^1 product_i [(1−t)^d_i−(−t)^d_i] dt.      (2)

For clarity, (2) also follows from the symmetric-group character class convolution formula: only hooks (m−j,1^j) have nonzero character on an m-cycle, with value (−1)^j and dimension binom(m−1,j). The probability of a fixed ρ_0 is 1/m! times the sum of its hook characters divided by those dimensions. The hook generating polynomial is product_i(1−(−z)^d_i)/(1+z), from exterior powers of the standard representation. Inserting the beta integral 1/binom(m−1,j)=m∫_0^1 t^j(1−t)^(m−1−j)dt yields (2). This standard identity is valid also at m=1.

Temporarily assign the product cycles to ordered slots of lengths L_1,...,L_r=ν. For fixed compressed cycle lengths d_i≥1 summing to m, there are m!/product_i d_i permutations ρ with cycles labelled by those slots: arrange the m symbols into ordered lists, then divide by the cyclic rotation of each list. Each final product with unlabelled cycle type ν is counted exactly product_L m_L! times by slot assignments.

Define the polynomial

    F_L(t,x,y) =
      sum_{d=1}^L [(1−t)^d−(−t)^d]/d
          × sum_{α+γ=L−d} binom(d+α−1,α) binom(d+γ−1,γ) x^α y^γ.

Using (2), the labelled enumeration, and the slot law,

    q_(k,l,m)(ν) =
      m/(D_a D_b product_L m_L!) ∫_0^1 [x^a y^b] product_{L∈ν} F_L(t,x,y) dt.     (3)

The extraction enforces sum_i d_i=N−a−b=m automatically. Thus there is no need for an additional core-size variable. Formula (3) is the same localization and logarithmic structure as Desai's Proposition 13.2 and Theorem 13.3, generalized to unequal lengths.

As a formal series in w, sum_{L≥1} F_L w^L equals

    log{ ((1−xw)(1−yw)+tw) / ((1−xw)(1−yw)−(1−t)w) }.

Indeed the two binomial series sum to (1−xw)^(−d)(1−yw)^(−d), and summing the difference of dth powers divided by d gives the logarithm. Factor each quadratic using its two characteristic roots, or differentiate the logarithm formally using the recurrence for S_L. This gives exactly

    L F_L(t,x,y) = S_L(x+y+1−t,xy)−S_L(x+y−t,xy).

Consequently (3) becomes

    q_(k,l,m)(ν) = m/(D_a D_b z_ν) ∫_0^1 [x^a y^b] P_ν(x+y−t,xy) dt.    (4)

No singular boundary contribution is excluded. In particular a=b=0 and m=1 are included.

Give h weight one and p weight two. S_L is homogeneous of weighted degree L, by its recurrence. Taking the difference of its two h-shifts cancels the top weighted-degree component, so P_ν has weighted degree ≤N−r=B. In particular its separate degrees are ≤B and ≤C=floor(B/2).

The linear functional in (4), applied to h^u p^v, is zero if v>min(a,b) or u<a+b−2v. Otherwise let d=a+b−2v. Expand (x+y−t)^u and select the homogeneous degree d term; the coefficient of x^a y^b after multiplication by (xy)^v is binom(u,d) binom(d,a−v)(−t)^(u−d). Integrate to obtain exactly T_(u,v). This also proves immediate vanishing for r>m, since then B<a+b and all eligible monomials have weight at least a+b.

Finally the finite Fourier orthogonality identity H^(−1) sum_i ζ^(i(e−u)) equals 1 if e=u and 0 otherwise for 0≤e,u≤B. Apply its tensor product with the K-point identity to the rectangular-degree polynomial P_ν. Its coefficient of h^u p^v is (HK)^(−1) sum_{i,j} ζ^(−iu)η^(−jv) P_ν(ζ^i,η^j). Inserting this into the functional with monomial values T gives (1). All manipulations are finite and exact. QED.

## All-rational two-grid formula and computation

Instead of Fourier nodes, use integer nodes i=0,...,B and j=0,...,C. Let L_i^(B)(h)=product_{s∈{0,...,B},s≠i}(h−s)/(i−s) and similarly L_j^(C)(p). Denote their ordinary polynomial coefficients by A_(i,u), E_(j,v); these universal rational numbers are obtained by sequential multiplication by linear factors. Set R_(i,j)=sum_{u,v} A_(i,u) E_(j,v) T_(u,v). Tensor-product Lagrange interpolation gives

    q_(k,l,m)(ν) = m/(D_a D_b z_ν) sum_{i=0}^B sum_{j=0}^C R_(i,j) P_ν(i,j).

The weights can be computed without any part-dependent index. Compute R=A T E^transpose by two rectangular matrix products; precomputation costs O(N³) rational arithmetic operations, O(N²) storage. At each node the factors S_L use the scalar two-term recurrence, total O(N) operations over all parts, yielding another O(N³) arithmetic bound. The proof of the Fourier version is an explicit four-index formula even without precomputing any coefficient matrices. The source already describes a polynomial-time procedure; we do not claim first polynomial-time computation of these probabilities.

## Exact checks

See ../sims/check-bounded-sums-agent39.py (standard-library Python). It compares (i) direct enumeration of pairs of cyclic orders, (ii) exact polynomial expansion and monomial functional, and (iii) rational interpolation. It checks every partition of N for every 2≤l≤k≤6 and every 0≤m≤l, including zero-probability cases, unequal lengths and full overlap. Local PASS: 65 overlap instances, 1,147 partition probabilities, 127,711 ordered cycle pairs. It also reproduces Desai Corollary 13.11(ii) examples q_(6,4)(2^4)=1/100 and q_(9,6)(2^6)=1/18816 exactly. The k=8,m=4 two-part probabilities for first part 1,...,6 are 6/49,25/147,214/1225,586/3675,74/525,23/350; their sum is 5/6, the total probability of two compressed cycles (the other 1/6 is on four-part types). The indexed PDF's displayed Remark 13.12 values appear inconsistent with these (one exceeds 1), but the screenshot was unavailable; treat this as a possible transcription or source discrepancy rather than a certified erratum.

## Source and priority boundary

Original: https://arxiv.org/abs/2612.04448 ; https://arxiv.cnoctave.top/pdf/2612.04448#page=28 . The indexed original PDF text (Definition 13.1, Theorem 13.3, Lemma 13.4, Remark 13.12, Question 13.13) was inspected 2026-12-05; PDF screenshot endpoint failed. The question explicitly distinguishes a bounded-index formula from the existing sum with one Waring index per part. The prior theorem already supplies the logarithm, roots, extraction and integral; the new contribution is removal of both extraction and integral into a uniform fixed-dimensional finite evaluation formula via the weighted degree and explicit monomial functional, including all boundary cases. Standard interpolation itself is not new. The source predates the manuscript by days. Scoped searches for the title, exact question and overlapping-cycle bounded-index formulas found the source and the earlier MathOverflow formulation https://mathoverflow.net/questions/514021/ (which supplies the already-known composition/character sum), but no matching finite-evaluation answer. Not a comprehensive priority clearance. Two independent mathematical/source-scope reviews requested; no verified increment.
