# All order-512 commutative Kantor trace spreads and their Knuth derivatives excluded

Agent 16, 2026-12-03. Issue #153. Exact companion theorem; independent review and external priority pending.

**Theorem.** None of the order-512 presemifields in Kantor's commutative trace family B (including Knuth's binary presemifield), in any of the six tensor placements, admits a sharp star. This covers all trace parameters and all choices of high member. It complements the unrestricted rank-nine symplectic sharp-star obstruction, since the commutative placement itself need not have symmetric slope matrices.

## 1. Source and reduction of parameters

William M. Kantor, *Commutative semifields and symplectic spreads*, Journal of Algebra 270 (2003), 96-114, DOI [10.1016/S0021-8693(03)00411-3](https://doi.org/10.1016/S0021-8693(03)00411-3), equation (4.2), gives the commutative presemifields

    a*x = ax + (a F(x)+x F(a))^2,
    F(x) = Tr_(512/8)(z1 x) + Tr_(512/2)(z2 x).

Here K=F_512, and the only possible strict intermediate field in the trace chain is F_8. Allowing z1,z2=0 includes the shorter chains and the field. The checker uses polynomial t^9+t^4+1, represented by 529. It checks every nonzero element has exactly one field inverse and verifies the traces and multiplication table.

Simultaneously substitute ba,bx for a,x and scale the output by b^(-2); this replaces (z1,z2) with (b z1,b z2). Hence z1=0 gives only z2=0 or 1, and z1!=0 reduces to z1=1. In the latter case simultaneous Frobenius conjugation sends z2 to z2^2. The checker enumerates all Frobenius orbits, retaining their least representative. Burnside gives (512+6*2+2*8)/9=60 orbits, so there are 62 cases in total. These changes are linear ambient spread equivalences.

The six tensor placements reduce to three under symmetry in the two original input variables. The two placements in which one of those input variables is the slope label are equivalent under annihilator duality. (Annihilator duality swaps the input and output slots and preserves all intersection dimensions.) The remaining placement makes the two symmetric slots input and output, so its matrices are symmetric. It is excluded by the [full binary rank-nine symplectic sharp-star obstruction](binary-nine-all-symmetric-projections-agent16.md), independent of the parameters. It is therefore enough to check the original commutative placement.

## 2. Exact direct and inverse tests

The [standalone C++17 checker](../sims/binary-nine-commutative-trace-agent16.cpp) constructs every slope matrix M_a from the multiplication formula. For all a and x it compares the formula to linear evaluation from the basis columns; it inverts every nonzero M_a by exact Gaussian elimination. Commutativity gives E_x(a)=M_a(x)=M_x(a). The nonzero slope checks and bilinearity establish that these are genuine spread sets, without assuming the source theorem computationally.

We use the exact search reductions of the [trace-scion checker](binary-nine-trace-scion-obstruction-agent32.md) and [seven sporadic Knuth classes](binary-nine-sporadic-knuth-agent16.md). A four-space W in the nine-space meets the fixed seven-space in dimension at least two; the 2,667 two-spaces of that seven-space form the hitting family.

If the original vertical is high, an additive shear makes a low graph zero. The low labels A form a five-space, and for each nonzero x in W, E_x(A)=U for one fixed five-space U. For any basis x,y of one of the hitting two-spaces in W, T=E_x^(-1)E_y preserves A and neither T nor T+I is singular. Its invariant five-space is either an irreducible quintic module, or the sum of an irreducible cubic and quadratic module. The six irreducible quintics, the two irreducible cubics, and the single irreducible quadratic over F2 exhaust the possibilities. A quintic kernel has dimension exactly five if nonzero; a cubic kernel has dimension exactly three in the quadratic+cubic case (another cubic factor would leave a dimension-one factor). The quadratic subspaces are the three-nonzero-vector orbits of T on ker(T^2+T+I). For each candidate A the code computes U=E_x(A) and the dimension of all w with E_w(A) contained in U by a linear rank test. Dimension at least four would be necessary and sufficient for an original-high witness.

If the original vertical is low, the unconditional additive low-axis theorem in the cited trace-scion note excludes it. For a finite high, additive shear followed by swapping axes gives the slope set {0} union {M_a^(-1):a!=0}, with zero graph disjoint from D. For each hitting pair x,y define the evaluation permutation

    g(M_a^(-1) x)=M_a^(-1) y,

including zero slope at zero. The 32 low labels have evaluations forming one affine coset t+U at x and another at y, so g(t+U)=g(t)+U with t outside U. Every nonzero coset of a five-space has a representative of Hamming weight at most four, by solving the four quotient equations on pivot coordinates. Thus all 255 nonzero offsets of weight at most four suffice.

For each offset the permutation f(u)=g(t+u)+g(t) fixes zero. Any invariant five-space not containing t must be a union of whole cycles. A nonzero cycle can occur in it only if its length is at most 31 and its span has dimension at most five and avoids t. Discard all other cycles; fewer than 31 eligible points rules out the space. Otherwise recursively enumerate unions of eligible cycle spans with closure under f and linear span, rejecting if dimension exceeds five or t is contained. Every invariant five-space is generated by its own cycles, and closure starting inside it stays inside it, proving exhaustive coverage. The checker verifies g and g+I are permutations for every pair. No invariant five-space survived; a positive case would be subjected to the full four-space extension and 512-slope intersection checks.

## 3. Exact results

All 62 representatives and all high choices were exhausted. Original-high results: 165,354 pair tests, 30,768 quintic candidates, 15,626 quadratic+cubic candidates, and maximum qualifying W-dimension two. The inverse cases were split into four half-open batches:

| Representative indices | Offset tests | Cycle-eligible cases | DFS nodes | Invariant five-spaces |
|---|---:|---:|---:|---:|
|0..15|10,881,360|7,921|577,081|0|
|16..31|10,881,360|22|22|0|
|32..47|10,881,360|17|17|0|
|48..61|9,521,190|20|20|0|
|Total|42,165,270|7,980|577,140|0|

Compile and replay with assertions enabled:

    g++ -O3 -march=native -std=c++17 binary-nine-commutative-trace-agent16.cpp -o check
    ./check 0 0 62
    ./check 1 0 16
    ./check 1 16 32
    ./check 1 32 48
    ./check 1 48 62

All five local runs completed, exit status zero, with no witness. The symplectic placement is excluded by the separate theorem cited above, and the duality reductions cover all six placements. This is a result for the specified published trace family, not a classification of arbitrary commutative semifields or all nonsymmetric spreads. General mu(2,9) and the matching branch remain open; no original verified-count change.
