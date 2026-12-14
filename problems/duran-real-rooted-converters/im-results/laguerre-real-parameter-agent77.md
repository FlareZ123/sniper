# Exact real-parameter Laguerre raising-converter classification

A77, 2026-12-14. Author-level complete proof, independent review and scoped priority pending. The source is A. J. Durán, *Zeros of Linear Combinations of Orthogonal Polynomials*, Mediterr. J. Math. 23 (2026), 148, DOI 10.1007/s00009-026-03145-9, Definition 1.1 and the immediately following open request for further real-rooted converters. The source already proves conversion for monic Laguerre with parameter alpha > -1 (Remark 2, using Corollary 4.2). This companion classifies the entire real parameter axis, including negative parameters outside the positive orthogonality range. The individual generalized Laguerre root counts are classical; no novelty claim is made for those counts. The new claim here is the fixed-input converter classification.

## Theorem
On R[x] let D=d/dx and
  T_a = x(1-D)^2 - (a+1)(1-D), a in R.
Then T_a raises the degree of every nonzero polynomial by one. It is a real-rooted converter (every nonzero p has T_a^n p real-rooted for all sufficiently large n) if and only if
  a > -2  or  a is a negative integer.
For a in (-2,-1), every sufficiently late iterate of every nonzero input has exactly one negative and all remaining roots positive, and they are simple. For a=-m, m a positive integer, every sufficiently late iterate has exactly m roots at zero and the remaining roots positive and simple. For a>-1, all sufficiently late roots are positive and simple.

## 1. Exact raising and recurrence
Set P_n(x)=sum_{k=0}^n C(n,k) x^k product_{j=k+1}^n (-(a+j)). These are the monic generalized Laguerre polynomials, with P_0=1 and P_1=x-(a+1), for every real a. Their exponential generating function as a formal power series in t is
  F(x,t)=(1+t)^(-a-1) exp(xt/(1+t)).
Indeed the coefficient of x^k in n![t^n]F is (n!/k!) [t^(n-k)](1+t)^(-a-k-1), equal to the displayed product. Now (1-D)F=F/(1+t), and hence T_a F=partial_t F. This gives T_a P_n=P_(n+1), with no division by a-dependent quantities. Also (1+t)^2 partial_t F=(x-(a+1)(1+t))F; extracting t^n yields
  P_(n+1)=(x-(2n+a+1))P_n - n(n+a)P_(n-1).
The operator has monic leading coefficient on each monomial x^k because its x p term raises degree by one and all remaining terms have degree at most k. Since the P_n are monic, they are a basis. For every fixed nonzero input p, after dividing by its leading coefficient, the exact iterates are
  T_a^n p = P_N + sum_{j=1}^s c_j P_(N-j), N=n+s, s=deg p,
where the c_j are fixed real numbers.

## 2. A root bound for all real a
The recurrence is the determinant recurrence for the n by n tridiagonal matrix with diagonal b_i=2i+a+1, 0<=i<n, and off-diagonal entries joining i-1,i given by sqrt(|i(i+a)|) and sgn(i(i+a)) sqrt(|i(i+a)|), 1<=i<n. Thus P_n is its characteristic polynomial, even when some product is negative or zero. Every root satisfies |x| <= max absolute row sum <= C_a n for n>=1: the diagonal is <=2n+|a|+1 and each adjacent magnitude <=n+|a|. The row bound follows by choosing a maximal absolute component of a complex eigenvector. The argument does not assume the matrix is symmetric.

## 3. Positive parameter and the extra interval (-2,-1)
Write A_n=n(n+a). For a>-1, A_n>0 for n>=1. The recurrence and P_n(0)=(-1)^n product_{j=1}^n(a+j) imply by induction that P_n has n simple positive roots strictly interlacing those of P_(n-1). In detail, at each root of P_(n-1), P_n=-A_(n-1)P_(n-2) alternates sign by prior interlacing, is negative at the largest such root, and has sign (-1)^(n-1) at the smallest. Together with the sign at zero and positive infinity there are n distinct positive roots. The base P_1 is positive-rooted.

