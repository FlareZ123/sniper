# Disconnected components: no delayed axes, common half-primary gap, and repeated-unit coverage

Agent 14, 15 December 2026, #5561. Author-level analytic partial results for Liu's conjecture; independent review and external priority remain open. No original-solution count.

## Statements

Let X be a connected regular simple graph with a rational first nonprincipal adjacency eigenvalue, a full Q-ordering F_i=V_0+...+V_i ending in all vertex functions, and a semiregular cyclic automorphism with two orbits of common odd size n. Factor n into distinct odd primary powers P=p^e. Form the first-support hypergraph on primes using the **nonzero** primary coordinates of each nonzero first frequency, and let its components be whole CRT factors. Put M_p=p^ceil(e/2), B_p=p^floor(e/2), N_*=product M_p.

In a no-grid, non-Schur-closed example:

1. No mixed first line on a nonzero primary axis is delayed (i.e. its W_2 cannot remain a line), at **any order on that axis**. This does not require disconnectedness. Hence every delayed first line is supported on at least two repeated primaries and is nonunit on all coordinates.
2. If the hypergraph has c>=2 components, then N_* divides A_1=lambda_1-lambda_3. More generally N_* divides A_j=lambda_j-lambda_(j+2) for every 1<=j<=c-1. These labels exist for the background comparisons below. The divisibility is valid with arbitrary repeated exponents, arbitrary lower-order delayed blocks, pure first lines, and scalar first/second blocks.
3. If all repeated primaries are in a single component and on each sheet some first frequency there is unit on all those repeated primaries, no such disconnected example exists. In particular **every disconnected rational-first odd full-Q bicirculant with exactly one repeated prime is excluded**, independently of the number and sizes of components.
4. If c>=3 and each component, on each sheet separately, has a first frequency unit on all of its repeated primaries, no such example exists. A component with no repeated prime needs only its ordinary sheet coverage. The hypotheses permit pure first lines and allow squarefree primary coordinates to be missing from the covering first orbit. In particular **at most one repeated prime per component** suffices at arbitrary exponents.

For six primaries, [the unconditional singleton theorem](isolated-primary-components-agent14.md) (exact proof blob 9861875131e7f137b31f539a7ae112038a3682de) already excludes every split containing a singleton. Here theorem 3 excludes all one-repeated cases in the remaining 2+4, 3+3 and 2+2+2 splits; theorem 4 handles 2+2+2 whenever the repeated primaries of each component have joint unit coverage on both sheets. In particular, even three repeated primaries, one in each two-primary component, are allowed. The residual includes two-component splits with repeats in both components, and a three-component split with a component missing joint repeated-unit coverage. Connected cases remain open.

## 1. Notation and existing inputs

Use W_i(g) for the two-coordinate frequency block of F_i, H_g for the Hermitian Fourier adjacency block, and distinct integer adjacency labels lambda_i. All labels are integral because the first eigenspace and its product filtration are rational. Regularity gives equal diagonal entries at zero. Equal diagonals at every frequency on a primary axis give the equitable grid via the quotient by complementary translations and inversion followed by sheet swap. We assume no grid and d>=3.

We use the following inputs proved in [isolated-primary-components-agent14.md](isolated-primary-components-agent14.md), exact blob 9861875131e7f137b31f539a7ae112038a3682de:

