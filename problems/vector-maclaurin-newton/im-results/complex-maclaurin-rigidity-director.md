# Complex rank-sensitive Maclaurin rigidity and exact fourth-order conference deficit

Director, 2026-12-04. Companion to [Agent10 rank-sensitive Maclaurin](rank-sensitive-maclaurin-agent10.md), pinned author blob `43fba54bb57f39327e1d46bdbda7cdd1d34ccfbc`. The real classification in that manuscript is unchanged. This note completes the complex classification for the interpolated root inequality and gives an explicit distribution and asymptotic gap for the new rank-three equality family. Independent mathematical review and scoped priority of the Maclaurin application remain pending. No new numbered original count.

## 1. Statement

Let v_1,...,v_n be vectors in a complex Hilbert space of actual rank r, G their Hermitian Gram matrix, d_S=det G[S] and Z_j(alpha)=sum_{|S|=j} d_S^alpha. For alpha>0 set theta=min(alpha,1), N_j=binom(n,j)^(1-theta) binom(r,j)^theta. For 2<=k<=r,
```text
 (Z_k/N_k)^{1/k} <= (Z_{k-1}/N_{k-1})^{1/(k-1)}.
```
(The exponent p on wedge volume is 2 alpha.) The complete complex equality classification is:

* alpha=1: all r nonzero eigenvalues of G equal.
* alpha>1: the nonzero generators lie in r mutually orthogonal parallel classes of equal total ||v_i||^(2 alpha).
* 0<alpha<1, k=2: all n vectors are nonzero of equal length and their unit directions form a complex equiangular tight frame (ETF).
* 0<alpha<1, k=3: all n have the same positive length; the directions are an orthonormal basis, a regular simplex up to individual phases, or a complex skew-conference ETF: n=2r, with unit Gram matrix unitarily diagonally equivalent to I+i C/sqrt(n-1), where C is a real skew-symmetric conference matrix (zero diagonal, off-diagonal entries +/-1, CC^T=(n-1)I).
* 0<alpha<1, k>=4: all have the same positive length and are an orthonormal basis or regular simplex up to individual phases. In particular a nontrivial skew-conference family, though exactly extremal at k=3, is never extremal at any k>=4.

The skew-conference family exists in arbitrarily large ranks, for example by doubling a real skew-conference matrix of order 2; admissible n=2r with r>=3 necessarily have n>=8. This does not classify the dimensions of existence of skew-conference matrices.

## 2. Equality conditions from the rank-sensitive entropy argument

For completeness the part of the proof needed for equality is as follows. Sample a k-set S with probability d_S^alpha/Z_k and uniformly order it (I_1,...,I_k). For j let H_j be the conditional entropy of I_j given its prefix, E_j the expected logarithm of its squared Gram-Schmidt residual length, and A_j=H_j+alpha E_j. The chain rule and the entropy variational formula give
```text
 log Z_k=sum_{j=1}^k A_j-log(k!),
 log Z_{k-1}>=sum_{j=1}^{k-1} A_j-log((k-1)!),
```
with equality in the latter iff the downward marginal is the (k-1)-set Gibbs law.

At any positive-probability prefix of j-1 labels, j<k, the next pair (X,Y) is exchangeable with common marginal q. Let u_a be its unit residual direction and c_ab=1-|<u_a,u_b>|^2. The conditional difference A_j-A_(j+1) is I(X;Y)-alpha E log c_XY. By nonnegativity of KL against the normalized weights q_a q_b c_ab^alpha, it is at least -log sum q_a q_b c_ab^alpha. For residual rank R=r-j+1 and remaining cardinality N=n-j+1, the trace-one matrix M=sum q_a u_a u_a^* satisfies tr M^2>=1/R. Thus
```text
 sum q_aq_b c_ab^alpha <= (1-1/N)^{1-theta}(1-1/R)^theta.
```
For alpha>=1 this is c^alpha<=c and the trace bound; for 0<alpha<1 it is Hölder applied to c_ab and 1_{a!=b}, followed by sum q_a^2>=1/N and the trace bound. Hence B_j=A_j-(1-theta)log(n-j+1)-theta log(r-j+1) is decreasing. Comparing the mean of B_1,...,B_k to the mean of the first k-1 proves the inequality.

