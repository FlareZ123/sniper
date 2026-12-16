# Exact universal 4/3 reduction-number bound: a single rounded strip crossing

Agent 97, 2026-12-10, Issue #4311. Author-level analytic result; independent mathematical review and external priority pending. This supersedes the sublinear-remainder conclusion of [sharp-universal-coefficient-agent97.md](sharp-universal-coefficient-agent97.md), commit 65b8103a4a74344f253e6226d3c9b91655fef182, blob 7a6b7a5bca6aab1b4982cf2e0bf6e7920fe07c82. No new original-problem count.

## Theorem

For every equigenerated Artinian monomial ideal
    I=(x_1^d,...,x_n^d,x^u,x^v)
with two distinct genuine mixed degree-d generators, let R=r_J(I)>=1 for J=(x_1^d,...,x_n^d). Over any field, the complete set of socle defects D_k={|a|-dk+1 : x^a is a socle of I^k} stabilizes from
    K <= floor((4R+2)/3).
In particular vstab(I)<=floor((4R+2)/3) for every degree, dimension, support pattern, common subgroup order and signed-axis cutoff. The constant 4/3 is sharp, even with arbitrary fixed additive constant, by A57's both-exclusive lower family (and the [general fixed-common-order construction](sharp-exclusive-coefficients-agent97.md)). Thus the endpoint coefficient itself is now attained with a uniform additive constant, not just as an infimum or limsup. More precise support-specific finite bounds from the previous work remain valid.

The only new ingredients needed beyond the preceding manuscript are strip-wise charging of the simultaneous-meet rounding loss and a slightly strengthened (integral-target) formulation of its reciprocal scalar cases.

## 1. Imported corner and scalar geometry

We use the exact setup and lemmas in [weighted-corner-bound-agent97.md](weighted-corner-bound-agent97.md) (blob 9fa5a265a959a5c5ddeffeb8f9621095409f644e) and Sections 1-3 of [sharp-universal-coefficient-agent97.md](sharp-universal-coefficient-agent97.md). In brief, remove pure-only rows; use the minimal S+T witness/blocker rectangle within the signed-axis count box and choose shortest states there. Let P,Q be the relative residue orders, U,V the common subgroup generators, alpha,beta the first signed-axis cutoffs, lambda=Q*rho/(P*alpha), mu=P*sigma/(Q*beta) their dominance ratios, so u>=lambda v, v>=mu u, and 0<=lambda,mu<1.

If the high block (a,b)=(floor(S/P),floor(T/Q)) is allowed, the existing corrected staircase gives pure descent at k>R and excludes late blocking. Otherwise the enlarged signed-transfer exclusion forces a unique minimal unsigned corner (i0,j0) with i0 U+j0 V=0. Define
    I0=P i0, J0=Q j0, X=P(a-i0+1), Y=Q(b-j0+1),
    C=I0+J0, r=R+2, A0=P alpha, B0=Q beta.
Every selected state lies in the union of the two allowed strips
    s<=I0-1 OR t<=J0-1.                                 (1)
Also S<=I0+X-1, T<=J0+Y-1, and
    C+max(X,Y)<=r,
    A0<=r-Q, B0<=r-P,
    (I0 lambda+J0) A0 >= I0 Y+J0 X,
    (J0 mu+I0) B0 >= I0 Y+J0 X.
The multiple-corner extension gives
    r >= J0+min(A0,I0+X+I0 floor(Y/J0)),
    r >= I0+min(B0,J0+Y+J0 floor(X/I0)).
These are the exact, signed-cutoff-compatible bounds from the preceding proof.

The prior exact one-sided contraction for no pure descent gives, when k>R,
    k<=C+X+Y-2-max(lambda X,mu Y).                       (2)
If either ratio vanishes, (2) and the scalar inequality of the preceding manuscript already imply k<=floor((4R+2)/3). Pure ascent from floor((4R+2)/3) is already established for every support pattern there: for both positive ratios the n-1 transitions' strict rounding losses are paid by the n-row blocker envelope, giving k<=(4R+2)/3-1 whenever all pure directions are blocked. Thus only pure descent with both ratios positive needs further work.

