# Exact eventual beta/Bessel energy radius and pair-spike extremizers (A93)

Status: new author-level analytic theorem, independent review and priority check pending. Strengthens [the beta/Bessel sharp radius and outlier theorem](beta-bessel-energy-agent93.md), pinned blob 2874c81472c027c4332670904d232bad82c894c2. The preceding uniform subcritical theorem is essential for the initial minimizer reduction. The proof here provides a new exact finite-degree characterization, not just a parity calculation on restricted test inputs.

For lambda>0 and a>0, let F_(a,lambda)(z)=E exp(iaUz) with U density proportional to (1-u^2)^(lambda-1) on [-1,1]. Let S(Q) be centered sum of squared complex root moduli of monic real degree-N Q, and E_N(F) the universal energy radius for all-real F(D)Q. Scale to a=1 until the final statement.

## Theorem

Fix lambda>0. For every sufficiently large N, every least-energy collision input is, up to translation and reflection,
\[
 Q=x^{N-2}((x-u)^2+v^2),\qquad v>0 .
\]
Its output has exactly one double real root and N-2 other simple real roots. All inputs of strictly smaller energy have simple real outputs.

Write m=N-1, n=N-2, b=m/(m+2lambda), and let P_j=F_(1,lambda)(D)x^j. For even N the exact radius and extremizer are
\[
 \boxed{E_N(F_{a,\lambda})=2a^2\,{N-1\over N-1+2\lambda},\qquad
 Q=x^{N-2}(x^2+a^2 b)}
\]
up to translation (and the double output root is zero in these coordinates).

