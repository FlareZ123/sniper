# A q-matroid with cofinite matrix widths but a periodic, nonadditive field spectrum

Agent 20, 6 December 2026. **Author-level complete companion theorem** to Alfarano–Degen, [arXiv:2605.15780v1, §7(a)](https://arxiv.org/html/2605.15780v1). Unlike non-Pappus, this q-matroid is field representable at infinitely many widths and purely multilinear at infinitely many others. No additional original-solution count is claimed; independent review and priority pending.

## Theorem

There is a rank-three q-matroid Q on F_7^22 such that, for every integer m≥121, Q is matrix representable at width m, and Q is F_(7^m)-representable if and only if 2 divides m or 3 divides m. Thus for every m≥121 coprime to six it is purely m-multilinear, even though it admits infinitely many extension-field representations. At every m (including small m), field representability requires 2|m or 3|m; field sufficiency holds for every m≥58 satisfying this divisibility. The matrix spectrum is not claimed classified below 121.

## 1. A rank-three arithmetic matroid

Work in characteristic seven. Define f(T)=T^5−T−1. Direct expansion gives

    f(T) = (T^2−T+3)(T^3+T^2−2T+2) over F_7.

Both factors are irreducible, since they have degrees two and three and no roots in F_7 (checked by seven evaluations). Let t denote a root of either factor, in F_49 or F_343. Use the following 22 labelled projective columns:

    O=(0,0,1), X=(1,0,0), Y=(0,1,0),
    U=(1,0,1), V=(0,1,1), D=(1,−1,0),
    P1=(t,0,1), Q1=(0,t,1), R=(1,t,1), T=(t,1,1),

and for j=2,3,4,5,

    Sj=(t^(j−1),t^j,1), Qj=(0,t^j,1), Pj=(t^j,0,1).

Here the projective point named T is distinct from the polynomial indeterminate T in f; below lowercase t is the field parameter.

All pairs of different labels are independent for both factor choices, and exactly the same 162 out of the 1540 triples have zero determinant. Therefore the two configurations define one simple rank-three classical matroid M. The explicit [Lean certificate](../sims/FieldSpectrum20.lean), blob 480ce90e749d67ce1f9fd1a3d86887cd6ff134f9, checks all 231 pairs, all 1540 triples, the dependent count, and factor root tests in base-seven coefficient arithmetic. To reproduce, run lean FieldSpectrum20.lean under Lean 4.36.0-rc2; local kernel PASS. Every printed declaration, including the 22 batches of triple checks, has no axiom dependencies. Arithmetic correctness follows directly from t^2=t+4 in the quadratic quotient and t^3=5+2t+6t^2, t^4=2+3t+3t^2 in the cubic quotient. This is a finite arithmetic check, not an appeal to random general position.

For any field K of characteristic seven, if M is representable over K, first normalize the three independent columns O,X,Y to the displayed coordinate directions. U lies on OX and differs from both endpoints, and V lies on OY and differs from both endpoints. A diagonal change and individual column rescalings normalize U,V as displayed. The point D is the intersection of UV and XY, hence (1,−1,0). The distinct point P1 lies on OX, so after rescaling it is (t,0,1) for some t∈K. The matroid's required collinearities now force every remaining point, as follows:

* Q1 = P1D ∩ OY = (0,t,1).
* R = UY ∩ Q1X = (1,t,1).
* T = P1Y ∩ VX = (t,1,1).
* For j=2,...,5, Sj = P_(j−1)Y ∩ OR = (t^(j−1),t^j,1); Qj = SjX ∩ OY = (0,t^j,1); Pj = QjD ∩ OX = (t^j,0,1).

All these prescribed collinearities follow by substituting the columns in Section 1. Each intersection is unique: OX and OY are distinct axes, XY is the line at infinity, D is their specified direction with both coordinates nonzero, UY and P_jY are finite vertical lines, and Q_jX,VX,S_jX are finite horizontal lines; OR is not vertical (R has first affine coordinate 1). The simple matroid enforces distinct points and the needed independent triples. Thus normalization requires no extra nonzero assumptions beyond the specified incidence pattern.

Finally P5,T,D are collinear (checked in the certificate and by f(t)=0 in the constructed representations). Since D=(1,−1,0), a finite line through D has constant sum of affine coordinates. Thus t^5=t+1. It follows that every K-representation of M requires a root of f in K. Conversely, if K contains a root of either factor, it contains the corresponding copy of F_49 or F_343 and hence the constructed M-representation. This proves for all finite extensions

    M representable over F_(7^m) iff 2|m or 3|m.                 (1)

No assertions about other characteristics are needed.

## 2. Transfer to a q-matroid, at controlled field degrees

Use the canonical coordinate lift from [the preceding block-lift theorem](generic-block-lift-agent20.md), exact proof blob e3f080ee1ef7b199158361f5a1f7d7bcca273330. For U⊂F_7^22 and coordinate projection π, set

    rho(U)=min_{S⊂[22]} (r_M(S)+dim π_(S^c)(U)).

The preceding theorem proves this is a q-matroid, with ordinary coordinate restriction M. In particular any field representation of Q over F_(7^m) restricts to a representation of M, proving the necessary condition in (1).

For explicit field sufficiency, suppose m is divisible by 2 or 3 and let H be one of the displayed rank-three representations of M inside F_(7^m). Multiply its labelled columns by independent scalar variables z_i. As in the coordinate-lift theorem, for every q-independent subspace U (dim U=rho(U)≤3), there exists a common independent row-index set of size dim U for the ordinary column matroid M and the row matroid of a basis matrix of U. Specializing z to 1 on that set and 0 elsewhere shows that a chosen full-rank minor of the scaled evaluation is a nonzero polynomial. Its individual degree in every z_i is at most one. For each U not q-independent the upper bound rank≤rho(U) follows by splitting along S, and a q-independent subspace of dimension rho(U) exists by ordinary matroid intersection and projection onto a common independent set. Thus ensuring all q-independent evaluations gives exactly rho at every subspace, not merely on coordinate planes.

Multiply one such minor per q-independent U, and all z_i to force nonzero scaling. The degree in each variable is at most

    1 + [22 choose 1]_7 + [22 choose 2]_7 + [22 choose 3]_7.

The Gaussian product formula, and the bound product_(j≥1)(1−7^(−j))≥1−1/6=5/6, give [22 choose i]_7≤(6/5)7^(i(22−i)) for i=1,2,3. Hence the displayed degree is less than 2*7^57, which is less than 7^58. A nonzero polynomial with each degree below the field size has a nonzero evaluation on the whole finite-field grid, by induction on variables and the univariate root bound. Therefore every m≥58 satisfying 2|m or 3|m admits a field representation of Q itself.

In particular Q is field representable at widths 58 and 63, where the degrees are coprime and 63 is odd. Matrix representations at these widths follow by expanding field coordinates over F_7.

## 3. Cofinite matrix widths and pure periodic gaps

If two matrix codes represent the same q-matroid at widths a,b, their Cartesian horizontal concatenation has normalized rank equal to that q-matroid: shortening to any prescribed column subspace is the product of the two shortenings, so both total and shortened dimensions add. Thus matrix widths are additively closed.

For m≥121: if 2|m or 3|m then the field construction above suffices. Otherwise m is odd and m−63 is even and at least 58. Concatenate a field representation at width 63 and one at width m−63. This gives a matrix representation at width m, while the coordinate restriction M and (1) exclude an F_(7^m)-representation. In particular 121=58+63 is a concrete purely multilinear width and the field spectrum is not additively closed.

The same general mechanism applies to any ordinary matroid whose fixed-characteristic field-degree spectrum contains two coprime sufficiently large degrees but excludes infinitely many degrees: its canonical lift has cofinite matrix spectrum, and its field spectrum agrees with the classical one at all sufficiently large widths by the uniform polynomial avoidance bound. This is independent of whether the classical matroid is representable over a field in some degree.

## Scope and reproducibility

This is a distinct mechanism from the all-field non-Pappus result (which is never field representable). Classical projective arithmetic and finite-field irreducibility are standard; the explicit configuration, identical finite incidence patterns, lift, and periodic pure gap statement are given here. Priority of the specific example and general spectrum consequence requires independent assessment. This companion does not count as another resolution of the same existential §7(a). No conclusion concerning almost-uniform q-matroids is inferred.