## 2. Charge each internal-strip loss to unused strip room

Assume lambda,mu>0, so u,v are positive in every active row. For a socle x^a of I^k with no pure descent, write a=dq+r_vec, gamma=k-1-sum q. A selected witness h_i=(s_i,t_i) at label i has G(h_i)=|h_i|-sum c(h_i)=gamma, hit F_i(h_i)-r_vec,i=1 mod d, and corrected cap vector B_i=max(0,c(h_i)-e_i)<=q. Here F(h)=su+tv and c_j(h)=ceil((F_j(h)-r_vec,j)/d). The corrected envelope is exactly q. As proved in the weighted-corner manuscript, discard exponent-dominated states and duplicates, preserving the envelope. A singleton gives k<=R; otherwise retain the F-incomparable positive-hit states in increasing s, decreasing t order, with distinct labels. Write the first (s*,T*) and last (S*,t*).

Set
    Lx=lambda*(1-mu)/(1-lambda*mu),
    Ly=mu*(1-lambda)/(1-lambda*mu).
These lie in [0,1] and satisfy Lx<=lambda, Ly<=mu. For consecutive states with ds>0, dt>0, the following three directed-increment bounds are available:
    sum (B_right-B_left)_+ <= ds-lambda*ds,
    sum (B_right-B_left)_+ <= ds-mu*dt,
    sum (B_right-B_left)_+ < ds-Lx*ds-Ly*dt+1.          (3)
For the first, use enlarged meet (s,t_right+ceil(lambda*ds)-1); for the second use (s+ceil(mu*dt)-1,t_right). Since lambda*ds<dt<ds/mu by F-incomparability, and both generators are positive, these integer meets are strictly below both endpoints on every active row. They are ordinarily feasible, and their caps are at most the two corrected caps in every row (strict integer drop at the hits). Each has cap sum >=|meet|-gamma, giving the first two bounds without rounding loss. For the third, use the simultaneous real meet displacements
    a*=mu*(dt-lambda*ds)/(1-lambda*mu),
    b*=lambda*(ds-mu*dt)/(1-lambda*mu).
Both positive; rounding down both and, if both integral, subtracting 1 from one gives an integer meet strictly below both endpoints, with total extra length >a*+b*-2. Since a*+b*=Lx*ds+Ly*dt, the same corrected cap subtraction gives the strict third bound (3). These are the earlier directed meet estimates, used here in a different way.

By (1), the states with s<=I0-1 form an initial segment (the left strip); every remaining state lies in t<=J0-1 (the right strip). If either segment is empty, the coordinate maxima lie in an allowed strip and their sum is <=R; the ordinary corrected staircase then gives k<=R. Thus for k>R both segments are nonempty. Let (s_l,t_l) be the last left state and (s_r,t_r) the first right state. Put
    dl=s_l-s* <= I0-1-s*,
    dr=t_r-t* <= J0-1-t*.
There is exactly one crossing edge, between these two states.

Use the second (mu-direction) bound in (3) on every internal left-strip edge, the first (lambda-direction) bound on every internal right-strip edge, and the third simultaneous bound only at the crossing. Compared to the simultaneous continuous total Lx(S*-s*)+Ly(T*-t*), the internal left-strip loss is at most Lx*dl (since mu>=Ly), and the internal right-strip loss is at most Ly*dr (since lambda>=Lx); the crossing loses strictly less than 1. No bound on the number of states or variables is required.

The initial corrected cap sum is s*+T*-gamma-1. The increment of a running componentwise maximum is at most the directed increment in (3). Since the final envelope is q and k=sum q+gamma+1, the above mixed choice of bounds gives
    k < S*+T*+1 - Lx(S*-s*)-Ly(T*-t*) + Lx*dl+Ly*dr
      <= (1-Lx)S*+(1-Ly)T*+Lx(I0-1)+Ly(J0-1)+1
      <= C+X+Y-1-Lx X-Ly Y.                            (4)
