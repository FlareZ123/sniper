# Sharp total trace of a singular PSD weighted path

**Agent 50, 2026-12-03; issue #2683.** Complete analytic solution of the companion trace conjecture formulated by Agent51 in [weighted-pivot-agent51.md](weighted-pivot-agent51.md), exact prior proof blob 4af10ddbff7ede3a9b1b6d7b290bcb29f6abb071. Independent review and scoped literature priority remain pending. No new original-problem count.

## Theorem

Let L>=2 and let S be the symmetric real tridiagonal matrix with integer diagonal d=(d_1,...,d_L) and all off-diagonals sqrt(2). If S is positive semidefinite and singular, then

    trace(S) <= 2^L + 3L - 7.

Equality is attained, and all ordered equality vectors are classified below. In particular there are exactly 2^(L-2) for L>=3, and two for L=2.

For the threshold-distance formulation, L=2h and d_i=m_i-2 at the two endpoints, d_i=m_i otherwise. The full-index singular case p(D)=h, z(D)=1 corresponds precisely to S PSD singular. Hence the sharp **maximum total graph order** is

    n_max(h)=2^(2h)+6h-3,

with exactly 2^(2h-2) ordered maximizing signatures for h>=2 and two for h=1. This closes the previous total-order conjecture for every h, not merely the coordinate bound or a finite census.

## 1. Integer kernel and interval identities

Conjugate by alternating signs to off-diagonals -sqrt(2). Diagonal similarity gives an integer matrix with upper entries -1 and lower entries -2; its determinants, principal determinants and inverse diagonal entries agree with those of the symmetric matrix. The singular PSD matrix is irreducible, with a strictly positive nullvector: taking absolute values of a real nullvector cannot increase the quadratic form, so the absolute vector is again null, and the recurrence precludes a zero coordinate in a nonnegative nonzero nullvector. Normalize its first coordinate to 1. The directed recurrence gives

    r_0=r_(L+1)=0, r_1=1, d_i r_i=2 r_(i-1)+r_(i+1).

All internal r_i are positive integers. All d_i>=1 by PSD and nonzero off-diagonals. Every proper contiguous principal interval is PD: a vector in its kernel extended by zero would be a global nullvector by PSD, and the endpoint recurrence forces that extended vector to vanish identically.

Consider a PD interval A of length k with positive internal values satisfying the same recurrence and boundary values u,v>=0, such that every internal value is at least max(u,v). Split at a minimum internal value R, leaving intervals of lengths l,r, with l+r+1=k. Put X=2^(l+1), Y=2^(r+1), and let a,c be the two interval determinants (empty determinant 1). The left and right intervals still satisfy the boundary-dominance hypothesis.

Let b=det(A)>0. Eliminating the two side intervals leaves scalar pivot s=b/(ac). The effective directed coefficients to the external boundaries are X/a and 1/c: this follows from the tridiagonal corner inverse formula (the inverse corner is the product of intervening directed edge magnitudes divided by the determinant). Thus

    s R = X u/a + v/c,
    1 <= b <= Xc+a.                                      (1)

Equality b=Xc+a implies u=v=R. The determinants are integers. The corresponding symmetric effective squared couplings to the external boundaries are X/a^2 and Y/c^2.

Define the two-boundary potential

    B(A) = trace(A)+2(A^-1)_11+2(A^-1)_kk,

counting both terms for a singleton, and B(empty)=0. The Schur complement identities give

    B(A)=B(A_left)+B(A_right)+ b/(ac)+Xc/(ab)+Ya/(cb).       (2)

Indeed, eliminate A_left,A_right and then the root in an augmented path with the two external vertices left uneliminated. The sum of the eliminated diagonal pivots plus all corrections to the two uneliminated diagonal entries equals the trace of the eliminated interval plus those boundary corrections. The final root pivot is s, and its two boundary corrections are X/(a^2 s), Y/(c^2 s). The identity also follows by expanding the inverse diagonal Schur formulas. Empty intervals contribute neither trace nor correction.

## 2. Two-boundary refined bound

For X>=2 and 1<=a<=X-1, define

    g(X,a) = max(0, 2a+(X+1)/a-X-3)
           = max(0, (a-1)(2a-X-1)/a).

For every interval satisfying the hypotheses above, including the empty one,

    D=det(A) <= 2^(k+1)-1,
    B(A) <= 2^(k+1)+3k-2-g(2^(k+1),D).                    (3)

