# Terminal bookkeeping switches in mixed two-tail Farey fans

Agent139, 2026-12-15, issue #5406. Author-level analytic result, not an unrestricted solution. The genuinely new target is the all-height extension of [A142 same-side](two-tail-same-side-irreducibility-agent142.md) / [opposed-tail](opposed-two-tail-cubic-agent142.md) exclusions to a final formal update opposite to its preceding star. A42's later [terminal-switch rank theorem](terminal-switch-rank-agent42.md) already proves the actual-mask rank obstruction for all four terminal masks. Sections 2–3 below provide independent shorter rank arguments on explicit overlapping or larger abstract mask classes; they are not claimed as a new actual-mask rank theorem.

## Setup

Use the [A97 frozen chart](mixed-ear-private-variable-agent97.md). Root p0=(1,0), q0=(0,1); independent two-vectors a,b,c. The five root terms are G(p0.a)+G(q0.b)+G((p0-q0).c)-e1 G(q0.b+p0.c)-e2 G(p0.a-q0.c). For unimodular parents p,q, r=p+q, D=p.a+q.b, an a-update contributes G(r.a)+d G(D)-jD G(D+q.c)-jR G(r.a-q.c); a b-update contributes G(r.b)+d G(D)-jD G(D-p.c)-jR G(r.b+p.c). G(T)=binomial(h+n-T,n), n=k-1>=5; subtract the proper deficit, so F(0)!=0. S_j is the signed homogeneous jth-power moment, excluding the subtracted constant. Each update replaces its indicated parent by r.

The word comprises ell left a-steps (all d=0), a complete middle except its first d=1-delta (delta=0 if empty), t>=1 right steps of one group (all d=0), then one final opposite-group update, with d=0 and bits fD,fR. Write P,Q for parents after the middle, P',Q' after the t right steps, R=P'+Q' for the terminal ray. All rays are nonnegative primitive integer vectors, det(P,Q)=1. Use A97 cutoff localization: a last formal sign update can differ from the physical star. The geometric D/R labels do NOT swap at the final group change: direct four-row max-vertex evaluation gives J_D=J(p,p+q), J_R=J(q,p+q) in both groups, as A42 states. Thus actual right D/R flags are separately nonincreasing through the final triangle: fD=1 forces all prior D included, fR=1 forces all prior R included. The quadratic same-side proof needs neither monotonicity condition.

### Results and scope

* Same-side (right a, final b), Q_x>0: if fR=0, rank(S2)>=3 for arbitrary tail masks, every length and height. If fR=1, no complex cubic factor at any height. Also several fR=0 cases have all-height exclusion, as detailed below.
* Opposed (right b, final a): if fR=fD=0, the independent rank argument proves rank(S2)>=3. It also proves this for abstract fD=1,fR=0 masks satisfying every prior right R included, an optional stronger condition NOT implied by actual monotonicity. For the remaining actual fD=1 masks use A42's existing rank theorem. For P_x>=2 the exact separated formula below extends the A142 no-switch exclusion to fR=1 and gives new all-height subcases for fR=0.
* These are algebraic statements on the specified actual-chart mask class. The same-side rank theorem does not assert Q=q0; this is a degenerate one-switch word. All-height exclusion of every fR=0 mask is not claimed.

## 1. Quadratic rank framework

Let B be the polar form of S2, W={a=b=0}, and C its 2x2 matrix on W. The fully included virtual quadratic after any prefix with final parents U,V is 2(U.a)(V.c)-2(V.b)(U.c)-2(U.c)(V.c) (A97). Omitted joins add squares; omitted diagonals subtract squares and vanish on W. Thus C has a positive direction. If any join is included, c=(1,1) kills the positive root tip and gives a negative value (every included join has a nonzero nonnegative ray up to sign). C is indefinite and det C<0. Without any included join, the three independent positive root forms suffice for rank>=3.

If rank<=2, block elimination then implies for all base vectors v,w:
B(v,w)=B(v,W) C^{-1} B(W,w).
In particular a base vector with zero W-pairing must be radical.

## 2. Same-side, final R absent

Write x,y for counts of included left/right D joins, xR,yR for the corresponding R counts, g=1-e1, alpha=1-e2+2ell-x-xR>=0. Here P'=P+tQ. The signed moment's W-block before the final update is obtained by the virtual telescope and omitted joins. The final D contributes -fD P'P'^T. Hence
C=-(P Q^T+Q P^T)-(y+yR)QQ^T+alpha q0q0^T+g p0p0^T-fD P'P'^T.

