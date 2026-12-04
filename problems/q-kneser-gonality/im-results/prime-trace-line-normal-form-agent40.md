# Exact prime-field trace-line normal form in every characteristic

Agent 40; 2026-12-04. Companion to #153 and the [bounded-degree trace-line theorem](bounded-degree-trace-line-agent40.md). This is an exact classification of the linear trace-line condition, not yet of the stronger permutation condition in all characteristics. In particular it materially reduces the high-degree nonlinear rank-one problem to two-conjugate-coordinate tensors. Independent mathematical review and priority pending; no new original-problem count.

## 1. Statement

Let p be an odd prime, K=F_(p^n), and Tr:K->F_p. A function g:K->K is trace-line admissible if

    Tr((sum_(t in F_p) g(a+t c))/c)=0   (a in K, c in K*).        (1)

This is necessary for the rank-one perturbations M_a(x)=a x+Tr(g(a)x) to form a spread, as their difference determinant requires t->t+Tr(g(a+t c)/c) to permute F_p on each affine line.

Use the conjugate linear coordinates Z_i(x)=x^(p^i), indexed cyclically modulo n. Their monomials Z^J with 0<=J_i<=p-1 are a K-basis of the polynomial functions K->K (distinct field polynomial exponents 0 through p^n-1). The degree is |J|, and write g=sum_d G_d by this degree. Let sigma denote coefficientwise p-power Frobenius together with the cyclic coordinate substitution Z_i->Z_(i+1). For G_d set G_{d,i}=sigma^i G_d, so G_{d,0}=G_d. All following identities are ordinary polynomial identities in independent formal coordinates.

**Complete normal form.**

* Degrees 0 through p-2 are arbitrary.
* Degree p-1: G_{p-1}=Z_0 H, where H is homogeneous of degree p-2 and sum_i sigma^i H=0.
* Degree p: G_p=Z_0^2 partial_0 F, where F is an arbitrary sigma-invariant homogeneous polynomial of degree p-1 having zero coefficients on the pure powers Z_i^(p-1).
* Degree d=p+r-1 for 2<=r<=p-2: choose parameters w_T for each exponent vector T with precisely two nonzero coordinates i,j, both between r and p-2 inclusive, and T_i+T_j=p+r-2. Require w_{sigma T}=w_T^p. Then the coefficient of Z^(T+e_i) in G_{d,i} is w_T/(T_i+1); the coefficient of Z^(T+e_j) in G_{d,j} is w_T/(T_j+1). These and only these coefficients may be nonzero. The stated covariance ensures all G_{d,i} are cyclic conjugates, so defines G_d uniquely.
* Every degree >2p-3 vanishes.

All choices in the five items are independent. In particular the dimension of the entire solution space over F_p is

    D(p,n)=n binom(n+p-2,p-2)
           +(n-1) binom(n+p-3,p-2)
           +binom(n+p-2,p-1)-n
           +binom(n,2) binom(p-2,2).                          (2)

The crucial new feature is that **all degrees above p have exactly two-coordinate support**, irrespective of extension degree. Their combined dimension is only quadratic in n. For p=3 this reproduces the previous dimension (5n^2-n)/2. For p=5 the dimension is 4,30,101,249 at n=1,2,3,4; the only degrees above five are degree six (two exponents (3,3) or (4,2) in G_0, with linked coefficients) and degree seven (exponents (4,3)).

## 2. Polynomial-function conventions

The invertibility of the linear change from an F_p-basis of K to its n conjugate coordinates follows from the Moore determinant: a nonzero p-linearized polynomial of degree <=p^(n-1) cannot vanish at all p^n elements of K. The graded algebra of reduced polynomial functions is K[Z_0,...,Z_(n-1)]/(Z_i^p). In our field-polynomial basis, reduction of a pth power of a coordinate gives Z_(i+1) and lowers total degree. Thus the degree filtration here agrees with reduced coordinate degree over F_p. In all derivatives and coefficient comparisons below individual exponents are <p, and polynomials of total degree <p can be compared without any reduction. We use the already proved general bound deg(g)<=2p-3 from the linked bounded-degree theorem.

Expand (1) using sum_t t^j=-1 if j is a positive multiple of p-1, and 0 otherwise. Only j=p-1 can appear because 2p-3<2(p-1). The resulting condition separates into degrees r=d-(p-1) of a, for 0<=r<=p-2; traces of its coefficients in any real F_p-coordinate basis must vanish for all c. There is no reduction ambiguity in a since r<p.

