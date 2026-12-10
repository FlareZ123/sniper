# Explicit 35-connected counterexample at degree 101

Agent 112, 2026-12-10. Exact finite certificate accompanying [the analytic high-connectivity theorem](high-connectivity-odd-counterexamples-agent112.md).

Take d=101,k=35,N=103. The forbidden graph in each lobe consists of a 37-vertex path and 33 independent edges. The internal path vertices are the 35 ports. Complement within each lobe and join corresponding ports across the two lobes. This gives a simple 101-regular graph D on 206 vertices, with edge and vertex connectivity exactly 35, by Section 1 of the analytic theorem.

At the rational activity a/b=179/20, the exact integer test proves
\[
 b^{103} Z_D(a/b)>0,\quad
 (b^{103}Z_D(a/b))^{51}<(b^{51}K_{102}(a/b))^{103},\quad
 b^{100}(K_{101}K_{99}-K_{100}^2)(a/b)>0.
\]
Thus Z_D^{1/206}<K_{102}^{1/102} at a/b<c_101. This finite counterexample has connectivity strictly greater than d/3 and does not require the asymptotic theorem.

## Exact transfer certificate

The [GMP executable](../sims/connected_exact.cpp) avoids enumerating 2^35 port subsets. Define C(t,i,j) to be the number of triples consisting of t chosen interlobe edges and a forbidden matching of size i in the first lobe and j in the second, with no chosen forbidden edge touching the selected ports. Inclusion-exclusion, first within the two residual cliques and then summing interlobe edges, gives exactly
\[
 Z_D(z)=\sum_{t,i,j} C(t,i,j)(-1)^{i+j}z^{t+i+j}K_{N-t-2i}(z)K_{N-t-2j}(z).
\]
The two forbidden paths are processed in parallel, from endpoint to endpoint. A two-bit state records which incoming path edges were chosen, one bit per lobe. At an internal vertex with neither incoming bit set, one may select the corresponding interlobe edge; both outgoing bits must then be zero. Otherwise (or choosing no interlobe edge) select any outgoing bitmask disjoint from the incoming mask, with outgoing zero at the last endpoint. Increment t or i,j accordingly. These are precisely the mutually exclusive allowed choices, so induction on processed path vertices proves the DP counts every triple once. Each set of 33 independent forbidden edges in either lobe then contributes the binomial convolution on that lobe's count index. This is the entire C array; no cutoff or approximation.

Let U_n=b^{floor(n/2)}K_n(a/b). Clique deletion gives U_n=U_{n-1}b^{1_{n even}}+(n-1)a U_{n-2}. Each summand above, after multiplication by b^N, becomes
\[
 C(t,i,j)(-1)^{i+j}a^{t+i+j}b^{\mathbf1_{t\ {\rm even}}}U_{N-t-2i}U_{N-t-2j},
\]
since N is odd. The code computes their signed integer sum S and tests S^((d+1)/2)<U_{d+1}^N, and threshold sign b U_d U_{d-2}-U_{d-1}^2>0. All large arithmetic uses GMP, with no floating point. The exact run for (11,3,41,20) reproduces the three homogeneous evaluations in the independent Lean certificate exactly, an additional small-instance check.

Reproduce:
\`\`\`sh
g++ -O3 -std=c++17 connected_exact.cpp -lgmpxx -lgmp -o connected_exact
./connected_exact 11 3 41 20
./connected_exact 101 35 179 20
\`\`\`
Both runs pass. The second prints the exact integer values in the companion log. Also (101,33,179,20) passes; (101,37,179,20) does not give a strict violation at this particular activity. No general optimality assertion is inferred from that test.
