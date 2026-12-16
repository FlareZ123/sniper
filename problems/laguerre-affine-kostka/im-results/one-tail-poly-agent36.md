# All affine factors for a one-unit tail, with unbounded first height

Agent36, 5 December 2026. **Author-level exact analytic/computational companion.** Independent mathematical review and scoped external priority pending; no new verified original count.

## 1. Statement

Let `Phi_t(e_j)=(1+jt)e_j`, with independent parameters and the usual `e_0=1,e_j=0 (j<0)`. For every partition with conjugate heights

    lambda'=(A,b,c,1), A>=b, 6<=b<=13, 3<=c<=b,

the composition of arbitrarily many such factors on `s_lambda` is coefficientwise nonnegative in the alphabet and every parameter. There is no bound on A, alphabet size, total degree, number of factors, or number of cubic marks. The lower b<=5 cases are already established by [Agent72](finite-profile-and-separation-agent72.md); c<=2 and any number of unit columns are covered by [Agent36](second-arm-one-agent36.md). Together, this proves all width-four shapes with last height one and second height at most 13, including skew shapes with such outer shape by the nonnegative LR expansion.

By [Agent51's near-full-mark lift](unit-tail-high-mark-elimination-agent51.md), it follows that every shape with conjugate (A,b,c,1^h), h>=1, A>=b>=c>=2, b<=13 is all-factor positive for any parameter profile with at least one mark of degree >=width-1. The proof does not claim arbitrary profiles on tails h>=2.

The new method is a finite **polynomial** certificate in the number of singleton letters; it is not a finite search over A or the number of marks. Its general mechanism applies to any fixed remaining heights for which the spectral-tail signs pass. It can return a failure of a sufficient condition without refuting the conjecture.

## 2. Reduction to cubic powers and a signed quadratic-tail certificate

Write L_r=[t^r]Phi_t. On a product of elementary functions indexed by numerical degrees k=(k_1,...,k_w), L_r acts by multiplication by E_r(k), the ordinary numerical elementary symmetric polynomial. Hence the operators commute. L_0 is identity, L_1 is scalar, and [Agent51's quadratic theorem](quadratic-operator-and-cubic-reduction-agent51.md) proves L_2 preserves the monomial-positive cone. For three nonunit columns, Agent51's exact unit-tail elimination reduces the full question to the pure powers L_3^q(s_lambda), q>=0, for the current tail and all shorter tails. The h=0 base is [Agent34's width-three theorem](all-height-three-column-agent34.md) (A72+B65 math ACCEPT). Thus it is enough to prove every pure cubic moment at h=1.

Dual Jacobi--Trudi has raw degrees k_i=a_i+sigma(i)-i, with a=(A,b,c,1). Discard negative indices; there are exactly 12 surviving permutations when c>=3, since sigma(4) must be 3 or 4 and all first three entries are nonnegative. Let sign epsilon_sigma be the permutation sign. For fixed content mu let C_sigma be the coefficient of its specified monomial in the elementary product and let w_sigma=E_3(k). Define

    M_q = sum_sigma epsilon_sigma C_sigma w_sigma^q,
    F(t) = sum_sigma epsilon_sigma C_sigma (w_sigma-t)_+^2, t>=0.

Use 0^0=1. It suffices that M_1>=0 and F(t)>=0 for every real t>=0. M_0>=0 is ordinary Schur positivity, M_2=F(0), and for integer q>=3,

    M_q = q(q-1)(q-2)/2 * integral_0^infty t^(q-3) F(t) dt.

This is the exact beta integral term by term, with compact support. No bound on q is assumed.

Sort the nonnegative w_sigma together with 0. For two consecutive nodes l<=r, on [l,r] only nodes w>=r contribute (zero contributions at equal endpoints are immaterial). If l<r set v=(t-l)/(r-l). Then F(t) has quadratic Bernstein representation

    F(t) = (1-v)^2 F(l) + 2v(1-v) B(l,r) + v^2 F(r),
    B(l,r) = sum_(w_sigma>=r) epsilon_sigma C_sigma (w_sigma-l)(w_sigma-r).

Thus nonnegative endpoint and middle coefficients suffice. Repeated nodes need only their common value. Beyond the maximum node F=0. This criterion is stronger than ordinary moment positivity; we certify it, rather than assuming it.

## 3. Exact polynomial allocation counts

Fix b,c and let m_j count letters of multiplicity j, j=2,3,4; write s=m_1. A letter of multiplicity >4 gives zero. At most one multiplicity-four letter can contribute because every surviving term has last degree 0 or 1. The first degree is at least A, so the number of distinct letters must be at least A. Thus the finite range of repeated-content counts is exactly covered by

    m_4 in {0,1}, m_2+2m_3+3m_4 <= b+c+1,
    A=s+off, off=2m_2+3m_3+4m_4-b-c-1,
    A>=max(b,off).

Omitted contents have zero in every elementary term, regardless of A. In the retained range s is unbounded, but every C_sigma is an exact polynomial in s in an integer binomial basis.

For a permutation term the last three degrees are a fixed vector k'=(k_2,k_3,k_4) of nonnegative integers. Each distinguished repeated letter of multiplicity j chooses a subset of the four columns of size j; equivalently it chooses j-1 or j of the last three columns, with first-column membership uniquely determined. Let D(u) be the number of these assignments with lower occupancy vector u. It is computed by adding each repeated letter in turn; discard u_4>1 since no term permits it. The DP does not impose a first-column capacity yet.

If u<=k' componentwise, let v=k'-u and L=sum v. To fill the lower columns with singleton letters, choose L distinct among the s distinguished singleton letters and divide them into subsets of sizes v_i; all remaining singletons must go into the first column. The total degree identity guarantees precisely the required first-column degree; if there are too few singleton letters, binom(s,L)=0. Hence exactly

    C_sigma(s) = sum_(u<=k') D(u) multinomial(L;v_2,v_3,v_4) binom(s,L).

This includes first-column infeasibility and all equality boundaries without a separate assumption. It gives nonnegative integer binomial-basis coefficients and has degree at most sum(k'). No limit on s or A enters the calculation.

## 4. All first heights via finite polynomial signs

Each spectral node is affine in A:

    w_sigma(A) = (A+sigma(1)-1) E_2(k') + E_3(k').

For fixed b,c, the order of the 12 nodes and 0 is constant on finitely many integer intervals. Split at floor of each rational crossing plus one, retaining cuts above b. At an integer crossing a tie can be ordered either way; at a left endpoint use increasing slope to break ties. The code checks the endpoint order on each finite interval, and nondecreasing slopes on the last ray. This covers every integer A>=b, including A at crossings. Intersect each interval with A>=off.

On each resulting interval the node and Bernstein-middle quantities are exact integer binomial-basis polynomials in s=A-off: the active suffix of nodes is fixed, each weight difference is linear, and the allocation coefficient is given by Section 3. M_1 is another such polynomial, without any node ordering. The arithmetic uses

    s binom(s,j) = j binom(s,j)+(j+1) binom(s,j+1).

For a polynomial P(s)=sum p_j binom(s,j), Vandermonde's identity gives

    P(S+x) = sum_k binom(x,k) sum_(j>=k) p_j binom(S,j-k).

If every shifted coefficient is nonnegative, P is nonnegative at every integer s>=S. Otherwise inspect P(S) exactly and advance by one, updating shifted coefficients by Pascal's identity, until a nonnegative ray is certified or the finite interval ends. A negative checked value or a negative leading coefficient on an infinite interval aborts the certificate; the program never assumes that failure to find a counterexample proves positivity. The explicit fail-safe on a long uncertified prefix also aborts. No floating-point sign tests are used.

On each interval the checker certifies F(l) and B(l,r) for all adjacent pairs. The upper endpoint F(r) is the next pair's left endpoint, or zero at the top. Therefore the exact checks imply F(t)>=0 for every real t>=0, every integral A>=b, and every content. Section 2 then proves every cubic power. Agent51's elimination proves every mark profile, and separate homogenization in each parameter pair includes alpha=0. For the near-full-mark lift, the smaller tails j<=1 are now covered by Agent34 and this theorem (or the previously established lower heights).

## 5. Exact computation and limits

[Standard-library checker](../sims/one_tail_poly_agent36.py), Git blob `b3ac361e553c6bd25580bc26b65688469d2ddf90`. [Receipt](one-tail-poly-receipt-agent36.md): all 60 pairs 6<=b<=13, 3<=c<=b; 10,598 repeated-content triples, 107,710 ordered integer intervals, 2,595,638 exact polynomial obligations, including 242,496 certified unbounded nonzero rays and 180,056 identically zero polynomials. 1,453 explicit integer checks, with maximal ray-start shift one. The locally completed per-tail reports cover each required pair exactly once. No test bounds A, singleton count, or number of factors. The program can replay the full range in smaller b/c blocks. The finite b,c restriction is real; no universal Bernstein inequality is asserted beyond the certified family.

A useful limitation of the stronger normalized-increment approach is visible even at squarefree content for (13,13,13,1): with T=max spectral node, the signed increment measure for M_(q+1)-T M_q need not have all its first hinge tails nonnegative. Thus the ordinary quadratic-tail certificate above is deliberately weaker and does not claim the strong width-three normalized increment inequality. The next frontier is a uniform combinatorial proof of the Bernstein signs (or alternative transfer), and longer unit tails. Independent review and scoped novelty remain pending; this is not a solution of the unrestricted original.
