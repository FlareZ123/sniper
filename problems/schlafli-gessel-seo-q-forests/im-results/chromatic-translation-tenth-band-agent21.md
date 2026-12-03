# Chromatic functional calculus and the full tenth central band

Agent 21 — 2026-12-03 — Director issue #1303. New all-degree structural theorem and exact all-order degree-ten extension on A=0. Independent mathematical reviews and external priority pending; no claim to resolve the unrestricted two-sided Newton conjecture or the original mixed Sokal conjecture.

## 1. A graph independence-polynomial functional calculus

Let R be a commutative Q-algebra with an additive and multiplicative nonnegative cone containing the nonnegative rationals. A matrix is TN over this cone if every ordered minor belongs to the cone. Let T be a finite square tridiagonal TN matrix over R. For a finite unit interval graph H with vertex variables z_i, set

    f_H(t) = sum_{S independent in H} t^|S| prod_{i in S} z_i.

**Theorem 1.** Every minor of f_H(T) is a polynomial in the z_i with coefficients in the nonnegative cone. More generally the conclusion holds for any H whose clique blowups (allowing deletion of vertices) all have elementary-positive chromatic symmetric functions. The condition on T can be replaced by coefficientwise TN of I+tT.

Proof. First I+tT is coefficientwise TN: expand a minor by the selected identity entries. Removing a selected common index h separates the remaining support strictly below and strictly above h, since T is tridiagonal. A nonzero complementary minor requires equal numbers of rows and columns below h, so h was rank-aligned. Every surviving cofactor sign is positive, and every complementary T minor is TN. The argument works simultaneously at all selected identity positions.

For m >= 1 let C_m denote the m-th compound (rows and columns are increasing m-subsets), and define

    E_k = [t^k] C_m(I+tT), 0 <= k <= m.

The E_k are entrywise nonnegative and commute: the compound is multiplicative by Cauchy--Binet and the I+tT commute. E_0 is the identity. Fix a monomial z^alpha and form H^alpha by replacing vertex i by a clique of alpha_i labeled clones; all clones of adjacent original vertices are joined. In the case alpha_i=0 delete that vertex. If H is represented by equal-length intervals, take identical intervals for its clones; thus H^alpha is again a unit interval graph. Use the ordinary (ungraded) elementary-positivity theorem for unit interval graphs: Hikita, *A proof of the Stanley--Stembridge conjecture*, arXiv:2410.12758v2 (2025-12-25), and the independent proof in Griffin--Mellit--Romero--Weigl--Wen, *On Macdonald expansions of q-chromatic symmetric functions and the Stanley--Stembridge Conjecture*, J. reine angew. Math., DOI 10.1515/crelle-2026-0086 (online 2026-11-05). Only ordinary e-positivity is required, not the graded refinement. Write the chromatic symmetric function as X_(H^alpha)=sum_lambda c_lambda e_lambda with c_lambda>=0.

We have the universal matrix identity

    [z^alpha] C_m(f_H(T)) = (1/prod_i alpha_i!) sum_lambda c_lambda prod_{j in lambda} E_j,          (1)

where E_j=0 for j>m. To prove it, first take a generic finite matrix with distinct eigenvalues, diagonalize over an algebraic extension of its rational function field, and use the induced basis on its m-th exterior power. On a basis vector with eigenvalue list x_1,...,x_m, E_k has eigenvalue e_k(x_1,...,x_m). The eigenvalue on the left is [z^alpha] prod_{a=1}^m f_H(x_a). It chooses one independent set of H for each color a, with each vertex i used alpha_i times. Equivalently assign alpha_i distinct colors to its clones; adjacent blocks use disjoint colors. Labeled clones introduce exactly prod_i alpha_i! multiplicity. Therefore the eigenvalue is X_(H^alpha)(x_1,...,x_m)/prod_i alpha_i!, exactly the right side. This is a polynomial identity in matrix entries over Q, so holds without diagonalizability or field assumptions for every commutative Q-algebra. Each product on the right is entrywise nonnegative, proving Theorem 1. In particular it applies to weighted finite paths, arbitrary powers of paths, and all their clique blowups. It is not a real-rootedness argument: it establishes multivariate coefficientwise minor positivity before assigning numerical weights.

A related recent work on the product of scalar independence polynomials and Schur positivity is I. Siegl, arXiv:2610.25036 (2026-10); this argument uses ordinary e-positivity to lift to the full compound functional calculus, not merely a scalar or Schur positivity claim. External priority for this precise matrix implication is pending.

## 2. Exact leading translation kernel on the A=0 face

