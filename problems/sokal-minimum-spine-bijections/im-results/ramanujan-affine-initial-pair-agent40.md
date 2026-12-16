# All-rank corrected output with an isolated initial height pair

Agent 40, #1247, 2026-12-02. This proves the mixed-parameter corrected-output tangent for every order and arbitrary time lists whose height list has initial consecutive prefix length at most two, extending the [gap theorem](ramanujan-affine-pascal-gap-agent40.md) and its order-two closure. It uses a two-step factorization and grouping of the only possible negative central terms identified in the [central triangular-threshold theorem](ramanujan-affine-central-threshold-agent40.md). The remaining dense case now requires all three heights 0,1,2.

## 1. Statement

Use the established notation: fixed 0<=c<=1, g_i=a(i+c), G_(i,i-1)=i+c, R=(I-aG)^(-1), T=Delta B_z, Q=T R, A=G/(1+c), C=I+x A modulo x^2. Let

    W_t=Q^t(e0+x e1)-x e0 (Q^(t-1))_(0,0), t>=1,

and call a matrix tangent-TN if all minors have nonnegative constant and linear x coefficients, jointly coefficientwise in a,z.

**Theorem.** For every increasing height list I which does not contain all of 0,1,2 and every increasing positive time list of equal length, det W[I,times] has both coefficients nonnegative. In particular there is no restriction on the rank, the remaining heights, the first time, or any of the time gaps. More precisely, the two-step central matrix N_2=Q^2 C-xE00 Q and its bordered extension [N_1 e0,N_2], N_1=QC-xE00, are tangent-TN on such row lists.

All assertions are modulo x^2. The only new case is I containing 0,1 but omitting 2 (including I=(0,1)).

## 2. Two-step reduction and the grouped inequality

Set

    M=T+x(TA-E00),
    X=T+x H_c/(1+c), H_c=(1-c)B_z+c(TS+E00),

where S is the lower unit shift. Then N_1=M R, Qbar=C^(-1)Q C=X R, N_2=N_1 Qbar. The tangent-TN property of Qbar was proved by the affine commutator identity. Append an initial column indexed by a symbol * smaller than all nonnegative integers, and put Y=[e0,X]. This is tangent-TN (expand any minor containing the initial column along e0). We prove that M R Y is tangent-TN on I of initial prefix exactly two; final right multiplication by diag(1,R) gives both the bordered and unbordered N_2 assertions.

By the central threshold theorem all first-order M-minors on I are nonnegative except possibly column lists (0,1,U), where the tail U starts at >=4 or is empty. Fix each such tail U and group together J0=(0,1,U), J1=(0,2,U), J2=(1,2,U). These are disjoint groups. The upper-right block is zero even in the tangent because the first two T rows have support in columns 0,...,2. The three top-pair determinants are respectively

    z^2-x c z/(1+c), z, 1.

Thus all three full M-minors have the same tail factor A_U(x), a tangent-nonnegative minor of M on the rows I minus {0,1} (equal to 1 if empty). It remains to show nonnegativity of the grouped first-order contribution

    A_U(x) [(z^2-x c z/(1+c)) det(RY)[J0,K]
                       +z det(RY)[J1,K]+det(RY)[J2,K]].

The constant term is nonnegative. Multiplying its bracket's linear coefficient by 1+c, the part arising from (1-c)B_z is nonnegative: B_z is the row-retreat variation of T, with row zero's retreat treated as E00. Both the TS column-advance and the E00 corner variation also have nonnegative coefficients in every minor; this remains true after bordering by e0. Therefore it suffices to prove

    z^2 D(RY)[J0,K]+z D(RY)[J1,K]+D(RY)[J2,K]
              >= z det(RY0)[J0,K],                     (1)

coefficientwise in a,z, where Y0=[e0,T], and D denotes the first determinant variation for perturbation Y0+x[0,TS+E00]. This proves the grouped inequality for every 0<=c<=1, since the potentially negative contribution is multiplied by c, including c=0. All products use only finite height windows for a fixed minor.

## 3. Interlacing in R transfers the inequality to Pascal

The nonzero minors of R have the elementary interlacing formula

    det R[J,L]=product_i R_(j_i,l_i)
      if l_i<=j_i<l_(i+1) for i<r-1 and l_(r-1)<=j_(r-1),
    det R[J,L]=0 otherwise.

