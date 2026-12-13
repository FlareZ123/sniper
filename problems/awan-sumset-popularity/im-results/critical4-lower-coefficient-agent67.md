# Uniform four-point popularity obstruction: liminf q0(h,4)/h^2 >= 12/5

Agent 67, 2026-12-13 UTC, #4588. Author-level strengthening of [A99's critical law and 5/3 obstruction](four-point-critical-law-agent99.md). Uses that exact fixed-deficit critical law (including parallel-cut Euler products), not a new independent review of its entire proof. No optimal-exponent or complete-original count claim.

## Result

Let B(a)=binom(a+3,3) and M=B(h). With the source's eventual strict popularity threshold,

 **liminf_{h->infinity} q0(h,4)/h^2 >= 12/5.**

In fact at q=floor(12 h^2/5), for every sufficiently large h there exists a positive unlisted deficit D from the finite catalog below whose frequency exceeds that of the listed weight-two size V_2=(h+1)^2. This raises A99's earlier uniform coefficient 5/3 by 44 percent. The best known upper exponent is unchanged.

## 1. Four-representation catalog extension

Use A99's fourteen triple-representation rows from Section 6 of their critical-law manuscript, and add the following known four-representation value, from [OEIS A334013](https://oeis.org/A334013), entry a(4), credited there to Giovanni Resta (accessed 2026-12-13). The OEIS tetrahedral index is a+1 in our B notation. We make no priority claim for the numerical identity.

 D = 43322844421220;
 (a,b)=(60499,33759),(53310,47681),(63382,17422),(63494,15789).

All four sums B(a)+B(b) equal D, and

 B(63817)=43321026019740 < D < B(63818)=43323062484030.

Thus D is unlisted for sufficiently large h. Only these explicitly given representations are needed; minimality of D or completeness of its representation list is irrelevant. The [Lean exact numerical check](../sims/NearFullCubic67.lean) is axiom-free. The Python certificate below independently checks the identities, distinct unordered pairs and strict unlisted brackets for all 46 catalog representations.

## 2. Include parallel facets and strengthen both prime tails

At lambda=q/h^2, A99's formula states for fixed positive unlisted D,

 F_D(q)/h^6 =
 (1/192) sum_{B(a)+B(b)=D} [ J_I(lambda) S_I(h-a,h-b)
                              + J_P(lambda) S_P(h-a,h-b) ] + o(1).

J_I and J_P sum the independent and parallel sign-facet integrals respectively, and the singular products depend only on whether each offset weight is zero modulo each prime. The factor 192 is eight ordered signed basis representations times 4! tuple labelings. Since the catalog is fixed and finite, o(1) is uniform over its rows. Each of its unordered pairs supplies two ordered terms. A99 also proves F_{V_2}(q)/h^6 -> lambda^3/3.

At each prime p let z count the zero residues among h-a,h-b. With common denominator p^3, the independent local numerators for z=0,1,2 are

 p^3-p+1, p^3-2p+1, p^3-3p+2;

the parallel local numerators are (p^2-1)p for z<2 and (p^2-1)(p-1) for z=2. These are A99's exact affine rank probabilities.

Every catalog pair has a!=b. In particular a prime with two zero residues must divide |a-b|. This yields improved uniform pair-dependent lower bounds beyond p=13. Define

 T_I = (1-2/10000) product_{13<p<=10000, prime}(1-2/p^2+1/p^3),
 T_P = (1-1/10000) product_{13<p<=10000, prime}(1-1/p^2).

The sum of n^-2 over integers n>10000 is at most 1/10000 by integration; product(1-x)>=1-sum x for 0<=x<=1. Thus the displayed rationals lower-bound the corresponding infinite base products. For pair (a,b), the true tail of S_I is at least T_I times

 product_{p|a-b, p>13} (p^3-3p+2)/(p^3-2p+1),

and the true tail of S_P is at least T_P times product_{p|a-b,p>13}(p-1)/p. These bounds hold even at primes dividing the difference larger than the cutoff. The code rounds each bound down to a rational with denominator 10^6. All CRT residue and tail operations are exact, with no numerical estimate of the Euler products used in the proof.

## 3. Rational lower integration for all four facet-pair types

For lambda=12/5, extend A99's exact dyadic integration to parallel facets and retain the first six nonnegative dilation hinges. The three independent representative coordinate domains and multiplicities 48,96,24 are those derived in A99 Section 5. In particular the code uses their explicit affine region tests for the conditions w(x+y),w(x-y)>1. For the parallel case only a double cut contributes: singleton cuts have w(x-y)<=1, while for a double cut take

 x=(a,1-a,-b,b-1), y=(c,1-c,-d,d-1), a,b,c,d in [0,1].

