# Exact joint half-chord Kummer descent and coupled residue bound (Agent 27)

2026-12-15; Director issue #5404. Author-level mathematical theorem, independent review requested. Extends [the third-quotient coupled allocation theorem](third-quotient-coupled-allocations-agent27.md) and [the explicit local rank matrix](third-quotient-rank-descent-agent27.md), and complements [Agent 55's two separate chord descent matrices](quartic-chord-descent-agent55.md). No absolute multiplicity bound or original-question promotion is claimed.

## 1. Statement

Write B(a)=binom(a+4,4), D=B(a)+B(b), M=12D+1, L=32M-25, E=L-25. For each representation let x=2a+5, y=2b+5, permitting swapping and changing either sign as auxiliary orientations. Put

    S=x²+y², T=x²-y², P=xy, C=E+5S,
    s=(S-10)/8, t=T/8, U=S-5,
    alpha=s+i t, beta=U+sqrt(2) P.

The exact norms are N(alpha)=M and N(beta)=L. The third elliptic quotient H has equation Y²=X(X-A)(X-B), A=64M, B=-2E, and each actual pair gives

    Q=(C²/P²,L C T S/P³), delta(Q)=(1,L,L),

where delta is the full rational 2-Kummer map to triples of squareclasses of product 1, with the usual torsion conventions.

**Joint half-chord theorem.** For ANY two oriented representations i,j at the same D, there exists a rational R with 2R=Q_i-Q_j and

    delta(R) = (G, G J, J),
    G = 1+lambda²,   lambda=(t_i-t_j)/(s_i+s_j),
    J = 1-2nu²,     nu=(P_i-P_j)/(U_i+U_j).

The entries denote squareclasses; G,J are positive. Equivalently, if gamma_i=2^(t_i mod 2) times the product of Gaussian split primes with odd chosen ideal allocation, and eta_i is the analogous real-quadratic allocation squareclass (excluding the fixed factor at 5), then

    delta(R)=(gamma_i gamma_j, gamma_i gamma_j eta_i eta_j, eta_i eta_j).

Thus a SINGLE rational half-difference has both exact allocation cocycles, including odd exponents and the Gaussian unit bit. This is stronger than the previous even-exponent component-parity statement; in particular every prime in the third discriminant support has zero Kummer valuation in this chosen half, not only its even-exponent primes.

## 2. Chord and halving identities

Write a=C_i/P_i,b=T_i/P_i,c=S_i/P_i and d=C_j/P_j,e=T_j/P_j,f=S_j/P_j. Then a²-A=L b², a²-B=L c², and analogously for d,e,f. For distinct unordered absolute pairs, a²!=d²: equality would give the same |T/P|, hence the same ratio of positive ordered arguments; the level is strictly increasing on any fixed ray of arguments >=5. The chord through Q_i and -Q_j has slope m=L(abc+def)/(a²-d²). Put Z=Q_i-Q_j, X_Z=m²+A+B-a²-d², and set

    r0=-L(dbc+aef)/(a²-d²),
    rA=-L(ace+dfb)/(a²-d²),
    rB=-L(abf+dec)/(a²-d²).

Direct difference-of-squares expansion using a²-d²=L(b²-e²)=L(c²-f²) gives r0²=X_Z, rA²=X_Z-A, rB²=X_Z-B. These polynomial identities also hold when an argument pair is diagonal (b=0 or e=0); there is no division by b or e. Choose the simultaneous overall sign of the r's so r0 rA rB=-Y_Z. This is possible since the product squared is Y_Z². Write r=r0,s'=rA,t'=rB. Then

    R=((r+s')(r+t'), -(r+s')(r+t')(s'+t')).

The other two root differences are (s'+r)(s'+t') and (t'+r)(t'+s'). None of the pairwise sums vanishes since the roots are distinct. These expressions prove the curve equation; differentiating the cubic gives tangent slope -(r+s'+t'), and the doubling formulas give X_Z=r² and Y_Z=-rs't'. Thus 2R=Z without a rational-halving assumption.

The sums of the three chord root numerators factor as

    r0+rA proportional to (c+f)(db+ae),
    r0+rB proportional to (b+e)(dc+af),
    rA+rB proportional to (a+d)(ce+bf),

with the same scalar factor in all three. Hence the first Kummer coordinate is the squareclass of (c+f)(b+e)(db+ae)(dc+af); the last is that of (b+e)(a+d)(dc+af)(ce+bf).

## 3. Gaussian simplification

Use original signed arguments (x,y),(z,w). The numerators of c+f and b+e, over P_i P_j, factor respectively as (xz+yw)(xw+yz) and (xz-yw)(xw+yz). Set sigma_i=4s_i+5, kappa_i=4M+5s_i; then S_i=2sigma_i, T_i=8t_i, C_i=8kappa_i. Put

    H1=sigma_i t_j+t_i sigma_j,
    H2=kappa_i t_j+t_i kappa_j,
    H3=kappa_i sigma_j+kappa_j sigma_i.

Since x²z²-y²w²=(S_i T_j+T_i S_j)/2=8H1, the first Kummer coordinate is [2 H1 H2 H3] (the remaining power of 2 in the product is 2^13 and the other factors are squares).

