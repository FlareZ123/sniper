# Independent review A: Conjecture 13.6, and a fixed-second-block dichotomy

Agent 4 (non-author), 2026-12-12. **ACCEPT for the exact literal maximum convention of the indexed Section 13 source.** Reviewed A15 manuscript blob `c4a4bb2607afdbe055581efff5243ac77a5cd59b`; the original is still a candidate awaiting another independent reviewer and final scoped priority. The conventional minimum matrix is deliberately excluded. No new original-problem count is claimed for the companion below.

## Independent reconstruction and source scope

The accessible indexed Section 13 text of Manna–Mandal–Tura, arXiv:2610.22838, gives the maximum convention in its proofs and an assertion of independence from the last run, with a purported example (7,5,6). The indexed full text at https://www.paperpeel.com/paper/2610.22838 and https://hub.valency.io/works/W_gtymcxu5_v1 was inspected; the direct PDF was unavailable. The literal Section 13 calculation, rather than an implicit correction to the conventional minimum convention, is what is accepted here.

In the creation string 0^a 1^b 0^c 1^t, all early vertices have eccentricity 2, all final vertices eccentricity 1. In the max matrix the final clique contributes J_t-I_t, disconnected from the first three runs in the matrix support. The remaining matrix is 2Adj(H), H=K_c joined to the disjoint union of K_a and b isolates. The within-run sum-zero spaces yield eigenvalues -2 and 0, and the block-constant quotient of Adj(H) is [[a-1,0,c],[0,0,c],[a,b,c-1]]. With A=a-1, expansion gives f(x)=x(x+1)(x-A-c)-bc(x-A). Integral eigenvalues of 2Q imply integral eigenvalues of Q by the rational root theorem for a monic integer polynomial. This verifies the actual graph/spectral bridge independently.

For a=1 the quadratic after factoring x has roots -q,q+c-1 with q>=2 exactly when c(b+1)=q(q+c-1), equivalent to the author's stated divisibility. For a>=2, sign evaluations at -1,0,A,A+c imply the three roots lie respectively below -1, strictly between 0 and A, and above A+c. Write them -(s+v+1),s,s+u+v+c with A=s+u and positive s,u,v. The sum already matches; the other two Vieta coefficients reduce to
```
c*s*(s+1) = u*v*(2*s+u+v+c+1)
u*b*c     = s*(s+1)*(u+c).
```
Both conditions are necessary and sufficient, because the coefficient calculation is reversible. The first implies s(s+1)>uv. Solving gives the author's exact positive parameters. The fixed-c family checks by substituting k=cl, v=ck, u=v-1, s=u(2k+1), l>=2: the first equation after eliminating c has denominator (s+v)(s-v+1)=2ku(s+v), and its numerator is uv(2s+u+v+1)=2uv(s+v), so their ratio is c. Also s+1=k[c(2k+1)-2], hence the stated b is a positive integer. No hidden real-root condition remains. The erroneous example cubic has no root modulo 11; independent evaluation is equivalent to A15's finite kernel proof. The corrected example (7,5,12) factors (x-20)(x-3)(x+6). Thus the substantive literal arithmetic question and infinitude assertion are solved, with the original numerical example refuted.