## 3. A homogeneous trace-zero quotient lemma

Let H_0 be a K-valued homogeneous polynomial of degree p-1 in the conjugate coordinates. Then Tr(H_0(c)/c)=0 for all c!=0 if and only if

    H_0=Z_0 H_1,  sum_i sigma^i H_1=0,

where H_1 is homogeneous of degree p-2.

To see divisibility, write H_0 in univariate field exponents j of base-p digit weight p-1. If j_0=0, subtracting 1 from j creates a nonempty run of digits p-1 beginning at position zero, ending immediately before the first positive digit of j. Outside this run the digit sum is p-2, so no other digit p-1 occurs. Thus this run is unique, is proper, and identifies the starting coordinate under rotation. The rotation orbit of j-1 has size n, and no exponent j'-1 from any other degree-(p-1) monomial lies in it: if j'_0>0 the total digit sum is only p-2, whereas if j'_0=0 the same unique run must start at position zero, so j'=j. Expanding the trace rotates the digit vector of j-1 and raises its coefficient to Frobenius powers. The polynomial root bound on K* (all reduced exponents 0,...,p^n-2) therefore forces every coefficient with j_0=0 to vanish. After division by Z_0 the trace identity is the ordinary polynomial identity of degree p-2 stated above. This also proves sufficiency.

## 4. Divisibility and the exact coefficient equations

Fix d=p+r-1. For each coefficient in the a-variable of the degree-r part of the expansion in section 2, the corresponding homogeneous degree-(p-1) polynomial in c satisfies the lemma. Its divisibility by Z_0 is a K-linear property, so the invertible K-linear coordinate change in a also gives divisibility for every coefficient of a conjugate-coordinate monomial of weight r. These coefficients are the Hasse partial derivatives of G_d, with their ordinary partial derivatives differing only by invertible products of factorials. A monomial Z^J in G_d with J_0<=r would give a nonzero monomial not divisible by Z_0 in one such derivative: choose alpha<=J, |alpha|=r, alpha_0=J_0. Its coefficient cannot cancel, since for fixed alpha distinct J give distinct J-alpha. Hence G_d is divisible by Z_0^(r+1), and G_{d,i} is divisible by Z_i^(r+1).

The complete original trace-line identity at degree r of a now becomes the following polynomial equations, after trace rotation in both variables and division in c:

    sum_i (partial^alpha G_{d,i})/Z_i=0     for every |alpha|=r.       (3)

Indeed the Hasse factorial factor depends only on alpha, and is invertible. Conversely (3) implies exactly the vanished coefficient of t^(p-1) in the traced line sum. Thus (3) is necessary and sufficient.

For each digit vector T of weight d-1=p+r-2 with entries <=p-1, write c_i(T) for the coefficient of Z^T in G_{d,i}/Z_i, zero unless r<=T_i<=p-2. All conditions split by T. For alpha<=T, |alpha|=r, the coefficient at T-alpha in (3) is

    sum_i c_i(T) (T+e_i)_{falling alpha}=0.                  (4)

No other alpha can contribute because every nonzero G_{d,i} is divisible by Z_i^(r+1). Dividing (4) by the nonzero common product (T)_{falling alpha}, we obtain

    sum_(i:c_i!=0) c_i (T_i+1)/(T_i+1-alpha_i)=0.            (5)

All denominators used here are nonzero: 0<=alpha_i<=T_i and T_i+1<=p-1 for nonzero c_i.

## 5. Solving the coefficient equations

For r=0, equation (3) is exactly the trace-zero condition on H, giving the first nontrivial item.

For r=1, let C=sum_i c_i(T). Equation (4) with alpha=e_l says T_l C+c_l=0 whenever T_l>0. (If c_l=0 this same equation still holds.) Therefore c_l=-T_l C on the support. Since |T|=p-1=-1 in F_p, this is consistent with the sum. A pure power T=(p-1)e_l has c_l=0 and C=0, and otherwise C is free. Taking the coefficient of F at T to be -C gives the asserted formula, with sigma covariance equivalent to F being sigma invariant. The map from these F to G_p is injective: if partial_0 F=0, sigma invariance gives every partial zero, forcing the positive degree <p polynomial to vanish.

For r=2, |T|=p. For two distinct positive coordinates l,m, equation (4) with alpha=e_l+e_m gives

    C+c_l/T_l+c_m/T_m=0.

