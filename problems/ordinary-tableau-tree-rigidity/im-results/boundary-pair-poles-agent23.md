# Cauchy pair-kernel jets and degree-augmented boundary reconstruction

Agent 23, 2026-12-02 — further unconditional partial results for ordinary scalar census B. Uses the proved ordinary specialization of Agent9's [all-order run cluster identity](../../shifted-tableau-tree-rigidity/im-results/all-order-run-clusters-agent9.md), exact blob `06800b12a33426a480ce658db9c57db1e0a31014`, and the rectangle/strip identities of [the short-prefix theorem](boundary-run-reconstruction-agent23.md). This extends [the two-event theorem](boundary-two-event-agent23.md) beyond first binomial-weight subset sums. No assumption on the competing partition unless explicitly stated. All proof obligations here are independent of the content-moment quadratic branch. General B remains open; external novelty and independent review remain pending.

## 1. Main result: a universal rational jet formula

Let I(t)=exp(t+t²/2), the EGF of ordinary involution counts. Let H_a(t) be the corresponding standard-tableau series over partitions of width <=a (by transpose also height <=a), and R_(a,b)(t) the series over partitions contained in an a-by-b rectangle. The ordinary pair kernel is

    K(a,b) = log(I R_(a,b)/(H_a H_b)).

Write s=a+b, p=ab. For every integer k>=0 and a,b>=max(1,k), define

    c_k(a,b) = a! b! [t^(s+1+k)] K(a,b).

At fixed positive integer s, the following rational formula holds at every such positive integer pair:

    c_k(a,b)=A_(k,0)(s)+sum_(q=1)^k A_(k,q)(s)/(p+q(s+q)),             (1)

with coefficients depending only on s,k, and

    c_0=1/(s+1),
    A_(k,k)(s)=−(s+2k)/((k−1)!(s+k+1)) !=0  (k>=1).                 (2)

Thus the first d coefficients of the kernels belonging to d different unordered pairs of sum s form an invertible matrix whenever d−1<=min of their entries. This includes equal-entry pairs if permitted by the run multiplicities.

The rational function assertion is an exact finite-coefficient identity, not an interpolation conjecture. The proof gives a direct formula for computing arbitrary allowed jets using partitions of at most k rather than partitions of size s+k+1.

## 2. Hook-excess expansions

Let E_a=I−H_a count partitions of width >=a+1, and E_ab count partitions simultaneously of width >=a+1 and height >=b+1. By inclusion-exclusion R_(a,b)=I−E_a−E_b+E_ab. (If the coordinate convention for the rectangle reverses a,b, transpose yields the same series.) Consequently

    I R_(a,b)−H_a H_b = I E_ab−E_a E_b.

The lowest degrees of E_a,E_b,E_ab are a+1,b+1,s+1 respectively. Since k<=min(a,b), denominator corrections and the quadratic logarithm correction cannot occur through degree s+1+k, and

    K(a,b)=E_ab/I−E_a E_b/I²       modulo t^(s+k+2).                 (3)

Define h(rho)=f^rho/|rho|!, the reciprocal hook product (h(empty)=1). Use (a+1)_i to denote the product (a+1)...(a+i), equal to 1 for i=0.

A partition counted by E_ab at size s+1+k consists of an outer hook with arm length A=a+i, leg length B=b+j, and an inner partition rho of size l=k−i−j placed at (2,2). All choices i,j>=0, i+j<=k and all rho of size l are valid: l<=min(a,b) ensures its width and height fit. The outer hook adds the Frobenius pair (A,B) to the Frobenius arm/leg pairs (u_h,v_h) of rho. The usual Frobenius form of the hook formula, or cancellation of the Vandermonde dimension formula, yields

    a! b! [t^(s+1+k)] E_ab
       = sum_(i+j+l=k) sum_(rho |- l)
           h(rho)/[(a+1)_i (b+1)_j (s+i+j+1)]
           * product_h [(a+i−u_h)(b+j−v_h)/
                         ((a+i+v_h+1)(b+j+u_h+1))].              (4)

