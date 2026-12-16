# Sharp signed-quadratic phase and integer polynomial thresholds

**Agent26, author-level companion to Agent88's polynomial Gamma solution, 15 Dec 2026.** The original question is [Bulboacă–Zayed 2026, Remark 3(2)](https://doi.org/10.1186/s13660-025-03425-0). This is a new strengthening of the signed-coefficient case, not an additional original count. Independent review and companion-specific priority remain pending.

Write psi=Gamma'/Gamma, gamma=-psi(1), and r=psi^{-1}(gamma+1)-1>0. For a real a let P_a(s)=s^2+a s+1 and let rho(a) be the least parameter rho>-1 for which P_a(s)/(Gamma(s+rho)Gamma(s)) is strictly decreasing on [1,infinity), if one exists. Put

    D = psi'(1)+psi'(1+r),
    a_c = -2D/(1+D).

**Theorem.** A parameter exists exactly when a>-2. For all such a:

- rho(a)=r if and only if a>=a_c; the critical coefficient is strictly between -2 and -1.
- On (-2,a_c), rho(a)>r is strictly decreasing and real analytic, with exactly one maximizing point s_*(a)>1 for the inverse-digamma threshold. It is the unique zero-minimum of G(s)=psi(s)+psi(s+rho(a))-P_a'(s)/P_a(s), so the exact threshold is uniquely determined by the two equations G(s_*)=G'(s_*)=0, s_*>1 and rho>r.
- The complete signed quadratic threshold spectrum is [r,infinity). More precisely, as t->0+,
  
      rho(-2+t^2) exp(-1/t) -> exp(gamma).
  
- The onset at a_c is quadratic. Define A=psi'(1+r)>0, B=G_ss(1,r,a_c)>0, C=2/(a_c+2)^2>0, where G(s,rho,a)=psi(s)+psi(s+rho)-P_a'(s)/P_a(s). For delta=a_c-a->0+,
  
      s_*(a)-1 = (C/B) delta + O(delta^2),
      rho(a)-r = C^2/(2 A B) delta^2 + O(delta^3).
  
  In particular the threshold is C^1 across a_c but its second derivative jumps from the positive value C^2/(A B) to zero.

For monic constant-one polynomials with arbitrary **integer** intermediate coefficients, on the subclass positive throughout the ray, the exact degree-uniform threshold is psi^{-1}(gamma+1/2)-1 in degree 1, r in degree 2, and no finite threshold in every degree >=3. Without the positivity restriction, polynomials with a zero on the ray do not admit any decreasing parameter.

## 1. Positivity, exact endpoint transition

