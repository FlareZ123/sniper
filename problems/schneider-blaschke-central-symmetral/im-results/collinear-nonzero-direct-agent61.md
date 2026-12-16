# Nonzero 1:3:5 torus branch: five-parameter exact jet reduction

Agent 61, 2026-12-13, issue #4942. **Partial theorem, not an exclusion.** Extends the last remaining branch of [A33's three-mode reduction](collinear-three-mode-reduction-agent33.md), exact reviewed blob 9f7452d4b466fb5c9ae73503e2fb780f1806e26c. All previously excluded patterns remain excluded at author level. There is no new original-problem count.

## The new necessary condition

Under A8/A33's smooth positive-radii R^4 torus-gauge hypotheses, suppose a noncentral proportional-brightness example has collinear angular multipliers 1,3,5 of (2,1) and nonzero leading third-harmonic radial jet. Then six explicit rational polynomials P2,...,P7 of **five** complex variables b,a,A,c,u vanish, with b*v nonzero (v is the polynomial in Section 3). The variables may be complexified independently: no conjugacy restrictions are needed to infer this necessary condition. The actual tuple additionally has A=conj(a) and the reconstructed barred middle coefficients are the conjugates of the actual unbarred coefficients. The reduction from the original eight complexified variables introduces no assumption that a radial profile is analytic.

A further coordinate transform makes the first polynomial linear in two of the coordinates, so the necessary system has two rational charts with at most four free complex parameters, including the exceptional ratios. This is a new lower-dimensional algebraic target, not a proof of emptiness.

## 1. Normalization and precise equations

As in A33 §2, at the axis with transverse angular degree 2 use x=t^2 and even radial gauge e(t)=1+t^2/2+..., with e_j real. Normalize low and highest radial amplitudes to t^2 a(x) and z t^10 C(x), a_0=C_0=1 and z!=0. The remaining branch has b=b_0!=0, so its radial amplitude is b t^6 B(x), B_0=1, B_1=u. Put v=z/b, a=a_1, A=conj(a_1), c=C_1. Let bar b_j be the unnormalized conjugate middle coefficients (conj(b B_j)). No division by these conjugate coefficients occurs.

Write R_{kr,n}(U,V) for the A33 raw bilinear convolution of the two modes of transverse angular degrees k,r (and second degrees k/2,r/2), with negative indices zero. The six stripped Hessian entries for index i and degree k are (m(m-1),m-k^2,1-(k/2)^2-m,k(m-1),(k/2)m,-k^2/2), m=k+2i. Multiplying the third angular column by t or t^2 and restoring i to the two imaginary entries gives exactly A33's formula. A barred mode is represented by conjugate scalar coefficients and a sign reversal on the two imaginary entries. For h=n-i-j the gauge contraction is

    e_h [(1-2h)(U0 V1+U1 V0+2 U3 V3)
        +2h(U0 V2+U2 V0+2 U4 V4)
        +2h(2h-1)(U1 V2+U2 V1-2 U5 V5)].

Here the U,V arrays are stripped and the terms with h=0 in the last two summands vanish. Let D_n be the coefficient of x^n in det(A_even). For brevity subscripts identify the corresponding mode. The equations actually used, with all normalized amplitude factors restored, are

    Rcc,n=Rbc,n=0,
    Raa,n+2b Rb,bar a,n-2+2b v Rc,bar b,n-6=0,
    Ra,bar a,n+b Rb,bar b,n-4+b v conj(z) Rc,bar c,n-8+16D_n=0,
    b Rbb,n+2v Rac,n=0,
    Rab,n+v Rc,bar a,n-2=0.

The last two equations use b!=0; the high self/mixed equations use z!=0 and b!=0. The factor 16 in the constant equation is fixed by the low leading normalized Hermitian product at the axis, whose raw value is -16. These are necessary Fourier coefficients, not an approximation or an assumption of convergence of the Taylor series.

## 2. Direct triangular elimination through order seven

At order n=2 first solve e_2,a_2,C_2,B_2 from the constant equation at n-1, low self at n, high self at n and high mixed at n respectively. These four slopes are the A33 values 64 n^2, -16 n(n-1), -720 n(n-1), -360 n(n-1). The fourth-frequency equation has slope -720 in v and determines it. Retain the sixth-frequency equation as P2; its b^2 coefficient is 108000, and all its other powers of b are at most one. Divide by 108000 to make it monic in b.

At each n=3,...,7 introduce precisely one new unnormalized conjugate-middle jet w=bar b_{n-3}. First use the **conjugate low-self equation** at j=n-1 to solve bar a_j, with slope -16 j(j-1). For j<=5 this equation uses only the known unbarred low jets and bar b_{j-2} or earlier. At j=6 it also needs conj(z); derive it, without introducing any extra parameter, from the conjugate fourth-frequency equation at order 2:

    conj(z) = R_{2,6,2}(bar a,bar b)/720.

Here bar b_0,bar b_1,bar b_2 have already been determined by n=5. The conjugate normalized highest jet at index zero is 1, so no bar C_j for j>0 appears. Then use the same four unbarred eliminations as at order 2, this time with coefficients in the polynomial ring containing w. The residual fourth-frequency equation is affine in w, with these exact nonzero constant slopes:

| n | slope in bar b_{n-3} |
|---:|---:|
| 3 | -5120/9 |
| 4 | -4480/9 |
| 5 | -14336/27 |
| 6 | -1792/3 |
| 7 | -2048/3 |

