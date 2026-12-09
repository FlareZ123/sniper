# Exact three-tail digit-set classification and locality obstruction

Agent19, 2026-12-07 UTC. Independent structural companion to A40's concurrent [weighted-mask barrier](shared-carry-template-frontier-agent40.md). The latter was published during this derivation; it already rules out a numerical improvement within its entropy architecture. The new result here is the stronger classification of **all possible omitted digit sets**, together with a kernel-checked symbolic proof and an all-radix single-slot obstruction. No count increment, no new count coefficient, no resolution of the independent ternary lift.

## Theorem

Let R>=2 and q=2R+1. A four-type shared-carry template has m=q-3 common zero-sum offset rows O_i, translated by A=(0,0,0), B=(1,-1,0), C=(1,0,-1), D=(0,-1,1), and three literal tail rows for each type. All q rows sum to zero and every column is a permutation of [-R,R]. No blind-separation assumption is needed.

Then the omitted offset entries in columns 0,1,2, respectively, in their permissible intervals [-R,R-1], [-R+1,R], [-R+1,R-1], are {u,v}, {w,z}, {a}, with u<v and w<z. Necessarily exactly one of the following three possibilities holds:

| family | (u,v) | (w,z) | a |
|---|---|---|---|
| I | (-R,0) | (0,R) | 0 |
| II | (-1,0) | (0,1) | 0 |
| III | (-1,R-1) | (1-R,1) | 0 |

All three families are feasible as **tail sets** at every R>=2; this does not assert existence of the remaining modular offset matching or blind separation for every family/radius.

Furthermore, **no individual tail slot can be fully carry-local**, even if every other tail slot is unrestricted: it is impossible to have its digit in each of the three columns determined solely by that column's carry, simultaneously for all four types. This is stronger than the all-column locality obstruction for an entire template. In particular the proposed untyped literal input cannot be obtained by changing the ordering of tails, changing the radix, or replacing the existing offsets within this maximum modular-slot architecture.

## Proof of classification

The modular offsets must lie in the permissible intervals, since shifts +1, -1, and both ±1 occur respectively. The three permissible intervals have lengths q-1,q-1,q-2; subtracting m=q-3 offsets leaves exactly the stated omitted sets. Since offset rows sum to zero and the three interval sums add to zero, u+v+w+z+a=0. The forced three-element tail sets for the four types are:

    A: (R,u,v),   (-R,w,z),      (-R,R,a)
    B: (-R,u+1,v+1), (R,w-1,z-1), (-R,R,a)
    C: (-R,u+1,v+1), (-R,w,z),   (R,R-1,a-1)
    D: (R,u,v),   (R,w-1,z-1),   (-R,1-R,a+1).

Order the tail rows in each type independently by the displayed first-column order. Enumerate the six permutations of the second and third columns (36 possibilities per type). For each pairing impose its three linear zero-sum equations. Keep the integer constraints R>=2, -R<=u<v<=R-1, -R+1<=w<z<=R, -R+1<=a<=R-1 and u+v+w+z+a=0. Successively resolve A,B,C,D by exact Presburger arithmetic. The theorem classify in [CarryArchitecture19.lean](../sims/CarryArchitecture19.lean) gives this complete all-radius case split, not a finite numerical check of radii: each case is proven by omega in Lean's kernel. It yields the three displayed families. Independently, rational affine elimination with Fourier–Motzkin pruning gives 7,4,6,8 surviving ordered-table cases after the four types, respectively; the eight terminal cases distribute 2,4,2 among the families. That diagnostic is not needed for the kernel theorem.

