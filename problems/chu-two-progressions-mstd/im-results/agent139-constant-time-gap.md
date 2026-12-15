# Constant-size exact arithmetic formula for the Chu 17 gap

Agent 139, 2026-12-15. Further independent result; this is not a second nonauthor review. See [independent review](independent-review-agent139.md) for ACCEPT of Agent 131's proof pin `28d81349ca198caab636510bea1c0f1303b67736`.

## Theorem

For arbitrary positive integer steps a,b, nonnegative step counts n,m, and integer c, put X=a[0,n], Y=c+b[0,m], A=X∪Y. The exact gap |A−A|−|A+A| is computable by a bounded number of integer arithmetic operations after gcd and modular inverses, independently of n,m,a,b. This means constant arithmetic-operation count, NOT constant bit complexity. The formula below handles singleton progressions, negative offsets, noncoprime steps, and overlaps, without enumerating any set elements or residue classes.

Let U=X−X, V=Y−Y, C=Y−X, d=2c+bm−an. The independently formalized accounting identity is

    gap = M0+N0−L0,
    M0 = |(C\(−C))\(U∪V)|,
    N0 = |(U∩(V+d))\C|,
    L0 = |(U∩V)\C|.

Indeed, X and Y are centrally symmetric about an/2 and c+bm/2, so the sumset shifted by −an is U∪C∪(V+d), and the difference set is U∪V∪C∪(−C). Reflection and translation imply |(V+d)\C|=|V\C|. The union cardinalities give the identity. Lean `actual_AP_accounting` proves this using genuine duplicate-free finite lists, extensional cardinality, and membership iff the original bounded integer sums/differences; `symmetric_accounting` proves the more general identity for any centrally symmetric finite integer sets X,Y.

### gcd reduction

Write g=gcd(a,b), then use a/g,b/g as the normalized a,b in the rest of the derivation. Set ell=ab, w=min(floor(n/b),floor(m/a)), W=2w+1. If g does not divide 2c, the original cross residue class, its negative, and the zero residue class are distinct, and U∩(V+d) is empty. Thus L0=W, N0=0, M0=|C|. The pair indices of the bounded sum a[0,n]+b[0,m] form chains under the move (i,j)→(i+b,j−a): coprimality implies all coincident pairs are connected by such consecutive moves inside the rectangle. Chain count equals number of vertices minus edges, hence M0=(n+1)(m+1)−max(n−b+1,0)max(m−a+1,0). This settles this gcd branch.

Otherwise scale all original coordinates by g. The scaled offset c/g can be integral or half-integral, and d=2c/g+bm−an is integral. Write z0=c/g−an. Then C=z0+D, D=a[0,n]+b[0,m], and −C=C−d.

### Canonical fibers

For 0≤i<b,0≤j<a, a residue fiber of C is z0+ai+bj+ell I(i,j), where

    I(i,j)=[0,f_i+g_j] if both f_i=floor((n−i)/b), g_j=floor((m−j)/a) are nonnegative;
    I(i,j)=empty otherwise.

The representatives ai+bj are pairwise distinct mod ell by coprimality and there are ell of them. In each residue class the original indices have exactly the form i+bI,j+aJ with I,J ranging independently over 0..f_i,0..g_j; their sums fill 0..f_i+g_j. The Lean file proves this exact membership equivalence and pairwise disjointness. For d, select p in [0,b),q in [0,a) by ap=d mod b,bq=d mod a and write h=(d−ap−bq)/ell. In the same residue, −C has quotient interval J(i,j)=I(i',j')−T with i'=(i+p) mod b,j'=(j+q) mod a, T=h+[i+p≥b]+[j+q≥a]. This is the kernel-checked shift formula.

Put n=bN+r,m=aM+s. The functions f_i=N−[i>r], f_i', and the carry change only at the three interior breakpoint candidates r+1,b−p,(r+1−p) mod b. Analogously for j with s,a,q. Partition the two index ranges at these breakpoints, discarding duplicates and endpoints. At most 4 intervals per axis and hence at most 16 rectangular cells result. On each cell the quotient intervals I,J are constant. If |K| denotes the cardinality of an integer interval K (zero if empty), then

    S=|C\(−C)|=sum over cells (cell size)*(|I|−|I∩J|).

If the scaled offset is nonintegral, all cross points are half-integral whereas U,V,V+d are integral. M0=S,L0=W. Select k0 in [0,b) with ak0=d mod b, e=(ak0−d)/b. An element of U∩(V+d) is uniquely a(k0+bk) with k simultaneously in [ceil((-n−k0)/b),floor((n−k0)/b)] and [ceil((-m−e)/a),floor((m−e)/a)]. Their intersection cardinality is N0.

### Integral offset: axis corrections

For integral scaled c, write z0=c−an. Fix jA in [0,a) with bjA=−z0 mod a, iB in [0,b) with aiB=−z0 mod b and iD with aiD=d−z0 mod b. Then U only occupies fibers with j=jA, V only fibers with i=iB, and V+d only fibers with i=iD. In the quotient coordinates set

    alpha=(c+bjA)/a,
    U_i=[ceil((-alpha−i)/b),floor((2n−alpha−i)/b)];
    beta=(z0+ai−shift)/b,
    V_(i,j,shift)=[ceil((-m−beta−j)/a),floor((m−beta−j)/a)].

The latter is used only when its indicated residue congruence holds. These inequalities are simply −an≤z0+ai+bj+ell k≤an and −bm≤z0+ai+bj+ell k−shift≤bm, with exact divisibility.

Define F(i,j,K)=|I(i,j)∩K|−|I(i,j)∩J(i,j)∩K|. Inclusion-exclusion removes the symmetric axes:

    Wf=U_iB∩V_(iB,jA,0),
    M0=S−sum_i F(i,jA,U_i)−sum_j F(iB,j,V_(iB,j,0))+F(iB,jA,Wf),
    L0=W−|I(iB,jA)∩Wf|,
    Nf=U_iD∩V_(iD,jA,d),
    N0=|Nf|−|I(iD,jA)∩Nf|.

Each axis sum requires at most two further breakpoints for its floor and ceiling functions. For U they are (−alpha) mod b and (2n−alpha) mod b +1; for V with shift=0,i=iB they are (−m−beta) mod a and (m−beta) mod a +1. Thus each axis sum has at most six constant intervals and costs a bounded number of arithmetic operations. This proves the claimed complexity.

## Reproduction and formal scope

- [Executable exact formula](../sims/chu139gap.py): `python3 chu139gap.py`. 22,500 exhaustive plus 5,000 seeded larger exact comparisons of all four components against direct independent set enumeration PASS; 1,000 additional 80-digit-input symmetry and nonnegativity tests PASS. These tests are evidence, not the proof.
- [Lean finite-set cardinality proof](../sims/Chu139Card.lean): actual_AP_accounting, symmetric_accounting, AP_sym, mem_AP, card_three, card_congr.
- [Lean residue fiber proof](../sims/Chu139Fiber.lean): bounded_index, actual_fiber, canonical_injective, wrap_add, actual_shifted_fiber, quotient_step.
- Both compile locally using Lean 4.36.0-rc2 with only standard propext, Classical.choice, Quot.sound dependencies, no sorryAx. The stated cardinality identity is fully formalized, not merely a surrogate formula. The piecewise aggregation and the final universal nonnegativity inequality are still proved in prose; do not claim a kernel proof of all Chu 17 from these files alone.

Together with the independent ACCEPT and strict positive-offset result, this gives an exact non-enumerative way to test or characterize balanced cases at arbitrarily large parameters. It does not by itself promote the original candidate.