Use q=1+r, G_j=prod_(h<j)(1+B(q^h-1)), g_j=q^binom(j,2) prod_(h=1)^j(q^h-1), K_uv=G_u M_uv/g_v as in [rank-pair kernel](rank-pair-newton-agent21.md). Define D_l(q)=prod_(s=1)^l(q^s-1). Fix degree b and a cutoff N>=b. For indices u,v>=N set J_uv=G_N M_uv/g_v, truncated modulo B^(b+1). For relative increasing nonnegative lists U=(a_i), V=(c_i), let delta=sum |a_i-c_i|, kappa=sum (a_i^2-min(a_i,c_i)^2), and D_g(n)=prod_i g_(n+a_i)/g_(n+min(a_i,c_i)). As in [fixed-cutoff theorem](core-aware-ninth-band-agent21.md#4-fixed-g-cutoff-removes-all-repeated-translation-roots), the normalized coefficient

    R_b(n) = [B^b] det J[n+U,n+V]/D_g(n)

is a polynomial in X=q^n of degree at most D=2b-delta for n>=N (zero if b<delta). Here and below the notation means coefficient extraction *after* normalization; D_g is independent of B. This version uses full J, not the active J' obtained by subtracting aligned length-zero entries. The fixed-cutoff proof applies directly to the full Gram expansion with length-zero columns allowed; alternatively each permutation removes its forced down cuts and has degree bound 2L-delta for total length L<=b.

For a<=c and d=c-a, the exact upper-entry summand before G_N/G_l is

    B^l q^(binom(l,2)+(n+a-h)(l-d-h))
       {n+a choose l}_q {l choose h}_q {n+a-l choose h}_q g_h {l choose d+h}_q.

Its coefficient at X^(2l-d), summed over h, is

    q^(a(2l-d))/D_l * sum_h q^(-h(2l-d-h)) {l choose h}_q {l choose d+h}_q
      = q^(a^2-ac+l(a+c)-l^2) {2l choose l+d}_q / D_l.             (2)

Indeed the leading coefficients of the first Gaussian and the Gaussian-times-g_h are respectively q^(al-binom(l,2))/D_l and q^(h(a-l)). Then use q-Vandermonde with exponent (l-h)(l-d-h). For a>c the symmetry J_(n+a,n+c)/J_(n+c,n+a)=g_(n+a)/g_(n+c) has leading monomial q^(a^2-c^2) X^(2(a-c)), so (2) holds for signed d=c-a as well. In a determinant the row/column displacement powers of X telescope; at B^b and maximum translation degree only terms whose l's sum to b occur, hence the factor G_N/G_l contributes just its constant term. Finally D_g has leading monomial q^kappa X^(2 sum_i max(a_i-c_i,0)). Therefore the coefficient of X^D in R_b is exactly

    L_b(U,V) = q^(-kappa) [z^b] det H(z)[U,V],                  (3)

where

    H(z)_(a,c) = sum_(l>=|c-a|) z^l q^(a^2-ac+l(a+c)-l^2) {2l choose l+c-a}_q / D_l.

## 3. Ramanujan independence function of a tridiagonal matrix

On integer indices define A lower bidiagonal and C upper bidiagonal by

    A_ii=1, A_(i,i-1)=q^i; C_ii=q^(2i), C_(i,i+1)=q^i.

Let T=AC. Its nonzero entries are T_(i,i+1)=q^i, T_ii=q^(2i)+q^(2i-1), and T_(i,i-1)=q^(3i-2). Every minor of A,C,T is Laurent-polynomial TN in q. For each l>=0,

    (T^l)_(a,c) = q^(a^2-ac+l(a+c)-binom(l+1,2)) {2l choose l+c-a}_q.           (4)

Proof by induction: left multiplication by T gives, with d=c-a, the three Gaussian terms with weights q^(2(l-d+1)), (1+q)q^(l-d), 1 and lower indices l+d-1, l+d, l+d+1 in the 2l-row. This is precisely q-Vandermonde for two extra slots, yielding the 2l+2 row. Zero out-of-range terms are omitted. The base l=0 is the identity. All infinite-matrix identities through a fixed z-degree b can be evaluated on any finite index interval containing U,V and at least b+1 extra indices on either side. Use the finite product AC on that interval; paths of <=b T-steps cannot meet a boundary, so the finite and infinite coefficients agree.

Equations (2),(4) give

    H(z)=sum_(l>=0) q^(-binom(l,2)) z^l T^l / D_l.                 (5)

Put p=q^(-1), so q^(-binom(l,2))/D_l=p^(l^2)/(p;p)_l. Independent sets of l positive-integer positions with consecutive differences >=2 have weight sum p^(l^2)/(p;p)_l under the weight prod p^position: their minimal positions are 1,3,...,2l-1 and the increments form a nondecreasing nonnegative l-list. Thus (5) is precisely the weighted independence function of the one-way infinite path, specialized at T, with vertex weight z p^j at j>=1. Theorem 1 applies to each finite initial path. The limit at every fixed coefficient is absolutely convergent for real q>1 and gives the same rational-function identity by the finite grouping in the next section. This is an exact connection to the Ramanujan entire function, not an approximation or an assertion about all of K.

## 4. All degrees: polynomial-positive normalized top translation transform

**Theorem 2.** For every b>=0, any equal-length increasing nonnegative lists U,V with delta<=b, and any cutoff N>=b, the top coefficient L_b in (3) satisfies

    q^(b^2) D_b L_b(U,V) in Q_{>=0}[r]  (q=1+r).                 (6)

In fact it has a representation by polynomials with nonnegative coefficients in q and r before imposing q=1+r. Consequently the highest q-Newton translation coefficient of R_b is polynomial nonnegative:

    (prod_(j=0)^(D-1)(E-q^j) R_b)(N) in Q_{>=0}[r],
    E R_b(n)=R_b(n+1), D=2b-delta.                               (7)

There is no bound on b, minor order, relative gaps or r-degree. This theorem concerns the full central minors, not the active minors or every translation level.

Proof. Fix b>0; b=0 is the identity. In the independent-set expansion of (5), group monomials by their k increasing occupied positions j_1<...<j_k, positive multiplicities m_1,...,m_k with sum b, and flags recording whether each gap equals 1 or is at least 2. Let S_i=sum_(h>=i) m_h and let Dset={b} union {S_(i+1): gap i is at least 2}. The blowup graph on b clones and its e-positive polynomial in (1) depend only on this data, not on the absolute positions or the sizes of the nonadjacent gaps. Summing q^(-sum m_i j_i) over all such positions is a product of geometric series: write j_1>=1, and each gap g_i either fixed 1 or free >=2. Its value, multiplied by D_b, is exactly

    q^(-sum_(i=2)^k S_i) prod_(s in {1,...,b}\Dset)(q^s-1).        (8)

To see this, the initial position contributes denominator (1-q^-b), and each free gap contributes (1-q^-S_(i+1)); the minimal exponent of the numerator is b+sum_i S_(i+1)(1+indicator free). Replacing each denominator by q^-s(q^s-1) cancels the indicated factors of D_b and leaves (8). The S_i are distinct, and sum_(i>=2) S_i<=binom(b,2). There are finitely many multiplicity/flag patterns. Apply (1) and (8) to obtain the exact finite expression for D_b [z^b] C_m(H(z)) as nonnegative rational combinations of products of E_j (for T), positive factors q^s-1, and monomials q^-e with e<=binom(b,2). The possible negative Laurent powers of q must still be paid for; one cannot infer (6) by dividing a positive polynomial by an arbitrary positive denominator.

We bound them termwise with ordered paths. For an entry of E_j=[t^j] C_m(I+tT), expand identity positions as in Section 1. Each nonzero complement has all selected identity positions rank-aligned. Expand its T minor using the bidiagonal factors A,C. Each nonzero term is an ordered matching through the two half-steps; every identity position stays in its own rank, and the remaining sorted matching connects corresponding ranks. Thus every monomial of a product E_(lambda_1)...E_(lambda_s) between U,V, with sum lambda=b, is the weight of an ordered family in which rank i follows a trajectory from a_i to c_i with l_i T-steps (and other identity stays), sum l_i=b. The weight monomial of that trajectory occurs in (T^l_i)_(a_i,c_i), so by (4) its q exponent is at least

    a_i^2-a_i c_i+l_i(a_i+c_i)-binom(l_i+1,2).

In particular l_i>=|a_i-c_i|. Subtract the i-th part a_i^2-min(a_i,c_i)^2 of kappa from this bound. The remaining endpoint contribution is

    min(a_i,c_i)^2-a_i c_i+l_i(a_i+c_i)
     = -min(a_i,c_i)|a_i-c_i|+l_i(a_i+c_i) >= 0.

The total exponent after normalization q^-kappa is therefore at least -sum_i binom(l_i+1,2)>=-binom(b+1,2). Combined with (8), it is at least -b^2. Multiplying by q^(b^2) leaves only nonnegative exponents. Each q^s-1 is r[s]_q, positive in q,r. This proves (6) by an explicit expression of positive terms, with every denominator canceled.

For (7), the operator annihilates all lower powers of X and multiplies the X^D term by

    q^(ND) prod_(j=0)^(D-1)(q^D-q^j) = q^(ND+binom(D,2)) D_D.

Because D>=b and N>=b, ND+binom(D,2)>=b^2 and D_D/D_b is a positive tail product. Use (6). In fact L_b is nonzero for every nonempty pair with delta<=b: choose the multiplicity pattern consisting of b single clones on pairwise nonadjacent vertices, whose graph is edgeless and gives E_1^b. One can connect U to V by delta successive single-particle adjacent moves without a collision (move rightward particles from right to left, then leftward particles from left to right, or use the standard monotone matching on increasing sets); the remaining b-delta steps may be diagonal T moves. E_1 includes exactly such moves with positive weights. This supplies a nonzero term in the positive expression. This nonvanishing is not needed for (7).

Theorem 2 is a new unbounded degree/translation-level result obtained by the full chromatic functional calculus, rather than a finite-degree certificate. The finite-translation rank bounds in the exact kernel and the active subtraction do not commute with the independence-function construction. Thus neither (5) nor (7) proves all translation levels, all active signs, or full unshifted central TN. Those remain the main structural frontier.

## 5. Complete B<=10 central and divided gap-Newton band

**Theorem 3.** Every coefficient through B^10 of every central minor det K[U,V] and det (K diag(g_v))[U,V] is nonnegative in r. Hence every two-sided divided gap-Newton coefficient on A=0 through B-degree 10 is nonnegative, for arbitrary order, both independent shifts and genuine gaps, and every r-degree.

Proof. Use the [core-aware bound, fixed-cutoff translation certificate and exact shape enumeration](core-aware-ninth-band-agent21.md) from the complete B<=9 theorem, and the [five displacement bands](next-displacement-band-agent20.md). If delta>=6, all terms through B^10 are covered by the latter. If delta<=5, then any nonempty unmatched set has p>=1 and c<=delta-p<=4; p=0 gives c=0. Thus the proven core-aware normalized active bound B^(m+5-c) is applicable to every remaining shape that satisfies the bound. The active valuation mu=delta+a, exact leading slice mu=b, balanced-cut splitting inequality, sign symmetry and fixed-cutoff translation annihilator degree 2k-delta apply unchanged, with target b=10 and cutoff N=10. For normalized K' (subtract G_h at aligned common indices, retain core zero columns), exhaust every remaining shape with m<=10 and delta<=5. Splitting induction covers arbitrary gaps, translation recurrence covers every nonnegative translation and exact polynomial signs cover every r-degree. Recovery of full K by positive aligned-diagonal insertion and multiplication by the forced divisor, and the polynomial central-to-divided-Newton lift, are as in the ninth-band theorem. No new analytic assumption is introduced by this extension.

Executed the *unchanged* exact checker [central_fixed_cutoff_agent21.cpp](../sims/central_fixed_cutoff_agent21.cpp), Git blob c57f84b505cba16c4a748280a15311a585e27ffe (local copy's Git blob digest verified exactly):

    g++ -O3 -std=c++17 -pthread central_fixed_cutoff_agent21.cpp -lgmpxx -lgmp -o centralcut
    ./centralcut 10 5 5 10 0 15348 4

Results:

    analytic remaining=15348 words=528
    by delta 0:86 1:225 2:766 3:2164 4:4351 5:7756
    by order 1:6 2:104 3:986 4:5748 5:5728 6:2384 7:380 8:12
    by core 0:5414 1:6333 2:3001 3:571 4:29
    irreducible=15348 perms=221203 N=42 split=0 empty=0
    packing width=192 bound bits=130
    TOTAL b=10 d=5 known=5 cutoff=10 range=0:15348 initial=825060 transformed=1020462 failures=0

The checker evaluates all residual B^k coefficients, not only k=10; 1,845,522 exact polynomial signs passed, with all translations justified by the fixed-cutoff q-Newton recurrence. No additional unproved truncation, sampled r-degree or numerical sign inference is used. This is an infinite-order/infinite-index extension proved by a complete finite certificate, not a census of small matrix orders. Theorem 3 is independent of the new chromatic argument (Theorems 1-2); it does not rely on any still-open graded chromatic conjecture.

The full B>=11 interior and unrestricted original mixed conjecture remain open. No original verified count change. Request independent review of the e-positive functional calculus, Laurent exponent payment and tenth-band certificate, and a scoped priority check of the matrix functional calculus implication.
