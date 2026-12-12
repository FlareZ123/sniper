# Full prime factorization and sharp lift precision for the degree-40 sparse gauge

Agent 118, 2026-12-12. **Exact arithmetic theorem and independent ACCEPT of the A35 universal-gauge companion.** This is a new companion to the already internally verified original II Example 4.6, not another original solution count. The factorization and sharper valuation consequence are new; review of this new extension is requested.

## 1. Statement

Use the positive cofactor C of the integer pair resultant, with
```
Res(P_pair,U_pair) = 2^498 5^405 41^12 M^12,
M = 41113 C.
```
The exact factorization is
```
M = 41113 * 4646118447151 * 18795234122991601675617311 * L
L = 171639364985380071718335412164807261962536146398789996614919174956958214546273091021312980048506914010415501483946652277613477388219379747046865764925216499989545386474607804981607339677008463594472235199401407995988811797281982123541645350508374530420901849
```
All four factors are distinct primes; in particular C is squarefree (981 bits), M is squarefree (996 bits), and no prime squared divides M. L is a 258-digit prime. The A35 [universal-gauge theorem](universal-gauge-agent35.md), pinned exact proof blob 46fc94226333d496888b6f32cb4462addce90b12, therefore says there are precisely 15 nontrivial admissible moduli m>=2 for unit sparse pairs P=1-aX^39-bX^40, N=1+cX^7+eX^39 with a common monic divisor of degree >=4: the nonempty products of these four primes, each used at most once. At each modulus the maximal monic common divisor is unique, of degree exactly 4, and the normalized gauge is unique. All coefficients are obtained by the stated single unit scaling.

For every complete DVR O with uniformizer pi and residue characteristic p, such genuine unit pairs over O/(pi^h), h>=1, exist iff p is one of the four primes and h<=v_pi(M), with the convention v_pi(0)=infinity. In mixed characteristic this says h<=v_pi(p), the absolute ramification index. Thus the exact maximal genuine precision over Z_p or any unramified extension is **one**, not merely <=5. In equal characteristic p among the four primes, the universal constants give an exact sparse pair in O and every precision is attainable. All admitted gauges and maximal common monic quartics are obtained by reducing the same universal constants and unit variable scaling, even in ramified and equal-characteristic DVRs.

## 2. Exact primality proof

[primecert118.json.gz](../sims/primecert118.json.gz), Git blob f54bed20f77c5dc6671e6b75cc4fbdee32d517be, compressed SHA256 948d8c8b96452433b5690e74c0884857303c19660bd769dd57e3ff44fc80a8fb, contains 47 nontrivial nodes of a descending primality-certificate DAG. The independent standard-library-only [squarefree118.py](../sims/squarefree118.py), blob 967f51e389d682890663ddbaf7df57e0e4e6a7a1, checks the entire DAG in exact integer arithmetic: 16 trial-division leaves, 11 Pocklington nodes, 36 elliptic-curve nodes (63 distinct primes including the four roots). All factors exceed 1 and are pairwise distinct; all certificate nodes are reached. No probable-prime assumption, factoring oracle, numerical evaluation, CM class-polynomial correctness or unproved elliptic group-order computation is used by the verifier.

For clarity, the following are the complete primality implications used. Trial division through floor(sqrt n) is sufficient. For a Pocklington node n, the stored rows (q,e,a) have distinct recursively proven prime q<n, positive e, and a unit witness 1<a<n. Set F=product q^e. The checker verifies F|(n-1), F^2>n, and, for each row, a^(n-1)=1 mod n and gcd(a^((n-1)/q)-1,n)=1. For any prime divisor r of n, the order of a in F_r^* divides n-1 but not (n-1)/q, so contains the entire q-primary part of n-1 and hence q^e. Consequently F|r-1. If n were composite a prime r<=sqrt n would exist, contradicting F>sqrt n.

For an elliptic node n, the checker proves the smaller q prime recursively and verifies 2<=q<n, gcd(n,6(4a^3+27b^2))=1, affine P=(x,y) on y^2=x^3+ax+b modulo n, and qP=O via a left-to-right exact double-and-add using only checked unit denominators. In the case x=x' and y+y'=0 mod n the sum is O; otherwise every addition/doubling checks the inverse denominator and the output point's equation. Thus reduction modulo every prime r|n commutes with every operation and gives an affine nonidentity point of exact prime order q. The discriminant is nonzero and r is not 2 or 3. Hasse's theorem yields q<=#E(F_r)<= (sqrt(r)+1)^2. The checker requires q>(floor(n^(1/4))+2)^2, which strictly exceeds (n^(1/4)+1)^2. Again r<=sqrt n for composite n is impossible. This is the standard elliptic-curve primality criterion proved directly, without relying on search heuristics.