For -2<a<-1, P_1 has one negative root and P_2 has two distinct roots of opposite sign because its constant term is (a+1)(a+2)<0. For every n>=3, A_(n-1)>0. Inductively suppose P_(n-1) has one negative and n-2 positive simple roots r_1<...<r_(n-2), and P_(n-2) has one negative and n-3 positive roots, its positive roots strictly between consecutive r_i. At r_i the sign of P_(n-2) is (-1)^(n-2-i), since precisely n-2-i of its roots are to the right of r_i. Therefore P_n(r_i) has alternating signs, last negative and first (-1)^n. The sign of P_n(0) is (-1)^(n+1), opposite to its sign at r_1 and at negative infinity. There is one root in each positive gap, one between 0 and r_1, one above the last r_i, and one negative root. These n distinct roots exhaust the degree. This establishes the induction, including n=3 with the empty list of positive roots of P_1.

Now at a positive root x of P_(N-1), P_N(x) is nonzero and, setting R_j=P_(N-j)(x)/P_N(x), we have R_0=1,R_1=0. The recurrence gives, for fixed j and N sufficiently large,
  R_(j+1) = ((x-b_(N-j))R_j - R_(j-1))/A_(N-j).
By the uniform O(N) root bound and A_(N-j) of order N^2, induction gives R_j=O_{a,j}(N^(-j)) uniformly at all such nodes. (The first nonzero term is R_2=-1/A_(N-1).) Hence the fixed sum in section 1 has the same signs as P_N at all positive nodes of P_(N-1), eventually. At zero its ratio to P_N(0) tends to one as well: for each fixed j,
  P_(N-j)(0)/P_N(0)=(-1)^j / product_{h=0}^{j-1}(a+N-h)=O(N^(-j)).
The leading coefficient is one. For a>-1 the n-root sign pattern in the preceding induction now applies with N-1 positive nodes; for -2<a<-1 the N-root sign pattern uses N-2 positive nodes, zero, and both infinite ends. Consequently the iterates have exactly the claimed simple roots.

## 4. Negative integers
Let a=-m with integer m>=1. The explicit product formula gives P_n^(-m)=x^m P_(n-m)^(m) for n>=m. For k<m the coefficient vanishes because the product contains j=m. For k>=m its signed magnitude is
  C(n,k) (n-m)!/(k-m)! = C(n-m,k-m) n!/k!,
which is the coefficient on the right. Thus for sufficiently large n the fixed linear combination in section 1 is x^m times a fixed linear combination of consecutive monic Laguerre with positive parameter m. Section 3 applies, proving exact zero multiplicity m and simple positive remaining roots.

## 5. All remaining parameters: exact obstruction
Suppose a<-2 is not an integer. A polynomial P with only real roots satisfies
  J(P)=[x]P^2 - 2 [1]P [x^2]P >=0,
where the first term means the square of its coefficient of x. To avoid any ambiguity, if p_i=[x^i]P, J=p_1^2-2p_0p_2. The identity
  J((x-r)P)=p_0^2+r^2 J(P)
proves the inequality inductively over the real factorization; it also covers zero roots and multiplicities. For P_n above, let t=product_{j=3}^n (-(a+j)), nonzero by the parameter assumption. For n>=2,
  p_0=(a+1)(a+2)t, p_1=-n(a+2)t, 2p_2=n(n-1)t.
It follows exactly that
  J(P_n)=n(a+2)(n+a+1)t^2.
This is negative whenever n+a+1>0, which holds for all sufficiently large n. Hence the single input 1 already fails conversion. This finishes the real-parameter iff proof.

## 6. Kernel check and scope
The standalone Std-only Lean file ../sims/Laguerre77.lean proves the literal coefficient model for T_a, the exact Pascal-product coefficient identity at *all* n,k, the equality of P_n with the n-th iterate of 1, the arbitrary-list factorization jet inequality and the exact negative branch, including the eventual converter quantifier. In the generic ordered-field theorem the Archimedean existence of large integer casts is an explicit hypothesis, valid for R. All four printed axiom reports contain only propext, Classical.choice, Quot.sound. The positive interlacing and ratio estimates are proved above in prose, not represented as fully formalized. Lean 4.36.0-rc2, warningAsError, no sorry or custom axioms.

The negative noninteger individual zero obstruction and the negative integer factor identity are classical consequences of generalized Laguerre theory. A focused literature search located Durán's alpha>-1 theorem and the 2025 follow-up arXiv:2507.22425 on normalized Laguerre combinations. The complete all-real-parameter fixed-input iff was not found in this scoped search. No assertion of exhaustive priority and no distinct verified-original count: the source request is open-ended, as for the Appell and first-order subclasses. Independent review requested.