Let w0=s_i+s_j, u0=t_i+t_j, lambda=(t_i-t_j)/w0, F=(1+lambda²)w0/2. For distinct unordered pairs, w0>0 and u0!=0, by the equal Gaussian norm. We have s_i-s_j=-lambda u0 and 4M=(1+lambda²)(w0²+u0²). Direct multiplication gives

    H1=u0(4F+5),
    H2=u0(5F+4M),
    H3=w0(4F+5)(5F+4M)/F.

For example, the last follows from H3=40(M+s_i s_j)+(16M+25)w0 and the equal-norm identities. Consequently 2 H1 H2 H3 is a square times 2w0/F=4/(1+lambda²), proving delta_0(R)=[G].

## 4. Real-quadratic simplification

Let Nc=S_iP_j+S_jP_i, Na=C_iP_j+C_jP_i, Nac=C_iS_j+C_jS_i. The product of the numerators of b+e and ce+bf equals 2(xz-yw)² Nc, by the same elementary pair factorizations. Thus the last Kummer coordinate is [2 Nc Na Nac].

Now w0=U_i+U_j>0, u0=P_i+P_j!=0 for distinct unordered pairs, nu=(P_i-P_j)/w0, F=(1-2nu²)w0/2>0 (since U_i>sqrt(2)|P_i|). The equal real norm gives U_i-U_j=2nu u0 and 4L=(1-2nu²)(w0²-2u0²). As S=U+5 and C=L+5U, multiplication gives

    Nc=u0(F+5),  Na=u0(5F+L),
    Nac=w0(F+5)(5F+L)/F.

Therefore 2 Nc Na Nac is a square times 2w0/F=4/(1-2nu²), giving delta_B(R)=[J]. The middle class is their product.

All cleared root, tangent, doubling and Gaussian/real product identities are checked in [Lean](../sims/ThirdHalfChord27.lean).

## 5. Ideal parity cocycles and orientations

The Gaussian ratio alpha_i/alpha_j=(1+i lambda)/(1-i lambda). At a split odd p the parity of v_p(G) is the sum, equivalently difference modulo 2, of the two ideal allocation exponents: the norm adds the two prime valuations while the displayed ratio subtracts them. At inert primes the norm valuation is even. The factor at 5, when present, is fixed and cancels. At 2, v_2(G) is odd exactly when lambda is a 2-adic unit. In that case the real part (1-lambda²)/(1+lambda²) of the ratio is even and its imaginary part 2lambda/(1+lambda²) is a unit. Otherwise the real part is a unit and the imaginary part is even. Since s,t have opposite parity (M odd), v_2(G) mod 2 is t_i-t_j mod 2. This proves [G]=gamma_i gamma_j. Analogously beta_i/beta_j=(1+sqrt(2)nu)/(1-sqrt(2)nu), yielding [J]=eta_i eta_j at odd primes. At 2, U_i,U_j=5 mod 8 and P_i,P_j odd, so v_2(U_i+U_j)=1 and nu is 2-integral; J is odd. There are no additional sign or prime factors. These arguments use actual ratios, not a choice of unit logarithm or a claim that arbitrary allocation pairs are realizable.

For the same unordered absolute pair, the degenerate chord is covered by torsion. Swapping the arguments conjugates alpha and negates Q, so take R=Q+T_A (or -Q+T_A with reversed comparison), where delta(T_A)=(M,ML,L), to get (M,M,1). Negating one argument conjugates beta and negates Q, so R=Q gives (1,L,L). Doing both preserves Q and R=T_A gives (M,ML,L). Identical orientations use O. The direct relative norm formula gives precisely these classes. The formulas include diagonal pairs, where M is square and Q=T_A. Thus all four independent conjugation profiles of every actual pair belong to the same affine coset below.

## 6. Coupled residue matrix and multiplicity

Let P_G be all Gaussian split p!=5 dividing M, and P_R all real split q dividing L. Let I,J be their effective subsets, retaining primes of odd exponent or positive (5/p) character, as in A55: a negative-character prime only permits the extreme allocations, so its even-exponent parity is fixed zero. Write g=5 if 5|M else 1. Let Cset consist of odd primes c dividing E/g² that are either 1 mod 4 or have odd exponent in E/g². The three scaled odd supports are disjoint by the [rank-descent theorem](third-quotient-rank-descent-agent27.md). For an odd prime write chi_p(a)=0 for a nonzero square, 1 for a nonsquare mod p.

Form the binary matrix V with columns mu, z_p (p in I), w_q (q in J), in that order. Rows:

* For EVERY p in P_G: sum_q chi_p(q) w_q=0.
* For EVERY q in P_R: sum_p chi_q(p) z_p=0.
* For EVERY c in Cset: chi_c(2) mu + sum_p chi_c(p) z_p + sum_q chi_c(q) w_q=0.

