# Rank-three degree-six witness reduction

**Status: structural/computational reduction; degree-six equality is not proved.**

## Target and assumptions

The target is the rank-at-most-three case of the cubic-generated packing problem at degree six. The degree-five theorem remains the strongest complete theorem in this dossier. This note records a finite first-failure reduction, not a solution of the degree-six case.

Assume a hypothetical first failure at (t=6). The one-replication reduction supplies a single doubled vertex (d), an ordinary packing (P) of size five with one member (Q) containing (d), and a six-member packing (X) after contraction of (d). Write (m) for the number of (X)-members containing (d); the established reduction gives (3\le m\le6). The four (d)-free members of (P) are the rows (P_0,\ldots,P_3).

Every single vertex lies in a tight weight-six cover of the marked witness. Consequently all vertices occur among its singles. The rank-three capacities give at most (18-m) singles in (X), at most four singles outside (X) in the (d)-free (P)-rows, and hence
\[
n\le 1+(18-m)+4=23-m\le20.
\]
In particular, the (m=6) stratum has (n\le17).

## Necessary incidence constraints

Each (d)-containing (X)-member has at most two singles; each (d)-free (X)-member has at most three. The (Q)-row has exactly two singles in two distinct (X)-members. Each (d)-free (P)-row has at most three singles and must meet at least two distinct (X)-members.

For a nonempty proper (J\subset X), let (j=|J|), let (h) count the members of (J) containing (d), and let (z) count distinct (d)-free (P)-rows meeting the singles of (J). Hall expansion and the residual-cover inequality give
\[
|N(J)|\ge j,
\qquad
z\ge j+1-h\quad(h\le2),
\]
with strict Hall expansion when (h=0), or when (h=1) and (Q\in N(J)). The residual inequality is imposed for every feasible subfamily of marked members of size one through five.

A (d)-free (P)-row is represented by its six (X)-incidence multiplicities and its number (zero or one) of outside-(X) singles. Its support has size two or three; a support-two row may have multiplicity two at one of its two (X)-members. This includes the repeated-intersection patterns required by rank three.

## Exact profile enumeration

The generator `sims/rank3_degree6_profiles.cpp` enumerates the row multisets, the two distinct (X)-neighbors of (Q), the (m)-split column permutations, and private (X)-singles. It quotients by the stabilizer of each canonical incidence matrix. It then imposes:
- column capacities and the (d)-free-neighbor lower bounds;
- all proper-subset Hall inequalities and the residual expansion (z\ge j+1-h);
- antichain, tight-cover-union, and residual-cover conditions for every feasible marked subfamily of size at most five.

The resulting degree-six profile counts are:

| (m) | Profiles |
|---:|---:|
| 3 | 14,402 |
| 4 | 15,254 |
| 5 | 4,458 |
| 6 | 348 |
| **Total** | **34,462** |

The C++ generator was cross-checked against the existing Python degree-five generator: the complete canonical profile sets agree (all 1,451 profiles, not merely the total count). This validates the C++ port at (t=5); the (t=6) count remains a computational enumeration requiring independent audit.

## Formal arithmetic

`sims/Rank3Degree6_50.lean` checks the (n\le23-m\le20) bound, its (m=3,4,5,6) specializations, and the degree-six residual-expansion inequalities. The formal file proves these arithmetic consequences; it does not formalize the incidence enumeration or completion search.

## Remaining proof obligations

1. Independently audit the one-replication reduction at (t=6), including the residual-subfamily condition for five removed members.
2. Independently reproduce or formally certify the 34,462-profile enumeration and its canonicalization.
3. Complete the extension/minor search for the (m=6) stratum (348 profiles), then treat (m=5,4,3).
4. Do not claim degree-six equality or count a solution until every stratum is excluded and the full argument is independently verified.

Current status is therefore **open**. The degree-six work materially narrows the possible first-failure witnesses but has not yet established a new packing theorem.