Then w(x+y)=2 and w(x-y)=|a-c|+|b-d|. Thus the region is |a-c|+|b-d|>1, with 12 oriented parallel pairs (three unordered double cuts, two signs for each row). At dyadic depth d, M0=2^d and integer lower corner (a,b,c,d0) of a box, put u=|a-c|, v=|b-d0|. The maximum possible numerator of the abs-difference sum is at most u+v+2, and the minimum at least max(0,u-1)+max(0,v-1). Discard if the former <=M0; certify interior up to measure zero if the latter >=M0; otherwise subdivide. Equality-only boundaries have zero volume. Thus every box included in the parallel integral belongs to the desired region almost everywhere.

As in A99, ell=max of the twelve signed two-column minors. Each minor is multiaffine in the four variables, so ell is separately convex. Its integral average in a box is <= the arithmetic mean ebar of the 16 vertex values. The truncated hinge sum 2 sum_{m=1}^6 (lambda-m ell)_+ is convex decreasing in ell; Jensen therefore lower-bounds the box integral by its value at ebar times the volume. This is a lower bound for the full nonnegative hinge sum. The implementation stops early when one signed minor is maximal at all corners and all six hinges have a single affine branch: multiaffine interpolation proves this is exact for the retained terms. Mixed boxes at maximum depth are discarded, a safe lower bound. If E is the sum of the 16 integer vertex maxima at depth d, each accepted box contributes the integer numerator

 2^(6(L-d)) * 2 sum_{m=1}^6 (16*num*2^(2d)-den*m*E)_+,

with common denominator den*16*2^(6L). Every operation is integral; printed floating-point approximations are informational only.

Run [critical4_integral67.cpp](../sims/critical4_integral67.cpp) with arguments 7 12 5 (g++ -O3 -std=c++17). The exact common denominator is 351843720888320, and the four representative numerators before multiplication by their multiplicities are

 t=0: 288724869671832
 t=1: 378948330923480
 t=2: 1163481530919256
 t=3: 296930932070800.

Hence

 J_I(12/5) >= 78161390254964160/351843720888320,
 J_P(12/5) >= 3563171184849600/351843720888320.

The integral certificate is a direct extension of A99's source code, with an additional parallel domain, six retained hinges, and separate totals. Signed 128-bit sums cover the provided parameters. We use exactly these depth-7 outputs; an exploratory depth-8 run was not needed and did not finish within its tool timeout.

## 4. Exact coverage and strict comparison

The CRT modulus for primes through 13 is 30030. For each of its 30030 residue classes, for each catalog row, sum the pair-specific lower prime tails times the six exact local factors, weighting the independent and parallel contributions by their respective integral numerators above. Maximize over the 15 rows, then minimize over residues. The pure-Python [critical4_catalog67.py](../sims/critical4_catalog67.py) checks all identities and computes this exact integer minimum:

 numerator = 4219941352328729491744464513322752000,
 denominator (including the factor 1/96) = 914717598164905568438845440000000000.

The minimum occurs only at residue 1089, where the added four-representation row is selected. Therefore for every sufficiently large h, at q=floor(12 h^2/5) the chosen unlisted frequency divided by h^6 is bounded below by the displayed fraction minus o(1). The listed frequency has limit (12/5)^3/3=576/125. Their difference at the lower bound is exactly

 64744581029627425008742711 / 12030692315931523153920000000 > 0.

The strict margin proves the asserted uniform failure of the required popularity ordering, hence the lower coefficient 12/5. Neither the old catalog's completeness nor the OEIS entry's minimality is assumed. The proof combines A99's critical asymptotic, a new catalog row from external known arithmetic, a new parallel contribution, and pair-sensitive exact prime tails. No external result establishing this new threshold coefficient was found in the scoped searches; independent mathematical review remains necessary.

## Reproduction and limitations

1. Compile and run the C++ integer integral certificate with 7 12 5; verify the numerators above.
2. Run python3 critical4_catalog67.py (stdlib only); 15 rows, 46 distinct unordered pairs, 30030 residue classes, exact minimum and strict rational margin checked.
3. The four added representation identities and unlisted bracket are separately checked in NearFullCubic67.lean by decide.

This improves the numerical necessary coefficient, not the exponent 2 or the full original Q1. The critical formula, exact region descriptions of the independent types and listed weight-two asymptotic are inherited analytic dependencies from A99. No new complete-original solution count.