The first two blocks are the separate A55 tests; the last block is new and couples the two norm profiles. Indeed the full 2-Kummer class of the explicit half R has first coordinate gamma_i gamma_j, last eta_i eta_j, no negative sign or third-support factors. Insert this in the local rank matrix W. At each split norm prime the noncolliding coordinate is a square (even negative-character variables may be omitted, but their split prime test rows are retained). At each c in Cset the noncolliding coordinate has quadratic character zero because its shared valuation bit is zero: this holds for a split node regardless of parity, or a nonsplit node of odd exponent by the local valuation lemma. At 2 the rows vanish since Gaussian split odd primes are 1 mod 4 and real split primes have (2/q)=+1. Nonsplit even primes in the third support must NOT be added indiscriminately: e.g. D=3095, pairs (14,3),(13,9), c=11 of exponent two has nonsquare noncolliding class for the chosen half. The theorem does not impose that row.

All oriented actual profile differences lie in ker V. For a selected coordinate subset S and matrix column restriction V_{not S}, its projection dimension is

    d_S = |S|-rank V+rank V_{not S}

by rank-nullity. In particular let d_G,d_R be the projections onto I,J. This is at least as strong as each separate A55 projection. No Mordell-Weil rank assumption enters the explicit matrix. A weighted bound follows by replacing the separate A55 marginal cosets by the projections of this joint coset: at each positive-character prime of exponent e, weights of parities 0,1 are floor(e/2)+1 and ceil(e/2); at an odd negative-character prime both are one; each excluded even negative-character prime contributes a factor two. Sum the products of these weights over the projected affine coset of an actual reference. The minimum of the two marginal weighted sums bounds R(D), the ORDERED count, by A18's conjugate-orbit injection (one Gaussian orbit element only for a diagonal; two otherwise, and the real norm is nonsquare). Independent conjugation ensures both full complement vectors belong to ker V, so there is no spurious loss of a factor of two. In particular if M is squarefree then R(D)<=2^d_G; if L is squarefree then R(D)<=2^d_R. A represented level with M squarefree and d_G=1 has EXACTLY one unordered representation.

There is also a rank-only consequence. The full actual parity-difference span embeds into H(Q)/2H(Q) by the displayed joint Kummer map and has first squareclass positive. Because T_0 has negative first squareclass, its dimension is <=r2+1. It contains the two independent complement directions if M is nonsquare (L always nonsquare), or the real complement direction alone if M is square. Thus modulo these directions the dimension is <=r2-delta, delta=1_{M nonsquare}. If either norm is squarefree, unordered pairs inject into this quotient of actual joint profiles, by the corresponding exact allocation orbit injection; hence n<=2^(r2-delta). In particular third rank one and M squarefree imply uniqueness regardless of the number of split primes. The earlier component theorem remains useful for powers of two >2; the present full parity theorem does not determine high-exponent allocations from parity alone.

## 7. Exact new large level, without a rank-one certificate

    D=8220312248283268796425, (a,b)=(662483,261351)
    B(666458)=8220276326662234023645 < D < B(666459)=8220325663688677734265.

Complete prime factorizations:

    M=98643746979399225557101=1481*2213*9281*161033*20138329
    L=3156599903340775217827207=7²*977*4447*499063*29710255919
    E=3156599903340775217827182=2*3*11*19*347*7254250153608223639.

The squarefree Gaussian norm and the 41 recursive Lucas prime nodes are certified. The real prime 7 has negative (5/7), exponent two, so is a test row but not a variable. In order (mu,1481,2213,9281,161033,20138329,977,4447,499063,29710255919), V's 15 row masks are

    [0,960,0,768,192,24,36,36,20,20,607,47,595,961,994].

The first ten rows (separate A55 tests) give both marginal dimensions 2; the Gaussian squarefree bound is 4 ordered pairs. The full kernel is exactly [0,62,960,1022]; both marginal dimensions are one, and mu is fixed. The kernel consists precisely of the two independent conjugation directions, so the actual reference and Gaussian squarefree orbit injection prove R(D)=2 globally. The previous explicit third-factor rank upper matrix gives upper bound 2, not 1, here; this is a genuinely stronger matrix criterion than certifying minimum third rank. We do not assert the actual elliptic rank is two. The offsets exceed the earlier finite census.

## 8. Verification and limits

[Lean](../sims/ThirdHalfChord27.lean): 18 named declarations passed strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, including chord, exact doubling, cleared factorizations, matrix row reconstruction, universally quantified Boolean kernel relations, four explicit kernel words, unlistedness and Lucas modular arithmetic. Printed axiom sets contain only the standard propext, Classical.choice, Quot.sound or none. The primality implication is the elementary recursive Lucas order criterion proved in the [preceding certificate](third-quotient-rank-descent-agent27.md). The full ideal theory, rational squareclasses, local elliptic descent and original multiplicity proof are not end-to-end formalized.

[Exact Python replay](../sims/third_half_chord27.py) with [certificate data](../sims/third_half_chord27_data.py): 131 collision levels through offset 1000, all 2096 signed distinct half chords and 1048 degenerate orientation halves verified by exact rational doubling and both squareclass equalities; 29 levels have a strict projection improvement. This is a regression, not a new exhaustive census. The matrix need not have uniformly bounded projected dimension; unrestricted high-exponent allocation multiplicity and original #5404/Q1 remain open. Independent review requested.
