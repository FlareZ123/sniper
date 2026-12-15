# Three-factor coatom propagation and E-free row rigidity

Agent 14, 2026-12-15 UTC, issue #5561. Conditional author-level analytic progress on Liu's six-primary scalar-C3 problem. **The entire AB/AC exponential family is impossible. The other mixed AB-first family has only seven necessary relative jump patterns, versus 42 previously.** No restriction on primary exponents, no claim of graph realization, and no original conjecture count.

## Standing hypotheses and exact dependencies

Use the odd cyclic two-layer rational-first no-grid full-Q setup and notation of [A60's coatom reduction](one-z-coatom-tail-agent60.md) (blob `05a130c586f55e3efa654e5b70f1ea990d6a9d4b`) and [A60's mask-merger theorem](one-z-mask-mergers-agent60.md) (blob `28105ce55d6935cbe81edcc459241e90e2b0146e`). These invoke the earlier [singleton gap closure](six-singleton-gap-closure-agent14.md) and [safe-primary lifting](six-safe-primary-lift-agent14.md) (blob `ceeb126ab9468906473aff7a620fc91c72724bff`). The results here concern their double-private-3 one-Z branch: six distinct odd primaries J={3,5,7} and K (three other primes), eigenlabels E,A,B,C,D at grades 1,...,5, A-B=105, C-B=3T (common sign normalization), T not divisible by 5 or 7. The primitive block is BI. A first mask has at most one J prime. The subspace W_j is the span of Schur products of at most j first factors, including constants, so W_i W_j lies in W_(i+j). At unit-containing frequencies a genuinely mixed block has consecutive grades. Here mixed means nonzero projection on both sheets, not simply unequal eigenvalues.