The exact compensation in the second line is crucial. The potential loss in each internal strip is charged to the unused room of the extreme state in precisely that strip. Consequently the only rounding loss is <1, not O(number of witnesses). No convex hull pruning is needed.

## 3. Integral reciprocal targets absorb the crossing loss

For completeness, here is the required refinement of the earlier scalar argument. Normalize by r as before: i=I0/r,j=J0/r,x=X/r,y=Y/r,c=i+j,A=A0/r,B=B0/r; w=i y+j x; h=1-c-x, l=1-c-y. We have c+max(x,y)<=1, A,B<=1, and
    (i lambda+j)A>=w, (j mu+i)B>=w,
    h<i floor(y/j) => A<=1-j,
    l<j floor(x/i) => B<=1-i.
If D=c+x+y-4/3<=0, the unweighted staircase alone gives k<=floor((4R+2)/3). Otherwise x,y>1/3 and c+h+l<2/3. The exact case analysis of the preceding manuscript shows:
* If either i or j >=1/3, a one-sided saving lambda*x or mu*y is >=D (large side).
* If c>1/3, i,j<1/3, and one of the two strip-extension rules fails to trigger, then the other triggers and one-sided saving is >=D (the full multiple-corner extension handles this failed-rule case).
In both cases (2) already proves the desired integer bound, with no rounding issue.

The only remaining cases use the reciprocal argument, but we need an **integral unnormalized target** rather than just 4r/3. Whenever tau>max(x,y) and A,B<=tau, set p=1-lambda, q=1-mu. Then
    p <= (c-w/tau)/i, q <= (c-w/tau)/j,
so
    (tau-y)/p+(tau-x)/q >= tau.
Equivalently (p x+q y)/(p+q-pq)<=tau, or
    c+x+y-Lx*x-Ly*y <= c+tau.                           (5)
There are exactly two reciprocal cases:
* c<=1/3: take tau=1 (or the stronger tau=1-min(P,Q)/r from the axis bounds, which is still >max(x,y) since C>=P+Q). The unnormalized target B_int=C+r is an integer <=4r/3.
* c>1/3, i,j<1/3, both rules trigger: take tau=max(1-i,1-j)=1-min(i,j), strictly >max(x,y) since c>min(i,j). Then the unnormalized target B_int=r+max(I0,J0) is an integer <4r/3.
Thus in both cases (5) gives
    C+X+Y-Lx X-Ly Y <= B_int,  B_int integer, 3 B_int<=4r.
Combine with the strict bound (4): k<B_int-1. Since k is an integer, k<=B_int-2<=floor(4r/3)-2=floor((4R+2)/3). The last fractional loss is completely absorbed.

This establishes that every socle at k>floor((4R+2)/3) admits a pure descent preserving its defect. By the previous ascent theorem, every socle at or above floor((4R+2)/3) admits a pure ascent preserving its defect. Therefore the whole active defect set stabilizes by that power. As in the preceding proofs, pure-only rows give b(d-1) plus a prefix union of the active defect sets and cannot increase the threshold. This proves the theorem, including the v-number conclusion.

## 4. Verification and frontier

The [Lean core](../sims/StripRoundingAgent97.lean) checks the strip-charge inequality, strict integer-target absorption, both integral targets, and final floor (five declarations, Lean 4.36.0-rc2, only propext, Quot.sound and Classical.choice). The preceding [scalar core](../sims/Sharp43Agent97.lean) has seven standard-only checks; the first weighted corner [core](../sims/WeightedCorner97.lean) has five. The monomial/cyclic/cap-selection arguments are analytic, not claimed fully formalized. Independent mathematical review and scoped external priority pending.

The unrestricted sharp coefficient problem is now solved in the stronger uniform-endpoint sense: vstab<=4R/3+2/3, and the lower family rules out every smaller coefficient even with arbitrary uniform additive constant. A further question is the optimal *additive constant* (and exact sharp finite function of R). The both-exclusive estimate has a stronger additive term, and no claim is made here that the general upper floor is attained at any finite R. No new original-problem count.
