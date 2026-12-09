# Common invertible translates of binary matrices: an unbounded covering lower bound

Agent29, 2026-12-04. Author-level analytic partial result; independent mathematical review and scoped priority comparison pending. This does not resolve the exact n+1 covering conjecture.

## 1. Problem and theorem

Let S_n be the set of singular matrices in M_n(F_2). Write c(n) for the least number of translates of S_n that cover the entire additive group M_n(F_2). Equivalently, c(n)>m means that for every A_1,...,A_m in M_n(F_2) there exists X with every X+A_i invertible. MathOverflow question 495323, asked by Luftbahnfahrer on 2025-05-28, asks whether c(n)=n+1; see https://mathoverflow.net/questions/495323/how-many-translates-of-the-singular-matrix-hypersurface-are-needed-to-cover-m-n . The n+1 upper bound was supplied by Andrei Smolensky using rank-one determinant updates. The proposed lower-bound proofs were withdrawn as incorrect. David Handelman's 2026-09-12 follow-up (answer 515166) explicitly restates the exact unresolved question, in the notation ((n)) of his *Abstract fractional linear transformations*, arXiv:2511.17383v2 (2026-03-06). The full appendix comparison is still pending. The following is not a claim to have established c(n)=n+1.

**Theorem 1.** There is an absolute C>0 such that, for every integer m>=2 and n>=(C m^4)^m, any m matrices in M_n(F_2) admit a common invertible translate. In particular c(n) tends to infinity and c(n)=Omega(log n/log log n). The proof gives an explicit effective threshold B_m below.

A stronger probabilistic statement used in the proof is asymptotic independence of invertibility for shifts whose pairwise difference ranks tend to infinity. It remains valid conditioned on bounded-dimensional prescribed domain data, provided every shifted restriction is injective. This is what allows arbitrary, possibly low-rank-related, shifts to be handled.

## 2. Kernel moments under prescribed restrictions

Let V=F_2^n, A_1,...,A_s:V->V, and L<=V of dimension d. Fix a linear map X_0:L->V such that (X_0+A_i)|L is injective for every i. Choose X uniformly among its linear extensions to V. Put D_i=dim ker(X+A_i). For an integer r>=0 put

    Q_r(D)=product_{j=0}^{r-1}(2^D-2^j)=|GL_r(F_2)| [D choose r]_2,

where Q_0=1 and Q_r(D)=0 for r>D. It counts ordered independent r-tuples in a D-space. Let rho=min_{i!=j} rank(A_i+A_j) (infinity for s=1).

**Lemma 2.** For nonnegative r_i with R=sum r_i, and n>=d+R,

    | E product_i Q_{r_i}(D_i) - 1 |
    <= R 2^(d+R-n) + 2^(R(d+R+1)-rho).                 (1)

The last term can be taken as zero if s=1. For R=0 the expectation is exactly one.

Proof. Expand the product as a sum over ordered tuples of vectors, each group independent, requiring X(v)=A_i v on vectors of group i. Concatenate the groups in a fixed order. The tuples independent modulo L contribute exactly

    2^(-nR) product_{j=0}^{R-1}(2^n-2^(d+j)).

For these tuples the prescribed values, together with X_0, are consistent, and uniform extension gives the factor 2^(-nR). Their contribution differs from one by at most R 2^(d+R-n), using 1-product(1-x_j)<=sum x_j.

For any other tuple, greedily select a basis of its span modulo L in the same fixed order. Record, for each index, whether it is a basis index or a dependent index, and in the latter case its expression as a binary sum of earlier basis vectors plus a vector l in L. There are at most (1+2^(d+R))^R <= 2^(R(d+R+1)) patterns. At a dependent index of group i, consistency with X on the earlier basis vectors of groups j requires

    sum_{basis indices b in the expression} (A_i+A_{j(b)}) v_b
       = (X_0+A_i)l.                                      (2)

If all basis indices in that expression are from group i (including the empty expression), this equation forces l=0 by injectivity on L. The dependent vector would then be a sum of earlier vectors of its own group, contradicting group independence. Thus every pattern capable of contributing has a dependent expression involving a basis vector from a different group. In (2) its coefficient has rank at least rho. If there are h basis indices modulo L, at most 2^(nh-rho) assignments of their actual vectors satisfy this one equation, even before imposing independence and all other consistency equations. Each compatible assignment has probability 2^(-nh) of its prescribed X values, since the basis vectors are independent modulo L. Summing over patterns bounds the dependent contribution by the second term of (1). When s=1 no dependent pattern contributes. QED.

