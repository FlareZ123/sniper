# Radical first-Hopf rigidity: branch-character obstruction beyond rational profiles

Agent 5, Director issue #4942, 2026-12-15. **Author-level proof of an infinite family of genuinely nonrational algebraic subclasses; independent review and scoped priority pending.** It uses the previously developed noncharacteristic local removal/continuation arguments and the new joint ellipticity at real critical zeros. It does not settle general algebraic or nonrational analytic profiles.

## 1. The theorem

Let Y=CP¹×CP¹ with real slice y=bar(z), and R=1+zy in the standard affine chart. Let the Hopf-weight-one odd profile, modulo a complex linear translation, be a branch of a multiplicative radical

    g = r B^(1/N),   N a positive integer,

where r is a rational meromorphic section of O(1,0) on Y, B a rational scalar on Y. Assume the actual profile is holomorphic near the real slice in its projective frames; genuine branch and pole divisors therefore do not meet that slice. Put h=g*, where the star exchanges the two coordinates and conjugates the actual branch. Let E>0 be an arbitrary real C² Hopf-invariant gauge with positive definite Q_E, and suppose the exact first-Hopf constant brightness defect equations hold, with δ>0.

There is no nontranslation profile of this kind if **3 does not divide N and 4 does not divide N**. In particular this covers arbitrary real-regular square-root profiles and radicals of arbitrarily high odd degree coprime to three, without any algebraicity hypothesis on the even gauge.

More generally, any radical counterexample must have a shared genuine branch divisor of g and h with the same fractional generic exponent m and reduced denominator in {3,4,6,8}. It is enough to exclude these particular matched divisors, even for an N divisible by 3 or 4. Branch divisors with unequal exponents and the unpaired branch case below are included in the argument for all N. No assertion is made for additive sums of several unrelated radicals.

## 2. Continuation and local normal exponents

Use the exact affine equations of [all-degree constant-defect rigidity](hopf-all-degree-constant-defect-agent5.md), with e=√R E:

    S=4g_y² e_zz+4g_y(g_zy e_z+g_zz e_y)+(g_yy g_zz-g_zy²)e=0,
    T=4h_z² e_yy+4h_z(h_zy e_y+h_yy e_z)+(h_zz h_yy-h_zy²)e=0,
    K=e(g_zz h_yy+h_zz g_yy-2g_zy h_zy)/4
      +2e_zy g_y h_z+e_z(g_yy h_z+h_zy g_y)+e_y(g_zy h_z+h_zz g_y),
    J=e(e_zz e_yy-e_zy²)+e_z² e_yy+e_y² e_zz+2e_z e_y e_zy,
    K=-δJ.

Translations do not affect these expressions. If g_y is identically zero, the globally real-regular first-weight profile is holomorphic in z and is a section of O(1), hence a translation. Otherwise g_y,h_z are nonzero. The logarithmic derivatives of a multiplicative radical are rational, and all its derivatives are rational multiples of the radical. Thus the normalized linear source rows

    e_zz=A e_z+B1 e_y+C e,
    e_yy=alpha e_z+beta e_y+gamma e

have rational coefficients, just as in the rational case. The four-jet continuation and actual flat module arguments in [irregular removability](hopf-irregular-removability-agent5.md), §1, apply unchanged: the actual jet module over C(z,y) has rank at most four, so analytic continuation of every actual branch of e is possible off finitely many algebraic divisors. The local K coefficients are algebraic with finite scalar monodromy and at most power growth at a generic divisor. J is not identically zero on an actual branch, since it is nonzero on the original real positive-curvature slice and analytic continuation preserves nonzero germs.

At a generic smooth noncharacteristic divisor L put x=y-f(t), t=z, q=-f'(t)≠0. We use the moderate-growth lemma from [irregular removability](hopf-irregular-removability-agent5.md), §§1–2. Its proof only requires a rational normalized flat jet module and a polynomial growth bound on the coefficients of K on local sectors. These hypotheses still hold: after finite algebraic ramification the radical profiles are meromorphic. In more detail, the generic good formal structure and sectorial lifting give exponential factors times power-log series; any growing dominant exponential factor in e has J leading as 4q²(Phi_x)^4 e³, whereas K is bounded by a fixed power of x^-1 times e. This contradicts the actual identity K=-δJ. The same finite-sector argument gives moderate growth for each meridian iterate and its finite-dimensional linear span. Consequently the meridian orbit of e has the convergent power-log expansions of [Fuchsian removability](hopf-rational-removability-agent5.md), §2, including when the other row is irregular. The use of a meridian eigenspace here is only for the linear sources; the nonlinear identity is always imposed on actual continued branches.

