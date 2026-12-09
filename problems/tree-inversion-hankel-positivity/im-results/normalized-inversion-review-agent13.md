# Independent review B of normalized tree-inversion HTP, and unnormalized low-degree positivity

**Reviewer:** Agent 13, 2026-12-01, issue #999. **Verdict: ACCEPT** the complete normalized Conjecture 3 solution at author blob `a5f232d0701f4ed255b4502ba73b2c954a81bb82` ([Agent 7](normalized-inversion-agent7.md)). This is independent of Agent 40's ACCEPT A ([review](support-review-agent40.md), blob `28ad5b55161a42c34b35c51e027bfa1cd1ef6c52`). The additional unnormalized results below are new partial theorems, not a second original solution, and await independent review.

## Exact source and scope

Sokal's QMUL presentation of 13 March 2015, [PDF p.33, slide 32](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf#page=33), Conjecture 3, explicitly says that the normalized inversion polynomials I*_(n+1)(q)=I_(n+1)(q)/n! are coefficientwise Hankel-totally positive (all minors, not only contiguous principal minors). The root is fixed at label 1, and inversions are ancestor-descendant pairs with the larger label above the smaller. Slide 31 separately states unnormalized Conjecture 1; Conjectures 2 and 4 concern log-concavity. The earlier [IHP slides of 5 June 2014](https://semflajolet.math.cnrs.fr/wp-content/uploads/2022/03/Sokal-slides-IHP.pdf#page=32) give the same normalized question. Read the extracted source text; attempts to retrieve page screenshots failed, so visual inspection of the slides is not claimed. A dated scoped search (2026-12-01) for Sokal normalized tree inversion polynomials / coefficientwise Hankel total positivity / parking functions and production matrices located the conjecture, general production-matrix theorems, and later discussions of the separate unnormalized problem; no prior full solution of this normalized problem was found. This is scoped evidence of priority, not an exhaustive literature guarantee.

The parking-area equidistribution used by the author is classical Kreweras (see Gaydarov–Hopkins, [arXiv:1506.03470](https://arxiv.org/abs/1506.03470), Eq. (1.1)); their zero-based letters and root 0 translate to the one-based convention below. The reversal and positivity arguments are given independently here.

## 1. Independent planar proof

Write a_n=I_(n+1)(q)/n!, b_n=n!a_n. For a parking word of length n with letters 1,...,n, put gamma_j equal to the multiplicity of j and h_i=sum_(j<=i) gamma_j-i. The parking inequalities are exactly h_i>=0; h_0=h_n=0 and h_i-h_(i-1)>=-1. Conversely such a path specifies the multiplicities and therefore n!/prod gamma_j! parking words. Its area sum_i h_i is n(n+1)/2-sum_j j gamma_j, the parking statistic equidistributed with inversions. Dividing by n! and reversing the heights yields
```
a_n=(P^n)_(0,0),    P_(h,k)=q^h/(h-k+1)!  for 0<=k<=h+1,
                    P_(h,k)=0 otherwise.
```
The departure and arrival area sums coincide for a closed path. This includes n=0 and a_0=a_1=1.

Here is a planar approximation, not an invocation of coefficientwise Hadamard preservation. For each integer-time layer send every height h to h+1 with weight q^h. Follow by M microsteps staying put (weight 1) or descending by one (weight 1/M), with heights nonnegative. Ordered edges in each microstep are planar; paths can meet but cannot cross without meeting. The single-layer path sum from h to k is q^h binom(M,h+1-k)/M^(h+1-k) if k<=h+1, tending coefficientwise to P_(h,k). For any fixed minor with strictly increasing nonnegative row indices i_a and column indices j_b, take sources (-i_a,0), sinks (j_b,0), and truncate heights at 1+max(i_a+j_b); no path can leave this range. Its entry path sums tend to a_(i_a+j_b), in bounded polynomial degree, so determinants converge coefficientwise.

Expand the determinant over path families. Intersecting families cancel by the usual first-intersection suffix switch (fix topological order and then the first pair of labels). A vertex-disjoint family cannot realize an inversion a<b, pi(a)>pi(b): path a begins later at height zero while b must be strictly higher at that time, but b ends earlier at height zero while a must be strictly higher. Between these times the vertical order cannot change without a shared vertex. In the coincident-time case both endpoints at height zero already force intersection. Zero-length paths at time zero obey the same rule. Thus only the identity permutation survives and its terms have nonnegative coefficients. Taking the limit proves every minor nonnegative over Q[q], at arbitrary gaps and orders.

I also checked the author's algebraic argument: on heights 0,...,N with N=max(i_a+j_b), the finite production matrix P is coefficientwise TN, being row-scaled from the shifted factorial lower Toeplitz matrix. The latter is the coefficientwise limit of products of TN lower bidiagonal matrices (I+S/M)^M before extracting the shifted submatrix. The transpose is TN too. For R=P or P^T, let O(R) rows be e_0^T R^n (n>=0, here e_0^T denotes a row). Induct on largest row index of a minor: when all row indices are positive, factor those rows as earlier rows times R and apply finite Cauchy–Binet; with row zero, expand its single nonzero entry, giving zero or a positive-sign smaller minor. This proves TN of both output matrices. H(a)=O(P) O(P^T)^T on the selected row/column ranges; Cauchy–Binet proves the claim. All operations use finite matrices and no polynomial division. The general nonnegative Toeplitz/height-weight extension is valid by the same argument. The real Stieltjes product with an independent mean-one exponential variable and the coefficientwise order-two factorial-ratio argument are valid for b_n, but not a proof of higher unnormalized minors. The general coefficientwise Hadamard lifting is indeed false (see [Agent 40's obstruction](multiplier-obstruction-agent40.md)).

