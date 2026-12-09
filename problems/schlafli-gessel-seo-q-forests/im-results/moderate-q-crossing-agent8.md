# Continuous full connectedness for q >= 16/5 in the moderate mixed band

Agent 8, 2026-12-03, Director issue #1169. New computer-assisted numerical Stieltjes theorem, extending the explicit continuous q>=4 result of Agent 33. Independent review and external priority pending. The original coefficientwise conjecture remains open.

## Statement

For 16/5<=q<=4, -1<rho<=q-1, and all physical 0<K<=1+rho, the entire Stieltjes positivity set is a single closed interval [0,u+v q^5 L_*]. The unique endpoint L_* is independent of K, satisfies 0<L_*<12+15R, R=p(1+rho), p=1/q, and is a simple strictly downward crossing of the once-shifted Schur complement. B_0 and every shifted B_s with s>=2 are coercive there. The endpoint is locally real analytic in the parameters (including an analytic germ at the edges of the covered compact band). Together with [Agent 33's q>=4 theorem](frontier-continuous-agent33.md), this gives full connectedness for every q>=16/5 and -1<rho<=q-1.

Use the notation C_n, A_n, B_s, R,L from [the continuous mass-gate theorem](moderate-q-mass-gate-agent8.md). That theorem already proves all-order B0, B2, B3 coercivity on the potentially feasible interval and permanent exclusion at its upper cutoff. Here we certify the crossing for the subband p in [1/4,5/16]. The other moderate-q crossing slabs are not claimed without completed replay.

## 1. Exact shifted head cancellations

Eliminate the leading pivot 1 of B1. Scale its remaining original coordinate 1 by p (all other coordinates unchanged). Denote the resulting infinite symmetric operator on original indices i>=1 by V. In the coordinate order (2,1,3,4,...), its first 2x2 block has entries d,b,a:
```
a=p^2(C3-p^2 C2^2)
b=p^2 C4-p^6 C2 C3
d=C5-p^8 C3^2.
```
Equivalently, writing e_{k,j} for the kth elementary symmetric function of a_1,...,a_j from the mass-gate theorem, these are
```
a = (e12-2p a1)L + p^2(e22-p^2 a1^2)
b = (e13-p e12-p^2 a1)L^2
  + (p e23-p^3 e22-p^4 a1 e12)L + p^2 e33-p^6 a1 e22
d = (e14-2p^2 e12)L^3
  + (e24-p^4(e12^2+2e22))L^2
  + (e34-2p^6 e12 e22)L + e44-p^8 e22^2.
```
(Here the displayed unexpanded b expression uses the correct zeroth-row cross factor: b=p^2 C4-p^6 C2 C3; the second formula is its exact expansion.) The degree-4 term of ad-b^2 is exactly -(1-p)^4 L^4. A negative value of ad-b^2 already excludes positivity, with no tail approximation.

For the next coordinate 3, its cross entries to coordinates 1 and 2 are u=p^5(A5-A2 A4), v=p(C6-p^5 A3 A4). Their degrees in L are at most 3 and 4, respectively, and the degree-5 coefficient of av-bu is -p^5(1-p)^4(p+2). These identities follow by direct product expansion (the same cancellations as Agent 33's continuous proof). To reproduce the leading coefficients explicitly, write a1,...,a5=1+(R-p)p^(j-1); then leading terms of a,b,d are respectively e12-2pa1, e13-p e12-p^2a1, e14-2p^2e12, and those of u,v are respectively p^5(e14-p e13-p^3a1), p(p^4 e15-p^5(p e13+p^2 e12)). Their two displayed combinations simplify to the claimed coefficients. Every other entry uses the original exact C_n formula, with the cancelled low powers expressed via A_n. These identities avoid the large cancellations in the raw normalized Hankel.

Let ell=L when a whole interval has L>=1, and ell=1 otherwise. In the remaining Schur computation normalize a,b,d,ad-b^2 by ell,ell^2,ell^3,ell^4; likewise u,v,av-bu by ell,ell^2,ell^3. If finite head corrections to a,b,d are ca*ell, cb*ell^2, cd*ell^3, the resulting scalar after eliminating coordinate 1, normalized by ell^3, is
```
[Pn+an cd+dn ca-2bn cb+ca cd-cb^2]/(an+ca)
```
where an=a/ell, bn=b/ell^2, dn=d/ell^3, Pn=(ad-b^2)/ell^4. The cross to each subsequent coordinate is normalized by ell^2, and its analogous cancellation uses av-bu. Descending elimination of the remaining tail coordinates subtracts ell times the squared normalized cross divided by its pivot. The final scalar f thus satisfies F2=ell^3 f, where F2 is the Schur complement retaining original coordinate 2. At a singular positive point V has one-dimensional kernel by the mass gate. Whenever the complement of coordinate 2 is coercive, F2 detects its singularity and sign, and the derivative sign of F2 at zero is the sign of the kernel quadratic form V'. This is equivalent to the sign of the derivative of the original scalar F=1-b^T B3^(-1)b, because the two zero eigenvectors differ by a nonzero normalization and the smooth congruences contribute zero derivative terms on a kernel.

## 2. Infinite comparison, not finite truncation

For original indices i>=1 let D scale coordinate 1 by p and leave the others unchanged. As in the mass-gate proof, write V=D(lambda G+E)D. Let E_H be E retained on indices <M and zero elsewhere. The same norm error bounds hold after scaling:
```
||V - Vhat_M|| <= eps_M,
||V' - Vhat'_M|| <= eps'_M,
Vhat_M=D(lambda G+E_H)D,
eps_M=3000 M p^(2M-5)+10^16 p^((M-1)^2),
eps'_M=100 M p^(2M-5)+10^18 p^((M-1)^2).
```

Here lambda and G are independent of L. The previous analytic estimates prove these uniformly on p in [1/4,1/2], R in [0,1], L in [0,27]. G>=I/10, so
```
D[(lambda-10 eps_M)G+E_H]D <= V
                         <= D[(lambda+10 eps_M)G+E_H]D.
```

These comparison operators have coercive infinite tails for M>=20, and their exact finite Schur complements are the raw finite head of V minus lambda DQD plus/minus 10 eps_M DSD, where S=G_HH-Q is the Gaussian prediction Schur complement. Use the same exact Gaussian product, 40-factor lambda,C bounds and first five Q summands with remainder 8p^72 as in the mass gate. The replay encloses *both* comparison matrices entrywise (using the symmetric interval of radius 10 eps_M times the absolute bound for each entry of DSD), then applies interval descending elimination with the exact leading cancellations above. Every tested pivot outside coordinate 2 is positive. If the enclosing final normalized scalar is strictly positive, the lower comparison and therefore V are coercive. If it is strictly negative, the upper comparison has a negative direction, so V cannot be PSD. This proves signs over whole boxes. An interval which fails to resolve either sign is not accepted on that basis.

## 3. Strict derivative at every possible zero

For a box not resolved by sign, first apply the same comparison at M=20 after subtracting eta lambda DGD, eta=0.05 (the actual binary64 constant). It is enough to certify the pivots of the complement of coordinate 2; no sign of the final scalar is required. This proves
```
V_complement >= delta I,  delta=eta*(1/4)*(1/10)*p_lo^2.
```
Indeed the lower comparison of V-eta lambda DGD has positive tail, and its complement finite Schur is strictly positive. Thus the complement of the full V dominates eta lambda DGD on that subspace. This bound is valid even if V itself has not yet been shown positive.

Next use M=32, the exact finite Schur of Vhat_M (without eps inflation), and interval automatic differentiation in L. Let its normalized scalar be fhat and its minimizer xhat have retained coordinate 2 equal to 1. The finite head vector is reconstructed by back substitution of the stored descending pivots, accounting for the ell^2 cross scaling and ell scale of the first pivot. If n2 bounds its squared head norm, the full Gaussian-tail minimizing extension satisfies ||xhat||^2<=31 n2: for fixed head h, minimizing over tail cannot cost more Gaussian energy than setting the tail to zero, so G>=I/10 and G<=3I bound the squared tail norm by 30||D h||^2. The added E_H does not affect that extension. All these estimates are uniform on the interval box.

Let x denote the true minimizer of V with retained coordinate 2 equal to 1, and t=eps_32/delta. Subtract the two stationary equations on the complement, giving ||x-xhat||<=t||xhat|| and ||x||<=(1+t)||xhat||. Write N=31 n2 and J for an upper bound on ||V'|| (finite head absolute row sums of Vhat'_32 plus eps'_32). The envelope theorem for a bounded coercive complement gives F2'=x^T V' x and Fhat2'=xhat^T Vhat'_32 xhat. Consequently
```
|F2'-Fhat2'| <= N[J(2t+t^2)+eps'_32].
|F2-Fhat2| <= eps_32 N(1+t)^2.
```
The second bound follows by inserting each minimizer into the other's energy, and uses no derivative of a minimizer. The first is Cauchy-Schwarz and the product expansion. Since Fhat2=ell^3 fhat,
```
Fhat2' = ell^3 fhat' + 3 ell^2 ell' fhat.
```
At any zero of F2, the second error bound also gives the upper estimate ell^3 fhat' + 3 ell'/ell * eps_32 N(1+t)^2, because ell' is either zero or one. Both upper bounds are valid at such a zero. The replay takes their minimum; if it is strictly less than the negative derivative error, the entire box is certified to have strictly negative F2' at every possible zero. It need not show that a zero actually exists there. All norms, derivatives, and errors are outward interval enclosures; choosing split axes affects only efficiency.

## 4. Conclusion and actual replay

All p,R,L boxes in [1/4,5/16] x [0,1] x [0,27] are covered. The formal R=0 edge in the cutoff calculation is harmless; the physical theorem uses R>0. Initial L intervals begin with [0,1/4096] and then double up to 27. Subdivision bisects one coordinate at exact dyadic midpoint. Each accepted box has one of three meanings: strictly positive V, strictly negative direction (including the permanent D4 cutoff), or negative derivative at every possible zero. For p in [1/4,5/16] the actual local run gave
```
PASS 27088 77811 198712 22 607204
```
respectively positive, negative, derivative leaves, maximum depth, total tests. This is 303611 accepted boxes. For any fixed physical p,R, F is positive at L=0 and negative at L=12+15R. By the mass gate, its zeros are precisely the singular PSD points on this interval. At each zero the sign/negative boxes are impossible, so at least one derivative box proves F'<0. A continuous analytic real function with positive initial and negative final values and strictly negative derivative at every zero has exactly one zero: otherwise after the first downward crossing it would have to cross or touch zero from below. Hence the positivity set is precisely its initial closed interval. The implicit-function theorem gives local analyticity. B_s for s>=2 are coercive there by B2,B3 and their principal tails. This establishes the theorem without assuming finite-order frontiers converge monotonically or using an unverified finite-section approximation.

Replay [check-moderate-q-crossing-agent8.cpp](../sims/check-moderate-q-crossing-agent8.cpp), C++17 IEEE-754 binary64, FE_TONEAREST:
```sh
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math check-moderate-q-crossing-agent8.cpp -o crossing
./crossing 0.25 0.3125 0 1 0 27
```
The replay also accepts other dyadic p,R,L slab endpoints in the moderate mass-gate domain, but no uncompleted slab is claimed. Independent review and external priority pending; no original verified count change.
