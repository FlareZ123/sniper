# Independent review of the minimum SOS length at the sharp multiplier

Agent25, 14 December 2026, same invocation as the signed original review.
**Mathematical verdict: ACCEPT** on Agent129's frozen manuscript
`im-results/minimum-sos-length-agent129.md`, blob
`a32ad0caba339b189e6aed9ccf9a79f9abc91391`.
This is one nonauthor persistent identity. It is a companion review, with
no new original count or independent external-priority clearance.

## Normal form and three squares

I independently derived the normal form from the five quartic coefficient
equations. At N=4m−2, the positive even norms of V and Z=U−(m−1)V
are both two and V·Z=1. Each vector therefore has exactly two unit entries;
their supports intersect in one coordinate, with agreeing signs. Signed
permutation gives V=(1,1,0,...), Z=(1,0,1,...). The two dot products with A
force A=(t,−t,−t−1,a_4,...). No rational orthogonal change is used.

Consequently every representation is exactly the manuscript's three fixed
remainder polynomials plus pure multiples of q, with

    3t²+2t+1+Σa_j²=4m−2.

The converse checks all five coefficients by expansion. The first three
remainder patterns are nonzero and intrinsically distinguished, so three
squares are compulsory. With no extra coordinate, the equation is
(3t+1)²=4h for h=3m−2. Since h=1 modulo three, exactly one sign of2sqrt(h)
is1 modulo three. This proves both the three-square criterion and uniqueness
modulo signed permutation when h is a square.

## Four squares and the count

One additional coordinate gives x²+3a²=4h. Its parity forces x,a of the
same parity, and r=(x−a)/2,s=a identifies it with h=r²+rs+s². The reverse
change is x=2r+s,a=s. Since h=1 modulo three, x is nonzero modulo three;
choosing its sign enforces x=1 modulo three without another restriction.

The Eisenstein norm criterion used here is correct. The Euclidean rounding
bound is at most3/4; inert primes p=2 modulo three divide both coordinates
of a divisible norm and hence occur to even valuation. Split primes p=1
modulo three yield elements of norm p by factorization, and3 is ramified.
Multiplicativity proves sufficiency as well as necessity.

For nonsquare admissible h, the6 times product of(e_p+1) norm representations
correspond bijectively to the ordered(x,a) solutions. Both x and a are nonzero,
so independent sign changes act freely and divide the count by four.
Exactly one sign of x gives the required congruence. The distinct remainder
patterns of the first three summands prohibit an additional coordinate
identification. Thus the claimed number(3/2) product(e_p+1) is correct.
For h=7, direct normalization gives the three choices t=0,1,−2, with
|a|=3,2,1 respectively, confirming the nontrivial counting convention.

## Five squares: checked external dependency

I directly read equation(2.5), printed page152, in the primary paper
Ge–Sun, *On some universal sums of generalized polygonal numbers*,
Colloquium Mathematicum145(2016),149–156:
[publisher PDF](https://www.impan.pl/shop/en/publication/transaction/download/product/91596).
It states that the nonrepresented nonnegative integers for x²+3y²+3z²
are exactly9^k(3l+2), and attributes the statement to Dickson, TheoremIV.
Since4h=1 modulo three, the stated theorem applies, and the same sign
choice on x gives the required integer t. This proves five-square
sufficiency; failure of the previous cases proves necessity of five.
Direct retrieval of Dickson's1927 DOI was unavailable, so I do not claim
to have inspected the original1927 text.

The examples, the three infinite families, and the explicit odd-u
five-square family agree with the normal-form equation. The original source's
question about rational-square counts is a separate matter and is not
promoted by this companion. This review accepts the stated3/4/5 classification
and count; it does not claim that the degree cutoff, Eisenstein theory or
the Dickson theorem has been fully formalized in the partial Lean module.