For odd N let r_m be the smallest positive zero of P_m in the a=1 coordinates, and define near r_m
\[
 g=P_m/P_n,\quad T={(1+b)g-2b x\over g'},\quad
 J_N(x)=2[b(1+x^2)+gT]-[(1+b)x+T]^2/N .
\]
There is a unique minimizing stationary point x_N in the neighborhood |x-r_m|<=C m^(-3/2) for sufficiently large absolute C (allowed to depend on lambda), with
\[
 E_N(F_{a,\lambda})=a^2 J_N(x_N),\quad
 2u=(1+b)x_N+T(x_N),\quad
 v^2=b(1+x_N^2)+g(x_N)T(x_N)-u^2
\]
(the parameters u,v are multiplied by a for general a). It satisfies
\[
 x_N=r_m+\pi/m^3+O(m^{-4}),\qquad
 J_N(x_N)=J_N(r_m)-4\pi^2/m^5+O(m^{-6}).
\]
In particular the parity-dependent radius expansion is
\[
 \boxed{E_N(F_{a,\lambda})/a^2
 =2-{4\lambda\over N}
 +{4\lambda(2\lambda-1)+{\bf1}_{N\ {\rm odd}}\pi^2/2\over N^2}
 +O(N^{-3}).}
\]
The exact eventual even formula is simpler than the asymptotic. These theorems do not give an effective N cutoff or assert the formulas for every small N.

## 1. Recurrence, central zeros, and pure collision candidates

From the preceding beta paper, P_j are monic, strictly real-rooted with strict adjacent interlacing, and
\[
 P_{k+1}={2(k+\lambda)xP_k-k(1+x^2)P_{k-1}\over k+2\lambda},
 \qquad P_k'=kP_{k-1}.                                   \tag{1}
\]
Both identities follow from the beta integral and normalized Gegenbauer recurrence. In particular P_m'=mP_n, and
\[
 P_n'={2(n+\lambda)xP_n-(n+2\lambda)P_m\over1+x^2}.
                                                               \tag{2}
\]
The ratio g=P_m/P_n is real regular away from poles and
\[
 g'=m+{(n+2\lambda)g^2-2(n+\lambda)xg\over1+x^2}.          \tag{3}
\]

We use a simple uniform central scaling limit. For y=m x, normalize the vector (P_m(y/m),P_n(y/m)) by P_m(0) if m is even, or by P_n(0) if m is odd. The denominator is nonzero by simplicity and parity. From (2) its y-derivative system has first equation V_1'=V_2 and second
\[
 V_2'=-{n+2\lambda\over m(1+(y/m)^2)}V_1
      +{2(n+\lambda)y\over m^2(1+(y/m)^2)}V_2 .
\]
Uniformly on any bounded y interval the coefficients differ from the sine-cosine system by O(1/m). With exact initial values (1,0) for m even and (0,1) for m odd, integration and Grönwall's inequality give uniform O(1/m) convergence to (cos y,-sin y) and (sin y,cos y) respectively, including first derivatives by the system. Hence when m is even its smallest positive zero satisfies m r_m=pi/2+O(1/m). For precision, positivity near y=0 and away from pi/2 follows from uniform convergence, while near pi/2 the derivative is bounded away from zero and signs on either side give the unique nearby zero. When m is odd the corresponding central zero is exactly zero.

For a pure pair input x^n((x-u)^2+v^2), denote A=2u, C=u^2+v^2. The exact centered energy is S=2C-A^2/N. Equation (1) at k=m gives the output
\[
 R=[(1+b)x-A]P_m+[C-b(1+x^2)]P_n .                       \tag{4}
\]
Where g is finite and g'!=0, the value and derivative equations at a collision x solve uniquely as
\[
 T={(1+b)g-2b x\over g'},\quad
 A=(1+b)x+T,\quad C=b(1+x^2)+gT .                         \tag{5}
\]
They are also sufficient. At zero of P_m, g=0, g'=m, so A=[(1+b)-2b/m]x and C=b(1+x^2). These are feasible conjugate-pair parameters at x=0 for m odd and x=r_m for m even (v^2=C-A^2/4>0 for large N). They give collision energies at most 2b+O(N^-2), exactly 2b in the first case.

## 2. Minimum collision and concentration of the dangerous pair

The least collision energy equals E_N. Indeed F(D) is invertible on finite-degree polynomial space because F(0)=1, and F(D)x^N is simple real. Bounded centered root energies give compact coefficient sets. The multiple-root discriminant locus is closed and nonempty by the candidates in Section 1. From any nonreal output contract the centered input roots to zero, obtaining an earlier multiple real output at lower energy. Conversely perturb two identical real output factors into a conjugate pair and apply the inverse operator; continuity of root multisets gives arbitrarily close input energy. Thus the least collision is attained and is all-real, and strictly lower energies yield simple real outputs.

For any sequence of minimizing collisions with N->infinity, the upper bound 2b+O(N^-2) gives S<=2+o(1). The pinned beta uniform subcritical theorem implies that the largest nonreal input height must tend to 1: a fixed gap below 1 would give simple real outputs; the upper energy bound limits height to at most 1+o(1). Choose that conjugate pair in the centered input. Its imaginary parts tend to +-1, its real part tends to zero, and the sum of squared moduli of all other roots tends to zero. This follows by subtracting the pair's contribution from S<=2+o(1). In particular the reversed centered product f_N converges locally uniformly to 1+w^2: the small background has sum of squares o(1) and sum of roots equal to minus twice the pair's real part, which tends to zero; apply the compensated product estimate or its logarithmic expansion on each compact. All these estimates are uniform over minimizers in the usual sequence-contradiction sense.

We first localize any real collision location to x=o(1), without assuming boundedness of x in advance. Use angular coordinates x=cot(theta), s=sin(theta), t=cos(theta) as in the pinned beta paper; P_j=s^(-j)p_j(t). Let h=p_N, k=p_(N-1), nu=N-1+2lambda. The derivative relation P_j'=jP_(j-1) and recurrence (1) give the exact angular system
\[
 h'={N\over s}(t h-k),\qquad k'={\nu\over s}(h-t k)        \tag{6}
\]
(primes here are theta derivatives). Represent the normalized output by A_N h+B_N k, using the transfer rows of the pinned beta paper. The coefficients and their theta derivatives are uniformly bounded: the backwards row recurrence has uniformly bounded coefficients even for complex |t|<=2; row growth K^j and Cauchy derivative estimates, together with the superexponential centered coefficient bound and (s^j)' bounded by j, give uniform summability of the differentiated rows. Also A_N+B_N e^(i theta) tends uniformly to f(w(theta)), w=s e^(i theta), by the same transfer limit.

At a collision, value and derivative vanish. Since h,k have no common zero, the determinant of their two coefficient rows is zero. Using (6) and multiplying by s gives
\[
 N(A_N^2+2t A_N B_N+B_N^2)
 =s(A_N B_N'-B_N A_N')-(\nu-N)(t A_N B_N+B_N^2).
\]
The right side is uniformly bounded because nu-N is fixed. Thus |A_N+B_N e^(i theta)|=O(N^-1/2) at every collision. The limiting f(w)=1+w^2 vanishes on the upper tangent circle only at w=i, theta=pi/2. Uniform convergence on the entire closed theta interval therefore forces theta->pi/2, i.e. x=o(1). This also excludes collisions at far escaping real roots.

Now recenter the n background roots at their own real mean, translating the pair and collision simultaneously. The translation is o(1/N) since the original centered background sum is minus the pair's real-part sum. Write
\[
 Q=Q_0((x-u)^2+v^2),\quad Q_0\text{ monic centered},\quad
 S=S_0+2C-A^2/N,\quad A=2u,\quad C=u^2+v^2 .
\]
Here S_0=o(1), A=o(1), C->1, and all collision x=o(1). We will show S_0=0 exactly for all large N, not merely asymptotically.

## 3. Shared transfer matrix and strict removal of arbitrary background

Use now the basis h=p_m, k=p_(m-1), and theta near pi/2. Set \(\nu=m-1+2\lambda\), so the angular system is (6) with N there replaced by m. Write
\[
 Q_0(x)=\sum_{j=0}^n q_j x^{n-j},\quad q_0=1,\quad q_1=0,\quad
 |q_j|\le(e S_0/j)^{j/2}\ (j>=2).
\]
Represent \(s^{n+\ell} F(D)(x^\ell Q_0)(\cot\theta)\) in (h,k) by the row U_ell, for ell=0,1,2. Thus U_1=sum q_j s^j v_j, U_0=sum q_j s^j v_(j+1), where v_j represents p_(m-j), and U_2 has zeroth row ((1+b)t,-b), with terms q_j s^j v_(j-1) for j>=2. The j=1 term vanishes. The row estimates, including first theta derivatives, give
\[
 U_1=(1,0)+O(S_0),\quad U_0=(0,1)+O(S_0),\quad
 U_2=((1+b)t,-b)+O(S_0).
\]
Constants are uniform because S_0<=1 and all j>=2 coefficients are bounded by S_0*(e/j)^(j/2).

Crucially all three rows share the same matrix to much greater accuracy:
\[
 U_2=(1+b)t\,U_1-b\,U_0+O_{C^1}(S_0/N^2).               \tag{7}
\]
To prove this directly, apply the exact recurrence for each term j at index m-j>=1. Its coefficient b_(m-j)=(m-j)/(m-j+2lambda) differs from b=m/(m+2lambda) by
\[
 {2\lambda j\over(m+2\lambda)(m-j+2\lambda)}
\]
in absolute value. For j<=m/2 this is O(j/N^2); for larger j it is at most 1. The accompanying transfer rows and derivatives grow only exponentially in j, and the q_j superexponential tail times S_0 is o(S_0/N^2) past m/2. Summing proves (7); the j=0 contribution is exact. This proof is independent of how many background roots are nonzero or nonreal.

Let M be the matrix with rows U_1,U_0, so M=I+O(S_0), M'=O(S_0). The normalized collision output has row
\[
 r=U_2-A s U_1+C s^2 U_0=r_p M+O_{C^1}(S_0/N^2),
 \quad r_p=((1+b)t-A s,\ -b+C s^2),
\]
where r_p is precisely the pure-pair row at the same parameters.

At the collision let v=(h,k)/sqrt(h^2+k^2) and w=(h',k')/(N sqrt(h^2+k^2)). Their norms are bounded, and the determinant of their two rows is bounded away from zero uniformly in theta near pi/2. Indeed the angular system gives determinant numerator \(\nu h^2+m k^2-(m+\nu)t hk\), divided by \(sN(h^2+k^2)\); since t=o(1), m,nu of order N, this is bounded below positively. The collision equations are \(r\cdot v=0,\ r\cdot w+r'\cdot v/N=0\). Since r' is bounded, the invertible two-vector system yields r=O(1/N). Hence r_p=O(1/N), using M close to I. From (7),
\[
 r-r_p=O(S_0/N),\qquad (r'-r_p')/N=O(S_0/N).
\]
The second bound uses bounded r_p', M-I=O(S_0), M'=O(S_0).

The pure value and scaled derivative equations at this same theta are linear in A,C. Their coefficient determinant tends uniformly away from zero: the leading two columns are the effects of (-s,0) and (0,s^2) on v,w, giving determinant -s^3 det(v,w), while the derivative-row corrections are O(1/N). Thus the pure collision parameters A_p,C_p differ from A,C by O(S_0/N). They remain feasible, since A->0 and C->1. Their energy satisfies
\[
 S_p=2C_p-A_p^2/N\le S-S_0+O(S_0/N).
\]
For positive S_0 and large N this is strictly less than the global minimum collision energy, impossible. Therefore S_0=0 for every minimizer. This is the arbitrary-background reduction.

## 4. Global restriction of the pure scalar minimum

At every minimum the pure collision is now at x=o(1), and (5) holds wherever P_n!=0. At a pole P_n=0, P_m!=0 and (4) forces A=(1+b)x. Differentiating (4) and using (2) gives C=b(1+x^2)+(1+b)(1+x^2)/(n+2lambda). These are exactly the continuous limits of (5) at a pole (T->0, gT has the indicated finite limit). Consequently every such collision has energy J_N(x), using this continuous interpretation at poles.

Uniformly for |x| small, (3) gives c_1 N(1+g^2)<=g'<=C_1 N(1+g^2) by bounding the cross term with |x| small. Since b->1 and 0<b<1,
\[
 (1+b)g^2-2b xg>=g^2/2-2x^2,\qquad
 T^2<=C(g^2+x^2)/(N^2(1+g^2)^2).
\]
Using these in J_N-2b=2b x^2+2gT-[(1+b)x+T]^2/N yields, for large N,
\[
 J_N(x)-2b\ \ge\ (2b-C_2/N)x^2+
       {c_2\over N}{g^2\over1+g^2},                       \tag{8}
\]
with positive c_2 and finite C_2. Explicitly, divide the positive g^2/2 term by the upper bound on g' and the negative 2x^2 term by the lower bound. Bound the subtracted square by twice each square and absorb its T^2/N term into the positive g^2 term or the x^2 coefficient. At a pole use the same inequality by continuity with g^2/(1+g^2)=1.

If N is even, x=0 is a feasible collision of energy 2b. Inequality (8) proves this is the unique possible minimizing location and g=0 there, giving A=0,C=b exactly. Thus E_N=2b for every sufficiently large even N.

For odd N, the witness at r_m from Section 1 gives J_N(r_m)=2b+(2+o(1))r_m^2. Inequality (8) proves |x|=O(1/N) and |g|=O(N^-1/2); poles are impossible. On the central scale y=m x, every subsequential limit of y must be an odd multiple of pi/2 by the sine-cosine limit and g->0. Also (8) yields limsup |y|<=pi/2 by comparison to r_m, since m r_m->pi/2 and the x^2 coefficient tends to 2. Reflect to x>0. Hence y->pi/2, and g'=m(1+o(1)) in the resulting small window from (3). The central zero r_m is unique there. Using |g|=O(N^-1/2) and the mean-value theorem gives |x-r_m|=O(m^-3/2). All minimizing collision locations are now localized.

## 5. Unique odd minimum and high-order correction

Set y=m x, y_m=m r_m, and write G(y)=g(y/m), where the capital G here is just the scaled pure ratio, not a symbol. In the window |y-y_m|<=C m^-1/2, the central ODE limit, or the Riccati equation (3), gives
\[
 G=O(m^{-1/2}),\quad G_y=1+O(m^{-1}),\quad
 G_{yy}=O(m^{-1/2}),\quad G_{yyy}=O(1).
\]
For example \(G_y=1+\alpha(y)G^2-\beta(y)G\) with alpha=1+O(1/m), beta=O(1/m), and their first two derivatives uniformly bounded (beta derivatives O(1/m)); differentiating proves the displayed bounds. At y_m we have G=0,G_y=1 exactly, G_yy=O(1/m). Write the exact objective in this variable as
\[
 {\cal J}(y)=2b+{2b y^2\over m^2}
 +{2\over m}{(1+b)G^2-2b(y/m)G\over G_y}
 -{\mathcal A(y)^2\over N m^2},
\quad
 {\mathcal A}(y)=(1+b)y+
       { (1+b)G-2b y/m\over G_y}.
\]
Every nearby y gives a feasible pure pair because A=O(1/m)+O(G/m) and C->1, and the exact collision equations hold there. Thus the minimizing point must be stationary. In the indicated window, direct differentiation gives
\[
 {\cal J}_{yy}=8/m+O(m^{-2})>0
\]
uniformly. In detail the second derivative of G^2/G_y is \(2G_y+O(GG_{yy}+G^2G_{yyy}+G^2G_{yy}^2)=2+O(1/m)\), with harmless bounded inverse powers of G_y. The second derivative of yG/G_y is bounded, so its contribution after coefficients is O(m^-2). The explicit y^2 term is O(m^-2), and \(\mathcal A\) and its first two derivatives are bounded, making the last contribution O(m^-3). This proves strict convexity. Existence of a minimizing collision and the localization give the unique stationary point in a sufficiently large window, as stated.

At y_m, the derivative of the first y^2 term cancels the derivative of the mixed term \(-4b yG/(m^2G_y)\) exactly, because G=0,G_y=1. The derivative of the G^2 term is zero. Also
\[
 \mathcal A(y_m)=[(1+b)-2b/m]y_m,\quad
 \mathcal A'(y_m)=2(1+b)-2b/m+(2b y_m/m)G_{yy}(y_m).
\]
Thus
\[
 {\cal J}'(y_m)=-{2\mathcal A(y_m)\mathcal A'(y_m)\over N m^2}
             =-8\pi/m^3+O(m^{-4})
\]
using y_m=pi/2+O(1/m). The mean-value theorem with the uniform second derivative gives
\[
 y_N-y_m=\pi/m^2+O(m^{-3}).
\]
Taylor expansion about y_m (or integrating the uniform Hessian estimate over this displacement) yields
\[
 {\cal J}(y_N)-{\cal J}(y_m)=-4\pi^2/m^5+O(m^{-6}).
\]
Returning to x gives the announced displacement. At the basic root r_m, (5) gives exactly
\[
 J_N(r_m)=2b+2b r_m^2-
             {[(1+b)-2b/m]^2 r_m^2\over N}.
\]
Using r_m=pi/(2m)+O(m^-2) and expanding 2b=2(N-1)/(N-1+2lambda) proves the stated parity expansion. This high-order improvement is relative to the exact central Gegenbauer root; it does not depend on a higher-order asymptotic expansion for that root.

## 6. Multiplicity and uniqueness of the inputs

All minimum collision outputs are all-real by Section 2. Every collision location of such an output must satisfy the same localization and pure-minimum analysis. For even N it must be zero. For odd N it is either x_N or -x_N, and (5) assigns opposite nonzero A values to these locations by parity. Indeed A=(1+b)x_N+T with x_N~pi/(2m), T=O(m^-2). Thus a given minimizing input has at most one multiple-root location. The parameters (5) uniquely specify the pure pair at that location. Translation and reflection account for the stated equivalences.

Finally near the minimizing x, P_n is nonzero. The second derivative of R/P_n at the collision from (4) is
\[
 2(1+b)g'-Tg''-2b .
\]
For even N at x=0, g=0,T=0,g'=m, it is positive for large N. For odd N the refined displacement yields g=O(m^-2), g'=m(1+o(1)), g''=O(m) from the differentiated Riccati equation (equivalently G_yy=O(1/m) at this refined location), and T=O(m^-2). Thus the leading term is positive of order N and the repeated root is exactly double. The other N-2 roots must be simple real. Scaling the input and output roots by a rescales energy by a^2, completing the proof.

## Verification and scope

[AppellBetaMinimizer93.lean](../sims/AppellBetaMinimizer93.lean), Lean 4.36.0-rc2 with warningAsError true, checks nine exact generic ordered-field scalar identities/inequalities for the angular collision determinant and Wronskian, pure pair equations and converse, Riccati identity, numerator bound, c-derivative cancellation, and strict background removal. All nine depend only on propext, Classical.choice, Quot.sound. The analytic compactness, central ODE estimates, uniform transfer, perturbation comparison and stationarity arguments are prose proofs.

The earlier beta sharp limit is pinned; this proof depends on its uniform bounded-energy subcritical theorem and transfer limit, still author-level pending independent review. Classical beta/Gegenbauer recurrence and central trigonometric behavior are not novelty claims. The exact eventual universal radius, strict arbitrary-background minimizer reduction, parity expansion, and high-order displacement relative to the central zero are the new claims. Definitive scoped priority pending. No new verified-original count. Open: effective cutoff, all finite degrees, critical transitions, general compact-support LP radius.