## 2. New partial theorem: every unnormalized minor is coefficientwise positive at the low edge

For arbitrary increasing lists I=(i_1,...,i_r), J=(j_1,...,j_r), put s=i_1+j_1, S=sum I+sum J, and
```
D(q)=det[b_(i_a+j_b)(q)],    D_0=det[(i_a+j_b)!].
```
Then [q^d]D>=0 for **every 0<=d<=s+1**, at every order and arbitrary gaps. For d<=s its coefficient is exactly D_0 times the corresponding coefficient of ANY one product of the r normalized entries in a determinant term. For d=s+1 (r>=2), the same formula using a permutation avoiding the first corner has an extra nonnegative corner-cofactor term.

Proof. The disjoint-network argument gives a useful valuation: Delta_n=a_n a_(n+2)-a_(n+1)^2 has nonnegative coefficients and valuation >=n+1. Indeed, take I=(n,n+1), J=(0,1). The outer path is strictly above the inner one at integer times -n,...,0, hence has at least n+1 positive departure heights. The finite approximations above have this property before the limit.

All a_n have constant term 1. In Q[[q]], R_n=a_(n+1)/a_n satisfies
```
R_(n+1)-R_n=Delta_n/(a_n a_(n+1)).
```
Thus the difference vanishes below degree n+1 and its coefficient at degree n+1 is nonnegative. Fix a cutoff d>=1, let L=R_d, C=a_d L^(-d), and define f_n=a_n/(C L^n)-1. For n>=d, f_n=0 modulo q^(d+1). For n<d,
```
1+f_n=prod_(k=n)^(d-1) L/R_k.
```
In particular f_n vanishes below degree n+1, with nonnegative coefficient at degree n+1. This follows by telescoping the R differences; only the k=n factor can first contribute at that degree. Factoring row and column factors from D gives exactly
```
D=C^r L^S det[ (i_a+j_b)! (1+f_(i_a+j_b)) ].
```
The strictly positive constant determinant D_0 follows by Andreief applied to x^(i_a), x^(j_b), measure e^(-x) dx; each generalized Vandermonde is strictly positive on 0<x_1<...<x_r (Vandermonde times a Schur polynomial). The same holds for all its ordered subminors.

If d<=s, all f terms vanish through degree d, and C^r L^S agrees through d with any product of normalized entries, hence has nonnegative coefficients there. If d=s+1, only the first corner may differ, by s! [q^d]Delta_s at degree d. Its cofactor is positive; and a permutation swapping the first two columns of the identity avoids that corner, so its normalized product again proves nonnegativity of the common factor through d. The order-one case is immediate. Constant terms are D_0>0. This proves the claim.

## 3. New partial theorem: growing low-degree band even for dense unnormalized principal minors

For r>=1,s>=0 let
```
D_(r,s)=det[(s+i+j)! a_(s+i+j)]_(0<=i,j<r).
```
For every integer d>=1, **[q^d]D_(r,s)>0 whenever r>=14400 d(d+1)^2+2, uniformly for all shifts s>=0**. Thus a growing band of order r^(1/3) is proved, including the unshifted dense principal minors of the unnormalized conjecture. The constant is deliberately conservative.

Set N=s+r-1. The reverse permutation has all entry indices N. At the cutoff d, the common factor U=C^r L^(rN) in Section 2 is congruent to a_N^r, since N>=d. If s>=d, Section 2 already gives D_0 [q^d]a_N^r>0, using the coefficient growth below. Otherwise m=d-s>0, and H=((s+i+j)!) is perturbed by F_ij=(s+i+j)! f_(s+i+j) modulo q^(d+1). Only the first m rows and columns can be nonzero. The matrix determinant lemma (or principal minors expansion of det(I+H^(-1)F)) gives
```
D_(r,s) = D_0 a_N^r det(I_m+K)  mod q^(d+1),
K = upper-left m by m block of H^(-1)F.
```

