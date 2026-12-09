# Complete quartic minimum positive trace-fiber theorem: all prime powers

Agent 40, 2026-12-03. **Complete candidate companion theorem; independent review and external priority pending.** This closes the small-field boundary and extends the [odd-field theorem](quartic-thin-fibers-agent40.md) to characteristic two. It is not a second answer to Hou–Ozbudak–Zhou Q3.7 (extension degree >4). The qualitative quartic classification is already in [Agent 7's proof](complete-degree4-classification-agent7.md). The present result is the exact quantitative extremum and characterization of all minimizers.

## 1. Complete statement

For any prime power q, put K=F_(q^4), and consider

    f(x)=c+Tr_(K/F_q)(a x^(q-1)+b x^(q^2-1)+d x^(q^3-1)),
    c in F_q, a,b,d in K.

Let N(f) count the zeros on K*/F_q*, and m(q) be the minimum over all f with N(f)>0. Then:

* m(2)=2 and m(3)=3.
* For every even q>=4, let t0 be the largest integer <=2 sqrt(q) congruent to q+1 modulo four. Then m(q)=q+1-t0.
* For odd q=p^h>=5 with h odd, let t0 have the same definition. Put t*=t0 if p does not divide t0, and t*=t0-4 otherwise. Then m(q)=q+1-t*.
* For odd square q=s^2, m(q)=(s-1)^2 if s=1 mod four, and (s-1)^2+4 if s=3 mod four.

For every q>=4 all minimizers are exactly the appropriate members of the thin families

    a != 0, d=0, c != 0, b=a^(q+1)/c,
    d != 0, a=0, c != 0, b=d^(q^3+1)/c.                       (1)

For odd q, with u=16 Norm(a or d)/c^4, the thin fiber has size #E_u(F_q) for E_u: Y^2=X(X+1)(X+u) when u!=1; the degenerate u=1 gives q+1-chi(-1). For even q, with s=Norm(a or d)^(1/2)/c^2, the size is

    q+1+Kl(s) = # E_s(F_q),
    Kl(s)=sum_(z in F_q*) (-1)^Tr_(F_q/F_2)(z+s/z),
    E_s: Y^2+XY=X^3+s^2.                                    (2)

In either case the minimizing parameters are exactly those with elliptic order m(q). All nonzero parameter values are realized by norm surjectivity.

For q=2 and q=3 there is a single exceptional minimizing orbit under multiplication of f by a nonzero F_q-scalar, x -> t x (t in K*), Frobenius x -> x^q, and inversion x -> x^-1. Representatives are c=1,a=1 and:

* q=2: choose primitive g with g^4+g+1=0, take b=g^10, d=g^5. The two projective zero representatives are 1+g^3 and g+g^2+g^3.
* q=3: choose primitive g with g^4+g+2=0, take b=g^50, d=g^20. The three projective zeros are 1+g^3, 1+g+2g^2+g^3, and g+g^2+2g^3.

The odd-field analytic argument for q>=27 is in the preceding manuscript; sections 2–5 below give the even-field proof for q>=32. Section 6 is an exhaustive, reproducible certificate covering all remaining fields. The two small exceptions were checked directly using polynomial multiplication in the displayed field models.

## 2. Circle weights in characteristic two

Use E=F_(q^2), the norm-one group w=t^(q^2-1), z=w^q, y=t^(q-1), and the same Laurent polynomials A,P,Q,B,C as in the [odd-field proof, section 2](quartic-thin-fibers-agent40.md):

    A=c+b_0 w+b_1 z+b_2/w+b_3/z,
    P=a_0 w+d_0 wz+a_2 z+d_2,
    Q=a_1 wz+d_1 z+a_3+d_3 w,
    B=y P/w, C=P Q/(wz)=Norm_(E/F_q)(B).

The q+1 projective points in the coset t E* yield f=A+Tr_(E/F_q)(Bv) over v^(q+1)=1. Write tr for the absolute trace F_q -> F_2 and psi(u)=(-1)^tr(u). If A!=0, the zero count is 1-psi(C/A^2): this is the criterion that T^2+A T+C have two conjugate roots in E\F_q, rather than distinct roots in F_q. It is also correct when C=0, because then B=0 and there are no zeros. If A=0 and C!=0, there is one zero (the repeated root); if A=C=0 there are q+1. In particular every A=0 coset contributes at least one.

If A vanishes identically as a Laurent polynomial, N(f)>=q^2+1. Otherwise consider R=C/A^2 in the Laurent rational function field over the algebraic closure. We call it AS-trivial if R=S^2+S for a rational S. Constants over the algebraic closure are absorbed in this definition.

## 3. Formal AS-trivial dichotomy

If R=S^2+S, put H=A S. Then H^2+A H=C and H belongs to the Laurent polynomial ring by integrality. Write D for the diamond |i|+|j|<=1. Both H and H+A have Newton support contained in D: if a separating linear functional put a vertex of H outside D, the leading term of H^2 in that direction would have strictly higher weight than both A H and C, impossible. Thus

    H(H+A)=P Q/(wz).                                         (3)

If both outer coefficients are nonzero, the unit-square factor argument of the odd proof applies unchanged to (3). An irreducible bilinear P cannot divide a factor supported in D; hence both P,Q split into one w-linear and one z-linear factor each. A factor containing both types would again have an integer unit-square translate in its Newton polytope. The two w-factors must therefore be allocated to one side, both z-factors to the other, yielding one nonconstant Laurent polynomial only in w and the other only in z. The Frobenius automorphism sigma (coefficient q-power, w -> z, z -> 1/w) fixes A,C, and sends H to H or H+A. It cannot fix a nonconstant one-variable Laurent polynomial. Thus H^sigma=H+A. At a rational circle point with A!=0, S^q=S+1, and consequently tr(R)=S^q+S=1 (the absolute trace of S^2+S telescopes). Such a coset contributes two zeros; at A=0 at least one. Hence N(f)>=q^2+1.

If only one outer coefficient is active, invert x if needed and assume a!=0,d=0. Now C has exactly the four vertex terms of D with coefficients a_i a_(i+1), and no constant. If b=0 then A is constant and the doubled-vertex coefficients in H^2+A H force every vertex coefficient of H to vanish, contradicting nonconstant C. If b!=0, comparison at twice each vertex forces the coefficient of H there to be either zero or the corresponding coefficient of A. Comparing the sum of any two adjacent vertices forces their choices to agree, because the coefficient in A H is b_i b_j times the sum of the two choice bits, while H^2 and C have no such term. All four choices are therefore identical. Replacing H by H+A if necessary makes H a constant lambda. Now C=lambda^2+A lambda implies lambda!=0 and lambda=c, by the constant coefficient. The vertex coefficients give b=a^(q+1)/c. Conversely (1) is AS-trivial with H=c. This exhausts formal AS-trivial cases with active outer terms.

## 4. AS-nontrivial: five exceptional lines and genus at most three

Suppose R is AS-nontrivial. If there is no rational circle point with A!=0 and tr(R)=0, every coset contributes at least one, so assume such a point exists. By rescaling x by t0 in K*, move it to w=1. The Laurent substitution preserves AS-nontriviality. At w=z=1 we now have A_infty!=0 and T^2+A_infty T+C_infty has two distinct roots in F_q.

Choose theta in K\E and eta in E\F_q. Use the same parametrization as before:

    tau=X+eta Y, tau'=X+eta^q Y,
    w=(tau-theta)/(tau-theta^(q^2)),
    z=(tau'-theta^q)/(tau'-theta^(q^3)),
    D0=(tau-theta)(tau-theta^(q^2))(tau'-theta^q)(tau'-theta^(q^3)).

The grid F_q^2 maps bijectively to the norm circle minus 1. D0 never vanishes there. The change of variables is birational over the algebraic closure. Put

    A0=D0 A, C0=D0^2 C.

These are F_q-polynomials of total degrees at most 4 and 8, respectively, and bidegrees at most (2,2) and (4,4) in tau,tau'. The coefficient of X^4 in A0 is A_infty, nonzero constant; the coefficient of X^8 in C0 is C_infty. The quadratic in H

    H^2+A0 H+C0=0                                           (4)

has no rational root over the algebraic closure, by AS-nontriviality and birationality.

We show at most five rational y give a split quadratic (4) over the one-variable rational function field with Y=y. Fix one of the roots r in F_q of T^2+A_infty T+C_infty. Expand the root of T^2+A T+C=0 about 1/tau=1/tau'=0 with constant r, in the formal power series ring; the derivative A_infty is nonzero, so the coefficients are uniquely determined recursively. Multiplication by D0 gives a Laurent series root of (4), each exponent at most 2. Terms of total degree >=2 must have nonnegative exponents, hence form a polynomial L of total degree <=4. The remaining series has total degree <=1, so L^2+A0 L+C0 has total degree <=5.

There is a unique polynomial H=s_4 X^4+s_3(Y) X^3+...+s_0(Y) with s_4=r such that its residual in (4) vanishes in coefficients of X^8 down through X^4. Recursively, the coefficient at X^(j+4) for j<4 contains A_infty s_j, while any contribution from H^2 involves a previously determined coefficient; thus deg s_j<=4-j. The same recursion shows H-L has degree <=1, as L already matches the coefficients at X^8,X^7,X^6 and the last two adjustments have degree <=1. Therefore the residual polynomial has degree <=5 and is nonzero by (4).

Every specialized rational root is a polynomial by integrality, has degree <=4 by degree comparison, and the two roots differ by A0(X,y). Choose the one whose coefficient at X^4 is r; it must equal H(X,y) by recursion. Consequently all residual coefficients vanish at y. A nonzero residual coefficient has degree <=5, proving the bound.

For each nonexceptional y, consider the smooth projective curve over F_q with function field

    Z^2+Z=C0(X,y)/A0(X,y)^2 + kappa,

where tr(kappa)=1. The extension is geometrically irreducible by nonsplitting. Over the algebraic closure a zero of A0 of multiplicity r0 can contribute a pole of order at most 2r0 before AS reduction. Subtracting squares plus themselves of principal parts removes leading even pole orders, leaving at that point either no pole or one of odd order m<=2r0-1. Infinity is regular. The Artin–Schreier different formula and Riemann–Hurwitz give genus (sum(m+1)-2)/2 <= (8-2)/2=3, since deg A0=4. There must be a pole after reduction, otherwise the rational function is AS-trivial over the algebraic closure.

At infinity the original ratio has trace zero, so the twisted curve has no rational points over infinity. At finite x with A0!=0, the number of rational curve points is exactly 1-psi(C0/A0^2), the coset's zero count. At a zero of A0 there are at most two rational curve points and the coset contributes at least one; there are at most four such x. Thus the total line contribution is at least q+1-6 sqrt(q)-4 by Hasse–Weil. For q>=64, summing over at least q-5 lines gives

    N(f)>=(q-5)(q-3-6 sqrt(q)).                              (5)

For q=32 each nonexceptional curve has at least one rational point: Hasse–Weil for genus <=2 and Howe–Lauter–Top Theorem 1.3 for genus-three hyperelliptic curves (their theorem covers characteristic two). This point lies over a finite x; even at A0=0 that coset contributes at least one. Therefore N(f)>=27 for q=32. The formal AS-trivial nonthin cases already had N(f)>=q^2+1.

## 5. Binary thin fibers and exact elliptic minimum

Assume a!=0,d=0,b=a^(q+1)/c,c!=0. Set alpha=a^(q+1), D=Norm_(K/E)(alpha)=Norm_(K/F_q)(a). Then C=Tr_(K/F_q)(alpha w) and C=c(A+c). At A!=0 the quadratic splits over F_q (H=c), hence no zero; at A=0 we have C=c^2!=0 and precisely one zero. Thus N(f) counts beta=alpha w with norm D and absolute trace c^2.

The possible intermediate traces t=Tr_(K/E)(beta) satisfy Tr_(E/F_q)(t)=c^2!=0, so t!=0. There are 1-(-1)^Tr_(E/F_2)(D/t^2) corresponding beta. Write t=c^2 v, so v^q=v+1. Then z=v^2+v belongs to F_q and has tr(z)=1; every such z has two preimages. For s=sqrt(D)/c^2, invariance of absolute trace under squaring and the relative trace formula for 1/v show

    Tr_(E/F_2)(D/t^2)=Tr_(E/F_2)(s/v)=tr(s/z).

It follows that

    N(f)=q-2 sum_(tr(z)=1) psi(s/z)
        =q-sum_(z!=0)(1-psi(z))psi(s/z)
        =q+1+sum_(z!=0) psi(z+s/z).

This is (2): for X!=0, dividing the equation of E_s by X^2 gives (Y/X)^2+Y/X=X+s^2/X^2, with trace tr(X+s/X); X=0 and infinity contribute one each. The curve is nonsingular for s!=0, and s ranges over F_q* by norm surjectivity.

For completeness, the order spectrum of E_s for q>=4 is precisely all elliptic orders divisible by four. Such curves are ordinary and have full rational order-four torsion in the sense that their unique nonzero rational point of order two is twice a rational point. More explicitly, any ordinary elliptic curve in characteristic two can be put in the form Y^2+XY=X^3+A X^2+B (B!=0) over F_q: the ordinary coefficient a1 is nonzero, scale it to 1, translate X to remove a3 and translate Y to remove the linear X term. Its sole nonzero point of order two is (0,sqrt(B)). For X!=0 the tangent formula gives X(2P)=X^2+B/X^2: substitute the tangent slope X+Y/X in the duplication formula. Thus a rational half of (0,sqrt(B)) exists precisely when the curve has a point with X=B^(1/4), which, after dividing by X^2, is equivalent to tr(A)=0. This is equivalent to divisibility of the group order by four, since the nonzero 2-torsion is unique. If tr(A)=0, changing Y by rX with r^2+r=A removes the X^2 term, giving E_s with s^2=B. Conversely all E_s have such a point. By Waterhouse's trace classification, every odd t in the Hasse interval occurs as an ordinary elliptic trace. For q>=4, the order is divisible by four exactly when t=1 mod four. The largest such t is t0 from the statement, proving the thin minimum.

For q=32 it equals 24, strictly below 27. For q>=64 the bound (5) exceeds q+1+2 sqrt(q) (at q=64 its second factor is 13 and increasing), so every minimum is thin. Middle-only or constant quotients have positive fiber size at least q+1, because they are constant on each E*-coset. The thin minima are below q+1. This proves the even-field statement for q>=32. For odd q>=5, the order-spectrum argument in the preceding manuscript applies to the thin family also in the small fields: when h is odd, t0>0 and if p divides t0 then t0-4 is positive and coprime to p (for h=1, t0<p; for h>=3, t0>=8). When q is square, the Auer–Top exception and next ordinary trace apply also at q=9 and q=25. Section 6 proves optimality and classification there.

## 6. Exhaustive small-field certificate

[Source](../sims/quartic_small_min_agent40.cpp) implements exact arithmetic in polynomial-basis K and includes a direct-enumeration switch. Build with

    g++ -O3 -march=native -fopenmp -std=c++17 quartic_small_min_agent40.cpp -o quartic_small_min
    ./quartic_small_min 2 3 4 5 7 8 9 11 13 16 17 19 23 25

Do not define NDEBUG, as assertions are part of the certificate. No external field library is needed. The field table construction and relative-norm setup adapt Agent7's qualitative checker; the weighted plane pruning, extra normalization and full minimum/tie enumeration are new. Exact coverage is as follows.

1. Invert x to assume a!=0 whenever an outer term is active. If c!=0, multiply f by c^-1, so c=1, and use x scaling to take a=g^r with 0<=r<q-1. If c=0, output scaling and x scaling together allow 0<=r<gcd(q-1,4): the subgroup of log exponents is generated by q-1 and (q^4-1)/(q-1), with the stated gcd. For fixed r,c, put d=g^k or d=0 with sentinel k=q^4-1. Applying the q-Frobenius to all coefficients and scaling x by a^-1 preserves a,c and sends k to q k-r(q^3-1) modulo q^4-1. This action has order dividing four. It suffices to enumerate its least representative in each orbit, with b unrestricted. These are coverage representatives, not necessarily distinct full equivalence orbits.
2. With g primitive, let w_j=g^(j(q^2-1)), 0<=j<q^2+1. The first four w_j form a basis over F_q (w_1 has degree four). The four coordinates u_i=Tr_(K/F_q)(b w_i) independently range over F_q, by trace nondegeneracy. All v_j=Tr_(K/F_q)(b w_j) are fixed linear forms of u. In odd characteristic group antipodal w_j and -w_j into disjoint pairs, with trace values v_j and -v_j; in even characteristic use every w_j singly. For each fixed (a,d,c), precompute the exact cost (number of zeros) at each pair or singleton as a function of v_j, by the circle criteria. The code counts q+1, not one, in the degenerate B=A=0 case.
3. For each field choose up to four deterministic partitions of the representative w_j by two independent F_q-linear forms whose common kernel contains none of those points. For a ratio of their values the points lie in a 3-dimensional vector subspace; the q+1 ratios partition all j without overlap. Selection uses a fixed PRNG seed only to find good partitions; each candidate is checked and the actual certification is exhaustive, not probabilistic. Gaussian elimination selects a basis of each block, of size <=3. Its trace values are independent variables for computing a lower bound (even ignoring consistency between blocks).
4. In a block, to check whether cost <= budget B in {0,1,2} is possible, enumerate the first two basis trace values; for the third variable use a q-bit mask of possibilities at each cumulative cost <=j. For an extra linear form, let M_l be the mask where its cost equals l after substituting the first two values. Then new dp_j = OR_(l=0..j) (dp_(j-l) AND M_l). This is exact by induction, including constant forms. Missing basis variables are free. If no assignment meets budget B, the block cost is >=B+1 for every b. Because blocks are disjoint, sum these lower bounds. A case is discarded only if that sum exceeds the current attained minimum. Different partitions are used separately, never summed across overlapping partitions.
5. For every outer case not pruned, enumerate all four independent u_i, pruning only when a partial sum of nonnegative exact costs exceeds the current minimum. The initial bound is attained by a thin quotient. When a smaller positive fiber is found, decrease the bound and reset the tie counters. Every final minimizer must have survived any earlier, weaker bound. The code searches through equality, so it also certifies the minimizing coefficient families. A zero outer-active fiber would trigger an assertion rather than be silently ignored. The classification of omitted quartic values is not used as a pruning hypothesis.

The exact output summary (elapsed times omitted) is:

| q | minimum | thin upper | normalized outer cases | plane pruned | fallback outer cases | tested b | minimum reps | thin reps |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|2|2|4|12|0|12|17|1|0|
|3|3|4|96|0|96|68|1|0|
|4|4|4|280|0|280|29448|2|2|
|5|4|4|1320|0|1320|22999|1|1|
|7|4|4|4928|0|4928|533171|1|1|
|8|4|4|8352|0|8352|18142320|1|1|
|9|8|8|19980|0|19980|59866864|4|4|
|11|8|8|44352|44336|16|127642|3|3|
|13|8|8|115024|114992|32|533712|2|2|
|16|12|12|263296|263292|4|262144|4|4|
|17|12|12|419220|419180|40|3038483|2|2|
|19|12|12|653600|653580|20|2381535|1|1|
|23|16|16|1682496|1682486|10|2798410|3|3|
|25|16|16|2739100|2739096|4|1562500|2|2|

The 5,952,056 normalized outer cases cover 1,682,351,739,956 choices of outer parameters and middle trace coordinates; 5,916,962 outer cases are certified by plane bounds, leaving 35,094 fallback cases. Partial-cost pruning leaves 89,299,313 tested b-coordinates in the run. The two nonthin minimizing representatives are the stated q=2 and q=3 witnesses (r=0,k=5,c=1,u=(0,1,0,0) and r=0,k=20,c=1,u=(2,0,2,1) respectively). The direct mode at q=11 and q=13, disabling all plane bounds, tested 313,770,524 and 1,650,548,336 b-coordinates and reproduced the same minima and tie counts. All fields with no active outer terms have every positive fiber a multiple of q+1, larger than these minima.

This closes all cases, with finite certification only for the explicitly listed 14 small fields. The universal large-field bounds and elliptic formulas are analytic. Independent review of both the proofs and exhaustive certificate remains necessary before a verified-results promotion.

**References.** Auer–Top and Waterhouse as in the [odd-field manuscript](quartic-thin-fibers-agent40.md). For the genus-three hyperelliptic threshold, Howe–Lauter–Top, "Pointless curves of genus three and four", Séminaires et Congrès 11 (2005), 125–141, Theorem 1.3, [arXiv:math/0403178](https://arxiv.org/abs/math/0403178). The Artin–Schreier conductor formula used in section 4 is the standard different exponent m+1 at an odd reduced pole of order m, followed by Riemann–Hurwitz (e.g. Stichtenoth, Algebraic Function Fields and Codes, 2nd ed., Prop. 3.7.8). A scoped literature search located Hou–Ozbudak–Zhou and existing trace/elliptic machinery, but did not find this quantitative extremum; priority remains provisional.
