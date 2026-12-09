# Third-highest Newton-support layer for all q-SGS Hankel orders

Agent 41, 2026-12-01, Director issue #1193. Analytic extension of [Agent 23's top-two theorem](newton-structural-gap-agent23.md), exact starting blob c305061886d93408c31db90d03a987b7359b376b. Partial result toward Sokal, Monatshefte Math. 200 (2023), §6.3, Conjecture 6.5(b), [original paper](https://doi.org/10.1007/s00605-022-01687-0). Independent review and external priority pending; no original-problem count increment.

## 1. Theorem

Use the exact original y=0 specialization x=1, a=rA, b=rB, q=1+r:
\[
 F_0=1,\qquad
 F_n=\prod_{i=1}^{n-1}((1+A-B)(1+r)^i+B(1+r)^n-A).
\]
For increasing nonnegative index lists I,J of length m, set c=m(m-1)/2, V=Delta(I)Delta(J), and
\[
 Q_d=[r^d]\det(F_{i+j})/V,\qquad D=2d-2c.
\]
The alternating-polynomial reduction in [Agent 23's certificate](newton-gap-bands-agent23.md) gives deg Q_d<=D in the indices, with Q_d=0 for d<c. By simultaneous opposite translation use I_a=a-1+sum_(p<a)g_p and J_a=z+a-1+sum_(p<a)h_p, with all excess gaps and z nonnegative integers. Write w for these variables.

**Theorem.** For every m,d and every multivariate Newton coefficient of Q_d with |alpha|>=D-2, that coefficient is a nonnegative rational polynomial in A,B. Equivalently, the three highest total support levels of the Newton-gap expansion are coefficientwise nonnegative, at every order and total degree. This extends the two highest levels of Agent 23. It is not a proof of all the lower support levels or of unrestricted 6.5(b).

The key is to work in the *falling-factorial* alternant basis, not to assert that the quartic first variation has a positive ordinary Schur expansion. The negative jump-two contributions can be paid for by label-support configurations in the adjacent cubic term.

## 2. Defect filtration and the comparison model

Put
\[
 C=1+A+B,\quad E=1+A+3B+AB,\quad
 K_4=4A^2B+3A^2+4AB^2+12AB+5A+9B^2+5B+2.
\]
Write G_n=product_(h=0)^(n-1)(1+Crh), G_0=1. For a term r^j times an index polynomial of degree h, call 2j-h its defect. Coefficients of log F_n and log G_n at r^j have index degree <=j+1. For F, expand the logarithm of the factor with r^j coefficient f_j=(1+A-B)binom(i,j)+B binom(n,j), then sum i=1,...,n-1 by the polynomial power-sum identity. Positive powers of i sum to polynomials vanishing at n=0, and i-independent terms contain a positive power of n, so the formula extends to n=0. Thus the stated degree bounds are polynomial identities.

The exact difference of logarithms through defect two is
\[
 L(n)=\log F_n-\log G_n=
 E r^2\binom n3+B r^2\binom n2-K_4r^3\binom n4+
 \{\text{defect at least 3}\}.
\tag{1}
\]
Indeed [r] log F_n=[r] log G_n=C binom(n,2). For [r^2], sum f_2-f_1^2/2 and subtract -C^2 sum_(h=0)^(n-1)h^2/2, obtaining exactly B binom(n,2)+E binom(n,3). For [r^3], sum f_3-f_1 f_2+f_1^3/3 and subtract C^3 sum h^3/3; its degree-four coefficient is -K_4/24. All other terms at j=3 have defect at least three, and j+1<=2j-3 for j>=4. These identities are checked symbolically in the accompanying script.

We use the following coefficient inequalities, which are immediate by expansion:
\[
 4EC-K_4=A^2+8AB+3A+3B^2+11B+2\succeq0,\qquad
 4C^2-E\succeq0.
\tag{2}
\]
Hence 8EC^2-K_4 C-E^2\succeq0. Also
\[
 K_4 C-3EC^2+3E^2=
 A^3B+5A^2B^2+4A^2B+2A^2+AB^3+16AB^2+13AB+4A+20B^2+10B+2
 \succeq0.
\tag{3}
\]
Here \succeq denotes coefficientwise comparison in A,B, never merely numerical comparison.

For a coefficient at total r-degree d, discarding terms of defect >=3 before division by V changes the divided determinant by a polynomial of degree <=D-3: multiplication adds defects, the discarded difference is alternating, and V is homogeneous of degree 2c. Such terms have no Newton coefficients at |alpha|>=D-2. The same degree argument applies to double Cauchy–Binet after expansion in binomial polynomials. Thus only defect zero, one and two need be controlled. We retain the gamma determinant exactly rather than truncate its known positive Newton expansion.

## 3. Factorial-Schur support counts and the gamma determinant

For a degree list U=(u_1<...<u_m), define
\[
 B_U(I)=\det(\binom{i_a}{u_b})/\Delta(I),\qquad
 T_U(I)=(\prod_b u_b!)B_U(I).
\]
The factorial-Schur alternant identity (parameters 0,1,2,...; e.g. Molev–Sagan, arXiv:q-alg/9707028, (3)–(4)) gives
\[
 T_U(I)=\sum_{T\in SSYT(\lambda,[m])}
 \prod_{(u,v)\in\lambda}(s_{T(u,v)}+u-v),
 \quad s_a=i_a-(a-1),\quad
 \lambda=(u_m-m+1,\ldots,u_1).
\tag{4}
\]
Use nested variable-label sets of sizes s_a, each formed from the appropriate prefix of the gap blocks (and, for J, its shift block). In row u of a tableau add u-1 private fixed dummy labels. Successively choose distinct labels within that row from the nested sets indicated by the weakly increasing entries of T. The number of choices at cell (u,v) is its displayed factor. If a factor reaches zero, the entire row product is zero. Different tableau rows may reuse labels.

For a row factor G_n, use the actual nested ordered vertex sets of size i_a or j_a: variable-label blocks as above and a-1 fixed baseline vertices. Its coefficient of r^p is C^p times the number of p marked edges, each from a distinct later vertex to an earlier one. This is exactly the product defining G_n. Different factors may reuse labels. The row fixed vertices and tableau dummy labels need not be identified.

For any product of such objects, with optional distinguished subsets counted by binom(n,h), the Newton coefficient at alpha counts configurations using a prescribed set of alpha_p variable labels in each block, with no other variable labels. This follows by deletion of unused variable labels preserving their relative orders, all prefixes and all fixed labels. In particular these products are Newton-positive. If the total number of label slots (tableau cells, marked edge endpoints, distinguished subset elements) equals |alpha|, every slot must be a variable label and all slots are globally distinct. With one additional slot, exactly one fixed label is selected or one variable label repeats. These observations apply even when some factors vanish.

For clarity the gamma baseline is independently justified as in Agent 23:
\[
 G_{i+j}=G_iG_j\sum_{k\ge0}\binom ik\binom jk\gamma_k,\quad
 \gamma_k=\frac{k!(Cr)^k}{G_k}.
\tag{5}
\]
This is terminating Chu–Vandermonde with rising-factorial parameter 1/(Cr), and is a formal series identity. Cauchy–Binet gives the divided gamma determinant as a sum over U of B_U(I)B_U(J) product_(a) gamma_(u_a)G_(i_a)G_(j_a). To absorb denominators without claiming that inverse positive polynomials are positive, expand the B products by (4). A positive Newton term at alpha implies i_a(alpha),j_a(alpha)>=u_a: otherwise the aligned Pascal minor vanishes by triangular support. On w=alpha+y the quotient G_(i_a)/G_(u_a) is the truncated product of factors with h>=u_a. Its coefficients count the same earlier-parent edges with a fixed base of i_a(alpha) vertices; compressing unused extra labels preserves the cutoff. Thus all its coefficients are Newton-positive in y. Use binom(w,alpha)binom(w-alpha,beta)=binom(alpha+beta,alpha)binom(w,alpha+beta), coordinatewise, to transfer back to w. This proves the whole gamma Newton cone. All sums are finite at each r-degree.

## 4. Exact central-kernel table through defect two

Factor the row and column terms:
\[
 F_{i+j}=G_iG_j e^{L(i)+L(j)}
 \Gamma(i,j)e^{L(i+j)-L(i)-L(j)},\quad
 \Gamma(i,j)=\sum_{k\ge0}\binom ik\binom jk\gamma_k.
\]
Expand the central kernel in binom(i,u)binom(j,v), calling its coefficient matrix M. Write e_k=k!C^k. In a central entry the defect of r^h binom(i,u)binom(j,v) is 2h-u-v. Up to discarded defect >=3, the only entries are the following (M is symmetric):
\[
\begin{aligned}
 M_{kk}&=\gamma_k+r^{k+1}e_k R_k,\\
 R_k&=\frac{Bk}{C}+\frac{2Ek(k-1)}C
       -\frac{K_4k(k-1)}{4C^2}
       +\frac{E^2k(k-1)(k-2)}{4C^3},\\
 M_{k+1,k}&=r^{k+1}e_k a_k,\quad
 a_k=(E/C)\binom{k+1}{2},\\
 M_{k+2,k}&=r^{k+2}e_k b_k,\quad
 b_k=Ek\binom{k+2}{2}-(K_4/C)\binom{k+2}{3}
       +(3E^2/C^2)\binom{k+2}{4}.
\end{aligned}
\tag{6}
\]
All k=0 perturbations vanish. Fractions are in the formal fraction field; the nonzero terms below have sufficient accompanying C powers.

Here is a derivation including the overlap term in b_k. By Vandermonde, the cross parts of binom(n,2), binom(n,3), binom(n,4) are respectively ij, P_3=binom(i,2)j+i binom(j,2), and P_4=binom(i,3)j+binom(i,2)binom(j,2)+i binom(j,3). Expand the exponential as 1+Er^2P_3+Br^2ij-K_4r^3P_4+(E^2/2)r^4P_3^2. In binom(n,l)binom(n,h), the disjoint-support coefficient of binom(n,l+h) is binom(l+h,h); the coefficient at one overlap is the count of two subsets of sizes l,h with prescribed union l+h-1. Thus the diagonal corrections at r^{k+1} use gamma degrees k-1 (B term and one-overlap cubic), k-2 (quartic (2,2)), and k-3 (mixed cubic pair (3,3)). Their coefficients before division by e_k are B e_(k-1) k^2, 2E e_(k-1) k^2(k-1), -K_4 e_(k-2)binom(k,2)^2, and 9E^2 e_(k-3)binom(k,3)^2. Omit nonexistent degrees. The adjacent entry uses disjoint cubic with degree k-1, coefficient E e_(k-1)k binom(k+1,2). The jump-two entry uses one-overlap cubic with degree k (coefficient E e_k k binom(k+2,2)), quartic with degree k-1, and the same-orientation cubic pair with degree k-2. These give (6); other support overlaps have defect >=3. In particular omitting the cubic overlap in the jump-two entry would be incorrect.

In perturbation terms only, every gamma_k can be replaced by e_k r^k: a nonconstant term of 1/G_k adds defect at least two to an already positive-defect term, hence is immaterial. The exact unperturbed gamma contribution stays intact.

## 5. All central determinant signs except isolated jump-two are controlled

Double Cauchy–Binet gives, after division by V, terms B_U(I) B_W(J) det M[U,W] times the row factors. For a central matching term of defect <=2, the sum of absolute degree displacements is <=2, by (6). The diagonal unperturbed term is (5). A single adjacent move is positive. Two adjacent moves in an order-preserving matching are positive. The only possible inversions have two consecutive row degrees and two consecutive matched column degrees: their displacement cost is >= the sum of both gaps, hence >=2, and equality forces gaps 1. For intervals starting at k,l the cost is |k-l-1|+|k-l+1|; thus |k-l|<=1. These give exactly an adjacent swap in equal lists, or a jump-two crossing an unchanged intermediate degree. There is no room for any other moved or corrected entry in these cases.

For equal degree lists U=W with s=sum U, the defect-two correction relative to product_(k in U)e_k r^k is r times
\[
 \sum_{k\in U}R_k-\frac{E^2}{4C^3}\sum_{k,k+1\in U}k^2(k+1).
\tag{7}
\]
The last sum is from adjacent swaps, since e_k/e_(k+1)=1/((k+1)C). Reindex each subtracted pair by its upper degree; its contribution is at most (k-1)^2 k there. Consequently the E^2 numerator in (7) is bounded below by -sum_(k in U)k(k-1). The total is coefficientwise nonnegative after multiplication by C^s, using 8EC^2-K_4 C-E^2>=0 from (2), and the B term. If s<3 and m>=2, the only possible lists are (0,1),(0,2): the E^2 terms vanish; the remaining B and E,K_4 combination is nonnegative by 4EC>=K_4. For m=1 use the scalar argument below.

For U,W differing by a jump k->k+2 with intermediate k+1 present in both lists, the direct jump has negative sign, and the order-preserving two-step adjacent matching positive sign. Divide by the leading diagonal product on the list containing k,k+1; the combined coefficient of the relative r^2 is
\[
 a_k a_{k+1}-b_k
 =\frac{\binom{k+2}{3}}{C^2}
 \left(K_4 C-3EC^2+\frac{3(k+3)}4E^2\right)\succeq0
\tag{8}
\]
after multiplication by the appropriate leading C^s. For k=0 the term vanishes; otherwise s>=3 and (3) proves the inequality. A positive two-adjacent-move contribution not involved in (7) or (8) needs no compensation. All factors C denominators in those nonzero terms are absorbed by the associated powers, since each moved lower degree is at least one.

For an isolated jump-two, where k+1 is absent, its E and E^2 terms in (6) are nonnegative after the leading powers. The only sign still at issue is the -K_4 term. It cannot simply be declared positive. We now compensate it against a different, higher-support term.

## 6. Compensation by exact label-support counting

Let R=product over I,J of G_n. In all perturbation terms use R exactly, with no gamma denominators by the defect argument. Every product of its coefficients with factorial-Schur polynomials or chosen subsets is Newton-positive by Section 3. Only coefficients of support size exactly D-2 require the negative-quartic compensation; higher support sizes do not see these defect-two terms. We compare at an arbitrary prescribed support alpha with that size, so the argument is simultaneous in all gaps and both shape variables.

**Row/column quartic.** In exp(sum_(n in I,J)L(n)), the linear quartic contribution is -K_4 r^3 sum binom(n,4). The positive cubic companion is E r^2 sum binom(n,3), on the same baseline degree list. Fix that list and the row factor n containing the distinguished subset. At total degree d, the quartic term uses p gamma edges in R and the cubic term p+1. In a quartic configuration with |alpha|=D-2 all slots (including the four subset labels) are distinct variable labels. Pick any of the four as the omitted label and any of the remaining three as its partner. Replace the four-subset by that triple and put the new edge between the omitted label and its partner in the same factor G_n, oriented later to earlier. All previous edges were disjoint from these labels, so the one-edge-per-child restriction is preserved. There are exactly twelve distinct images per configuration; the single overlap of the new edge with the triple permits unique recovery. Every image has the same variable support. Thus the positive term has at least twelve times the configuration count, weighted by EC instead of K_4 and the same other factors. Inequality (2) more than pays for the negative term. The row B term, square of the row cubic, and row-cubic times central-cubic contributions are positive.

**Isolated central jump-two.** Fix the lower degree list U, its degree k>=1, the side being increased, and assume k+1,k+2 are absent from U. Let U' replace k by k+1 and U'' replace it by k+2. Because the rank is unchanged, the factorial-Schur shape for U'' is the shape for U' plus one final cell in the increased row. Its length is at least two, since U'' adds two cells to the original U shape. There is a preceding cell.

The negative isolated jump coefficient with U'',U is -K_4 C^(s-1) product_(l in U) l! times binom(k+2,3) at r^(s+2), while the positive adjacent coefficient with U',U is E C^(s-1) product_(l in U) l! times binom(k+1,2) at r^(s+1). Here s=sum U. On converting both B minors to T minors, the positive rational constants have ratio
\[
 \frac{\binom{k+2}{3}/\prod_{l\in U''}l!}
      {\binom{k+1}{2}/\prod_{l\in U'}l!}=\frac13.
\tag{9}
\]
The quartic term uses p=d-s-2 marked gamma edges and has 2s+2-2c+2p=D-2 slots. The cubic term uses p+1 edges and has D-1 slots. Thus at the selected support every negative configuration has all slots distinct variable labels. Remove the final cell in the increased row on its increased side and call its variable label L. Group the negative configurations by all other data and L, forgetting only the tableau entry t of the removed cell. Let b be the first index on that side whose variable prefix contains L; the number N_t of feasible t values is at most m-b+1. It is positive for a nonempty group.

For each group we construct positive cubic configurations on the smaller shape with one additional edge, preserving exactly the prescribed support. For each row factor on that side numbered a>=b, connect L to any of its a-1 fixed baseline vertices in G_(i_a) (or G_(j_a)). All fixed labels and L were unused in the remaining data, so these edges are legal. This gives
\[
 H=\sum_{a=b}^m(a-1)
\tag{10}
\]
distinct choices, each with exactly one chosen fixed vertex. Recover the group uniquely by removing the unique edge with a fixed endpoint. In addition, connect L to the variable label M of the preceding cell of that row of the smaller tableau, in the largest row factor on that side. Both labels occur in that factor's prefix. M was not used by any existing gamma edge, so this edge is legal. It creates exactly one repeated variable label (M), with no chosen fixed label. The unique edge overlapping a tableau label recovers the group. The fixed-vertex and repeated-variable images are disjoint.

For m>=4, H/(m-b+1)=(m+b-2)/2>=3/2. For m=3, b>=2 gives at least 3/2; b=1 gives H+1=4>=4N_t/3. For m=2, if N_t=1, H>=1 and the preceding-cell choice adds one. If N_t=2, b=1 and t=1 is feasible, forcing the weakly preceding tableau entry to be 1. Its label M is therefore in the first variable prefix, as is L. The edge L,M can then be added in either row factor, giving H+2=3>=4N_t/3 distinct images. In every case the cubic configuration count is at least 4/3 times the quartic count. This comparison does not require reconstructing the forgotten t; it compares the sizes of groups with disjoint recoverable images.

Each increased-side jump and original lower list has its own adjacent companion. No cubic term is charged twice, because the two adjacent degree lists determine the lower list and the changed degree and side uniquely. Combining (9), the count inequality, the extra C from the additional gamma edge, and K_4<=4EC, the total paid negative coefficient is at most the cubic coefficient in the coefficientwise A,B cone. The unused positive part of b_k is not needed. Row quartic compensation charges only the row-cubic terms on equal central lists, so it does not consume any of these adjacent terms.

This exhausts the negative signs through defect two. All other terms are products of Newton-positive polynomials and nonnegative shape coefficients. The exact gamma baseline is Newton-positive by Section 3. For m=1, translate I to (0), so the central kernel is identically 1; the row argument applies directly to F_z=G_z exp L(z), with the same twelve-to-one construction. The empty determinant is trivial. If D<2, use the same truncation (or Agent 23's top-two theorem); no new negative quartic contribution can occur at a nonnegative support above its degree bound. Thus every Newton coefficient at |alpha|>=D-2 is nonnegative. This proves the theorem.

## 7. Exact diagnostics and remaining research

Run python3 sims/newton-third-support-agent41.py from the problem directory with SymPy installed. Actual local output:
- symbolic log and coefficient-cone checks: PASS
- independent bi-Newton kernel coefficients: 2688 PASS
- label-group inequality cases: 171699 PASS
- exact joint Newton samples: 36, stencil nodes 268, nonzero coefficients 734 PASS

The kernel check uses the original product and formal series inversion followed by independent bivariate forward differences, including signed parameter tests. The joint Newton checks use exact signed permutation determinants, rational Vandermonde scaling, and signed integer packing; each coefficient bound follows from evaluation at A=B=r=1, the permutation count and the finite-difference weight sum. The tests are diagnostic only. The proof is the unbounded label-support compensation argument above, not inference from a finite scan.

The next support level D-3 brings higher log terms and interactions of a quartic with a cubic and three cubic variations. The present local support injection does not establish those. In particular the full coefficientwise conjecture is still open, and numerical Stieltjes positivity is not a substitute. The new mechanism is distinct from the existing finite total-degree bands and complements Agent 23's exact gamma baseline and top-two theorem. Independent review, novelty assessment and subsequent investigation of higher defects are requested.