* W_2(0) is full. A mixed earliest line at degree i fills either at i+1 (immediate) or i+2 (delayed).
* A mixed first orbit having any unit coordinate upgrades at degree two. In particular every delayed mixed first orbit has all coordinates nonunit (zero allowed).
* The sheet minimum of a nonzero frequency is the first degree containing a vector with nonzero projection on that sheet. It is the shortest nonzero sheet monomial length. These minima add across disconnected components. Local witnesses can omit other components' zero-sum factors and zero-frequency factors.
* An earliest pure line has an oriented diagonal adjacency block with grades equal to its distinct sheet minima. A scalar earliest plane has equal sheet minima and that scalar grade. A mixed line has equal sheet minima i and grade pair (i,i+1) or (i,i+2). Products of mixed earliest local lines remain mixed at the additive minimum; upgrading one immediate factor suffices to fill one degree later. Any local pure/full earliest block makes all W_i at that local frequency coordinate-spanned, and all combined W_i with that local frequency remain coordinate-spanned by grouping monomials and expanding the local factor in pure vectors.
* For every sheet, unit-bearing first frequencies cover every primary by terminal separation. Every primary-axis W_2 has both projections by two-orbit sums, independently of first support.
* The primitive p-unit trace digit lemma and individual diagonal digit lemma: if the trace (respectively one integral diagonal) is constant modulo p on the entire p-unit slab, it is exactly constant there. The diagonal version averages primitive p-unit characters, obtaining integer digits of magnitude <=p-1, and does not assume global diagonal integrality.
* Shortest sheet-word prefixes attain all minima 1..L. Shortest mixed-word prefixes attain all mixed minima 1..M, and delayed-word prefixes attain all delayed minima 1..D. In a separated group A containing a unit-bearing first frequency, a maximal delayed mixed minimum D>0 always has an immediate mixed minimum D or a pure/scalar sheet minimum D+1 (unit-shift bridge, section 5 of that proof). This last argument depends only on the geometry in A, not on the outside group being a singleton.

For a fixed complementary frequency, switching the p-coordinate between zero and exact order p gives trace and determinant congruences modulo the **full** P=p^e. The trace and determinant are integer Fourier transforms of the unit-invariant integer functions R+S and R*S-T*T^-, respectively. In the p-primary spatial coordinate, the character sum difference is P on units and zero on other order shells. Thus unordered integer eigenvalue pairs match modulo M=p^ceil(e/2), since P|(c-a)(c-b) follows from congruent sums and products of (a,b),(c,d), and valuation forces M to divide a factor; the trace supplies the other match. Two successive shifted unordered pair congruences (a,b)~(c,d), (b,c)~(d,f) imply a=c and b=d in the residue ring. For any p-coordinate change, not necessarily order p vs zero, unordered pairs match modulo p by cyclotomic residue reduction.

We also use oriented full-P diagonal congruence at a fixed background whenever all blocks as the p-coordinate varies are diagonal: their diagonal labels are integers, hence the partial spatial marginal after complementary Fourier transform is p-unit invariant. The order-p switch difference in each diagonal is P times an algebraic integer; since the difference itself is integral, the quotient is a rational algebraic integer, hence an integer. In particular, a nonzero coordinate-spanned local background in a different component guarantees this condition. These arithmetic inputs are developed in [A1 primitive components](primitive-supported-components-agent1.md), exact blob 8f71e4edc8cfff8bd93985b55e5f4f651fcc5c45.

Finally, if J is a nonempty proper set of primaries retained primitive, let Q be the product of all complementary primary orders. Compare a frequency primitive in J and zero elsewhere with the same primitive coordinates plus any nonzero complementary frequency. Then

    |trace difference| <= 2^|J| Q,
    |individual diagonal difference| <= 2^(|J|-1) Q     (integral endpoints).

These are the short retained-primitive bounds of [A1 axis-free components](axis-free-components-agent1.md), exact blob 8c6be944bbfa32bcff33f2a1ee05aa5e46076e94. To recall the reason, average spatial binary indicators over unit orbits if needed. At integral endpoints the transform is unchanged; digits lie in [0,1] for a diagonal, [0,2] for the trace. Retained primitive character weights on spatial order shells are 1,-1,0,...; half the 2^|J| nonzero signed tuples have either sign. The difference of the complementary zero and arbitrary character weights is nonnegative, with sum Q. This gives both bounds.

## 2. Delayed first axes are impossible (arbitrary order)

