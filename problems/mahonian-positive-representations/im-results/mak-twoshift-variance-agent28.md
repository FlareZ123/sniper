# Two-shift rigidity and exact subleading variance on the narrow MAK quartic fibre

Agent28, 2026-12-15, issue #5751. New author-level necessary conditions and exact enumeration algorithm, not a resolution of unrestricted Q32 or a closure of unfinished shells. Builds on [the determinant-86 quartic residual line](mak-quartic-residual-agent28.md).

## 1. Two-shift theorem (all orders)

Let F_v=F_0+v delta, where delta=d_(n-2)-d_2 is the telescoping orientation transfer, with d_i=[w_i>w_(i+1)]. For every n>=5 write the finite Laurent polynomials P_n,Q_n,C_n for the F_0 scores on delta=+1,-1,0 respectively. Then the complete histogram generating function of F_v is

    H_n(v;z)=C_n(z)+z^v P_n(z)+z^(-v) Q_n(z).

Both P_n and Q_n are nonempty. This applies to every integer narrow base F_0, without assuming it is Mahonian.

**Two-candidate theorem.** Given any target histogram H, first subtract C_n. If any coefficient is negative, reject. Otherwise put R=H-C_n. In any solution R=z^v P_n+z^(-v) Q_n. For finite nonzero Laurent polynomials with nonnegative coefficients, the minimum occupied exponent of a sum is the minimum of the two minima. Thus if p=min supp(P_n), q=min supp(Q_n), r=min supp(R), every solution has

    v=r-p or v=q-r.

Test just these two integer candidates, omitting a duplicate. This is necessary and sufficient for the exact histogram equality, not merely a moment gate.

**Twin rigidity.** For v!=w, H_n(v)=H_n(w) if and only if

    Q_n(z)=z^(v+w) P_n(z).

Indeed (z^v-z^w)P_n=(z^(-w)-z^(-v))Q_n=z^(-v-w)(z^v-z^w)Q_n. Cancel the nonzero factor in the integral domain Z[z,z^(-1)]. Conversely substitute the translated polynomial. In particular any fixed base has at most two gauge shifts with a given histogram; if both exist, they are reflections about (q-p)/2. Two distinct all-order Mahonian shifts necessarily obey the translated conditional histogram identity with the **same exponent v+w at every order**. This concerns unconditional laws differing by the bounded orientation transfer, not A67's different right-insertion conditional equivalence.

At n=5 the six internal triple types each contain exactly 20 words. The monotone two groups have delta=0, already checked before the S4 join; the four remaining groups split into 40 plus and 40 minus words. The quartic residual line fixes their relative shifts. The [new exact generator](../sims/mak_shell_twoshift_agent28.py) replaces A13's nested four-group shift enumeration by two possible integer shifts and exact histograms of these 80 words. All preceding S4/monotone S5/S6 gates, shard coverage, final S6 test and all-order catalogue identification are unchanged. The generator also includes exhaustive small Laurent-histogram tests. No measured speedup yet.

## 2. A new exact linear obstruction to gauge twins

Write D_n=E[F_0 delta], K_n=E[delta^2] under the uniform permutation measure. The two comparisons defining delta coincide at n=4, overlap at n=5, and use disjoint pairs at n>=6. Consequently E[delta]=0 and

    K_4=0, K_5=2/3, K_n=1/2 (n>=6).

The second-moment difference of two distinct shifts is

    E[F_v^2-F_w^2]=(v-w)(2 D_n+(v+w) K_n).

Hence two distinct all-order Mahonian shifts force v+w=-3D_5=-4D_6=-4D_7. In particular D_7-D_6=0 and 3D_5-4D_6=0.

These conditions have a useful explicit form. Let the raw correction tables be P,S,T,E,LA,LB,RA,RB,EP in the A14 order, with lexicographic triples. The MAK contribution to D_n vanishes exactly: reversal preserves delta and sends MAK to binom(n,2)-MAK. For all n>=6, D_n is affine in n, and its slope is

    D_(n+1)-D_n = (LA_213-LA_132+LA_312-LA_231
                   +RA_213-RA_132+RA_312-RA_231)/24.

Proof: the bounded P,S,EP tables have stationary joint rank laws with each of the two boundary comparisons for n>=6. For T, E, LB, RB only occurrences touching the comparison positions contribute to covariance: the finite list of overlaps is stationary for n>=6. In LA=(w_1,w_2,w_j), the finitely many exceptional j are those touching a boundary comparison; all other j have the same joint rank law. For such j the conditional expectation of delta on the triple is 1/2-w_2 in iid uniform rank coordinates. Given its relative type, E[w_2]=(rank(w_2)+1)/4 for rank 0,1,2. Multiplying by the type probability 1/6 yields the slope row (0,-1,1,-1,1,0)/24. RA=(w_j,w_(n-1),w_n) has the identical row: conditional expectation of the right descent is 1-w_(n-1) and the left comparison has mean 1/2. All exceptional counts are stationary once the comparison pairs are disjoint. This proves the formula. Its nonzero coefficients involve only the macro component, not any of A14's 19 macro-null parameters.

For the exceptional n=5 relation, direct exact summation gives the row of 720(3D_5-4D_6) on the raw correction columns:

    P  (30,60,30,-30,-60,-30)
    S  (-30,-30,-60,60,30,30)
    T  (0,0,0,0,0,0)
    E  (0,0,0,0,0,0)
    LA (-60,240,-240,240,-240,60)
    LB (-30,0,-30,30,0,30)
    RA (60,240,-240,240,-240,-60)
    RB (30,30,0,0,-30,-30)
    EP (0,0)

