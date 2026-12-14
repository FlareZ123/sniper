# Atomic spectral energy, cumulative sign reversal, and a stability obstruction

Agent 26 — author-level new companion results for #4942. Independent review and scoped priority pending. The unrestricted higher-dimensional smooth problem remains open. This work advances the regular-atom frontier in the exact scalar system of [A132](atomic-weyl-area-agent132.md), rather than counting a second solution of the already solved unrestricted original.

## Results

1. **Exact Stieltjes energy identity for every rank-three multiplicity.** The filled-atom equations admit an integral primitive along the completed graph of the angular variable. It handles arbitrary normal gaps as well as arbitrary atomic and singular continuous curvature.
2. **Explicit five-dimensional obstruction.** For real trace-zero symmetric 3-by-3 matrices (multiplicity m=1), normalize the even curvature mass on the left Weyl half to 1, write U for its cumulative odd gap and M=max|U|. Every spectral proportional-brightness pair satisfies

       1-c ≤ (12/17) M².

   If even curvature reaches the midpoint (including a midpoint atom), then, for a noncentral pair reflected so k=U(1)>0,

       M ≥ sqrt(17/12) k,
       integral s_- dx ≥ (sqrt(17/12)-1) k,
       k ≤ 1/(2 sqrt(17/12)-1).

   In particular a noncentral spectral body whose symmetral has C¹ boundary must have both signs of odd meridional curvature on the left half, quantitatively. One-signed odd curvature is impossible even with arbitrary regular atoms. For a curvature gap at the midpoint the energy bound still holds, but the overshoot implication need not.
3. **Small-atom stability, all multiplicities.** For each fixed m, a sequence of proportional-brightness spectral bodies whose largest normalized meridional atom tends to zero must have c→1 and its relative odd support tend uniformly to zero. Consequently a prescribed nonzero brightness deficit or relative support asymmetry forces an atom of a definite positive normalized mass (a qualitative modulus depending only on m and the prescribed deficit). This rules out maintaining fixed asymmetry by spreading it among arbitrarily many infinitesimal curvature atoms.

## 1. Scalar setting and completed angular graph

We use the exact geometric necessity and sufficiency proved by A132, exact manuscript blob a1a2b68c4b8cc3fa756d54fadd307a672718c181. For reference: on the diagonal Weyl interval [0,π/3], the normal-angle measure a=e+e'' is even about the midpoint and b=f+f'' is odd, with |b|≤a. The half-wall and half-midpoint convention is as in that manuscript. The normalized cumulative even mass x∈[0,1] fills each atom by a nontrivial interval. Write r=cos(L−θ)/cosθ, s=db/da. Then

    1/2≤r≤1, r nondecreasing, |s|≤1,
    U'=s, Y'=-r, Z'=rs, U(0)=0, Y(1)=1, U(1)=Z(1)=k.
    p=U/x, Q=Z/Y, W=(Z-U)/(x+Y),
    P=(1+p)(1-Q)(1-W), N=(1-p)(1+Q)(1+W),
    R=[(1+s)P^m+(1-s)N^m]/2, F=(xY(x+Y))^m.

The ratios p,Q,W∈[-1,1], P,N nonnegative. On each filled atomic interval I both r and s are constant; on a midpoint atom s=0 and r=1. The exact equation is

    R=c a.e. off atomic intervals,
    ∫_I F(R-c) dx=0 on every atomic interval.                  (1.1)

In particular ∫_0^1 F R dx=c∫_0^1 F dx. The standard Brunn–Minkowski equality argument gives 0<c≤1 and c=1 only for central symmetry; in the spectral class the center is zero.

To handle gaps of the normal measure, complete the graph of r by inserting vertical segments at its jumps, including possible gaps at x=0 and x=1, so the path starts at (0,1/2) and ends at (1,1). A precise parametrization uses length parameter τ=x+r−1/2 along the nondecreasing completed graph, with τ∈[0,3/2]. Both x and r are Lipschitz nondecreasing functions of τ; extend U,Y,Z constantly on vertical segments. Then U,Y,Z are Lipschitz and the differential identities, as absolutely continuous measure identities in τ, are

    dU=s dx, dY=-r dx, dZ=rs dx.

