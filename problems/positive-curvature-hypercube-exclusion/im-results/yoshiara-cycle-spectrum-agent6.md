# Genuine wrapping two-cycles, exact cube spectra, and the first exception

Agent6, 2026-12-04, #3194. New author-level companion; independent review and external priority pending, no additional original count. This settles negatively the previously recorded pointwise conjecture, while preserving the all-parameter cube-free threshold and the scoped higher-cube classification.

## Results

In the notation of [the threshold proof](yoshiara-dho-cube-threshold-agent6.md) and [the higher-cube theorem](yoshiara-wrapping-and-higher-cubes-agent6.md), take F=GF(2^e), q=2^e, gcd(m,e)=gcd(h,e)=1, A=2^h, B=2^m, f(t)=t^k, k=(A-1)/(B-1) mod q-1, T(t)=1+t, g=T f^{-1} T f. Set r=gcd(m-h,e), K=GF(2^r), Q=2^r. The ordinary cube closure condition for the normalized star 0,1,t is g^2(t)=t, with t not 0,1.

1. The conjecture that g^2(t)=t always implies t∈K is FALSE. Its first failing extension degree is e=21: m=2, h=8, f(t)=t^85, with an explicit genuine two-cycle and induced Q3 certificate below. Prior complete enumeration e<=20 finds no genuine two-cycle (71,864,992 normalized nontrivial parameter checks). This is an exact finite minimum, not a heuristic.
2. For all parameters, the normalized closure count C(e;m,h) is given by the root-count formula in Section 2; hence the exact number of ordinary Q3 subgraphs in S(e;m,h) is |U| q(q-1) C/24. For fixed distinct m,h the closure count on admissible e is periodic and bounded independently of e.
3. For (m,h)=(2,8), all admissible e are odd. C=0 when 3 does not divide e, and C=6+168*1_{21|e} otherwise. In particular e=21 has 174 normalized closures (168 non-subfield). For (3,7), the exact all-e formula is in Section 4, including genuine two-cycles in degrees 40 and 122. Two other complete fixed-pair classifications (3,5) and (2,5) have no genuine two-cycles.
4. Despite the counterexamples, genuine two-cycles are analytically impossible when [F:K]=2, or even for any individual t of relative degree 2 over K in a larger field. Consequently the prior higher-cube classification extends to all quadratic-relative-extension parameters.

All original Lu C7.2–7.3/Q7.4 dispositions remain unchanged. The all-parameter Q3-free criterion r=1 remains true; it never asserted the stronger pointwise conjecture. The unrestricted Q7.1 classification is still open.

## 1. Exact two-cycle criterion by one scalar

Let t∈F minus {0,1}, x=f(t), y=f(1+t). Define

    a=(x+y)/(x(1+y)).

The denominator and numerator are nonzero, and a≠1 (a=1 would imply y(1+x)=0). We prove

    g^2(t)=t  iff  a∈K.

Necessity follows from the cross-ratio identity in the preceding manuscript: with s=g(t), R=(1+s)(1+t)/(st) lies in K^*, R≠1, a=R+1, and y(1+a x)=R x.

For sufficiency suppose a∈K, put R=1+a, and note y=R x/(1+a x). We have t^A/t=x^B/x=λ. In particular neither 1+a x nor 1+a t vanishes: the first follows from the equation for y, and the second would imply t=1/a in K, x=t, violating the first. Since a^A=a^B, raising the equation for y to B-1 and using y^(B-1)=(1+t)^(A-1) gives

    (1+λt)(1+a^B λx)=(R^B/R) λ(1+t)(1+a x).       (E1)

The analogous identity

    (1+a^B λt)(1+λx)=(R^B/R) λ(1+a t)(1+x)        (E2)

follows immediately by adding E1: the sum of the left sides is R^B λ(t+x), and so is the sum of the right sides. As B-1 is relatively prime to q-1, E2 is precisely

    f(1+a t)= R x/(1+x).

Define s=(1+t)/(1+a t). Multiplicativity now gives

    f(s)=(1+x)/(1+a x),   f(1+s)=1+x,
    1+f(s)=y=f(1+t).