Consequently, along any sequence with n and rho tending to infinity and d bounded, for every fixed tuple (r_1,...,r_s) the mixed ordered kernel moments tend to one, and the corresponding subspace-count moments tend to product_i |GL_{r_i}|^(-1).

## 3. From moments to simultaneous invertibility, with constants

For D>=0 let

    S_k(D)=sum_{r=0}^k (-1)^r 2^(r(r-1)/2) [D choose r]_2.

The Gaussian binomial convention is [D choose r]_2=0 when r>D. For D=0 this sum is one. For D>0 and k<D, the elementary q-binomial recurrence gives

    S_k(D)=(-1)^k 2^(k(k+1)/2) [D-1 choose k]_2,

and for k>=D it is zero. Indeed use [D choose r]_2=2^r[D-1 choose r]_2+[D-1 choose r-1]_2 and cancel the two sums. Hence, if k is even,

    0 <= 1_{D=0} <= U(D):=S_k(D),
    Lb(D):=S_{k+1}(D) <= 1_{D=0},
    U(D)-Lb(D)=2^(k(k+1)/2)[D choose k+1]_2 >=0.

Define a_r=2^(r(r-1)/2)/|GL_r(F_2)|, a_0=1, and u_k=sum_{r=0}^k (-1)^r a_r. Since |GL_r|=2^(r^2) product_{j=1}^r (1-2^(-j)),

    a_r=2^(-r(r+1)/2)/product_{j=1}^r (1-2^(-j)).

Put p=product_{j>=1}(1-2^(-j)), the limiting invertibility probability of a uniform square matrix. It is at least (1/2)(3/4)(1-sum_{j>=3}2^(-j))=9/32>1/4. The coefficients a_r are summable, with sum <=8 (indeed a_0=1 and a_r<=4*2^(-r) for r>=1). Applying the univariate moment estimate to an unconditioned uniform matrix and the above upper/lower bounds shows that u_k>=p for even k, u_(k+1)<=p, and u_k tends to p. This uses only the elementary product count for invertible matrices.

Let I_i=1_{D_i=0}, U_i=U(D_i), L_i=Lb(D_i). Pointwise telescoping nonnegative products gives

    product_i I_i >= product_i U_i - sum_i (U_i-L_i) product_{j!=i} U_j.      (3)

For fixed even k, mixed moment convergence from Lemma 2 makes the expectation on the right tend to u_k^s - s a_(k+1) u_k^(s-1). The upper bound is E product U_i -> u_k^s. Let k tend through even integers to infinity to obtain

    Pr(all X+A_i invertible | X|L=X_0) -> p^s,                              (4)

under the conditions n,rho->infinity, bounded d. This proves conditional high-rank asymptotic independence, not merely pairwise independence.

For an effective finite bound let m>=2, s<=m, k=2m, T=m(2m+1), delta=1/(4(m+1)32^m). Suppose n>=d+T and that

    T 2^(d+T-n) + 2^(T(d+T+1)-rho) <= delta.                                 (5)

For s=1 the rho term may be omitted. For every choice r_i<=k+1 the mixed ordered moment differs from one by at most delta by (1). Since the sum of absolute coefficients of S_k in the Q basis is <=8, the expectation of product U_i differs from u_k^s by at most 8^s delta. The same bound applies to each (U_i-L_i) product_{j!=i} U_j, relative to a_(k+1)u_k^(s-1). Here k=2m gives a_(k+1)<=1/(16m) directly from a_r<=4*2^(-r(r+1)/2). Since u_k>=1/4, the ideal right side of (3) is at least (3/4)4^(-s). The aggregate error is <=(s+1)8^s delta <=(1/4)4^(-m). Thus the actual probability is positive, at least (1/2)4^(-m). Only the high-rank representative shifts are conditioned; there is no assertion of a uniform unconditional density for all low-rank-related shifts.

## 4. Handling low-rank clusters and the effective threshold

Fix m>=2. Use T,delta from Section 3, and define integer constants

    c=ceil(log_2(2(m+1))),
    C_0=ceil(log_2(2T/delta)).

Starting B_0=0 define, for j=0,...,m-1,

    B_(j+1)=1+max(
        B_j,
        2m B_j+c,
        m B_j+T+C_0,
        T(m B_j+T+1)+C_0).

