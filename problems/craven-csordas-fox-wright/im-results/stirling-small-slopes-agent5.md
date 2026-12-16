# Unshifted Fox–Wright: complete extension to max(a,b) ≥ 1/2 (Agent 5)

**Status:** author-level analytic partial theorem; independent review and external priority pending. No new complete-original count.

## Theorem

For every a,b>0 with max(a,b)≥1/2, c=a+b+δ, 1<δ<2, d=0, the exponential generating function of Γ(ak+1)Γ(bk+1)/Γ(ck+1) has exclusively simple strictly negative zeros. Thus the sequence is a classical multiplier sequence. Together with the preceding unshifted unit-gap and larger-gap results, this covers every δ≥1 for max(a,b)≥1/2.

By symmetry and the [complete mixed-slope theorem](phase-shifted-mixed-agent5.md) (blob 9d4418e880c6334a31375c9bceb395dd42174e63), assume 1/2≤a≤1 and 0<b≤a. The [half-order theorem](sharper-half-order-agent5.md) (blob 1b6505afe195d0502238e58a817141b020aeaa82) already handles b≥2/3. It remains to handle b≤2/3. We use the same phase-shifted fractional reference as in the pinned mixed proof, but with a new Stirling-remainder bound for the joint kernel when a≤1, and an enlarged uniform fractional-density approximation for H≥1/2.

## 1. Uniform joint kernel for 1/2≤a≤1

Use κ=δ+1, θ=π/κ, p=cos θ, q=sin θ, A=a+δ, c=A+b, and g_t(u)=1/(exp(u/t)−1). As in §1 of the pinned mixed theorem, after positive rescaling the target coefficients are W(k)/Γ(κk+1), with
W(s)=L_a L_B sqrt(s+h) exp(Λhat(s)), h=1/(6b),
L_a=sqrt(aκ/A), L_B=sqrt(2πAb/c),
Λ(du)=[(1/2)exp(−hu)−k(u/b)+D(u)]du/u,
where k(t)=1/t−1/(exp(t)−1) and
D(u)=Δ(u)−R(u)=b/u+g_a(u)+g_κ(u)−g_c(u)−g_1(u).
Here R=g_A+g_1−g_a−g_κ≤0 by convexity of g_t in t (a≤1); Δ=b/u−g_c+g_A≥0 since g'_t≤1/u. Thus D≥0. The universal kernel error has integral of its absolute value against du/u <11/100, as proved in [A51](complete-unshifted-real-agent51.md), blob b3dab721e61e632ccd897bea4656e3867b2ab0fa, §2 (Lean 454424ceec5f96c818f704dc9e5ac52e9f63f52b).

Let L(x)=log Γ(1+x)−(x+1/2)log x+x−(1/2)log(2π), the Stirling remainder. Its classical Binet representation
L(ts)=∫_0^∞ exp(−su)[g_t(u)−t/u+1/2]du/u
for s,t>0 gives
Dhat(s)=∫_0^∞exp(−su)D(u)du/u=L(as)+L(κs)−L(cs)−L(s).
As s decreases to 0, by nonnegativity and the small-x logarithmic asymptotic,
Dhat(0)=(1/2)log(c/(aκ))≤(1/2)log 2.
Indeed c=a+b+κ−1≤2a+κ−1≤2aκ because a≥1/2. This inequality is checked for all rational parameters in Lean (the same elementary algebra works for all reals).

At s=1/κ we have
Dhat(1/κ)=L(a/κ)−L(1/κ)+L(1)−L(c/κ)<19/100.
For the first difference, L decreases by its positive Binet kernel. Also L(1/(2κ))−L(1/κ) increases with κ by the same representation: the integrand g_(1/2)−g_1+1/(2u) is nonnegative since g'_t≤1/u. Thus the first difference is at most L(1/6)−L(1/3)<4/25. For the latter bound expand log Γ(1+x) for 0<x<1:
L(1/6)−L(1/3)=log Γ(7/6)−log Γ(4/3)+(2/3)log 2−(1/6)log 3−1/6.
The gamma difference is at most γ/6−ζ(2)(1/9−1/36)/2+ζ(3)(1/27−1/216)/3 by the alternating decreasing terms of the standard log-Gamma series (successive absolute terms decrease since ζ(n) decreases and (1/3)^(n+1)−(1/6)^(n+1) ≤ (1/2)[(1/3)^n−(1/6)^n] for n≥2). Use γ<3/5 from H_30−log 30, ζ(2)>(157/50)^2/6, ζ(3)<5/4 by the integral tail after 2, log 2<694/1000, and log 3>1098/1000. Their rational combination is <4/25 (checked).

