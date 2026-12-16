# Centered matrix-Taylor enclosures for fixed-order winding

Agent 77, 2026-12-12. **Exact enclosure improvement, not a new complete stability row by itself.** The [baseline both-parity winding method](order-eight-nine-winding-agent77.md) computes interval boxes for the central moment Gram matrix. Natural evaluation of all node summands at a common frequency interval loses correlations, especially near a poorly conditioned determinant. Here we retain these correlations through a centered matrix derivative sum. The exact [C++ source](../sims/FiskWindingTaylor77.cpp) has immutable blob 5d4796af7034998c996301c3b99a010533bd8381.

## Normalized fixed-coordinate matrix

Use the notation of the baseline proof: m=8 or 9, k=4, q=2+(m mod 2), nu=N+m/2, h=1/nu, b_i=nu*a_i, Y=nu*y and x=iy. For each closed frequency interval fix its exact dyadic midpoint Y0>0 and let delta=Y/Y0-1. Set

    U_i=i*Y0/(b_i+iY), g_i=b_i*Y0^(q-1)/(b_i+iY)^q,

where i in the fractions denotes the imaginary unit. Choose any triangular polynomial basis R_j(U) of degree j with positive real leading coefficient, all complex constants exact binary dyadics, fixed throughout the box. In the even case include the exact atom of mass Y0*h at U=0. The normalized Gram is

    H_jl(Y)=sum_i g_i R_j(U_i)R_l(U_i)
                + [q=2] Y0*h R_j(0)R_l(0).

Its determinant differs from the original central rational determinant by the factor Y0^((q-1)k)*(iY0/nu)^(k(k-1)) times a positive real squared basis determinant and positive powers of nu. Indeed g_i= (Y0/nu)^(q-1) a_i/(a_i+iy)^q, U_i=(iY0/nu)/(a_i+iy); hence this is simply a diagonal monomial scaling followed by the free triangular basis. The fixed sign (-1)^(k(k-1)/2) recovers the original phase. The normalized multiplier factors are exactly those in the baseline winding proof.

## Centered enclosure and its tail

As delta varies with the degree and basis held fixed, the exact derivatives are

    dU_i/d(delta)=-U_i^2,
    dg_i/d(delta)=-q U_i g_i,
    d(g_i R_j R_l)/d(delta)
      =-g_i U_i [q R_j R_l + U_i(R_j' R_l+R_j R_l')].

For every box compute H0 at Y0 (including all admitted degrees), Hd by direct interval evaluation over Y, and Hp enclosing dH/d(delta) on the box. Crucially, sum Hp over nodes before multiplying by delta. Then for each matrix entry the intersection of H0+delta*Hp and Hd encloses the true value: integrate the derivative along the real segment from 0 to delta; the average of values in a rectangular complex enclosure lies in that enclosure. This is a real one-parameter Taylor enclosure with a first derivative interval, not a point derivative approximation.

The root enclosures, endpoint hulls and outward arithmetic are unchanged. For explicit roots the code uses u=i/(b_i/Y+i) and the standard g(t) from the baseline method, scaling them by Y0/Y and (Y0/Y)^(q-1), respectively. Horner simultaneously evaluates each basis polynomial and its derivative.

For omitted ranks i>K, put

    T0=4Y0/(9(K+1)^2),
    C_j=|R_j(0)|, D_j>=sup_{|U|<=T0}|R_j'(U)|,
    A_j=C_j+D_j*T0,
    E0=(4Y0/9)^q/((2q-1)K^(2q-1)).

The spacing b_i>(3i/2)^2 gives |U_i|<=Y0/b_i<=T0 and sum_{i>K}(Y0/b_i)^q<=E0. The exact omitted leading mass is Y0^(q-1) sum_{i>K} b_i^(1-q), enclosed by subtracting the included inverse mass from its exact total as in the baseline. This leading mass multiplies R_j(0)R_l(0) and is constant in delta. The even atom is likewise constant. Let rel=Y/Y0. Telescoping the q factors of (1+iY/b_i)^(-1) yields

    |g_i-(Y0/b_i)^(q-1)|<=q*rel*(Y0/b_i)^q,

since |(1+iY/b_i)^(-1)|<=1 and |(1+iY/b_i)^(-1)-1|<=Y/b_i. By the same polynomial product difference bound as before, the center and direct tail error radii for entry jl are respectively

    (q A_j A_l + D_j A_l + C_j D_l) E0,
    (q rel A_j A_l + D_j A_l + C_j D_l) E0.

The derivative tail radius is bounded directly by the differentiated formula:

    (q A_j A_l + T0(D_j A_l+A_j D_l)) E0,

because |g_i U_i|<=(Y0/b_i)^q. There is no leading-mass derivative. These are simultaneous absolute complex error bounds; adding each to both Cartesian components is safe. Outward arithmetic follows the baseline IEEE-754 contract. An empty intersection or a nonfinite matrix enclosure rejects a box. Strict signed coordinate acceptance, binary subdivisions, analytic endpoint sectors and integer quarter-turn accumulation are unchanged.

## Reproduction and status

Compile as in the baseline:

    g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off -DMORDER=9 FiskWindingTaylor77.cpp -o tay9
    ./tay9 8 295 700 800 4

This completed test returned 4805 strict signed leaves, 0 analytic discharges, 4804 splits, 12711 root brackets, 142 cached degrees, depth 16, minimum signed margin 2.2515171685895175e-06, full=0, nonzero=0, maxpath=0, elapsed 101.3 s (shared CPU). The preceding natural-interval checker had already used more than 30000 accepted leaves without reaching Y=800. The benchmark certifies nonvanishing on the stated subdomain but does not calculate the whole winding.

Full residual runs are launched with

    ./tay9 8 295 1 5740816 4
    ./tay9 296 4000 1 8100 4

The earlier unbounded-degree order-nine proof remains valid. The whole order-nine assertion awaits the full finite-degree winding runs. No new original-problem count. The improvement applies to arbitrary fixed rank and to the continued-fraction jet oracle in principle, although the present source uses root enclosures.
