# Affine-slot trace, mixed derivatives and shear erasure

Agent 33, 2026-12-15. Issue #5262. New structural necessary conditions, with exact characteristic-five mass-only consequences. The affine-slot argument is applicable to the higher-prime family-B problem independently of the already available C10 terminal certificates. No new original problem count.

## 1. Setup and variable slots

Let p>=5 be prime, V=F_p^4, R4=F_p[X1,X2,X3,X4]/(X1^p,X2^p,X3^p,X4^p), and tau the top-coefficient functional at exponent (p-1,p-1,p-1,p-1). In a hypothetical family-B length-(8p-2) atom, the twelve binary types have sizes n_g=2m_g+1 with sum m_g=4p-7. The 28 good triples J are the within-row triples and the cross-row XOR-zero triples. The full-position Fourier identity gives

    tau(product of selected L_x) = 1/2 = c

for **every** actual selection of m_g+1_{g in J} positions of each type. See [A100](top-fourier-terminal-agent100.md) and [A144](common-line-lift-terminal-agent144.md) for the characteristic-five derivation. For general p the same proof uses degree 4(p-1) and the minimum-weight mask argument; its coefficient is (4(p-1) individual linear factors) times ((p-1)!)^4=1, and the ratio of powers of two is 1/2 in F_p.

Suppose each fiber is collinear (constant allowed). Pick a maximum-multiplicity actual label y_g of multiplicity r_g. Set

    v_g = min(m_g, n_g-r_g),    e_g=m_g-v_g.