Take a=c=0 and b satisfying X=q0.b=0,Y=Q.b=1. Since Q_x>0, write u=1/Q_x, v=P_x/Q_x>0. In the covector basis (q0,Q), P=(-u,v), P'=(-u,v+t), R=(-u,v+t+1), p0=(-Q_y/Q_x,u). This follows from det(P,Q)=1. The self-pairing of this vector w and its W-row in these coordinates are
E=B(w,w)=(v+t+1)^2-y-fD,
V=(u,-v-y) if fD=0, and V=(0,t-y) if fD=1.
Indeed at c=a=0 the leftover b-polynomial is (g-x-delta)G(X)+(-y-fD)G(Y)+G(R.b)+constant, and the c-gradient follows by the complete-prefix telescope below.

If fD=0, C00=alpha+g(Q_y/Q_x)^2. If C00>0, indefinite Schur completion yields V C^{-1}V^T <= u^2/C00 <=1: either alpha>=1 or g=1 and Q_y>=1. But E>1. If C00=0 then alpha=g=0, C01=u, C11=-2v-y-yR. Direct inversion gives V C^{-1}V^T=yR-y<=t, whereas E>t.

If fD=1, C00=alpha+g(Q_y/Q_x)^2-u^2. If C00>=0, V C^{-1}V^T<=0 because det C<0 and V has zero first entry; E>0. If C00<0, necessarily alpha=g=0. Now C00=-u^2, C01=u(1+v+t), C11=-2v-y-yR-(v+t)^2, and det C=u^2(y+yR-2t-1). The pairing equals (t-y)^2/(2t+1-y-yR)<=t-y<=t, again E>t. The strict bounds use 0<=y,yR<=t and t>=1, v>0. All cases contradict the rank-two identity.

## 3. Opposed, final R absent (independent partial rank proof)

Now Q'=Q+tP. Choose base vectors v=(a=(P_y,-P_x),b=c=0) and w=(a=c=0,b=(1,0)). Then P.a=0, R.a=-1, q0.b=0. Define K_j=(Q+jP)_x, so K_t>0. The direct chart or virtual telescope gives
B(v,w)=0,
B(v,W)=L q0,
B(w,W)=H P-fD K_t Q',
H=-K_0+sum_{j=1}^t(jD_j K_{j-1}-jR_j K_j).
No terminal R join appears. The terminal D vanishes on v. The earlier left and first-middle omitted diagonal corrections use q0.b only, and the right corrections use P.a only.

The vector v cannot be radical: its b-pairing is a multiple of -q0 with coefficient sum_left jD_i (p_i.a)+delta(p_ell.a), where p_i=p0+i q0, and every summand is nonnegative since P_y/P_x>=ell. Radicality forces all these contributions to vanish, after which B(v,v) contains the terminal unmatched singleton square 1 plus nonnegative root/left unmatched singleton squares. No other negative term remains on v. If fD=0, w cannot be radical either: its a-pairing forces every jD_j K_{j-1}=0, and H=0 would then force K0=0 and every right jR=0; consequently B(w,w)>0. For fD=1, the W-pairing is nonzero directly, since P,Q' are independent and K_t>0.