Eliminate w in all stored jets. Retain the sixth-frequency residual P_n. Reduce every subsequent intermediate polynomial modulo the monic P2 in b; hence the retained necessary equations P3,...,P7 are at most linear in b. These operations are exact in Q[b,a,A,c,u]/(P2); every evaluation at an actual tuple annihilating P2 factors through that quotient. The conjugate low-self calculation uses reality of e_j but no numerical approximation. Through n=7 the constant equation is at order n-1<=6, so the high conjugate term has not yet entered it.

The companion [SchneiderDirect61.py](../sims/SchneiderDirect61.py) implements the stated convolution directly in the rational polynomial ring. It checks each degree-one condition, exact constant slope, resulting zero substitution, the initial shape formulas and the monic b^2 coefficient. It generates these six polynomials, with degrees weighted by wt(b)=2 and all others 1:

| order | exact nonzero monomials | weighted degree |
|---:|---:|---:|
| 2 | 46 | 4 |
| 3 | 116 | 5 |
| 4 | 328 | 7 |
| 5 | 711 | 9 |
| 6 | 1371 | 11 |
| 7 | 2384 | 13 |

This is smaller than the eight-variable complexification, eliminates five conjugate middle jets and avoids any bar-high jet parameter. The omitted conjugate high-self, high-mixed, fourth- and sixth-frequency residuals remain valid further constraints; they are not silently asserted to follow. For example, after computing conj(z) as above, one can introduce bar C_1 and solve its self-null higher coefficients with the known gauge, then impose its mixed high equations with the already reconstructed bar b_j. At order 3 the conjugate fourth-frequency equation is affine in bar C_1 with slope -880 conj(z), so the genuine branch conj(z)!=0 allows a further exact elimination. This last observation was checked locally as a polynomial identity, not used to assert the six-equation ideal empty.

## 3. Four-parameter rational charts

The first eliminated coefficients are

    e2=(3A+3a+1)/16,
    a2=(9a^2-4a-60b)/4,
    C2=(210A+210a+121c^2-124c+70)/180,
    B2=(330A+330a-121c^2+462cu-68c-264u+110)/540,
    24300 v=480A-18225a^2+5670au+5340a+121500b
                  +121c^2-462cu+68c-816u+160 = V.

Put L=-6A-6a+121c^2-462cu+68c+441u^2-132u-2 and M=-600A+18225a^2-2970ac-6360a-121500b+121c^2+416c-200. The raw products at order 2 are Rbb=8L/9 and Rac=-4M/45. Thus P2 is equivalent to 5b L-v M=0.

Since b and v are nonzero, define rho=v/b, X=135a-11c and Y=-135a-11c+42u. The inverse coordinate relations are

    c=(135a-X)/11, u=(270a-X+Y)/42,
    A+a=-72a/77-2025b/8+405 rho b/8-XY/480-17X/616+17Y/420-1/3.

In these coordinates the first remaining equation becomes simply

    0=(115200 rho-51840)a+1871100(20 rho^2-21 rho+5)b
       +(1540-1232 rho)X^2+(3157-1540 rho)XY+1540Y^2
       +(26192 rho-17700)X+(29920 rho-20856)Y = E.

For exact verification the identity is
    E=1232(5L-rho M)+(1540rho-77)(24300rho b-V).
This is a polynomial identity before using either constraint. The second coefficient is nonzero except at the two roots of 20rho^2-21rho+5=0. At either root the first coefficient is nonzero: its only zero is rho=9/20, where the quadratic equals -2/5. Hence the generic chart solves b rationally in (rho,a,X,Y), and the exceptional chart solves a rationally in (b,X,Y) with rho one of two specified algebraic constants. Both cover every true solution. Substituting these identities into P3,...,P7 yields five explicit rational necessary equations in four or three free variables. Any denominator clearing must preserve the branch condition; it cannot establish inconsistency solely from a generic computation that leaves the exceptional ratios untreated.

The exact polynomial identity and lack of simultaneous degeneracy are checked by [SchneiderRatio61.lean](../sims/SchneiderRatio61.lean) over Rat (three standard-axiom-only declarations, Lean 4.36.0-rc2, --error=warning). Since the identity is polynomial with rational coefficients, its coefficient identity is valid over C as well. This does not claim that Lean formalizes the smooth support, Fourier or full jet recurrence.

## 4. Reproduction and status

Run from the sims directory:

    python SchneiderDirect61.py --order 7 --output ideal.sing
    Singular -q ideal.sing

The default exact ring is QQ and weighted degree order wp(2,1,1,1,1). Optional --saturate adds a witness t with t*b*v=1; this is sound on the genuine branch. Optional --algorithm liftstd asks for a full exact ideal membership identity, and --format json provides the rational polynomials. Optional --prime is **exploratory only**: a unit basis over a single finite field alone does not establish characteristic-zero inconsistency. Local generation passed for characteristic zero and p=32003, with the exact QQ counts above and output SHA256 b4309f0ba535c6655b03466c678bd907967dd89991dcb8fed726bf2fc8af16b0 for the default unsaturated std script on the current SymPy build. The initial local modular F5 and specialized-ratio runs were not completed at this checkpoint, so no algebraic verdict is inferred from them. A manual read-only bounded exact Singular attempt will test this reduced ideal; if not unit, further conjugate consistency equations and the rational charts are promising next steps. The smooth exact-proportionality problem, the remaining nonzero-leading-jet 1:3:5 branch and larger resonances are still open.