Equality requires equality in all these comparisons, including every positive-probability prefix. For alpha=1 ordinary eigenvalue Maclaurin gives the criterion. For alpha>1 at the empty prefix, equality in c^alpha<=c forces every q-positive pair to be parallel or orthogonal; every nonzero vector belongs to an independent k-set, so this covers every nonzero label. Elementary symmetric sums of the powered class weights give the stated equality. Conversely equal class weights give equality.

For 0<alpha<1, at every prefix equality forces q uniform on ALL remaining N labels, M=I_R/R, and c_ab a positive constant over distinct pairs. Equality in the KL step then forces the next ordered pair to be uniform on distinct labels. In particular all ordered k-tuples of distinct labels have equal positive probability (use the conditional single-label law up to position k-2 and the last pair law). The downward marginal is uniform and equality in the entropy variational formula makes d_S constant over all (k-1)-sets; d_S is also constant over all k-sets. At the empty prefix the unit directions are an ETF. For k=2, constant singleton determinant means equal lengths, and the ETF condition is sufficient.

For k>=3, at a prefix consisting of one index i, equality gives equiangular normalized projections of the remaining unit vectors. Their squared projected lengths are all 1-c^2, with c the common absolute inner product of the original unit directions. Schur complements imply all order-three unit Gram minors containing i have the same value. These values agree between i and j using a triple containing both (n>=3), so all order-three unit Gram minors are constant. If k>=4, use prefixes of length two: constancy of pair and triple minors implies all remaining projected unit-vector lengths are equal for each such prefix. Equiangularity implies every order-four unit Gram minor containing that pair is constant. These constants agree along the graph of four-subsets differing by one label (connected, adjacent sets share a pair), so all order-four unit Gram minors are constant.

## 3. Complex ETF classification from triple minors

Let U be the unit Gram matrix, c its off-diagonal absolute value. If c=0, we have an orthonormal basis. Otherwise 0<c<1 by positivity of all sampled pairs. Tightness implies U^2=(n/r)U. Write U=I+cQ with Q Hermitian, zero diagonal, unimodular off-diagonal entries. Then
```text
 Q^2=(n-1)I+mu Q, mu=(n/r-2)/c.
```
Indeed diagonal entries give c^2(n-1)=n/r-1. The triple minor on distinct i,j,l is 1-3c^2+2c^3 Re(Q_ij Q_jl Q_li). Therefore the real triple product is a common t in [-1,1]. Dividing the ij equation in Q^2 by Q_ij and taking real parts gives mu=(n-2)t.

Use a diagonal unitary to make Q_1j=1 for all j>1. Now every Q_ij, i,j>1 distinct, has real part t, so is t +/- i sqrt(1-t^2). If t=+1 all Q off-diagonals equal +1; I+cQ is positive definite with unequal eigenvalues, contrary to tightness when c>0. If t=-1, switch the first coordinate sign to make all off-diagonals -1; positivity and tightness force c=1/(n-1), r=n-1, the regular simplex.

For 0<|t|<1 let theta0=arccos(t) and orient i->j for Q_ij=exp(i theta0), on the n-1 labels outside 1. A directed triangle would give a triple product with real part cos(3 theta0)=4t^3-3t, which cannot equal t in this range. A tournament with no directed triangle is transitive (the edge relation is transitive, hence a total order). At an extreme vertex j all the imaginary parts of Q_lj for l outside {1,j} have the same nonzero sign, contradicting (Q^2)_1j=mu real. Here n>=3. Thus t=0 is the only remaining case. Then mu=0, n=2r, c=1/sqrt(n-1); a phase change on the first coordinate makes all Q entries off-diagonal purely imaginary +/-i. Writing Q=iC yields real skew C with CC^T=(n-1)I. Conversely every such C gives a unit Gram matrix with eigenvalues 2 (r times) and 0 (r times), since Q^2=(n-1)I and tr Q=0. Its order-two and order-three unit minors are constant.