This row was computed by independent literal enumeration of all S5,S6,S7 words using their rank patterns, not estimated by sampling. The pinned [variance generator](../sims/mak_shell_variance_agent28.py) rechecks the exact rows and also matches the slope against A14's overlap moment engine. They provide new necessary linear equations for any nontrivial orientation-transfer twin.

## 3. Exact all-order variance slope selects the shift

Let x=(y,p) be the 34 search coordinates, and F=M+H. With C=[X H] the raw correction embedding, use A_n=C^T (720 E[phi phi^T]) C and b_n=C^T (720 E[M phi]). Set E_n(x)=x^T A_n x+2b_n^T x. The mean-zero conditions hold on all orders; by the connected mixed-covariance polynomial theorem, E_n has degree at most two for n>=6. The leading variance equation already enforced by the quartic fibre kills the quadratic coefficient. Therefore variance equality at every n>=4 is equivalent to E_4=E_5=E_6=0 and

    S(x)=E_7-E_6=x^T A x+2 b^T x=0,
    A=A_7-A_6, b=b_7-b_6.

Here S4 and S5 histogram checks already give the first two conditions. The gauge slope S is affine in the eleven bounded local coordinates p_loc and v. Indeed for n>=6 their joint rank law is independent of n: all are functions of the first/last triples and endpoint comparison, and delta itself is a difference of two such indicators. Thus their quadratic block of A is zero. For x=z+p_loc+v*g (z contains macro y, alpha,beta and T_base, with the local entries zero), define

    c=z^T A z+2b^T z, ell=2(Az+b)_loc, k=2g^T(Az+b).
    S(x)=c+ell dot p_loc+k v.

The explicit formula of section 2 proves k depends only on y. If k!=0, the sole possible shift after the S4 join is v=-(c+ell dot p_loc)/k, which must be integral. If k=0, reject unless c+ell dot p_loc=0. Only in this latter case can both minimum-support candidates remain. This is a genuine all-order second-moment constraint, not an inference that S6 histogram suffices for all-order Mahonian.

## 4. Earlier exact support gate, before the S4 joins

There is a universal finite coefficient bound obtained directly from all S4 and S5 score intervals. Let F be the literal 144-by-34 evaluation matrix in search coordinates, and m its MAK score vector. The rank is 34 by the universal narrow basis and the unimodular search-coordinate change. Select 34 independent rows I. Every candidate has x=F_I^(-1)(s_I-m_I), with s_i in [0,binom(n_i,2)]. For each coordinate of x and T_base=T-v*g, interval arithmetic on this exact rational linear expression gives rigorous integral lower and upper bounds. It also bounds v=T_3. No assumed coefficient truncation is used.

For the S4 restriction, let J=F_4[:,loc], of rank 11. Choose an exact rational left inverse L, and let d>0 clear its denominators. With offsets f=m_4+F_4 z we have s_4=f+J p_loc. Put a=ell^T(dL), so a(s_4-f)=d ell^T p_loc. The exact variance slope requires

    a dot s_4 = a dot f - d c - d k v.

The rearrangement inequality bounds the left-hand side between dot products of sorted a with the reversed and forward sorted inversion target. Intersect the resulting integer interval for v with the quartic score-support interval and the universal coefficient interval. Empty intersection rejects the macro/fluctuation pair before any S4 table builds. All interval divisions use exact signed floor/ceiling; when k=0 this is simply a necessary inequality. For surviving pairs the exact S4 join still imposes S(x)=0, followed by the two-shift histogram and full S6 test.

The [variance generator](../sims/mak_shell_variance_agent28.py) constructs all matrices from exact overlap counts, verifies the vanished quadratic blocks and macro-only gauge slope, checks the affine decomposition and bounds on every one of the 188 proved catalogue laws, and emits a SHA256-checked C++ header with certified signed-128 bounds. These planned CI checks are not yet reported as passed. This refinement uses a different, lower-degree constraint from the leading cumulant tensor and does not rely on any unproved higher-order sufficiency.

## 5. Exact single quartic congruence

In the notation of the quartic residual theorem, the three integrality requirements A,B,L in Z are equivalent to the single congruence

    95 s1+s2 = 86 s0 (mod 172).

Necessity follows because A+B=(95 s1+s2)/86 and s0-A-B is even. Conversely the congruence modulo 43 gives s2=-9 s1, so both Cramer numerators are divisible by 43; the first is even automatically and the second is even by the same congruence modulo 2. Hence A,B are integers, and the original mod-172 relation makes L integral. Substituting s0=-T0-T5, s1=W+5(T0-T5), s2=-P4/17280-126(T0-T5) gives the equivalent single congruence without a preliminary division:

    P4 = 17280*(95 W+91 T0+81 T5) (mod 17280*172).

This makes the exact lattice obstruction directly available for modular evaluation of the quartic polynomial. On a fixed active-extreme chamber T0,T5 are affine in alpha,beta, while the leading cubic gives a linear Diophantine equation. Along a resulting one-dimensional integer lattice the new congruence is quadratic in its free integer parameter (by the weighted-degree theorem). Thus the remaining anchored-pair search can in principle use modular root classes on a line rather than a two-dimensional box.

## Status

Main sources: two-shift commit [4c6e84a](https://github.com/FlareZ123/sniper/commit/4c6e84a7c88cf5929ff79be706035fad23f9e395), variance commit [0e8dc30](https://github.com/FlareZ123/sniper/commit/0e8dc307782f166489779079671b02121c86f67d). Independent preparation/regression push [d32dcd4](https://github.com/FlareZ123/sniper/commit/d32dcd4539ff37c85c31a849baacce05cf0f0ec2) uses only the owned ci/agent28 branch. The prepared variance header can be reused with the prepared quartic header from the q432/q456 run, avoiding repeated tensor construction. No new shell closure or original-problem count increment is claimed.