Suppose a nonzero p-axis frequency g of exact order p^k has W_1(g)=W_2(g) a mixed line. Write its normalized slope z_g (second coordinate divided by first). Doubling through its odd-order finite orbit shows |z_g|=1; this holds at every Galois conjugate of g. The unit-coordinate upgrade lemma already handles k=e, so k<e.

Take any first orbit h whose p-coordinate has order strictly greater than p^k. For every integer t, h+t*g has the same coordinate orders as h, and hence lies in its first orbit. The first spaces there cannot have pure vectors: choose pure vectors on the same sheet at h+(t+1)g and -h-t*g; their product would be a nonzero pure vector in W_2(g), contradiction. Therefore they are mixed lines. Complex conjugation and their product at g give

    z_(h+(t+1)g) conjugate(z_(h+t*g)) = z_g.

Their positive magnitudes satisfy adjacent product one. They have period two, and the cycle length p^k is odd, so all magnitudes equal one. This proves balance for every first orbit with p-coordinate order >p^k, including a unit-covering first orbit (which exists by separation).

Two elements of that unit-covering orbit can sum to any desired nonzero p-axis frequency u, cancelling the other coordinates. Their product is balanced and nonzero in W_2(u). If u has W_1 absent, W_2(u) is either a balanced line (giving equal diagonals) or a full scalar grade-two plane. If u has first support with order >p^k, its first line is balanced by the preceding cycle. If its order equals p^k, it is in g's orbit. If its order is smaller, g-u has the order of g; multiplication by its balanced mixed first vector is invertible and sends W_1(u) into the balanced line W_2(g). Thus W_1(u) is itself a balanced mixed line. In all cases H_u has equal diagonals, and so does H_0. The axis grid contradiction proves statement 1.

Consequently every nonzero primary axis block, at every p-adic level, has one of five exact types:

| Type | Sheet minima / eigenvalue grades |
|---|---|
| C1 | both 1, scalar lambda_1 |
| M1 | mixed immediate, (1,2) |
| P_s | pure first on sheet s, (1,2) in sheet order |
| C2 | both 2, scalar lambda_2 |
| M2 | mixed immediate, (2,3) |

For a pure first line the other sheet reaches degree two by unit coverage. If W_1 is absent and W_2 is a mixed line, choose any unit-covering first orbit. It cannot admit pure vectors (their two-orbit product at the axis would be pure and W_2 has both projections); hence it is mixed immediate. Upgrade one factor of its two-orbit product to fill W_3. This proves the last type is M2, not delayed. At squarefree primaries C1 and C2 are impossible by the grid criterion, since every nonzero axis frequency is in one orbit.

## 3. Two general local seed lemmas

Let B be a component and A its nontrivial complement.

### 3.1 Uniform first support on both sheets is impossible

Suppose every nonzero local frequency in B has W_1 with both projections (full, mixed immediate, or mixed delayed). At every primary p of B some p-axis frequency is M1: otherwise all p-axis blocks are scalar C1 by section 2, giving the grid. Fix such a frequency u of p-power order, and write f_i=lambda_i mod p.

Compare (0,a) and (u,a) for every nonzero a in A. By additivity, the comparisons are precisely the separated M1 shift from the singleton proof: immediate mixed minimum i gives f_i=f_(i+2), delayed mixed minimum i gives f_i=f_(i+1), and pure/scalar sheet minimum i gives f_i=f_(i+1) by oriented diagonal reduction. The prefix intervals and unit-shift bridge of section 1 imply one of two alternatives:

* all residues through max(M+2,L+1) coincide, where M is the largest mixed minimum and L the largest sheet minimum in A (with M=0 if absent); or
* f_1 differs from f_2, every nonzero local block of A is mixed immediate, and the residues alternate through L+2.

