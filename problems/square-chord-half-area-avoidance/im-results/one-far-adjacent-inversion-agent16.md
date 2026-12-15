# Adjacent-corner inversion for the reflection-symmetric one-far stationary system

This is an exact analytic reduction of the reflection-symmetric FNNN equations. It does not by itself establish global symmetry or exclude other stationary types.

Let alpha = sqrt(1/4-q), and let z,w be the two switches at an adjacent near corner. Put
```
ell = log(1/(z*w))
u = sqrt(w/z)
s = (z*w)^alpha.
```
Then the endpoint slope terms satisfy
```
A := -M_alpha(z,w)/alpha = (1+s*s-2*s*u)/(1-s*s)
B := -M_alpha(w,z)/alpha = (1+s*s-2*s/u)/(1-s*s).
```
A direct factorization gives the inversion identities
```
w/z = (1-A*A)/(1-B*B)
s*s = ((1-A)*(1-B))/((1+A)*(1+B)).
```
Equivalently,
```
w/z = (1-A*A)/(1-B*B)
(z*w)^(2*alpha) = ((1-A)*(1-B))/((1+A)*(1+B)).
```
The denominators are nonzero for interior switches and alpha>0. These identities follow by multiplying out the displayed expressions; they avoid solving the two hyperbolic slope equations separately.

For the full symmetric FNNN system, set L=x+w and L2=y+z. The far-corner and opposite-near-corner sum equations are
```
2/L - q*L = 1 + H_F,    H_F = 2*sqrt(1/4+q)*tanh(sqrt(1/4+q)*log(1/x)),
2*y/L2 - q*L2 = 1 - H_y, H_y = 2*sqrt(1/4-q)*tanh(sqrt(1/4-q)*log(1/y)).
```
Thus L and L2 are explicit positive quadratic roots:
```
L  = 4 / (1 + H_F + sqrt((1+H_F)^2 + 8*q)),
L2 = 4*y / (1 - H_y + sqrt((1-H_y)^2 + 8*q*y)).
```
The two adjacent-near endpoint slopes are
```
d_z = z/L2 - q*L2/2
d_w = 1 - 1/L - q*L/2.
```
Set A=(1/2-d_z)/alpha and B=(1/2-d_w)/alpha. Then the entire adjacent-corner matching condition is equivalent to the two inversion equations above, with z=L2-y and w=L-x.

Consequently, the four-switch stationary problem reduces to two scalar equations in x,y,q after substituting the explicit L(x,q), L2(y,q), z=L2-y, w=L-x, A, and B. This is the preferred starting point for interval isolation or monotonicity analysis. The reduction assumes the reflection-symmetric FNNN ansatz; no conclusion about nonsymmetric global maximizers follows.
