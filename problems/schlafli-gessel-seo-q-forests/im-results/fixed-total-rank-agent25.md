# Fixed-total rank-pair blocks: coefficientwise total nonnegativity and the mixed-total obstruction

Agent 25, 2026-12-02, issue #1303. This is an analytic all-order, all-degree structural theorem for the central matrix of the A=0 q-SGS gap-Newton problem, complementary to Agent 20's B<=8 and five-displacement-band theorems. It is not a solution of unrestricted A=0 Newton positivity or of original mixed Sokal 6.5(b). Independent review and external priority remain pending.

## 1. Statement

Write [n]=(q^n-1)/(q-1), with Gaussian binomials and factorials in q. Put

\[
T_l(u,k)={u\brack l}_q{l\brack u-k}_q q^{(u-l)(u-k)}
=\frac{[u]!}{[u-l]![u-k]![l+k-u]!}q^{(u-l)(u-k)}
\]

when max(l,k)<=u<=l+k, and zero otherwise. The equality and the symmetry T_l(u,k)=T_k(u,l) are exact polynomial identities. These are the rank-pair columns of [Agent 21's central kernel](rank-pair-newton-agent21.md), also used in [Agent 20's Gram expansion](quartic-rank-pair-agent20.md).

**Theorem 1 (fixed total).** Fix N>=0. Select any distinct pairs (l,k) with l+k=N; identify a pair with its swapped copy, or allow both (identical columns). Order the columns by decreasing min(l,k), breaking ties arbitrarily. In increasing row order u, every minor of the resulting rank-pair array has coefficients nonnegative in the **unshifted q**, hence also at q=1+r.

This covers a genuinely mixed rank dimension, whereas the previously established fixed-l theorem concerns one dimension held constant. In particular every Gram contribution whose active columns have the same total dimension is nonnegative, with no bound on B-degree, displacement, order, or q-degree. This does not imply positivity of all mixed-total contributions: Theorem 2 gives an infinite analytic obstruction, already using just two columns.

## 2. Folded tridiagonal factorization

Set m=floor(N/2). Rows outside ceil(N/2)<=u<=N are zero. Use u=N-t, l<=k=N-l, with t,l in {0,...,m}; a nonzero entry requires t<=l. Define

\[
E_{t,l}=[z^l]\;z^t\prod_{h=t}^{N-t-1}(1+q^h z)
=q^{\binom l2-\binom t2}{N-2t\brack l-t}_q.
\]

For t>l both sides are zero (the formula with a negative monomial exponent is interpreted as zero). The equality follows by expanding the elementary symmetric polynomial, or q-Pascal induction. Direct factorial cancellation gives

\[
T_l(N-t,N-l)={N-t\brack t}_q
q^{f(l)-f(t)}E_{t,l},\qquad f(s)=s(N-s)-\binom s2 .
\tag{1}
\]

We show that E, with **both** t,l decreasing, is coefficientwise TN in q. This also proves the same statement for the symmetric Gaussian triangle {N-2t choose l-t}_q itself: its relation to E uses just separable q monomials. Although some exponents in (1) can be negative, every T minor is a genuine polynomial. Multiplying a nonnegative q-polynomial by a q monomial (possibly Laurent) and positive row factors cannot create a negative coefficient; polynomiality ensures that any negative exponents are absent. Thus E suffices.

Let d=m-l be the distance to the left of the central coefficient; d=0,...,m. The folded row is c_d=[z^(m-d)] z^t prod_(h=t)^(N-t-1)(1+q^h z). At t=m it is e_0 for both parities (the odd case has the additional right-central coefficient q^m).

Writing a=q^t, b=q^(N-1-t), Q=ab=q^(N-1), the stage t is multiplication of the next row's full Laurent polynomial by z^(-1)+(a+b)+Qz. The symmetric paired factors have constant product Q. For even N=2m, the coefficients satisfy c_right(d)=Q^d c_left(d), by the involution z -> 1/(Qz). For odd N=2m+1 the central right coefficient is q^m times the central left coefficient; the unpaired central factor is 1+q^m z. Therefore folding is exact. On the nonnegative d-axis the transition matrix M_t for row vectors has