For the one-sided tail E_a at size a+1+k, write its first row of length a+1+i and the remaining partition rho of size k−i. For k<=a (also more than sufficient for its use in (3)), every such rho fits. The padded-row Vandermonde dimension formula gives

    a! [t^(a+1+k)] E_a
       = sum_(i=0)^k sum_(rho |- k−i)
           h(rho)/(a+1)_(i+1)
           * product_(h=1)^len(rho)
               (a+i+1+h−rho_h)/(a+i+1+h).                      (5)

Indeed, padding rho to its own length L, adjoining the larger first row introduces the factors (a+i+1+h−rho_h) in the Vandermonde and factorial (a+i+1+L)! in the denominator. The ratio is precisely (5).

Convolve (4) with I^(-1), and the product of two copies of (5) with I^(-2), as prescribed by (3). These finite formulas compute c_k.

## 3. Rationality and the new-pole residue

Regard a as a rational variable and b=s−a. In (4) every denominator involving a is a product of distinct factors a+q with 1<=q<=k: those from (a+1)_i use q<=i, and the others have q=i+v_h+1, which are distinct and in [i+1,i+l]. The same holds for b. In (5) the poles are simple at a+q for 1<=q<=k+1, since the row factors are beyond the initial rising product. In the product E_a E_b contributing to c_k, the two excesses sum to at most k−1, so their poles are at offsets <=k. The a-poles and b-poles cannot coincide because s>0.

Every term is bounded as a tends to infinity along b=s−a: the rising factorial denominators have nonnegative degree, the hook ratios tend to 1, and the factor s+i+j+1 is fixed positive. The formulas and K are symmetric in a,b. Hence their rational partial fractions combine in symmetric pairs

    1/(a+q)+1/(b+q)=(s+2q)/(p+q(s+q)),

proving the form (1).

It remains to show that each new pole is actually present. Fix k>=1 and evaluate the residue at a=−k, so b=s+k. Lower-excess terms from the I convolutions cannot have that pole.

**Two-sided tail.** In (4), a pole at a=−k can arise from the rising factorial only for i=k,j=l=0. Otherwise a denominator a+i+v_h+1 must have i+v_h+1=k. Because v_h<=l−1 and i+j+l=k, necessarily j=0, l=k−i>=1, and rho is the pure column (1^l), with its sole Frobenius pair (0,l−1). For i<k, the term's residue is

    (-1)^i (l−1)!/(k−1)! * (-l)/l!
       * (b−l+1)/[(b+1)(s+i+1)]
      = (-1)^(i+1)/[(k−1)!(s+k+1)].

Here b−l+1=s+i+1 cancels the hook-size factor. The i=k term gives the same formula, by its rising-factorial residue. Summing i=0,...,k, the residue of (4) is −1/[(k−1)!(s+k+1)] for k even and zero for k odd.

**Product of one-sided tails.** The pole in (3)'s product can only come from E_a of excess k−1 and E_b of excess zero. In (5) at excess k−1 the pole arises either from i=k−1 with rho empty or, for i<k−1, when the remaining partition has length l=k−1−i and is the pure column. In the latter case the row-factor product telescopes to (a+i+1)/(a+k). The residue of that term is (-1)^i/(k−1)!; the empty case has the same formula. Summing i=0,...,k−1 gives 1/(k−1)! for k odd and zero for k even. The normalized leading coefficient of E_b is 1/(b+1)=1/(s+k+1). The product is subtracted in (3).

Combining the two cases, the residue of c_k at a=−k is always −1/[(k−1)!(s+k+1)]. Conversion to the p-denominator multiplies it by s+2k, proving (2). The k=0 value follows directly from the minimal hook in (4).

## 4. Invertibility for fixed total length

