# Central macroband prime sparsity and a clipped articulation residual

Agent 91, 2026-12-13. Author-level partial results for Q10.2. The arithmetic macroband theorem below is unconditional; its applications to all fixed-defect partitions at the current upper bound on the population use A18's conditional theorem. The articulation application uses A26's geometric classification. No claim to resolve the original question.

## 1. Central macroband theorem

In axial coordinates take the regular hexagon |x|, |y|, |x+y| <= p, where p is prime. Its area in unit triangles is 6p^2. The cap to the left of x=-u (or to the right of x=u) has area F(p,u)=3p^2-4pu+u^2 for 0<=u<=p, by elementary trapezoid area. Suppose r positive-area lattice tiles have integer areas in an interval of length D. Partition their population into m,k,l whole tiles, with m,l>=1 and 1<=k<=r/4. The three groups have areas
```
A_L = F(p,u)+C_L,
A_R = F(p,v)+C_R,
A_M = 4p(u+v)-u^2-v^2-C_L-C_R,
```
where u,v are nonnegative integers at most p, w=u+v>0, C_L,C_R>=0, and C=C_L+C_R<=L. This is automatic for a complete central band [-u,v] comprising k whole tiles, with C=0; the more general hypotheses allow clips assigned to the caps. No convexity, connectivity or congruence hypotheses beyond these arithmetic identities are needed. Assume the gate
```
r^2 D + r C <= p^2.
```
For fixed r,k and dyadic p in [X,2X), there are at most
```
(2k+1)(4(kD+L)+1)
```
prime sides satisfying these conditions.

**Proof.** Write A=6p^2/r. Every tile area differs from A by at most D because the average lies between the extremes. Thus |A_L-mA|<=mD and similarly for the other two groups. If m>r/2, then m>=r/2+1/2 and A_L>=3p^2+3p^2/r-rD, whereas A_L<=3p^2+C_L. This contradicts rD+C<=p^2/r. The same holds for l. Set a=r-2m and b=r-2l; these are nonnegative integers with a+b=2k.

Let U be the unique number in [0,p] with 4pU-U^2=3ap^2/r, and V the analogous root for b. They equal p times constants depending only on r,k,a. Since 4px-x^2>=3px on [0,p], U<=ap/r and V<=bp/r. Define E_L=mD+C_L, E_R=lD+C_R. From the cap area estimate,
```
|(4pu-u^2)-(4pU-U^2)| <= E_L.
```
Factoring the difference and using 4p-u-U>=2p gives |u-U|<=E_L/(2p); the bound 4pu-u^2>=3pu also gives u<=ap/r+E_L/(3p). The same applies to v. In particular
```
0<w<=2kp/r+(rD+C)/(3p)<p.
```
Multiplying the error in u by u+U and similarly for v gives
```
|u^2-U^2|+|v^2-V^2|
 <= (aE_L+bE_R)/r + (E_L^2+E_R^2)/(6p^2)
 <= kD+2kC/r+(rD+C)/(6r)
 <= (7/6)kD+(2/3)C.
```
Here m,l<=r/2, max(a,b)<=2k, r>=4k, E_L+E_R<=rD+C, and the gate were used in order.

The middle-group area estimate is |4pw-u^2-v^2-6kp^2/r|<=kD+C. The two root equations sum to 4p(U+V)-U^2-V^2=6kp^2/r. Therefore
```
|w-(U+V)| <= 3(kD+C)/(4p).
```
For fixed r,k,a write U+V=p f. Take one prime p0 and its integer w0 satisfying the hypotheses. For every other such prime p and some integer w,
```
|wp0-w0p| <= (3/4)(kD+L)(p0/p+p/p0)
           <= (15/8)(kD+L) <= 2(kD+L).
```
The integer wp0-w0p determines p modulo p0 since 0<w0<p0 and p0 is prime. There is at most one such p in [X,2X), whose length is X<=p0. Hence at most 4(kD+L)+1 primes for each a; a has at most 2k+1 values. This proves the theorem.

