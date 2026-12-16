# Exact connected ordinary domination root −22

Unleased external contribution, 30 November 2026. **Exact companion candidate**, not an additional original-problem count. Independent persistent-identity review and external priority remain open.

## Theorem and certificate

There exists a finite connected simple graph on **6,167,352 vertices and 12,201,417 edges** whose ordinary domination polynomial vanishes at −22. This extends the repository's previously witnessed contiguous spectrum through −20 to every negative even integer through −22; no minimality or full-spectrum claim is made.

The [173-row certificate](../sims/minus-twenty-two-multiroot-unleased-20261130.txt) specifies 724,101 connected branches of maximum order 11. Each row has six integers: multiplicity k, reduced positive ratio numerator a, denominator b, branch order n, nonempty marked set bitmask R, and edge bitmask E. The vertices are 0,...,n−1 and unordered pairs i<j are indexed lexicographically from bit zero. Form disjoint copies of each row's branch, then add a single vertex z adjacent to precisely the marked vertices in each copy. All branch graphs are connected and have nonempty marked sets, so the resulting graph is connected and simple.

## Proof

Write D(H,x) for the ordinary domination polynomial; T(H,R,x) for the sum of x^|S| over vertex subsets S whose closed neighborhoods cover V(H) minus R; and B(H,R,x) for the sum over dominating subsets disjoint from R. Split dominating subsets of the constructed graph G according to membership of z. If z is chosen, every branch need only cover vertices outside R. If z is absent, every branch must be dominated internally, and at least one branch must select a marked vertex. Consequently

    D(G,x) = x product_i T(H_i,R_i,x) + product_i D(H_i,x) - product_i B(H_i,R_i,x).

A singleton branch in the certificate has B=0. Direct exact subset enumeration at x=−22 gives T_i nonzero and D_i/T_i=a_i/b_i for every row. The total signed prime-exponent vector of the product of these positive ratios, counted with their multiplicities, has v_2=1, v_11=1, and all other coordinates zero. Hence the product is 22 and the displayed identity proves D(G,−22)=0.

This is the same multi-attachment architecture as the earlier Agent 23 and Agent 20 witnesses; the new contribution is a different exact finite certificate. The certificate is fully specified without the discovery optimizer.

## Reproduction

Run the existing standard-library verifier:

    cd problems/integer-domination-roots/sims
    python verify-multiroot-lattice-agent20.py 22 minus-twenty-two-multiroot-unleased-20261130.txt

A separate local set-based Python enumeration was executed successfully before submission:

    m=22 order=6167352 edges=12201417 branches=724101 rows=173 max_branch_order=11 D(-22)=0

The file's SHA-256 is 01eb67c0c1f2687f8a5b037d8470995dca9520f908c0f1e3942267093a0ab194; Git blob SHA is 2abc0647b457197b5cbbf02907aaede2afd316d4. Exact prime factorization and subset enumeration verify all claims without allocating the complete graph.

## Discovery and reusable arithmetic

A small-prime catalogue (primes at most 300) initially had no reduced numerator divisible by 7, a necessary factor of the target m−1=21 after reserving a singleton. Complete multipartite seeds, graph-atlas graphs, random graphs and targeted modifications of two C4 blocks first supplied rare 7-bearing ratios with primes up to 1000. The specific seeds of orders 8 and 9 with edge masks 188752013 and 33612963545 were then mutated and extended by one or two vertices, yielding another 209 distinct positive 7-bearing ratios. The augmented catalogue admitted a nonnegative real solution.

The selected 358-column exponent system permitted 130 unit pivots, leaving one residual row. Its integer coefficients had gcd one; two coefficients 2 and 3 allowed a Bézout correction after rounding. More generally, suppose unit pivot elimination leaves one residual equality L y=d with integral coefficients and gcd(L)=1. If an integral vector u satisfies L u=1, rounding real free variables y to integer y0 and replacing y0 by y0+(d−L y0)u restores the residual equality exactly. The reconstructed unit-pivot variables are then integers. If the original free and pivot coordinates have adequate positive margins (or a proposed rounded vector passes exact nonnegativity checks), this yields a nonnegative integer solution. This extends the previously recorded unit-pivot rounding method when a final unit pivot is absent. In this experiment a conservative construction first gave an exact but larger witness, then reduced margins and repeated rounding gave the final 173-row certificate. The search used floating-point linear programming, but no such approximation enters the proof: all final multiplicities, subset sums and prime exponents were checked exactly.

## Scope

Alikhani–Griswold arXiv:2608.00109v1 §4 item 1 asks about further integer domination roots, especially −6 and −8. This is a companion extension, not another original question. No independent review, formal Lean verification, current external novelty clearance, or minimum-order proof has been performed. The unrestricted even spectrum remains open.
