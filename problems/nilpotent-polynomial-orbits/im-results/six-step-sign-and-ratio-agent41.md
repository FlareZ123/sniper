# Six-step prime-power hits: sign rigidity and the exponent-ratio obstruction (Agent 41)

2026-12-08. Author-level companion to Sengupta Q3, extending [A59's all-exponent six-step obstruction](power-three-no-six-agent59.md) (exact dependency blob 092f244b76d98f70ca71289ec3c7d8d43c04adf8). Independent review and external priority pending; no original-solution increment.

**Theorem.** Suppose an integer polynomial first hits zero at step six from an odd prime power r=p^v. Then the literal orbit has offsets
```
0, 1, -1, A, -V, E, -r,
A=p^s, V>0, E>0, A=1 mod 8,
v/s = t = 2 mod 4, t >= 34.
```
Here 1<=s<v, p=1 mod4. In particular no six-step first hit occurs at any odd prime power of exponent v<=33, and for p=5 mod8 it requires v>=68. Moreover if t<=38, the unique integer Newton interpolant of degree <=5 for the six input/output pairs has degree exactly three. No bound on the degree of the original polynomial is imposed. The remaining six-step existence problem is not resolved.

## 1. Inherited facts and Newton coordinates

Apply A59's theorem (including its intermediate equations (1),(3),(7)): p=1 mod4, r=A^t, t=2 mod4, A=p^s positive, and the offsets are 0,1,-1,A,C,E,-r. Write G(X)=f(r+X)-r, so that G iterates these offsets. In particular
```
C(C+1) divides r-1,   E divides r+1,
E > 0,                C = 1 mod p, E = -1 mod p,
b2 = nu2(A-1) >= 2,
nu2(C+1)=b2,         nu2(E-1)=b2+1.
```
The seventh offset is -r and all seven offsets are distinct. All preterminal literal states are positive. Since the known first three transitions are G(0)=1,G(1)=-1,G(-1)=A, put
```
c=(A-3)/2, M=(A^2-1)/2,
P_h(X)=1-2X+cX(X-1)+hX(X-1)(X+1),
C=M(A-4+2Ah)-1,
N(X)=X(X-1)(X+1)(X-A).
```
Monic integer polynomial division yields unique integers h,k,j such that
```
E=P_h(C)+kN(C),
-r=P_h(E)+kN(E)+jN(E)(E-C).
```
This is ordinary Newton interpolation; any remaining multiple of the six-root product vanishes on all inputs. Note C=-1 mod (A-1), C=1 mod A, E=1 mod C (comparison at 0 and C).

## 2. Positive fourth offset is impossible

First show E>A and E>C. If C>0, then h>=0, C>=11, C>A and C-A>=h+1 directly from the formula for C (A>=5). We have P_h(C)>C, using c>=1, and
```
P_h(C)/(C(C-1)(C+1)) < h+1 <= C-A.
```
The inequality follows by dividing the three terms, using c/(C+1)<1/2 and 1-2C<0. Hence 0<P_h(C)<N(C). Since E>0, k>=0 and E>=P_h(C)>C>A.

If C<0, write h=-b, b>=1, and V=-C=M((2b-1)A+4)+1. Then V>=109, V>A,b. At -V the value
```
P_{-b}(-V)=1+2V+cV(V+1)+bV(V^2-1)>bV^3
```
because cV(V+1)>bV. Also P_{-b}(-V)/(V(V^2-1))<b+1<=V+A: here c/(V-1)<1/2, and (1+2V)/(V(V^2-1))<1/2. Thus 0<P_{-b}(-V)<N(-V)=V(V^2-1)(V+A). Positivity again forces k>=0 and E>=P_{-b}(-V)>bV^3>A. The case C=0 is impossible by distinctness.

Suppose now C>0. Let u=(A-1)/2^b2 and W=(E-A)/2^b2. The two-adic valuations above make W a positive odd integer. As E=1 mod C and C=-1 mod A-1, W=-u mod C, with gcd(C,W)=1. Comparing G(E)=-r with G(A)=C gives E-A dividing r+C; hence -C is a square modulo W, since r is a square. Thus the Jacobi symbol (-C/W)=1 (also for W=1). Since C=3 mod4, quadratic reciprocity gives (-C/W)=(W/C). On the other hand
```
(u/C)=(C/u)(-1)^((u-1)/2)=1,
(W/C)=(-u/C)=-1,
```
using C=-1 mod u. This contradiction proves C<0.

## 3. Modulo eight and size

Let V=-C, as above. Put T=(E+V)/2. E=1 mod4 and C=3 mod4, so T is positive odd. Comparing G(E)=-r with G(C)=E gives E+V dividing r+E; therefore r=V mod T. Also E=1 mod V implies gcd(V,T)=1. Because V=1 mod4, reciprocity now gives
```
1=(V/T)=(T/V)=(2/V).
```
Consequently V=1 mod8 and nu2(C+1)=b2>=3. Thus A=1 mod8. Together with p=1 mod4 this gives A>=17. In particular for p=5 mod8, s is even.

We have V>A^3/2 and E>bV^3>A^9/8. Indeed V-1>= (A^2-1)(A+4)/2>A^3/2. Since E divides r+1, the ratio t=2 is impossible.

## 4. Exact low-ratio degree rigidity

Write P=P_{-b}. The bounds E>2A, E>8b and E>2 follow from E>bV^3. Expanding P at E gives
```
(b/2) E^3 < -P(E) < b E^3.
```
For the upper bound, -bE-cE(E-1)+2E-1<0 since c>=7. For the lower bound divide by E^3, use b>=1, c<E/4 (as E>2A), 1-1/E^2>3/4, and 2E-1>0. Also N(E)>E^4/4, and bE^3<N(E)/2. With Q=P+kN and L=(E+V)N(E)>E^5/4, we have |Q(E)|<L/2: for k=0 this follows directly; for k>=1, 0<Q(E)<kN(E), and E>=kN(-V), N(-V)>2, so k<E/2.

If j is nonzero then
```
r >= L-|Q(E)| > L/2 > E^5/8 > A^45/262144 > A^38,
```
where A>=17 implies A^7>262144. Thus for t<=38, j=0, and -r=Q(E)<0 forces k=0. The unique reduced interpolant is cubic P.

## 5. Excluding all remaining ratios below 34

Suppose t<=30 (t=2 mod4). The reduced interpolant is cubic. Work modulo A^2; 2 is invertible. Taylor expansions at A,1,-1 respectively give
```
C = 1+A(b-1/2) mod A^2,
E = -1+A(b-1/2)(-2b-7/2) mod A^2,
-r = A[1+(b-1/2)(-2b-7/2)(5/2-2b)] mod A^2.
```
Since r=A^t and t>=2, multiplying the last bracket by 8 yields A dividing D_b=32b^3-78b+43. For b=1, D_b=-3, impossible. For b>=2, 0<D_b<32b^3. Furthermore 2b-1>=3b/2, hence V>(2/3)bA^3, because (3/4)(1-1/A^2)>2/3. Consequently
```
E>bV^3>(8/27)b^4 A^9,
r>(b/2)E^3>(256/19683)b^13 A^27.
```
For t<=30 this gives 256b^13<19683A^3<19683*32768b^9, so b^4<2519424 and b<=39.

The only finite calculation is now all b=2,...,39 and every positive divisor A>=17 of D_b satisfying A=1 mod8, not merely prime powers. There are exactly 30 such pairs. For each, the exact sixth offset P(P(P(A))) is nonzero modulo A^3. This contradicts -r=-A^t, since t=2 was already excluded and all remaining t are >=6. Therefore t>=34. The Python certificate exhaustively enumerates divisors by trial division through the integer square root, without primality or external factorization assumptions. The Lean certificate checks the Taylor identities, the divisibility elimination, coefficient bounds and all 30 literal residues.

## Reproduction and scope

From the dossier: run `python3 sims/six_step_ratio41.py` and `lean sims/SixStepSign41.lean` (Lean 4.36.0-rc2, Std only). Exact Python census: 30/30 nonzero residues, no remaining candidate below ratio 34. Local Lean kernel checked all six reported declarations using only standard axioms (propext, Classical.choice, Quot.sound or subsets); reciprocity, size bounds and completeness of the trial-division census are analytic/Python, not claimed end-to-end formalized.

For t=34 and 38 the problem reduces to a cubic with the same sign and A-adic condition. Larger t can require higher interpolation degree. The theorem does not prove or disprove six-step existence at arbitrary odd prime powers; neither Q3's closed form nor its novelty/source gate is cleared. Next: exploit the simultaneous divisors of A^t+-1 and higher A-adic conditions; eliminate the cubic lane or exhibit an exact witness.