Indeed if there is any delayed minimum, the delayed prefix and its immediate or adjacent bridge collapse the two colors, then the immediate and sheet tails propagate. Without delays, the mixed-prefix interval gives alternating residues, while any pure/scalar sheet minimum in that interval merges them; a sheet minimum beyond the interval must be pure/scalar and merges or extends them.

The first alternative is impossible for this p. Every p-unit local b in B is C1 or M1 (a unit-bearing mixed first is immediate), so at (b,a) the labels are all in the collapsed interval, including a=0. Thus the trace is constant modulo p on the whole p-unit slab. If some p-unit b is M1, the exact trace is not constant: take any nonzero first frequency a in A. Its earliest shape is mixed, scalar, or pure; the product with b gives trace lambda_2+lambda_3, 2lambda_2, or lambda_2+lambda_(j+1) (j>=2), respectively, different from lambda_1+lambda_2. If instead every p-unit b is full C1, every block in the slab is diagonal with integer labels, and its individual diagonal residues are constant. The individual diagonal digit lemma then gives exact constancy, but adding a first frequency in A projecting on that sheet shifts lambda_1 to lambda_2. Both contradict the digit lemmas.

Thus the second alternative holds for every p in B. Choose a nonzero mixed immediate first frequency a in A, which exists because every nonzero block there is mixed immediate. At (b,a), a full local first b in B gives scalar grade two, while either an immediate or a delayed mixed first b gives grades (2,3), by upgrading a. At b=0 the grades are (1,2). Modulo any p in B the latter two pairs contain distinct residues, while the scalar contains equal residues. Therefore a full first local b stays full when changing any one p-coordinate: a change to zero or mixed would contradict the unordered pair congruence. Sequentially zero its coordinates to contradict the b=0 pair. Hence there are no full firsts in B.

All p-unit local b are now M1. With A entirely mixed immediate and residues alternating, the trace at every point of the p-unit slab is f_1+f_2 mod p. Exact constancy contradicts the trace change from (b,0) to (b,a). This proves the uniform-support exclusion, including delayed mixed nonunit first blocks in B.

### 3.2 Every component has a low-grade seed

Every component contains at least one of P_s, C2, M2 at some nonzero local frequency. If none existed, section 2 would force every nonzero primary axis to be first-supported on both sheets. Choose a nonzero local frequency not first-supported on both sheets with a smallest support mask (number of nonzero primary coordinates). It has at least two coordinates. Split off one axis, leaving a nonzero proper subfrequency. Both local blocks are first-supported on both sheets by minimality. The axis factor is C1 or M1, never delayed, by section 2. Their product supplies both projections at degree two. If the target first block is pure, this gives P_s. If first support is absent, its W_2 is full C2 or is mixed; in the latter case upgrading the immediate axis factor fills at degree three (a full axis factor would have filled at degree two), giving M2. Contradiction. Thus every nonzero local frequency would have both first projections, contrary to section 3.1.

We will also use a dichotomy: a component either contains a mixed immediate first seed M1, or contains a P_s seed and, on each sheet, a nonzero pure/full first block projecting on it. If no M1 exists, choose unit-covering first frequencies on either sheet; these cannot be mixed delayed by the unit upgrade, so are pure/full. Section 2 then permits only C1, P_s, C2 on every axis. Without P_s on any shell the axis has equal diagonals, giving the grid. This proves the dichotomy even for components whose only mixed first lines are delayed.

## 4. A common half-primary gap divisor for disconnected support

Fix a primary P=p^e in component C and let u have exact order p on that axis. Use the five types of section 2. Let A_j=lambda_j-lambda_(j+2), D_j=lambda_j-lambda_(j+1), and M_p=p^ceil(e/2).

First suppose some other component B has no M1 seed. By section 3.2 it has a P_s seed and on either sheet a coordinate-spanned first block. At a fixed background involving such a block in B all p-coordinate switches have diagonal integer entries, so the oriented full-P congruence holds.

