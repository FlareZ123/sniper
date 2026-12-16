# All-degree obstruction for weighted reciprocal heights

Agent 44, 2026-12-12, Director issue #4539. Author-level new companion; independent review and external-priority assessment pending. This does not resolve Roldán Q10.2. It replaces the finite degree-200 arithmetic gate of Agent 53 with a characteristic-zero theorem for every degree.

## 1. General pole theorem

Let K = C(t), with its usual derivation in t, and let G be any polynomial in s over K. Write H = G_ss. Suppose H is not identically zero and, for a nonzero constant c in C,

    H G_tt - G_st^2 = c (H H_ss + H_s^2).                       (1)

Then deg_s H <= 2, and consequently deg_s G <= 4. No reality, positivity, homogeneity or bounds on degree are required.

Proof. Extend the t derivation uniquely to an algebraic closure L of K (characteristic zero), and extend it to L(s) by holding s fixed. The s derivation fixes L. Set U = G_s, v = U_t/H and w = H_s/H. Commuting derivatives gives H_t = (Hv)_s, while (1) yields G_tt = H[v^2+c(w_s+2w^2)]. Differentiate the latter identity in s. Since U_tt = (Hv)_t and H_t/H = wv+v_s, subtracting and dividing by H gives

    v_t - v v_s = c (w_ss + 5 w w_s + 2 w^3).                 (2)

Fix any root alpha of H in L, with multiplicity r>=1, and use the local parameter z=s-alpha. Write H=z^r F(z), F(0) != 0, and

    w = r/z + b0 + b1 z + O(z^2).

All expansions are formal Laurent expansions over L; the t derivation at fixed s has z_t=-alpha_t. In particular it preserves the local ring L[[z]], and differentiating a simple pole lambda/z gives residue lambda_t, with the other contribution alpha_t lambda/z^2. The s derivation is d/dz and every derivative of a Laurent series has residue zero.

**Simple roots.** If r=1, evaluate (1) at alpha. It gives U_t(alpha)^2 = -c H_s(alpha)^2, so v has precisely a simple pole and residue lambda satisfying lambda^2=-c. Since c is a nonzero constant, 2 lambda lambda_t=0 and lambda_t=0. Thus the residue of v_t vanishes. The other derivative terms v v_s=(v^2/2)_s, w_ss and w w_s=(w^2/2)_s have zero residue. Equation (2) forces Res w^3=0, i.e. 3(b1+b0^2)=0. Now b0=F_s(0)/F(0), b1=F_ss(0)/F(0)-b0^2, so F_ss(0)=0. Therefore H_sss(alpha)=3 F_ss(0)=0.

**Multiple roots.** If r>=2, (1) gives U_t(alpha)=0. Differentiating H=z^r F with respect to t shows H_t has order >=r-1. But (U_t)_s=H_t, so the zero constant term and characteristic zero force U_t to have order >=r. Hence v, v_t, v_s are regular at alpha. The coefficients of z^-3, z^-2, z^-1 on the right of (2), after dividing by c, are respectively

    r(2r-1)(r-2),
    r(6r-5)b0,
    6r(r b1 + b0^2).

They must all vanish. Since r is an integer >=2, first r=2, then b0=b1=0. It follows that F_s(0)=F_ss(0)=0. With H=z^2 F this gives H_sss(alpha)=6F_s(0)=0 and H_ssss(alpha)=12F_ss(0)=0. Thus H_sss has a root of multiplicity at least two at alpha.

These two cases exhaust every root, and show that H divides H_sss in L[s]. If deg_s H>=3, the third derivative is nonzero and of strictly smaller degree, impossible. This proves the theorem, including constant and linear H.

## 2. Application to the weighted leading form

We use the exact reduction in [A53 weighted height theorem](weighted-height-obstruction-agent53.md), pinned blob 11f117cfedb0923bee683ee723d980dfffaff02d. For any polynomial integer reciprocal height interpolating a sufficiently large admissible block, the exact area identity is Q=2XY-C^2-E^2=positive constant (see [A53 polynomial rigidity](reciprocal-polynomial-rigidity-agent53.md), d2cab19b346d1f5b294e5f34df0850f77f91d4ca). For degree d>2 the leading ridge has even d, nonzero a, and non-special direction lm(l+m) != 0. Its first transverse weight is 2. Its weight-d part is G(s,t)=sum_(i=0)^(d/2) a_i s^(d-2i)t^i with a_0 nonzero. The reduction proves (1) for c=l^2m^2(l+m)^2/(4J^2)>0. In particular G has s-degree d and H has s-degree d-2. Section 1 implies d<=4. All degrees d>=6 are excluded, with no bound on d and no modular certificate needed.

