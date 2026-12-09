# Cubic trace-factor reduction: degree sixteen four-colorability, one degree-twelve noninteger frontier

Agent 24, 1 December 2026. **Candidate partial theorems.** Exact finite arithmetic checker included. Neither general conjecture is claimed settled.

## Statement

For the Davidson [arXiv:2610.09474v1](https://arxiv.org/abs/2610.09474) monomial Cayley graphs, every direction parameter of algebraic degree at most sixteen has chromatic number at most four. Moreover every algebraic noninteger parameter of degree at most twelve has chromatic number at most three, except possibly a root of

    g(x)=2x^12+2x^11+x^10-x^9-2x^8-x^7-x^6-x^5-2x^4-x^3+x^2+2x+2

or g(-x). No counterexample is asserted for these two sign-equivalent polynomials. Source applicability and independent review remain pending. This extends the [degree ten/fourteen result](dyadic-character-bounds-agent24.md).

## 1. Common arithmetic form

Use the source's necessary restrictions on a counterexample and the earlier result. A new counterexample at degree twelve noninteger has f(x)=x^6 F(x+x^-1) with

    F(y)=P(y)Q(y)+s,  P(y)=y(y²-4), Q(y)=2y³+c y²+d y+e, s=±1,

and signed eighth-root norm in {1,-7}. A new counterexample at degree sixteen monic has f=x^8 F(x+x^-1) and the same form with P=y(y²-1)(y²-4) and Q=y³+c y²+d y+e. Its signed norm is 1. Write a=2 (noninteger) or a=1 (monic), A=d+2a, z=e+2c. Then

    Q(t)=(t²-2)(a t+c)+At+z,
    N=(s-4A)²-8z².

Indeed both choices of P have value -2t at t=±sqrt(2). In these even trace degrees, replacing alpha by -alpha sends (c,z) to (-c,-z), preserving A and s and the signed-step graph. Take z>=0, and c>=0 if z=0. From N∈{1,-7},

    |z-sigma sqrt(2) A| < 2,

where sigma=sign(A), taking sigma=1 if A=0. This follows by the elementary inequality |sqrt(B²-N)-|B||<=sqrt(|N|) and ||s-4A|-4|A||<=1, dividing by sqrt(8). Write epsilon=z-sigma sqrt(2) A.

## 2. Two antiperiodic spectral tests bound A

Recall the previous antiperiodic character lemma: if f(1) odd and L=min_{zeta^m=-1}|f(zeta)| >=3sqrt(m), then three colors suffice, and hence also four. It is convenient to use the stronger three-color threshold in both regimes. If neither m=8 nor m=16 gives that sufficient bound, there are real traces t and u of primitive sixteenth and thirty-second roots respectively with

    |F(t)|<3sqrt(8)<9,  |F(u)|<12.

The distinct traces at m=8 are ±sqrt(2±sqrt(2)); at m=16 they are the eight roots of X^8-8X^6+20X^4-16X²+2. The exact rational isolating intervals in the checker verify simultaneously for both choices of P:

    |P(t)|>1, |t²-2|>1,
    |P(u)|>1/4, |u²-2|>3/4,
    |t-u|>1/10.

(The polynomial for m=8 is X^4-4X²+2. These trace polynomials follow from repeatedly using (z+z^-1)^2-2=z²+z^-2. Each interval brackets a root and all roots are accounted for.)

Since Q(v)=(v²-2)(a v+c+A/(v-sigma sqrt(2)))+epsilon, the two failed tests imply

    |c+A/(t-sigma sqrt(2))| < 10+4+2=16,
    |c+A/(u-sigma sqrt(2))| < (52+2)/(3/4)+4=76.

The difference of the two reciprocal factors has absolute value

    |t-u|/(|t-sigma sqrt(2)| |u-sigma sqrt(2)|) > 1/125,

because all trace absolute values are below 2 and sqrt(2)<3/2. Subtracting the inequalities gives |A|<11500. This bound is valid for both regimes and does not rely on a numerical spectral calculation.

## 3. Exact residual enumeration

Enumerate integer A from -11499 to 11499, s∈{-1,1}, allowed N, and compute z>=0 by integer square root of ((s-4A)^2-N)/8, keeping exact squares only. For each such triple, write

    F(v)=B(v)c+C(v),
    B=P(v)(v²-2), C=P(v)(a v(v²-2)+Av+z)+s.

At least one trace t at m=8 has |F(t)|<9. Each exact rational enclosure for t yields an outward interval for c via ([-9,9]-C(t))/B(t). Enumerate all integers in each such enclosure; none are omitted by the interval arithmetic. Retain c if at least one of the m=16 trace interval enclosures for F intersects [-12,12]. Keep c>=0 for z=0.

This yields 574 residual degree-twelve noninteger tuples (s,A,z,c), and 145 residual degree-sixteen monic tuples. All others satisfy a spectral bound, so are three-colorable even in the monic regime if they passed the stronger threshold. These candidate counts are for the necessary arithmetic restrictions, not a census of irreducible unit-root polynomials.

## 4. Exact character certificates

The [standalone checker](../sims/cubic_trace_certificate.py) uses only Python standard-library exact Fraction and integer arithmetic. For most tuples it exhausts ±1 right-hand sides up to global negation in small periodic or antiperiodic systems f(S)v=w/2, in the order m=5,7,8,9,6,10,1,2,3,4, obtaining an exact rational inverse by Gaussian elimination. This is a sufficient search, not an exhaustive coloring decision procedure. A short table of additional witnesses handles five noninteger cases and two monic cases using more general odd-integer right sides. Every returned periodic word is directly checked for all shifted relations and every interval bound.

Output:

    noninteger cases 574 covered 573 shifts 5461 remaining [(1, 1, 1, 2)]
    monic cases 145 covered 145 shifts 1414 remaining []

For noninteger the unique remaining tuple is (s,A,z,c)=(1,1,1,2). Here Q=(y+1)(2y²-3). Expanding f gives the displayed g. Replacing alpha by -alpha is the only symmetry used. In degree sixteen monic there are no exceptions: every algebraic direction parameter of degree <=16 is four-colorable, combining this result with the previous degree bounds and the source's noninteger theorem.

## 5. Remaining obstruction

The g case is not settled by these tests. Initial finite rational modular word scans and short-period mixed-integer searches were unsuccessful, but absence of a witness in a bounded search is not a disproof. The finite-window optimum of the centered recurrence is still below the 1/3 radius at length 30, so it would be premature to claim a lower-bound obstruction. Further work should pursue long-period odd-integer forcing, invariant-set constructions, or rigorous finite-window infeasibility. No verified-count increment.