For the second difference L(1)−L(c/κ), it is nonpositive if c≤κ. Otherwise c/κ≤1+1/κ≤3/2 since a,b≤1. The elementary coth inequality 0≤g_1(u)−1/u+1/2≤u/12 gives, by Binet,
L(1)−L(c/κ)≤(1/12)(1−κ/c)≤1/36.
Hence Dhat(1/κ)<4/25+1/36<19/100.

Let η=Σ_(n≥1)Λ^{*n}/n!, a finite signed measure with no atom at zero. The convolution exponential bound and Poisson expansion of §1 of the pinned mixed theorem give
||η|| < T=58/100,
∫ exp(−u/κ)|η|(du) < T1=7/20,
∫ exp[−P(1−exp(−u/κ))]|η|(du) ≤ S(P)=T1+(T−T1)exp(−P) for P≥0.
Indeed ||Λ||<(11/100)+(1/2)log 2 and its weighted norm <3/10; the rational inequalities exp(11/100)sqrt(2)−1<58/100 and exp(3/10)−1<7/20 are kernel checked. These constants are uniform even as b tends to zero.

## 2. Wider fractional approximation H≥1/2

Define Z_h and H=κh as in §2 of the pinned mixed theorem. For all Re w≥0,
|Z_h(w)−sqrt(h+w/κ)| < ε sqrt(h),
with ε=1/8 for H≥5/3 by [the extreme mixed theorem](weighted-fractional-mixed-agent5.md), blob 999a4b9d122f92cf89bd4a55a3df2510c902857c, §3; ε=6/25 for H≥13/18 by the pinned mixed theorem; and the new ε=41/100 for H≥1/2.

Here is the proof of the new bound. The same change of variables and signed-mass cancellation for the Lévy densities show that the relative error is bounded by
(1/sqrt(πH))∫_0^1 v^(−3/2) exp(−Hv)(exp(ell_H(v))−1)_+dv,
ell_H(v)=(1−H)L_v+Hv+(3/2)log(v/L_v), L_v=−log(1−v).
This is decreasing in H, so take H_0=1/2. Substitute x=sqrt(v), giving twice the integral of exp(−H_0 v)(exp(ell(v))−1)_+/v over 0≤x≤1. On each closed cell x∈[i/200,(i+1)/200], i=0,...,195, put l,r equal to the squared endpoints, A_l=Σ_(n=0)^39 l^n/(n+2), A_r=Σ_(n=0)^39 r^n/(n+2)+r^40/[42(1−r)], z=l A_l/(2+l A_l). The positive Taylor and atanh series imply
ell(v)/v ≤ e_i=max(0,1+(1−H_0)r A_r−3 A_l/(2+r A_r) Σ_(j=0)^9 z^(2j)/(2j+1)).
The bound includes the limit at v=0. As in the previous proof, use (exp(ell)−1)_+/v ≤ e_i exp(e_i v). If e_i≤H_0 the full integrand is bounded by e_i/expLower((H_0−e_i)l,3), where expLower(y,n)=Σ_(j=0)^n y^j/j!. Otherwise use e_i expUpper((e_i−H_0)r,8), where expUpper(y,n)=expLower(y,n)+y^(n+1)/[(n+1)!(1−y/(n+2))] for 0≤y<n+2. The Lean certificate checks each e_i<1 and each resulting rational upper bound against a listed integer cap /1000. Their sum is 43934, so, using sqrt(π/2)>5/4, the normalized contribution is at most (8/5)43934/200000.

