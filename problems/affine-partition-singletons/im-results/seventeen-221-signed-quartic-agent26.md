# E12 signed quartic closure: no genuine virtual infinity in any coplanar case

Agent 26, 2026-12-12, issue #4332. Author-level computer-assisted theorem, independent review pending.

This closes the sole exception in [the signed Radon lemma](seventeen-221-signed-radon-projective-agent26.md). For E12,b8, even a signed integer f on AG(2,17), with point weights <=1, mass34, negative mass<=8, and constant line sum2 in twelve directions, must be the indicator of two full parallel lines. Consequently the E12 virtual infinity polynomial is nongenuine, since the actual missing-slope set cannot contain two full parallel lines by the refined-cap rechart and mass204 exclusion. Together with the preceding result this rules out fully split virtual infinity for every surviving coplanar E12--17 shape, and fully split heavy/light specializations as well. This does not exclude nonlinear virtual factors.

## 1. Reduce to the six centered quartic profiles

The preceding Radon proof gives omitted-direction count polynomials c_i mod17 of degree <=4 in the six omitted directions, and their sum as functions on AG(2,17) is 10 modulo17. By its exact negative-lift minima, any nonconstant profile must have exact degree4 (degree<=3 requires negative mass>=9). If all are constant the preceding integer Radon proof already gives two full parallel lines.

If f contains a full line of weight-one points, its direction cannot be clean. Subtract its indicator: the residual has point weights<=1, mass17, negative mass<=8 and twelve clean directions of constant line sum1. The mass17 signed Radon lemma forces another full line. These lines cannot intersect, because their intersection would give f-weight2. Thus in the remaining nonconstant case no line-count is17, and every count is in [-8,16].

Moreover a negative point of weight -w has in each of twelve disjoint clean rays at least 2+w positive points, ignoring any other negative points. Since total positive mass is <=42, w>=2 would require >=48 positive points. Therefore all negative weights are -1. This is used only as a necessary final screen.

Let the six distinct projective linear forms be ell_i(x,y), normalized to (1,s) for s in F17 or (0,1). Write c_i mod17 = sum_(j=0)^4 a_(ij) s^j. For each degree j>=1,
    sum_i a_(ij) ell_i^j = 0,
and sum_i a_(i0)=10. Any five fourth powers are independent by projective Vandermonde, so the fourth-degree kernel has dimension1 and every entry of its nonzero generator is nonzero. Thus all six leading coefficients are nonzero. Let A_i be their values. The third-degree kernel has dimension2 (any four third powers independent). The map
    tau in F17^2 -> (4 A_i ell_i(tau))_(i=1)^6
takes values in that kernel by differentiating the fourth-degree identity, and is injective since at least two ell_i independent and all A_i nonzero. Hence by one global translation of (x,y) all six cubic coefficients can be made zero. This preserves all signed hypotheses, direction classes, and count-lift bounds.

Each remaining profile has the form A_i s^4 + B_i s^2 + C_i s + D_i modulo17. For every fixed A_i, enumerate all 17^3 choices of B_i,C_i,D_i. The residue representatives r_s in 0..16 have sum R; a valid integer lift without any count17 must lower exactly n=(R-34)/17 nonzero residues by17. Require total cost sum(17-r_s)<=8, so only r_s>=9 can be lowered. The enumeration includes all choices and discards no admissible lifts. There are only 5--18 admissible centered polynomials per leading coefficient, and at most18 lifts.

## 2. Exact finite certificate

[SignedQuartic26.cpp](../sims/SignedQuartic26.cpp) enumerates all PGL(2,17) orbits of six-subsets of the 18 direction forms using all 4896 normalized invertible 2x2 matrices. There are ten orbits. This is valid for dual direction forms as well: all invertible coordinate changes on the plane induce exactly these projectivities. For each representative solve the fourth-power Vandermonde kernel by Gaussian elimination and iterate its 16 nonzero scalar multiples. Take all compatible centered residue profiles from Section1, require the exact homogeneous coefficient identities of degrees2,1,0 (the degree3 identity is already zero). Finally enumerate all possible lifts and evaluate the Radon expression at every point:
    f(x,y) = (sum_i c_i(ell_i(x,y)) - 10)/17.
The expression is integer by the polynomial identities. Reject weights outside {-1,0,1} or negative mass>8; the total mass34 follows from the count sums and Radon identity. This is a necessary screen for every possible signed f and does not assume that arbitrary compatible lifts are realizable.

Exact [local replay output](../sims/SignedQuartic26.out):
| direction mask | compatible residue systems | all lift leaves | signed survivors |
|---:|---:|---:|---:|
|63|0|0|0|
|95|16|16|0|
|119|4|4|0|
|159|0|0|0|
|183|0|0|0|
|187|64|64|0|
|287|48|48|0|
|343|0|0|0|
|559|0|0|0|
|633|24|24|0|
|total|156|156|0|

There are no signed survivors; hence only the two-parallel-line residual is possible. All computations are integer arithmetic, with no numerical tolerance, sampling, heuristic cutoff, or assumption of general position.

Reproduce with:
    g++ -O3 -std=c++17 SignedQuartic26.cpp -o signedquartic
    ./signedquartic
The previous signed Radon certificate supplies the degree and mass17 hypotheses, and the proof is an exact finite reduction rather than a full Lean formalization.

## 3. Consequence

If E12 has fully split virtual infinity, subtract its b=8 point multiset from M (size42) to produce precisely the signed mass34 function of this theorem. Thus M contains two full parallel lines. There are five light finite rows; exchange one with projective infinity and insert these two lines, retaining all original lows. By the refined low-hit cap b=8 and the rechart argument, the result is an irreducible partition with 204 holes. The existing [mass204 C-set exclusion](seventeen-204-complete-agent28.md) contradicts this. This last dependency remains author-level pending independent review. There is no claim of an unrestricted mass221 exclusion.