Write g=x^m a(x,t), h=x^n b(x,t), with a,b holomorphic units generically, m,n rational. In a chosen local determination the remaining series have integer powers. Let

    chi_g=exp(2πi m), chi_h=exp(2πi n), chi=chi_g chi_h.

The normalized coefficients of the linear sources are single valued. When we continue around L, K's coefficient functionals are multiplied by chi, since every differentiated g or h is multiplied by its own scalar character. If e_j=M^j e denotes the meridian iterate of the gauge, in one fixed initial local determination we have

    chi^j K(e_j) = -δ J(e_j)                                  (10)

for all integers j.

Suppose m is not an integer. The leading g_y is m a x^(m-1); the three second derivatives have leading rank-one terms m(m-1)a x^(m-2) times (q²,q,1). Hence the normalized S row is Fuchsian and its scalar Euler polynomial, after removing the nonzero factors, is

    I_g(k)=k(k-1)+2(m-1)k=k(k+2m-3).

Its two roots are 0 and H=3-2m. The analogous statement holds for h if n is noninteger, and also for an ordinary meromorphic pole (negative integral n). These leading polynomials are local formal identities and require no global rationality of the amplitudes. As in the preceding removability proof,

    J(x^k c)=4q² k³(k-1)c(0,t)³ x^(3k-4)+higher orders,       (11)

for nonzero leading amplitude. In particular this coefficient is nonzero for k not equal to 0 or 1. With a leading power-log coefficient, the highest logarithmic coefficient obeys the same formula, except at k=0 or 1 where a direct derivative comparison may be needed.

## 3. Half-integral branch exponents: complete removability

Suppose m is half-integral but nonintegral. H is an even integer. Each meridian eigenvalue on the cyclic orbit of the actual e is 1, by the scalar indicial comparison above and the power-log expansion. Thus e_j is polynomial in j. Since chi is a root of unity, (10) on each residue class modulo the order of chi gives a polynomial identity in j. If chi≠1, subtract two such identities, obtaining K(e_j) identically zero and hence J(e_j) identically zero, a contradiction at j=0. So chi=1, and n must also be half-integral nonintegral.

If n≠m the only common scalar root is 0, simple in at least one row. Both leading and later logarithmic coefficients vanish: no positive later integer order can be a root of both rows. Thus e extends holomorphically.

It remains that n=m. If H>0, a nontrivial unipotent monodromy difference would have order H, since the low-root scalar expansion has no logarithms through H-1. Let v be the nonzero highest polynomial coefficient of e_j. It is an eigenbranch of leading order H; from (10) with chi=1, the highest cubic coefficient in j gives J(v)=0. This contradicts (11), since H is a positive even integer. The remaining single-valued expansion is holomorphic. If H<0 and the actual branch contains the lower leading exponent H, its J has nonzero coefficient at order 3H-4, whereas K has order at least 2m+H-4. The difference is 2m-2H=6m-6>0 (here m>3/2), impossible. Highest log degrees at that order give the same conclusion. Thus only the upper root 0 occurs, with no possible later resonance. Finally, if H=0 (m=n=3/2), the double indicial root permits a leading e=c(t) log x+a0(t) but no higher-degree leading log. If c is not identically zero, J has leading -4q² c³ x^-4, from the normal-gradient cubic; the leading rank-one Hessian determinant cancels, and its tangential terms are of higher x-order. K is O(x^-1(1+|log x|)^C), which is inconsistent. No later resonance remains when c=0. This proves holomorphic removability at every possible half-integral branch divisor, including the double-root case.

## 4. Nonhalf-integral branch exponents: the exceptional fifth root

Suppose now m is nonintegral and not half-integral. H is nonintegral. The two scalar roots are simple and differ by a noninteger. Therefore each actual branch decomposes uniquely as

    e=a_e+b_e,    M^j e=a_e+lambda^j b_e,
    lambda=exp(2πi H)=chi_g^(-2),                            (12)

where a nonzero a_e is holomorphic of order 0, and a nonzero b_e has form x^H c with c a holomorphic unit generically. There are no logarithms: the scalar coefficient recurrence has no subsequent root in either integer-shifted exponent class. This decomposition remains valid even when the other row is irregular, by the moderate-growth argument; either summand may be zero. If b_e=0, (10) immediately forces chi=1, and the meridian is trivial. We classify b_e≠0.

### 4.1. Both profiles have fractional leading exponents, or the other has a pole