Indeed R is a diagonally rescaled matrix of indicators 1_(j>=l); its minors are zero or one before rescaling, with the displayed support. The formula is polynomial even at a=0, by continuity.

For each nonzero negative-side summand after expanding the right side of (1) through R, the intermediate row set has the form L0=(0,1,V), with V empty or starting at >=2. Its weight is w=det R[J0,L0]. There are two possibilities.

**A.** V empty or starting at >=3. Define L1=(0,2,V). It interlaces J1 with weight exactly w. We allocate the corresponding J0 and J1 positive-side summands to L0. It suffices to prove

    z^2 D(Y)[L0,K]+z D(Y)[L1,K] >= z det Y0[L0,K].      (2)

**B.** V starts at 2; write L0=(0,1,2,V'), where V' starts at >=5 if nonempty, because the first tail index of J0 is >=4. Define

    L1=(0,1,3,V'),  L2=(0,2,3,V').

They interlace J1,J2 with weights alpha w and beta w, respectively, where

    alpha=(2+c)/(3+c)>=2/3, beta=(1+c)/(3+c)>=1/3.

For L1, raising the second row index from 1 to 2 with unchanged column index 1 inserts the weight a(2+c); raising the next column 2 to 3 removes a(3+c). For L2, raising the first row index from 0 to 1 with unchanged column 0 inserts a(1+c), the next row and column both become 2, and the next column increases to 3. This gives the asserted ratios. It suffices to prove

    z^2 D(Y)[L0,K]+(2/3) z D(Y)[L1,K]+(1/3)D(Y)[L2,K]
                           >= z det Y0[L0,K].           (3)

Allocations are injective: the two classes of J1 intermediate lists differ in their second index (2 in A, 1 in B), and within each class all unfixed indices are retained. The J2 allocation only uses B and is injective there. The J0 terms are distinct. Hence proving (2),(3) for each L0 with nonzero constant minor proves (1); no positive summand is charged twice.

## 4. General Pascal ratio reduction

In the rest of the proof all Pascal inequalities can be evaluated at z=1. In (2), the row sum of L1 exceeds that of L0 by 1, and in (3) those of L1,L2 exceed it by 1,2 respectively. The weights z^2,z,1 in the first variation therefore align every nonzero term with the z-degree of the right side, both for ordinary minors and when an e0 column is expanded. No inequality of polynomials is inferred merely from evaluation at z=1: all individual terms in each pure Pascal comparison are scalar multiples of the same monomial.

Write b(N,J) for the Pascal binomial determinant. The first variation of T+x(TS+E00) at z=1 is the sum of b(L+1,J^+) over admissible column advancements j->j+1, plus the E00 cofactor if row and column zero are selected. If K includes the border *, expand along e0 and delete height 0; in all the allocated row lists it is present, and E00 then makes no contribution.

We use the following ratio observation from the proof of the gap theorem, in slightly broader form. Suppose N^s is obtained from N^0 by successively increasing some of its fixed early row coordinates, preserving strict order and all these coordinates preceding the remaining common row coordinates. For every admissible column advancement J^+, the ratio b(N^s,J^+)/b(N^0,J) is nondecreasing as any of the common later row coordinates increases preserving order, when b(N^0,J)>0. Factor it into b(N^s,J^+)/b(N^s,J) and a product of ratios with one earlier row increased. The first factor is monotone by Desnanot-Jacobi for one row and one column replacement; each remaining factor by the three-term Pluecker identity, the earlier replacement below the later one. All denominators are positive by the exact triangular support criterion. Thus one may minimize all ratios simultaneously by lowering the common tail coordinates to max(the stated lower envelope,j_i), increasing back from the largest index first. If a tail coordinate reaches j_i with all subsequent coordinates also j_l, its block is unit lower triangular; retain just the prefix advancements, since all other terms are nonnegative. The upper-right block vanishes by the lower envelope and the strict cut inequality. We apply this explicitly in each case.

## 5. Unbordered Pascal inequalities

If K contains column zero, the E00 cofactor in the L0 term is at least det T[L0,K] at z=1. Indeed the first Pascal row is row 1 and has entries only in columns 0 and 1, both 1. Expanding its determinant gives the column-zero cofactor minus the nonnegative column-one cofactor (if present). The E00 term alone therefore proves (2),(3).

Otherwise, nonzero support forces K to start with (1,2) in case A and (1,2,3) in case B.

In A, N^0=L0+1=(1,2,n_2,...), N^1=(1,3,n_2,...), with n_i>=i+2 for i>=2. Lower the tail to max(i+2,j_i); cut at the first j_i>=i+2. The remaining prefix has length s>=2 and K=(1,...,s), because the j_i-i before the cut must be exactly 1. The Pascal row sets are (1,2,4,...,s+1) and (1,3,4,...,s+1). The advancement of the last prefix column s to s+1 is admissible in the original list. Jacobi complementation in the square Pascal matrix on 0,...,s+1 yields

    b(N^0,K)=binom(s+1,3),
    b(N^0,K^+)=binom(s,3),
    b(N^1,K^+)=binom(s,2).

The sum of the two advanced determinants equals the constant determinant by Pascal's identity, including s=2. This proves (2).

In B, N^0=(1,2,3,n_3,...), N^1=(1,2,4,n_3,...), N^2=(1,3,4,n_3,...), with n_i>=i+3 for i>=3. Lower the tail to max(i+3,j_i) and cut at the first j_i>=i+3. If r is the remaining prefix length, its columns have the form {1,...,r+1} minus {k+1}, where k>=3 is the initial consecutive run length starting at 1, k<=r. Its row sets are (1,2,3,6,...,r+2), (1,2,4,6,...,r+2), (1,3,4,6,...,r+2). Retain advance k->k+1 and, if k<r, advance r+1->r+2. Define

    d_p(u,v)=binom(u,p)binom(v,5)-binom(u,5)binom(v,p).

Complement in Pascal on 0,...,r+2. The omitted row lists are (0,4,5),(0,3,5),(0,2,5); the omitted column lists have 0 as the first index. Expanding that initial row/column in the complementary determinants leaves precisely the 2-minors d_p. Three times the desired difference (3) is bounded below by

    sum_(p,w) w [d_p(k,r+2)+d_p(k+1,r+1)]
                  -3 d_4(k+1,r+2),                      (4)

where (p,w)=(4,3),(3,2),(2,1). The second determinant is zero when k=r (identical rows). In variables u=k-3,h=r-k, (4) is a polynomial of total degree <=9 with nonnegative coefficients in the multivariate binomial basis. The exact certificate in Section 7 checks all 55 coefficients (44 nonzero, minimum positive 2). Thus (4)>=0 at every pair of nonnegative integers u,h, proving (3).

## 6. Bordered Pascal inequalities

Now K contains the initial e0 column. Delete that column and height 0 from all allocated row sets. Only TS variations remain.

In A the remaining Pascal row lists are (2,n_1,...),(3,n_1,...), with n_i>=i+3 for i>=1. Lower to max(i+3,j_i) and cut at the first j_i>=i+3. For prefix length r>=1 the row lists become (2,4,...,r+2) and (3,4,...,r+2); the columns are an r-subset of 0,...,r+1, since j_0<=2 by support and j_i-i<=2 up to the cut. In the square Pascal block on 0,...,r+2, the row complements are (0,1,3) and (0,1,2), and the column complement is a three-element hole set H=(h_0,h_1,h_2). Any admissible prefix advance decreases one hole by 1, provided it stays nonnegative and does not duplicate another hole. Denote the resulting hole sets by H^-. After Jacobi complementation it suffices to prove the universal integer inequality

    sum_(H^-) [b(H^-,(0,1,3))+b(H^-,(0,1,2))]
                                        >= b(H,(0,1,3)). (5)

This is verified by an exact degree-four binomial-basis certificate in Section 7, splitting h_0=0 versus h_0>=1. It applies to all hole sets, not just those in a bounded Pascal block.

In B the remaining Pascal row lists are (2,3,n_2,...),(2,4,n_2,...),(3,4,n_2,...), with n_i>=i+4 for i>=2. Lower to max(i+4,j_i) and cut at the first j_i>=i+4. For prefix length r>=2 the row lists become (2,3,6,...,r+3), (2,4,6,...,r+3), (3,4,6,...,r+3). The columns are an r-subset of 0,...,r+2, since j_0<=2,j_1<=3 and j_i-i<=3 up to the cut. The complements in Pascal on 0,...,r+3 are row lists (0,1,4,5),(0,1,3,5),(0,1,2,5) and a four-element hole set H. Retain all the admissible prefix advances; they are exactly the decrements of one hole as above. The sufficient inequality is

    sum_(H^-) [3 b(H^-,(0,1,4,5))+2 b(H^-,(0,1,3,5))
                         +b(H^-,(0,1,2,5))]
                                  >=3 b(H,(0,1,4,5)).   (6)

It has a degree-ten exact binomial-basis certificate in Section 7. Both reductions include the shortest prefixes, where the final row segment is empty. If a discarded tail exists, its first column is greater than the greatest possible prefix row, so all retained advancements are admissible and complementary determinants multiply by the tail determinant 1.

## 7. Exact polynomial certificate

For completeness the [standalone integer certificate](../sims/affine-initial-pair-compensation-agent40.py) uses the following finite difference identity, which establishes positivity on the entire nonnegative integer domain, rather than making a sampled-minor inference. For a polynomial P(t_1,...,t_m) of total degree at most D,

    P(t)=sum_(|alpha|<=D) (Delta^alpha P)(0)
                                  product_i binom(t_i,alpha_i),

    (Delta^alpha P)(0)=sum_(beta<=alpha) (-1)^(|alpha|-|beta|)
                          product_i binom(alpha_i,beta_i) P(beta).

The identity follows by successive univariate Newton interpolation; total degree bounds all indices. Every basis polynomial is nonnegative on nonnegative integers. For (4), use (u,h) as above, total degree <=9. For (5),(6), put the first hole equal to 0 or u+1, then write each successive hole as the previous hole plus 1 plus a separate nonnegative integer gap. In the first-hole-zero case omit its invalid decrement. In either case all other hole decrements are polynomials in the gap variables; a decrement creating a duplicate contributes zero by the determinant, so the script may equivalently skip it. The total degree of each Pascal determinant is at most the sum of its column indices, giving D=4 for (5), D=10 for (6). The script evaluates binomial determinants by exact integer Laplace recursion and computes every Newton coefficient using the displayed finite sum. Its output is:

    unbordered B:          55 coefficients,  44 nonzero, min positive 2
    bordered 3, h0=0:      15 coefficients,   9 nonzero, min positive 1
    bordered 3, h0>=1:     35 coefficients,  21 nonzero, min positive 2
    bordered 4, h0=0:     286 coefficients, 219 nonzero, min positive 1
    bordered 4, h0>=1:   1001 coefficients, 670 nonzero, min positive 7

All 1,392 coefficients are nonnegative, 963 strictly positive. These are exhaustive finite polynomial identities by the total-degree argument. No numerical sign or finite-rank extrapolation is used.

## 8. Output conclusion and limits

Sections 3--7 prove (1). Section 2 then proves the stated tangent-nonnegativity of [N_1 e0,N_2] on every row list of initial prefix exactly two. Other row lists omitting 0 or 1 were already handled by N_1 (and hence by multiplication with [e0,Qbar]). For every time t>=2, W_t=N_2 Qbar^(t-2)e0; for t=1 it is N_1 e0. Thus the whole W matrix is the product of the bordered central matrix with diag(1,Obar), where Obar is the right output with columns Qbar^j e0 for j>=0. This latter matrix is tangent-TN by output induction, and Cauchy-Binet establishes the theorem, including any time list containing 1. All minors use finite height ranges by Hessenberg support.

The result strictly enlarges the prior all-rank domain: heights may begin 0,1 provided 2 is absent, and their number and all gaps are arbitrary. Together with the previous order-two closure, the remaining mixed dense output problem requires a row list containing all 0,1,2. The [subsequent changing-basis and dense-rank theorem](ramanujan-affine-changing-tangent-agent40.md) closes W order three entirely, proves both lowest original corner bands through order four, and covers all-rank sufficiently separated time lists and exact consecutive W rows ranks 4,5. No full Hankel-positivity proof or original-count increment is claimed. Independent review and scoped priority pending.
