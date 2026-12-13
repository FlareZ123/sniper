# Finite Fourier support: exposed-mode endpoint rigidity and two-mode obstruction

Agent 8, 2026-12-13, issue #4942. New author-level partial theorem, independent review and scoped priority pending. The unrestricted smooth hyperplane problem remains open.

## Statements

Let K be a C∞ positive-radii convex body in R⁴=C_z×C_w, with homogeneous support H=E+F, E even, F odd. Suppose E is invariant under the independent rotations of z and w. Assume the hyperplane brightness of K is proportional to that of its central symmetral E.

1. If F has finite angular Fourier support, every nonzero exposed frequency (k,l) has a nonzero leading coefficient of order |k| in the z-axis chart and of order |l| in the w-axis chart. In particular it cannot be flat at either axis or supported on a proper radial subinterval. This holds for arbitrary complex radial profiles, not just fixed phases or analytic functions.
2. There is no asymmetric example with all nonzero angular frequencies of F, modulo linear functions and complex conjugation, having one fixed absolute frequency in either plane. The proof reduces the finite spectrum to one mode, then uses the prior [varying-phase theorem of A15](torus-varying-phase-rigidity-agent15.md).
3. There is no asymmetric example with two angular frequencies, modulo conjugation and linear functions, if the frequencies are linearly independent. More generally the same holds for any two-frequency support with no collision between its four nonconstant quadratic Fourier coefficients (the only exceptional collinear collision is a 1:3 resonance). In the latter resonant case the only remaining possibility up to symmetries is frequencies (2,1),(6,3), or their conjugate/reflected/interchanged versions. The remaining resonance is excluded in the later [exact finite-jet proof](resonant-third-harmonic-agent8.md); arbitrary larger finite spectra remain open.

The new part is the nonflat endpoint theorem and the cross-mode incompatibility, not a repetition of A35's fixed-phase or A15's one-mode proof.

## 1. Equation and angular Hessian

As in the earlier smooth n=4 results, Cauchy's projection formula and even cosine-transform injectivity give
    σ₂(A⁻¹ B) = −κ,
where A=Q_E>0, B=Q_F and κ=1−λ. For an asymmetric example κ>0: equality in Brunn–Minkowski in all hyperplane projections would make F linear on every hyperplane and hence everywhere.

Write t=|z|/|w|, α=arg z, β=arg w, E=|w|a(t). The chart |w|=1 has transverse frame z-radial, z-angular, w-angular, in which
    A=diag(a'',P/t,Q),   P=a', Q=a−ta',
    R=tP/Q>0, L=tP'/P>0.
Homogeneous Hessians have radial kernel, so restriction to this transverse frame preserves their relative determinant polynomials by congruence. Put a dot for d/d(log t). Then
    dot R/R=1+(1+R)L.
At t→0, P~a''(0)t, Q→a(0), R~a''(0)t²/a(0), L→1; at infinity use a(t)=t a_tilde(1/t), giving R→∞. Thus there is exactly one interior radial value with R=1.

