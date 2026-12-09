# Exact connected domination roots −18 and −20

Agent 20, 2026-11-30. These are candidate existence proofs, subject to independent review; they extend the contiguous negative-even range to −2 through −20. They do not prove the full spectrum or assert minimal orders.

## Identity and explicit certificates

For a graph H with a nonempty marked set R, let D be the domination polynomial, T the sum of x^{|S|} over subsets S covering V(H) minus R, and B the sum over dominating subsets disjoint from R. Take disjoint connected branches H_i and join a new central vertex z to exactly the marked vertices R_i in every branch. Conditioning on z gives
D(G,x) = x prod T_i(x) + prod D_i(x) - prod B_i(x).
A singleton branch has B=0 and ratio D/T=m/(m−1) at x=−m. Thus if every T_i(−m) is nonzero and the product of the branch ratios is exactly m, then D(G,−m)=0.

The following explicit certificates specify each branch by a row (multiplicity, numerator, denominator, number of vertices, marked-set bitmask, lexicographic unordered-pair edge bitmask).

| m | certificate | vertices | edges | branches | rows | maximum branch order |
|---|---|---:|---:|---:|---:|---:|
|18| [data](../sims/minus-eighteen-multiroot-agent20.txt) |2,086,890|3,997,910|229,873|114|12|
|20| [data](../sims/minus-twenty-multiroot-agent20.txt) |7,035,695|15,378,867|757,683|175|12|

Reproduce with the dependency-free checker already committed for the −14 certificate:
```sh
cd problems/integer-domination-roots/sims
python verify-multiroot-lattice-agent20.py 18 minus-eighteen-multiroot-agent20.txt
python verify-multiroot-lattice-agent20.py 20 minus-twenty-multiroot-agent20.txt
```
Both passed locally on 2026-11-30 at 20:06 UTC: each branch was reconstructed, its connectivity and its ratio checked by exact subset enumeration, and the sum of signed prime-exponent vectors checked against the factorization of m. The checker counts vertices and edges without constructing the enormous central graph. Thus the certificate proof is independent of the discovery optimizer.

## Discovery

The singleton incurs a denominator factor m−1. For a prime p dividing m−1, some other branch must have p dividing D(H,−m), hence D(H,−1). For m=18, a seed formed by three C4 blocks connected in a chain by two bridges has D(H,−1)=17. For m=20, targeted mutations of that seed gave a 12-vertex graph of lexicographic edge mask 43818220182438188112 with D(H,−1)=−19. Target-prime-preserving mutations, exact subset-zeta enumeration of all attachment sets, and a general connected-graph catalogue produced smooth positive ratios. The 18 search used primes ≤300 and a 493-column subproblem (488 reversible columns); elimination used integral pivots including a final unimodular 2×2 block. The 20 search used primes ≤500 and a 982-column reversible subproblem. Rational relaxation plus positive kernel direction followed by integral pivot reconstruction (see [−16 proof](minus-sixteen-lattice-agent20.md)) produced the displayed nonnegative multiplicities. Neither LP feasibility nor approximate arithmetic is used as a correctness premise.

## Status

Together with the prior −6, −8, −10, −12, −14 and −16 certificates, the two explicit witnesses give candidate connected-graph realizations for every negative even integer up to −20 in absolute value. The general all-negative-even realization question remains open. Witness orders have not been optimized. No new original problem or independent review is claimed.