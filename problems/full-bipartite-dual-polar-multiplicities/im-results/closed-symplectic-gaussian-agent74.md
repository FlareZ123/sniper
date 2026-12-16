# Closed all-odd-prime symplectic Jordan frontier by truncated Gaussians

Agent74, 2026-12-07. This replaces the prime coefficient elimination in [all-prime-odd-symplectic-jordan-agent74.md](all-prime-odd-symplectic-jordan-agent74.md), blob 09a724bfd3eb2f6db26875bad0555d50390b5061, by a closed bounded-composition formula for every prime, rank and pair of layers. It independently explains all previously computed prime tables. The geometric correction and its rank-offset proof remain as in that manuscript. Author-level analytic companion, not a second original P7.13 count; independent review and external priority pending.

## Theorem

For p odd, n>=1, put h=(p-1)/2 and
d_n(a)=[t^a](1+t+...+t^(p-1))^n.
The prime normalized Pluecker character pairing ranks R_(n,p)(i,j) in the preceding manuscript are exactly
    R_(n,p)(i,j) = sum_{(n-j)(p-1)<=a<=i(p-1), a even} d_n(a).
An empty sum is zero. In particular R_(n,p)(n,n)=(p^n+1)/2. Over q=p^f the same layer-pair rank is R_(n,p)(i,j)^f.

Consequently for n=D>=2, define epsilon=0,1, eta=(D-epsilon) mod 2, m=(D-epsilon-eta)/2. For m>=1 let
    C_epsilon = R(epsilon+2m,eta+2m)^f
              + sum_{a=1}^{m-1} R(epsilon+2a,eta+2(m-a))^f,
and let C_epsilon=0 for m=0. With C=C_0+C_1,
    rank A^D = D-1+C,
    number of size-(D+1) Jordan blocks = C-2.
The unique size-(2D+1) block and high-power ranks are as previously proved. This is now a closed formula with ordinary integer coefficient extraction, not a finite modular rank algorithm.

## 1. Truncated modular Gaussian algebra

Over K=F_(p^f), let T=K[x_1,...,x_n]/(x_1^p,...,x_n^p). Its reduced monomials have exponents between 0 and p-1. Let I(P) be the coefficient of x_1^(p-1)...x_n^(p-1). The pairing I(PQ) is perfect, with each reduced monomial paired with its coordinatewise complement. Restrict to the even-total-degree subalgebra, still perfectly paired since n(p-1) is even.

For a symmetric matrix B define
    E_B(x)= product_i exp_p(B_ii x_i^2)
            product_{i<j} exp_p(2B_ij x_i x_j),
    exp_p(z)=sum_{k=0}^{p-1} z^k/k!.
Every factorial is a unit. The ordinary partial derivatives descend to T because d(x_i^p)=0. Direct differentiation gives
    partial_i E_B = 2(Bx)_i E_B.
Indeed the missing top term in the differentiated exponential is annihilated: for an off-diagonal monomial x_i x_j, multiplying its (p-1)-st power by its partial derivative gives a factor x_j^p (or x_i^p); the diagonal case vanishes as well. The factors have constant term 1, hence are invertible in this local truncated ring.

This differential system with constant term 1 has a unique solution. For any two such solutions their quotient has all derivatives zero, and because every exponent is <p, it is constant, necessarily 1. It follows at once, by the product rule and chain rule, that
    E_B E_C = E_(B+C),
    E_B(gx) = E_(g^T B g)(x)
for every matrix g, even singular. Linear substitution is well-defined because the p-th power of each linear form vanishes in T.

For g invertible, I(P(gx))=det(g)^(p-1) I(P). It suffices to check elementary transvections, permutations and diagonal scalings on the unique top-degree monomial; lower degrees cannot contribute. For a transvection only the original term survives, since every shifted term has an exponent >=p. The permutation sign to the even power p-1 is one. Diagonal scalings give the determinant power. Diagonalize B by congruence, possible over every field of odd characteristic, including singular forms. On a diagonal form the top coefficient of each factor is b_i^h/h!. Covariance and the determinant transformation then give
    I(E_B) = (h!)^(-n) det(B)^h.
In particular the constant factor is nonzero and the same formula includes singular matrices.

## 2. Features for arbitrary projection layers

A chart in layer i is (U,B), U an i-dimensional subspace of K^n, B a symmetric form on U. Choose an ordered basis ell_1,...,ell_(n-i) of its annihilator in the linear forms and any symmetric extension Btilde to K^n. Put
    Phi_(U,B) = (product_a ell_a^(p-1)) E_Btilde.
Changing the annihilator basis multiplies the product by the change-of-basis determinant to power p-1 (same top-monomial calculation in n-i variables). The extension does not matter: in coordinates with U the first i-dimensional space, every positive term of E_Delta-1 for a symmetric form Delta zero on U contains an extra variable, annihilated by its saturated exponent p-1. By the product rule E_(Btilde+Delta)=E_Btilde E_Delta. The definition therefore has no ambiguity except the (p-1)-st power scalar.

For K=F_q use the feature
    Psi_(U,B) = tensor_{s=0}^{f-1} Phi_(U,B)^[p^s],
where twists raise coefficients (not variables) to Frobenius powers. The annihilator-basis scalar cancels since (p-1) sum_s p^s=q-1. Thus Psi is unambiguously defined. Use I(PQ) in every tensor factor.