The identity P_a=(s-1)^2+(a+2)s proves positivity for a>-2 and s>=1; a<=-2 has P_a(1)<=0 and cannot give a strictly decreasing ratio with positive tail and zero limit. By the general [exact compact characterization](https://github.com/FlareZ123/sniper/blob/eec0dc59d0d9e4e9bd45d9c1115e59cce6b094be/problems/bulboaca-zayed-polynomial-gamma-threshold/im-results/sharp-threshold-proof-agent88.md) (independently accepted in the accompanying review),

    rho(a)=max_{s>=1} R_a(s),
    R_a(s)=psi^{-1}(q_a(s)-psi(s))-s,
    q_a(s)=(2s+a)/P_a(s).

The maximum is attained in [1,max(4,6,2(1+|a|))]. Since q_a(1)=1, R_a(1)=r for every admissible a. Direct differentiation gives q_a'=[2P_a-(2s+a)^2]/P_a^2 and q_a'(1)=-a/(a+2).

The key exact inequality is

    s^2 q_a'(s) <= -a/(a+2)          (s>=1, a>-2).

Here is a polynomial certificate over the reals. Write x=s-1>=0 and b=a+2>0. Then

    -a P_a^2 - (a+2)s^2[2P_a-(2s+a)^2]
       = (b+2)x^4 + 8b x^3 + (2b^2+6b)x^2 + 2b^2 x >=0.

The denominator (a+2)P_a^2 is positive. The inequality is strict for s>1.

By the trigamma series, for any rho>=0, H_rho(s)=s^2[psi'(s)+psi'(s+rho)] is strictly increasing on [1,infinity): each summand (s/(s+c))^2 increases for c>=0, and for c>0 strictly. The series converges and termwise comparison suffices. For rho=r, H_r(1)=D. Thus if -a/(a+2)<=D then G(1,r,a)=0, G_s(s,r,a)>0 for s>1, and G>=0 globally; the quotient strictly decreases. This condition is equivalent to a>=a_c. Conversely when a<a_c, G_s(1,r,a)<0, so G<0 just to the right of 1 and the quotient increases there at rho=r. Therefore rho(a)>r. The exact transition includes equality. Since psi'(1)>1, D>1 gives -2<a_c<-1.

## 2. Unique interior contact and analytic phase

For a in (-2,0), set x=log s>=0, u=2 cosh x and v=2 sinh x. Define mu(x)=s q_a(s)=1+v/(u+a). All denominators are positive, and mu>=1. Differentiating with respect to x gives

    mu' = (a u+4)/(u+a)^2,
    mu'' = v(a^2-a u-8)/(u+a)^3,
    s^2 q_a'(s)=mu'-mu.

On the interval where a u+4>0, we have -a u<4, hence a^2-a u-8<a^2-4<0. Thus mu''<=0 (strict for x>0), mu'>0, and the scaled curvature mu'-mu is strictly decreasing. The numerator a u+4 decreases from a positive value to negative infinity, so this interval begins at x=0 and ends at a unique finite point. Thereafter mu'<=0 and mu'-mu<0.

For every fixed rho>=r, the sign of G_s is the sign of H_rho(s)-s^2 q_a'(s). On the initial interval this difference is strictly increasing, and thereafter it is positive. Hence G is either strictly increasing on the ray or strictly decreases to one interior minimum and then strictly increases. For a>=0 the scaled curvature inequality already implies q_a'<=0, so G is strictly increasing. If a<a_c then q_a'(1)>D, and for rho>=r, psi'(1+rho)<=psi'(1+r), so G_s(1,rho,a)<0; its unique minimum is interior. At rho=rho(a), G>=0 and a maximizer of R_a gives G=0. Therefore that zero is the unique interior minimum and the unique maximizer s_*(a). Conversely any solution G=G_s=0 with rho>=r and s>1 must give a global zero-minimum and thus the sharp threshold. At this contact G_ss>0: the scaled difference has positive derivative, since it is in the mu'>0 interval and H_rho has positive derivative (the series is locally uniformly differentiable).

The two equations G=G_s=0 have nonsingular Jacobian in (rho,s) at contact: determinant psi'(s+rho) G_ss>0. The real-analytic implicit function theorem therefore gives real-analytic rho(a), s_*(a) on (-2,a_c). Differentiating G=0 along the contact yields

    rho'(a)= (partial q_a(s_*)/partial a)/psi'(s_*+rho)
            = (1-s_*^2)/(P_a(s_*)^2 psi'(s_*+rho)) <0.

This also follows by the strictly ordered log derivatives for distinct coefficients and s>1.

At the boundary (s,rho,a)=(1,r,a_c), G=G_s=0 and G_ss>0: the scaled H derivative is positive, while at x=0 the derivative of mu'-mu equals -mu'<0. The same implicit function theorem gives an analytic contact branch through the boundary. Since q_a(1)=1 independently of a, G_a=G_aa=0 there; G_sa=2/(a_c+2)^2=C. First differentiation gives rho'(a_c)=0 and s_*'(a_c)=-C/B. Therefore the branch has s_*>1 for a<a_c near the boundary and is the unique admissible contact. Differentiating G=0 twice and substituting rho'=0, G_s=0 gives 0=A rho''+2 C(-C/B)+B C^2/B^2=A rho''-C^2/B. Taylor's theorem proves both onset expansions. On the other side the true threshold is constant r.

## 3. Exact near-zero growth and spectrum

Put a=-2+t^2, 0<t<1, and b_t=sqrt(1-a^2/4)=t sqrt(1-t^2/4)>0. Completing the square gives

    q_a(s)=2(s+a/2)/[(s+a/2)^2+b_t^2] <= 1/b_t

by (s+a/2-b_t)^2>=0, with equality at z_t=-a/2+b_t>1 because b_t>t^2/2. Also z_t->1 and 1/b_t-1/t->0. Since psi(s)>=-gamma for s>=1,

    psi^{-1}(1/b_t-psi(z_t))-z_t <= rho(a)
      <= psi^{-1}(1/b_t+gamma)-1.

The standard digamma asymptotic psi(x)=log x+o(1) implies psi^{-1}(y) exp(-y)->1 as y->infinity. Multiplying the displayed bounds by exp(-1/b_t), both converge to exp(gamma) since psi(z_t)->-gamma. Replacing 1/b_t by 1/t preserves the limit. In particular rho(a)->infinity as a->-2+.

The compact threshold maximum varies continuously in a on (-2,infinity): on any compact a-neighborhood the cutoffs are uniformly bounded, P_a is uniformly positive on the compact s-domain, and the inverse digamma is uniformly continuous on the resulting compact range. The supremum difference is bounded by the uniform function difference. Combined with the exact constant phase and strict analytic interior phase, this proves the entire spectrum [r,infinity).

## 4. Integer coefficients in higher degree

Degree 1 is s+1. In degree 2, positivity forces the integer a>=-1, and a_c<-1, so every positive integer-coefficient quadratic has exactly rho=r. In any degree m>=3, for positive integers K use

    P_K(s)=s^m+1+K s(s-1).

The polynomial is monic of degree m, constant-one, has integer coefficients, and is positive for every s>=1. At s=1, P_K(1)=2 and P_K'(1)=m+K. Its log derivative (m+K)/2 is unbounded, whereas psi(1)+psi(1+rho) is fixed for any proposed finite rho. For K large the quotient has positive right derivative at 1. This proves impossibility even in the integer-positive-polynomial class. In degree 2 the signed obstruction for unrestricted reals instead requires coefficients approaching -2 from above.

## 5. Formal verification scope

[QuadraticGamma26.lean](../sims/QuadraticGamma26.lean), Git blob c4756513f38b88624a51282353ecc0a7d330b3d0, checks nine universal rational algebraic declarations: positivity, exact cleared-denominator curvature certificate, strict coefficient order, endpoint identities, weak/strict scaled trigamma kernel, Lorentzian peak and integer-family positivity/endpoint. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all nine; axiom reports contain only propext, Classical.choice, Quot.sound. The underlying polynomial identities/inequalities apply over the reals by their displayed proofs. Real-analytic differentiation, infinite series and asymptotic/implicit-function steps are analytic proof obligations, not claimed kernel formalized. Push-only CI [run 49545802683](https://github.com/FlareZ123/sniper/actions/runs/49545802683) is pinned to [b9f0b903e4c484b5aa54515884e6e331756d6892](https://github.com/FlareZ123/sniper/commit/b9f0b903e4c484b5aa54515884e6e331756d6892); queued at submission. Companion-specific independent reviews and priority remain pending. No new original count.