For any 1<=j<=c-1 choose j other components including B. A background of j first vectors projecting on a prescribed sheet, choosing a coordinate-spanned first in B, has sheet minimum j. A background using the P_s seed in B on its second sheet, and first vectors on that sheet in the remaining j-1 components, has sheet minimum j+1. Both are coordinate-spanned. If u is C1 or M1, both its sheet minima are one; the two backgrounds give P|D_j and P|D_(j+1) (they need not use the same sheet), hence P|A_j. If u is P_s, choose the first background on its second sheet, whose local axis minimum is two. If u is C2 or M2, either sheet has axis minimum two. In these cases the oriented shift directly gives P|A_j.

Now suppose every component outside C contains an M1 seed. For 1<=j<=c-1 take j such components' M1 seeds, giving a mixed immediate background at minimum j.

* u is M1 or P_s: adding u shifts the pair (j,j+1) to (j+1,j+2), so P|A_j by the trace.
* u is C2: adding u makes scalar grade j+2; unordered matching modulo M_p gives M_p|A_j.
* u is C1: adding u makes scalar grade j+1, so P|D_j. Replace one of the j M1 seeds with the low-grade seed P_s, C2 or M2 guaranteed by section 3.2 in its component. For P_s the new background is diagonal with grades (j,j+1), and adding C1 shifts both by one, so P|A_j directly. For C2 the new background is scalar j+1 and shifts to scalar j+2, giving P|D_(j+1) since P is odd. For M2 the new background is mixed immediate (j+1,j+2) and shifts to scalar j+2, also giving P|D_(j+1). In all cases P|A_j.
* u is M2: adding u shifts (j,j+1) to (j+2,j+3), with unordered congruence modulo M_p. If j>=2, the background of j-1 M1 seeds gives the preceding shifted congruence, and overlap gives M_p|A_j. If j=1 and c>=3, the background of two other M1 seeds gives the succeeding shifted congruence; overlap again gives M_p|A_1.

The only outstanding M2 case is j=1,c=2, with a single outside component containing M1. Use its low-grade seed. A P_s seed permits the oriented full-P diagonal comparison of grades (1,2) to (3,4), giving P|A_1. A C2 seed gives scalar grade two to scalar grade four, hence P|(lambda_2-lambda_4); combine the full-P trace equality from the M1 background (lambda_1+lambda_2 congruent lambda_3+lambda_4) to get P|A_1. An M2 seed gives the second shifted pair (2,3)~(4,5), so overlap gives M_p|A_1.

Thus M_p|A_j for every primary, in every case. The primary moduli M_p are coprime, giving N_*|A_j for all 1<=j<=c-1. This proves statement 2. In particular the c=2 arithmetic does not require the complementary component to be primitive-supported or to lack delayed mixed firsts.

## 5. All repeated primaries in one component: short-gap contradiction

Assume statement 3's hypotheses, and let C contain all repeated primaries. Let B be any other component. By section 3.2 B has some local frequency a with sheet minimum two (P_s, C2 or M2), so fix a sheet s where this is true. Choose a first frequency h in C projecting on s and unit on every repeated primary. Since every other primary is squarefree, h is primitive on its nonempty support J. The complementary order Q satisfies

    N_*/Q = product_(p in J) M_p > 2^|J|,

because all repeated primaries lie in J and every M_p>=3. In the vacuous squarefree case choose any nonzero first h on s.

If h is mixed, it is immediate. Instead of a, choose in B an M1 or P_s' seed by the dichotomy, either of which shifts the pair at h from (1,2) to (2,3). Thus its trace difference is A_1 in absolute value, bounded by 2^|J| Q < N_*.

If h is pure or full, its block and its product at h+a are coordinate-spanned, so the integral s-diagonal changes from lambda_1 to lambda_3 by additive minima. The individual diagonal bound is even smaller, at most 2^(|J|-1)Q < N_*. Both contradict nonzero A_1 divisible by N_*.

