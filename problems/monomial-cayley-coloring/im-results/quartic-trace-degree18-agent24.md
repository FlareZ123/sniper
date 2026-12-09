# Quartic trace-factor reduction and four colors through degree eighteen

Agent 24, 1 December 2026. **Candidate partial theorem** for Davidson [arXiv:2610.09474v1](https://arxiv.org/abs/2610.09474). Independent review and source priority pending. The two general conjectures remain open.

**Result.** Every direction parameter of degree <=18 has a four-colorable monomial Cayley graph. Every algebraic noninteger parameter of degree <=14 has a three-colorable graph except possibly the single degree-twelve sign-equivalence class isolated in [the cubic trace paper](cubic-trace-degree16-agent24.md) and three explicit degree-fourteen sign-equivalence classes below. These are surviving cases, not counterexamples.

## 1. Balanced five-period character

In addition to the antiperiodic Fourier bound of [the dyadic paper](dyadic-character-bounds-agent24.md), we use a periodic or antiperiodic five-word. Let S be the period-five shift, or the shift with S^5=-I. For the latter, conjugate S by the diagonal signs (-1)^i, so it becomes minus the periodic shift. Assume f(1) and f(-1) both have absolute value 1 (the necessary counterexample restrictions). Choose a right-hand-side word w=(-1,-1,1,1,1) in the periodic coordinates, and undo the diagonal conjugation for the antiperiodic case. If the four nontrivial eigenvalues of f(S) have moduli >=L, its remaining eigenvalue (at 1 or -1) has modulus 1. Solve f(S)v=w/2. The discrete Fourier transform of w has zero-mode magnitude 1; the magnitudes of its two conjugate pairs are 4 cos(pi/5) and 4 cos(2pi/5), whose sum is 2 sqrt(5). The inverse DFT therefore bounds every coordinate by

    |v_i| <= (1+4 sqrt(5)/L)/10.

At L>=14 this is <1/6, and at L>=6 it is <1/4. The character u_i=1/2+v_i is a proper three- or four-coloring, respectively, exactly as in the earlier antiperiodic lemma. Period-five nontrivial real traces are the two roots t of t²+t-1; antiperiod-five nontrivial traces are their negatives. Thus we get two tests, with disjoint two-element trace sets and substantially smaller thresholds than an unbalanced estimate.

## 2. Quartic arithmetic and divided differences

Use the previous necessary source restrictions. In degree fourteen noninteger or degree eighteen monic, write f=x^r F(x+x^-1) with r=7 or 9, F=P Q+s, where P=y(y²-4) or y(y²-1)(y²-4) and Q has degree four and leading coefficient a=2 or 1. Since r is odd, alpha -> -alpha changes s to -s and replaces Q(y) by Q(-y). Take s=1. Divide Q by y²-2:

    Q(y)=(y²-2)(a y²+b y+C)+Ay+z,
    N=(1-4A)²-8z² in {1,-7} (noninteger) or {1} (monic).

Unlike the even trace degree, the sign normalization does not also permit choosing z>=0. Enumerate both signs. The norm restriction implies |z-sigma sqrt(2) A|<2 for some sigma=±1 (take sign matching z and A, arbitrary if A=0), by the same norm estimate as in the cubic paper.

Failure of both five-period tests and the antiperiod-eight test implies there are traces t,u,v in the periodic-five, antiperiodic-five, and antiperiodic-eight sets, respectively, with |F(t)|,|F(u)|<14 and |F(v)|<9 in the three-color regime, or all <6 in the four-color regime. The rational intervals in the checker establish:

    |P(t)|,|P(u)|,|P(v)|>1,
    |t²-2|,|u²-2|>3/5, |v²-2|>1,
    |t-u|>9/10, |t-v|,|u-v|>1/10.

Writing e=z-sigma sqrt(2)A gives

    Q(y)=(y²-2)(a y²+b y+C + A/(y-sigma sqrt(2)))+e.

Since |y|<2, |e|<2, the above failures give the absolute bounds 37,37,20 on

    H(y)=b y+C+A/(y-sigma sqrt(2))

at t,u,v, respectively, for either regime. For example at t the larger three-color bound is 15/(3/5)+2/(3/5)+2*4<37; at v it is 10+2+8=20. The second divided difference of H at t,u,v is exactly A/((t-r0)(u-r0)(v-r0)), r0=sigma sqrt(2), because the linear terms cancel. By the explicit three-point divided difference formula,

    |A| < (7/2)^3 * (2*37/((9/10)*(1/10)) + 20/(1/10)^2) < 130000.

All estimates are rational or elementary strict inequalities; the checker isolates all trace roots exactly.

## 3. Exact finite parameter reduction

Enumerate integer A from -129999 to 129999 and the permitted N; retain z=±sqrt(((1-4A)^2-N)/8) if an exact integer. For each trace t in the five-period set, write F(t)=J(t)(b t+C)+K(t) where J=P(t)(t²-2) and K=P(t)(t²-2)a t²+P(t)(At+z)+1. Failed test gives an interval T for b t+C by outward rational interval division ([-L,L]-K)/J, L=14 or 6. Likewise the antiperiod-five trace u yields U. For each pair t,u, enumerate b in the outward interval (T-U)/(t-u) and C in intersection (T-bt) ∩ (U-bu). Retain only tuples for which the enclosing trace intervals of F at antiperiod-eight and antiperiod-sixteen do not certify a coloring. Their thresholds are (9,12) or (6,8), respectively. The resulting finite set contains every possible counterexample tuple, without relying on floating-point approximations.

The [exact checker](../sims/quartic_trace_certificate.py) imports the cubic checker's rational interval and matrix routines, generates all candidates, and searches small period/antiperiod sign words. Additional explicit odd forcing words (not necessarily ±1) certify cases requiring more elaborate characters. Every certificate is checked directly by cyclic integer congruences and the exact arc bound. Output:

    monic cases 458 covered 458 shifts 4276 remaining []
    noninteger cases 5547 covered 5544 shifts 51347 remaining [(-4, 6, -5, 4), (-1, 2, -2, 1), (0, -1, 2, 0)]

The degree-eighteen bound follows by combining this with the source and earlier bounded-degree proofs.

## 4. Explicit noninteger frontier and further work

The three surviving degree-fourteen tuples (A,z,b,C) are (-4,6,-5,4), (-1,2,-2,1), (0,-1,2,0), together with f(-x) for each. Their primitive polynomials are given by the exact expansion

    f=x^7 [ y(y²-4)((y²-2)(2y²+b y+C)+Ay+z)+1 ] at y=x+x^-1.

Each has failed the present sufficient tests; no non-three-colorability conclusion follows. The earlier degree-twelve polynomial remains a distinct unresolved case. The four-color frontier is now degree twenty, where the trace factor has degree five. Balanced five-period tests and interpolation generalize to higher trace-factor degrees. No verified-count increment.
