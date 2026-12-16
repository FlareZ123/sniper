# Scalar C3: eligible shared matchings force a single merger center

Agent 8, 14 December 2026, issue #4375. New author-level analytic bounded addendum. This is part of the same persistent-identity run as the preceding scalar-C3 notes, not an independent review or an original-conjecture solution.

## Statements and exact scope

Work in the remaining five-primary rational-first, primitive-absent, no-grid, scalar-C3 setting, with arbitrary positive primary exponents. The preceding reductions leave first unit masks of size at most two and a common isolated primary p in the two first-pair graphs. Write

    A=lambda_2, B=lambda_3, C=lambda_4, Delta=A-B!=0.

Call a pair Q on the other four primaries **eligible** when Q is first-supported on both sheets and its complementary pair R is first-supported on exactly one sheet. Thus Q,R form a perfect matching on the sheet owning R. This is a condition on actual first masks, not on edges added to complete a template.

Assume p>=5. Then every eligible pair contains a primary merging A,B,C. If at least two distinct eligible pairs exist, there is exactly one such merging primary among the four nonisolated primaries, and it belongs to every eligible pair.

In particular, for the following actual full edge sets:

    G0 = {ab,bc,bd,cd},
    Type I:  G1 = {ac,ad,bc,bd,cd},
    Type II: G1 = {ab,ac,ad,bc,bd},

the fully occupied Type I configuration is impossible when p>=5. In fully occupied Type II, b is the unique nonisolated primary merging A,B,C; the other three primaries a,c,d each merge A with exactly one of B,C. If p separates C from B, all three leaves merge A with C and separate B.

These conclusions do not exclude arbitrary subgraphs of either maximal template. Such subgraphs may lose shared edges or their exclusive complementary witnesses. The p=3 case is outside the first assertion because the binary digit bound is four.

## 1. The eligible-pair slab

Let Q={x,y} be eligible, with complementary pair R={r,s} exclusive to sheet zero after orienting the sheets. Let L_Q have p,r,s unit and x,y arbitrary.

Because Q is first-supported on each sheet, the standard completion/subtraction argument gives X_i>=2 and P_i<=4 throughout L_Q for both sheets. Hence every block has labels in A,B,C. The first singleton {p} and the R-first witness give an A-occurrence on sheet zero.

In fact sheet one has X_1>=3 throughout this slab. Any two-factor first word reaching the three unit anchors p,r,s must use the singleton {p}: p is isolated in both pair graphs. Its other factor would have to be the pair R, which is absent on sheet one. No other two masks of size at most two cover the three anchors. Consequently every A-occurrence is a pure sheet-zero eigenvector.

The x- and y-coatoms have no grade-two projection on either sheet. Each has p and three other primaries unit; a first singleton {p} and one additional pair cover at most three of those four anchors. Their universal pure-grade-four bound therefore leaves only labels B,C.

The common isolated primary p is singleton-private in the cover {p},Q,R, so p divides Delta. All of these statements hold on the entire free-coordinate slab, at every primary rank.

## 2. A Z endpoint when p>=5

Compare an A-occurrence on L_Q with each adjacent B/C coatom. Each free primary must merge A with B or C. Its restricted type on A,B,C is one of

    X: A=C!=B,    Y: A=B!=C,    Z: A=B=C.

At an X- or Y-primary t, its coatom is scalar BB: its labels are B,C, and t separates them, so comparison with the primitive BB endpoint excludes C.

Suppose Q has no Z endpoint. If one endpoint is X, lift that X-coordinate to unit at the A-occurrence. The other endpoint's coatom is scalar BB, so residue matching would force A=B at the X-prime, a contradiction.

The remaining case is YY. Lift one free coordinate to unit at an arbitrary point of L_Q; the other coatom is BB. Congruence at the lifted Y-coordinate excludes C throughout L_Q. Every remaining block is diagonal: A can occur only on sheet zero, and a block without A is scalar BB. The sheet-zero diagonal transform takes only A,B and is nonconstant because A occurs and its primitive endpoint is B.

Its integer three-anchor inverse Fourier coefficients have absolute value at most four. The transform is B modulo p, and p is coprime to the entire free x,y group. Thus every nonconstant inverse coefficient is divisible by p. Since p>=5, all such coefficients vanish, forcing the transform to be identically B. This contradicts A occurring. Therefore Q has a Z endpoint.

This uses the foreign prime p and the binary bound four; it does not bound p using inverse coefficients in its own free coordinate.

## 3. Two Z primaries cannot coexist with an eligible pair omitting one

Suppose z1,z2 are distinct nonisolated Z-primaries. Both divide Delta. If p separated C from B, the global binary-eight coatom theorem would give

    |Delta / p^(v_p(Delta))|<=8.

But z1*z2 divides this p-free part and is at least fifteen. Thus p also merges A,B,C.

Now suppose an eligible pair Q omits a Z-primary z. Both p and z lie outside the free Q group, and every L_Q label is B modulo p*z. The modulus p*z is coprime to that group and at least fifteen, exceeding the three-anchor trace bound eight. The trace is therefore identically 2B.

The only possible unordered pairs are BB and possibly AC when A+C=2B. The latter is diagonal: A on L_Q is pure on the owner sheet. Hence the entire slab is diagonal. Its individual integer entries are all B modulo p*z; the binary bound four makes each identically B. This contradicts the A-occurrence from Section 1.

If two distinct eligible pairs exist, their intersection has size at most one. Two Z-primaries therefore cannot both belong to every eligible pair; some eligible pair would omit one, giving the contradiction just proved. There is at most one nonisolated Z-primary. Section 2 supplies one in each eligible pair, so there is exactly one, common to all eligible pairs.

## 4. The two full templates

In fully occupied Type I, the eligible pairs are

    cd, bd, bc,

with exclusive complementary witnesses ab on sheet zero, and ac,ad on sheet one. They form a triangle with empty total intersection. Section 3 is impossible, proving the exclusion for p>=5.

In fully occupied Type II, the eligible pairs are

    ab, bc, bd,

with exclusive complementary witnesses cd on sheet zero, and ad,ac on sheet one. Their intersection is exactly {b}. Thus b is the unique nonisolated Z-primary, and a,c,d have types X or Y.

If any leaf had type Y, it and b would be two distinct primes dividing Delta. The binary-eight coatom bound would again prevent p from separating C. Equivalently, if p does separate C, every leaf must have type X. This is a further restriction on the remaining full-star pattern, not an exclusion of that pattern.

## Dependencies and remaining scope

The coatom binary-eight theorem is `scalar-c3-shared-pairs-coatoms-agent8.md`. The whole-slab completion/subtraction, integer eigenlabels, primary residue comparison, and bounded partial Fourier coefficients are the A17/A30 inputs pinned in the preceding Agent 8 scalar notes. The pair-only common-isolated reduction and the exact template definitions are in `scalar-c3-crossed-wedge-agent8.md`, `scalar-c3-exclusive-triple-agent8.md`, and `scalar-c3-unaligned-gates-agent8.md`.

No numerical prime enumeration, exponent cutoff, solver outcome, or new computational assertion enters this addendum. It closes the actual fully occupied Type I subclass for p>=5 and confines the actual fully occupied Type II subclass to a unique merger center. The p=3 cases and sparser actual graphs remain open.