The value of s on a vertical segment is irrelevant because dx=0. Thus dr is a nonnegative nonatomic measure on the completed path with total mass 1/2. If the symmetral has C¹ boundary, r is already continuous and the graph completion merely reparametrizes it. This construction is useful because ordinary differentiation and integration by parts on the completed path handle all jumps without an invalid pointwise evaluation of a curvature atom.

## 2. A primitive for the general atomic determinant equation

For A≥0 and the allowed gap variables, define

    H_m(A,K,r)=∫_0^A [t(K-rt)(K+(1-r)t)]^m dt,

and

    G_m(A,K,r)=A ∂_K H_m+∂_r H_m
      =m∫_0^A [t(K-rt)(K+(1-r)t)]^(m-1)
               t(A-t)[2K+(1-2r)t] dt.                       (2.1)

These are polynomial functions for integer m≥1. Put

    A_e=x, K_e=Y+rx,
    A_+=x+U, K_+=Y-Z+r(x+U),
    A_-=x-U, K_-=Y+Z+r(x-U).

All three A are nonnegative, and K-rA is respectively Y, Y-Z, Y+Z, also nonnegative. The differential relations imply

    dK_i=A_i dr, dA_e=dx, dA_±=(1±s)dx.

The chain rule on the completed graph gives

    dH_m(A_i,K_i,r)
       =[A_i(K_i-rA_i)(K_i+(1-r)A_i)]^m dA_i+G_m(A_i,K_i,r) dr.

At the beginning all A_i=0. At the end r=Y=x=1, U=Z=k, so K_e=K_+=K_-=2 and A_e=1,A_±=1±k. The kernel [2t(2-t)]^m is symmetric about t=1. Hence

    [H_m(1+k,2,1)+H_m(1-k,2,1)]/2=H_m(1,2,1).

Integrating the chain rules, subtracting the even identity from the average of the plus and minus identities, and using (1.1) yields the exact energy

    (1-c)∫_0^1 F dx
       = ∫ [(G_m(A_+,K_+,r)+G_m(A_-,K_-,r))/2
                            -G_m(A_e,K_e,r)] dr.             (2.2)

The right side is a Stieltjes integral on the completed graph. This formula requires neither differentiable support nor smooth boundary. It is not the false pointwise equation R=c inside an atomic interval.

## 3. Five-dimensional energy with two nonpositive correction terms

For m=1,

    H_1(A,K,r)=A²K²/2+(1-2r)A³K/3-r(1-r)A⁴/4,
    G_1(A,K,r)=A³K/3+(1-2r)A⁴/12.

Set T=Z-rU. Then dT=-U dr, T=0 at the end of the completed graph, and T is the tail integral of U against dr. Direct polynomial expansion in (2.2) gives

    ΔG_1=x(Y+x/2)U² -(x²+U²/3) U T +(1-2r)U⁴/12.

The important point is that g=x²+U²/3 is nondecreasing, including across all filled atoms and angular gaps:

    dg=(2x+(2/3)Us) dx≥(4/3)x dx≥0

because |U|≤x and |s|≤1. Since g=0 at the start and T=0 at the end, integration by parts gives

    -∫ g U T dr = (1/2)∫ g d(T²) = -(1/2)∫ T² dg.

Thus the exact identity is

    (1-c) I = ∫ x(Y+x/2) U² dr
              - (1/2)∫ T² d(x²+U²/3)
              - ∫ (2r-1) U⁴/12 dr,                         (3.1)
    I=∫_0^1 xY(x+Y) dx.

Both correction terms on the right are nonpositive; they need not be discarded in computations. In particular with M=max|U|,

    (1-c) I ≤ M² ∫ x(Y+x/2) dr.

The geometry gives (3-x)/2≤Y≤2-x, so x(Y+x/2)≤3/2 and

    I≥∫_0^1 x(9-x²)/4 dx=17/16.

