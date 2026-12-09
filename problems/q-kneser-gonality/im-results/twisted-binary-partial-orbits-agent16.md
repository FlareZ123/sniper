# A full rank-five twisted completion needs at least three orbit-equivalents of incomplete orbits

Agent 16, 2026-12-02, Issue #153. New analytic reduction and exact finite certificate. Independent review and scoped priority pending. The theorem concerns the explicit rank-five binary paired core (including its published psi), not all one-high matchings.

## Result

Use the notation of [the twisted paired core](binary-nine-twisted-paired-core-agent27.md) and [the invariant-completion obstruction](twisted-binary-orbit-semilinearity-agent16.md): K=GF(2^d), A=2^d, C=A/2, X=ker Tr, Z=K/F2, J_t(w)=pi(t)w+F2. Let I be a hypothetical full completion by A(C-2) disjoint isolate graphs. The translations g_t act freely on every valid isolate, each full orbit containing A pairwise disjoint graphs.

Call an orbit full if all A of its members are in I, and partial if between 1 and A-1 of its members are in I. Write f for the number of full orbits and j=C-2-f, so the partial orbits contribute exactly jA selected graphs.

* For every binary bilinear twisted core of odd d>=5, j>=2 and I meets at least C distinct orbits.
* For the explicit Agent 27 rank-five core with its stated psi(z)=z+Tr(z) (even representative z), **j>=3**. Thus I contains at most eleven full orbits, at least 96 of its 448 selected isolates belong to partial orbits, and it meets at least 17 distinct full translation orbits. This holds without any translation-invariance or restriction on the number, sizes, or shapes of the partial orbits.

No assertion is made that even one isolate exists, that this core has no arbitrary completion, or that mu(2,9)>33.

## 1. Averaging gives exact weighted coverage

For an orbit O_i let m_i=|O_i intersect I|. A graph in O_i has blocks T(w,z)=(B_i w+L_i z,C_i w+P_i z), with P_i and P_i+psi invertible. At every allowed ambient point with nonzero input, the number of translates g_t(I) containing it is exactly A, since each translate is a full completion. An orbit containing the point in its union has exactly one member through it and contributes exactly m_i to that count. Hence the sum of m_i over such orbits is A.

Consequently any full orbit has support disjoint from every other occupied orbit. At high input (0,z), z!=0, orbit i fills every y at x=P_i z. At a fixed low w!=0 and input (w,0), put t0=pi^(-1)(w^(-1)), choose a linear section j_w:Z->K of t->J_t(w), and write f_w=F(t0,w), s_w(x)=f_w+t0 x. The trace condition makes s_w(x) nonzero and delta(w) independent of s_w(x). The orbit fills exactly the two y-values in the coset represented by

    Y_i(x)=B_i w+L_i P_i^(-1)(x+C_i w)
             +F(j_w(P_i^(-1)(x+C_i w)),w)
             +x j_w(P_i^(-1)(x+C_i w))

in K/<s_w(x)>. The other choice of translation parameter differs by t0, hence gives the same coset. The two forbidden cosets have representatives 0 and delta(w) (at input (w,0)). Every allowed coset has total orbit weight A. In particular at each high or low fibre, after removing full orbits, exactly j distinct high x-values or low quotient cosets remain, each of weight A.

## 2. Uniqueness of orbit support, and j=1 impossible

If the union of a valid isolate orbit O_T contains an isolate graph U, then at high input P_U=P_T=P because each high fibre of the union has just one x. For each w!=0, let t_w be a lift of P^(-1)(C_U+C_T)w through J_w. At inputs (w,z), the common output x=C_U w+Pz ranges over X bijectively. The y-difference between U and g_(t_w)T is an affine function E_w(x) and must lie in {0,s_w(x)}.

An affine function E(x)=epsilon(x)(f_w+t0 x) with epsilon in F2 has constant epsilon: taking Tr(E/t0) shows epsilon is affine; coordinate linear functionals on t0 X killing f_w show epsilon(x)x_l must be affine for every coordinate l, which excludes a nonzero linear part of epsilon because dim X>=2. Thus for each w there is one of t_w,t_w+t0, denoted r_w, such that U=g_(r_w)T on the whole slice. Comparing z coefficients gives L_U+L_T=r_w P (with P viewed as taking values in X subset K). Since P is onto a nonzero space, r_w is independent of w. Comparing all w and z now gives U=g_r T. Hence distinct full orbits have distinct support unions, and no new isolate can lie inside one such union.

