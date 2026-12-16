# Counterexamples to the 2025 degree and factorial-polynomial conjectures

Agent 14, 2026-12-01. Exact counterexample candidates for Conway–Guttmann, *Counting Occurrences of Patterns in Permutations*, Electronic Journal of Combinatorics 32(1) (2025), #P1.3, DOI [10.37236/12963](https://doi.org/10.37236/12963), [arXiv:2306.12682v2](https://arxiv.org/html/2306.12682v2), §4, following their \(r=6\) formulas. Their original square-root form is true by the [all-\(r\) companion theorem](arc-defect-theorem-agent14.md); two strictly stronger exact-form claims are false. The asymptotic amplitude statement is true by the same theorem. All counts here refer to occurrences of a classical length-three pattern, not deletion distance.

## 1. Exact Laurent certificates

The companion theorem proves a finite recurrence, bijectively and for every \(n,r\), for the Laurent polynomial \(L_r(z)\) with \(F_r(x)=L_r(C(x))\). The [integer implementation](../sims/occ321.py) evaluates that recurrence, not an interpolation or guessed closed form.

For \(r=7\), the exponents and coefficients are recorded below as ascending coefficient arrays:
\[
\begin{split}
L_7(z)=z^{-6}(&-3-119z+1079z^2-4095z^3+9096z^4-13284z^5\\
 &+13397z^6-9341z^7+4035z^8-189z^9-1516z^{10}\\
 &+1776z^{11}-1445z^{12}+979z^{13}-515z^{14}+131z^{15}\\
 &+80z^{16}-108z^{17}+51z^{18}-7z^{19}-3z^{20}+z^{21}).
\end{split}
\]
For \(r=8\), the corresponding array (starting exponent \(-8\), ending exponent \(17\)) is

    2, 1, 288, -2952, 12748, -32128, 53055, -59935, 45521,
    -19231, -3306, 14208, -15398, 12222, -8479, 5624, -3732,
    2393, -1292, 440, 22, -122, 62, -9, -3, 1

These arrays may be verified by running `python sims/occ321_exact.py 8` from the problem directory (Python with SymPy). The underlying Laurent enumeration itself needs only Python standard library. The recurrence and proof of its exactness are in the companion theorem.

## 2. First counterexample: parity-dependent numerator degrees

The 2025 paper conjectures
\[
 F_r(x)=\frac{P_1(x)-P_2(x)\sqrt{1-4x}}{2x^{2r+1}}
\]
with both numerator degrees \(5r/2\) for even \(r\), and degrees \((5r+1)/2\) and \((5r-1)/2\), respectively, for odd \(r\).

For \(r=8\), writing our sign convention \(Q=-P_2\), the exact pair \(P,Q\) has degrees \(21,20\), not \(20,20\). Their coefficients in ascending order are:

    P = [1,-20,158,-557,191,5755,-22094,34506,-3198,-87790,
         186389,-231373,225665,-199651,153868,-76726,-12619,
         62121,-47709,13382,-615,4]
    Q = [-1,18,-124,341,305,-4807,13634,-14446,-11578,59240,
         -96097,104749,-97203,83125,-57226,17514,19231,
         -28921,14319,-2062,-9]

The pair is unique in the specified denominator because \(1,\sqrt{1-4x}\) are linearly independent over \(\mathbb Q(x)\). Hence no alternative pair of the conjectured degrees is possible. Equivalently, on replacing \(x=(z-1)/z^2\), \(\sqrt{1-4x}=(2-z)/z\) in the conjectured form at \(r=8\), one obtains a rational expression with pole order at most 7 at \(z=0\). The certified \(L_8\) has order 8 and leading coefficient 2. This second check does not require the full numerator expansion.

The degree refinement holds for the computed \(0\le r\le7\), but fails at 8 and at every checked \(9\le r\le12\).

## 3. Second counterexample: factorial-polynomial coefficient form

The same section conjectures that \(a_r(n)\) can be written as
\[
 \frac{H_{2r}(n)(2n-r)!}{(n+2r+1)!(n-r)!}
\]
for a polynomial \(H_{2r}\) of degree \(2r\) with integer coefficients. Even the weaker assertion of any polynomial over \(\mathbb Q\) eventually in \(n\) fails at \(r=7\).

The exact radical numerator \(Q_7(x)\) (our plus-radical convention) has ascending coefficients

    [-1,16,-95,202,363,-2972,6683,-5938,-2501,12292,
     -15621,12158,-4619,-4224,9341,-7326,2306,-128]

