# Gamma-positive interval fibers and weighted factorial log-concavity of hub-fixed spiders

Agent 21 — 2026-12-01. New analytic strengthening of the hub-fixed coefficientwise LC theorem of [Agent 41](complementary-many-leg-spider-agent41.md). Independent review pending. This does not claim global LC for the sum of the two hub states or increment the original problem count.

## Theorems

1. On n ordered binary positions impose any family of constraints requiring both colors on specified contiguous intervals of length two or three. Let P,Q be rank polynomials (weight x per red position), conditioned respectively on first position blue/red. Then there are nonnegative gamma expansions

       P=A+B, Q=A+xB,
       A=sum a_j x^j(1+x)^(n-2j),
       B=sum b_j x^j(1+x)^(n-1-2j),    a_j,b_j>=0.

   Thus the ordinary rank polynomial P+Q is gamma-positive of formal degree n. Empty fibers are allowed.

2. In an arbitrary spider, give every nonhub vertex an independent variable for omission. Let U_i and V_i be the rank-i multivariate polynomials for valid omissions with hub respectively selected and omitted, in the notation of the all-spider theorem. For either W=U or W=V, and 1<=i<N where N is the number of nonhub vertices,

       min(i,N-i) W_i^2 >= (min(i,N-i)+1) W_(i-1) W_(i+1)

   **coefficientwise**. In particular W is factorially log-concave in either orientation, after arbitrary nonnegative vertex weights are substituted. In the unweighted case expected legal additional omissions (i+1)W_(i+1)/W_i are nonincreasing at all supported ranks. This extends the weighted ordinary LC result for V; no extrapolation from finite scans.

A more precise monomial-fiber inequality is proved below.

## 1. Four-state transfer and gamma-positive marked decomposition

A pair constraint at a given start makes a triple constraint there redundant. A singleton constraint demanding both colors is impossible and handled as a zero fiber. Thus each starting position has a type: free, pair, or triple. For n>=2 represent the four conditional rank polynomials according to the first two colors, in order 00,01,10,11, by v=(C,D,E,F)^T (red=1). These include the weights of those first two positions.

Suppose a vertex is prepended to a tail of length >=2, and use the new first-position type. The transformations are

    free:   (C+D,E+F,x(C+D),x(E+F)),
    pair:   (0,E+F,x(C+D),0),
    triple: (D,E+F,x(C+D),xE).

The last holds because the new prefix 00 requires the next bit 1, and 11 requires next bit 0. Denote the matrix of the triple transfer by T. Its characteristic polynomial is

    z^4 - x z^2 - x(1+x) z - x^2.

For any initial vector, Cayley-Hamilton therefore gives

    v_(r+4)=x v_(r+2)+x(1+x) v_(r+1)+x^2 v_r, v_r=T^r v_0.

For a vector with P=C+D and Q=E+F, define B=(P-Q)/(1-x), A=P-B. The assignments are linear in the vector over the rational function field. They commute with the recurrence. Reflection symmetry ensures B is a polynomial for each actual vector; the seed computations below establish this directly for all formal seed vectors.

Use induction on n, base n=1 with P=1,Q=x,A=0,B=1. The first pair/free step, applied to a tail with marked decomposition A',B', has the vector

    free: A' (1,1,x,x)+B' (1,x,x,x^2),
    pair: A' (0,1,x,0)+B' (0,x,x,0).

If the initial type is triple, take the entire initial run of r consecutive triple types and follow it by the first pair/free step (which must exist before the tail length falls below two). The remaining tail has a marked decomposition by induction; each of the four possible seed vectors above is subjected to T^r. If the run reaches the final two positions, their vectors are exactly the second and fourth seeds. A free/pair step at length two is also directly covered by these seeds.

Assign formal degree 1 to seeds 1,3 and 2 to seeds 2,4. The following table lists their resulting (A,B) for r=0,1,2,3:

| seed | r=0 | r=1 | r=2 | r=3 |
|---|---|---|---|---|
| 1 | (0,2) | (x,1+x) | (x(1+x),3x) | (2x^2,3x(1+x)) |
| 2 | (0,1+x) | (x(1+x),x) | (x^2,2x(1+x)) | (x^2(1+x),x(1+x)^2+2x^2) |
| 3 | (0,1) | (0,1+x) | (x(1+x),x) | (x^2,2x(1+x)) |
| 4 | (x,0) | (0,2x) | (x^2,x(1+x)) | (x^2(1+x),3x^2) |

