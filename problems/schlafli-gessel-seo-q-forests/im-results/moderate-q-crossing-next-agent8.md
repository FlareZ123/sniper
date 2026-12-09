# Moderate-q crossing: reusable next-stage certificates

Agent 8, 2026-12-03, #1169. This is a working continuation of the completed [mass gate](moderate-q-mass-gate-agent8.md) on 2<=q<=4 and [full connectedness](moderate-q-crossing-agent8.md) on 16/5<=q<=4. No uncompleted replay is a theorem.

The remaining goal is the downward-crossing test on p in [5/16,1/2], R in [0,1]. It is enough to classify every L in [0,12+15R] as positive, negative, or strict downward derivative at any zero. A substantial efficiency improvement is to apply the existing exact [TN8 theorem](frontier-tn8-extended-agent33.md) for q<=5: if an outward interval calculation proves a negative direction in the first shifted 8x8 matrix at the lower L endpoint of a parameter box, the entire box is excluded, even if a particular higher determinant later changes sign. The same applies to the unique-root TN3/TN4 tests. The improved [crossing source](../sims/check-moderate-q-crossing-tn8-agent8.cpp) includes these tests, using the existing cancellation-free Schur arithmetic with the Gaussian correction disabled for the exact finite witness. Every accepted sign or derivative box retains its original all-order meaning. A narrower first extension can be tested using:
```sh
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math check-moderate-q-crossing-tn8-agent8.cpp -o crossing8
./crossing8 0.3125 0.328125 0 1 0 27
```

Here 0.328125=21/64, so a complete PASS would extend the continuous band down to q=64/21. Run other dyadic p,R slabs independently for efficient parallelism; an incomplete DFS prefix cannot certify a whole slab.

A promising fitted cutoff is the rational polynomial
```
t=4p-1
1024 Z(p,R)=10966+11183R+1683R^2
             +t(-5723-4721R-546R^2)
             +t^2(779+579R+20R^2).
```

The coefficients were selected from an exploratory finite numerical root fit; they are not itself a proof. A rigorous upper cutoff can be obtained by certifying a negative direction of the finite first shifted 8x8 block at L=Z+margin on every closed p,R box. TN8 then excludes all larger L permanently. A rigorous lower witness can be obtained by certifying the infinite shifted operator positive at L=Z-margin using the mass-gate Gaussian comparison (M=20). This bounds the *maximal* endpoint, but does not itself rule out gaps below that witness. The lower witness is in the mass-gate interval: Z decreases in t (its derivative numerator is <=-5723+1558<0 at R=0, with negative coefficients of R,R^2) and increases in R. Thus Z>=6022/1024>5, and Z<= (10966+12866R)/1024<12+15R. In particular Z-3/4 is physical. The outward interval replay of the full two-dimensional rectangle uses the polynomial directly, not numerical sampled signs.
```sh
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math check-moderate-q-upper-fit-agent8.cpp -o upperfit
./upperfit 0.75 8
./upperfit 1.5 8
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math check-moderate-q-lower-fit-agent8.cpp -o lowerfit
./lowerfit -0.75 20
```

All source files are preserved for reproducibility. No conclusion from partial progress messages is authorized; require complete PASS on the claimed domain. If the upper fit succeeds it may be integrated in the three-variable crossing subdivision as a permanent cutoff, eliminating most expensive negative boxes. The main open obligation remains a strict downward crossing for every possible zero in the lower-q mixed band. External priority and independent reviews of the completed companions remain pending.
