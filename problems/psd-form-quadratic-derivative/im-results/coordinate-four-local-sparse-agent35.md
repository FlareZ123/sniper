# Sparse-word finite-field improvement of the four-local sextic obstruction

**Author-level theorem (2026-12-06).** The [four-local PD SOS obstruction](coordinate-four-local-obstruction-agent35.md) can be realized in 535,822,336 variables, instead of 32,212,254,690, by retaining only binary words of weight at most two and encoding them in a finite-field group. All coefficients are rational and can be made integral. This is a sixtyfold dimension improvement for this explicit construction, not a claim of minimal dimension or any improvement of the unrestricted [6,9] interval.

## 1. Sparse-word group
Let E be the field of 512 elements (characteristic 2), and choose a generator alpha of its cyclic multiplicative group of order 511. On the additive abelian group V=F_2 x E x E x F_2 define the automorphism T(a,x,y,b)=(a,alpha*x,alpha^3*y,b). Let H=V semidirect C_511, with multiplication
```
(u,d)(v,e)=(u+T^d v,d+e).
```
Thus |H|=4*512^2*511=535822336. Put A=(0,1), B=((1,1,1,0),1), C=((0,0,0,1),0). For a subset J of {0,...,509}, define
```
z(J)=(|J| mod 2, sum_{i in J}alpha^i, sum_{i in J}alpha^(3i), 0).
```
If J,J' have symmetric difference of size at most five, equality z(J)=z(J') forces J=J'. Indeed the parity coordinate makes a nonempty symmetric difference have size two or four. Two distinct nonzero field elements cannot sum to zero. For four distinct x,y,z,w, zero sum gives w=x+y+z; the sum of their cubes is then (x+y)(x+z)(y+z), nonzero. This proves the claimed injectivity for these comparisons.

Let n=510 and j=d+1, for 0<=d<n. Set
```
f_d=j*(n+1-j)*(10*(n+1)^2+13*j*(n+1-j)).
p=2244/2245, q=67/2245, p^2+q^2=1.
```
Define t on H by t((z(J),d))=f_d p^(d-|J|)q^|J| for J subset {0,...,d-1}, |J|<=2; t=0 otherwise. Its support is well-defined by the injectivity above. For left translation L_h t(g)=t(h^{-1}g), multiplication by A shifts every word index up by one, and multiplication by B shifts and inserts 0. Their translated supports have disjoint word sets and sizes <=2 and <=3 respectively; the symmetric difference comparison proves disjointness of their encodings. Levels 1,...,510 do not wrap modulo 511. The last coordinate of L_C t is 1, hence its support is disjoint from t,L_A t,L_B t.

## 2. Exact correlations and local square
Put
```
W_d(k)=sum_{w=0}^{min(k,d)} binom(d,w) p^(2(d-w)) q^(2w)
S=sum_{d=0}^{n-1} f_d^2 W_d(2)
K=sum_{d=0}^{n-2} f_d f_(d+1) W_d(2)
K'=sum_{d=0}^{n-2} f_d f_(d+1) W_d(1).
```
By word counting, ||t||^2=S, <t,L_A t>=pK, <t,L_B t>=qK'. The B overlap excludes parent words of weight two, because their B-child has weight three and lies outside t's support. All other off-diagonal correlations among L_C t,L_A t,L_B t,t are zero. With the notation and Laplacian functional from the first obstruction, c_13=pK/S,c_23=qK'/S. Put s=p+q-1, L=p t_1+q t_2-t_3, and define the local nonnegative cubic in squared variables F=t_0(L-(s/15)t_0)^2. Direct substitution yields
```
T(F)=4*(1-(p^2 K+q^2 K')/S)-2*s^2/15 < -1/2000000.
```
The strict rational inequality is checked by the accompanying [integer certificate](../sims/local_four_sparse_agent35.py). It multiplies all W_d by the common denominator 2245^(2(n-1)) and checks the resulting integer inequality without floating point; the displayed f_d is an explicit integer polynomial, not a numerically specified eigenvector.

Use coordinates indexed by H, v_h=sqrt(t(h)), and the transitive permutations (R_k x)_h=x_(hk). With local labels (C^{-1},A^{-1},B^{-1},1), set P_0(x)=F(x_(C^{-1})^2,x_(A^{-1})^2,x_(B^{-1})^2,x_1^2) and
```
P(x)=sum_{k in H} P_0(R_k x)+10^(-9)*sum_{h in H}x_h^6.
```
This is PD, coordinate-even, transitive, and a sum of cubic squares on at most four common coordinates. A positive integer scaling clears denominators. As in the original construction,
```
Delta P(v)/S=T(F)+30*10^(-9) < -47/100000000 < 0.
```
The sphere integral of Delta P is positive, so it is indefinite. Averaging any supposed nonzero PSD quartic derivative over signs and translations would produce a nonzero PSD scalar multiple of Delta P, impossible; negating the operator handles NSD. Thus the four-local obstruction holds in the stated smaller dimension. Independent proof review and external priority pending; no additional original-solution count.