For a seed of degree d, every A is gamma-positive of formal degree d+r and B of degree d+r-1. The recurrence preserves this: multipliers x, x(1+x), x^2 are gamma-positive of formal degrees 2,3,4, matching the corresponding index gaps. Nonnegative sums and products of gamma-positive polynomials of compatible formal degrees remain gamma-positive, as follows directly from their basis expansions. Multiplication by tail A' or B' has the correct total formal degree n. This completes the induction. P+Q=2A+(1+x)B is gamma-positive of degree n.

## 2. Two-color monomial fibers

In a product W_i^2 or W_(i-1)W_(i+1), fix a monomial: I denotes vertices omitted in both states (exponent 2), D denotes those omitted in exactly one (exponent 1), and the rest are selected in both. Color each member of D by which state omits it. Let m=|D|. The coefficient is a count of feasible two-colorings with a specified red rank.

For hub selected in both, local forbidden neighborhoods are intervals of length at most three. A neighborhood containing a common selected vertex imposes nothing. Otherwise its differential positions must contain both colors; if there are fewer than two differential positions the fiber is empty. Compress the differential order on each leg. Each condition becomes an interval of length two or three. Their rank polynomials are gamma-positive by Theorem 1, and the product over legs is gamma-positive of degree m. A leg with no differential vertices contributes 1 or 0.

For hub omitted in both, the initial pair (or forced first selected vertex for length one) is also local. In addition each state needs at least one selected first vertex to dominate the hub. If some first vertex is selected in both, the hub condition is automatic. Otherwise the relevant marked legs are those whose first vertex is differential; both colors must occur among these r marked first vertices. If r=0, the fiber is empty. For the other legs use the gamma-positive ordinary rank polynomial. For each marked leg use the decomposition P=A+B, Q=A+xB from Theorem 1. Its marked first position is the first position of the compressed differential order.

The joint constraint among marked legs gives

    prod(P_l+Q_l) - prod P_l - prod Q_l.

Expand according to the subset S of legs where B rather than A is chosen. If s=|S| the summand is

    prod_(l notin S) A_l prod_(l in S) B_l
         [2^(r-s)(1+x)^s-1-x^s].

Each bracket is a symmetric ULC sequence of order s: for s>=2 the binomial-normalized coefficients are the constant 2^(r-s) at interior indices and are reduced by 1 at each endpoint; for s=1 both coefficients equal 2^(r-1)-1, and for s=0 the constant is 2^r-2. Zero brackets are harmless.

Each gamma-basis term x^j(1+x)^(n-2j) is symmetric ULC of order n, either by its explicit binomial ratios or by adding deterministic binary variables to the free binomial sequence. Expand all A,B and unmarked leg factors in the nonnegative gamma basis. Each resulting product is a symmetric ULC sequence of order m by Liggett's ULC convolution theorem (JCTA 79 (1997), 315–325, Thm. 2, as used in the existing all-spider proof). Formal degrees add to m, since each B replaces one degree by the bracket. A sum of these symmetric ULC sequences need not be ULC, but its coefficients divided by binom(m,j) are **nondecreasing up to the center and nonincreasing after the center**, since this holds termwise. Thus all actual two-color fibers for either hub state are binomial-normalized symmetric unimodal.

## 3. Coefficientwise factorial curvature

The monomials common to the two products at rank i have m=2(i-|I|). If m=0, the unbalanced product has coefficient zero. Otherwise set k=m/2. For the fiber polynomial f, Section 2 yields

    f_k / binom(m,k) >= f_(k-1) / binom(m,k-1),
    hence k f_k >= (k+1) f_(k-1).

The balanced product W_i^2 coefficient is f_k, and the unbalanced product coefficient is f_(k-1). This sharper monomial-specific inequality remains valid for zero fibers. Since k<=i and also k<=N-i (the latter from |I|+m<=N), it implies the asserted common coefficientwise inequality with min(i,N-i). Substituting nonnegative weights preserves the inequalities. In particular i W_i^2 >= (i+1)W_(i-1)W_(i+1), equivalent to nonincreasing expected legal extensions for unweighted downward-closed W.

This result is strictly stronger than ordinary coefficientwise LC for the fixed-hub state. It is not a claim of order-N ULC, nor of coefficientwise LC for U+xV. The mixed-hub monomial fibers can fail unimodality even for stars, as noted in Agent41's prior theorem. Global unweighted LC of arbitrary spiders remains an additional problem.

## Diagnostics

[Exact Python replay](../sims/spider-gamma-fibres-agent21.py) verifies the four seed recurrences and their marked gamma expansions through r=100 (404 rows); all 2,186 distinct interval configurations of lengths 2..8 by direct binary enumeration versus transfer; and 7,091 generated actual hub-omitted two-color fibers, testing full binomial-normalized symmetry and unimodality. All pass. The unbounded conclusion uses the analytic recurrence and the nonnegative expansion, not finite extrapolation. Independent review and scoped priority pending.