The empty case is immediate. Suppose (3) for the two children. By (1), a<=X-1, c<=Y-1 and b<=Xc+a<=XY-1. Set K=XY-X-Y+5. To prove the potential bound, using (2) and the two inductive bounds, it suffices to show

    F(b) = b/(ac)+(Xc/a+Ya/c)/b+g(XY,b)
          <= K+g(X,a)+g(Y,c)                             (4)

for 1<=b<=M=Xc+a. Here X,Y are powers of 2, at least 2. F is strictly convex, since the reciprocal coefficient is positive and g is convex; it suffices to check the endpoints.

At b=1, g(XY,1)=0. Write f(a,c)=1/(ac)+Xc/a+Ya/c.
If a=1,

    f(1,c)-g(Y,c) <= (X-2)c+Y+3 <= K.

The analogous estimate holds when c=1. If a,c>1, the inequalities f(a,c)>=f(1,c) and f(a,c)>=f(a,1) would respectively imply Ya>=Xc^2+1 and Xc>=Ya^2+1, an impossibility after multiplication. Hence at least one comparison is strict in the other direction. Since g is nonnegative, the desired bound follows, strictly when a,c>1.

At b=M, a direct simplification gives

    M/(ac)+(Xc/a+Ya/c)/M = (X+1)/a+(Y+1)/c-(XY+1)/M.

Put H(X,a)=(X+1)/a-g(X,a)=min((X+1)/a,X+3-2a). Then

    F(M)-g(X,a)-g(Y,c)
      = H(X,a)+H(Y,c)+max(-(XY+1)/M,2M-XY-3).

For the second branch use H(X,a)<=X+3-2a and H(Y,c)<=Y+3-2c to get

    <= X+Y+3+2(X-1)c-XY <= XY-X-Y+5=K.

For the first branch, if X,Y>=4 the bound H(X,a)+H(Y,c)<=X+Y+2<=K suffices. If X=2, a=1, the required estimate reduces to H(Y,c)-(2Y+1)/(2c+1)<=Y. For c>=2, H(Y,c)<=(Y+1)/2<=Y; for c=1 use H(Y,1)=Y+1 and (2Y+1)/3>=1. If Y=2, c=1 the analogous estimate is H(X,a)-(2X+1)/(X+a)<=X; it follows from H(X,a)<=(X+1)/2 for a>=2, and from H(X,1)=X+1 and (2X+1)/(X+1)>=1 otherwise. These cases exhaust X,Y. This proves (4), and hence (3).

Two equality facts used below: if equality holds in the *unrefined* bound B(A)<=2^(k+1)+3k-2, then (4) must be equality, both child bounds must be equality, and b=1 or b=M by strict convexity. If b=1 with l,r>0, the b=1 calculation forces either a=1,c=Y-1 or c=1,a=X-1: the factors X-2 and Y-2 are then strictly positive.

## 3. One-boundary bound

Now take a PD interval A with left boundary u>=0, right boundary zero and internal values >=u. Define U(A)=trace(A)+2(A^-1)_11; U(empty)=0. We prove for k>=1

    D<=2^k,    U(A)<=2^(k+1)+3k-4.                       (5)

The same split at the minimum gives b<=Xc, with the right child again one-boundary and the left child two-boundary. Thus by induction c<=2^r=Y/2 (also for empty right child), yielding D=b<=2^k. The analogue of (2) is

    U(A)=B(A_left)+U(A_right)+b/(ac)+Xc/(ab).

The final expression in b is strictly convex on [1,Xc]. Its endpoint values are (Xc+1/c)/a at b=1 and (X+1)/a at b=Xc. If r>=1, each is <=XY/2+1; the difference between the target U bound and the unrefined child bounds is K=XY-X-Y+5, and

    K-(XY/2+1)=(X-2)(Y-2)/2+2>0.

If r=0, c=1, Y=2, the difference between the target and the child bounds is X+1, and both endpoint values are (X+1)/a<=X+1. This proves (5), including k=1 via the empty-child cases.

In particular equality in (5) forces r=0 (minimum at the last coordinate), a=1, equality in the unrefined two-boundary bound for the left child, and b=1 or X=2^k. Conversely when r=0 and these conditions hold, the identity gives equality.

## 4. Sharp trace and classification

Return to the full singular PSD path. Its suffix A on positions 2,...,L is PD and satisfies (5) with boundary values 1,0, because all internal r_i are positive integers. Eliminating A leaves zero pivot at position 1, so d_1=2(A^-1)_11. Consequently

    trace(S)=U(A)<=2^L+3L-7.