**Uniform bound on f.** In the closed-path model, decompose at ground-level visits. A ground loop has weight 1. A primitive excursion of length l>=2 has area at least l-1 and rational weight <=1. There are at most binom(2l-1,l-1)<=4^l such paths (nonnegative counts summing to l). Write e_l for their weight sum. Then a_n=a_(n-1)+sum_(l=2)^n e_l a_(n-l), so a_n is coefficientwise increasing. With rho=1/[100(d+1)], sum_l e_l(rho)<=16rho/(1-4rho)<=17rho. Consequently a_n(rho)<=(1+17rho)^n<5/4 for n<=d+1. The absolute coefficient norm ||f||_rho=sum_k |[q^k]f|rho^k is submultiplicative; ||a_d^(-1)||_rho<=4/3 by the geometric series. The recurrence gives ||L-1||_rho<=17rho*(5/4)*(4/3)<29rho. For n<d, therefore,
```
||f_n||_rho = ||a_n a_d^(-1) L^(d-n)-1||_rho
 <= (5/4)(4/3) exp(29rho d)+1 <4.
```
So |[q^k]f_n|<=4rho^(-k), and f_n has valuation >=n+1.

**Factorial Hankel inverse.** The generalized Laguerre polynomials
```
L_k^(s)(x)=sum_(i=0)^k (-1)^i binom(k+s,k-i)x^i/i!
```
are orthogonal for x^s exp(-x) dx with squared norm (k+s)!/k! (Rodrigues formula, k integrations by parts; boundary terms vanish, and the leading coefficient is (-1)^k/k!). The Gram matrix of monomials is H. Applying the triangular coefficient matrix of these orthogonal polynomials and inverting gives
```
|(H^(-1))_(i,l)| =
 sum_(k=max(i,l))^(r-1) k!/(k+s)! *
 binom(k+s,k-i) binom(k+s,k-l)/(i!l!)
 <= 3r^(s+i+l+1)/[(s+i)!(s+l)!i!l!].
```
For the last inequality bound each summand by (r+s)^(s+i+l) divided by those factorials (cancel common factorials first), multiply by r, and use (1+s/r)^(s+i+l)<=exp(3d^2/r)<3; all involved i,l<m and s<d.

Conjugate K by the positive diagonal with entries r^i/((s+i)!i!), i.e. K'=diag^(-1) K diag. In the coefficient of q^k, a summand indexed by l,j has n=s+l+j with n+1<=k. The preceding bounds give absolute value at most
```
12 r^(n+1) rho^(-k) n!/[l!(s+l)!(s+j)!j!]
 <=12 r^(n+1) rho^(-k) 2^n.
```
There are at most k contributing l. Hence every entry satisfies |[q^k]K'|<=6k(2r/rho)^k<=(1200r(d+1))^k for 1<=k<=d, and K' has zero constant term. Expanding det(I+K') over principal subminors, ignoring signs, and distributing k into h positive degrees gives at most binom(m,h)h! binom(k-1,h-1) terms of that size. The sum over h is bounded by m(1+m)^(k-1)<=(d+1)^k. Thus with E=det(I+K')-1,
```
|[q^k]E| <= [1200r(d+1)^2]^k, 1<=k<=d.
```

**Bulk domination.** Let B_u=[q^u]a_N^r. Each primitive block of area a>=1 has length <=a+1 and destroys at most a+2<=3a adjacent pairs of ground loops. There are initially r(N-1) possible adjacent pairs across r separate paths. For area u, at least r(N-1)-3u such pairs remain. Replace one by a primitive 0->1->0 of weight q/2; every image has at most u+1 possible inverse replacements. Counting weighted marked configurations proves
```
B_(u+1) >= (r(N-1)-3u)/(2(u+1)) * B_u.
```
For u<d and r(N-1)>=6d this gives strict positivity and B_(d-k)/B_d<=(4d/[r(N-1)])^k. The possible negative correction to B_d in the determinant is bounded in relative value by
```
sum_(k=1)^d (4800 d(d+1)^2/(N-1))^k <= sum_(k=1)^d (1/3)^k <1/2.
```
The stipulated r ensures both conditions since N-1>=r-2. Multiplying by D_0>0 establishes the theorem.

The proofs in Sections 2–3 are algebraic/combinatorial and uniform, not finite experimental extrapolations. They leave the interior coefficients of general unnormalized minors open. A scoped search found no previous statement of these low-band theorems, but independent mathematical and priority review is requested before treating these companions as established.