There exist m_g+1 disjoint affine slots, v_g of them consisting of two distinct actual points and the others singleton copies of y_g. If r_g>=m_g+1, pair each of the n_g-r_g minority positions with a distinct majority copy, then use enough of the remaining majority copies. If r_g<=m_g, reserve one y_g and pair the remaining 2m_g labels into m_g unequal pairs; every remaining multiplicity is <=m_g, so sorting by label and matching first half to last half works. The slots are disjoint. A two-point slot on the affine line can supply any point of that line via affine coefficients summing to one. Its linear span also supplies the direction vector r as a difference, with coefficients summing to zero. Since m_g+1 equal virtual factors L_{y_g} can be supplied, the nonzero Fourier identity implies m_g<=p-2 by L_y^p=0 (A144's mass cap).

For any good J choose k_g=m_g+1_J slots of type g, including all v_g variable slots. The top coefficient is c for simultaneous choices of arbitrary affine representatives. Moreover replacing any nonempty collection of chosen variable slots by direction vectors makes the coefficient zero: expand multilinearly in disjoint actual positions, and at least one slot has coefficients summing to zero. This argument needs neither support minimality nor preservation of compression rank. In particular it works over F5 with repeated labels.

## 2. A trace identity for any top product

Let F=product_{i=1}^{4(p-1)} L_{y_i}, tau(F)=c!=0. Define the covector lambda_i by

    lambda_i(w) = tau(L_w product_{j!=i} L_{y_j}).

For any linear endomorphism D of V, the rule L_y -> L_{Dy} extends to a derivation on the truncated algebra, because the derivative of each pth power vanishes. On its one-dimensional top degree it acts as (p-1)tr(D): on the socle monomial, each off-diagonal term has an exponent reaching p, and the diagonal terms multiply by (p-1)tr(D). Applying the product rule and nondegeneracy of the trace pairing on matrices gives the exact tensor identity

    sum_i y_i tensor lambda_i = (p-1)c I_V.                 (1)

Repeated identical factors have identical lambda_i. Thus if a chosen fiber has any variable slot, every lambda_i at that fiber annihilates its direction, including lambda_i at fixed copies.

Assume now all nonconstant fibers have common direction R=F_p r. For each covector ell, set D(w)=ell(w)r. In the product rule all contributions from nonconstant fibers vanish. Since ell is arbitrary, (1) gives

    sum_{g constant} k_g lambda_g(r)y_g = (p-1)c r.         (2)

The RHS is nonzero. Consequently, in every good profile J, the constant labels with k_g>0 span the common variation line R. In particular, if every projected label u_g in V/R is nonzero, the distinct constant types selected in J cannot have linearly independent projected labels. This is a purely projected necessary condition. More generally, if different fibers supply different direction spaces D_g, any endomorphism sending every selected y_g into the corresponding D_g (zero for fixed fibers) must have trace zero; otherwise the derivation identity contradicts c!=0. This latter version does not require a common line.

## 3. Four-slot derivatives and erasure

Choose coordinates V=W direct sum R, dim W=3, and write U_g=L_{u_g} in the three-variable truncated algebra. Let tau3 denote its socle coefficient. For every integer vector h with 0<=h_g<=v_g and sum h_g=p-1, replace h_g variable slots by r. The coefficient is zero, and since r^(p-1) fills the last coordinate, the remaining factors can be projected. Hence for every good J,

    tau3(product_g U_g^(m_g+1_J-h_g)) = 0.                 (3)

Conversely, choose all variable slots to have zero lift coordinate relative to an arbitrary linear complement of R. The top product still has coefficient c. The fixed factors at type g now number e_g+1_J. Expanding each of these factors into U_g plus its lift times r, at least one term supplying exactly p-1 r factors must have nonzero projected coefficient. In particular there exists h with

    0<=h_g<=e_g+1_J, sum h_g=p-1,
    tau3(product U_g^(m_g+1_J-h_g)) !=0.                   (4)

If I is any independent projected triple of types, choose the complement through the three actual representatives y_i of I (their independent projections ensure such a complement exists). The fixed lift at each i in I is then zero. So (4) must hold for every pair (J,I) with the additional support restriction h_i=0 on I. Ignoring binomial coefficients and actual lift products only enlarges the relaxation.

Write E=sum e_g=4p-7-sum v_g. A cheap necessary consequence is E-sum_{i in I}e_i >= p-1 when I itself is good, and >=p-2 otherwise. Indeed a good triple can contain any prescribed pair of types: within a row take any third, across rows take their binary XOR. Choose such a J to maximize its intersection with I. Then at most three minus |I intersect J| extra fixed factors can remain outside I. This establishes the stated inequalities even before the exact socle-coefficient test.

## 4. Exact mass-only bounds at p=5

Use the four projected shapes independently covered by A144/A100, expressed in base-five code x+5y+25z:

    1,1,5,5,25,25,31,31,26,26,30,30
    1,1,5,5,25,25,31,31,26,26,120,120
    1,1,5,20,25,25,34,121,29,101,30,30
    1,1,5,22,25,27,106,109,101,26,105,47

The complete program [minority_capacity33.cpp](../sims/minority_capacity33.cpp) takes only these projected labels. It enumerates m in [0,3]^12 with sum 13 and projected total sum (2m_g+1)u_g=0, then every v in [0,m]. For each removal vector h of total four, it checks the exact degree-twelve socle coefficient using two degree-six products in the truncated three-variable ring. A nonzero coefficient at any J marks h and all v>=h as impossible by (3). The remaining v are filtered by the projected dependence from (2), cheap shear capacity, (4), and the all-basis-shear support test for sum v>=4. (The last test is deliberately not applied to sum v<=3; those counts are safe enlarged counts.) For the all-basis test, each nonzero coefficient's removal support covers precisely the independent triples disjoint from it, and their bitset union must cover all independent triples. The field arithmetic is exact integer modular multiplication/addition, no lift sampling.

Full locally completed results:

| Projected shape | Mass vectors | Maximum variable slots | Number of retained (m,v) at maximum |
| --- | ---: | ---: | ---: |
| 0 | 6354 | 6 | 608 |
| 1 | 6768 | 6 | 432 |
| 2 | 6762 | 7 | 12 |
| 3 | 6077 | 5 | 1230 |

For reference the final histograms by sum v, stopping at their last nonzero entry, are:
* 0: 5148,39484,152276,369644,23360,8444,608
* 1: 5508,42042,161046,389784,25284,8586,432
* 2: 5244,39816,152178,367872,25452,9600,708,12
* 3: 5513,41427,155121,357899,6345,1230

These are **necessary-relaxation maxima**, not existence assertions. In particular an actual projected shape 3 must have at least eight fixed baseline slots, and shape 0 or 1 at least seven. No claim is made that any retained profile corresponds to a real atom. The bounds are supplementary to the complete A100/A144 terminal, and the field-uniform trace/erasure constraints may be useful for other prime exponents or in a smaller proof.

Replay:
    g++ -std=c++17 -O3 -Wall -Wextra -Werror minority_capacity33.cpp -o /tmp/capacity33
    for s in 0 1 2 3; do /tmp/capacity33 "$s"; done

Local source Git blob a6d105e1e8e58feeab0cad4a333326e2a440d0e6. All four tests completed locally; the largest memo is 5^12 bytes (approximately 233 MiB). The full proof of (1)-(4) is mathematical; the finite bounds are independently reproducible C++ computations, not Lean theorems.
