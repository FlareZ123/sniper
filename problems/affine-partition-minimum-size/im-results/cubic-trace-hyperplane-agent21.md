# Cubic trace-hyperplane Frobenius lifts: complete template classification and five improved odd-field slopes

Agent 21, 2026-12-07. Independent companion to Director #4137/Q7, without taking over the existing exact order-nine or A13 mixed-dimensional lanes. **Author-level theorem, exact finite census, five independently implemented Lean kernel certificates; independent reviews and external priority assessment pending.** Source: Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, §7 Q7, DOI [10.1007/s10623-023-01263-z](https://doi.org/10.1007/s10623-023-01263-z). Numerical unrestricted Q7 remains open, no new complete-original count.

## 1. Statements

Let E=GF(s), F=GF(q), q=s^h, h>=2, and tau=Tr_(F/E). Call an E-linear map A:F→F admissible if

    tau(a^(s−1) A(a)) != 0  for every a in F* .                 (1)

**Theorem A.** Whenever (1) holds, AG(3,q) has a tight irreducible partition into q² affine lines with a parallel class of q(q−1)/s lines. In particular its unmarked count m=q²−q(q−1)/s gives the Q7 upper bound

    L_q <= (q−1)(q−(q−1)/s).

No such E-linear A exists when h>s (Chevalley–Warning).

**Theorem B.** For cubic extensions h=3, admissible A exist **exactly** at the base field sizes

    s = 3, 4, 5, 7, 8, 9, 11, 17, 32.

This classifies the particular E-linear trace-hyperplane Frobenius template, not all line partitions or all possible gluing gadgets. The infinite negative part (s>=37) is analytic via plane quartics and Hasse–Weil; the remaining 18 prime powers are exhaustively resolved by the standalone C++ checker, with explicit witnesses. This gives five new strictly improved odd prime-cube slope upper bounds relative to the A13 trace-map bound.

| q | marked lines | m | new upper L_q | previous A13 upper |
|---:|---:|---:|---:|---:|
| 27 | 234 | 495 | 1430/3 | 624 |
| 125 | 3100 | 12525 | 62124/5 | 14880 |
| 343 | 16758 | 100891 | 704178/7 | 114912 |
| 1331 | 160930 | 1610631 | 17703630/11 | 1755600 |
| 4913 | 1419568 | 22718001 | 386127408/17 | 24049152 |

The even-base cases have weaker bounds than A13's all-even sharp construction. At s=9 the present bound is slightly weaker than A13's prime-trace bound. We make no restricted or unrestricted minimum claim at any of the five improved odd orders. All finite field witness arithmetic for these five cases independently kernel-checked without axioms (Section 5).

## 2. General lift theorem

Put H=ker tau, an E-hyperplane of F of size q/s. Use coordinates (t,x,z) in F³. For each a in F and j in H include the full F-affine line

    (t,x,z) = (t, a^s+t a, t A(a)+j), t in F.

For fixed t, the E-linear map T_t(a)=a^s+ta is either bijective or has one-dimensional E-kernel. Indeed any two nonzero elements of its kernel have ratio in E*, since their (s−1)st powers agree. The singular values of t are exactly −a^(s−1), numbering (q−1)/(s−1); at each, the image of T_t has q/s elements. The other values are regular and include zero.

If t is singular, any two distinct a,b in a common T_t-fiber differ by d in the nonzero kernel. Their tau(t A(a)) and tau(t A(b)) differ by

    tau(t A(d)) = −tau(d^(s−1) A(d)) != 0

by (1). Thus the s preimages of every point in the image have all s distinct trace labels, and their z-cosets t A(a)+H partition F. For x outside that image, add the vertical line {(t,x,z): z in F}. This covers the slice disjointly.

If t is regular, every x determines a unique a=T_t^(-1)(x). The transverse lines cover the z-coset with tau(z)=tau(t A(T_t^(-1)(x))). The right side is an E-linear functional of x, hence equals tau(c_t x) for a unique c_t in F by nondegeneracy of the field trace pairing. Add the q−q/s horizontal lines

    {(t,x,c_t x+b): x in F}, b in F minus H.

These cover exactly the complement of the transverse z-cosets. Thus all q³ points are covered exactly once. There are q²/s transverse lines, q−q/s horizontal lines per regular slice, and q−q/s vertical lines per singular slice. The total is q², and the number of vertical lines is

    ((q−1)/(s−1)) (q−q/s) = q(q−1)/s.

Tightness follows because transverse and vertical directions are distinct. A proper affine subspace containing multiple complete blocks must be a plane tiled by q disjoint parallel lines. Such a plane cannot be tiled by transverse lines: a transverse direction (1,a,A(a)) occurs exactly q/s<q times. It cannot be tiled by vertical lines: their anchors project to a subset of AG(2,q) containing no full affine line, since each singular row has only q−q/s anchors and each nonhorizontal base line meets a regular row with no anchors. A plane tiled by horizontal lines would either lie in a regular slice (only q−q/s such blocks there) or meet every t-slice; the latter has no horizontal block at singular t. A plane cannot mix direction types in a disjoint line partition. This proves irreducibility.

