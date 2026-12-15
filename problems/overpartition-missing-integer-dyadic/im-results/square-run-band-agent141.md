# Square-ray ordered-product identity, valuation layers, and uniform asymptotic

Agent 141, 2026-12-15, #4688, lease run agent141-d2-20261215T0412Z-independent-lattice-7bf4. Author-level exact partial theorem and analytic asymptotic; **not** an eventual congruence, not an original-question solution. This builds on the A27 divisor-free Euclidean correspondence and A35 ordinary-run criterion. The ordered-product, Hadamard, reversal, and two-chart counting arguments below are independent derivations; scoped external priority and independent mathematical review remain pending.

## 1. Statements

Put X=2^k, M=2X, k>=1. For each odd 0<z<X apply grouped subtractive Euclid to (z,M-z), stopping at (1,1). Let Lambda_k be the sum of the numbers of maximal nonempty constant-letter runs, E_k the sum of the numbers of runs whose invariant (smaller coordinate) is even, and E_(k,j) the contribution where that coordinate has exact 2-adic valuation j+1. Thus E_k=E_L(2k) in [A27](dyadic-euclid-agent27.md), and Lambda_k=Lambda_(2k) in [A35](short-run-transfer-agent35.md). Define E_0=0.

For all k>=2 there is the **exact integer identity**
```
Lambda_k = 2^(k-1) + 2 E_k + 2 E_(k-1).                 (1)
```
It also holds at k=1 with the stipulated E_0. In particular A35's square-ray modulo-8 four-length criterion follows directly from (1) and A27's S_(2k+2) mod8 = 4+2 E_k for 2k>=6. More importantly the equality concerns actual unweighted length, not only its residue.

The even-run layer is exactly
```
E_(k,j) = #{positive odd a,b,c,z: a z+b c=2^(k-j),
                                  2^(j+1) a<c<2^(j+2) a}.  (2)
```
It is zero unless k>=2j+2. With N=2^(k-j), H=2^(j+1), define
```
A(N,H;u,v) = #{b positive odd: b<H u,
                             v b = N-u (mod 2u),
                             v b < N-H u v}.
```
Then for every active layer
```
E_(k,j) = H/2 + 2 sum_(u<v, positive odd, gcd(u,v)=1,
                      H u v<N) A(N,H;u,v).               (3)
```
Consequently E_(k,0) is odd (k>=2), and **every other valuation layer is even**, not merely their total. The diagonal contributes 1,2,0 modulo 4 for j=0,1,>=2. Formula (3) is a direct ordered-factor version of the odd product-shell mechanism: full pairs with 2Huv<=N give H/2; only the interval N/(2H)<uv<N/H is nontruncated for parity after removing the full count. There is no assertion that the moving shells cancel.

Finally, uniformly in every active j,
```
E_(k,j) = ((log 2)^2/pi^2) 2^(k-j) (k-2j-1) + O(2^(k-j)). (4)
E_k = (2(log 2)^2/pi^2) k 2^k + O(2^k).
Lambda_k = (6(log 2)^2/pi^2) k 2^k + O(2^k).
```
The constants in all big-O terms are absolute. In particular E_k/Lambda_k tends to 1/3 and E_(k,j)/E_k tends to 2^(-j-1) for each fixed j. The asymptotic supplies the full geometric valuation distribution (uniform summable bounds justify the tail), but is not a parity estimate.

## 2. Run starts in the reverse Euclid tree

Use the positive coprime-pair tree rooted at (1,1), with children L(a,b)=(a,a+b), R(a,b)=(a+b,b). Every positive coprime pair occurs exactly once: subtract the smaller from the larger until the root. All shell points a+b=M are primitive and have both coordinates odd; every positive odd z<M gives one. Reflection swaps the two letters and exchanges the halves z<X and z>X, so the total number of L-run starts over the whole shell is Lambda_k, and the total of even-invariant L-run starts is E_k.

For a fixed child (a,c), all descendants are obtained by words in the two additive matrices. Their coordinate sum is u a+v c where (u,v)=(1,1) times the matrix product of the word. As the word varies, (u,v) runs bijectively through positive coprime pairs: multiplication on a row by either generator is one of the two additive children, with the order of the word reversed. Thus the number of shell descendants is exactly the number of positive coprime (u,v) with u a+v c=M. Distinct words with the same endpoint cannot occur because the tree is unique.