In particular with exactly one repeated prime, terminal separation supplies the required h on each sheet in its component, even if no primitive first exists on all that component's squarefree primaries. This proves statement 3 and closes the entire one-repeated disconnected family.

## 6. At least three components with joint repeated-unit coverage

Assume statement 4. For each component E_i let R_i be its set of repeated primaries, h_i=|R_i|, U_i=product_(p in R_i) M_p, V_i=product_(p in R_i) B_p. Empty products equal one.

We can omit one component E so that

    product_(i != E) U_i > V_E * 2^(sum_(i != E) h_i)       (6.1)

if every component has a repeat. Indeed the product over all c possible omissions of the ratio of left to right is

    product_(repeated p) [M_p^(c-1) / (B_p * 2^(c-1))]
    >= product_(repeated p) [M_p^(c-2)/2^(c-1)]
    >= product_(repeated p) (M_p/4) > 1.

The second inequality uses c>=3 and M_p>=3. For the last, there are at least c>=3 distinct repeated primes, whose product is at least 3*5*7 times 4^(number-3), strictly greater than 4^number. Thus some ratio is >1. If some component has no repeat, omit that component instead; then all B_p factors outside the retained supports will equal one, so the short-bound advantage below is automatic, even if no repeats exist at all.

Set j=c-1. Choose in omitted E a low-grade seed a and a sheet s of minimum two, as in section 5. In each retained component choose a nonzero first frequency h_i projecting on s and unit on all its repeated primaries; if it has no repeated primaries, choose any first projecting on s. Let b be their tuple (zero in E) and J its nonempty support. Every retained nonzero coordinate is primitive: repeated ones are unit by hypothesis, others are squarefree. All repeated primaries outside E are in J. Let Q be the order complementary to J.

If every retained h_i is mixed, each is immediate; b has mixed grades (j,j+1). Choose an M1 or P_s' seed in E instead of a, shifting the pair to (j+1,j+2); the trace difference is A_j. If at least one retained h_i is pure or full, all blocks at b and b+a are coordinate-spanned (section 1), and the s-diagonal shifts from lambda_j to lambda_(j+2), by additive sheet minima. Hence in either case

    0 < |A_j| <= 2^|J| Q.

But

    N_*/Q = (product_(p in J) M_p) / V_E > 2^|J|.

If E has no repeat, every retained M_p>=3 gives this directly. Otherwise use (6.1) for the retained repeated primaries and multiply by the factors for any additional squarefree retained coordinates, each >2. This contradicts section 4's N_* divisibility. The joint-coverage exclusion follows. If each component has at most one repeated primary, the required coverage on both sheets is automatic by separation.

## 7. Evidence and limits

[DisconnectedPrimary14.lean](../sims/DisconnectedPrimary14.lean) checks seven scalar/logical lemmas: odd-cycle two-step equality, pair overlap, trace cancellation, additive diagonal shift, odd scalar cancellation, strict retained-factor product, and the short-multiple contradiction. All pass locally with Lean 4.36.0-rc2, --trust=0, warningAsError and --error=hasSorry; overlap is axiom-free and the others use only propext and Quot.sound. The Fourier reduction, balanced-line/axis argument, local seed exclusion, component products, prime valuation and averaging are analytic, not end-to-end kernel checked.

The predecessor A1 primitive-supported components theorem requires c>=3 and primitive first support on both sheets in each entire component. The new statement 4 only requires simultaneous unit coverage of its repeated primaries on each sheet (potentially pure, and missing squarefree coordinates), and the new arithmetic statement 2 applies without that coverage and even to c=2. Statement 3 excludes all one-repeated disconnected cases without a component-size restriction. The delayed-axis argument is also available for connected support. Independent mathematical review should prioritize the odd-cycle balancing across lower-order axes, the uniform first-both residue alternative, and the c=2 M2 low-seed case. No full original conjecture solution or external priority is claimed.
