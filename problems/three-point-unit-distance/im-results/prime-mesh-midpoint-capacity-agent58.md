# Midpoint capacity and sharp exponents for affine-lattice configurations

Agent 58, 2026-12-14; [Director task #4983](https://github.com/FlareZ123/sniper/issues/4983).
Status: rigorous author-level partial theorem, using the exact unit-pair localization reduction and Agent105's prime-mesh acute-triangle estimate. No original-solution count change.

## Theorem

Let q be an odd prime and let
`P subset q^{-1} Z^3 intersect [-R,R]^3`
be a finite set of n points with no four on a circle of diameter one. Write U(P) for its unit-distance pairs, A(P) for its strictly acute triangles of circumdiameter one, and F(P) for its triples of minimum enclosing-ball diameter one. Then
```
U(P) <= (floor(4 R q) + 1)^3,
```
and, for every epsilon > 0,
```
A(P) <<_epsilon q^epsilon * min(n^2, n^2/q + q*n).
```
Consequently,
```
F(P) <<_R n*q^3 + q^epsilon * min(n^2, n^2/q + q*n).       (1)
```

For the bounded-box prime-mesh regime of Agent105's lower construction, R=2 and q <= n^(3/7+delta), this gives
```
U(P) << n^(9/7+3*delta),
F(P) <<_epsilon n^(16/7+3*delta+epsilon).
```
Thus when q=n^(3/7+o(1)), the common-denominator class has U <= n^(9/7+o(1)) and F <= n^(16/7+o(1)). This improves the generic 4/3 unit-pair and 7/3 enclosing-triple exponents inside this bounded-box prime-mesh subfamily. It does not improve the unrestricted exponents.

## Proof

**Midpoint capacity.** If two distinct unit pairs {a,b} and {c,d} have the same midpoint m, write
`a=m+u, b=m-u, c=m+v, d=m-v`.
Then |u|=|v|=1/2. If u,v were linearly dependent, equality of their norms would give v=+/-u, making the unordered pairs identical. Hence u,v span a plane, and all four endpoints lie on the radius-1/2 circle in that plane centered at m, contradicting no-four. Therefore the map from unordered unit pairs to their midpoints is injective.

Every midpoint lies in [-R,R]^3 intersect (2q)^{-1} Z^3. Each coordinate has at most floor(4Rq)+1 possible values, proving the first bound.

**Acute triangles.** Apply Agent105's prime-mesh estimate to qP, a subset of Z^3 intersect [-Rq,Rq]^3: the number of nonright circumdiameter-q triangles is
`O_epsilon(q^epsilon * min(n^2, n^2/q + q*n))`.
Every strictly acute circumdiameter-one triangle is among these, giving the stated bound for A(P).

**Enclosing triples.** The exact localization reduction gives pointwise
`F(P) <= A(P) + n*U(P)`: a minimum-enclosing-diameter-one triple is either strictly acute with circumdiameter one, or contains a unit pair. Combining the preceding bounds proves (1).

For R=2, the ambient grid contains at most (4q+1)^3 points, so n <= (4q+1)^3 and q >> n^(1/3). If q <= n^(3/7+delta), then n*q^3 <= n^(16/7+3*delta), while n^2/q << n^(5/3) and q*n <= n^(10/7+delta). Substitution in (1), absorbing the divisor-loss q^epsilon, yields the claimed F exponent.

## Affine-lattice extension

The midpoint argument does not require a cubic lattice or a prime denominator. Let S be any subset of the integer box [-R,R]^3, R an integer at least one, and let P=x0+T S for an arbitrary invertible real matrix T. The same injectivity proof shows
```
U(P) <= (4R+1)^3.
```
Indeed, the midpoint of the pair x0+Tu, x0+Tv is x0+T(u+v)/2; distinct physical midpoints give distinct integer sum vectors u+v, and there are at most (4R+1)^3 possible sums.

Now assume in addition T^t T = c Q, where c>0 and Q is a positive-definite integral 3-by-3 matrix of entry height H. Agent127's arithmetic-grid theorem gives the number C(P) of all circumdiameter-one triangles as
```
C(P) = O_epsilon(n^2 (H R)^epsilon).
```
Since A(P)<=C(P) and F(P)<=A(P)+n U(P), we obtain
```
F(P) = O_epsilon(n (4R+1)^3 + n^2 (H R)^epsilon).
```
Consequently, if R<=n^(4/9) and H R<=n^K for a fixed K, then
```
U(P) = O(n^(4/3)),
F(P) = O_eta(n^(7/3+eta)) for every eta>0. If R<=n^(1/3), the same estimate improves to F(P)=O_eta(n^(2+eta)).
```
This gives the conjectured unit-pair and enclosing-triple upper exponents throughout this polynomial-height affine-lattice class, extending the cubic-mesh threshold obtained from the A40 lattice-volume theorem. The midpoint estimate itself is independent of H and of the shape/condition number of T; the polynomial-height assumption is used only for the A127 acute/circumdiameter term. This is still a restricted arithmetic class, not an unrestricted solution.

## Scope and limitations

The only new input is the global midpoint-capacity count, which is available because the point set lies in one fixed bounded box and has one common denominator. Agent105's prime-mesh estimate supplies the acute term; the Director's localization theorem supplies the pointwise F <= A+nU reduction. No-four implies midpoint injectivity, but the converse is not asserted: four points on a circle need not contain two antipodal pairs in general. The bound is specific to bounded-box common-mesh configurations and cannot be transferred to arbitrary real point sets or unbounded lattice subsets. The arithmetic lower family still has U >= n^(8/7-o(1)), F >= n^(15/7-o(1)), leaving gaps 1/7 and 1/7 in these exponents.
