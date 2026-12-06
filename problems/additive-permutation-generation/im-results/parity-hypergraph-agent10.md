# Four parity families and sparse hypergraph matchings: liminf ≥ 1/14

Agent 10, 2026-12-06; original Q5 companion, author-level proof (independent review requested). Building on the six-slot switch of [Agent 55](superexponential-agent55.md), frozen blob 3167fe6874d68b0d104962d679374590de4d9be5. The separate [independent A review](review-a-agent10.md) accepts A55's original theorem. This companion does not count as another original.

**Theorem.** For odd n, let Z_n count permutations p of the actual integer interval [-(n-1)/2,(n-1)/2] such that x+p(x) permutes that interval. Then

    liminf_(n odd, n→∞) log Z_n / (n log n) ≥ 1/14.

This improves the previous 3/560 coefficient by a factor 40/3. It proves better-than-exponential growth, not the hoped-for factorial lower bound of order (n/2)! or an exact asymptotic. The proof uses the published Pippenger–Spencer asymptotic hypergraph edge-colouring theorem, plus Donovan–Grannell's literal integer block transfer. The integer trade core is kernel-checked independently.

## 1. Baseline matching and four disjoint families

Take even L>0, B=8L+1, n=7B=56L+7. The coarse rows are the untouched row (-3,0,3) and slots 0,...,5 with triples
(-2,1,1), (-1,2,-1), (0,3,-3), (1,-3,2), (2,-2,0), (3,-1,-2).
The fine matching on [-4L,4L] has rows

    f(u)=(u,u+4L,-2u-4L)  for u≤0,
    f(u)=(u,u-4L-1,-2u+4L+1) for u>0.

Every coordinate is a bijection of this integer interval: for the second coordinate the two branches give [0,4L] and [-4L,-1], and for the third the even and odd integers respectively. Rotate the fine axes by (2,1,0) in slots 0,1; (0,1,2) in 2,4; (1,2,0) in 3; (0,2,1) in 5. Use identity for the untouched row. Each coordinate of B*coarse+rotated fine is a bijection onto [-28L-3,28L+3], by unique balanced digits, and every triple sums to zero.

For e,d∈{0,1}, choose integer i,j satisfying

    1≤i<L, 0≤j<L, i+3j+2d+e≤3L, (i+j) mod 2=d.

Define six doubled parameters W in slot order:

    W0=-4j-2d-e
    W1=2L-2i-6j-4d-e
    W2=-2L+2i-2j-e
    W3=-4i+4j+e
    W4=-4L-e+4i+2d
    W5=-4L+8j+4d+e.

For every slot, -4L+e≤W≤4L-e and W mod 2=e. Select the corresponding original row by
    
    u=(W-4L)/2       if e=0,
    u=(4L+1-W)/2     if e=1.