For charts (U,B),(V,C), choose the second feature with -C. If U+V!=K^n their annihilators have a common nonzero form; choosing bases containing it gives a factor ell^(2(p-1))=0. Otherwise the annihilator bases together span the annihilator of U intersect V. Put d=i+j-n. Change coordinates so this intersection is the first d-space, and the two annihilator products saturate all remaining coordinates. The pairing becomes the d-variable Gaussian integral for (B-C)|_(U intersect V), up to a nonzero (p-1)-st power scalar coming from the coordinate and annihilator basis changes. The tensor removes this scalar. Hence
    <Psi_(U,B), Psi_(V,-C)> =
      (h!)^(-df) chi(det((B-C)|_(U intersect V))) if U+V=K^n,
      0 otherwise,
where chi(z)=z^((q-1)/2), including chi(0)=0, and the zero-dimensional determinant is 1. The factor h! is in F_p, and the determinant is calculated in any basis (its character is unchanged under congruence).

The preceding normalized Pluecker proof (section 3) shows the wedge determinant for a full projection sum is (-1)^i det(C-B) on the same intersection, up to a square. Thus on each fixed pair of layers its character kernel differs only by a nonzero constant scalar from this Gaussian kernel. In the strict threshold correction at k=D we require d=2a>0 and multiply by chi((-1)^a). Wilson's factorial identity (h!)^2=(-1)^(h+1) in F_p follows by pairing k and p-k in (p-1)!; therefore the Gaussian factor (h!)^(-2af) differs from this sign by (-1)^(af). On a fixed parity block i=epsilon+2u,j=eta+2v we have a=u+v-m, so the ratio factors into a row-layer scalar and a column-layer scalar times a constant. Reversing the chart form C is also a within-layer permutation. Thus the Gaussian model gives exactly the same rank for the strict-threshold block form. We may alternatively use the already proved flag rank formula directly with the new pair ranks.

## 3. Exact span of each layer

Let T_i be the span of all even-degree reduced monomials of total degree at least (n-i)(p-1). Then
    span_K {Psi_(U,B): dim U=i} = tensor_{s=0}^{f-1} T_i^[p^s].
The inclusion follows from the minimum degree of the annihilator product and the even Gaussian degrees. For the reverse inclusion first take the coordinate i-space. In the Gaussian factors each chart variable occurs with exponent <p. Each even reduced monomial in the first i variables occurs as a coefficient of a chart-variable monomial with nonzero coefficient: pair its multiset of coordinate indices into diagonal or off-diagonal pairs, use the corresponding quadratic factors, and note the factorials and powers of 2 are units. For a fixed chart-variable monomial its projection exponent is uniquely determined by the pairing counts. Across Frobenius factors the chart-variable exponents have distinct base-p digit vectors, bounded by q-1. Thus field interpolation independently extracts every tensor of even monomials in the first i variables, saturated in the remaining n-i coordinates.

The span of layer features is invariant under invertible linear substitutions of x, since they carry the chart and its annihilator to another chart, with only the already canceled basis scalar. For an elementary transvection x_j -> x_j+xi x_l, its action on each reduced monomial in one factor has parameter degree <=p-1. On the tensor the degrees are exactly the distinct base-p digit sums between 0 and q-1, so interpolation extracts each coefficient action in each factor separately. In particular one may transfer a single unit of exponent from a positive coordinate j to a coordinate l with exponent <p-1; the coefficient is the source exponent, a nonzero field element. These moves connect every reduced monomial of a fixed total degree (successively move a unit from an excessive to a deficient coordinate). For every even total degree d between (n-i)(p-1) and n(p-1), a saturated-extra seed of degree d exists because the remaining i exponents can have any total in [0,i(p-1)], including the required even total. Hence independent transfers in the tensor factors yield every desired basis tensor. This proves equality.

In one factor the perfect pairing is coordinatewise complement, so its rank between T_i and T_j counts all even-total monomials of degree between (n-i)(p-1) and j(p-1). Complementation gives exactly the stated R formula. Independent tensor factors raise this integer rank to the f-th power. This proves the theorem for every i,j, even when i+j-n is odd, by the constant-scalar comparison with normalized Pluecker characters above.

For the full range the even/odd total monomial counts have sum p^n and difference (sum_{a=0}^{p-1}(-1)^a)^n=1. Thus the full rank is (p^n+1)/2.

## 4. Jordan consequence and reproduction

The nested-flag threshold lemma and exact layer-indicator overlap/rank correction of sections 5–6 of the preceding manuscript apply unchanged, since the rank of each of their prime pairings is now evaluated by the theorem. No new graph-theoretic assumption is made. The stated Jordan multiplicity follows by the second rank difference using the already established high-power ranks.

The script [symplectic_gaussian74.py](../sims/symplectic_gaussian74.py) compares every entry of the closed formula with the independent exterior-power coefficient elimination for 12 prime/rank tables (p=3,D=2..7; p=5,D=2..4; p=7,D=2..3; p=11,D=2). It also independently multiplies truncated polynomials, computes ordinary determinants by elimination, and verifies Gaussian multiplicativity, covariance under random linear substitutions (including singular), and the top-coefficient identity in 144 fixed-seed triples over p=3,5,7 and dimensions 1..4. All PASS. The unbounded proof above, not a finite-scan inference, establishes the general formula. The earlier literal graph checks still apply.

The odd symplectic second-block count is now as explicit as the Hermitian formula. Remaining general odd-prime prime-rank simplifications concern the two quadratic families; general smaller Jordan blocks remain open. No external novelty or end-to-end Lean claim.