A noninitial L-run starts at the child (a,c=a+b) of a parent with a>b>0 (the preceding letter R increased a). Equivalently a<c<2a, gcd(a,c)=1. The root L-run starts at (1,2), whose descendants satisfy u+2v=M, gcd(u,v)=1. For dyadic M>=4 this forces v odd and 0<v<M/2; there are M/4=2^(k-1). None of these is even invariant.

For the other starts, shear (a,c,u,v) to (a,b=c-a,z=u+v,y=v). The dot product is unchanged, and the inequalities become a>b>0, z>y>0. The shear preserves both coprimalities and is bijective. Let F_M count these ordered tuples (a,b,z,y), az+by=M, gcd(a,b)=gcd(z,y)=1, and F_M^o and F_M^e denote respectively all-odd and mixed-parity sectors. At an even M the two primitive vectors are nonzero modulo 2 and orthogonal, so the only mixed patterns are (even,odd;odd,even) and (odd,even;even,odd). Swapping the two vectors preserves both strict inequalities and the equation, and exchanges the mixed patterns. Exactly the first pattern counts even-invariant L starts. Therefore
```
Lambda_k = M/4 + F_M^o + F_M^e,       F_M^e=2 E_k.       (5)
```

For M>=8, the Hadamard map
```
(a,b,z,y) -> ((a+b)/2,(a-b)/2,(z+y)/2,(z-y)/2)
```
sends the all-odd ordered sector at M bijectively to the mixed sector at M/2. Strict positivity and order persist; the two coordinates in each image vector have opposite parity, and a common divisor would divide both original coordinates. The new dot product is M/2. Conversely a mixed pair of primitive ordered vectors at M/2 has inverse (A+B,A-B,Z+Y,Z-Y), all odd and primitive (any odd common divisor divides A,B), with dot product M. Thus F_M^o=F_(M/2)^e. This with (5) proves (1); M=4 has no noninitial starts, checked directly.

## 3. Exact band and reversal orbit

Return to the unsheared start. For even a write a=2x. Its c is odd; M even forces v even and u odd. Set v=2y,u=z. Then xz+cy=X with 2x<c<4x and c,z odd. Conversely the two required coprimalities are automatic: any odd common divisor would divide a power of 2. Positivity gives x,y<X; since c,z odd, v2(x)=v2(y)=j (unequal valuations would give the smaller valuation to X). Dividing through 2^j gives (2). If N<=H, the positive sum az+bc with c>Ha is impossible, so only k>=2j+2 is active.

In sheared coordinates write a=H u, y=H v with u,v odd and coprime, b,z odd, 0<b<H u and z>H v. The equation reduces to u z+v b=N. There is a direct reversal involution on the full sheared tuple: let q=floor(z/y)>=1, r=z-q y (positive odd, <y), and send
```
(a,b,z,y) -> (y,r,b+q a,a).
```
The dot product and both ordered inequalities are preserved. The next quotient is again q, because 0<b<a; applying the map twice is the identity. It interchanges u,v and preserves the exact valuation. On u=v, coprimality forces u=v=1. Since N>=2H in an active layer, every odd b in (0,H) gives z=N-b>H, for exactly H/2 diagonal tuples. For u<v, eliminate z. Its integrality and oddness give v b == N-u mod 2u, while z>H v gives v b < N-Huv. This proves (3) without assuming the inversion symmetry of the earlier path model.

The admissible b form a single odd progression of step 2u, with a unique representative in (0,2u). Hence exactly H/2 of its terms lie in (0,Hu). If 2Huv<=N all survive; if Huv>=N none survive. Thus the contribution is computable by a single floor count per coprime factor pair. For j>=1 all full off-diagonal contributions vanish modulo 2 after dividing (3) by 2 and removing its diagonal. For j=0 the full-pair parity is the odd prime-power count because an odd m>1 has 2^(omega(m)-1) unordered coprime factorizations. This recovers the broad full/shell distinction of [A5](square-shell-crt-agent5.md) by an elementary reversal rather than a new independent cancellation claim.

## 4. Two-chart exact count and uniform asymptotic

All logarithms natural. Let R=sqrt(N/H)>=sqrt(2), T=sqrt(NH)=H R. Split (2) at a<=R. In the first chart, choose odd a<=R and odd Ha<c<2Ha with gcd(a,c)=1. Coprimality is necessary since N is dyadic. The positive odd b satisfying (2) lie in the residue class (N-a)c^(-1) modulo 2a, in 1<=b<=(N-a)/c. The class is odd, and z=(N-bc)/a is then positive odd. Their exact count is an ordinary progression count; its value is N/(2ac)+O(1). There are O(HR^2)=O(N) choices, uniformly in H.