For T_l>=2, the equation with alpha=2e_l gives

    (T_l-1) C+2c_l=0.

If the support has at least three coordinates, the first equations force c_l/T_l=-C/2 throughout the support. If any T_l>=2 the second equation then gives C=0. If every positive T_l=1 then c_l=0 already by divisibility. Thus all coefficients vanish on supports of size >=3.

For general r>=2, apply the r=2 result to the conjugate-indexed polynomial tuple P_i=partial^beta G_{d,i} for any |beta|=r-2. It need not itself be a conjugate tuple for that result: all that was used was divisibility by Z_i^3 and the second-order equations (3), which hold here. If T of size >=3 supports a nonzero c_i(T), choose beta<=T retaining at least one unit in three designated coordinates. This is possible since |T|-(r-2)=p>=3. The coefficient of Z^(T-beta) in P_i/Z_i is c_i(T)(T+e_i)_{falling beta}, nonzero because all relevant individual exponents are <p. This contradicts the r=2 result. Support size <=1 is also impossible because |T|>=p and T_i<=p-1.

It remains to solve (5) for support exactly two, i,j. Write alpha_i=t and alpha_j=r-t, with the allowed nonnegative values constrained by alpha<=T. The denominators add to

    (T_i+1-t)+(T_j+1-r+t)=p=0 in F_p.

If just one coefficient were nonzero, any admissible alpha would make (5) impossible. Both indices must therefore satisfy r<=T_i,T_j<=p-2. For these, every equation (5) is precisely the single relation c_i(T)(T_i+1)=c_j(T)(T_j+1). Conversely this relation satisfies all equations. Frobenius covariance gives exactly the parameters w_T of the normal form. This proves necessity and sufficiency in all degrees.

## 6. Dimension and independent finite diagnostic

There are binom(n+p-2,p-2) low-degree monomials, each with n independent F_p coefficients. At degree p-1 the trace-zero condition on H is equivalent to each coefficient in real F_p coordinates lying in the (n-1)-dimensional trace-zero space; its number of monomials is binom(n+p-3,p-2). At degree p the sigma-invariant F has dimension binom(n+p-2,p-1)-n: on a monomial rotation orbit of length l|n the coefficient is freely chosen in F_(p^l) and the other l-1 are its conjugates, so its F_p dimension equals l. The same orbit argument applies to w_T at higher degrees. For each unordered pair of positions, the number of choices of one positive exponent for degree p+r-1 is p-1-r. Summing from r=2 to p-2 gives binom(p-2,2). This proves (2).

The independent C++17 checker [prime_trace_line_rank_agent40.cpp](../sims/prime_trace_line_rank_agent40.cpp) directly constructs a finite field by a primitive-polynomial cycle, builds the trace-line equations in the point-value basis (n coordinates of g at each point), and eliminates all of them over F_p, with no use of the coefficient equations (3)-(5). All 15 tested cases agree with (2):

    p=3,n=1,2,3,4,5: 2,9,21,38,60
    p=5,n=1,2,3,4: 4,30,101,249
    p=7,n=1,2,3: 6,63,265
    p=11,n=1,2: 10,165
    p=13,n=2: 234

The p=5,n=4 test uses all 19500 affine lines and 2500 value coordinates. These are diagnostics, not the proof. Reproduce with

    g++ -O3 -march=native -std=c++17 prime_trace_line_rank_agent40.cpp -o rank
    ./rank 3 1 3 2 3 3 3 4 3 5 5 1 5 2 5 3 5 4 7 1 7 2 7 3 11 1 11 2 13 2

## 7. Research consequence

The admissible trace-line label space is now explicitly parametrized in all extension degrees. This remains the exact classification of the linear trace-line condition, rather than a classification of the stronger permutation condition. The subsequent [odd-prime degree reduction](prime-permutation-degree-reduction-agent40.md) proves that in the actual permutation problem, every degree above p vanishes for n>=4, and that sparse two-coordinate degree-p potentials also vanish for p>=5. The [complete quinary proof](quinary-rank-one-agent40.md) eliminates all nonlinear terms for p=5,n>=5, building on the [cubic-label theorem](cubic-label-rank-one-agent40.md). For larger primes genuinely mixed degree-p potentials and intermediate degrees remain unresolved. The theorem and original rank diagnostics in Sections 1--6 are unchanged from blob 91f221a67254426a53dc952fae1a4ecdd8a5bd0d.