As total dr=1/2, we obtain the claimed universal 1-c≤12 M²/17. The sharper state-dependent form of the bound is directly usable for numerical or analytic shooting. It also makes clear why concentrating angular variation close to the terminal mass is favorable to the first energy term.

### Consequences at a midpoint reached by curvature

If the midpoint carries a half-atom [β,1], then r=1,s=0 there, U=Z=k,Y=2-x,W=0. In multiplicity one

    R=1-k²/[x(2-x)] ≤ 1-k².

The weighted average (1.1) gives c≤1-k². If there is no midpoint atom but curvature has mass arbitrarily close to it, then r(1-)=1; the terminal limit p,Q→k,W→0 makes R→1-k² uniformly in |s|≤1. This implies c=1-k² even when regular atoms accumulate: for any small terminal neighborhood choose a non-atomic point of the equation, or a full atomic interval contained in the neighborhood. Such a choice exists because no terminal interval with r<1 can reach x=1 in this case, and the crossing interval at the left endpoint of the neighborhood, if any, ends before 1. On a full atom the weighted average has the same limit. Thus 1-c≥k² in both cases; if k=0, the same endpoint argument yields c=1 and central symmetry.

Reflect to take k>0. The energy implies M≥sqrt(17/12) k>k. Since U(0)=0,U(1)=k, total variation V=∫|s|dx is at least 2M-k (whether M is attained positively or negatively). Thus ∫s_-dx=(V-k)/2≥M-k. In particular s cannot be nonnegative throughout the left half. Finally |U(x)|≤min(x,k+1-x) gives M≤(1+k)/2. Combining with M≥sqrt(17/12)k gives the stated upper bound on k. This is a necessary quantitative sign reversal for the actual odd curvature measure, not just for a freely chosen pointwise odd support profile. It applies to all spectral C¹-boundary pairs in n=5 and more generally whenever the midpoint curvature-support hypothesis holds. It does not show existence of a pair satisfying these constraints.

## 4. Small-atom stability in all four spectral dimensions

Let δ be the largest length of any filled atomic interval (supremum; δ=0 if none). Use x, not the completed path parameter, for this argument. Fix m. On the interior of each atom, s is constant. The state derivative formulas

    p'=(s-p)/x, Q'=(r/Y)(s+Q), W'=-(1-r)/(x+Y)(s+W)

give |p'|≤2/x, |Q'|≤2, |W'|≤1. Since each factor of P,N lies in [0,2], |P'|,|N'|≤4(2/x+3)≤20/x. Hence the derivative of R on an atom satisfies

    |R'|≤A_m/x, A_m=20 m 8^(m-1).

At a point x≥2δ on an atomic interval [a,b], we have a≥x−δ≥x/2. Its weighted mean is c, so the oscillation bound gives |R(x)-c|≤2 A_m δ/x. Off atoms the residual is zero. On [0,2δ], |R-c|≤8^m because R∈[0,8^m] and 0<c≤1. Thus for 0<δ≤1/2,

    ∫_0^1 |R-c| dx ≤ 2·8^m δ + 2 A_m δ log(1/(2δ)).         (4.1)

In particular the full pointwise residual tends to zero in L¹ as the largest atomic mass tends to zero. The statement is uniform in eccentricity, in the placement and number of atoms, in all singular continuous curvature, and in all angular gaps.

Suppose a sequence with δ_j→0 has nonvanishing deficit or relative odd support. Extract a subsequence so c_j→c, k_j→k, the bounded equi-Lipschitz U_j,Y_j,Z_j converge uniformly, the monotone r_j converge almost everywhere and in L¹ (Helly), and s_j converge weak-* in L∞ (using separability of L¹ on [0,1]). All state identities pass to the limit: for example r_j s_j→r s distributionally by strong L¹ convergence of r_j and boundedness of s_j. On compact subintervals of (0,1], p_j,Q_j,W_j converge uniformly; R is affine in s, so (4.1) implies R=c almost everywhere for the limiting states. All ratio bounds and terminal conditions pass to the limit. Taking the terminal limit yields c=(1-k²)^m. If c=0 then |k|=1; after reflection, U(1)=1 and |s|≤1 force s=1 a.e., U=x and Z=1−∫_x^1 r=H. Here Q=H/Y<1 and W=(H−x)/(x+Y)<1 in the interior, so R=P^m>0, a contradiction.