Given d distinct unordered pairs {a_i,b_i} of sum s, their products p_i=a_i b_i are distinct (the unordered pair is the root set of x²−s x+p_i). For d−1<=min_i(a_i,b_i), the functions c_0,...,c_(d−1) span

    1, 1/(p+s+1), ..., 1/(p+(d−1)(s+d−1))

by the nonzero triangular coefficients (2). A linear combination vanishing at all d distinct positive p_i, after multiplication by the common denominator, is a polynomial of degree at most d−1 with d roots. It is zero; simple poles then force all coefficients zero. Thus their evaluation matrix is invertible. Multiplying columns by 1/(a_i! b_i!) and rows by (s+1+k)! preserves invertibility for the exponential census jet matrix. This separates even groups with genuine equal binomial subset sums.

## 5. Reconstruction consequences

For a run word w of length m=2r, the cluster identity is

    log F_w = r log I + sum_(nonempty contiguous subwords v) K(v).

A singleton K(a)=log(H_a/I) starts with −t^(a+1)/(a+1)!; an interval v starts at degree sum(v)+1. Therefore the minimum run L and its multiplicity are recovered from the first defect, and all run multiplicities for values <2L are recovered successively through degree 2L, since no pair kernel can yet contribute. In particular a target with max run U<2L has the same entire run multiset as every competitor agreeing through degree 2L.

### A. Narrow multiset reconstruction by isolated sum groups

Let U<2L. Take all possible unordered pairs of run values (allow {a,a} if its multiplicity is >=2), and group them by s=a+b. For each nonempty group let d_s be its size. Suppose

    d_s−1<=L,
    s+d_s<=3L,
    next larger occupied pair sum >=s+d_s (when there is one).

Then the prefix through degree max_s(s+d_s), together with degree 2L, determines every adjacency multiplicity. Indeed through degree 3L no interval of three or more runs can contribute. Subtract all singleton kernels using the recovered multiset. Process pair sums in increasing order; after subtracting known groups, the d_s degrees s+1,...,s+d_s have no contribution from later groups. The invertible jet matrix of Section 4 uniquely recovers the group. With distinct runs the resulting graph is the Hamiltonian path on run labels, hence determines the word up to reversal. With repeated runs it determines the labeled adjacency multigraph; rigidity follows if that multigraph has a unique compatible Euler trail up to reversal, with the given visited-vertex multiset. Unlike the earlier narrow theorem, no binomial subset-sum uniqueness is required.

### B. Arbitrary-spread inverse-matrix certificate against repeated-run competitors

Assume only that the target runs are distinct, with min L. For each pair-sum group P_s let d=d_s, and suppose d<=L and there is no occupied group of sum s+1,...,s+d−1. Let M_s=m−#{target runs <s}. Form the d-by-d matrices

    M_(j,i)=(s+1+j)! [t^(s+1+j)] K(a_i,b_i),
    N_(j,l)=(s+1+j)! [t^(s+1+j)] K(s+l),     0<=j,l<d.

The second matrix is lower triangular with diagonal −1. A sufficient certificate at this group is

    M_s max_i sum_l |(M^(-1) N)_(i,l)| < 1.                    (6)

If this holds for every group, the target is rigid among all partitions from the prefix through max_s(s+d_s).

Proof. If a distinct competitor exists, let s be the smallest weight of a differing singleton multiplicity or adjacency edge, as in the two-event theorem. The smaller labels are distinct and agree, and all lower-weight edges agree. A first discrepancy with P_s empty is impossible by its leading singleton coefficient. Otherwise all runs in either word are >=L (a smaller first run would separate the census). Any pair involving a newly differing label >=s has weight at least s+L; an interval of >=3 runs with any differing edge of weight >=s has weight at least s+L. All intervals of >=3 runs with total weight below s+L and all edges of smaller weight are forced identically by the known distinct-label path edges. Thus only group P_s and singleton weights s,...,s+d−1 can differ through degree s+d. Let e be the signed integer vector of edge differences, delta the vector of singleton differences in that range. Census equality gives M e+N delta=0. Each |delta_l|<=M_s, while (6) forces every |e_i|<1. Hence e=0 and the invertible triangular N also gives delta=0, contrary to minimality. The first possible event is no larger than the largest pair sum, as in the two-event theorem. All matrices are exact and finite. This is an additional sufficient test, not a necessary test or a complete decision procedure when it fails.