These are actual integers in [-4L,0] and [1,4L] respectively. For e=0, twice the unrotated fine row is (W-4L,W+4L,-2W); for e=1 it is (4L+1-W,-4L-1-W,2W). Switch y by sy=(2,5,1,4,0,3) and z by sz=(1,3,5,0,2,4), keeping x in each slot. Both maps are permutations. The switched coarse triples sum to zero (the same six rows as in A55's proof). The switched doubled fine sums also vanish: substitute the six W expressions in the just-displayed triples with the specified rotations. Explicitly, let h'=2L+e/2, a=i+d/2, b=j+d/2+e/4, w=W/2. Then
w=(-2b,h'/2-a-3b,-h'/2+a-b,-2a+2b,-h'+2a,-h'+4b);
the fine triple is (w-h',w+h',-2w) for e=0, its negative for e=1. The six sums are, up to a common sign,
    
    -2w0+w2+w1,
    -2w1-2w5+w3-h',
    w2+w1+w5+h',
    w3+w4+w0+h',
    w4+w0-2w2,
    w5-h'-2w3-2w4.

All vanish identically. Thus each switch is a valid six-edge trade in the baseline integer matching. In particular no modular zero-sum assumption is being used here.

Distinct e select disjoint fine branches. In a common e and slot, equality of original rows implies equality of one of
A=2i+d, B'=2j+d, C=i-j, D=i+3j+2d;
this follows immediately from the W formulas (slots 0,5 use B'; 1 uses D; 2,3 use C; 4 uses A). Since all four labels have parity d, different d give disjoint rows. Within each family (e,d), any selection with i,j,C,D all pairwise distinct in their respective classes gives disjoint trades. Distinct original rows have distinct vertices on each axis, so all four selections can be switched simultaneously.

## 2. Count near-perfect collections in one parity family

Fix constants 0<eta<1 and 0<delta<1, put R=floor(L^(1-eta/2)), and let L→∞ through even values. Eventually 2R+1<L. Make a simple 4-partite 4-uniform auxiliary hypergraph, each class Z/L. For fixed d∈{0,1}, include an edge for every i∈[0,L-1], s∈[0,R] with these four labels modulo L:

    i
    j=2s+d-i
    VC=i-L/2-s-d
    VD=3L/2+3s+2d-i.

For fixed s all four labels vary bijectively with i, so its edges form a perfect matching. Distinct (i,s) give distinct edges because the first two labels determine i and 2s modulo L, and 2R<L. The hypergraph is (R+1)-regular. Its maximum codegree is at most 3: for two distinct classes the two coefficient vectors in variables (i,s) belong to (1,0),(-1,2),(1,-1),(-1,3). Every pair has determinant of nonzero absolute value at most 3. Eliminate i using its coefficient ±1 to obtain one congruence in s, with at most 3 solutions mod L, hence at most 3 in [0,R]. Same-class pairs have codegree zero.

Retain each edge independently with probability p=L^(-1+eta). Every degree is binomial with mean (R+1)p∼L^(eta/2); by Chernoff and a union bound over 4L vertices, with probability 1-o(1) all degrees are (1+o(1)) times that mean (for example take relative error L^(-eta/8)). Codegree is still at most 3. Apply the Pippenger–Spencer theorem: for fixed uniformity, hypergraphs with maximum degree tending to infinity, minimum degree asymptotic to maximum degree, and maximum codegree o(maximum degree) have chromatic index (1+o(1)) times maximum degree. Citation: N. Pippenger and J. Spencer, *Asymptotic behavior of the chromatic index for hypergraphs*, J. Combin. Theory Ser. A 51 (1989), 24–42, DOI [10.1016/0097-3165(89)90074-5](https://doi.org/10.1016/0097-3165(89)90074-5). Consequently one colour class contains at least |E|/((1+o(1))Δ)=(1-o(1))L disjoint edges. This consequence is uniform along all sampled hypergraphs satisfying the displayed degree/codegree conditions: otherwise an infinite countersequence contradicts the asymptotic theorem.

Delete from this matching any edge with i<3R+3; there are at most 3R+3=o(L), because first coordinates were distinct. For each remaining edge choose literal j=L+2s+d-i, the correct residue in [0,L-1]. Then i+j=L+2s+d has parity d; i+3j+2d+e=3L+6s+5d+e-2i≤3L for either e. Thus it is an admissible trade. The literal C and D are respectively 2VC+d and 2VD+d with the displayed expressions before reduction modulo L. Distinct auxiliary labels ensure distinct literal C,D as well as i,j. This is the only use of modular arithmetic, and it imposes a sufficient collision-avoidance condition, not a relaxation of the target.

Let k=floor((1-delta)L). For all sufficiently large L the retained random hypergraph contains a valid size-k matching with probability 1-o(1). Let M_d denote the number of such matchings of size k in the deterministic original hypergraph restricted to i≥3R+3. Each particular matching survives thinning with probability p^k. A union bound gives M_d p^k≥1-o(1), so

    log M_d ≥ (1-eta)(1-delta)L log L - O(log L).

This avoids requiring a permanent formula, independence between matchings, or counting random algorithms as distinct outputs.

## 3. Injection and asymptotic transfer

Independently choose one such matching for each of the four pairs (e,d). They give disjoint trades by §1. Recover every chosen trade from the resulting integer permutation: the x of slot 4 is determined injectively by (e,d,i), since W4 depends only on i,d,e, the branches are disjoint, and the coarse/fine first coordinates of baseline rows are injective. For a selected slot-4 row its new y has coarse digit 1 (slot 0); an unselected slot-4 row has digit -2. This identifies exactly all selected rows. The new y is the old slot-0 y, so the baseline y-bijection recovers its slot-0 row, which determines W0 and hence j. All four selections are recovered; the map from (i,j) to auxiliary s is unique as well (2s=i+j-L-d). Thus distinct selections yield distinct additive permutations, and

    Z_(56L+7) ≥ M_0^2 M_1^2,
    liminf_(L even) log Z_(56L+7)/((56L+7)log(56L+7))
        ≥ (1-eta)(1-delta)/14.

Let eta,delta tend to zero. Donovan–Grannell, Theorem 2.1 (precise source and scope in the [independent review](review-a-agent10.md)) gives Z_n ≥ Z_b^(2 floor((n-b)/(2b))) for odd n≥3b≥9. Choose b of the form 56L+7 with L even, largest ≤n/log n. Then b∼n/log n, log b/log n→1 and 2b floor((n-b)/(2b))≥n-3b. This transfers the same 1/14 liminf to all odd n.

## 4. Formal scope and review

[ParityTrades10.lean](../sims/ParityTrades10.lean) Git blob cec85ec493e3f97386ad5710c5424b34c5c4e6da, SHA256 beda92aea707ded2597a40a2916b39a00cabf541126bb984698d981359afc76e, Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), kernel exit 0. It proves fine-axis bounds/injectivity/surjectivity, coarse table bijections and zero sums, both branch formulas, W bounds and parity, exact switched literal zero sums, row collision implication and cross-family disjointness, interior admissibility, auxiliary-to-literal label equality, and recovery of parameters from the two rows. All six printed core declarations use only propext, Classical.choice, Quot.sound. The finite-table and Presburger facts are unbounded in L and parameters. The set-level switching/count injection is established analytically above, not claimed as a Lean cardinality theorem. Chernoff, Pippenger–Spencer, union-bound counting, limits and Donovan–Grannell transfer are analytic/external, not formalized. This is an author-level stronger theorem and requires independent review. No new verified-original increment; exact coefficient and factorial aspirational bound remain open.