Thus g(t)=s and g(s)=t. Moreover s=t iff a t²=1. Since f fixes K, for each a∈K minus {0,1} the unique subfield solution is t=a^(-1/2), and every non-subfield solution is a genuine two-cycle.

## 2. General exact root-count formula and periodicity

For fixed m,h positive and distinct, write b=2^m-1, c=2^h-1; the Frobenius indices may be reduced modulo e for each field. Assume gcd(mh,e)=1, e>=2. Write t=z^b, x=z^c, possible uniquely since b is coprime to q-1. Then E1, equivalently y(1+a x)=R x, is precisely the following sparse polynomial equality after clearing denominators:

    P_a(Z)=(1+Z^(b*2^h))(1+a^(2^m) Z^(c*2^m))
          +(a+1)^b Z^(bc)(1+Z^b)(1+a Z^c)=0.      (P)

For each a in K minus {0,1}, P has exactly two extraneous roots in any admissible F: z=1 (t=1) and the unique z with x=1/a (both in K, distinct). It has no zero root (P(0)=1). All remaining roots are in bijection with normalized cube closures having this a. Indeed the cleared factors are nonzero, and B-1 is a permutation exponent, so the equality recovers E1 and Section 1 applies. The two extraneous roots plus the one valid subfield root are exactly the three distinct roots of P in K.

Factor the radical of P_a over K. Let N_d(a) be the number of its distinct monic irreducible factors of degree d. For n=e/r, a factor has all d roots in F precisely if d divides n. Therefore

    C(e;m,h) = (Q-2) + sum_{a∈K-{0,1}} sum_{d>1, d|n} d N_d(a).

This formula is valid for r=1 (empty sum, C=0), and counts roots, not multiplicities. For m=h, separately C=q-2. For fixed unequal m,h, r ranges over finitely many divisors of |m-h|, and the finitely many finite-degree polynomials (P) are independent of e for each r. Their degree lists give an exact periodic formula on the admissible e, with period dividing the lcm of |m-h|, mh, and all r*d occurring in these lists. In particular C is bounded independently of e. Genuine two-cycle existence is therefore an explicit finite union of divisibility classes subject to the admissibility and r conditions. The formula is a finite algorithm valid for every fixed unequal pair, without any field-size enumeration.

To count ordinary Q3 subgraphs, choose a point root (|U| choices) and an ordered pair of distinct slopes (q(q-1) choices). Each of the C normalized t gives a unique third slope and unique cube by the threshold proof. Each unordered triple is counted six times, and each Q3 has four point roots. Thus exactly |U|q(q-1) C/24 cubes, for all parameters, including genuine two-cycles. For any fixed non-diagonal (m,h) with nonempty cube spectrum and increasing e the density of rooted three-stars closing to cubes is C/(q-2), tending to zero.

## 3. First counterexample and exact (2,8) spectrum

For e=21, let F=F2[X]/(X^21+X^2+1), encode a polynomial residue by its binary coefficient integer. The modulus integer is 2097157. Rabin irreducibility residues are X^(2^21)=X, gcd(P,X^(2^7)-X)=gcd(P,X^(2^3)-X)=1. The residues at 3 and 7 squarings are respectively 256 and 17476 in this encoding. With m=2,h=8, k=85 and inverse exponent 1825755 mod 2097151, direct finite field arithmetic gives

    t=17228, s=1610609,
    g(t)=s, g(s)=t,
    t^8=207938≠t,
    a=640052, a^8=a,
    f(t)=829224, f(1+t)=1682220.

Thus both t and s are outside K=GF(8). The ordinary cube has point coordinates (x,y) and block coordinates (s,z) as follows; incidence is y+z=x^4 s+s^256 x.

    points: (0,0), (1,0), (829224,0), (1682220,1046233)
    blocks: (0,0), (1,0), (17228,0), (1610608,410496)

The exact incidence matrix, in this order, is

    1 1 1 0
    1 1 0 1
    1 0 1 1
    0 1 1 1