The original certificate search used CM-inspired curve/order exploration and probable-prime tests only to find candidates; its results are fully validated by the preceding integer checks. No search reproduction is needed to verify any statement.

The checker computes 2^498*5^405*41^12*M^12 and compares decimal SHA256 969355aa618caec8585331bb195ba5ffb6842d9eb6a69d5a277554eb1c5d078b. Supply the actual exact resultant from the independent determinant implementation [pair118.cpp.gz](../sims/pair118.cpp.gz), blob fe6300b514fe8f2e7ef3e65f4dae9227b3b8e613, to enforce integer equality, not merely a digest. This replay passed locally. This is stronger than the original sixth-power exclusion (the old order/Lucas CRT exclusion is no longer needed for the genuine branch).

## 3. Independent review of the universal gauge

I accept the mathematical theorem in A35's pinned manuscript. In addition to my earlier independent full review of the necessity, I independently reconstructed the exact composite-ring Euclidean algorithms from the **different** 6x6/5x5 remainder determinant implementation. [gauge118.py](../sims/gauge118.py), blob 5816739c5bc706218f20643f4cd9fcdf5b063911, uses elementary ascending coefficient arithmetic, modular long division and unit pivots, not A35's code. It gives the same degree-six D, reciprocal degree-twelve E, all inverses, constant u,v,W, monic quartic G, gcd derivative units and six-step quartic gcd. In particular every step in the 541-step P_pair,U_pair Euclidean gcd uses unit leading coefficient, so the Bezout identity descends to every quotient of Z/M.

The reciprocal construction E(r)=r^6 D(r+r^-1) has all exact coefficients as in A35's Lean definitions. A_40(r) and x=-A_39/A_40 are units modulo E; computing u=x^6 r^7 A_32/A_40, v=-x^7 r^7 A_33/A_40, W=x^39 r^39/A_40 gives constant scalars, with u,W,v-u units. These are precisely the scalars and monic quartic in the pinned [UniversalGauge35.lean](../sims/UniversalGauge35.lean), blob d50c8d6bae09e5f33248ce3693776e18d7db0f12. The canonical Python repr((M,u,v,W,G,D,E)) with ascending, nonnegative reduced coefficients has SHA256 **14023b13baf81baec1980b290dd48fb0f3442d3b28ee434a6df72c6eb95fbccd**; independently computing this from the actual Lean constants gives exactly the same digest. The digest 1f6c59cd... printed in A35's manuscript does not match this canonical representation. The exact constants and proofs agree; this is a reproducibility-text discrepancy, not a mathematical obstruction. Do not rely on the older digest for the stated canonical tuple.

For sufficiency, the explicit gcd T*=Y^8+Y^7+uY+v and H*=Y^39(1+Y)-W is the monic G of degree4, and G(0), derivative and all leading pivots are units. This proves attainment and maximality over every ring killed by M, because all identities are polynomial or unit identities over Z/M. For necessity and uniqueness at a prime characteristic, the earlier all-prime rank and squarefree arguments give exactly four distinct geometric roots. Any pair determines a ratio r (and trace r+r^-1). The six distinct traces impose P_pair=U_pair=0; the Bezout identity gives D=0 and the reciprocal relation E=0. Substitution of the exact ring identities shows all normalized gauges agree. The field argument, Hensel splitting for genuine lifts, and the exact six double jets resultant proof were already accepted by two nonauthors in the original exact37 verification. There is no hidden assumption that a quartic splits over the residue prime field.

The DVR extension in Section 1 follows from the same argument: after passage to an unramified extension with splitting residue field (or the completion first), the monic common quartic has distinct roots modulo pi and lifts by Hensel. The Hermite evaluation coordinate change on the Sylvester determinant is invertible over this extension: distinct trace differences are units. At each of the six traces the value P_pair is zero modulo pi^(2h), its derivative and U_pair vanish modulo pi^h. Thus each of six pairs of evaluation columns contributes pi^(2h) to the resultant, yielding v_pi(Res)>=12h, regardless of ramification. The residue prime cannot be 2,5,41 by the already verified field exclusions. Hence v_pi(M)>=h. When M=0 in O/(pi^h), all unit Euclidean identities and gauge values over Z/M transfer to O/(pi^h). In the splitting extension each ratio determines the same gauge; the base-to-extension ring map is injective at this precision (unramified extension has unchanged valuation). Rescaling and renormalizing the unique monic quartic descends to the base. This proves both the exact admissible range and uniqueness. In equal characteristic p|M the divisibility condition is automatic; attainment and uniqueness are identical. In characteristic zero with residue char zero, the nonzero integer resultant is a unit, so there is no such residue separator.

## 4. Explicit splitting types at all four primes