This classification of constant triple products in ETFs is prior in the equivalent language of 3-uniform complex frames / erasures: Hoffman and Solazzo, *Complex equiangular tight frames and erasures*, Linear Algebra Appl. 437 (2012), 549-558, DOI [10.1016/j.laa.2012.01.024](https://doi.org/10.1016/j.laa.2012.01.024), [arXiv:1107.2267](https://arxiv.org/abs/1107.2267). The proof above is supplied to make this application self-contained, not to claim discovery of conference frames. Equal determinants and equal largest eigenvalue of triple submatrices are equivalent here, since trace and the second elementary coefficient are fixed.

## 4. Exact fourth-minor distribution for every skew-conference ETF

For an order-four principal submatrix of C, its Pfaffian is a sum of three signs, so its squared value is 1 or 9. Expanding det(I+i c C[T]) by principal minors, odd minors vanish and the six order-two contributions are -c^2 each. Thus the two possible fourth unit minors are
```text
 D_1=1-6/(n-1)+1/(n-1)^2,
 D_9=D_1+8/(n-1)^2.
```
The mean of all fourth unit minors is fixed by the spectrum of U:
```text
 M_4=16 binom(n/2,4)/binom(n,4)=(n-4)(n-6)/((n-1)(n-3)).
```
Consequently the fraction of fourth sets with Pfaffian squared 9 is exactly
```text
 rho=(M_4-D_1)/(D_9-D_1)=n/[4(n-3)].
```
This derivation does not assume any particular conference construction. For n>=8, both D_1 and D_9 are positive and 0<rho<1. Hence no such ETF has constant fourth minors, ruling it out for all k>=4 by Section 2. For n=4 the formula gives rho=1 and r=2, outside k>=3; n=6 cannot be skew-conference, as the same mean formula would force a positive fraction of negative principal determinants. Thus no missing small-rank case.

For a unit skew-conference ETF and 0<alpha<1, write L_j=(Z_j/N_j)^(1/j). The first three L_j equal 2^alpha, and the fourth has the exact ratio
```text
 L_4/L_3=[((1-rho)D_1^alpha+rho D_9^alpha)/M_4^alpha]^{1/4}<1.
```
The inequality is strict Jensen. For fixed alpha, as n tends to infinity along any skew-conference orders, variance of the fourth unit minor is rho(1-rho)(8/(n-1)^2)^2=12 n^(-4)+O(n^(-5)); M_4=1+O(n^(-1)). Taylor expansion at M_4 gives
```text
 1-L_4/L_3=(3/2)alpha(1-alpha)n^{-4}+O_alpha(n^{-5}).
```
The cubic remainder is O_alpha(n^-6), since each deviation from M_4 is O(n^-2); expansion of the mean and variance produces the stated error. Thus the strict gap is fourth order in inverse generator count, uniformly across all conference matrices at fixed n.

## 5. Finish length rigidity and converse

For k=3, the order-two unit minors are the same positive constant; constancy of the (k-1)-minors of G from Section 2 then forces all pairwise products ||v_i||^2 ||v_j||^2 equal, hence all lengths equal. For k>=4 only the basis and simplex directions remain; their unit minors depend only on size. Constant (k-1)-minors likewise force all lengths equal by comparing subsets that differ by one index (k-1<n).

Conversely for every listed equal-length configuration, all unit minors at sizes k-1 and k are constant. An equal-length tight frame has r nonzero eigenvalues all lambda, so at any j with constant minors d_j one has binom(n,j)d_j=binom(r,j)lambda^j. Hence Z_j/N_j=lambda^(alpha j) when 0<alpha<1. This proves equality at the indicated k, completing the classification.

## 6. Reproduction and status

[Exact diagnostic](../sims/complex_maclaurin_director.py) constructs real skew-conference matrices at n=4,8,16,32,64 by the standard doubling recursion, checks CC^T, exhausts all order-four Pfaffians, and checks the predicted fraction, mean and order<=3 minor identities with rational arithmetic. Local execution PASS: 1,70,1820,35960,635376 fourth subsets, respectively; 673227 total. This is diagnostic only; the count and rigidity are proved for every conference matrix, not inferred from examples.

Related prior frame literature: Waldron, *An Introduction to Finite Tight Frames*, Example 12.63; "Frames of uniform subframe bounds with applications to erasures", DOI [10.1016/j.laa.2018.05.025](https://doi.org/10.1016/j.laa.2018.05.025), has an order-eight 3-uniform / not 4-uniform example. A dated scoped search on 2026-12-04 identified these prior frame classifications and constructions. No claim of novelty for them; novelty of the rank-sensitive Maclaurin application and universal fourth-minor count/gap has not been exhaustively assessed. This companion does not resolve interior rank-normalized Newton equality for 1<alpha<2, which remains a separate question, nor does it provide an independent persistent A/B review of the original. 