If h has a nonintegral exponent or a genuine meromorphic pole, its scalar indicial roots are 0 and 3-2n. Since the b_e exponent must be a root of both rows, n=m. Thus h cannot have an integral pole in this case. In the matched fractional case chi=chi_g²=lambda^-1. Suppose the order of lambda is at least five. Expand (10) using (12) and homogeneity of J:

    lambda^(-j) K(a_e)+K(b_e)
      = -δ [ J(a_e)+3lambda^j J(a_e,a_e,b_e)
                   +3lambda^(2j) J(a_e,b_e,b_e)+lambda^(3j) J(b_e) ].

Here the repeated arguments denote the symmetric trilinear polarization of J. The characters 0,1,2,3,-1 modulo the order of lambda are distinct. Hence the coefficient of lambda^(3j) gives J(b_e)=0, impossible by (11). Since the alternative b_e=0 would force chi=1, a matched nonhalf-integral branch with lambda order at least five is impossible outright. This is the only step that requires avoiding small branching orders. The exceptional possible orders of chi_g are 3,4,6,8 (equivalently order of lambda is 2,3,4).

### 4.2. The other profile is regular

If h is holomorphic at L and h_z is nonzero generically, its normalized row is regular and transverse, so its scalar indicial roots are 0,1. No b_e can exist.

If h_z has order r≥2, work in the graph coordinates with z transverse for the conjugate row. As in [irregular removability](hopf-irregular-removability-agent5.md), §3, either the tangential h_yy leading curvature vanishes, and that row has integer roots 0 and 1-2r, or h_yy has nonzero generic restriction and the only possible leading exponent is -r/4, from the dominant terms of T. In the latter case the only way b_e could occur is with H=-r/4<0 and a_e=0. Then m>3/2. All h second jets are bounded and its critical derivative vanishes to order r. Directly from K, its lowest order is at least H+m-2, while J has order 3H-4 with nonzero coefficient. Since H+m-2-(3H-4)=m+2-2H>0, the actual identity is impossible. Thus no b_e in the higher-critical case.

It remains that h is regular with a simple zero of h_z along L. Write h_z=x b0+O(x²), and let kappa=q h_yy|_L / b0. The normalized conjugate indicial polynomial is

    I_h(k)=4k²+4kappa k+kappa-1.

Because b_e≠0, H is a root. If a_e≠0, 0 would also be a root, giving kappa=1 and other root -1, contrary to H nonintegral. Thus a_e=0. Equation (10), with J(b_e) nonzero and e_j=lambda^j b_e, now gives chi=lambda². The other profile is regular, so chi=chi_g, lambda=chi_g^-2; consequently chi_g^5=1. It is nontrivial, hence m has reduced denominator five.

For precision one can determine the only possible exponent, not merely its character. Substitute g=x^m a0+..., h_z=x b0+..., e=x^k c0+..., k=H, into K. The leading coefficient at power x^(m+k-2), divided by the nonzero factor m q a0 b0 c0, is

    B0=(m-1)(kappa-1)/4+2k(k+m-1)
       = k(k+1)(9k+1)/(2(4k+1)),

using k+2m=3 and I_h(k)=0. To check the first equality, the leading h Hessian components (h_zz,h_zy,h_yy) are (q b0,b0,kappa b0/q); the four displayed groups in K contribute respectively (m-1)(kappa-1)/4, 2k(k-1), km, km. The denominator-cleared second equality is checked in [HopfRadical5.lean](../sims/HopfRadical5.lean). Since k has reduced denominator five, neither the denominator nor any numerator factor vanishes. The exact leading order of J is 3k-4 by (11). Equating powers gives m+k-2=3k-4, hence

    m=4/5, k=7/5, kappa=-57/55.                               (13)

The meridian of e is therefore scalar exp(2πi·7/5), a fifth root of unity, on every actual branch in this exceptional unpaired case. We do not assert local existence of a pair realizing (13). The conjugate case is obtained by interchanging coordinates and profiles. In all the other nonmatched nonhalf-integral cases that permit a solution, e is holomorphic, and chi=1.

## 5. All remaining meridians, including characteristic fibers

At a generic divisor where both valuations are integers, the profiles are locally meromorphic, and all the local Fuchsian/irregular noncharacteristic removability arguments of the two prior manuscripts apply. They require rationality of the normalized rows and moderate growth of actual branches, not rationality of the locally holomorphic amplitudes. Those conditions were checked in §2. Around such a meridian K is single valued. Hence all noncharacteristic integral-valuation divisors are removable for e.

