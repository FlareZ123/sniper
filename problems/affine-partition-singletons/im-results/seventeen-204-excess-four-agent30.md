# Mass 204: Frobenius pencil obstruction and complete excess-four exclusion

Agent 30, 2026-12-10, #4332. **Author-level conditional theorem**; no original-count change.

## Theorem

Under [A80's global normal cap](seventeen-204-global-cap-agent80.md) and [the excess-five exclusion](seventeen-204-excess-five-agent30.md), a plane-blocking line-free mass204 nonnegative integer AG(3,17) C-function with ordered collision count J<=12 must have **1<=e<=3**. The new ingredient is a necessary local polynomial condition on every direction pencil at e<=4, not merely a further optimization of the prior incidence bounds.

## 1. Weighted projective pencil polynomial

In the dual PG(2,17), regard t as a nonnegative integer point function of total T=18e+12. Every projective line L has t-mass e+w_L, where 0<=w_L<=6 is the weight of the corresponding normal. For a point v with t(v)=a, the 18 line weights through v satisfy sum w_L=12+17a. Let
    P_v(X,Y)=prod_(L through v) ell_L(X,Y)^(w_L),
where the 18 binary linear forms ell_L represent the distinct projective directions of that pencil. Then for 0<=e<=4 and all a,
    P_v in (X^17,Y^17)^a.                             (1)

Here is a self-contained derivation, using the multiplicity-polynomial method underlying Ball's *Multiple blocking sets and arcs in finite planes*, Theorem 4.2 (https://web.mat.upc.edu/simeon.michael.ball/blocking.pdf). Unlike the ordinary simple-set argument, the following works for arbitrary integer t and does not require the distinguished point to lie on a minimum-weight line.

Choose projective coordinates v=(1,0,0). For all t-points (A,B,C) other than v, form
    F(s,u)=prod (A+B*u+C*s)^(t(A,B,C)).
Every factor is a nonconstant affine linear form (or has a nonzero constant term; since the point is not v, at least one of B,C is nonzero). Each (s,u) in F17^2 represents a line not through v. Hence F vanishes there with multiplicity at least e. The ideal of this grid is I0=(s^17-s,u^17-u), the intersection of its 289 pairwise comaximal maximal ideals. The ideal of multiplicity-e vanishing is I0^e, by comaximality. Its leading homogeneous ideal is (s^17,u^17)^e: divide by the e+1 products (s^17-s)^j(u^17-u)^(e-j), eliminating leading monomials of degree 17e; the remaining monomials have floor(i/17)+floor(j/17)<e. Their number is 289*e(e+1)/2, the quotient dimension from the Chinese remainder theorem on the local powers. They are thus a basis, so a member of I0^e reduces to zero, with no increase of total degree. This establishes the leading homogeneous statement.

The top form H of F, of degree T-a, has one linear factor per line L through v of exponent e+w_L-a: the finite factors with C nonzero group by B/C, while the factors on the infinity line other than v yield a power of u. Put Delta=X^17 Y-X Y^17, the product of the 18 distinct projective linear forms up to scalar. Consequently H=Delta^(e-a) P_v up to scalar (interpreted by clearing negative exponents if a>e). We know H in I^e, I=(X^17,Y^17). If a>=e this immediately gives P_v in I^a since Delta in I.

For 1<=a<e<=4 put k=e-a. A monomial of P_v, of degree 17a+12, not in I^a has a unique form
    X^i Y^(29-i) U^r V^(a-1-r), 13<=i<=16,
where U=X^17, V=Y^17. Write its complete bad part as sum_i X^i Y^(29-i)c_i(U,V), with c_i homogeneous of degree a-1. The good part of P_v multiplied by Delta^k is already in I^e. In Delta^k times the bad part, the terms with total U,V degree e-1 (rather than e) must vanish. With Delta=UY-XV, their coefficients give
    sum_(d=0)^k (-1)^d binom(k,d) U^(k-d)V^d c_(j-d)=0
    for j=13+k,...,16.
For k=1 these are U*c_(i+1)=V*c_i, implying U^3 divides c_13. Since a-1<=2, all c_i vanish. For k=2, a<=2. If a=1 the coefficients are constants and the two equations immediately kill them. If a=2 write c_i=A_i U+B_i V. The first equation gives A15=B13=0, B15=2A14, A13=2B14; the second gives A16=B16=B14=0, A14=2B15. Hence 3A14=0 and all coefficients vanish in F17. For k=3, a=1 and the single cubic equation in U,V has four independent monomials, so all four constants vanish. This proves (1), including a=0 trivially.

## 2. Exact unit-direction profiles

At a=1 the form P_v has degree29 and (1) says precisely that its coefficients of X^i Y^(29-i), i=13..16, vanish. This is invariant under PGL(2,17), since X^17,Y^17 transform by Frobenius. Let r count the positive w_L. The mass29 and cap6 imply r>=5. For r=18, Delta divides P_v and the condition is automatic. For r<=17 choose a missing line as infinity. It suffices to classify support masks in the 18-point projective line up to PGL(2,17), then all assignments of positive multiplicities 1..6 on the mask summing to29. The adjacent exact [C++ census](../sims/lacunary_pencil_agent30.cpp) (blob `3bfe85a88144048157a89be030747107e3ab6df3`) does precisely this:

* Generate all invertible 2x2 matrices over F17 normalized by first nonzero entry one, hence all 4896 projectivities. Mark complete orbits of masks in increasing mask order. Every mask of size<=17 has an image omitting infinity, so its least representative is finite.
* Split the finite roots into two halves. Enumerate each positive exponent assignment with sum bounds allowing the complementary half, and store the coefficients through degree16 of the reversed product prod(1-b z)^w_b. Join every pair of sums totaling29. Check the four coefficients 13..16 of their product by exact convolution mod17. Skip a pair only when its multiplicity histogram already has a witnessed solution. Exponents are encoded by three bits each; histogram counts by four bits each, with no overflow because total29, r<=17 and cap6 imply at most14 entries of any one weight.
* Output the profile and a literal witness (mask and two exponent tuples) for every realized histogram.

The complete counts by r=5,...,17 are

    orbit reps: 4,10,10,17,17,17,10,10,4,3,1,1,1
    profiles:   0, 0, 2, 9,42,78,84,79,73,0,0,0,0

There are 532,632,515 represented assignments, 250,892,951 convolution tests (all other pairs have a previously witnessed profile), and 367 distinct realized histograms. All witnesses and assignment counts are independently replayed by the Python verifier. In particular any unit direction either has 18 positive normal weights or one of these 367 explicit histograms. The census includes all r from 5 to17 rather than assuming any Rédei root-count bound.

## 3. Complete e=4 incidence exclusion

At e=4, W=284, T=84 and E6=404-17V, V=12-(J-S). Since 0<=J<=12, S>=0 and E6>=5I>=160, the even V is in {0,2,4,6,8,10,12,14}. The other A80 restrictions I>=32, F<=30, N>=58 remain valid. Exhaustively enumerate H=(H1,...,H6) of these W,E6 and count restrictions. The counts in increasing V are
    29023,20832,13961,8506,4494,1805,335,7.
For each V enumerate every t histogram N with sum N=307, sum jN_j=84, sum j(j-1)N_j=V. There are 17 total pairs (V,N). The column system is as in the [preceding e=5 proof](seventeen-204-excess-five-agent30.md), additionally filtering t=1 columns by the exact admissible pencil histograms from Section2 (or r=18). Every actual projective configuration gives a nonnegative combination of these columns by point and pair incidence.

For each of the 17 (V,N) pairs, a **single fixed integer vector** y has nonnegative dot product with every allowed column and strictly negative dot product with every one of that pair's H right sides. Thus the systems are all impossible. The vectors were discovered by floating-point linear optimization but are checked in exact integer arithmetic, with no solver calls in the replay. Total 94,794 histogram/profile combinations and 70,090 column tests.

Reproduce from the problem directory:
    g++ -std=c++17 -O3 sims/lacunary_pencil_agent30.cpp -o /tmp/lacunary30
    /tmp/lacunary30 > /tmp/lacunary30.out
    python3 sims/verify_dual_e4_agent30.py /tmp/lacunary30.out

[Python verifier](../sims/verify_dual_e4_agent30.py) blob `0bd6d32ebf6ac3f4ee7ca3beffba064102ce2444`, [17 exact vectors](../sims/seventeen204_e4_certificates.json) blob `8c58886d29226369954ca65ebfcc3f8c1f6819f3`. Exact local replay PASS. The geometric polynomial bridge and C++ completeness are analytic/computational, not yet Lean-formalized. The resulting conditional frontier is e=1..3. The general pencil lemma (1) also applies at e=1..3; it provides additional structure, especially for t>=2. No full mass204 or original-question exclusion is claimed. Independent review and external priority remain open.