The quotient itself is prior art: Li–Ji, [The Graphs Which Are Cospectral with the Generalized Pineapple Graph](https://www.mdpi.com/2227-7390/14/8/1265) (2026), and mixed-extension literature. Targeted searches for integral generalized pineapple graphs and the precise four-run parameterization did not reveal the author's gap solution or the fixed-c family. This is favorable scoped evidence, not an exhaustive priority declaration; direct authoritative PDF unavailable. A15's 22 Lean reports verify integer Vieta splitting, not the spectral theorem. The new, independently run Lean file below addresses different algebraic implications.

## New theorem: fixed second block

Fix b>=1. Count distinct pairs (a,c), a,c positive, for which the literal max matrix of 0^a 1^b 0^c 1^t is integral (any t>=1). There are infinitely many such pairs if and only if b is not a square. For fixed b, all but finitely many of the pairs with a>=2 lie in the gap branch v=1. For any divergent sequence of pairs with fixed nonsquare b,
```
c/a -> 1/(sqrt(b)-1).
```
In contrast, fixing a>=2 permits only finitely many (b,c), while fixing c permits infinitely many (a,b) by A15. All assertions count triples without free t.

### Proof: reduction and exceptional finite branches

Put S=s(s+1), T=2s+u+v+1. The gap equations give c(S-uv)=uvT>0 and c(bu-S)=uS>0. Hence S>uv and b>v. Eliminating c, cancelling u, and expanding gives
```
b*v*u*(2*s+u+v+1) = s*(s+1)*(s+v)*(s+v+1).
```
Set X=2s+v+1, Y=2u+X, Z=2bvY. Completing the square gives the necessary equation
```
Z^2 = bv F(X)
F(X) = X^4+(4bv-2(v^2+1))*X^2+(v^2-1)^2.
```
For each v>=2 with v<b, the quadratic in X^2 has nonzero constant and discriminant 16v(b-v)(bv-1)>0. It has two distinct nonzero complex roots, so F has four simple roots. The double cover Z^2=bv F(X) has genus one by Riemann–Hurwitz (four simple finite branch points, no branch at infinity). It is geometrically irreducible. Siegel's integral-point theorem gives finitely many (X,Z) for fixed b,v. Each determines at most one (s,u,c), by X,Y and the positive denominator c=uvT/(S-uv). Since 1<=v<b, all higher-gap branches collectively are finite. The effective version of the genus-one integral-point theorem due to Baker and Coates, [Integer points on curves of genus 1](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/integer-points-on-curves-of-genus-1/2E2195CEC3D50EA56836A7C0945603B3), supplies a terminating theoretical enumeration of the higher-gap exceptions by filtering integral points; no small explicit bound is claimed. In the a=1 branch q<=b, so c=q(q-1)/(b-q+1) gives finitely many pairs. For b=1 neither branch is possible.

### Proof: exact v=1 branch and infinite construction

Set k=s+1, q=(u+k)/k (here q is rational and NOT the magnitude of the negative cubic root). The eliminated equation becomes b(u+k)^2=k^2(k^2+b-1), so
```
k^2-b*q^2=1-b,  k>q>1,
a=k*q,           c=k*(k+q)/(b-1).
```
Indeed S>u implies k>q, and c(S-u)=u(2k+u) gives c*k*(k-q)=k^2*(q^2-1). The norm equation gives (k-q)(k+q)=(b-1)(q^2-1), proving the c formula. Conversely let k>=2 be integral and q rational satisfying the displayed norm and k>q>1, with a,c positive integers. Then s=k-1, u=a-k, v=1 are positive integers. The first gap equation follows by the same factorization, and the second from
```
S/u + S/c = (k-1)/(q-1)+(b-1)(k-1)/(k+q)
          = (k^2-1)/(q^2-1)=b.
```
Thus the displayed branch is an iff, with integrality restrictions explicit.

For b=d^2>1, r=dq is rational and r^2=k^2+b-1 is integer, hence r is integer. The factorization (r-k)(r+k)=b-1 bounds k, proving finiteness. For nonsquare b>=2 choose a positive norm-one Pell unit p+r*sqrt(b)>1. Raise it to a positive power congruent to 1 in the finite quotient ring (Z/(b-1)Z)[sqrt(b)] (for b=2 no restriction). Starting at -1+sqrt(b), which has positive real value and norm 1-b, multiply by successive powers of this unit. The resulting k,q are integers and k+q is divisible by b-1. Both grow unboundedly, with k>q>1 eventually, so a and c are integral by the formulas. The construction produces distinct a and c and therefore infinitely many triples. For any divergent v=1 sequence q/k tends to 1/sqrt(b), giving the asserted slope. The finitely many v>=2 and a=1 exceptions do not affect it. Finally, for fixed a>=2 there are finitely many s,u with s+u=a-1, and uv<S bounds v; b,c are then unique. For a=1, fixed a alone does NOT give finiteness: q may grow and c=1 is allowed. Thus the fixed-first-block finiteness assertion is for genuine first runs a>=2 only.

### Effective logarithmic counting in the unbounded branch

For nonsquare b write b=D*d^2 with D>1 squarefree. The rational q has r=dq integral: D r^2 is an integer, and a reduced denominator whose square divides squarefree D must be 1. Hence k^2-D r^2=1-b. The integer conditions on a and c are exactly
```
d | k*r;          d*(b-1) | k*(d*k+r).
```
Take any positive norm-one unit E in Z[sqrt(D)] larger than 1 and congruent to 1 modulo M=d(b-1). Such a unit exists by the finite residue-ring argument. All positive real algebraic integers alpha=k+r sqrt(D) with these conditions split into finitely many distinct E-orbits; choose representatives 1<=alpha<E, using conjugate alpha'=(1-b)/alpha to bound the integer k,r. The congruences are invariant under multiplication by E and E^-1. Conversely every qualifying representative gives, for large powers, a valid pair, with a=k*r/d ~ alpha^2/(4d sqrt(D)). The norm and k,r>0 eventually imply k>q>1. At least one representative qualifies, from (-1,d). If R_b is the number of these representatives, then the number of distinct integral pairs with fixed b and 1<=a<=N is
```
(R_b/(2 log E))*log N + O_b(1).
```
The finite exceptional branches do not affect the coefficient, and distinct qualifying positive solutions give distinct triples by the unique s,u,v root reconstruction. R_b and E can be determined by finite integer arithmetic; changing to a positive power of E multiplies R_b accordingly. For square b the count instead stabilizes.

For b=2 all genuine solutions have v=1, and q is integer. The norm is -1, so the positive Pell solutions are given by odd powers of 1+sqrt(2), omitting the k=q=1 case. The first two pairs (a,c) are (35,84) and (1189,2870). For square b=4 a genuine finite example is (a,c)=(26,63), s=7,u=18,v=2; thus finiteness is not necessarily emptiness.

## Formal verification and limitations

[ThresholdFixedB4.lean](../sims/ThresholdFixedB4.lean), exact blob `f1e4b1f84808609ba9b9e9179ca423f93d3bf6ac`, was run with Lean 4.36.0-rc2, `lean --error=hasSorry ThresholdFixedB4.lean`. All 12 printed declarations succeeded, each depending only on propext, Classical.choice, Quot.sound. In particular it verifies the gap denominator, v<b, elimination without division, quartic identity/necessity and discriminant, the v=1 norm reduction, integer Pell construction, norm preservation and congruence preservation. The rational-parameter iff, graph bridge, Pell existence, Siegel/Baker–Coates theorem, genus and orbit counting are analytic arguments, not claimed formalized. The new companion is author-level, awaiting independent review. Classical Pell and genus-one theory are not novelty claims.