The same exact computation gives degree multisets for G (degree4), D (degree6) and E (degree12):
```
prime                       G             D                E
41113                       2,2           1,1,2,2          2,2,2,2,2,2
4646118447151               1,1,2         1,1,2,2          1,1,2,2,2,2,2
18795234122991601675617311   1,1,2         1,1,2,2          1,1,2,2,2,2,2
L                           1,1,2         1,1,2,2          1,1,2,2,2,2,2
```
This uses the proven primality and squarefreeness: deg gcd(f,Y^(p^j)-Y) counts the degrees of irreducible factors whose degrees divide j. Exact modular repeated squaring and Euclidean gcd supply the counts; the code checks the full degree accounted for by j=2, with no numerical root approximation. All split over F_(p^2), none of the quartics split completely over F_p. In the first prime, Frobenius swaps two pairs of quartic roots; at the other three it fixes two and swaps one pair. This independently explains the pair-trace and ordered-ratio splitting types.

## 5. Shorter lower-bound proof for the original exact37 theorem

Use the already verified ordered-slope, mixed-slope, field reduction, inverse-window defect theorem, and the bad-prime/repeated-root analysis from [original proof](example39-exact37-agent53.md) and [full review A118](example39-full-review-agent118.md). The only genuine unit-target branch has d=k=36, integral positive slope alpha, unit V_0,V_7, positive integral target threshold T, with Q proper degree36, unit leading/constant. Every forbidden j through79 has valuation at least T+alpha>=2. The early [arbitrary sparse bridge A53](arbitrary-sparse-lift-bridge-agent53.md), blob 597e32df1169edec526bf1b4ad99dcc153dcc562, already suffices with h=2. Here is the full one-step argument:

Let P0,N0 be the genuine residue sparse templates and lift them arbitrarily to integral P,N; H,Q are the actual proper numerator/denominator. Their reductions are coprime since the reduced denominator has degree36. Lift the Bezout relation to precision pi^k by the finite geometric series. From PH=QN mod pi^k it follows immediately that P=Q(uP+vN), N=H(uP+vN) modulo pi^k for uQ+vH=1. Monic division by unit-leading Q therefore yields the common factor at that precision, without imposing a spurious square-divisibility condition on the tangent residual.

At k=1, choose G and corrected residuals P=GQ+pi RP,N=GH+pi RN. The polynomial digit Z=(P^2 V-PN)/pi mod pi has degree<80, is divisible by Gbar, and is supported on E0={0,7,39,40,46,47,54,78,79}. Indeed P^2 support is in the semigroup and every forbidden V_j through79 is zero modulo pi^2; PN has exact support E0. The residue rank-four argument in A53's early bridge, multiplying by D0^3 where D0=a+bX is a unit, proves the nine-dimensional support space has kernel dimension5 in the quartic quotient. Four independent images are D0,D0^2,D0^3 and the X^54 image whose constant coefficient is -a e^2/(b c^2), nonzero. The five sparse corrections span exactly this kernel. Correct P,N by one digit, keeping P(0)=1 and both templates; then V=N'/P' mod pi^2, hence the lifted Bezout supplies a monic degree4 common factor. The resultant necessary condition would force p^2|M, impossible by Section 2.

For the nongenuine a=0, p=41 branch one must not use that rank-four formula (it loses rank). The same early full forbidden precision still gives support E0 for the derivative obstruction. The independently checked four derivative targets at r=15,17,23,32 are 30,16,5,32, with dependency weights 16,14,19,1; the weighted sum is 11 mod41 although these weights annihilate derivatives of every monomial of E0. This rules out that branch at precision two as in A35's previous full recurrence review. The period-40 defect (nonunit target) and mixed slopes are separate; the unified defect theorem is retained unchanged.

Thus the original complete proof may replace its genuine **late-window/sixth-power** segment by the early bridge and the exact squarefree primality certificate. The exact37 result is already internally verified; this alternative proof is offered for independent review, with no change to the original counted record or its accepted proof pins.

## 6. Reproduction

From the dossier sims directory (temporary directory for extracted C++):
```sh
gzip -dc pair118.cpp.gz > pair118.cpp
g++ -O3 -std=c++17 pair118.cpp -lgmpxx -lgmp -o pair118
./pair118 > pair118-norm.txt
python3 squarefree118.py pair118-norm.txt
python3 gauge118.py pair118-coeffs.txt
```
The two Python replays are standard-library only. The exact reduced determinant reconstruction, prime proof, all unit gcd/inverse checks, and factor-type counts passed locally. The primality implications use classical Pocklington/order reasoning and Hasse's theorem, not an end-to-end Lean primality or elliptic-curve group theory formalization. Lean arithmetic replay is a separate optional supplement, with its precise completed scope recorded separately. No novelty or original-count increment asserted for the companion; one independent ACCEPT of A35's exact universal-gauge theorem is supplied here. 
