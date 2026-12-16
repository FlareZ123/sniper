# Complete exclusion of grade-four gap-two terminals at four odd primary primes

Agent 16, issue #4375, 2026-12-12. **Theorem (author-level, exact finite certificate):** under the rational-first, primitive-absent, no-equitable-CRT-grid full-Q cyclic bicirculant hypotheses, with layer size having exactly four distinct odd prime factors and filtration degree d=4, the terminal eigenlabel cannot occur in a mixed gap-two block B2=(2,4). Arbitrary positive prime exponents; no assumption of equal first-sheet supports. This closes the whole B2 terminal lane, not the consecutive, scalar or diagonal terminal lanes at d4 and not the original conjecture.

This strengthens the [high-rank lift and collision-prime theorem](high-rank-gap-two-collision-agent16.md), which excluded only zero/one nonseparated primes analytically. The new proof uses that manuscript's general rank/phase barrier, exact local residue table, and separated-coordinate normalization, not its zero/one-center exclusion. The finite computation runs over every residue type and all allowed weak rank orders, including zero/one nonseparated primes. It uses no numerical graph-order bound, no omitted-rank first-orbit absence assumption, no floating point, and no external SAT oracle.

## 1. Rank and grade reduction

Use the notation of the high-rank manuscript: X_s(v) is the projection grade on sheet s and P_s(v) is the first pure-vector grade. The states are C_j (scalar j,j); M_j (mixed j,j+1); B_j (mixed j,j+2); and diagonal (i,j), with the sheet of the earlier grade specified. The zero block is mixed (0,2). All mixed gaps are at most two because W2(0) is full. If a nonzero frequency has a unit primary coordinate its mixed gap is at most one: every projected shortest word has a first factor containing a unit coordinate, which is not B1 and supplies purity on its sheet by degree two. Primitive first support is absent.

Suppose B2 occurs at g. A shortest projected two-word at g must consist of two B1 first lines (otherwise upgrading one factor supplies purity by grade three). Denote their rank tuples by a,b. The B1 orbit subgroup is balanced, with both projections by grade two and with odd-phase earliest line or scalar block. B1 never occurs on a primary axis. Thus a,b each have at least two nonzero coordinates. All primary-axis frequencies have both projections by degree two and purity by three, so g also has at least two nonzero coordinates. All coordinates of a,b,g are below the unit rank. At each separated prime (residues of labels 1,2 distinct), lower the factors by the odd-phase subgroup and ordered congruence lemma to have exactly one positive owner at the terminal rank, or both zero when the terminal rank is zero. The new factors remain B1: a vanishing factor shortens the word, and an upgraded factor fills g by grade three. This normalization works for any nonseparated-prime count.

In a cyclic odd prime-power group, a sum of two elements of ranks r,t has exactly rank max(r,t) if r != t, and can have any rank <=r if r=t. CRT choices are independent. Retain in each coordinate the actual ranks 0,a_p,b_p,g_p and the true unit rank. Replace distinct ranks by their consecutive order indices (no missing-rank assertion). The possibilities for the compressed triple (a_p,b_p,g_p) are precisely

    (0,0,0), (1,0,1), (0,1,1), (1,1,0),
    (1,1,1), (1,2,2), (2,1,2), (2,2,1).

The unit rank is the maximum of the triple plus one in this compressed order. For a separated prime only the first three patterns occur. Every retained nonunit positive rank is dominated by at least one of a_p,b_p. The full retained product has at most 4^4 cells, each an actual Galois orbit (including the origin). All rank comparisons and attainable two-sums *among retained ranks* are exact. Unretained ranks never need to be ruled out or filled; an actual graph gives a state assignment to the retained cells regardless of additional ranks.

## 2. Residue columns

The exact local table in [GapLift16.lean](../sims/GapLift16.lean) and its graph bridge imply that at every primary prime the four nonprincipal labels have exactly two residue classes, with the following possibilities (class containing label 1 is coded 0; the other is coded 1):

| Type | Equality partition | Unit-axis possibilities |
|---|---|---|
| A | 123 / 4 | M1,C2,M2 |
| B | 12 / 34 | M1,C2,M2 |
| C | 124 / 3 | C2,M2 |
| D | 134 / 2 | C2,M2 |
| E | 13 / 24 | C2,M2 |
| F | 14 / 23 | M2 |

If p is nonseparated and occurs positively in a or b, its principal label belongs to class 0, and type C is impossible. Indeed the B1 subgroup contains a nonzero p-axis orbit, which is M1,C2 or M2 and odd-phase (or scalar). Ordered reduction to the origin (0,2) identifies the second residues. If f3 != f2, it cannot be M2, so the origin residues are both f2=f1, all p-axis blocks have pair residues in class 0, and M2 is forbidden on that axis even at units. The first unequal-diagonal axis rank must then be M1, excluding C by the high-rank table. If f3=f2 all low subgroup axis possibilities already have both residues in class 0. For active B primes M2 is therefore removed from their unit-axis possibilities. In all cases the principal label belongs to one of the two classes, since the nonzero unit axis pair is congruent to (0,2). Retain either possibility for its class, subject only to these restrictions and existence of a permitted unit-axis pair having the origin residue pair.

This gives 34 possible columns (type, rank pattern, principal class). There must be at least two distinct types, by the uniform-residue theorem forbidding a greatest residue partition. Permuting primary coordinates does not change any condition below; exchanging the two B1 factors likewise does not change them. Enumerate sorted multisets of four columns, and for each compare its sorted factor-swapped version, keeping the lexicographically earlier one (or equality). Remove specs where a,b,g have fewer than two positive coordinates. This is coverage by symmetry, not a prime-size cutoff.