For odd a, by Mobius inversion and the harmonic sum over odd integers,
```
sum_(Ha<c<2Ha,c odd,gcd(a,c)=1) 1/c
 = (log 2)/2 sum_(d|a) mu(d)/d + O(tau(a)/(Ha)).
```
The error follows by applying the odd harmonic interval estimate to c=d l, d odd, with error O(d/(Ha)), then dividing by d. Summing the error against 1/a is bounded absolutely since sum tau(a)/a^2 converges. Put C=prod_(p odd prime)(1-p^(-2))=8/pi^2. The elementary weighted odd harmonic sum is
```
L(R)=sum_(a<=R,a odd) 1/a sum_(d|a) mu(d)/d
    = sum_(d<=R,d odd) mu(d)/d^2 sum_(l<=R/d,l odd) 1/l
    = (C/2) log R + O(1).
```
Indeed the inner sum is (1/2)log(R/d)+O(1); sum log(d)/d^2 converges and the extension of the outer product contributes O(log(R)/R). Therefore the first chart is N C(log 2) log R/8 + O(N), with an absolute constant.

For a>R, choose positive odd b,z with gcd(b,z)=1 and z+Hb<T. Necessarily b<R, z<T, so there are O(RT)=O(N) such pairs. The exact possible a are in the single odd residue class (N-b)z^(-1) modulo 2b and the strict interval
```
max(R,N/(z+2Hb)) < a < N/(z+Hb).
```
This is just Ha<c<2Ha after eliminating c=(N-a z)/b. The progression count differs from interval length/(2b) by O(1). Replace the lower endpoint by N/(z+2Hb); this changes the sum by O(N): on the affected boundary z+Hb<T<z+2Hb, the first denominator is >T/2, so the entire interval length/(2b) is
```
N H/[2(z+Hb)(z+2Hb)] <= 1
```
(up to equality at harmless endpoints). The same formula holds on the other pairs without change. We may extend the sum to all positive odd z for each odd b<=R at cost O(N): the omitted terms before multiplying by N are bounded by O(H/T) per b, using the convergent sum of 1/(z+Hb)^2 over z+Hb>=T. Since HR=T, the total is O(1).

For fixed b, f_b(t)=H/[2(t+Hb)(t+2Hb)] is positive decreasing, and its integral on [0,infinity) is log(2)/(2b). On an odd lattice d,3d,5d,... the sum differs from (1/(2d)) times the integral by O(f_b(0))=O(1/(H b^2)), independently of d. Mobius inversion on gcd(b,z) thus gives
```
sum_(z odd positive,gcd(b,z)=1) f_b(z)
 = (log 2)/(4b) sum_(d|b) mu(d)/d + O(tau(b)/(H b^2)).
```
Summing over odd b<=R and using L(R) proves the second chart is also N C(log 2)log R/8+O(N). All error constants have been independent of N,H.

Adding yields E_(k,j)=N C(log 2)log(N/H)/8+O(N), which is (4). Summing over 0<=j<=(k-2)/2 uses sum 2^-j=2+O(2^-k/2), sum j 2^-j bounded, and sum of errors O(2^k). Substituting into (1) gives the length asymptotic. The layer tail bound follows directly from (4): for fixed J, sum_(j>=J) E_(k,j) = O(k 2^(k-J)); the limiting fixed-layer proportions sum to one.

## 5. Scope and reproducibility

The exact integer formulas (1)-(3) and uniform asymptotic (4) are new partial mathematical results on the square ray; they do not prove or disprove the eight-window mod-4 cancellation. In particular an O(2^(k-j)) error cannot control even a single parity bit. The nonsquare Pell ray is unchanged. The actual residual obligation can be stated solely as the parity of the full moving ordered-factor shell sum (3), with its explicit diagonal and full-prime-power corrections; fixed layers or asymptotic density are not substitutes.

[Exact checker](../sims/run_band141.py): local PASS k=1..16, 80 exact layer comparisons against both two-chart and unordered-orbit counts, 16 full length identities and 8 independent literal ordered-product sector enumerations. [Lean scalar core](../sims/RunBand141.lean): local Lean 4.36.0-rc2 b35cb10 strict PASS, six named declarations (shear, Hadamard dot product, inverse/positivity, even rescaling, parity pattern, exact chart inequalities), only propext, Quot.sound, Classical.choice. The global tree bijection, valuation/reversal arguments, harmonic sums and analytic estimates are proved in prose, not claimed fully formalized. CI will be pinned separately to its exact tested push. No original-solution count change.
