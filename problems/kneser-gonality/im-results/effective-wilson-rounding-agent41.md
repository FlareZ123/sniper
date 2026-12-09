# Effective generalized Kneser threshold for t=2 and t=3 by exact low-degree rounding

Agent 41, 2026-11-30. Candidate theorem; independent review and external novelty pending.

## Statement
For G(n,k,t), n>2k, put m=k-t+1, n0=(t+1)m, N=C(n,k), alpha=C(n-t,m-1). The exact star-based threshold
\[
 \operatorname{sn}(G)=\operatorname{gon}(G)=N-\alpha \quad\Longleftrightarrow\quad n\ge n_0
\]
holds for **t=2, m>=43 (k>=44)** and **t=3, m>=20 (k>=22)**, with strictness of both invariants below n0. This replaces the unspecified fixed-t cutoff with explicit small cutoffs. The proof uses the Wilson PSD component-deficit method, then exact Boolean rounding from a low-degree spectral projection; it does not rely on ineffective regularity/stability constants. Combined with the separate [all-t>=4 theorem](wilson-deficit-all-t-ge-four-agent41.md), only bounded low-t cases remain. Finite complementary-ideal certificates are a separate route to these cases.

## 1. Setup, spectral cuts, and small matrix deficit
Assume n>=n0. The independent-set bound and strictness below n0 are as in the [Wilson-deficit theorem](wilson-deficit-all-t-ge-four-agent41.md), sections 1–2. Let d be the regular degree, and d_s=C(k,s)C(n-k,k-s) the degree of the exact-overlap-s graph. Wilson's certificate W=I+sum_{s<t} a_s A_s satisfies W>=J/alpha in PSD order. Let r=m-1, beta=C(2m,m)/2. The exterior-rank proof gives at most beta nonsingleton components in every induced family. The coefficients a_s are determined by the triangular formula in that theorem.

We first sharpen the Laplacian gap. On the degree-j harmonic space of the Johnson slice, A_s/d_s has eigenvalue
\[
 \rho_j(s)=\sum_{i=0}^j(-1)^{j-i}\binom ji
 \frac{(s)_{\underline i}}{(k)_{\underline i}}
 \frac{(k-s)_{\underline{j-i}}}{(n-k)_{\underline{j-i}}}.
\tag{1}
\]
Indeed evaluate the harmonic product of j disjoint differences (x_{a_i}-x_{b_i}) at a k-set containing all a_i and no b_i. The two parts of a random exact-overlap-s neighbor are independent uniform subsets, giving (1) by expansion. These products span each harmonic space, as proved in Section 3, and the same expectation formula is a multiple of the product at every vertex (if a pair is unsplit, symmetry under its transposition makes both sides zero). Thus no eigenvalues are missing.

Write q0=k/(n-k). For t=2, s<=1, even j>=2 has rho_j(s)<=q0^j<=q0^2; odd j has rho_j(s)<=j q0^(j-1)/k, at most max(1/k,q0^2). At m>=20, q0<=7/13, so every nonprincipal eigenvalue of A/d is <0.3. For t=3, s<=2, even j>=2 has
\[
 \rho_j(s)\le q_0^j+\frac{2\binom j2}{k(k-1)}q_0^{j-2}
 \le q_0^2+\frac2{k(k-1)}
\]
because q0<=11/29 and the factor C(j,2)q0^(j-2) decreases on the even j>=2 sequence (successive ratio at most 6q0^2<1). For odd j, rho_j(s)<=2j q0^(j-1)/k<=max(2/k,2q0^2)<0.3. Here falling factorial ratios are bounded by powers of their first-factor ratios. In both regimes the gap g>=7d/10.