This is K_(4,4) minus a perfect matching, hence an induced Q3. The root star 0,1,t is not in an affine K-line. The accompanying [Lean certificate](../sims/YoshiaraCounterexample-agent6.lean) kernel-checks the Rabin residues, both directions of the two-cycle, distinctness and the entire 16-entry incidence matrix using decide (not native_decide). Lean 4.36.0-rc2 accepted all three theorems, with standard axiom dependency propext only; the general field/cube interpretation and Rabin criterion are supplied mathematically, not fully formalized. The prior [C++ exhaustive replay](../sims/yoshiara_wrapping_agent6.cpp) proves no genuine two-cycle for every e<=20 (diagonal and r=1 omitted only because analytically settled). Therefore 21 is the first failing e.

For all odd e, (m,h)=(2,8) has k=85, because (2^8-1)/(2^2-1)=85. If 3 does not divide e, r=1 and C=0. Otherwise r=3; the smaller direct polynomial in t is

    H_a(T)=(1+T)^85(1+a T^85)+(a+1)T^85.

There are no extraneous roots: T=0,1 or 1+a T^85=0 cannot solve H_a=0. Take K=GF(8) with coefficient polynomial X^3+X+1. The six a values outside F2 have two Frobenius orbits of size 3 represented by coefficient integers 2 and 3. The [exact distinct-degree factorization replay](../sims/yoshiara_cycle_spectrum_agent6.py) yields for BOTH representatives the radical degree 169 and this complete list (irreducible degree, number):

    (1,1), (4,4), (7,4), (8,3), (10,1), (16,1), (74,1).

For admissible n=e/3 odd, the only possible degrees are 1 and 7. Hence C=6+6*7*4*1_{7|n}=6+168*1_{21|e}. This is an exact all-extension-degree classification, not a finite-e extrapolation. For a=2, one monic degree-7 factor of H_a has coefficients low to high [6,2,1,7,0,5,4,1] in the GF8 encoding, giving a second compact witness. The factorization arithmetic is entirely exact.

## 4. Further fixed-pair spectra and additional counterexamples

Apply (P) with its radical and the two extraneous roots. For (m,h)=(3,7), admissible e satisfy gcd(e,21)=1. If e odd then r=1. For r=2 (e=2n with n odd), the only a orbit in GF4 has representative 2, using X²+X+1. The complete radical degree is 1911, with distinct-degree list

    (1,3),(3,4),(7,36),(33,8),(54,12),(61,12).

Only 1 and 61 are admissible, so C=2+1464*1_{61|n}.

For r=4 (e=4n), use GF16 with X^4+X+1. Frobenius orbits represented by 2,8,9 have size 4 each; the orbit represented by 6 has size 2. The complete degree lists (each sums to 1911) are:

    a=2,8,9: (1,3),(3,4),(7,36),(9,8),(10,2),(34,8),(99,4),(221,4).
    a=6:     (1,3),(3,4),(7,36),(27,24),(33,8),(61,12).

Since gcd(n,21)=1, this gives the exact formula

    C = 14 + 240*1_{10|n} + 3264*1_{34|n}
           + 10608*1_{221|n} + 1464*1_{61|n}.

For e=40, n=10, a=2 in GF16, the polynomial (P) has an explicit monic irreducible factor of degree 10, coefficients low-to-high [13,8,14,1,6,1,15,9,4,1,1]. In GF16[Z] modulo this factor, t=Z^7, x=Z^127, and direct replay gives a genuine two-cycle. Thus the spectrum also yields infinitely many counterexample extensions, not just e=21. For e=122, the GF4 degree-61 factors give another infinite branch.

For (3,5), only r=2 matters; the complete list for the single GF4 a orbit is (1,3),(3,4),(5,12),(18,8),(21,12), radical degree 471. No degree>1 divides n coprime to 15. For (2,5), r=3 and n odd coprime to 5; both GF8 a orbits give (1,3),(2,2),(5,12),(38,4), radical degree 219, again no admissible degree>1. Hence these two fixed pairs have the subfield-only closure law in all admissible fields.

The degree-factor algorithm uses exact binary coefficient arithmetic, square-free radical by derivative gcd and recursive square root, and repeated Q-power remainder. At stage d, gcd with X^(Q^d)-X extracts exactly the remaining degree-d irreducibles, since all smaller degrees were removed. Once remaining degree <2d, at most one irreducible remains. This proves completeness of each listed degree census; the replay asserts the full tables and independently checks the explicit witnesses.

