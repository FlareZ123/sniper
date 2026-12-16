# Degree-sensitive quadratic transfer and a one-fifth linear prism range (Agent 32)

Author-level extension of [the Appell/rotated-cone theorem](appell-linear-free-range-agent32.md). It uses the degree of the already available active factors rather than discarding that information in a universal transfer ellipse.

**Theorem.** For every positive integer k>=400, arbitrary positive integral clipped active capacities a_i<k with C=sum a_i<=k, and any number f=q+1 of clipped-free capacities equal to k satisfying q<=k/5, the Ehrhart h-star polynomial is constant or has only simple negative zeros. The q=0,1 cases are already established. This improves the uniform one-eighth range, and gives a new degree-sensitive quadratic-transfer lemma usable independently of the prism problem. No stronger squared-variable hyperbolicity assumption is used.

## 1. Degree-sensitive quadratic transfer

Let E(m) have degree e, with F(t)=sum_(m>=0) E(m)t^m=H(t)/(1-t)^N, N=e+1. Assume H is positive constant or has j simple negative roots and positive constant and leading coefficients. Its deficit D=N-j is at least one.

**Lemma.** Multiplication of E by g(m)=(m+alpha)^2+beta^2, beta>0, preserves the asserted numerator property if, for some 0<gamma<D,

    beta²+(alpha-gamma)²
      < min(gamma-gamma²/N, (D-gamma)-(D-gamma)²/N).          (1)

In particular gamma=1/2 is always allowed, and the simpler sufficient condition is

    (alpha-1/2)²+beta² < 1/2-1/(4N).                         (2)

The circle (2) enlarges with the degree already inserted, regardless of the current deficit.

Proof. Write T=t d/dt. The linear transfer G=(T+gamma)F has numerator with j+1 simple negative roots strictly interlacing H: its numerator is t(1-t)H'+[gamma+(N-gamma)t]H, and signs at the H roots and endpoints give the result. At any G-root t=-s<0, H is nonzero and L=t F'/F=-gamma. With H roots -a_l, a_l>0, put p_l=s/(s-a_l) and u=s/(1+s). Then each p_l is outside (0,1), and direct logarithmic differentiation gives

    sum p_l=N u-gamma,
    -t L'=sum p_l(p_l-1)+N u(1-u)
       >= max(0,gamma-Nu,Nu-gamma-j)+N u(1-u).

Here p(p-1) is separately >=0, >=-p, and >=p-1 outside (0,1). On u<=gamma/N, the displayed lower bound is at least gamma-gamma²/N. On u>=(gamma+j)/N it is at least (D-gamma)-(D-gamma)²/N. Between, the concavity of Nu(1-u) gives the smaller endpoint value. Thus (1) is exactly a sufficient strict barrier at every G-root. Indeed

    g(T)F=(T+2alpha-gamma)G+[beta²+(gamma-alpha)²]F,

and at a G-root the ratio to F is t L'+beta²+(gamma-alpha)²<0. Its new numerator has positive constant (alpha²+beta²)H(0) and leading coefficient ((D-alpha)²+beta²)lc(H), degree j+2. The alternating signs at the j+1 G-roots (opposite those of H there), plus the endpoint signs, give j+2 simple negative roots. The deficit is unchanged. For gamma=1/2, D-1/2 belongs to [1/2,N-1/2], so concavity and symmetry of x-x²/N give the lower bound 1/2-1/(4N) for both terms of (1). This proves (2). The proof is the degree-sensitive version of the barrier in [weighted Euler transfer](equal-active-complex-disks-agent32.md); no novelty claim is made for the general operation of weighted Euler multiplication.

For the prism, first insert all r active linear factors 1+a_i m. Their real root magnitudes 1/a_i belong to (0,1], so ordinary linear transfer succeeds starting at deficit one and never lowers the deficit. Now N=r+1, and all later insertions have N at least this large. Therefore it is enough to place every residual real root in [-1,0) and every nonreal pair m=-alpha+i beta in the common circle

    (alpha-1/2)²+beta² < 1/2-1/(4(r+1)).                     (3)

If r is small we may instead use the previous universal deficit-one ellipse, with no need to use (3).

## 2. Adjustable Appell root bound and rotated cone