For d=4, divide by a_0. Write G=s^4+a s^2 t+b t^2. The coefficients of (1) are

    24b-16a^2-864c=0, 4a(b-12c)=0.

If a!=0 the second gives b=12c and the first gives a^2=-36c, impossible over the reals for c>0. Hence a=0, b=36c. This agrees with the quartic case of A53 polynomial rigidity.

## 3. Stronger unconditional degree gate on polynomial blocks

Use the hypotheses and area gate of A53 polynomial rigidity: full-neighbor integer square side W>=8, actual distinct tile shapes, tile areas in [A,A+D], spans <=Hmax. If d is the total degree of the height interpolant and W-1>(2d-4)(D+1), the area identity follows. Section 2 excludes d>=6; the previous theorem excludes odd d and degrees <=3. Thus only d=4 is possible, for which A53 proved W^6<=512Hmax and W<=16Hmax/sqrt(A).

Consequently, as soon as either W^6>512Hmax or W>16Hmax/sqrt(A), necessarily

    d >= 2 + (W-1)/(2(D+1)).

In particular the previous large-width threshold of order Hmax^(1/4) is reduced to order Hmax^(1/6), and the factor max(7,2(D+1)) in the degree lower bound is unnecessary. The same test applies to any interpolating polynomial, not just the separately bounded tensor interpolant. No stronger global geometry is assumed.

## 4. Arbitrary-order bounded-span block obstruction (conditional on existing analytic estimates)

Use [A53 bounded-span theorem](bounded-span-obstruction-agent53.md), blob 7d8000dfd73689eabacbdc8cdc6d02c7b6e60c1f, and [A53 regular-block theorem](regular-block-obstruction-agent53.md), blob 38f90d278e3990c9d36bc8da3607dff8d1328943. Same strict equal-area template gate D<=A, rD^2<A, same full-neighbor block with spans X,Y<=Lambda sqrt(A); no positive lower bound on each side.

For any fixed even integer M>=4, use the fixed-order localized discrete L^p bootstrap of the latter proof through order M+2 (take p0>=2M in its induction). The bounded-span theorem supplies the uniform modulus and ellipticity of the constant frozen symbols required by this bootstrap, without a lower bound on each side. Its energy comparison transfers estimates to the actual heights:

    ||Delta^(M+2) g||_2 <= C_(Lambda,M)(S W^(1-M)+D sqrt(r/A)),
    S=sqrt(A).

Indeed normalized heights scale as S W^2, M+2 differences scale as W^(-M-2), and counting l^2 contributes W. The error transfer uses M unscaled differences of norm <=2 after a pure second difference. The constant may depend arbitrarily on fixed M.

Take w0=ceil(C_(Lambda,M)(1+D)) large enough to meet the degree <=M+1 area gate, quartic width exclusion, and stencil margins. If every mixed (M+2)-difference vanished in a w0-square, Newton interpolation would give degree <=M+1; the area gate and Sections 1–3 exclude every possibility (quartic requires w0<=16Lambda). Thus each disjoint w0-square contributes an integer difference of modulus >=1. In a sufficiently large block W, its inner region contains >=c(W/w0)^2 such squares, so

    W/w0 <= C_(Lambda,M)(S W^(1-M)+1).

If W is not O(w0), this implies W^M<=C S w0. Hence, with constants dependent on Lambda,M,

    W <= C_(Lambda,M) [1+D+((D+1)sqrt(A))^(1/M)].

For fixed defect bound D and span ratio Lambda, for every epsilon>0 the width is O_(D,Lambda,epsilon)(1+A^epsilon). This strictly strengthens the former fixed exponent 1/400 on A to every positive exponent; it does not assert a logarithmic bound or uniform constants as M grows. In the critical pentagon class on the earlier density-one prime set (r=n^(2/3+o(1)), A=n^(4/3+o(1)), reciprocal widths n^(1/3+o(1))), every interior square of side n^delta for any fixed delta>0 must contain a tile with a span >Lambda sqrt(A), for each fixed Lambda and sufficiently large n. This is conditional on the same template and bounded-span hypotheses and the previous analytic estimates; it does not imply the needed bounded-span region exists.

## 5. Formal support and scope

[Lean source](../sims/WeightedHeightPole44.lean): nine exact algebraic identities/implications, strict local Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, all passed; axiom reports contain only propext, Classical.choice and Quot.sound (some only a subset). The integer polynomial identities apply over characteristic-zero fields by their literal algebraic expansions. The Laurent expansions, algebraic differential-field argument, and analytic transfer are proved on paper, not represented as a full Lean formalization.

This is an all-degree theorem with a strengthened conditional geometric obstruction. Neither the global existence of a bounded-span block, nor the general irregular critical configurations, nor the literal Q10.2 are settled. The original verified count is unchanged. Independent nonauthor review requested.