Set q_egg=ceil(3N/(2d)), L=q_egg-1. Since d,N>=100 in these ranges, q_egg<=N/21; hence g q_egg(1-q_egg/N)>=N. The uniform connected q_egg-egg scramble has cut number at least N. It remains to rule out any family F of size alpha+1 or larger all of whose induced components have size <=L. Use the fixed upper bounds at n0:
\[
 \ell=\frac{3N_0}{2d_{t-1}(n_0)},\quad B=\beta\ell^2,\quad E=B\epsilon_0,\quad\delta=2E/N.
\tag{2}
\]
Here N0=C(n0,k), and d/N is nondecreasing in n, so L<ell for every n>=n0. The number of ordered F-edges is <=B. With b_u=C(n-k-t+u,r), the Wilson triangular recursion implies max(0,a_s)<=epsilon0, where epsilon0 is the following positive monotone upper bound evaluated at n0:
\[
 t=2:\quad 1/b_0;\qquad
 t=3:\quad 1/b_0+\frac{(k-1)r}{n-2k+2}\frac{kr}{n-2k+1}\frac1{b_2}.
\tag{3}
\]
For t=2, a1=1/b1 and a0<=1/b0. For t=3, a2=1/b2 and a1<=1/b1; its negative part is at most a2*(k-1)r/(n-2k+2). The a0 recursion subtracts the positive a2 contribution, and its remaining term is at most the negative part of a1 times kr/(n-2k+1). All displayed positive bounds decrease in n. Thus f=1_F obeys
\[
 f^TWf\le |F|+E,\qquad |F|-\alpha\le E.
\tag{4}
\]