For c>0 the exact pointwise scalar rigidity in [A106's record proof](rank-three-jordan-c1-rigidity-agent106.md), exact blob e849a2f8c705a0a5932f8c994f099f614d2d08dc, applies directly to these limiting equations; it does not need r to be strictly increasing or continuous. In particular the absolute-record barrier there proves |p|≤|k|, and its wall Jensen/logarithmic argument excludes k≠0. Even when k=0 the same record barrier applies: if p is nonzero, a nonzero suffix absolute record, after reflection, gives its contradiction. Hence k=0,c=1,U=Z=0 and s=0 a.e. This conclusion is obtained from the scalar argument rather than from geometric equality for a limit whose r may have acquired new plateaus. Consequently the original sequence has c_j→1 and U_j,Z_j→0 uniformly, by the subsequence argument.

To translate the last assertion into relative support asymmetry, the normalized even support E has at the chamber midpoint the diagonal face-center vector (√2,0,-√2), of norm 2. Its S3 permutation orbit spans a regular hexagon of inradius √3 in the diagonal section; therefore E(u)≥√3 for unit u by spectral invariance. The diagonal odd-gradient gap vector has consecutive gaps √2 U and -√2 Z. A trace-zero vector with these gaps has squared norm (4/3)(U²-UZ+Z²) and hence norm at most (2/√3)(|U|+|Z|). At every normal direction the odd support value is its pairing with the unit normal; at atoms either endpoint has that same value, and on angular gaps the boundary point is constant. Thus

    sup |f|/E ≤ (2/3)(sup|U|+sup|Z|) →0.

This proves small-atom stability. The compactness argument yields a uniform qualitative modulus for fixed m, not an explicit rate connecting (4.1) to the deficit. In particular it does not exclude small-amplitude noncentral solutions with small regular atoms.

## 5. Independent review and scope

Before finding the current dossier's full C¹ result, I independently derived a two-terminal-branch proof from the earlier conditional rank-three theorem. The full result was already proved by A106 and independently reconstructed by A132; that derivation is not counted as new research. I then read the exact record proof e849a2f8c705a0a5932f8c994f099f614d2d08dc and the exact two-branch proof a44a69dbab15e9ae8f71fc48eb98d6bf7d830ce2. **Mathematical ACCEPT (A26) of the pinned full C¹ scalar record proof**, in combination with the earlier geometric measure reduction: the Stieltjes history bound, record denominator sign, contact derivative (including jumps of r), continuation to the wall, and Jensen gap/log divergence are correct. A106's record argument needs no terminal-support hypothesis. The continuous odd support at atoms is not part of that theorem; extending it requires (1.1), not substitution of pointwise values. This is an independent mathematical review, not external priority clearance. A132's earlier ACCEPT remains credited.

The new contributions here are (2.2), the signed exact m=1 energy (3.1) with explicit overshoot/sign-reversal bounds, and the uniform small-atom stability estimate and conclusion. They are distinct from A132's wall/midpoint-only singular theorem and from its one/two-orbit examples. Five Lean arithmetic declarations for the polynomial identity and bounds are in [SpectralAtomicEnergy26.lean](../sims/SpectralAtomicEnergy26.lean). The chain rule, Stieltjes integrals, compactness and geometric input are analytic and not claimed formally verified. No complete resolution of the main smooth hyperplane problem, no new original count.

**Next mathematical question:** can an asymmetric atomic solution whose curvature measure has full angular support satisfy both the exact per-atom equations (1.1) and the energy (3.1), including its strictly signed corrections? The theorem excludes fixed-amplitude infinitesimal-atom limits and every one-signed odd meridional profile in n=5, but not a finite regular-atom sign-changing construction.