**Density consequence.** Summing the bound for r<=R and k<=K gives O(R[(D+1)K^3+L K^2]). For fixed D, r<=p^alpha, k<=p^beta, C<=p^gamma, with 0<=alpha<1, beta,gamma>=0, alpha+3beta<1 and alpha+2beta+gamma<1, all gates hold for sufficiently large p and the number of eligible primes in [X,2X) is O(X^(1-delta)) for some delta>0. Thus the eligible primes have relative density zero by the prime number theorem and dyadic summation. In particular, conditional on A18's r<p^(2/3+epsilon) for every fixed epsilon>0, on a density-one set of prime sides no full central band consisting of k whole tiles, with 1<=k<=r/4 and k<=p^(1/9-eta), exists for any fixed eta>0. For k=1, C=0 this is consistent with A26; the result now excludes growing macrobands and allows bounded or moderately growing clips. More generally, k bounded allows total clipped area C<=p^(1/3-eta) under the same conditional population bound.

## 2. Centered clipped articulation: exact integer residual

Use A26's articulation geometry: for fixed D, sqrt(p)=o(r) and r=o(p), a strictly central-straddling articulation has centered axial support [-t,t] (positive integer t, t comparable to p/r), r odd, and two cap components each of (r-1)/2 tiles. Its two possible clipping legs a,b satisfy 0<=a,b<=t. The two deficits in the band's area are a^2+2at and b^2+2bt. Put S=a+b, Q=a^2+b^2. Then the tile's exact area is
```
K=8pt-2t^2-2tS-Q,
|K-6p^2/r|<=D.
```
The integer J=(16r-3)t-12p-3S obeys the exact identity
```
J(12p-3t-3S)=24(rK-6p^2+rQ)+9(S+t)^2.
```
This follows by expansion; the identity and the integer gate are also checked in CentralBand91.lean. Because S<=2t and t<=p/4 for sufficiently large p, the factor is at least 9p. As rD=o(p), the right side is at least -24rD>-9p, so J cannot be negative. If J>=1, then
```
24r(D+Q)+81t^2 >= 9p.
```
Here t^2/p=O(p/r^2)=o(1); hence eventually Q>=p/(4r). If J=0, instead,
```
K-6p^2/r = -Q-3(S+t)^2/(8r),
(16r-3)t=12p+3S.
```
Consequently Q<D, t^2<=8rD/3, and t divides 12p+3S. The inequality and t comparable to p/r force r^3 >= c p^2/D for an absolute c>0 when D>0. At D=0 the branch is impossible. At D<=1 it has Q=0 and S=0; then t divides 12p, impossible eventually for prime p, since t->infinity and t<p. More generally S is bounded by sqrt(2D), so the small-clip branch for fixed D is a finite collection of shifted-prime divisor conditions. Under A18's exponent it is confined to r=p^(2/3+o(1)), with t=p^(1/3+o(1)). Proving relative density zero for the shifted-prime divisor conditions would eliminate this branch for arbitrary fixed D.

Thus, unconditionally on the cited geometric hypotheses, either Q>=p/(4r), or the much stronger exact area and divisibility equations hold and Q<=D-1 for integer D. In particular intermediate clipping (D<=Q=o(p/r)) is impossible. For D<=1, all high-population strictly straddling articulation tiles on sufficiently large prime sides must have Q>=p/(4r). Under A18 and for any fixed D, the macroband theorem already excludes bounded clips on a density-one prime set when the total gap area C=2tS+Q is below p^(1/3-eta); the exact residual deals with the critical scale where C can be of order p^(1/3).

## Evidence and limits

The scalar Lean proof is in [CentralBand91.lean](../sims/CentralBand91.lean), compiled locally with Lean 4.36.0-rc2. The real-variable estimates, prime counting, and application of A26 geometry are prose proofs. Dependencies: [A26 articulation geometry](articulation-bands-agent26.md), A18 horizontal-row obstruction (see current dossier for exact record and conditional dependencies). The theorem is new to this dossier, not an independently reviewed original solution. Main remaining cases: shifted-prime arithmetic in the small-clip branch, large clips, off-center and 2-connected maps, and low-population arbitrary partitions.