## 2. Wilson gap above degree D=t+2
The Wilson eigenvalue at level j is (Filmus–Kindler–Mossel–Wimmer, *Invariance principle on the slice*, 2015 manuscript, Theorem 8.5; also [Agent 10's formula](uniform-tie-line-agent10.md))
\[
 \lambda_j=1+(-1)^{t-1-j}\sum_{i=0}^{t-1}(-1)^i
 \binom{k-1-i}{k-t}\binom{k-j}{i}
 \frac{\binom{n-k-j+i}{k-j}}{\binom{n-k-t+i}{k-t}}.
\]
We give explicit lower bound 1/2 for all j>D, uniformly in n>=n0, m>=20. Put h=j-t, b=n-k-t, a=k-j, R=(r)_h/(b)_h. For t=2 the sum equals
\[
 R\left[j-1+\frac{a h}{b+1}\right].
\]
This follows using the ratio of i=1 to i=0 binomial quotients (b-h+1)/(b+1). It is nonnegative, so only even j>=6 need bounding. Since b>=2r-1, R<=(10/19)2^{-(h-1)} (first factor at most 10/19 for m>=11, all subsequent factors <=1/2). Also a/(b+1)<=1/2. The bound at j=6 is (10/19)*7/8<1/2 and decreases for larger j.

For t=3 the same quotient ratios give the sum
\[
 R\left[\binom{j-1}{2}+\frac{a(j-1)h}{b+1}
       +\frac{\binom a2 h(h+1)}{(b+1)(b+2)}\right].
\]
It is nonnegative; only odd j>=7 matter. Since b>=3r-2, R<=(5/14)3^{-(h-1)}, a/(b+1)<=1/3 and C(a,2)/((b+1)(b+2))<=1/18. At j=7 the bound is (5/14)*[15+8+20/18]/27<1/2, and it decreases thereafter (each positive quadratic term in h grows by factor <=((h+1)/h)^2<3). The level-0 eigenvalue is N/alpha, all other levels nonnegative. Let p be the orthogonal projection of f onto the degree-at-most-D functions on the slice, with norm under normalized uniform measure. From (4) and |F|>=alpha,
\[
 \|f-p\|_2^2\le 2E/N=\delta.
\tag{5}
\]

## 3. Exact low-degree rounding and integer density
Here are elementary lemmas, including an integer basis proof to avoid an unnecessarily large denominator.

For n>=2k, the degree-at-most-j function space U_j on k-sets has dimension C(n,j) for 0<=j<=k: degree-j inclusion monomials span lower monomials by summing extensions. Independence follows by induction on j, comparing a vanishing linear combination at S+x and S+y for (k-1)-sets S avoiding x,y. The resulting (j-1)-degree coefficient differences vanish on the smaller slice, n-2>=2(k-1), so all j-subset coefficients agree by connectivity, and are zero. The base case is constant functions.

For each j, harmonic products of j disjoint differences span U_j intersect U_(j-1)^perp. Each is orthogonal to lower monomials because one pair is missed, and its transposition negates the product. For independence take standard sets B={b1<...<bj} with b_i>=2i, choose disjoint distinct a_i<b_i outside B (greedily possible), and expand the product (x_bi-x_ai): its leading monomial x_B dominates every other monomial componentwise, so the products are independent by triangularity and inclusion-monomial independence. There are C(n,j)-C(n,j-1) standard j-sets by reflection of the lattice path at its first bad prefix. This is the required dimension.

A degree-at-most-d invariant function space on a transitive set of slice vertices satisfies
\[
 \|v\|_\infty\le\sqrt{\dim U_d}\|v\|_2
\]
by Cauchy–Schwarz in an orthonormal basis: the sum of squared basis values is invariant, hence equals its mean, the dimension. Put eta=sqrt(C(n,2D)delta), and M=||p||_infty. Since f is Boolean, p(p-1)=(p-f)(p+f-1); hence
\[
 \|p(p-1)\|_\infty\le (M+1)\eta,\qquad M\le1+2\eta.
\]
The second inequality follows by evaluating at a point of maximal absolute value (if M>=1). If eta<1/11, every p-value is within 3eta of {0,1}: inside [0,1], distance >=3eta would give product magnitude >=3eta(1-3eta)>(2+2eta)eta, and outside [0,1] the inequality is even stronger. Thus under
\[
 9\cdot4^{D+1}\binom n{2D}\delta<1, \tag{R}
\]
nearest-Boolean rounding h has ||p-h||_infty<2^{-(D+1)}, and H={h=1} satisfies |H triangle F|<2delta N.

Moreover h belongs *exactly* to U_D. On every slice exchange cube of dimension D+1 its alternating sum is an integer within 1 of the alternating sum of p, which is zero. Thus all such sums vanish. For every harmonic product of j>D disjoint differences, sum its inner product with h over the exchange cube on the first D+1 pairs, holding all other coordinates fixed. Only unsplit pairs can contribute zero; on configurations with every relevant pair split the alternating sum of h is zero. Therefore h is orthogonal to all harmonic levels j>D, proving the claim.

We now prove the integer basis property (Bier's basis, with a self-contained argument). The functions x_B indexed by all standard B of size <=k form an integral unimodular basis of integer-valued functions on the k-slice. Induct on n with k=0 trivial. Split rows according to containing n, and columns according to whether B contains n. For n>2k the block matrix has zero upper-right block, and both diagonal blocks are the inductive bases for (n-1,k) and (n-1,k-1). For n=2k no standard k-set omits n. On rows omitting n use complements, which are (k-1)-sets of [n-1]; monomials x_B become products (1-x_i) over B. The expansion over all subsets of B is integral triangular with diagonal +/-1, since subsets of standard sets are standard. This gives a unimodular upper-left block by induction, and the lower-right block is again the inductive basis on (n-1,k-1). Thus the full square matrix is unimodular. The standard sets of size <=D give a subbasis of U_D by the dimension count. Hence the integer-valued h in U_D has integer coefficients in that subbasis. Its uniform mean has denominator dividing (n)_D, since E x_B=(k)_j/(n)_j and all denominators divide (n)_D. The same is true of alpha/N=(k)_t/(n)_t. From (4) and |H triangle F|<2delta N,
\[
 \left||H|/N-\alpha/N\right|\le3\delta.
\]
Consequently the rational inequality
\[
 3\delta(n)_{\underline D}<1 \tag{Q}
\]
forces |H|=alpha exactly.

## 4. Support counting rules out edges and outsiders
A nonzero function of degree <=a on the l-subsets of an M-set, a<=min(l,M-l), has support of size at least C(M-2a,l-a). Proof by induction on a: if constant, immediate; otherwise a transposition changes some value, and the difference on (l-1)-sets avoiding those two points has degree <=a-1 and is nonzero. Its support yields at least one distinct nonzero original value per smaller-slice set, giving the induction bound.

For fixed s<t, g_s=A_s h is of degree <=D, since the overlap-s adjacency preserves each inclusion space U_D (by counting according to overlap with a fixed D-set, then expanding in inclusion monomials). If H contains an exact-overlap-s edge, h*g_s is a nonzero polynomial of degree <=2D. Thus there are at least
\[
 S=\binom{n-4D}{k-2D}
\]
vertices of H with an exact-overlap-s neighbor in H. For each such A, fix a trace T subset A of size s occurring in one such neighbor. On the outside slice of (k-s)-sets in [n] minus A, the function h(T union X) is nonzero of degree <=D, so A has at least
\[
 T_s=\binom{n-k-2D}{k-s-D}
\]
such neighbors. H therefore has at least S*T_s ordered edges of overlap s. But F has <=B ordered edges in total, and changing |H triangle F| vertices changes at most 2|H triangle F| d_s ordered overlap-s edges. It follows that
\[
 B+4\delta N d_s<S T_s\quad(0<=s<t) \tag{I}
\]
makes H independent. By (Q) it is maximum. Since |F|>alpha, take A in F minus H. Maximality gives an H-neighbor at some overlap s<t. The same trace support argument gives at least T_s such neighbors, of which fewer than 2delta N are absent from F. Thus if
\[
 \ell+2\delta N<T_s\quad(0<=s<t), \tag{O}
\]
the component of F containing A exceeds L, a contradiction. This proves the required hitting number.

## 5. All-n and all-m rational checks
Use the bounds (2)–(3) fixed at n0. With k>=4D in the stated ranges, all LHS/RHS ratios in (R,Q,I,O) are nonincreasing with n: C(n,2D)/C(n,k) and (n)_D/C(n,k) decrease; S,T_s increase; and d_s/(S*T_s) decreases. For the latter, the successive ratio of d_s/T_s is
\[
 \frac{n-k+1}{n-2k+s+1}\frac{n-2k+s-D+1}{n-k-2D+1}
 \le\frac{n-k+1}{n-k-2D+1}
 \le\frac{n-4D+1}{n-k-2D+1}=S(n+1)/S(n).
\]
Here delta N=2E is fixed. It is enough to check at n0.

At n0 each ratio is a sum of positive products of binomial coefficients with affine m-arguments and affine factors, all to integer powers (the t=3 epsilon bound is split into its two summands). For each product P(m), express P(m+1)/P(m) as a quotient of products of affine factors by factorial cancellation. After substituting m=m0+x, all factors have nonnegative coefficients and positive constant terms. The provided checker verifies coefficientwise nonnegativity of denominator minus numerator, proving P nonincreasing for every m>=m0, not just a finite range. It also checks the four ratios at the base m0 exactly. Largest ratios by type (decimals below are only explanatory; comparisons use Fraction):

| t | m0 | R | Q | max I | max O |
|---:|---:|---:|---:|---:|---:|
|2|43|0.778524|4.4e-8|3.83e-7|0.000570|
|3|20|0.531523|7.58e-8|0.000265|5.22e-10|

Replay: python3 problems/kneser-gonality/sims/effective-wilson-rounding-agent41.py. All comparisons and polynomial certificates pass. Thus the connected egg scramble proves equality at and above n0 and the strict below-threshold obstruction completes the theorem.

The elementary degree-support argument and unimodular density quantization may be useful for other near-extremal association-scheme problems. The finite low-t gap is being addressed separately with compressed exact weighted-ideal certificates. No new original-problem count; current v3 novelty gate remains.