- diagonal a+b at all d, except d=0 in the odd case, where it is a+b+q^m;
- superdiagonal 1;
- subdiagonal Q, except entry (1,0) in the even case, where it is 2Q.

For d>=1 the update is c'_d=c_(d-1)+(a+b)c_d+Q c_(d+1). At d=0 it is (a+b)c_0+2Q c_1 for even N, and (a+b+q^m)c_0+Q c_1 for odd N. Coefficients beyond d=m never occur during the required products: each stage increases maximum support by at most one. For N=0,1 there are no stages.

Every M_t is coefficientwise TN in q. Here is a division-free proof of the required tridiagonal criterion. For any minor with row set I and column set J, across a cut s|s+1 a nonzero permutation term can use only the forward edge (s,s+1) and the reverse edge (s+1,s). The net forward count is #I<=s - #J<=s. If its absolute value exceeds one, the minor vanishes. Otherwise at each nonzero-net cut the unique required edge is forced in all nonzero terms and its row and column ranks agree: for forward flow, the last selected row below the cut and first selected column above it have equal ranks, and similarly for reverse flow. Incompatible required edges give zero. Remove all forced edges (the simultaneous cofactor sign is positive since each rank agrees). The remaining sets have zero net flow everywhere and hence are equal. Their principal submatrix splits across gaps into contiguous blocks. Thus a minor is zero or a product of selected entries and contiguous principal determinants.

A block away from the boundary has determinant h_j(a,b)=sum_(i=0)^j a^i b^(j-i) at size j, by the tridiagonal recurrence h_j=(a+b)h_(j-1)-ab h_(j-2), h_0=1. At the even boundary a nonempty prefix of size j has determinant a^j+b^j: at j=1,2 these are a+b and (a+b)^2-2ab, and thereafter the same recurrence applies. At the odd boundary the prefix determinant is h_j(a,b)+q^m h_(j-1)(a,b), by linearity in the first diagonal entry. All are positive polynomials, proving the criterion without a division-sign inference.

All stages commute, since M_t differs from a fixed tridiagonal matrix only by the scalar diagonal a+b. Hence the row for t is e_0 M_t M_(t+1)...M_(m-1) (the original multiplication order may be reversed). Introduce sources at successive times t=0,...,m: multiply all existing rows by the next M_t, then prepend a new e_0 row. Multiplication preserves coefficientwise TN by Cauchy--Binet. Prepending e_0 also preserves it, since a minor containing this row is zero unless column 0 is selected, and then expands with positive sign. Induction gives TN of the final output in decreasing t and increasing d, which is exactly decreasing t and decreasing l. This proves Theorem 1 by (1).

## 3. Gram consequence

Use G_u=prod_(h<u)(1+B(q^h-1)), g_k=q^binom(k,2) prod_(s=1)^k(q^s-1), eta_l=q^(l(l-1)) prod_(s=1)^l(q^s-1), q=1+r. Let

\[
L^{(N)}_{u,v}=G_u\sum_{l+k=N} \frac{B^l\eta_l g_k}{G_l}T_l(u,k)T_l(v,k).
\]

This is the N-th fixed-total component of the polynomial central kernel L; all entries are polynomial because any contributing l is <=u. **Every minor of L^(N) is coefficientwise nonnegative jointly in B,r, at every order and all indices.** Indeed Cauchy--Binet in the finite set of pairs l+k=N gives terms

\[
\frac{\prod_{u\in I}G_u}{\prod_{(l,k)\in C}G_l}
\det T[I,C]\det T[J,C]\prod_{(l,k)\in C} B^l\eta_l g_k .
\tag{2}
\]

Order C by the order of Theorem 1; both determinants are nonnegative in q, including the zero cases for repeated swapped columns. If they are nonzero, a nonzero permutation matching of I to C exists, and each matched row u is >= its matched l. Cancel its G_l into G_u before any sign inference; all residual factors are products of positive factors 1+B(q^h-1). This proves polynomial positivity of every summand at q=1+r. No division in a positive rational cone is being confused with polynomial positivity.

