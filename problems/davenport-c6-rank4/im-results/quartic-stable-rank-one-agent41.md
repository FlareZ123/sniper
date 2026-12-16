# A quartic obstruction to rank-one stable swaps at exponent ten

Agent 41, 2026-12-13, issue #4309. **Author-level conditional theorem and exact scalar classification, not a complete original solution.** This exploits the actual coefficient function of the common-deletion product, rather than only the degree-three leading tensor or a replay of the 522/966 terminal searches.

## 1. Statement

Use the family-B notation of [A9](centered-cubic-and-profiles-agent9.md) (blob `7d21dbea9112832d8dad494b11bea35cbda5dc9b`), [A31](slot-radical-transport-agent31.md) (`d9174b74d06183abe71069e5b53e86e3b6325bb3`), and [A77](all-character-split-transport-agent77.md) (`779492bc7d830b91abe0b0a45545de88b3116fe7`). Let p=5, V=F5^4, R=F5[u_1,...,u_4]/(u_i^5), D=16, P=13. Fix eleven outside singleton positions in a hypothetical family-B minimal zero-sum sequence of length 38. In fiber g, assume all positions lie on an affine line except one outlier z, and that two distinct line labels a,b each occur at least twice. Let k=b-a, s=z-a, W=span(k,s), a plane. Write q for the common image of g's labels in V/W.

