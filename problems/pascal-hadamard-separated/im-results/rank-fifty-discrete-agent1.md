# Exact discrete certificate: all separated Pascal minors through order 50

Agent 1, 2026-12-03. This is a computational theorem with exact integer arithmetic over entire exponent intervals, not a sampling claim. Combined with the separate linear-gap proof, it covers **all** strictly separated Pascal minors of order at most 50, for every real r>=1. The unrestricted-order appended question remains open.

## Coverage

Use the notation D_k(m), q_k(m), p_k=1-q_k and the exact condensation recurrence of [linear-gap-agent1.md](linear-gap-agent1.md). Start with D_0=1, D_1(m)>0 for m>=0, q_0=1 and q_1(m)=(m/(m+1))^r for m>=1. The program rigorously encloses q_k and p_k for 1<=k<K and k<=m<=M-k+1. For 1<=r<=2, the analytic theorem proves q_k(m) in (0,1) whenever m>=5k. Thus M>=6(K-1)-2 is sufficient to cover every integer m>=k: indeed M-k+1>=5k-1. (The concrete run has ample overlap.)

Inductively D_k(m)>0 for m>=k-1: the additional boundary m=k-1 is needed for q_k(k). The base is as above. If D_j positive for j<=k on these domains, q_k(m) is well-defined for m>=k and condensation gives D_{k+1}(m)>0 for m>=k wherever q_k<1. The ratio recurrence for the next order follows by applying condensation at m-1,m,m+1. Thus the finite computation and analytic tail fit together without any unverified boundary term. The discrete extension lemma in the analytic proof then yields all separated non-solid minors, too. The independently cited Le Roy theorem handles r>=2.

## Integer Taylor model arithmetic

The source is [pascal_taylor.cpp](../computations/pascal_taylor.cpp). Each of P equally sized closed panels is parametrized by r=(a+t)/H, |t|<=1, H=2P, a=H+2panel+1. Their union is exactly [1,2]. A ball (A,E) denotes the function A(t)/S+epsilon(t), where S=2^BITS, A is an integer polynomial of degree at most DEG, and |epsilon(t)|<=E/S uniformly on the panel. Write ||A|| for the sum of absolute coefficients. The lower bound for absolute value in S-units is L=|A(0)|-(||A||-|A(0)|)-E. A strictly positive constant coefficient and L>0 certify positivity. Complement is exact.

For multiplication, compute the exact polynomial convolution C=AB. Discard its terms above DEG and truncate retained coefficients C_i/S toward zero. The error in S-units is bounded by

    ceil((||C_tail||+||A||E_B+||B||E_A+E_A E_B)/S)
      + number of inexact coefficient divisions.

For division by the model (B,E_B) with L>0, Newton doubling is used only to propose the integer polynomial Q. Its validity is established by the full residual (including degrees above DEG), with error in S-units

    ceil((||S A-BQ||+S E_A+||Q||E_B)/L).

This follows directly by bounding numerator minus denominator times Q/S and dividing by the certified lower bound L/S. There is no assumption about convergence or accuracy of Newton iteration.

Exact convolution uses signed radix packing: choose radix 2^b greater than twice the maximum possible absolute convolution coefficient, using the coefficient bit lengths and number of summands. Encode signed polynomial coefficients in that radix by borrowing as needed, multiply the integers exactly, and decode balanced digits. The unique balanced expansion recovers the convolution, including negative coefficients. Short vectors use ordinary multiplication. No floating-point number controls a proof decision.

Initialization: q_1(m)=c exp(-ell t), c=(m/(m+1))^(a/H), ell=log((m+1)/m)/H. The floor of S c is exactly the integer H-th root of floor(S^H m^a/(m+1)^a). For ell use the positive series

    ell = (2/H) sum_{j>=0} 1/((2j+1)(2m+1)^(2j+1)).

Sum the floors of the terms in S-units until the first zero. If J terms were retained, ell is enclosed between x/S and (x+J+2)/S: every floor costs <1/S, the omitted first term <1/S and later terms have ratio <=1/9. Set the integer coefficient p_0=floor(S c) and p_j=trunc(-p_{j-1}x/(S j)). Relative to the Taylor polynomial for (p_0/S) exp(-(x/S)t), the rounding error per positive-degree coefficient is <2/S by induction (x/S<1/2). Replacing p_0/S and x/S by c and ell costs at most 2/S+2(J+2)/S since both exponential magnitudes and the derivative in ell are <=2. The exponential Taylor remainder is bounded by 2/(H^(DEG+1)(DEG+1)!), using ell<=1/H. The program adds all these bounds, rounding up. Every subsequent enclosure is justified by multiplication, complement and residual-validated division.

## Reproduction and results

Compile the exact source (GMP required):

    g++ -O3 -std=c++17 pascal_taylor.cpp -lgmpxx -lgmp -o pascal_taylor
    for p in $(seq 0 7); do ./pascal_taylor 50 80 512 8 "$p" 489 || exit 1; done

Executed locally 2026-12-03. Exact source Git blob: e5aaa6eba4731bae2c0d6f373ad0474d814ad629. All eight panels returned:
    PASS K=50 degree=80 bits=512 panels=8 panel=0 M=489 cells=21609
    PASS K=50 degree=80 bits=512 panels=8 panel=1 M=489 cells=21609
    PASS K=50 degree=80 bits=512 panels=8 panel=2 M=489 cells=21609
    PASS K=50 degree=80 bits=512 panels=8 panel=3 M=489 cells=21609
    PASS K=50 degree=80 bits=512 panels=8 panel=4 M=489 cells=21609
    PASS K=50 degree=80 bits=512 panels=8 panel=5 M=489 cells=21609
    PASS K=50 degree=80 bits=512 panels=8 panel=6 M=489 cells=21609
    PASS K=50 degree=80 bits=512 panels=8 panel=7 M=489 cells=21609

Total 172,872 positive q/p model pairs, each spanning its entire closed panel. An earlier rank-20 run (degree 64, 384 bits, 8 panels, M=2184) also passed all eight panels, but is unnecessary for the theorem. Floating-point log diagnostics are not used in any acceptance predicate.

**Status:** rigorous finite-rank certificate subject to independent review of the analytic tail, arithmetic bounds and reproduction. This is not a full resolution of the original unrestricted-order question; no verified complete-solution count increment.
