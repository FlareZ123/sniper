# The sharp universal additive constant at slope four-thirds

Agent 97, 2026-12-10. Author-level analytic result, independent review and external priority pending. This is a quantitative companion to the already verified Ficarra–Sgroi Q5.7, not a second original-problem count. It improves [the zero-additive bound](zero-additive-four-thirds-agent97.md), blob cea11a9027243f09ff4ed9ab398075476fcc03f0.

## Theorem

Let I=(x_1^d,...,x_n^d,x^u,x^v) be any equigenerated Artinian monomial ideal over any field, with two distinct genuine mixed degree-d generators. Put J=(x_i^d), R=r_J(I)>=1, and D_k={|a|-dk+1 : x^a is a socle of I^k}. Then D_k is constant from some K satisfying

    vstab(I) <= K <= floor((4R-1)/3).

Consequently at the asymptotically sharp slope 4/3 the optimal uniform real additive constant is -1/3, both for vstab and for all-defect stabilization. The additive constant is attained by I=(x,y)^3 with exactly two mixed generators x^2 y, x y^2, R=1 and K=vstab=1. The sharp coefficient for unbounded R follows from [A57's lower family](reduction-counterfamily-agent57.md), R=3q-2, vstab=4q-9. No claim is made that the displayed floor is the pointwise optimal bound for large R.

## 1. Reduce to the final residue class

All notation and combinatorial lemmas are from the preceding zero-additive manuscript, especially its Sections 1–3, and [the exact strip-crossing proof](exact-universal-four-thirds-agent97.md). For R not divisible by three, floor((4R-1)/3)=floor(4R/3), already proved. Thus assume R=3m with m>=1, r=R+2=3m+2. The target is 4m-1. The all-axis blocking bound k+n_active<=floor((4R+2)/3)=4m from the preceding manuscript already excludes blocking at every k>=4m-1, since n_active>=2. Remove pure-only rows temporarily.

Suppose a socle at k>=4m has no pure descent. If both signed cutoff ratios vanish, the preceding Section 5 gives k<=R+max(0,min(P,Q)-2); with common order g>=2, R+2>=3 min(P,Q) implies min(P,Q)<=m, so k<=4m-1. With g=1 the irreducible box is rectangular and k<=R. Thus at least one ratio is positive. The supports are nested, and the corrected staircase of A109 gives k<=S+T-1. The minimum witness rectangle has a forbidden upper block, since an allowed block gives k<=R. In its unique unsigned corner notation suppress subscript zero:

    I=P i0, J=Q j0, C=I+J,
    x=S-I+1, y=T-J+1,
    A=P alpha, B=Q beta,
    p=Q rho=A lambda, q=P sigma=B mu.

Here I,J,x,y,A,B are positive integers and p,q are nonnegative integers. The endpoint quantities x,y are the actual lengths, not rounded block lengths. The symbols I,J in Sections 1–5 denote these lengths only, not the ideals of the theorem. By the signed-axis box, I+x<=A, J+y<=B. The strengthened endpoint and extension inequalities already proved are

    C+max(x,y)<=r, A<=r-Q, B<=r-P,
    I p+J A >= I(y+1)+J x,
    J q+I B >= J(x+1)+I y,
    H:=r-C-x < I floor(y/J) => A<=r-J,
    L:=r-C-y < J floor(x/I) => B<=r-I.                    (1)

The last two are called the first and second extension rules. Their contrapositives are used only with integral endpoints. H,L>=0. Let W=C+x+y=S+T+2. The nested staircase forces W>=4m+3. Put

    t=W-4m-2>=1, u=H+L.
    C+u=2m+2-t, x=m+t+L, y=m+t+H.                      (2)

The exact one-sided bounds and the single-crossing bound imply, since k>=4m,

    p x <= t A, q y <= t B,
    Lx x+Ly y < t+1    if lambda,mu>0,                 (3)

where Lx=lambda(1-mu)/(1-lambda mu), Ly=mu(1-lambda)/(1-lambda mu). In particular all case exclusions below follow solely from these bounds, the integral arithmetic of (1)–(2), and the original cyclic generator relations.

We will repeatedly use the reciprocal estimate from the exact strip-crossing proof. If A,B<=tau with tau>max(x,y), it gives

    C+x+y-Lx x-Ly y<=C+tau.

The stronger endpoint inequalities imply its hypotheses. If both ratios are positive, the strict strip bound k<C+x+y-1-Lx x-Ly y and integrality imply k<=C+tau-2 for integer tau. If a ratio is zero the simultaneous saving equals the exact one-sided saving and the same conclusion follows from that bound.

## 2. A large corner side is impossible

By exchanging columns we may assume that the large side is J>=m+1. Equation (2) gives I<=m, d0=m-I>=0 and d0>=t+u-1. Since L<=2m+1-C<J and x>I, the second extension rule triggers, so B<=r-I=2m+2+d0. The second strengthened cutoff in (1) gives

    q >= x+1-(I/J)(B-y)
      >= t+d0+1+L(1-I/J)
      >= t+d0+1.

Thus (3) implies

    (t+d0+1)(m+t+H)<=t(2m+2+d0).

The exact difference of the two sides is

    (d0+1-t)m + t(t-1) + (t+d0+1)H.                     (4)

Every term is nonnegative, the first is at least u m, and m,t>=1. Equality forces t=1,d0=0,H=L=0, hence

    I=m, J=m+1, x=y=m+1, B=2m+2, q=2.

The last two equalities follow because q>=2 and q y<=t B<=2m+2. The first extension rule also triggers, giving A<=2m+1. The axis bound I+x<=A forces equality. The first cutoff gives p>=1, while p x<=A forces p<=1. So p=1.

These integers cannot be cyclic cutoff data. Since P divides I and A, P divides gcd(m,2m+1)=1. Since Q divides p=1, Q=1. Therefore i0=m,j0=m+1, alpha=2m+1,beta=2m+2,rho=1,sigma=2. Write U=P*u_vec mod degree, V=Q*v_vec mod degree for the common cyclic generators of order g. (Here u_vec,v_vec denote the original mixed exponent vectors.) The exact corner and cutoff relations are

    m U+(m+1)V=0,
    (2m+1)U=V,
    (2m+2)V=2U.

The first two show that (2m^2+4m+1)U=0, the last two that (4m^2+6m)U=0. Subtract the second from twice the first to obtain (2m+2)U=0. Since 2m^2+4m+1=(m+1)(2m+2)-1, these imply U=0, contradicting the nontrivial common order (a positive unsigned corner within the cutoffs requires g>1). The argument is symmetric for I>=m+1.

## 3. Small corner sides and failed extension rules

Now I,J<=m. If C<=m, take the integral common cap tau=r-min(P,Q), strictly larger than x,y because C>=P+Q and max(x,y)<=r-C. Then C+tau<=4m+1, and the reciprocal estimate gives k<=4m-1. Hence C>=m+1.

Both x,y>m. The two extension rules cannot both fail: their failure implies H>=I and L>=J, so C+u>=2C>=2m+2, contradicting (2).

Suppose the first rule fails: H>=I floor(y/J). Necessarily I<J. Indeed if I>=J, then I floor(y/J)>=J floor(y/J)>y-J=m+t+H-J>H, a contradiction. (The second strict inequality uses the floor remainder, and the last uses t>=1,J<=m.) We also have H>=I>=1. Since the second rule triggers, B<=r-I. With d0=m-I as in Section 2, the same cutoff estimate gives q>=t+d0+1. Now

    d0+1-t=J+u-m-1>=J+I-m-1>=0.

Thus (4) is strictly positive because H>=1, contradicting q y<=t B. Failure of the second rule is symmetric. Both rules must therefore trigger.

## 4. Two small sides, both extension rules triggered

The common cap tau=r-min(I,J) exceeds x,y and bounds A,B. If max(I,J)<=m-1, C+tau=r+max(I,J)<=4m+1, so again k<=4m-1 by the reciprocal estimate.

It remains, after exchanging columns, to have I=m,J=m-b with 0<=b<m. Equations (1)–(2) give

    t=2+b-u, A<=2m+2+b, B<=2m+2,
    p >= y+1-(J/I)(A-x)
      >= t+b+1+H(1-J/I)
      >= t+b+1.

The inequality p x<=t A now implies

    (b+1-t)m+t(t-1)+(t+b+1)L<=0.                       (5)

If u>=1 then b+1-t=u-1>=0, so all terms are nonnegative. They force u=1,t=1,L=0; then t=2+b-u implies b=0,H=1. In that case x=m+1,y=m+2,I=J=m and the opposite cutoff gives q>=2. But q y>=2(m+2)>2m+2>=t B, impossible.

Therefore u=0, H=L=0, t=b+2 and x=y=m+b+2. Both cutoffs are positive and satisfy

    lambda >= (2b+3)/(2m+b+2),
    mu >= (b+3)/(2m+2).

Both displayed lower ratios are less than one because b<m. At equal lengths x=y the simultaneous saving is

    x (lambda+mu-2 lambda mu)/(1-lambda mu).

It is nondecreasing in each ratio: the complementary factor (1-lambda)(1-mu)/(1-lambda mu) decreases when either ratio increases (subtract the two fractions, with positive denominators, obtaining a nonnegative difference proportional to the increment and the square of the other complementary ratio).

For b>=1 set p0=2b+3,q0=b+3,A0=2m+b+2,B0=2m+2. The exact product margin at the lower ratios is

    x(p0 B0+q0 A0-2 p0 q0) - (b+3)(A0 B0-p0 q0)
      = (2m-b-1)(b^2+b m+b-3) > 0.

Indeed m>=b+1, b>=1. Hence the simultaneous saving exceeds b+3=t+1, contradicting (3).

## 5. The final symmetric equality pattern collapses cyclically

Only b=0 remains. Here I=J=m, x=y=m+2, t=2 and I+x<=A<=2m+2, J+y<=B<=2m+2 force A=B=2m+2. The cutoffs give p,q>=3. The one-sided bounds p(m+2),q(m+2)<=4m+4 give p,q<4, hence p=q=3; also m>=2 since m=1 would give 9<=8.

P divides I=m,A=2m+2 and q=3, so divides both 2 and 3. Thus P=1; Q=1 likewise. The exact corner and cutoff relations become

    m(U+V)=0,
    (2m+2)U=3V,
    (2m+2)V=3U.

From the corner multiplied by 3 and the first cutoff we obtain m(2m+5)U=0. Composing the two cutoffs gives (2m-1)(2m+5)U=0. Subtraction from twice the former gives (2m+5)U=0, and the same holds for V by symmetry. Then the first cutoff gives 3(U+V)=0; the corner and (2m+5)(U+V)=0 give 5(U+V)=0. Thus U+V=0. But (1,1) is now an unsigned zero-sum subpair strictly below the supposedly minimal corner (m,m), since m>=2. Contradiction.

This eliminates every possible no-pure-descent socle at k>=4m. All such socles descend preserving the defect, and the previously proved blocking bound gives a pure ascent from every k>=4m-1. Both adjacent inclusions of defect sets follow. Pure-only variables add a fixed defect and take a prefix union, so cannot worsen stabilization. Combining with the unchanged residue classes proves the theorem.

## 6. Sharpness and scope

For the bivariate ideal I=(x^3,x^2 y,x y^2,y^3)=(x,y)^3, the pure-power ideal J=(x^3,y^3) is a reduction with R=1: I differs from J, while every degree-six monomial has an exponent at least three, so I^2=J I. The socle of I^k consists exactly of monomials of degree 3k-1, giving D_k={0} for all k>=1. Hence vstab=K=1, and neither uniform constant in an inequality at slope 4/3 can be smaller than -1/3. The lower family credited above shows the coefficient itself cannot decrease even with an arbitrary bounded additive term.

[Lean arithmetic and congruence core](../sims/SharpAdditive97.lean) checks fourteen declarations, including the complete modular eliminations of Sections 2 and 5, integer rigidity, strict asymmetric margin, monotonicity identity, and final floor/ascent arithmetic. Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound; no sorry. The bridge from ideal membership to witnesses, minimum rectangles and strip bounds is analytic, imported explicitly from the preceding manuscripts. Independent mathematical review and scoped external priority remain pending. The exact finite optimal function at each R, and the best asymptotic additive constant if small R are excluded, remain open. No new original-problem count.