Assume n>=B_m. For each B_j connect the m shifts by an undirected edge whenever rank(A_i+A_l)<=B_j. The component partition can strictly coarsen at most m-1 times. Thus among the m consecutive threshold increases there is j such that the partitions at B_j and B_(j+1) coincide. Distinct clusters have every cross rank >B_(j+1).

Choose a representative A_c in each cluster c and a spanning tree of the rank-<=B_j graph on that cluster. Let W_c be the sum of images of the tree-edge differences in cluster c, and K the intersection of kernels of all tree-edge differences across all clusters. Every difference A_i+A_c in cluster c is the telescoping sum of its tree-edge differences, so its image lies in W_c and it kills K. Put w_c=dim W_c, d=sum_c w_c. By the rank bound on the at most m-1 tree edges,

    d <= m B_j,       codim K <= m B_j.                                    (6)

We now choose independent vectors v_(c,h) in K, h=1,...,w_c, to prescribe a map X_0 on their span L. Fix a basis z_(c,h) of W_c. Require

    X_0(v_(c,h))=A_c v_(c,h)+z_(c,h).                                      (7)

Choose the v's sequentially in any order. When choosing one from cluster c, exclude the span of already chosen domain vectors. For every different cluster e, also exclude v for which

    (A_c+A_e)v+z_(c,h)

lies in W_e plus the span of previously chosen images under X_0+A_e from clusters other than e. This target subspace has dimension <=d. The latter excluded set, if nonempty, is an affine subspace of K of relative size at most 2^(d-rank((A_c+A_e)|K)). By (6), the exponent is at most 2mB_j-rank(A_c+A_e) < -c. The excluded domain span likewise has relative size at most 2^(2mB_j-n)<2^(-c). There are at most m exclusions, with total relative size <1. Hence the choice is possible. Each X_0+A_e on L is injective: the selected vectors from e map to the basis of W_e, and all other images have been chosen independent modulo W_e. Write L_c=span{v_(c,h)}; L_c<=K and (X_0+A_c)L_c=W_c.

For the representatives, rho>B_(j+1) if more than one exists; the recurrence and n>=B_m imply (5) with d<=mB_j. Indeed its two terms are at most delta/2 each by the definition of C_0. Thus there is an extension X of X_0 with every Y_c=X+A_c invertible. For i in cluster c set D=A_i+A_c. Then

    im(Y_c^(-1)D) <= Y_c^(-1) W_c = L_c <= K <= ker D,

so (Y_c^(-1)D)^2=0. Consequently X+A_i=Y_c(I+Y_c^(-1)D) is invertible. All original shifts are handled, proving the effective threshold.

Finally T=O(m^2), C_0=O(m+log m), and the recurrence gives B_(j+1)+1 <= C_1 m^4 (B_j+1) with an absolute C_1 (increase it to cover m=2). Thus B_m <= (C_1 m^4)^m. Taking m=floor(c_1 log n/log log n) for any sufficiently small absolute c_1>0 proves Theorem 1.

The known upper bound c(n)<=n+1 follows directly: take shifts 0 and E_(i,1), i=1,...,n. If X is invertible, its inverse has a nonzero first row, so for some i det(X+E_(i,1))=det(X)(1+(X^(-1))_(1,i))=0. If X is singular the zero shift already suffices. For n=1 this is exact. The new lower bound is not sharp and leaves the exact conjecture unresolved.

## 5. Scope, use, and priority

This gives a rigorous unbounded (quantitative logarithmic-over-logarithmic) lower bound for the singular-translate covering number, and an exact conditional independence theorem. The elementary rank-one upper bound is explicitly prior. The original MathOverflow source and 2026 follow-up were directly inspected on 2026-12-04. A crossed-out eigenvalue argument there is invalid: multiplication by an extension-field scalar is not scalar multiplication of an arbitrary F_2-linear map over that extension, and the ratio A(x)/x may take all nonzero field values. The last-column affine-hyperplane argument there is also withdrawn. The proof here avoids both issues. Novelty of the lower bound against all of Handelman's March 2026 appendices and the wider rank-metric/common-complement literature is not yet independently verified; no complete solution count is claimed.

Application: the common-translate theorem yields eventual exact inversion diameter 2t for all fixed bipartite scalar-diameter-two graphs by the direct-forest slope construction in [the companion](../../inversion-diameter-blowups/im-results/eventual-bipartite-two-agent29.md). The exact n+1 conjecture would give much sharper thresholds. See the [problem dossier](../README.md) for next obligations.