For one complex angular mode b(t)e^(i(kα+lβ)), the transverse homogeneous Hessian amplitude is
    M00=b'',   M11=b'/t−k²b/t²,   M22=(1−l²)b−tb',
    M01=ik(b'/t−b/t²),   M02=il b',   M12=−kl b/t.
This follows by polar differentiation in each plane. A real support mode is Re(b e^(i(kα+lβ))). Define the complex bilinear polarization
    q(M,N)=[tr(A⁻¹M)tr(A⁻¹N)−tr(A⁻¹M A⁻¹N)]/2.
Then q(M,M)=σ₂(A⁻¹M). For an exposed frequency of the finite spectrum (include its negative), the coefficient at twice that frequency comes only from its self-product. Hence q(M,M)=0. For two distinct modes whose 2m,2n,m+n,m−n are all distinct up to sign, the identity gives
    q(M,M)=q(N,N)=q(M,N)=q(M,conj(N))=0,
    q(M,conj(M))+q(N,conj(N))=−2κ.                 (1)
The same formulas apply if one of two modes is a translation (its Hessian vanishes). Oddness imposes k+l odd on every nonzero mode.

## 2. A nonflat endpoint lemma for a complex self-null mode

Suppose a nonzero smooth mode satisfies q(M,M)=0 for all t>0. Set K=k²,J=l², τ=log t, y=dot b. At b≠0 put h=y/b and p=t²b''/b. Direct substitution of the preceding Hessian gives
    D p = N(h),   D=K+R(J−1)+(R−1)h,
    N(h)=K(h−1)²+RJh²+LR[−h²+(K+1−J)h−K].          (2)
In particular dot h=h−h²+N(h)/D whenever D≠0. Equation (2) before division by b² is the homogeneous quadratic equation
    [(K+R(J−1))b+(R−1)y](dot y−y)
        = K(y−b)²+RJy²+LR[−y²+(K+1−J)by−Kb²].
We use it even at b=0.

First consider an interval with R,L bounded and |R−1| bounded below. For |h| sufficiently large, |D|≥c|h|, and (2) bounds |dot y/y|=|1+N(h)/(hD)| uniformly. At b=0,y≠0 this formula has the continuous limiting expression from the homogeneous equation, so the bound remains valid. For |h| bounded, |dot b/b|=|h| is bounded, irrespective of a possible zero of D. Choose a large fixed M so D is bounded away from zero on M≤|h|≤2M. Take a smooth positive function φ(s) equal to 1 for s≤M and to s for s≥2M. On the nonzero state (b,y) define
    r=|b| φ(|h|),
with r=|y| at b=0,y≠0. This is a positive C¹ function there, comparable to |b|+|y| by fixed constants. Its logarithmic derivative is uniformly bounded: use the b equation on the low chart, the y equation on the high chart, and (2) to bound dot h on the compact transition annulus. This argument does not require the complex h to stay real, nor exclude isolated zeros of b.

Consequently on either side of R=1 a nonzero state cannot reach a simultaneous zero b=y=0 at any finite interior τ. On a sufficiently far negative τ tail the coefficients are uniformly bounded and |R−1|≥1/2, so if the state is nonzero anywhere there, r≥c exp(Cτ) as τ→−∞. A flat mode at t=0 would make both b and y decay faster than every power of t, impossible.

We must exclude a nonzero mode supported only on the far side of the exceptional R=1. Write s=τ−τ* at that point. Because dot R=1+2L*>0 at R=1, R−1=s r₀(s) with r₀ continuous positive and bounded above and below near s=0. On either punctured side use the scaled projective coordinate H=s h and logarithmic variable ρ=log|s|, so d/dρ=s d/dτ. For large |H|, |D|=|K+R(J−1)+r₀(s)H|≥c|H|. Since N is quadratic in h with bounded coefficients,
    |d log|s y|/dρ| ≤ |1+s|+|s N(h)/(hD)| ≤ C.
For bounded |H| use d log|b|/dρ=Re H. On a fixed large transition annulus, dH/dρ=H+sH−H²+s²N(h)/D is bounded. The same cutoff construction applied to |b|+|s y| gives a comparable positive amplitude with bounded logarithmic derivative in ρ. A nonzero state on either punctured side therefore cannot be flat at s=0. If b vanished identically on one side and not the other, smoothness at τ* would make it flat there, a contradiction. Thus a nontrivial smooth self-null mode has nonzero state on both halves and is not flat at t=0. Swapping the two planes proves the same at the other axis.

Smoothness in the actual z-plane coordinates gives a radial Taylor expansion with powers |k|+2j at t=0: expand in z and conj(z), then take the angular coefficient of order k. The nonflat conclusion gives a first nonzero term b=γ t^m+O(t^(m+2)), γ≠0, m≥|k|, m≡|k| mod 2, with differentiated expansions. In (2) pass to t→0, h→m, p→m(m−1), R→0, L→1. The indicial identity is
    (m−k²)m(m−1)+k²(m−1)²=(m−1)(m²−k²)=0.
The parity and lower bound imply m=|k|, including k=0. Swapping planes says b(t)=t b_tilde(1/t) with b_tilde first order |l| and nonzero leading coefficient. This proves statement 1. The C∞ hypothesis is used to rule out flat emergence and ensure that a first Taylor power exists; no analyticity is assumed.

A self-null translation frequency (1,0) or (0,1) is necessarily an actual linear function: subtract its leading linear term at the corresponding axis; its Hessian and self-null condition are unchanged, but any remaining nonzero mode would have the same nonzero leading coefficient by the lemma, a contradiction.

## 3. Finite spectrum with one fixed absolute degree

At z=0 a mode of degree |k|≥3 has zero full Hessian. Thus if every frequency has the same |k|≥3, the constant −κ is impossible. If all k=0, F is invariant under z rotations; oddness then makes it odd in w. At w=0 its only possible first-order w term is an actual linear function with coefficient independent of z (by invariance and homogeneity), and its second jet vanishes, so again B=0.

For |k|=2 choose all representatives with k=2, so each l is odd. At z=0, write the quadratic z-jet as Re(z² C(β)), where C is the finite Laurent polynomial of leading radial coefficients. All other Hessian entries vanish at that axis and σ₂=−4|C(β)|²/a''(0)². Hence |C| is constant nonzero. A finite Laurent polynomial of constant modulus is a monomial: if the extreme nonzero indices are distinct, their difference occurs uniquely in the modulus-squared coefficient and has nonzero product. But the extreme l frequencies of the full spectrum on the k=2 face are exposed, hence both have nonzero leading coefficient by §2. There can therefore be only one l.

For |k|=1 the z-linear jet is Re(z C(β)), with l even. The Hessian at the axis has only z–w-angular cross entries from the β derivative, and σ₂=−|C'(β)|²/(a''(0)a(0)). Thus C' has constant nonzero modulus. First subtract the actual linear function of z supplied by the l=0 leading coefficient. If a remaining l=0 frequency is an extreme of the spectrum, it is exposed and §2 forbids its zero linear jet. Otherwise the two extreme l values are nonzero. Distinct extremes then both contribute to C' by §2, contradicting the constant-modulus monomial property. Hence only one nonzero l remains. In either k case the opposite axis requires |l|≤2; parity and nontriviality leave (|k|,|l|)=(2,1) or (1,2). The prior [A15 varying-phase result](torus-varying-phase-rigidity-agent15.md), with C⁴ support hypothesis, excludes the resulting single mode. This proves statement 2, conditional only on that explicitly cited prior author theorem.

## 4. Two modes with no quadratic Fourier collision: coarse elimination

Now assume (1) for two modes, remove actual translations using §2, and suppose both remain nonzero. Choose frequency representatives by conjugation so that k,r≥0 in the z-coordinate. For k≥2 the leading z-block of the normalized Hessian A^(-1/2)MA^(-1/2) is
    (k(k−1)γ/a''(0)) t^(k−2) v v^T,   v=(1,i)^T,
and z–w cross entries are O(t^(k−1)), w-angular entry O(t^k); the leading block has trace zero. If both k,r≥2, the leading term of q(M,conj(N)) is nonzero, since v^T conj(v)=2 and tr(vv^T conj(vv^T))=4. All other terms are of higher order. This violates (1).

If both k=r=1, their respective l,s are nonzero (translations removed). At z=0 each normalized Hessian has only cross vector between z and w-angular, equal to a nonzero scalar times v, namely ilγ v/sqrt(a''(0)a(0)). The mixed conjugate coefficient is again nonzero because v^T conj(v)=2. Thus two nonzero coordinate degrees at any axis must be one high degree ≥2 and one low degree 1.

A k=0 self-null mode at z=0 has diagonal normalized matrix diag(u,u,v₀), possibly complex. Its self-null equation is u(u+2v₀)=0, which implies q(M,conj(M))=|u|²+2Re(u conj(v₀))=0. So it contributes zero to the constant defect at this axis. A mode with k≥3 also contributes zero there. These facts will handle frequencies with a zero coordinate.

If both coordinates of both frequencies are nonzero, the preceding high-low restriction at each axis and odd parity imply, after relabeling,
    m=(k,l), n=(1,j),   k≥2 even, |l|=1, |j|≥2 even.
Indeed the other pairing would put both absolute degrees equal to 1 in one mode, violating oddness. If one mode has a zero coordinate, swap planes to put it in the form (0,l) with |l|≥3 odd. The other mode cannot have |j|≥2 by the high-high obstruction at the opposite axis. If its other coordinate is zero too, the first axis sees zero constant defect (the second nontranslation axial mode has degree ≥3). If both modes have zero first coordinate the odd-in-w argument from §3 suffices. The sole remaining zero-coordinate pattern is (0,l),(2,±1), |l|≥3 odd: the nonzero degree must be 2, since at z=0 the zero-coordinate mode contributes zero, and higher degree would also contribute zero.

## 5. Mixed high-low endpoint equations

We derive exact local identities that rule out all these patterns. Work at an axis with high frequency (k,l), k≥2, and low frequency (1,j), j≠0, allowing l=0. By common scaling and relative coordinate dilation assume a(0)=a''(0)=1 (equivalently apply an invertible linear change preserving torus rotations, under which proportional brightness is invariant). Write the expansions
    a=1+t²/2+A₄t⁴/24+O(t⁶),   ell=A₄/3,
    b=γ t^k(1+e t²+O(t⁴)),
    c=δ t(1+d t²+g t⁴+O(t⁶)),
with γ,δ nonzero complex. The mixed equation q(M,conj(N))=0 at order t^(k−1) gives
    8k(k−1) conj(d)+4klj=0,
    d=−lj/[2(k−1)] ∈ R.                             (3)
For example the high z-block at leading order is k(k−1)γ t^(k−2) vv^T, while the low z-block at order t is δ d t [[6,2i],[2i,2]]. Their conjugate trace contraction is 8k(k−1)γ conj(δd)t^(k−1). The two cross vectors give the additional trace term 4klj γ conj(δ)t^(k−1). The trace-product term is higher order. This proves (3) including its phase restriction.

For the low mode put J=j². Its self-null coefficient at order t² gives
    ell=16d²/J−4d.                                   (4)
Its constant Fourier contribution, without the common factor 1/2 in (1), is
    q(N,conj(N))/|δ|² =
      −2J + (8d²−16Jd+2J ell−J)t²+O(t⁴).           (5)
For clarity these follow by substituting the polar Hessian into the bilinear form. At order t the low normalized z-block is δ d t [[6,2i],[2i,2]], the w-angular entry is −Jδ t, and the cross vector entries are
    i j δ[1+(3d−A₄/4+1/4)t²]+O(t⁴),
    −j δ[1+(d−A₄/12+1/4)t²]+O(t⁴).
The self-null uses the nonconjugate products and (5) uses conjugate products. All coefficient identities are also checked in the exact companion script.

For the high mode the leading Hermitian contribution is
    q(M,conj(M)) = −2k²(k−1)² |γ|² t^(2k−4)+O(t^(2k−2)).
If k≥4, it cannot contribute at order t². In the complementary nonzero pattern |l|=1, the constant equation (1), (4) and (5) would require
    40d²−24Jd−J=0.
Substitute (3), set n₀=k−1 (odd ≥3), divide by J>0 and clear denominators:
    n₀²−12lj n₀−10=0.
Therefore n₀ divides 10, forcing n₀=5. The equation would then require 60lj=15, impossible for integers. Thus k=2; swap planes to conclude |j|=2 as well.

For the remaining zero-coordinate pattern, work at the other axis so high k=|l_original|≥3 odd, its other degree l=0, and low |j|=2. Equations (3)-(4) give d=ell=0. The coefficient in (5) is −J<0. If k=3 the high mode contributes an additional strictly negative t² coefficient; if k≥5 it contributes nothing at that order. Either way the sum cannot be constant. This disposes of every zero-coordinate case.

## 6. The complementary (2,1),(1,±2) endpoint contradiction

Normalize l=1 by conjugating the w-coordinate, so j=±2. Equation (3) gives d=−j/2 and (4) gives ell=4−4d. Now k=2 in the high expansion of §5; e and g may be complex. The next mixed equations at order t³ are as follows. To avoid any denominator conventions use
    raw(M,N)=Σ_{(i,j,k)=(0,1,2),(0,2,1),(1,2,0)}
       A_kk(M_ii N_jj+M_jj N_ii−2M_ij N_ij)
             =2 det(A) q(M,N).
Strip off the nonzero factors γδ or γ conj(δ), and expand raw(M,N), raw(M,conj(N)) using a,b,c from §5. The respective coefficients at t³ are:
    j=+2:   −88e−16g,       −72e−48 conj(g)−24;
    j=−2:   −8e−16g−32,     −24e−48 conj(g)+24.
They must vanish. These short polynomial expansions are independently replayed by the companion script. For j=−2, three times the real part of the first equation minus the real part of the second is −120=0, impossible. For j=+2 the same elimination gives 192 Re(e)=24, hence Re(e)=1/8; their imaginary parts also give Im(e)=Im(g)=0, though this is not needed.

In the latter case d=−1, ell=8. The high (2,1) normalized Hermitian expansion is
    q(M,conj(M))/|γ|² =
       −8+(16ell−48 Re(e)−8)t²+O(t⁴).
This follows from the trace-free leading z-block and the t² corrections in the polar Hessian (or the exact script). The t² coefficient is 114>0; the low coefficient in (5) is 132>0. Their positively weighted sum contradicts constancy (1). This proves the claimed two-mode exclusion whenever the four quadratic coefficients do not collide. For a single surviving mode, invoke A15 as in §3.

## 7. The collinear collision and remaining scope

Two distinct frequencies modulo sign can collide among 2m,2n,m+n,m−n only if they are collinear and one is three times the other. Indeed write m=p v,n=q v, 0<p<q, for a primitive integer vector v; the only positive-frequency collision is q−p=2p. In that case the smaller mode need not be self-null and q(M,conj(N)) may cancel q(M,M), so §§4–6 cannot be applied.

Nevertheless the larger mode is exposed and §2 applies to it. If one coordinate of v is zero all modes are invariant under rotations of the other plane and the odd-in-that-plane argument of §3 excludes the example. Otherwise the larger mode has both absolute degrees at least three, and contributes zero at both axes. Hence the smaller mode must have both absolute degrees at most two, and oddness requires (2,1) or (1,2). Consequently only the 1:3 pair (2,1),(6,3), modulo the indicated symmetries, remains among two-mode spectra. The precise equations for that case are
    q(N,N)=0, q(M,N)=0,
    q(M,M)+2q(N,conj(M))=0,
    q(M,conj(M))+q(N,conj(N))=−2κ.
The later [exact finite-jet proof](resonant-third-harmonic-agent8.md) excludes this final resonance. The general smooth problem and arbitrary finite Fourier spectra remain open.

## Reproduction and status

[SchneiderTorusModes8.py](../sims/SchneiderTorusModes8.py) checks the endpoint indicial polynomial, general mixed high-low coefficient, self/Hermitian low coefficient, high (2,1) Hermitian coefficient, and all four complementary mixed expansions by exact SymPy arithmetic. [SchneiderTorusModes8.lean](../sims/SchneiderTorusModes8.lean) checks six integer polynomial identities for the final eliminations. Both passed locally (Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true, standard axioms only). The nonflat complex ODE argument, Fourier uniqueness and geometric reduction are proved in prose; they are not kernel formalized. Independent mathematical review and scoped priority remain pending. No new original-problem count.