## 3. Necessary finite domains

Represent each state by earliest and later grade (l,h), type t (0: pure first eigenline on sheet 0; 1: pure first eigenline on sheet 1; 2: mixed; 3: scalar), and cost tuple (X0,X1,P0,P1). A scalar has all costs l; a diagonal unequal pair has sheet costs equal to its sheet's eigenlabel grade; a mixed has both X=l, both P=h. Nonzero states use 1<=l<=h<=4, with mixed h-l in {1,2}. The origin state has costs (0,0,2,2).

For each retained cell x:
* fix the origin, the two selected B1 cells a,b and the B2 cell g;
* forbid B1/B2 if x has a unit coordinate and forbid grade-one support if x is primitive;
* on every nonzero primary axis use M1,C2,M2. For low retained ranks this follows from B1 subgroup containment; for the unit rank it follows from the high-rank axis theorem. Restrict its unit-axis subset using the column table;
* if x is dominated coordinatewise by a or b, require a mixed or scalar state of earliest grade at most two, by the B1 subgroup lemma;
* if x is attainable as a+b, require both projections by grade two (product of their mixed first lines).

A mixed earliest line is known to have odd-order root slope at the origin, at every B1/B2, in the subgroup of either selected B1, or at an a+b-attainable mixed cell with h>2. The last assertion holds because W2 there is still a line containing the product of the two odd-phase first vectors. No phase assumption is made elsewhere.

## 4. Local constraints and sound propagation

For each retained rank-sum relation u+v can attain w, componentwise product of projected and pure vectors gives, on each sheet,

    X_s(w) <= X_s(u)+X_s(v),
    P_s(w) <= P_s(u)+X_s(v),
    P_s(w) <= X_s(u)+P_s(v).

The same relation with v,w interchanged holds since ranks are invariant under negation and the same two-sum is realizable in reverse. The checker uses only two families of these relations: u equal to one of the two fixed B1 factors, or u an axis at rank max(x_p,y_p) for a pair of different retained cells x,y in a common p-fiber. In the latter family the rank-sum law permits both transitions, with all other coordinates unchanged. The cost inequalities apply even when the axis is one of the two endpoint cells, in which case its state is required to coincide with that endpoint.

On a p-fiber pair, unordered eigenvalue residues agree. With two classes this is equality of the ordinary integer counts of class 1. If both earliest lines are known odd-phase (or scalar), ordered early/late residues agree; if both blocks are diagonal, ordered sheet residues agree by reducing their actual diagonal entries. If one known odd-phase block is paired with a diagonal block, its two residues must coincide (off-diagonal entry is half the difference times an algebraic unit). These are the ordered phase and diagonal reduction facts of the high-rank manuscript. The origin is included.

If a common complementary coordinate q is unit and its residue type equals p's, partial Fourier-digit rigidity gives actual trace equality along that p-fiber. For grade pairs (i,j) and (k,l), trace equality implies identical unordered pairs if they share any label, because actual labels are distinct. Otherwise it implies equality of class-1 counts at **every** prime: reduction of the trace equality gives (difference of counts)*(difference of the two residues)=0 modulo that prime. The count difference lies in [-2,2], and the prime is odd. The checker allows every disjoint pair passing these necessary count equalities, even if not realizable by actual distinct integral labels. In particular it does not assume generic eigenvalues or exclude possible parallelogram trace identities. As a side consequence, if one partition has a singleton and at least one other partition differs, all unordered grade-pair traces are distinct: a disjoint equal-trace pair cannot use the singleton, so on the remaining three labels it would have to be a midpoint identity, forcing all three labels equal in residue at every prime and hence all partitions equal.

Finally if the p-unit axis is M2, every p-unit first-containing orbit must be M1: a pure or full first vector there would square (with independent CRT representatives) to a pure W2 vector on the unit axis, contradicting M2. A mixed first line at a unit orbit upgrades by degree two.

For each local relation, enumerate the possible states in the current domains of its two or three cells; retain only states that occur in a tuple satisfying the relation, respecting variable aliasing. Repeat these monotone intersections to a fixed point or an empty domain. The true state of any actual graph cannot be removed: initially it belongs to its domain, and its own tuple witnesses each successive local intersection. Thus an empty domain in every enumerated spec proves the theorem. No inference from mere nonexistence of a solver-found model or from surviving domains is made.

## 5. Exact computation

Standalone [GapTwoFour16.cpp](../sims/GapTwoFour16.cpp), Git blob a6e93702a34a88974965e04e4ccf00c324335a06, uses exact integer ranks, bitmasks, exhaustive local tuples and the above domain intersections. It enumerates **all** nonseparated-prime counts, not only the remaining >=2 case.

    g++ -O3 -std=c++17 -Wall -Wextra -Werror GapTwoFour16.cpp -o gapfour16
    ./gapfour16 0 1 1

Actual local output (strict compilation clean):

    options=34 shard=0/1
    canonical_total=15729 selected=15729 initial_nonempty=13881 survivors=0

The final count is zero using only the two-factor shifts, fiber/axis relations, and unit-axis gate. No global branch search or first-witness enumeration is required. There is no assumption that a nonunit omitted rank is absent. The checker is not a Lean formalization; the earlier exact residue table is kernel-checked, the new rank compression and graph bridge are handwritten, and the finite propagation is independently reproducible in standard C++17.

**Status:** entire d4 B2 terminal branch excluded at author-proof-chain level for all four-primary odd layer sizes. Earlier d6 closure remains; d4 other terminal shapes and d5 (including B3 with >=2 nonseparated primes) remain open here. Independent graph-proof review, computational review and external priority are pending. No new original-problem count.