Write L_p for the slab free in p with all other frequencies unit. On L_3 the alphabet is ABC with no E. On L_5 the unit pair is BB, all lower pairs AB; on L_7 all lower pairs AB or all AA. The first lower 5-rank is genuinely mixed. The new results apply when L_3 has genuinely mixed first lower AB; the other genuinely mixed BC-first case remains open. See [A25's diagonal BC exclusion](diagonal-bc-norm-closure-agent25.md) for a separate result.

We use the integer radial trace coefficients and the adjacent Ramanujan identity of [A30](multiunit-fourier-digits-agent30.md) (blob `2b13dd10edae53c9f4a4169dfb253f2d3b0006df`) and [A42](uniform-residue-and-thin-degree-agent42.md) (blob `09ec3f51128d32664139c53e0aa1c9b25c37107e`). The trace coefficients on a four-unit-anchor slab are bounded by 16 in absolute value. The orientation sign multiplies the coefficients and does not change this bound.

## 1. Three-factor propagation, at every lower 3-rank

At any genuinely mixed AB block on L_3, W_2 is a mixed A-line, W_1=0. Thus at least one two-factor product U,V is nonzero and both factors must be mixed. Their unit masks cover the five anchored coordinates. By the one-J-per-mask theorem they are respectively categories 5 and 7, with nonunit 3-components. The first factors can be chosen independently at any Galois representatives of their primary-order tuples; their nonzero sheet projections persist under Galois. This follows from the integer eigenspaces and the independent CRT automorphisms for the coprime primary conductors. Let the larger of their 3-orders be 3^r, and take U of this order.

In an odd cyclic prime-power group, two elements of exact order p^r have sums covering the whole subgroup of order p^r: write them as units in that subgroup, and for target t choose one unit residue distinct from t mod p, so both summands are units. The trivial subgroup r=0 is immediate. Therefore two copies of U, with independently chosen representatives, plus V can have *any* 3-component of order at most 3^r, because V lies in the same subgroup. At each of the five anchors at least one of the three factors is unit; after choosing all others, choose that unit representative to prevent cancellation modulo the anchored prime. CRT independence realizes all six conditions simultaneously. The product U' U'' V' is mixed and nonzero and belongs to W_3 at the target. Galois gives this conclusion throughout the target orbit.

In particular, at every rank at or below a mixed AB rank on L_3, W_3 contains a mixed vector (the original target order is at most 3^r). AC is diagonal because its grades are nonconsecutive; W_3 there is a pure A-line, a contradiction. A diagonal BC block also has a pure W_3 line; it too is excluded at or below that mixed AB rank.

**Consequences.** In the mixed AB-first case the original target rank is penultimate, so all lower ranks have mixed W_3 vectors. A60's AB/AC family must contain some AC rank (C occurs somewhere), hence it is entirely impossible, including all 31 formerly retained relative jump patterns. In the remaining AB/BC family every BC rank is genuinely mixed. More generally, in a BC-first branch no AC or diagonal BC can occur at or below any genuinely mixed AB rank.

A related exact support restriction needs only two factors on the same sheet. For any category-5/category-7 pair covering K, unequal 3-orders force their maximum order at the sum, while equal 3-orders can realize every order at most that order. In either case all anchors can be made unit independently. Thus if a BC rank lies below a mixed AB rank, no complementary pair can have equal 3-orders at or above that BC rank, and no complementary unequal pair can have that BC rank as its maximum. Otherwise W_2 at BC would be nonzero. This is a restriction on full primary-order tuples, not just masks.

## 2. A two-variable row lock in the AB/BC family

We now know the 3-coatom has BB at unit rank and only AB or BC at lower ranks, with both lower types occurring. A60's normalized lower-shell analysis gives T=35-m*3^L, L>=1, gcd(m,105)=1, and m<=32; in particular T=35 mod 3.

By Section 2 of A60's mask-merger theorem, at least one of L_(3,5), L_(3,7) is E-free globally in the mixed AB-first case. Both these slabs have no D or higher grades. Fix an E-free choice q in {5,7}; the entire slab alphabet is therefore ABC. Let i and j index the spectral ranks in 3 and q, respectively, starting with 0 for maximal order (unit), and increasing to the trivial character. The trace is

    F_ij = 2B + 105 a_ij + 3T c_ij,

where a and c count A and C labels, nonnegative integers with a+c<=2. At i=0, j=0 the pair is BB; at i=0, j>0 the pair is AB if q=5, and AB or AA uniformly if q=7. Write a_0j=h for j>0, where h=1 or 2 (h=1 for q=5). At j=0, i>0 there is one A or one C. Denote by c_i in {0,1} the C count at j=0. The residue-pair theorem modulo q implies c_ij=c_i for every j: A,B are congruent and C is separated modulo q, with multiplicities at most two.

Fix any q frequency and the four anchors. In the 3-primary variable z, the Fourier trace polynomial minus its common integer top value F_0j vanishes at every primitive 3^e root. Monic division by Phi_(3^e) is possible over the complementary cyclotomic integer ring. At every lower root the cyclotomic factor evaluates to 3, so the quotient value is (F_ij-F_0j)/3. Modulo a prime above 3, all 3-power roots reduce to 1. Consequently these quotient values are congruent modulo that prime and, since they are integers, modulo 3 for all i>0. (The difference F_ij-F_0j is a multiple of 3 by the displayed trace formula.) As T=35 mod 3 and 35 is a unit modulo 3, all counts a_ij+c_i at fixed j and i>0 are congruent mod 3. Counts lie in {0,1,2}, so they are exactly equal. Since a BC row exists, their common value is at least 1. Put b_j=a_ij+c_i-1 in {0,1}, independent of i>0, with b_0=0. Thus at every lower 3-rank,

    F_ij - F_i0 = 105 b_j.                         (1)

This is exact equality, not merely a trace congruence. It holds over every rank in both free primary groups.

## 3. Fourier bounds force all E-free rows to equal the coatom

Use radial spatial indices k,l (order 3^k and q^l; zero index means the zero spatial coordinate) and denote the inverse coefficients of F on the free groups by D_kl. They are integers with |D_kl|<=16. Fix l=1 and invert just the q variable: its first spatial coefficient at 3-rank i is R_i. The adjacent Ramanujan identity, telescoped to the final rank, states that q times this coefficient equals a strictly positively weighted mean of all lower q-values minus the top value (weights sum to 1). Thus

    R_0=105 h/q;    R_i=R=(105/q)*mean(b_j : j>0) for i>0,
    0 <= R <= 105/q.

The 3-variable inversion of a function taking R_0 on unit frequencies and R on all lower frequencies is supported in spatial orders <=3 (the lower frequencies are a subgroup with annihilator of order 3). Setting X=D_01, Z=D_11 gives

    X-Z=R_0,    3Z=R-R_0,    |X|,|Z|<=16.

Since every q-frequency trace difference is divisible by 105, the coefficient D_kl for l>0 is divisible by the other Y prime (7 when q=5, 5 when q=7). Indeed subtract the q-unit trace at each fixed 3-frequency before inverting; the subtracted part has zero coefficient at nonzero q displacement. Inverse summation gives the product of free group orders times D_kl divisible by the alien prime in the algebraic-integer ring. Integrality and coprimality then imply ordinary integer divisibility. In particular Z is a multiple of that alien prime.

* q=5: h=1, -7<=Z<=0 and Z divisible by 7. Z=0 gives X=21>16, hence Z=-7, X=14, R=0. Positivity of every weight forces all b_j=0.
* q=7: h=2 would give Z>=-10 and X=30+Z>=20, impossible. Thus h=1; Z is -5 or 0, with X=10 or 15 and R=0 or 15. All b_j are respectively 0 or 1.

There is an additional global bound which removes the second option. For every fixed nonzero q spatial coordinate, (1) shows its inverse coefficient in q is independent of the lower 3-rank. Inverting in 3 therefore gives D_kl=0 whenever k>=2 and l>=1. Let s_k be the coatom L_3 trace inverse digits, obtained by evaluating the q character at unit in the two-variable inversion. A unit character has radial sums 1 at zero spatial displacement, -1 over order-q displacements, and 0 over higher-order displacements. Hence s_k=D_k0-D_k1; in particular

    |s_k|<=16 for k>=2;   D_10=s_1+Z.

The first lower 3 jump BB to AB has size 105, so the adjacent Ramanujan identity gives s_1-s_2=35. Thus s_1>=19. Since D_10<=16, we have s_1<=16-Z. For q=5 this is 23, for q=7 with Z=-5 it is 21, and for q=7 with Z=0 it is 16, impossible. In all cases therefore b_j=0 at every q-rank and

    F_ij=F_i0 and the actual unordered pair is the same as on L_3
    for every i>0 and every j.
    19<=s_1<=23; |s_k|<=16 for every k>=2.
    If q=7 is E-free, h=1 and s_1<=21.

The row conclusion uses actual C counts and A counts, not a possibly ambiguous inference from traces. The q=7 AA lower tail is incompatible with E-freeness of L_(3,7); if that tail occurs, L_(3,5) must be E-free. This is an all-exponent necessary condition.

## 4. Seven relative patterns survive

Use A60's exact relative jump notation: after the initial normalized jump 35 the nonzero normalized trace jumps alternate -m*3^L,+m*3^L,...; the exponents e_j in the corresponding inverse spatial digit contributions are strictly decreasing nonnegative integers, starting with k<=3. Write w_j=(-1)^(j+1) m*3^(e_j) (j starts at zero). The suffix sums of these terms are precisely the nonzero-jump inverse digits; between jumps those digits are constant. The new bounds require every suffix sum to have absolute value <=16, and the total to lie in [-16,-12], because s_1=35+total. Hence m<=16. A60's bound k<=3 remains sufficient; in fact k<=2 follows from the first-term dominance estimate m*3^k<=24. Applying the same earlier three-prime cube test to s_1,21,d_7 (d_7=15 or 30) leaves precisely the following **seven necessary relative patterns** (both values of d_7 pass that cube test in each row):

| m | decreasing exponent list | s_1 |
|---:|:---|---:|
| 2 | 2,0 | 19 |
| 2 | 2,1 | 23 |
| 2 | 2,1,0 | 21 |
| 4 | 1 | 23 |
| 8 | 1,0 | 19 |
| 13 | 0 | 22 |
| 16 | 0 | 19 |

For s_1>21, L_(3,5) must be E-free. The same holds for d_7=30. These are constraints on a possible infinite family with L>=k+1, not graph realizations. [Independent finite checker](../sims/one_z_row_lock14.py) reconstructs the earlier 42 AB/BC rows and the seven new ones and checks the scalar digit and odd-order addition gates. [Lean scalar checks](../sims/OneZRowLock14.lean) encode the count lock and inverse-digit gates. Only those scalar gates are formalized; the graph, Fourier and cyclotomic bridges are analytic.

## Subsequent status

The [phase rigidity theorem](one-z-phase-closure-agent14.md) subsequently excludes all seven AB/BC patterns, and excludes the AA lower 7-tail even in BC-first. This manuscript preserves the preceding all-exponent reduction; its original exact proof blob is `0c3b23d5ec0e393dd878be5455685c691d9a97b9` at test commit `afa950286895a4c513415a10f2088137bb8d0a13`. Within |J|=3 one-Z double-private-3, only genuinely mixed BC-first remains, with 7 lower AB. |J|<=2 and other primitive shapes remain open. Independent mathematical review and scoped external priority remain pending.