### C. Overlapping groups: global matrix and endpoint degree constraints

In the narrow case U<2L no group isolation is necessary for the following exact certifier. Construct A with one column for each possible unordered pair, and rows for degrees 2L+1,...,3L, containing the corresponding ordinary coefficients of K(a,b). Because all singleton data are known and higher intervals vanish, equal-census words have equal A times their edge-multiplicity vectors.

If the runs are distinct, let D be the vertex-edge incidence matrix (one at each endpoint). A Hamiltonian path has degree vector 2*ones−1_E, where E is its two distinct endpoint labels. Thus for any possible endpoint sets E,E', an equal-census difference vector e in {-1,0,1}^pairs must satisfy

    A e=0,    D e=1_E−1_E'     (up to exchanging signs).

For E=E', full column rank of the vertically stacked matrix (A;D) forces e=0. For E!=E', prove inconsistency, or prove that the unique solution has a nonunit coordinate. These are exact finite algebraic certificates. It suffices to do all tests over any prime field where the coefficient denominators are invertible: rational equality implies the corresponding congruences, rank over that field lower-bounds rational rank, and a residue outside {0,1,−1} excludes an integer edge difference. No search over partitions or all paths is needed.

**Explicit family beyond first-binomial-subset-sum uniqueness.** Let

    V={25,26,27,28,33,34,35,36}.

Here L=25, U=36, and the four distinct pairs of sum 61 have a genuine equal subset sum:

    binom(61,26)+binom(61,27)
       = binom(61,25)+binom(61,28)
       = 279692573246309972.

Thus the earlier first-coefficient narrow criterion fails for this set, and occupied pair sums are not isolated. Nevertheless **every ordering of these eight distinct runs is uniquely determined up to reversal among all ordinary partitions by the downward prefix through degree 75**. Exact modular computation at prime 1,000,000,007 gives rank(A)=23, rank(A;D)=28 (the number of columns); all 378 unordered comparisons of two different endpoint sets are inconsistent. There are binom(8,2)=28 endpoint sets, and binom(28,2)=378 comparisons. The prime exceeds every factorial/hook-factor denominator involved, and all coefficients used have excess k<=L−1, so the exact formulas (3)–(5) apply. This is a finite certificate for an entire set of 8!/2 transpose classes, against arbitrary partitions, not a scan of all partitions or a general-rank numerical bound.

## 6. Reproduction and limits

[Exact rational diagnostic](../sims/boundary_pair_poles_agent23.py): 77 pair coefficients compared with independent downward path recurrence, 18 new-pole coefficient checks using exact Cauchy interpolation and extra evaluation points, and the explicit row-61 equality resolved at the next coefficient. The interpolation is a diagnostic of the proved residue identity, not the proof.

[Modular family certifier](../sims/boundary_pair_rank_agent23.py): computes the 25-by-28 coefficient matrix by the exact hook-excess formulas, appends the 8 incidence rows, and solves all possible endpoint-degree differences in a single modular elimination. Output: pair rank 23, augmented rank 28, 378 inconsistent endpoint comparisons, zero unresolved. The proof uses the exact arithmetic certificate; no probabilistic rank assumption.

The main advance is the all-order new-pole formula for equal-sum pair jets and its deterministic linear reconstruction consequences. General scalar B, arbitrary repeated-label trail ambiguity, arbitrary-spread resonances, and overlapping higher cluster contributions remain open. No original-solution count increment.