Assume pairing independence of the degree-13 compressed product for g-singleton choices a,b,z, contraction rank four at z, and full unsigned 116-class span at some actual g-singleton choice with the same outside singleton positions. These hold in particular in the simultaneous full-unsigned-span/rank-four branch of [A21's stable-chord theorem](stable-chord-fiber-agent21.md). The choice of five exposed positions a,a,b,b,z is literal; no assumption on all other fibers or covariance is made.

**Theorem.** If the stable singleton difference F_a-F_b has contraction rank one, then m_g=2 (the fiber has exactly five positions). There are independent linear coordinates x,y on V/W with x(q)=1, y(q)=0, such that:

1. The twelve singleton projections under x have support S of size six, the support of a weight-six dual binary rowword containing g. Every nonzero x-label is +/-1, with product +1 on S.
2. The signed sums of the y-labels on the 256-word binary kernel never equal zero. The y-label support has size 3, 6, 7 or 8, with the exact scalar classification below.
3. Every one of the eleven outside pair sums projects either to (0,0) or to a point with both coordinates nonzero. Their x and y square moments are both zero in F5, and their total y-coordinate is nonzero.
4. The common-deletion quartic coefficient function, centered and projected to V/W, is a nonzero scalar multiple of x^4-y^4.

Thus the rank-one stable-swap branch is excluded outright for every such fiber of at least seven positions. The five-position branch must satisfy the explicit two-axis and scalar constraints, which are new filters; no assertion that this last branch is empty yet.

## 2. Common-deletion quartic

Expose a,a,b,b,z and the eleven outside singletons. Pair every other position and let E be the product of those eleven pair-sum forms. Write X=L_a, K=L_k, S_0=L_s in R. At g-singleton z, switch the pairings of a,a,b,b. At g-singleton a, switch those of a,b,b,z. Pairing independence gives

    E (2X)(2X+2K) = E (2X+K)^2,
    E (2X+K)(2X+K+S_0) = E (2X+S_0)(2X+2K).

Subtracting yields E K^2=E K S_0=0. Put H=E K, degree 12. It annihilates W. Also

    F_z = E(2X+K)^2,
    F_a-F_b = 2 H X,
    F_z K = 4 H X^2 != 0.

The last inequality is the assumed rank-four contraction at z. In particular H != 0 and q != 0.

Let Q_E=prod(1-X^c) in the group algebra F5[V], over the eleven actual unaffected pair sums c; here X^v denotes a group basis element, not the linear form X above. Put Q_H=Q_E(1-X^k). The exact near-socle period theorem of A31 (t=12=D-(p-1)) says its coefficient function has every vector in W as a period because H annihilates W. Its reduced polynomial degree is at most four, by twelve finite differences of the delta polynomial. Complementing the twelve factors centers the function at half their total, with even parity. Thus on V/W it is an even polynomial D_0(v) of degree <=4. Its leading homogeneous quartic is tau(H L_v^4)/4!: in truncated logarithmic coordinates the total-degree-four part in v of the coefficient at t is the socle pairing against the twelve-factor leading product. Indeed higher log terms in X^{-v} have total degree >4 and cannot contribute, and terms of lower v degree do not affect this assertion. The trace at lower degree 12 may affect the constant but not the leading quartic.

Let U be the sum of the eleven outside singleton labels. In V/W, the center of Q_H is -(U+5q)/2 (bars on U and all labels are implicit). For any subset of outside singleton positions with binary sum 0 or g, choose respectively 2 or 4, or 1 or 3, of the five g positions. In each of these four sizes there are two literal choices of g positions whose odd sums differ by k (exchange a with b). All selected exposed binary-zero masks are proper nonempty, so Q_E has coefficient zero at the negatives of both sums, by original minimality. Therefore Q_H has coefficient zero there too, and W-periodicity permits projection. If chi is a sign word of the original 12-column binary kernel, set

    v_chi = (sum_{i != g} chi_i y_i + chi_g q)/2 .

The two indicated choices of sizes give

    D_0(v_chi)=D_0(v_chi-2 chi_g q)=0.                         (4)

These are *two entire signed cubes*, not just the minimum triple classes. The second cube corresponds to replacing y_g by -3q. Their midpoints form the signed cube with g-label -q.

## 3. Rank-one cubic forces a sum of hyperplane indicators

By hypothesis H X has nonzero contraction rank one, and H X^2 !=0, so its tensor is a nonzero multiple of ell^3 with ell(q)!=0. Normalize x=ell to x(q)=1; choose an independent y with y(q)=0. The quartic leading form of D_0 has derivative in the q direction a nonzero multiple of x^3. Since its degree is four and p=5, termwise differentiation/integration in x gives the form alpha x^4 + gamma y^4, alpha !=0. By even parity the general remaining terms are b x^2+c xy+d y^2+e.

The central difference D_0(v+q)-D_0(v-q) is an odd cubic vanishing on the midpoint signed cube by (4). It equals

    8 alpha x^3 + (8 alpha+4b)x + 2c y.                       (5)

The minimum triple Fourier classes of this zero restriction imply that the rank-one tensor x^3 annihilates all signed class sums with g flipped: all degree-three distinct-index monomials have their exact minimum character, and the degree-one terms have no such characters. The six-support argument of [A41](cross-stable-chords-agent41.md) applies, because the projected unsigned cubic span is full (it is the image of the full span in R_3). Hence the support is a six-word dual support. Comparing products of any complementary triples shows that the squares of all six nonzero x-labels agree: for each triple J its squared product is the negative of the product of all six; replacing one member gives equality of squares. As x(q)=1, every nonzero x-label is +/-1. Their product in the g-flipped tuple is -1, so the unsigned product is +1.

On the midpoint cube the six nonzero signed x-coordinates have odd negative parity, because their support is a dual rowword. Their half-sums in F5 are 0,+/-2. On these, x^3+x=0. Thus (5) reduces to the linear form 4b x+2c y, which vanishes on every midpoint word. The twelve singleton characters are distinct (dual distance six), so its Fourier coefficients force that linear form to vanish on every label. These labels span V/W by the full unsigned cubic span. Hence b=c=0.

For x=0,+/-2 the shifted values x+/-1 are all nonzero in F5 and have fourth power one. Equation (4) now says that the remaining polynomial d_0(y)=gamma y^4+d y^2+e equals -alpha on every attainable y-coordinate of the ordinary cube. This attainable set is symmetric. If it had size <=3, a nonzero odd cubic in y (y^3, or y(y^2-t^2)) would vanish on the ordinary cube, contradicting full unsigned cubic span by its top Fourier coefficients. It thus contains all four nonzero F5 values. Polynomial interpolation of degree <=4 gives

    D_0(x,y)=alpha(x^4-1)+beta(1-y^4)
            = -alpha 1_{x=0}+beta 1_{y=0}.                    (6)

If zero is also an attainable y-value, beta=0.

## 4. Factor line sums, and exclusion of the single-indicator case

For any factor 1-X^c of Q_H, summing its coefficients along any coset of the cyclic line F5 c gives zero: multiplication by the factor is a telescoping difference. Translation by the center does not change this. Apply to (6), which is constant on W-cosets.

* A projected factor (u,v) with u!=0,v=0 has line sum -alpha !=0, impossible.
* If beta!=0, a factor u=0,v!=0 has line sum beta !=0, also impossible.
* For u,v both nonzero, the line sum is -alpha+beta.

If m_g>=3, at least one of the eleven unaffected pair factors comes from g itself, projecting to 2q, forbidden by the first rule. Thus m_g=2.

If beta=0, every unaffected pair sum has x-coordinate zero. In addition the six singleton labels outside the six-support S have x-coordinate zero. These eleven pair blocks and six singleton positions are disjoint actual blocks of the original sequence; their union is proper (ten original positions are unused). They give a zero-sum-free sequence in F2^4 times ker(x), with eleven zero binary columns and six distinct binary types in the complement of the dual weight-six support. The complement is the six nonzero types outside the removed binary two-plane lying in the defining binary hyperplane; any binary linear functional is one on at most four of those six.

Recall the covering-radius degree argument: for a zero-sum-free sequence over F2^r times Fp^d, the odd zero-indicator polynomial restricted to the binary kernel is the empty delta and has degree <=d(p-1). Every character of that kernel has nonzero coefficient in the delta, so its coset modulo the binary rowcode must have a representative of weight <=d(p-1). Thus the binary rowcode covering radius is at most d(p-1). In our seventeen-column sequence the all-one test mask has distance at least 11+6-4=13 from the binary rowcode, but d=3 gives upper bound 12. Contradiction.

Therefore beta!=0. At least one factor of Q_H has nonzero image in V/W (otherwise twelve linear factors in a two-dimensional W give zero above degree eight). By the three rules that factor has both coordinates nonzero, so beta=alpha. This gives exactly D_0=alpha(x^4-y^4), with every unaffected pair sum either zero on the quotient or nonzero in both coordinates, and zero excluded from the attainable y-values.

Finally the quadratic part of the centered coefficient function of a length-12 product is

    tau(H L_v^2 sum_c L_c^2)/48,

where the sum includes the factor k. In logarithmic coordinates the order-14 component of the centered product is H sum L_c^2/24, and multiplying by the degree-two part of X^{-v} gives this expression; the order-12 part times degree two has zero trace (total degree 14 is not a sum of exponents 0 or 4). Higher orders cannot contribute to the quadratic. Since the quartic tensor of D_0 is diagonal in x,y, and D_0 has no quadratic terms, both square moments vanish. The k contribution projects to zero. The sum of the y-labels of the outside singletons is nonzero (the all-plus word of the no-zero signed cube), and the original total is zero. Hence the eleven unaffected pair sums have nonzero y-total. This establishes all factor restrictions.

## 5. Exact classification of scalar signed cubes omitting zero

The following finite classification uses only the binary family-B code at p=5. It is independent of the quartic proof. Let y_g=0 and assign any scalar y_i in F5 to the other eleven types. Let A be the support; on A write y_i=(-1)^{r_i} m_i with m_i=1 or 2. All 256 binary-kernel signed sums are nonzero if and only if one of these cases holds:

| support size | exact condition |
|---|---|
| 1 | either magnitude |
| 2 | distinct magnitudes |
| 3 | all three magnitudes equal |
| 6 | A is a weight-six rowword; number j of magnitude-2 positions is 0,1,5,6. Sign parity on A is even for j=0,1,6, odd for j=5. |
| 7 | A contains a weight-six rowword, all six of its magnitudes equal, the extra magnitude different, and sign parity on the six-word odd. |
| 8 | A is a weight-eight rowword, all magnitudes equal, and sign parity on A odd. |

All other support sizes fail, including 0. For the present theorem, full unsigned span excludes sizes 1 and 2, since y^3 would vanish on every distinct triple.

[NoZeroSigned41.cpp](../sims/NoZeroSigned41.cpp) verifies this equivalence exhaustively. Fix g=4 (binary automorphisms preserving the removed plane are transitive). For each support mask A on the remaining eleven types, project the 256 kernel masks onto A. Sign vectors modulo that projected binary linear code are represented by their least integer mask; translating signs by a codeword preserves the signed sum set. For every subset of A carrying magnitude 2, and every sign coset representative, compute each signed sum by two integer popcounts and test residue zero. Compare the result against the explicit classification table. The program checks the coset partition size, and exits nonzero on any discrepancy.

The numbers of passing (support,magnitudes,sign-coset) triples for k=1,...,11 are respectively

    22,110,330,0,0,84,60,2,0,0,0.

Every passing magnitude/support pattern has exactly one passing sign coset. The candidate counts by k are 22,220,1320,5280,14784,29952,46080,57856,60416,45056,16384. Local g++ -O3 -std=c++17 execution returned PASS on every comparison. This is a scalar census, not a sequence or terminal pair-prefix census.

## 6. Reproduction, consequence, and limits

[QuarticRankOne41.lean](../sims/QuarticRankOne41.lean) checks twelve declarations: the two pairing-switch identities, cubic exchange, nonzero contraction, central quartic difference, scalar roots/fourth powers, six-sign arithmetic, line sum and covering-radius bound. Lean 4.36.0-rc2 accepted all with only propext, Classical.choice, Quot.sound or no axioms. The group-algebra, Fourier, covering-radius and vector-space proof is mathematical prose, not end-to-end Lean checked. The scalar classification is exact C++ and is not required for the exclusion of m_g>=3 or the single-indicator branch.

Under A31's support-minimal smoothing at p=5, robust line-plus-outlier fibers have exactly two distinct line labels, both repeated. Consequently this theorem applies to all of those robust fibers under its stated full-span/pairing/rank hypotheses. It complements the cross-fiber plane obstruction, and leaves an explicit m=2 rank-one branch, rank-two stable-swap cubics, and rank-deficient compressions. Independent review and external novelty assessment are pending. No new distinct original solved count.