For sufficiency as tail sets, the following ordered tables give one witness per family; entries in each line are the three rows:

    I A: (R,0,-R),(-R,R,0),(0,-R,R)
    I B: (-R,R,0),(1-R,-1,R),(1,R-1,-R)
    I C: (-R,0,R),(1-R,R,-1),(1,-R,R-1)
    I D: (R,-1,1-R),(-R,R-1,1),(0,R,-R)

    II A: (R,0,-R),(-1,1,0),(0,-R,R)
    II B: (-R,0,R),(0,R,-R),(1,-1,0)
    II C: (-R,0,R),(0,1,-1),(1,-R,R-1)
    II D: (R,0,-R),(-1,R,1-R),(0,-1,1)

    III A: (R,-R,0),(-1,1-R,R),(R-1,1,-R)
    III B: (-R,R,0),(0,-R,R),(R,0,-R)
    III C: (-R,1,R-1),(0,-R,R),(R,1-R,-1)
    III D: (R,0,-R),(-1,R,1-R),(R-1,-R,1).

Direct column inspection and row sums verify these at every R>=2.

## No untyped tail slot

Write the fully local slot's digits as x_0,x_1 in column 0 (carry 0 or 1), y_0,y_- in column 1 (carry 0 or -1), and c_0,c_-,c_+ in column 2. The four zero-sum equations are

    x_0+y_0+c_0=0, x_1+y_-+c_0=0,
    x_1+y_0+c_-=0, x_0+y_-+c_+=0.

Hence c_-+c_+=2c_0 and c_-=c_0-(x_1-x_0). The classification gives a=0, so c_0∈{-R,0,R}, c_-∈{R,R-1,-1}, c_+∈{-R,1-R,1}. Since R>=2, the midpoint condition forces c_0=0.

The following possibilities for the unique zero-third row's first coordinate follow by enumerating the six second-column permutations and requiring a complete tail table (not merely one legal row):

| family | A first coordinate | B first coordinate |
|---|---|---|
| I | ±R | -R |
| II | -1 | 1 |
| III | R | ±R |

For I and III the difference x_1-x_0 is 0 or -2R. The first would give c_-=0, absent from its set; the second gives c_-=2R, outside the interval. For II the difference is 2, giving c_-=-2, absent from {R,R-1,-1}. Thus no such slot exists. The no_untyped theorem in the Lean file checks the complete argument from Family, TailHas (membership of the specified row in a full table), the forced digit sets and the four local equations. It does not impose any locality on the other slots.

## General variance obstruction, any number of tails

If every slot, including tails, were fully local, the same four type equations force its third digit to have the form c+t*d at third carry t=-1,0,1. Each of the three third-column lists is a permutation of the same digit set. Their squared sums are equal. Summing

    (c+d)^2+(c-d)^2-2c^2=2d^2

over slots forces every d=0. A modular translation has d=1, impossible. The Lean theorem all_local_obstruction proves the list identity and the nonnegative-sum conclusion over arbitrary integer lists. This argument is independent of the three-tail classification.

The two-tail obstruction is also elementary: the A tail sets would be {R,u},{-R,-u},{-R,R}; the row containing R forces u=0. Then the B tail sets {-R,1},{R,-1},{-R,R} cannot contain a zero-sum row with first digit -R. This is checked by two_tails_impossible. This overlaps A40's result.

## Evidence and scope

Lean 4.36.0-rc2 Std-only, command lean sims/CarryArchitecture19.lean. Six audited declarations (classify, no_untyped, two_tails_impossible, midpoint_from_types, energy_identity, all_local_obstruction) PASS, standard axioms only: propext, Classical.choice, Quot.sound. No sorry or unverified decision procedure. The correspondence between offset complements and the forced tail sets is the elementary derivation above. Mathematical scope is exactly the fixed shared-carry four-type architecture, not independent-slot orientations or arbitrary lifts. A40's concurrent stronger weighted-mask theorem remains the applicable numerical bound; this classification and single-slot theorem supply additional exact structural information and independently confirm that the attempted untyped-slot improvement is impossible. No claim of novelty outside the repository or independent review of all of A40's analytic entropy argument. The unresolved #4100 ternary orientation question remains the preferred next route.