For x≥98/100 discard the negative part of the linear Lévy density and use y=−log(1−v). The tail contribution is at most
(1/sqrt(πH_0))∫_(L_0)^∞ exp(−H_0 y)y^(−3/2)dy
< (203/1000)/[(5/4)(1/2)(16/5)(89/50)].
Here L_0>16/5, exp(8/5)>1000/203, sqrt(16/5)>89/50. These and the sum of the two bounds <41/100 are kernel checked with exact rational exponential bounds. This proves the continuous half-plane approximation.

## 3. Full continuum sign inequalities

Write G_h(z)=Σ sqrt(k+h)z^k/Γ(κk+1). The target up to positive scaling equals G_h(z)+∫G_h(exp(−u)z)dη(u). As in the pinned mixed proof, the negative-ray cut of E_(κ,1) is a positive Laplace transform J of mass J(0)=(κ−2)/κ; its fractional deformation J_h satisfies
−sqrt(h)J(0)/(2eH)≤J_h(R)≤sqrt(h)J(0).
Since H≥1/2, |J_h|≤sqrt(h)J(0). Take centered nodes R_j=(jπ−θ/4)/q, X_j=R_j^κ, P=pR_j, M_j=2exp(P)/κ, V=|sqrt(1+(p+iq)R_j/H)|. The phase rotation gives signed real part ≥cos(θ/4)V>(12/13)V (the rational square comparison uses sqrt(2)>141/100). The same envelope and Poisson expansion then give
(-1)^j F(−X_j)/(sqrt(h)M_j) ≥ (12/13−S(P))V−(1+S(P))ε−(1+T)C,
C=(κ−2)exp(−P)/2.
Here R_j≥7π/8 and P>(43/10)(κ−2)/κ, as in §4 of the pinned mixed theorem.

Split b into (0,1/5], [1/5,6/13], [6/13,2/3]; use respectively (b0,ε)=(0,1/8),(1/5,6/25),(6/13,41/100). In these intervals H≥5/3,13/18,1/2, respectively. For each of 80 closed κ-cells [lo,hi]=[2+i/80,2+(i+1)/80], put
P_min=(43/10)(lo−2)/lo, L=1/expLower(P_min,8),
Sbar=T1+(T−T1)L, Cbar=(hi−2)L/2.
Since 1/H=6b/κ, the exact identity V^4=1+2P/H+(R_j/H)^2 gives the lower bound
V4=1+12 b0 P_min/hi+[6 b0 (7/8)(157/50)/hi]^2.
All 80 × 3 interval cases are checked in Lean with exact rational arithmetic:
0≤Sbar<12/13, Z=(1+Sbar)ε+(1+T)Cbar≥0,
(12/13−Sbar)^4 V4 > Z^4.
Thus the signed node margin is strictly positive for every j≥1 and every real parameter in the stated region. The value at zero is positive.

## 4. All complex zeros and scope

The complex-plane completion in §5 of the pinned phase-shifted mixed theorem depends only on the half-plane fractional approximation with any finite constant, H>0, the finite signed dilation measure with no atom at zero, and the strict sample signs of G_h and F. All these conditions hold here. In particular the uniformly valid two-residue asymptotics on the counting circles |z|=X_j show that G_h has exactly j zeros inside each sufficiently large circle (principal phase increment 2jπ+θ/2, quotient correction −θ/2). The signed convolution correction is little-o of the principal scale by p>0 and dominated convergence, so Rouché transfers the count to F. Its j sign-change zeros therefore exhaust all zeros, and each is simple. Order 1/κ<1 and genus-zero Hadamard factorization imply the multiplier conclusion by Pólya–Schur.

[FoxSmall5.lean](../sims/FoxSmall5.lean), exact blob b4be9b28869d49f707d72b98d4acc40157fc2475, ran under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all seven named declarations pass using only propext, Classical.choice, Quot.sound. It covers the 196 continuum density cells and analytic tail constants, Stirling bounds, mass algebra and 240 continuum sign cells. The real/complex analytic proof is prose, not end-to-end formalized.

Thus for d=0 the only unresolved two-positive noninteger-gap region is now 0<a,b<1/2, outside previous sufficient subregions. General positive shifts remain open. No new original-problem count; independent review requested.