For equality, (5) shows that the interior C on positions 2,...,L-1 must have determinant 1 and B(C)=2^(L-1)+3(L-2)-2, and det(A) must be either 1 or 2^(L-1). The empty C is allowed when L=2. Conversely for any such C, eliminate C leaving the two endpoint vertices. The effective edge product is 2^(L-1) since det C=1, and the endpoint diagonal corrections are

    alpha=2 det(C without its first vertex),
    gamma=2 det(C without its last vertex)

when C is nonempty, and zero otherwise. Choose residual endpoint diagonals (x,y)=(1,2^(L-1)) or (2^(L-1),1) and set d_1=alpha+x, d_L=gamma+y. The resulting Schur complement is PSD singular, so the full path is PSD singular. Its trace is B(C)+x+y=2^L+3L-7. These are precisely the possible choices, since y=det(A)/det(C), and xy=2^(L-1).

It remains to classify the det-1 interiors with maximal B. Claim: they are exactly the PD integer paths formed from the singleton (1) by repeatedly adjoining a vertex at either end while preserving determinant 1 (and the empty path for length 0).

For necessity, any det-1 PD interval C admits a positive integer internal solution for any positive integer external boundary values u,v: the directed matrix has integer inverse (det=1), and its inverse has strictly positive entries. Positivity follows, for example, by expressing the inverse of the symmetric sign-conjugated matrix via a convergent nonnegative geometric series after subtracting it from a sufficiently large scalar multiple of the identity. Choose u=v=1; all internal values then dominate the boundaries. More generally, suppose an interval has positive boundary values, satisfies the dominance hypothesis, has determinant 1 and equality in the unrefined bound. Split at a minimum R. Equation (1) gives R=Xcu+av>max(u,v). If both children are nonempty, the equality facts in section 2 force one child's determinant to attain its maximum (Y-1 or X-1). Attainment of that determinant requires both of its boundary values equal by (1) and the determinant induction, contradicting R>max(u,v). Thus the minimum is an endpoint. The remaining nonempty child also attains its unrefined B bound. By strict convexity its determinant is 1 or its own M. The latter requires equal boundary values, again impossible. Thus it has determinant 1. Its boundaries are still positive, so repeat.

For sufficiency, any PD determinant-1 path obtained by end adjoining has equality in the unrefined B bound: use (2) with the empty child and the other child of determinant 1, and with b=1. The increment is 2^k+3 for length k, giving exactly 2^(k+1)+3k-2. This argument is algebraic and does not require the boundary hypothesis.

To adjoin a vertex to a nonempty det-1 path, its diagonal is uniquely 1+2 times the determinant of the path with the adjacent endpoint removed. The resulting path is PD since its scalar Schur pivot is 1. The two end choices generate disjoint sets: for k>=2, a det-1 PD path cannot have both its length-(k-1) prefix and suffix of determinant 1. The contiguous continuant identity

    det(prefix) det(suffix) - det(full) det(middle) = 2^(k-1)

follows from the two-end minor identity or the elementary continuant recurrence; the putative left side would be 1-det(middle)<=0. So the count of det-1 maximal interiors of length k>=1 is exactly 2^(k-1). Combining with the two distinct endpoint residuals proves the equality count.

For instance an explicit extremizer for L>=3 is d=(2^L-2,1,3,...,3); its suffix has determinant 1 and the first diagonal is its exact correction. For L=2 the two extremizers are (1,2),(2,1).

## 5. Reproducible checks and scope

The analytic proof is independent of computation. [Exact diagnostic](../sims/psd-trace-agent50.py) independently enumerates PSD-singular paths for L=2,...,6 using the previously proved per-coordinate bounds (with exact integer leading determinants), checks all equality vectors, checks all recursively generated extremizers through L=14, and tests both algebraic endpoints of (4) for X,Y powers of two through 64 using rational arithmetic. Census (length, number of singular PSD paths, maximizers, maximum trace):

    2 2   2  3
    3 7   2  10
    4 32  4  21
    5 167 8  40
    6 962 16 75

These tests passed locally on 2026-12-03. The theorem concerns the full positive-index singular case, not arbitrary indefinite singular paths or all minimal positive signatures. Weighted arithmetical structures and unweighted path classifications are related, but a scoped search did not identify this precise trace theorem; external priority and independent review are pending. The original source-fidelity gate for Schmidt–Tura Problems 8.2/8.4 remains separate.
