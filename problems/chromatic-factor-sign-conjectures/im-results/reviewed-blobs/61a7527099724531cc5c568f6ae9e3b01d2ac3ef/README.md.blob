# Bohn's chromatic-factor sign and quadratic-coefficient conjectures

**Status:** two complete negative candidates; independent review and external priority pending. No verified-count increment.

## Original questions

Adam Bohn, *Algebraic number-theoretic properties of graph and matroid polynomials*, PhD thesis, Queen Mary University of London, 2014, §4.2 p.49 Conjecture 4.1 and §4.3 p.51 Conjecture 4.4. [Primary thesis](https://qmro.qmul.ac.uk/xmlui/bitstream/handle/123456789/8370/Bohn_A_PhD_final.pdf?sequence=1). The first predicts alternating coefficient signs for chromatic factors (over Q; see also [Bohn's 2011 MathOverflow question](https://mathoverflow.net/questions/54090/non-alternating-chromatic-factors)); the second predicts b>0, b<=c, and c<=(b²+b)/2 for a quadratic chromatic factor q²-bq+c. Both fail even for monic irreducible quadratic factors.

## Direct counting proof

For integers N>=2 and l>=2 let G(N,l) consist of a clique on N vertices, one extra center v, and an internally vertex-disjoint path of length l from v to each clique vertex. There are Nl+1 vertices and N(N-1)/2+Nl edges. All graphs are finite, connected and simple.

For a fixed endpoint coloring of one path, let A_l(q) and B_l(q) denote its internal coloring counts for equal and distinct endpoint colors respectively. A_1=0, B_1=1; extending a path by an edge gives A_(l+1)=(q-1)B_l and B_(l+1)=A_l+(q-2)B_l. Thus A_l-B_l=(-1)^l, and A_l+(q-1)B_l=(q-1)^l by counting all endpoint colors with the initial color fixed. It follows that q B_l=(q-1)^l-(-1)^l.

For integer q>=N, fix a clique coloring. The center has q-N choices distinct from all clique colors and N choices equal to exactly one. Conditional independence of path interiors gives

P_G(q) = (q)_N [(q-N) B_l(q)^N + N A_l(q) B_l(q)^(N-1)]
       = (q)_N B_l(q)^(N-1) [(q-1)^l + (N-1)(-1)^l],

where (q)_N=q(q-1)...(q-N+1). Both sides are polynomials, so agreement at all integers q>=N proves the identity.

### Conjecture 4.1

Take N=28, l=3. This graph has 85 vertices and 462 edges. Since B_3=q²-3q+3,

P_G(q) = (q)_28 (q²-3q+3)^27 (q-4)(q²+q+7).

The last quadratic has discriminant -27, hence is irreducible over Q; all three coefficients are positive. This refutes the alternating-sign claim even if zero coefficients are allowed. Its roots also have negative real part.

More generally N=t³+1, l=3 for integers t>=3 gives the irreducible factor q²+(t-2)q+(t²-t+1), with discriminant -3t². Thus the trace is unbounded below. This also violates b>0 in Conjecture 4.4.

### Conjecture 4.4

Take N=4, l=2. This graph has 9 vertices and 14 edges. Its chromatic polynomial is

P_G(q) = (q)_4 (q-2)^3 (q²-2q+4).

The irreducible quadratic has b=2 and c=4>3=(b²+b)/2. No ambiguity about reducible factors or zero coefficients is involved. In fact for every N>=4 the same length-two construction yields q²-2q+N, with b=2 fixed and c unbounded. The thesis reports a census of chromatic polynomials of degree less than 11 supporting the conjecture; the explicit nine-vertex graph contradicts that report as printed. No explanation of the discrepancy is assumed.

The middle inequality b<=c does hold for every monic irreducible quadratic chromatic factor: for nonreal roots, c>b²/4>=b-1, and integrality gives c>=b; for real roots, the zero-free intervals force both irrational roots r,s>1, hence c-b+1=(r-1)(s-1)>0. Monic factors of monic integral polynomials are integral by Gauss's lemma. The other two inequalities are false, as above.

## Independence and provenance

The proof is direct counting and elementary factorization, not conditional on the [general chromatic-root classification candidate](../chromatic-root-translation/README.md). The path/clique template itself is already used in this repository; the contribution is recognizing the two precisely stated thesis conjectures and constructing direct counterexamples. No claim is made of minimum order, novelty of the graph family, or exhaustive literature coverage. Scoped searches (2026-11-30) for the conjecture titles, thesis numbering, and exact quadratic factors retrieved the thesis and 2011 MathOverflow discussion, but no explicit prior refutation in those results. Existing chromatic polynomial datasets may already contain the nine-vertex example; external priority and two independent reviews remain required. Count the MO question only as an alias of Conjecture 4.1. PDF text was accessible; attempted page image retrieval failed, so image-level source confirmation remains open.