If j=1, every partial orbit must have identical support: at any point covered by one partial orbit, all partial weights must contribute because their total is A. Distinct orbits cannot have identical support by the preceding lemma; a single partial orbit cannot have weight A. This is impossible. For odd d, j=0 is excluded by the preceding invariant-completion theorem. Also each covered point is in at least two partial orbits because every partial weight is less than A. Counting sizes of the equal-size orbit supports yields r>=2j partial orbits (the union has j times one orbit's size by weighted coverage). Thus at least (C-2-j)+2j=C-2+j distinct orbits meet I.

## 3. For j=2, the high maps have exactly two types

Assume j=2. At every z!=0 the partial high maps have exactly two distinct evaluations. Fix one map P0 and consider all differences R=P+P0. At each z all Rz are either 0 or a single nonzero value.

If one R has rank at least two, every other R' equals either 0 or R: for z in ker R, compare z+u for two u with independent R-images to obtain R'z=0. Thus R' factors through R and preserves every individual one-dimensional image line, so is a scalar 0 or 1. The two-value condition forces ker R=0.

Otherwise every nonzero R has rank one. Any two such R with different image lines would have simultaneous nonzero values at some input (two nonzero binary functionals admit a common value 1), contradicting the evaluation condition. Hence every difference is u*l for a fixed nonzero u and linear l. Invertibility of P0+u*l forces l(P0^(-1)u)=0, since otherwise P0^(-1)u is in its kernel. All maps then agree at this nonzero input, again impossible.

So there are exactly two distinct high maps P,Q and P+Q invertible. Each of the two groups has total weight A (use any high input). The full-orbit high maps together with P,Q,0,psi form a spread set of C maps Z->X: at every nonzero z they exhaust X without repetitions. For fixed nonzero x the inverse preimages under its C-1 nonzero maps exhaust Z minus zero, whose sum vanishes. Consequently the sum of the inverses of the full-orbit maps and P,Q is psi^(-1).

## 4. A single affine-code coset controls all choices

Keep a low w fixed. For one partial representative i from the P-group and one j' from the Q-group define

    G_(i,j')(x)=delta(w)+sum_(full l) Y_l(x)+Y_i(x)+Y_j'(x).

Work in the quotient by <s_w(x)>. The sum of all C quotient elements is zero and the two forbidden cosets sum to delta(w). The residual two allowed partial cosets are distinct. If the two chosen representatives give different residual cosets, G projects to zero; otherwise it projects to the nonzero sum of those two residual cosets. At each x every nonzero projected G therefore has the same value, regardless of choice.

The quadratic part of G is x*j_w(psi^(-1)x), by the inverse-map sum from Section 3 and the expression for Y. Its remaining part is an arbitrary affine K-valued function. Represent the quotient by the linear-in-y map

    rho_x(y)= y/t0 + Tr(y/t0)*(f_w/t0+x) in X.

It kills exactly <s_w(x)> and is onto X. All projected G lie in the same explicitly computable affine-code coset

    Q_w + D_w,
    Q_w(x)=rho_x(x*j_w(psi^(-1)x)),
    D_w={x->rho_x(E(x)): E:X->K affine}.

Independently choose representatives from P,Q using probabilities m_i/A and m_j'/A. At each x, if p is the fraction of P-group weight on the first residual coset, the Q-group fraction there is 1-p. Thus the probability of nonzero G is 2p(1-p)<=1/2. The expected symbol weight over x is at most C/2.

## 5. Exact rank-five obstruction at w=T

For the explicit field GF(32) with polynomial T^5+T^2+1, pi=(1,2,4,14,23), delta=(9,3,7,19,15), and F and psi as in Agent 27's certificate, take w=T (integer 2).

The [standalone C++17 checker](../sims/twisted-binary-partial-orbits-agent16.cpp) computes the 16 evaluations of Q_w and all projected affine maps. The 25 elementary affine maps yield a binary linear code D_w of rank exactly 24; its only affine kernel is {0,s_w}, by the affine argument in Section 2. Enumerate all 2^24 distinct codewords in the coset by Gray code, using four-bit symbols (the constant bit discarded from a trace-zero element). The exact weight histogram for weights 0..16 is

    0,0,0,0,0,0,0,0,37,456,4668,34072,212110,993208,3190684,6365928,5976053.

In particular the minimum weight is eight, attained by 37 words. The checker compares all 666 pairs of distinct minimum words: **every pair has a position where both symbols are nonzero and unequal**. There are no compatible distinct pairs. This is a finite exhaustive code certificate, not an optimization solver or sampling argument. It rechecks field/core identities and section linearity.

All G in Section 4 must therefore have weight at least 8. Their average weight is at most 8, so every choice has weight 8 and at every x p=1/2. But all these words agree wherever both have nonzero symbols, by the residual-two-coset property. The pair certificate forces all choices to give the identical word. Its deterministic support cannot have inclusion probability 1/2 at each of the 16 positions. Contradiction.

Thus j=2 is impossible for this exact core including psi. Combined with Sections 1–2 and the prior invariant obstruction, j>=3, f<=11, at least 96 selected graphs are in partial orbits, and at least 17 distinct translation orbits are occupied.

## Reproduction and limits

Compile using g++ -O3 -std=c++17 and run the checker without arguments; all assertions passed locally. The previous translation-invariant result applies to every psi; this new finite strengthening uses the stated psi only. The analytic weighted reduction, orbit-support uniqueness, two-high-map lemma and code condition apply to arbitrary binary bilinear twisted cores. A stronger, unrestricted completion obstruction would require treating j>=3 or excluding even an individual isolate. Neither is claimed here.