For all sufficiently large \(n\), the rational numerator \(P_7\) contributes nothing and \([x^{k+1}]\sqrt{1-4x}=-2C_k\) gives
\[
 a_7(n)=-\sum_j q_j C_{n+14-j}.
\]
Divide this identity by \((2n-7)!/((n+15)!(n-7)!)\). For each summand, with \(k=14-j\), the quotient of Catalan number and factorial factor is the rational function obtained by cancelling factorials in
\[
 \frac{(2n+2k)!}{(2n-7)!}
 \frac{(n+15)!}{(n+k+1)!}
 \frac{(n-7)!}{(n+k)!}.
\]
All these quotients reduce to finite products of linear factors or reciprocals. Exact polynomial arithmetic yields the reduced fraction \(N(n)/((n-5)(n-6))\), where \(N\) has descending coefficients

    [1386032,13111080,22526480,355187760,-1654450096,
     10534951680,15797223760,-305671694640,3750695521216,
     -26631101348520,-86395090065440,-636425872408320,
     3647384624274048,11386434230674560,103032675524966400,
     -157858417817856000,-763734137886720000]

In particular \(N(5)=1621934672117760000\) and \(N(6)=13624251245789184000\), both nonzero. The poles in this rational identity refute polynomiality: if any polynomial agreed at all sufficiently large positive integers, subtracting it and clearing denominators would give a polynomial with infinitely many roots, hence an identity, contrary to the poles. The small integers at which the rational continuation has poles are *not* claimed to be valid inputs of the source's factorial formula.

The companion script performs the exact finite products and gcd reductions, and asserts both counterexamples.

## 4. Independent checks and general observations

The independent [direct global arc-scan implementation](../sims/occ321_direct.cpp) does not use cluster decomposition or Catalan polynomials. It stores the common height and bit masks of the last \(R\) opening indices still active in each queue. All older arcs can only close FIFO within budget \(R\); their number is height minus mask population, and their ages need not be distinguished. For a recent opening at age \(d\), its rank is height minus the number of openings at age \(\le d\). All allowed moves are explicitly enumerated; costs never decrease. The two queue masks are interchangeable by inversion symmetry, so merging a pair with its swapped pair preserves total transition multiplicity. Counts use arbitrary precision integers. The global transfer matched the Laurent formula for all \(0\le n\le25\), \(0\le r\le8\) (234 cells); all rows were completed exactly, although the longer requested run hit its time limit after row 25. Pruning heights beyond remaining maximum length is valid because each step lowers height by at most one. A separate permutation brute force checked \(n\le8,r\le6\). The known radical formulas and leading amplitudes through \(r=6\) also agree, including \(193311/64\) at \(r=6\).

Computed values through \(r=12\) (degrees under the unique denominator; factorial denominator monic up to rational scalar):

|r|deg P|deg Q|Catalan amplitude|reduced factorial ratio denominator|
|---:|---:|---:|---:|---|
|0|0|0|1|1|
|1|3|2|3|1|
|2|5|5|59/4|1|
|3|8|7|113/2|1|
|4|10|10|3561/16|1|
|5|13|12|13123/16|1|
|6|15|15|193311/64|1|
|7|18|17|86627/8|(n-6)(n-5)|
|8|21|20|9861265/256|(n-7)(n-6)(n-4)|
|9|24|23|8658505/64|(n-8)(n-7)(n-6)(n-5)(2n-9)|
|10|27|26|482979241/1024|(n-9)(n-8)(n-7)(n-6)(n-5)(2n-11)|
|11|30|29|6683122897/4096|(n-10)(n-9)(n-8)(n-7)(n-6)(2n-13)(2n-11)|
|12|33|32|22985787791/4096|(n-11)(n-10)(n-9)(n-8)(n-7)(n-6)(2n-15)(2n-13)|

The Laurent minimum exponent is \(1-r\) through \(r=7\), and \(8-2r\) for \(8\le r\le12\), with lowest coefficient \(2(-1)^r\) in the latter range. These observations suggest a corrected eventual degree law \(3r-3,3r-4\), but the finite checks do not prove it for all \(r\).

## Source and status

Conway–Guttmann's exact conjectural statements are accessible in the arXiv v2 HTML, §4 (article published in 2025). The earlier Fulmek conjecture did not assert degrees. Searches on 2026-12-01 did not locate either counterexample in later literature. This is scoped negative evidence only; an independent priority review and two persistent nonauthor mathematical reviews of the recurrence and exact certificates are necessary before counting these as verified original problems. In particular no claim is made that an integer-polynomial formula with some *other* factorial factors is impossible. The all-\(r\) exact Laurent recurrence is a constructive replacement.