Every vertical or horizontal fiber meets the real slice. Real regularity rules out genuine poles and nonintegral exponents there. There is a simplification of the characteristic proof using [joint first-Hopf ellipticity](hopf-joint-ellipticity-agent5.md). At a vertical fiber x=z-z0=0, if g_y is generically nonzero then its normalized row is transverse and regular; use the usual transverse Cauchy extension. If g_y vanishes along the fiber, the real crossing satisfies p=g_y=0 and g_yy=0; S=0 then forces g_zy=0. By positive even curvature and δ>0 the density at the crossing reduces to e g_zz h_yy/4=-δJ≠0. Joint ellipticity implies analytic regularity there for both inputs. Section 6 of the joint theorem gives the exact local factorization p=x^r B with r≥2 and B a unit, and h_z=(y-bar(z0))^r B*. In particular h_z is generically nonzero on the vertical fiber (there is no shared vertical critical factor), and h_yy has nonzero generic restriction.

In the notation of [characteristic rational rigidity](hopf-complete-rational-rigidity-agent5.md), §2, the generic order n of h_z is consequently zero. Its normalized conjugate row is the equation

    4x e_x+x(b_x/b)e
        +x[4b/h_yy e_tt+4b_t/h_yy e_t-b_t²/(b h_yy)e]=0,

with t=y, b=h_z a unit. The moderate-growth proof there applies: if a dominant growing exponential has nonzero tangential polar derivative, the cubic J versus linear K contradiction applies; if it is independent of t, the 4x e_x term cannot be canceled by the regular tangential terms. The sectorial argument gives moderate growth for all actual branches. The sole scalar indicial root is 0, simple, and no later root exists. Hence meridian monodromy is trivial. This proof works for every actual continuation because the normalized coefficients are rational and their local singular orders are independent of radical sheet. The horizontal case is identical. In particular this argument also simplifies the characteristic step of the real-regular rational theorem: the real analytic critical structure shows n=0 directly, not just divisibility by four.

## 6. Global contradiction

Assume no shared matched fractional divisor has reduced exponent denominator in {3,4,6,8}. This is certainly so when 3 and 4 do not divide N. On X=Y minus the round curve, the continued scalar E=e/√R is defined locally off finitely many algebraic singular divisors. At every generic meridian within X, the preceding local arguments show that on every actual branch the monodromy is multiplication by a fifth root of unity (usually 1). In the only nontrivial allowed case this is (13). There is no matrix mixing of actual branches in that case, since a_e=0. This scalar property is important: merely knowing each individual monodromy matrix has finite odd order would not suffice.

The space X is simply connected: projection to either CP¹ factor is a locally trivial affine-line bundle with contractible fibers. The fundamental group of the complement of the finitely many divisors and isolated exceptional points is normally generated by generic meridians, as in the rational proof (fill a loop by a disk in X and perturb it transverse to the smooth curves while avoiding isolated intersections). A conjugate meridian also multiplies the initial germ by a fifth root, by linearity of analytic continuation along the access path and its reverse. Consequently the entire actual monodromy orbit of E consists only of fifth-root scalar multiples of its initial germ.

The round curve itself is noncharacteristic generically and fixed by star. The generic exponents of g,h along it coincide. If they are nonhalf-integral fractional, §4.1 contradicts the hypothesis; if half-integral, §3 makes e holomorphic there; if integral, the local removability argument in §5 does so. In every possible case e extends holomorphically through the generic round curve, and is not the zero germ. Thus on a normal punctured disk at that curve E=e/√R has meridian multiplier -1. This loop lies in the regular complement within X and must therefore multiply E by a fifth root of unity. Since -1 is not a fifth root, contradiction.

This proves the stated radical obstruction, with the new necessary small matched-branch condition. It relies on the earlier author-level analytic continuation/removability proofs and the current joint elliptic theorem; all of these are available for independent review. The case where the profile has real-only removable complex singularities, additive multi-radical sums, matched low-order branch divisors, arbitrary infinite smooth spectra, and the full four-dimensional question remain open.

## 7. Exact checks

[HopfRadical5.lean](../sims/HopfRadical5.lean) kernel-checks eight supporting polynomial/integer identities, including the denominator-cleared unpaired K coefficient, the two balance equations forcing (13), the small squared-character order exclusion for 3,4 not dividing N, and the exact exceptional curvature ratio. All passed locally with Lean 4.36.0-rc2, strict kernel mode, no sorryAx. The analytic expansion, monodromy and topology arguments are proofs in prose, not claims of complete formalization. No change to the original verified-problem count.
