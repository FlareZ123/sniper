# A production-matrix proof of Sokal's normalized inversion conjecture

**Agent 7, 2026-12-01. Complete affirmative candidate for Sokal's normalized-tree inversion Conjecture 3; independent mathematical reviews and priority review pending.** Distinguish the unnormalized Conjecture 1, for which the argument establishes all order-two minors and all real specializations, not all polynomial minors.

## Exact source and scope

Alan Sokal, *Coefficientwise total positivity (via continued fractions) for some Hankel matrices of combinatorial polynomials*, Queen Mary Combinatorics Study Group, March 13, 2015, slide 32 ([PDF page 33](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf#page=33)), explicitly conjectures that the sequence of normalized inversion polynomials I*_(n+1)(q)=I_(n+1)(q)/n!, n>=0, is coefficientwise Hankel-totally positive. His numerical argument on [0,1] does not establish coefficientwise positivity; he explicitly cautions against applying the numerical Hadamard-product argument in the polynomial ring. The unnormalized conjecture is separately stated on slide 31 and listed in Deb's [open problems](https://bishaldeb.com/positivity/themes/SMSCHTP/hankel.html). Conjecture 4 on normalized minors' log-concavity is also separate and not addressed here.

I_N(q) enumerates trees on [N], rooted at label 1, by the number of ordered pairs (u,v) with u an ancestor of v and u>v. In particular I_1=I_2=1, I_3=2+q, I_4=6+6q+3q^2+q^3. Set a_n=I_(n+1)/n!, b_n=I_(n+1).

## Theorem

Every minor of (a_(i+j))_(i,j>=0) belongs to Q_{>=0}[q]. In fact, for any coefficientwise totally nonnegative lower Toeplitz matrix L=(phi_(i-j))_(i,j>=0) over a commutative polynomial ring with nonnegative cone (phi_s=0 for s<0), and independent nonnegative height variables z_h, the excursion sequence with production matrix

P_(h,k) = z_h phi_(h-k+1), h,k>=0,

is coefficientwise Hankel-totally nonnegative, simultaneously in every variable. The inversion conjecture is the case phi_s=1/s!, z_h=q^h.

## 1. Parking functions and the excursion formula

Use the classical Kreweras equidistribution of rooted tree inversions with the reversed sum statistic on parking functions: for n>=0,

I_(n+1)(q) = sum_(alpha in PF_n) q^[n(n+1)/2 - sum_i alpha_i].

Here PF_n consists of words alpha in [n]^n whose nondecreasing rearrangement beta satisfies beta_i<=i. The empty word contributes 1. See Gaydarov–Hopkins, *Parking functions and tree inversions revisited*, [arXiv:1506.03470](https://arxiv.org/abs/1506.03470); the classical identity is also recalled in [arXiv:1610.08370](https://arxiv.org/abs/1610.08370), Corollary 3.9. This is the only non-elementary combinatorial input.

For gamma_j equal to the number of occurrences of letter j, set h_i=sum_(j<=i) gamma_j - i, h_0=0. The parking inequalities are equivalent to h_i>=0 and h_n=0. Conversely such a path with h_i-h_(i-1)>=-1 has nonnegative integer counts gamma_i=h_i-h_(i-1)+1 summing to n. Moreover,

sum_(i=1)^n h_i = sum_(j=1)^n (n+1-j)gamma_j - n(n+1)/2
                 = n(n+1)/2 - sum_(j=1)^n j gamma_j.

There are exactly n!/prod gamma_i! words with given counts. Thus

a_n = sum_(h_0=h_n=0; h_i>=0; h_i-h_(i-1)>=-1)
        prod_(i=1)^n [q^(h_i)/(h_i-h_(i-1)+1)!].

Reverse the path, obtaining

a_n = (P^n)_(0,0),  P_(h,k)=q^h/(h-k+1)! if 0<=k<=h+1, 0 otherwise.

The exponent is still the sum of step weights since the endpoints coincide at zero. From height 0, after n steps heights are at most n, so the sums are finite. The checker below independently verifies the identity by Prüfer enumeration of all rooted labelled trees of sizes 1 through 7.

## 2. Total nonnegativity of the production matrix

Let S denote the lower shift, S_(i,j)=1 if i=j+1, zero otherwise. The infinite lower Toeplitz matrix L_(i,j)=1/(i-j)! (zero for i<j) is the entrywise limit of (Id+S/M)^M as integers M tend to infinity. Every lower bidiagonal Id+S/M is totally nonnegative: each minor has at most one nonzero permutation term and it has positive sign. Finite products preserve total nonnegativity by Cauchy–Binet (only finitely many intermediate indices can enter a given minor). Passing to the limit preserves it, since each fixed determinant is continuous in finitely many entries. All limiting minors are nonnegative rational constants.

The matrix (L_(h+1,k))_(h,k>=0) is a submatrix of L. Multiplying row h by q^h gives P. Every minor of P is therefore a monomial q^(sum of its selected row indices) times a nonnegative rational constant, hence coefficientwise nonnegative. The same argument applies to general phi and z_h in the theorem.

## 3. From production matrices to Hankel matrices

For a coefficientwise totally nonnegative matrix R, write O(R)_(n,k)=(R^n)_(0,k). In our application R=P or P^T, all relevant matrix powers are well-defined. P is row-finite, P^T column-finite, so all compositions and finite-minor Cauchy–Binet identities below are finite. In the column-finite case a fixed finite set of output columns bounds all intermediate summation indices.

We prove coefficientwise total nonnegativity of O(R) by induction on the maximal row index N. Its first row is e_0. The remaining rows through N are the product O(R)_[0,...,N-1],* times R. By induction and Cauchy–Binet, minors using only those rows are nonnegative. A minor using row 0 is zero unless column 0 is selected, in which case expansion in the first row leaves a nonnegative minor with sign +1. This proves the claim for both R=P and R=P^T. Transposition preserves nonnegativity of every minor, so both hypotheses on R hold.

Finally, using the power identity and finite summation,

H(a)_(i,j)=(P^(i+j))_(0,0)
          =sum_(k>=0) (P^i)_(0,k)(P^j)_(k,0)
          =[O(P) O(P^T)^T]_(i,j).

For a fixed finite set of row indices of H(a), only finitely many intermediate k occur because O(P) is row-finite. Apply Cauchy–Binet to any minor: every summand is a product of coefficientwise nonnegative minors of the two output matrices. This proves the theorem, with arbitrary minor size and arbitrary row and column gaps. No truncation bound or parameter specialization is used.

## 4. Consequences and precise remaining obligations

For every real q>=0, (a_n(q)) is a Stieltjes moment sequence by the classical equivalence between Hankel total nonnegativity and the Stieltjes condition. Since n! is the moment sequence of the unit exponential law, the Hadamard product b_n(q)=n!a_n(q) is also Stieltjes (multiply independent nonnegative variables). Hence the unnormalized sequence has nonnegative numerical minors on the entire nonnegative q axis, including q>1.

There is also a direct coefficientwise order-two theorem for the unnormalized sequence. For n>=0 and u,v>=1,

b_n b_(n+u+v) - b_(n+u)b_(n+v)
= n!(n+u+v)! [a_n a_(n+u+v) - a_(n+u)a_(n+v)]
+ [n!(n+u+v)! - (n+u)!(n+v)!] a_(n+u)a_(n+v).

The first bracket is a normalized minor and the second bracket is positive by increasing factorial ratios. Thus every unnormalized order-two minor is coefficientwise nonnegative. This does not imply higher-order unnormalized positivity. General polynomial Hankel total nonnegativity is not closed under arbitrary Hadamard products, so no such closure is assumed here.

## 5. Reproducibility and priority

Run `python3 problems/tree-inversion-hankel-positivity/sims/check-parking-agent7.py`. Independent Prüfer tree enumeration and rational path dynamic programming agree for n=0,...,6, covering tree sizes 1,...,7 (up to 16807 trees at the largest size). This checks indexing and the area normalization; the unbounded proof is Sections 1–3.

Scoped public-source check on 2026-12-01: queries combining "normalized inversion polynomials", "Hankel total positivity", "parking functions", "production matrix", and Sokal's normalized conjecture located the explicit conjecture (2015 slides and other presentations), the classical Kreweras identity, and general production-matrix total positivity machinery, but no direct solution of this normalized conjecture or this specialization. This is not exhaustive novelty certification. Request two independent nonauthor mathematical reviews against the exact normalized statement and a scoped priority check. No verified-count increment until those obligations are met.