## 5. Analytic exclusion for quadratic relative degree

Suppose [F:K]=2 and t outside K satisfies the closure criterion. Let x=f(t), a∈K minus {0,1}, R=1+a as in Section 1. Denote the nontrivial K-conjugation by bar; the two automorphisms satisfy A=B composed with bar, since they restrict equally to K and differ on F. Let σ be their restriction to K. Because f is multiplicative, commutes with bar, and fixes K, N=N(t)=N(x)∈K^*. Write T0=t+bar(t), X0=x+bar(x). Taking relative norms in f(1+t)=R x/(1+a x) and f(1+a t)=R x/(1+x) gives

    (1+T0+N)(1+a X0+a²N)=R²N,
    (1+a T0+a²N)(1+X0+N)=R²N.

Adding yields R(1+aN)(T0+X0)=0. If aN≠1, T0=X0 and t,x have equal relative minimal polynomials, so x=t or x=bar(t). The first is impossible outside K; the second contradicts x^B/x=t^A/t, since x^B=t^A. Thus aN=1.

Put b=sqrt(N) in K, so a=b^(-2), b≠0,1. The first norm identity becomes

    (1+N)(T0+X0)=T0 X0.                         (3)

Define v=tx/N and u=t/x, both norm one. The relation x^B/x=t^A/t and t^A=N^σ/t^B gives v^B=u^(-1). Therefore, taking the unique square root w=sqrt(v), still norm one,

    t=b w/w^B,   x=b w w^B.

Since t outside K, w≠1. Let w0=w, w1=w^B, w2=w^(B^2), and D_i=w_i+w_i^(-1)∈K. Then D_i≠0, D_1=D_0^σ, D_2=D_1^σ. Direct expansion gives T0+X0=b D_0 D_1, T0 X0=b²(D_0²+D_1²). Equation (3) implies

    b+b^(-1)=D_1/D_0+D_0/D_1.

Thus b=D_1/D_0 or b=D_0/D_1, by the quadratic factorization of z+1/z.

Now use the actual field equation, not just its norm: y=f(1+t)=R x/(1+a x) satisfies y^B/y=(1+t^A)/(1+t). Substituting t=b w0/w1, x=b w0 w1, a=b^(-2), b'=b^σ gives, after multiplying denominators,

    (b'^2+1) w2 (b+w0 w1)(w1+b w0)
       =(b²+1) w0 (b'+w1 w2)(w1+b' w2).

Divide by w0 w2, use w_i²=D_i w_i+1, and cancel the equal constant terms. The remaining equation is

    (b'^2+1)(b D_0+D_1)=(b²+1)(b' D_2+D_1).    (4)

If b=D_1/D_0 then the left side vanishes and b'=D_2/D_1; hence D_2²=D_1², so D_2=D_1 and b=1. If b=D_0/D_1 then the right side vanishes and (4) gives D_0²=D_1², again b=1. Both contradict a≠1. This proves the quadratic-relative exclusion.

The same proof applies to the subfield K(t) whenever its relative degree is 2, even if [F:K] is larger: f preserves this subfield, the two Frobenius restrictions are generators over F2, and their fixed-difference field there is K. In particular all genuinely new two-cycles have relative degree at least 3. Together with the prior Theorem B this supplies the complete higher-cube classification for every quadratic relative extension.

## 6. Status and references

The underlying affine expansions and wrapping permutation are classical: Pasini–Yoshiara, European J. Combin. 22 (2001), 529–546, DOI 10.1006/eujc.2001.0502, Lemmas 2.1–2.3 and Proposition 3.6. Their Proposition 2.6 is a global permutation-order assertion, not this pointwise spectrum. The new results here are the exact scalar criterion, complete fixed-parameter spectrum algorithm, explicit minimal-degree counterexample to our prior conjecture, exact sample spectra, and analytic quadratic-relative rigidity. Independent review and external priority pending. The larger-cube classification in the genuinely non-subfield cases is the next natural structural question. No new original problem count.