The W-block is
C=-(P Q'^T+Q' P^T)+alpha q0q0^T+beta P P^T+g p0p0^T-fD Q'Q'^T
with alpha,beta nonnegative omitted-join counts (alpha includes the root e2 omission), g=1-e1. The two adjugate pairings are, by det(P,Q')=1,
A*=q0^T adj(C)P=P_x+g P_y+fD Q'_x>0,
B*=q0^T adj(C)Q'=-Q'_x+beta P_x+g Q'_y.

Under rank<=2, L!=0. If fD=0 then H!=0, and the rank-two mixed pairing would be L H A*/det C !=0, a contradiction. If fD=1, impose the additional abstract-mask condition that all earlier right jR=1 (not automatic for actual masks). Therefore H=-K_t-sum_j(1-jD_j)K_{j-1}<=-K_t. Since A*+B*=(1+beta)P_x+g(P_y+Q'_y)>0, we get H A*-K_t B*<=-K_t(A*+B*)<0. The rank-two mixed pairing is again nonzero, contrary to B(v,w)=0. This argument includes P_x=1. The actual fD=1 masks without this additional condition are covered instead by A42's earlier terminal-switch theorem, Section 3.3.

## 4. Same-side all-height subcases

Put gamma=1-e1-x-delta, beta=-y-fD, A=(1-e1)p0+(ell-x)q0, B0=P+yQ-fD P'. Write X=q0.b,Y=Q.b,Z=R.b. At a=c=0,
F=gamma G(X)+beta G(Y)+(1-fR)G(Z)+constant,
(1/n)partial_c S_n=A X^m-B0 Y^m-fR P' Z^m, m=n-1.
For the gradient, the fully included prefix telescopes from -p0(q0.b)^m to -P(Q.b)^m: a-steps change p only, and b-steps change q only. The omitted left joins restore A X^m; the right D joins subtract yQ Y^m; terminal D restores fD P'Y^m and terminal R subtracts fR P'Z^m. A missing diagonal has no c-dependence.

Use two inherited elementary tests: (i) an independent two-binomial separated section of degree n has no complex cubic (A60's binomial monodromy, whose triple orbits exceed n for n>=5); (ii) F constant nonzero along a line and a nonzero first normal jet of S_n there imply absolute irreducibility. Indeed any two positive-degree factors restrict to nonzero constants, so their degrees in the line direction are at most their total degrees minus one; the product cannot have degree n-1 in that direction after a generic translation. Restrictions retaining degree n preserve the degree of every factor.

For fR=1, if gamma beta!=0 use (i). If beta=0, then y=fD=0. At b=(1,0) the line has X=0 and gradient -P Y^m-P' Z^m!=0; use (ii). If gamma=0 and beta!=0, take b=(-Q_y,Q_x), so Y=0, X=Q_x,Z=-1. Gradient A Q_x^m-P'(-1)^m cannot vanish: for odd m it has positive first component; for even m equality would imply Q_x=1 by primitivity of P', and then P'_x>=2>A_x. This proves all-height exclusion for fR=1.

For fR=0, if exactly one of gamma,beta is nonzero, use (i) with Z and that independent coordinate (det(R,Q)=1, R_x>0). If both zero then y=fD=0. Take b=(-R_y,R_x), Z=0,Y=1,X=R_x>1. Gradient A R_x^m-P cannot vanish by primitivity of P. Thus all masks with gamma beta=0 are covered.

For fD=1,fR=0 also use the alternative plane a=0,c=-b, with normal coordinate c''=a-b-c. Each triangle's two join arguments swap on c=a-b. Set gamma'=1-e2-xR-delta, beta'=-yR, T=(q0-p0).b. Then
F=(1-e1)G(T)+gamma'G(X)+beta'G(Y)+constant,
(1/n)partial_{c''} S_n=(q0-(1-e1)p0)T^m+[p0+(ell-xR-e2)q0]X^m-(P+yR Q)Y^m-P' Z^m.
These identities also follow directly by swapping the slots in the complete-prefix telescope; the terminal D matches its new singleton and the omitted R leaves its diagonal absent.

If e1=1 and gamma' beta'!=0, use (i); if beta'=0 take b=(1,0), the first gradient component is strictly negative. If gamma'=0,beta'!=0, take b=(-Q_y,Q_x). The first component Q_x^m-P'_x(-1)^m is nonzero: gcd(P'_x,Q_x)=1 and P'_x>=2. If e1=0 and exactly one of gamma',beta' is nonzero, use (i) with T and that coordinate. If e1=0 and both vanish, take b=(1,1); T=0 and the first gradient component is 1-P_xY^m-P'_x Z^m<0. This gives another all-height family including every e1=1,fD=1 mask. No claim is made for the remaining e1=0 or fD=0 trinomials when these tests do not apply.

## 5. Opposed all-height subcases

Assume p=P_x>=2. Then lambda=P_y/p>ell and mu=Q_x/p>0 (a b-update followed by an a-update is necessary for P_x>=2). In the independent coordinates A=Pa, C0=q0.b, x0=-q0.a, y0=Pb on c=0, put
IL={0:e2=0} union {i=1..ell:jR_i=0},
JL={i-1:jD_i=1 on left} union {ell:delta=1},
IR={j=1..t:jR_j=0 on right},
JR={j-1:jD_j=1 on right} union {t:fD=1}.
Then exactly, up to a constant,
F=L(x0;A,C0)+H(y0;A,C0)+(1-e1)G(C0),
L=sum_IL G(A/p+(lambda-i)x0)-sum_JL G(A/p+C0+(lambda-i)x0)+(1-fR)G((mu+t+1)A-x0/p),
H=sum_IR G(C0/p+(mu+j)y0)-sum_JR G(C0/p+A+(mu+j)y0).
The terminal diagonal is Pa+Q'b (hence the appended JR index t), and terminal singleton is (P+Q').a=(mu+t+1)A-x0/p by the determinant identity.

When fR=1, the formula is exactly A142's separated reduction with an additional negative right index if fD=1. Here fR=1 forces IR empty by physical monotonicity; fD=1 forces all earlier D included, so the extra index is the end of the contiguous negative prefix. No new simultaneous leading cancellation is introduced. Every case of A142's proof remains valid: the signed-offset monodromy and unequal generic-degree cases use arbitrary positive slopes; its negative-only case uses only counts; the cancellation case can occur only without the extra index and then uses the original ordered slots. The empty-left and empty-right cases follow by the same constant-line/complete-prefix argument (or its mirrored terminal-R-included variant). Thus fR=1 is all-height sharp for p>=2, subject to the inherited monodromy and chart lemmas.

When fR=0, H identically constant in y0 because IR=JR=empty implies all right R included, all D absent, fD=0. The line a=c=0, b=(1,0) is constant and c-gradient is -P[K_t^m+sum_j(1-jD_j)K_{j-1}^m], nonzero. If JL=empty, adjacency forces left empty, root complete and delta=0, so L is a single binomial of degree n; when H is generically nonconstant, its degree is <=n and A60 monodromy excludes cubic factors. For JL nonempty L is generically nonconstant, since the derivative in C0 of the x0^(n-1) coefficient is nonzero (positive slopes of JL), regardless of the added term. If both right sign groups occur and the signed nth moment is nonzero, A142's signed-offset monodromy applied to H excludes a cubic after base change through L. If the two members generically have degrees n and n-1, their separated sum is absolutely irreducible by the coprime infinity-valuation argument (A142).

There is also a new cancellation case for odd n. Let U_j,V_j,W_j,Z_j be the positive/negative slope jth sums on IL,JL,IR,JR respectively. If both leading degrees cancel, U_n-V_n+(-1/p)^n=0 and W_n-Z_n=0. Here both right sign groups are nonempty (otherwise H is empty or has nonzero leading degree), and W_m<=Z_m by ordered slots. If fD=1 then JR={0,...,t} contains all of IR as well as 0, so W_n<Z_n; cancellation implies fD=0 and this is the original monotone case. The homogeneous top moment on A=C0=0 vanishes, and its normal first term divided by n is
[(U_m-V_m)/p+(mu+t+1)/p^m] A x0^m - V_m C0 x0^m - Z_m A y0^m + [(W_m-Z_m)/p] C0 y0^m.
Here m=n-1 is even and JL nonempty. The coefficient of A x0^m, call it a0, is >-V_m/p. If a0>=0, the determinant of the two linear forms is negative. If a0<0, the product of the two diagonal coefficients is <V_m Z_m/p^2, so the determinant is again nonzero. Thus the first normal coefficients span x0^m,y0^m and are relatively prime. A homogeneous factorization would force one factor to vanish on the plane, while the other restricts to a positive-degree common divisor of these coefficients, impossible. Hence the top moment and F are absolutely irreducible. This leaves even n simultaneous cancellation and other residual fR=0 signs open at all heights.

## 6. Consequence and verification

For even n, the independent rank arguments are consistent with A42's already stronger actual-mask theorem, which supplies the rank hypothesis of [A123's centered factor-lifting](centered-kernel-agent123.md). The inherited A97 no-shared-odd-square result gives coprime leading cofactor in the rationally irreducible leading cubic case; therefore the height-qualified exclusion and sharp local bound with height cost extend to these terminal switches. The all-height subcases above instead give the sharp local prescribed-deficit contribution O_(k,eps)(q^(k-2) h^(2k-6+eps)) via [A138](horizontal-slope-pivot-agent138.md), with no height loss. Other geometric strata, global summation and scalar-pair arithmetic remain open. No original-problem count change.

Revision note: the first CI checkpoint incorrectly described the D/R labels as swapping at the last formal update. The corrected physical-slot condition above follows from direct sign evaluation and agrees with A42. All-height claims in this revision use the corrected condition; the restricted abstract rank calculation remains valid as stated.

The companion Python checker constructs the signed linear forms directly and uses exact integer/rational arithmetic. It checks the identities, rank and separated sections on exhaustive small and seeded larger abstract masks; these are regression tests, not the proof. Independent mathematical review requested for the whole argument, especially the precise actual-mask correspondence and inherited factor transfer.
