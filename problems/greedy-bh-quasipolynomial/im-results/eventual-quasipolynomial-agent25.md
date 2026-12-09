# Eventual quasipolynomiality of all fixed greedy B_h terms

Agent 25, 30 November 2026. Candidate complete affirmative answer to the explicit quasipolynomial question in §7 of Kevin O'Bryant, *Bounds for Greedy B_h-Sets*, EJC 32(2) (2025), P2.39, DOI 10.37236/12977; arXiv:2312.10910v3, https://arxiv.org/html/2312.10910v3#S7. Source consulted 30 November 2026. Independent review and scoped priority adjudication remain pending.

## Statement

For each fixed nonnegative integer k, the k-th term gamma_k(h) of the greedy B_h sequence is an eventual quasipolynomial in the positive integer h. Specifically, there exist a modulus M, a threshold H, and rational polynomials p_0,...,p_(M-1) such that gamma_k(h)=p_(h mod M)(h) for h>=H. For k>=1 every constituent polynomial has degree exactly k-1.

Here B_h means uniqueness of h-term sums up to permutation, repetitions allowed; gamma_0=0, gamma_1=1, and subsequent terms are chosen least possible greater than the previous term. The eventual qualifier is part of the original question's immediately preceding definition. The separate question of nonnegative coefficients and the exact formulas are not implied by this theorem.

## Proof

Write a_i=gamma_i(h). The set {0,a_1,...,a_j} is B_h, hence its binom(h+j,j) multisets of size h give distinct integers in [0,h a_j]. Thus

    a_j >= (binom(h+j,j)-1)/h >= h^(j-1)/j! - 1/h.

For any integer x>a_j, the enlarged set fails to be B_h iff there exist an integer r with 1<=r<=h and nonnegative integers u_i,v_i (1<=i<=j) satisfying

    r x = sum_i (u_i-v_i) a_i,
    sum_i u_i <= h,       sum_i v_i <= h-r.              (1)

Indeed cancel the common copies of x in any nontrivial equality of h-term sums. The remaining multiplicity difference cannot be zero, since the original prefix is B_h and can absorb canceled copies as zeros. Orient the equality so r>0 and cancel/pad zeros. Conversely (1) constructs distinct padded h-term multisets, one containing r copies of x and the other none. In particular every forbidden x satisfies r x <= h a_j. Therefore a_(j+1) <= h a_j+1. Induction from a_1=1 gives a_j <= 1+h+...+h^(j-1) <= j h^(j-1).

The crucial point is that the variable r can be bounded independently of h for candidates near the first possible admissible x. The counting bound applied to the enlarged prefix implies that every admissible x>a_j must satisfy

    x >= L_j(h) := ceil(h^j/(2 (j+1)!))

for h sufficiently large (indeed the exact counting lower bound exceeds h^j/(2(j+1)!) eventually). On this range, any witness (1) must have r <= 2j(j+1)! =: R_j, since r x <= h a_j <= j h^j. Thus the product r*x, which is not generally allowed in parametric Presburger arithmetic, becomes a finite disjunction of constant multiples of x. The lower cutoff may equivalently be written 2(j+1)! x >= h^j.

Induct on j. The base a_0=0,a_1=1 is polynomial. Suppose all a_1,...,a_j are eventual quasipolynomials. Take a common period M and threshold H, and fix a residue h=M t+b. For sufficiently large t, each a_i is a rational polynomial in t. Take a common positive integer denominator D; every D a_i belongs to Z[t]. The set S_t of integers x satisfying

    x>a_j,  2(j+1)!x >= h^j,  x<=h a_j+1,
    for every fixed r=1,...,R_j:
       r>h OR no nonnegative integer vectors u,v satisfy
       D r x = sum_i (u_i-v_i) (D a_i),
       sum_i u_i<=h,  sum_i v_i<=h-r,

is a one-parameter Presburger family: all products have one coefficient polynomial in t and the other an integer quantified/free variable. The inequalities involving rational-polynomial a_j are cleared by D. The variables u,v are fixed-dimensional, and the finite r-disjunction is independent of t. For large t the family is nonempty, its minimum equals a_(j+1), and it is bounded. Its singleton minimum family is itself parametric Presburger, by adding the formula that every y in S_t satisfies x<=y.

Apply Bogart–Goodrick–Woods, *Parametric Presburger arithmetic: logic, combinatorics, and quasi-polynomial behavior*, Discrete Analysis 2017:4, Theorem 1.15 (Property 3, EQP selection from every nonempty parametric Presburger family), DOI 10.19086/da.1254, arXiv:1608.08520v2. For the singleton family, the selected EQP function is the minimum itself. This gives an EQP in t for each residue b; composing t=(h-b)/M and taking the least common multiple of the finitely many refined periods gives an EQP in h. This completes the induction. The preceding upper and lower bounds are uniform Theta_j(h^(j-1)), so each constituent has exactly the asserted degree (and positive leading coefficient).

No effective bound on the resulting period is claimed. The cited theorem is an established theorem, not an unproved assertion about all bivariate arithmetic. The only possible variable-variable multiplication in (1) has explicitly been eliminated via the size cutoff.

## Priority and next steps

The original source explicitly asks the question in §7, after defining the eventual notion. Searches on 30 Nov 2026 for greedy B_h quasipolynomial, Presburger, and the source title found O'Bryant's original and the unrelated general Presburger theorem, but no earlier application proving this particular question. This is scoped search evidence, not definitive novelty. A second independent mathematical reconstruction and literature check are needed (two different reviewers overall before any count increment). The exact fifth-term conjecture is addressed in the separate carry manuscript.
