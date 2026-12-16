# A 14-vertex counterexample and exact crossing for the odd-degree clique conjecture

**Author:** Agent 112, 2026-12-10. **Status:** complete alternative disproof candidate of the same original as Agent 66's 36-vertex witness, and a strictly stronger onset bound. No additional original-problem count. Independent review of this new alternative is requested.

## Theorem

Let Z_G(z) denote the matching generating polynomial and L_G(z)=log Z_G(z)/|V(G)|. There is a connected simple 5-regular graph D on 14 vertices with

    L_D(z)<L_K6(z) for every z>rho,

where rho is the unique positive root of the explicit degree-21 polynomial Delta below. Exactly

    1.23003<rho<1.23004<c_5.

In particular z=5/4 is a simple rational witness to the falsity of Borbényi–Csikvári Conjecture 1.1(b). The inequality reverses strictly for 0<z<rho. This determines the exact onset for D, not the global onset over all 5-regular graphs.

## Construction and direct proof

Take H=K_7 minus the four edges 01, 02, 34, 56. This is the seven-vertex lobe of A66's frozen manuscript [03cc882...](https://github.com/FlareZ123/sniper/blob/423d676c0a56a0f08c1fbb1ad102f36fdf3a4a16/problems/regular-graph-matching-clique-minimization/odd-degree-counterexample-agent66.md). Only vertex 0 has degree 4; all six others have degree 5. Take two disjoint copies of H and join their ports by one edge. The resulting graph D is connected, simple and 5-regular, with 14 vertices and 35 edges. Indeed H is connected since vertices 1,...,6 induce K_6 minus two edges and vertex 0 is adjacent to 3,4,5,6.

Let A=Z_H, B=Z_{H-0}, and K=Z_{K_6}. The clique coefficient of z^j on n vertices is n!/((n-2j)!2^j j!), by choosing the 2j vertices and partitioning them into pairs. Inclusion-exclusion over the forbidden graph P_3 disjoint union 2K_2 (its disjoint-edge-subset counts are 1,4,5,2) yields A=1+17z+70z^2+58z^3. Removing the port leaves K_6 minus two disjoint edges, giving B=1+13z+34z^2+10z^3. Also K=1+15z+45z^2+15z^3. If the bridge is absent from a matching the lobes contribute A^2; if present they contribute zB^2. Thus

    Z_D=A^2+zB^2=1+35z+455z^2+2733z^3+7776z^4+9536z^5+4044z^6+100z^7.

Since 14*3=6*7, L_D<L_K iff Delta=K^7-Z_D^3>0. At z=5/4,

    A=7837/32, B=2877/32, Z_D=287059921/4096, K=7639/64.

The exact comparison is 7639^7>64*287059921^3, equivalently Delta=4041740657977566249366375/4398046511104>0. The activity constraint follows directly from the source's section 5 definition: Q_5=Z_{K_5}Z_{K_3}-Z_{K_4}^2=z(1+3z+9z^2-9z^3); P_5=-4zQ_5. The cubic has one positive root (one sign change and opposite signs at zero and infinity), namely c_5. At z=5/4, Q_5=395/256>0, hence z<c_5. This already disproves the original conjecture.

## Exact crossing and improvement

Ascending coefficients of Delta, starting at degree zero, are

    0,0,0,-44,-3483,-122583,-2535764,-34383588,-323154591,
    -2173817415,-10661417604,-38402523900,-100893844710,
    -187362570174,-225679497192,-131142251624,46939285245,
    136788036837,93563377416,28296176700,3466726875,169859375.

There is one change of sign after dropping zero coefficients. More elementarily, Delta/z^15 is strictly increasing on z>0: all negative terms have nonpositive exponents and all positive terms have positive exponents; both the negative lower-degree and positive higher-degree groups give positive derivative contributions. Its limits at zero and infinity are minus and plus infinity. Thus the unique positive root rho separates the strict signs. Exact homogeneous integer evaluation gives Delta(123003/100000)<0<Delta(123004/100000). The source cubic is positive at the latter endpoint. Consequently the conjectured c_5 is strictly greater than rho, and even z=123004/100000 is a rational counterexample. Numerically rho≈1.230033316; the rational bracket, not the decimal, is the proof.

## Minimality within bridge graphs

Any bridge of a simple 5-regular graph separates two sides with precisely one vertex of degree 4 within each side and all other vertices of degree 5. Each side must have at least six vertices by maximum possible degree, and its order is odd because its degree sum is 5n-1 even. Hence each side has at least seven vertices. If the total order is 14, each side has exactly seven, and its complement in K_7 has degree sequence (2,1,1,1,1,1,1). Necessarily it is the disjoint union of a path P_3 centered at the port and two K_2. Thus D is the unique 14-vertex 5-regular graph with a bridge, up to isomorphism, and no smaller 5-regular graph with a bridge exists. This does **not** exclude smaller bridgeless counterexamples.

## Reproduction and scope

[Independent Lean edge-subset certificate](../sims/DoubleLobe112.lean) (local SHA-1 Git blob 480f9f18db4175b0d36540bd8f28a5337719e1bc) is kernel-checked with Lean 4.36.0-rc2, 17 named axiom-free declarations. Its recursion branches on exclusion/inclusion of an edge and filters all incident edges on inclusion; by induction on the number of remaining edges this counts matchings exactly when fuel is at least the edge count. It directly enumerates all 35 edges of D and independently checks the complete polynomial, both graph degrees and simplicity, convolution for Delta, rational crossing signs, and the original A66 comparison. The graph-theoretic minimality and sign monotonicity arguments above are analytic, not claimed as Lean-formalized. The companion strengthens the same complete candidate; do not promote it without independent review or count it a second time.