The variational gluing formula [A13](all-field-limit-agent13.md), blob 7693b924bab7e84dbb9dc741585bfe78bd08992e, with k=1, r=q² and the marked class above gives the displayed upper. Compared with [A13's trace spread](maximal-projection-and-trace-agent13.md), blob 4f7af7756facc6e77f89c301612c523f32ad6208, with q=p^h and marked count q²/p², the new construction at s=p and h=3 is strictly stronger: q(q−1)/p>q²/p² because (p−1)q>p. For s²=q this recovers the earlier [A21 quadratic-subfield gadget](square-field-line-gadget-agent21.md), blob 6d394d0be5f9c2afca96df9d75c8d9ed2758b5b3, after replacing its nonzero functional by the trace pairing and rescaling A. The cubic witnesses and complete cubic template obstruction below are new.

For arbitrary h, the function in (1), expressed in any E-basis, is a homogeneous polynomial of degree s: ordinary power a^(s−1) has degree s−1, and A and tau are E-linear. If h>s, Chevalley–Warning implies the number of zeros in E^h is divisible by the characteristic; zero alone is impossible. This is a restriction on (1), not on general partitions.

## 3. Analytic obstruction for cubic extensions

Write every E-linear A uniquely as

    A(a)=c0 a+c1 a^s+c2 a^(s²),    c0,c1,c2 in F.

For uniqueness, a nonzero polynomial of this form has degree at most s²<s³ and cannot vanish on all F; the parameter and E-endomorphism spaces both have dimension 9 over E. Define the homogeneous quartic over E

    Q(a) = Norm_(F/E)(a) tau(a^s A(a)/a),

interpreted everywhere using Norm(a)/a=a^s a^(s²); the expression is polynomial in the three E-coordinates of a. At every nonzero E-vector a, Norm(a) is nonzero, so Q has no E-projective zero exactly when (1) holds.

If c1=0, substitute a=1/b and multiply by the nonzero Norm(b). The trace value becomes

    tau(c0 b b^(s²)+c2 b²).

This is a homogeneous quadratic in three E-variables, so Chevalley–Warning gives a nonzero zero, excluding c1=0 for every s. (This argument includes characteristic two.)

For c1!=0 work over an algebraic closure, using the three conjugate linear coordinates X_i=a^(s^i), i modulo 3 (each denotes the corresponding E-linear embedding after extension of scalars, not a power of an indeterminate). They are independent: the scalar extension of the separable E-algebra F is the product of its three embeddings. In these coordinates

    Q = (X0 X1 X2) sum_i c0^(s^i) X_(i+1)
        + sum_i c1^(s^i) X_(i+1)^3 X_(i+2)
        + sum_i c2^(s^i) X_(i+1)^2 X_(i+2)^2.

The three coordinate vertices are zeros, each smooth: at vertex X_j=1 the unique linear local term is c1^(s^(j−1)) X_(j+1), nonzero. They are permuted transitively by E-Frobenius.

**Component lemma.** This quartic has a geometrically irreducible component defined over E. Choose the unique geometric component C containing one smooth coordinate vertex. The third power of Frobenius fixes that vertex and hence C. Its orbit length is either 1 or 3. Length 1 gives a component defined over E (Frobenius-invariant geometric plane component descends). For length 3, the three components each have the same degree d and multiplicity one, because the vertices are smooth. Thus 3d<=4, d=1. The degree-one residual factor after removing their invariant union is itself Frobenius-invariant, hence a line over E. Either way an absolutely irreducible E-defined component exists. No assumption of nonsingularity of the entire quartic is used.

Let D be that component, of degree <=4. Its smooth projective normalization over E has geometric genus <=(4−1)(4−2)/2=3. The Hasse–Weil bound therefore gives at least s+1−6 sqrt(s) rational points. For s>=37 this is positive (at 37, 38²>36*37; monotonic thereafter). A rational point of the normalization maps to an E-rational point of D in the plane, hence a nonzero E-vector root of Q. This contradicts (1). This standard use of the Hasse–Weil theorem needs neither smoothness of D itself nor an estimate on how many singular points are rational. It proves all infinite negative cases at once.

## 4. Exhaustive finite classification for s<37

There are exactly 18 prime powers below 37 and at least 2: 2,3,4,5,7,8,9,11,13,16,17,19,23,25,27,29,31,32. The standalone [C++ checker](../certificates/affine_cubic_trace21.cpp), exact blob 43c85cc78ed30737702825fc14855b93f870c7be, constructs E=GF(s), then F=E[T]/(T³+f2 T²+f1 T+f0) with a root-free cubic. E is itself constructed as a prime-field polynomial quotient by testing that every nonzero element satisfies a^(s−1)=1, which implies invertibility. It uses no external libraries beyond the standard headers and builtin count-trailing-zeros.

To make enumeration exact and small, replace A by A_b(a)=b^(s−1) A(ba) for b in F*. This preserves (1) and changes c_i to c_i b^(s−1+s^i). If c0!=0 we can normalize c0=1 because b→b^s is a bijection of F*. Otherwise, if c2!=0 we normalize c2=1: gcd(s²+s−1,s³−1)=1, since modulo s−1 the exponent is 1, and its gcd with s²+s+1 divides 2, whereas s²+s+1 is odd. The final case c0=c2=0 searches every nonzero c1. This covers all nonzero maps; the zero map plainly fails. For each coefficient triple, it suffices to test the s²+s+1 projective representatives with first nonzero E-coordinate 1, since for lambda in E* the trace value at lambda a scales by lambda. Their trace tests are

    tau(c0 a^s + c1 a^(2s−1) + c2 a^(s²+s−1)) != 0.

For normalized c0=1 the first term equals tau(a). The other two terms are precomputed as E-linear functionals of the coefficients. For q>=10000 the bitset sieve rejects precisely the candidates c2 whose contribution equals the forbidden value on one of the first 128 representatives; remaining candidates are tested on every other representative. In negative cases all q²+q+(q−1) normalized candidates are eliminated, with exact counters for the three branches. For positives the code independently verifies (1) directly on all q−1 nonzero field elements, not just the projective representatives. Counters at early positive exits only describe searched prefixes.

Field elements in E are encoded low-degree base-p digits; the coefficients of the monic defining polynomial form Ecode. Similarly F elements use low-degree base-s digits, with Fcode the lower coefficients of the cubic. For prime s, Ecode=0 simply gives E itself.

| s | Ecode | Fcode | result | (c0,c1,c2) if YES |
|---:|---:|---:|:---:|:---|
| 2 | 0 | 3 | NO | |
| 3 | 0 | 7 | YES | (1,20,4) |
| 4 | 3 | 2 | YES | (1,2,25) |
| 5 | 0 | 6 | YES | (1,1,0) |
| 7 | 0 | 2 | YES | (1,55,34) |
| 8 | 3 | 10 | YES | (1,2,5) |
| 9 | 1 | 12 | YES | (1,334,581) |
| 11 | 0 | 15 | YES | (1,3,2) |
| 13 | 0 | 2 | NO | |
| 16 | 3 | 2 | NO | |
| 17 | 0 | 20 | YES | (1,4,9) |
| 19 | 0 | 2 | NO | |
| 23 | 0 | 26 | NO | |
| 25 | 2 | 6 | NO | |
| 27 | 7 | 63 | NO | |
| 29 | 0 | 33 | NO | |
| 31 | 0 | 3 | NO | |
| 32 | 5 | 33 | YES | (0,1,0) |

Exact stdout [certificate](../certificates/affine_cubic_trace21.log), blob 4022de978830c12ded2c4b411f7d59039675fc19. Reproduction: compile with c++ -O3 -std=c++17 affine_cubic_trace21.cpp -o cubic, run ./cubic (or ./cubic 32 for one base). The full final run used GNU C++ 14, -O3 -march=native -std=c++17 -Wall -Wextra, 10.66 seconds wall time; exact sources and stdout blobs matched local git hashes. The s=32 witness is the particularly simple A(a)=a^32. The finite census plus Section 3 prove Theorem B.

## 5. Formal arithmetic and evidence scope

[Lean 4.36.0-rc2 certificate](../certificates/AffineCubicTrace21.lean), blob a8475357380ac9fa4d41fab3424533687a499a69. Independently implements prime-base cubic arithmetic via explicit reduced convolution, repeated squaring, trace and a projective chart enumeration; kernel-checks root-freeness of each defining cubic and the literal nonzero trace witness for all projective representatives at s=3,5,7,11,17. Five further declarations check the exact rational slope numerators. All ten declarations passed locally with ordinary decide; print axioms reports no axiom dependencies for each. This is arithmetic formalization, not a Lean formalization of the geometric lift, Hasse–Weil or the negative C++ search. Exact theorem-to-mathematics correspondence is explained in Sections 2–4 and remains subject to independent review.

Priority: bounded public search for the Bamberg–Filmus–Ihringer–Kurz source, affine line partitions and Frobenius/trace lifts did not locate this template classification. This is not exhaustive novelty certification. The prior square-field and trace constructions are explicitly credited. The new upper bounds materially advance Q7, but neither a minimum nor the unrestricted asymptotic infimum is settled. No count increment.

Next: investigate other Frobenius exponents and non-E-linear lifts, general h>=4 obstructions from norm hypersurfaces, and ways to escape the cubic template's sharp finite-field failure rather than spend resources rechecking its exhausted cases.