In the centered-difference notation of [the Appell theorem](appell-linear-free-range-agent32.md), put Q=q+1, K=k-C/2, M=max(|w|,|u_i|), V=Q w²+sum u_i². The same proof with any 0<eta<1 gives the exact bound

    max |z| <= max(B_eta q M, A_eta sqrt(q V)),
    B_eta=1/(pi eta), A_eta=1/(sqrt(3)(1-eta²)).             (4)

Indeed the scaled Appell recurrence bounds |z| by B+qV/(12B) (1-(qM/(2pi B))²)^(-2). Take B=max(qM/(2pi eta),sqrt(qV)/(sqrt(12)(1-eta²))); the bound is at most 2B. This uses the exact log-symbol cancellation and coefficient estimate proved there, not a limiting approximation.

For a residual root m, put t=-m, R=|t|>0, c=Re(t)/R. Rotate by omega=conj(t)/R. Ordinary hyperbolicity of the centered polynomial and its cone, as in [rotated ordinary hyperbolicity](rotated-cone-free-range-agent32.md), give

    K <= Qc/(2R)+max(B_eta q M/R,A_eta sqrt(q V/R²)),
    M=max(|c|,|u_i'|)<=1,
    V=Q c²+sum (u_i')²,
    (u_i')² <= min(1,a_i R(1+c)),                          (5)

where u_i'=Re(omega u_i). These formulas are valid for all complex roots and all real square-root branches. In particular a positive real residual root is impossible: c=-1 forces u_i'=0, and the exact arithmetic-progression bound lambda(-1,0)=(q-1)/2 gives KR<=-Q/2+(q-1)/2=-1. Also E(0)=1.

Throughout the rest assume k>=400 and q<=k/5. Then

    q<=k/5, Q<=e_0 k with e_0=81/400, K>=k/2, C<=k.

## 3. At least nine active factors: the larger circle

For r>=9 put d=r/(r+1)>=9/10. Use eta=3/8 in (4), so B_eta=8/(3pi)<8/9 and A_eta²=4096/9075. Suppose a nonreal pair violates the circle (3). Since alpha=Rc, its violation means

    R²-cR>=d/4.                                             (6)

We show that neither term of the maximum in (5) can then support K.

**First term.** If it dominates, KR<=Qc/2+B_eta q. Hence c>=(2KR-2B_eta q)/Q. Combining with (6),

    d/4 <= (1-2K/Q)R²+2B_eta q R/Q
         <= B_eta² q²/[Q(2K-Q)].

The last step is the maximum of the concave quadratic, since 2K>Q. But 4B_eta² q²<d Q(2K-Q): its left side is at most (256/405)q k, whereas the right side is at least (2871/4000)q k (using Q>=q). Contradiction.

**Second term with c>=0.** Put x=c/R. From (6), 0<=x<1 and 1/R<=2 sqrt((1-x)/d). Thus

    sum (u_i')²/R² <= C(1+c)/R
      <= C[x+2 sqrt((1-x)/d)]
      <= C[x+(19/9)sqrt(1-x)].

The last inequality uses (19/9)²>40/9. Equation (5) would imply

    K <= Qx/2 + A_eta sqrt(q[Qx²+C(x+(19/9)sqrt(1-x))]).

Set u=sqrt(1-x) in [0,1]. Dividing by k and squaring the positive left margin, a contradiction follows from the following scalar inequality:

    (1/2-e_0(1-u²)/2)^2
      - (4096/(9075*5)) [e_0(1-u²)^2+(1-u²)+(19/9)u] > 0.    (7)

This is the only nontrivial scalar positivity check in the proof. Clearing the positive denominator 10454400000 gives the integer quartic

    p(u)=527444559-1992294400u+2170084482u²-83929041u⁴.

For the intervals [i/2,(i+1)/2], i=0,1, the power coefficients of 16 p((i+t)/2) are

    a_j=sum_(l=j)^4 p_l binom(l,j) i^(l-j) 2^(4-l).

The degree-four Bernstein coefficients, multiplied by the common denominator 12, are sum_(j<=b) a_j binom(b,j) (12/binom(4,j)). Their exact rows are

    [101269355328, 53454289728, 22999899984, 9906186096, 13165999572]
    [13165999572, 16425813048, 36039153888, 70998873600, 119290675200].

Every coefficient is positive, proving (7) on both closed intervals, with no numerical sampling. The complete finite certificate is kernel-checked in the accompanying Lean file.

**Second term with c<0.** Put a=-c/(2R)>0. From (6),

    1/R<=2(sqrt(c²+d)-c)/d,
    a <= (sqrt(2)+1)/(9/10) < 3.

For all c in [-1,1],

    (1+c)/R <= 1+1/d <= 19/9.                                (8)

To verify the first inequality directly, set U=1/R. The circle violation implies d U²/4+cU<=1. Thus (1+c)U<=1+U-dU²/4<=1+1/d by completing the square, with no need to optimize c. Equation (5) would imply

    K <= -Qa+A_eta sqrt(q(4Qa²+(19/9)C)).

However

    (K+Qa)^2-A_eta² q(4Qa²+(19/9)C)
      >= K²-A_eta² q(19/9)C + Qa(2K-q a) > 0.

The first estimate uses Q>=q and 4A_eta²<2. The first difference is positive because A_eta²(19/9)/5<1/4, while 2K>=k and qa<3k/5. This is a contradiction.

Thus every nonreal residual pair satisfies (3). For a real negative residual root with R>=1, c=1, M/R<=1 and V/R²<=Q+r<=Q+C. Equation (5) then gives

    K <= Q/2 + max(B_eta q,A_eta sqrt(q(Q+C))),

impossible because e_0/2+(8/9)/5<1/2 and (1/2-e_0/2)^2>A_eta²(e_0+1)/5. These are rational inequalities. Hence all residual real root magnitudes are <1. Insert the active factors first and then all residual factors using the lemma in Section 1. This proves the theorem when r>=9.

## 4. At most eight active factors: use the universal ellipse

Here C_8=sum min(a_i,8)<=64. Use eta=1/2, so B_eta=2/pi<2/3 and A_eta²=16/27. It is enough to force the earlier deficit-one ellipse

    (alpha-1/2)^2+2beta²<1/2.

If it fails, set s=sqrt(2). Then 1/R<=2(s-c) and, exactly as in the previous Appell theorem,

    sum (u_i')²/R² <= (s+1)^2 C_8/2 <=3 C_8.

If the first term in (5) dominates, completing the same square as before gives

    K <= (Qc+2 B_eta q)(s-c)
      <= Q(s+2 B_eta q/Q)^2/4
      < 289 Q/144 < k/2,

using s<3/2, B_eta<2/3, and Q<=e_0 k. In applying the bound the parenthesized coefficient must be positive, since K>0. Contradiction.

If the second term dominates and c>=0, c/(2R)<=1/2 and c²/R²<=1, so

    K <= Q/2 + A_eta sqrt(q(Q+3 C_8)) < k/2.

The last strict inequality follows from 3 C_8<=192<=192k/400 and (1/2-e_0/2)^2>(16/27)(273/400)/5. If c<0, put a=-c/(2R)<=s+1<5/2. Then K<=-Qa+A_eta sqrt(q(4Qa²+3 C_8)), but

    (K+Qa)^2-A_eta² q(4Qa²+3 C_8)
      >= K²-3 A_eta² q C_8 + Qa(2K-(37/27)q a)>0.

The first difference is positive by the preceding c>=0 bound; the last factor is positive since (37/27)q a<(37/54)k<k<=2K. Contradiction. The negative real R>=1 case is ruled out exactly as in Section 3, using the same c>=0 estimate and Q/2+B_eta q<k/2. Positive real roots were already excluded. Therefore the universal weighted transfer applies. This proves the theorem also for r<=8, including r=0.

## 5. Reproducibility and status

[Lean scalar audit](../sims/PrismCircle32.lean): eight strict kernel-checked declarations, seven axiom-free and one with propext only; includes all ten exact positive Bernstein coefficient checks for (7), the common denominator and critical rational inequalities. The circle-transfer, hyperbolicity cone and Appell arguments are analytic and not claimed fully formalized.

This gives all C<=k profiles with q<=k/5 and k>=400, improving the previous one-eighth linear theorem. The new general barrier (1) retains information about N and D and may improve further transfer arguments (especially after many known linear factors have been inserted). It does not settle the remaining central q/k interval or C>k; independent review and scoped external priority pending, no original-solution count change.