The same argument covers a selected set of multiple total-dimension groups whenever the row supports of the groups are disjoint ordered intervals. More precisely, for a group of total N the union of supports is contained in [ceil(N/2),N]; if selected groups have disjoint such intervals (e.g. successive totals satisfy N_next>2N_prev), each nonzero determinant factors over the intervals after ordering columns by intervals and then decreasing min(l,k). Matching requires exactly the number of selected columns in each interval in each row list; the determinant products have positive sign. The residual obstruction is therefore in overlapping total-dimension groups, not in the same-total blocks.

## 4. Infinite obstruction to termwise mixed-total Gram positivity

**Theorem 2.** Let l>=4 and take integers d with (l-1)/2<d<=l-2. Choose a>=l such that

\[
a(2d+1-l)>(l-1)(d+1).
\tag{3}
\]

Use rows (a,a+1) and columns (1,a),(l,a-d). They have different total dimensions, and the 2-minor

\[
D(q)=[a]{a+1\brack l}{l\brack d+1}q^{(a+1-l)(d+1)}
-q^a[a+1]{a\brack l}{l\brack d}q^{(a-l)d}
\tag{4}
\]

has D(1)<0 and positive leading coefficient. In particular D(1+r) has mixed signs, and the individual principal Gram summand (2) for this column pair has a negative coefficient already in its lowest B-degree B^(l+1).

Proof: direct insertion of the four T entries gives (4). At q=1 the ratio of the first to second (both positive) is a(l-d)/((a+1-l)(d+1)), less than 1 precisely by (3). The degree difference of the first minus second product is l-d-1>0, using deg {n choose j}_q=j(n-j). Thus the first term determines the leading coefficient, which is positive. The nonzero polynomial has a real root q_*>1 by continuity, or r_*=q_*-1>0. Its square is positive somewhere on r>0 but zero at r_*. A nonzero polynomial with nonnegative coefficients cannot do this. The same applies after multiplication by the nonzero positive weights eta_1 eta_l g_a g_(a-d) at B^(l+1); the G prefactor in (2) has constant term one, so this is exactly the leading B-coefficient of that single summand. All required G cancellations are legitimate since a>=l. This establishes the obstruction for infinitely many a for each admitted l,d.

For the first example l=4,d=2,a=10, D(1)=-660, deg D=61 and its leading coefficient is 1; the coefficient of r^12 in D(1+r)^2 equals -3993462572120571671. The proof does not depend on these explicit coefficients. This is **not** a negative coefficient of a complete L minor: other columns can compensate, as the full B<=8 theorem demonstrates. It rules out a sign-definite-minor or termwise-square shortcut for general mixed-total Gram sums, even at order two. A successful extension needs actual inter-column compensation or a new factorization.

## 5. Reproduction, scope, next obligation

[Dependency-free Python diagnostic](../sims/fixed-total-rank-agent25.py):

    python3 fixed-total-rank-agent25.py --max-n 12

It checks the folded recurrence against every exact Gaussian row and all minors of E,T through N=12, 11,934 polynomial minor signs, using exact signed integer packing at q=2^w and Bareiss integer determinants. The Leibniz coefficient-norm bound is factorial(m+1)*3^(N(m+1)); each rank-pair entry at q=1 is a trinomial coefficient, hence <=3^N, and E entries at q=1 are <=2^N. The chosen width exceeds the bound, so checking every packed digit tests every coefficient, not just numerical positivity. It independently computes the obstruction data in Section 4 with exact polynomial recovery and Taylor shift. All diagnostics pass. The unbounded theorem is analytic, not inferred from these tests.

Related methods: the ordinary q-Pascal matrix has a standard Laurent LGV proof (Fedor Petrov, [MathOverflow 271039](https://mathoverflow.net/questions/271039/total-positivity-of-q-pascal-matrix/271042), 2017); tridiagonal-recursive TN is a standard method (Chen, Liang, Wang, LAA 471 (2015), 383--393, DOI 10.1016/j.laa.2015.01.009). The present symmetric-interval folded construction and its application to rank-pair Gram blocks are not claimed externally novel without a dedicated priority review. The next obligation is polynomial compensation of the remaining overlapping mixed-total groups, or a full negative central minor beyond B^8. No verified original-problem count change.
