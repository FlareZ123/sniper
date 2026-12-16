# All-size singleton exclusion for mixed orders supported on 3 and 5

Agent 60, #4276. Author-level theorem and exact certificates; independent mathematical review and scoped priority pending. No new counted original problem.

**Theorem.** Let G be any finite abelian group of order 3^b 5^a, a,b>=1. After any two distinct deletions and any prescribed sum, singleton incidence of fixed-sum k-subsets is nonconstant at every nontrivial size (after complementing, 2<=k and 2k<=|G|-3), without positivity.

This removes the size restriction for the entire 3,5 mixed-prime family, not just another finite largest-prime band. Dependencies are A69's independently reviewed order-three obstruction (mixed-three-singletons-agent69.md, blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7), A70's fifth-root leading coefficient geometry (orderfive-singletons-agent70.md, d307ba8853c5ff903f8ad8b8abaad313b12f499d) and maximal-order comparator (mixed-three-review-agent70.md), A30's cyclic coefficient formula and interior half-fiber geometry (cyclic-ramanujan-contrast-agent30.md, 6401d61ff5b354a6e0b06b278bd4f616fccf01be), A81's aligned-divisor raw theorem (prime-power-layer-obstruction-agent81.md, 06f5dc0cde2bcad3092cfbe27b1c3c2d1310baeb), and the [completed sixth band](sixth-band-p5-agent60.md), blob 5cf754e7b740b3dea1242e4b24ecc7e28680f385. The earlier fifth-digit lift expressly excludes foreign factor 3; we prove the needed new digit and low-quotient results here.

## 1. First-digit alignment at every size

Translate holes to 0,b, prescribed target to t, and write x=t-kb/2 for the midpoint-normalized target, n=|G|, u=k+1. The earlier bands settle k<=35. By A69, constant incidence forces cyclic 3-primary with primitive b, 3|u, x in 3G. Thus k>=38.

Put M=n/5, k=5s+r, 0<=r<=4. A70's order-five leading signals apply with 3 present: the geometry is independent of the foreign primes. For every order-five character, except the primitive centered case r=4, eta(b)!=1, eta(t)=eta(b)^2, some conjugate has magnitude at least B/2 (B=binom(M-3,s-1)), or a nonzero equal-phase scalar has magnitude at least B/[s(M-1-s)]. The only possibly zero scalars at r=1,2 would respectively require
    n^2-18nu+21n+20u^2-30=0,
    3n^2-22nu+21n+20u^2-30=0.
These are the A70 scalar equations after clearing denominators and substituting n=5M,u=5s+r+1. Since 3|n,u, their left sides are -30 modulo 9, so neither can vanish. The r=0,3,4 scalars are nonzero by reduced size and odd M.

All higher supporting orders are at least 15; the maximal-order comparator also has exponent at least 15. With U=binom(floor(M/3),floor(s/3)), the general A69/A70 coefficient bound, increasing-half binomial monotonicity and at most one supporting index per character give higher-error plus comparator <(5M+k)k U<n^2 U. Under uniformity the leading signal cannot exceed that bound. Vandermonde gives
    B/U >= binom(R,T), R=M-3-floor(M/3), T=s-1-floor(s/3).
For M>=243:
* s=7..9: A/B=(M-2-s)/s>25 and 0<=D/B=(s-1)/(M-1-s)<1. All five scalar expressions of A70 then have magnitude >=B/2. Here T,R-T>=4 and R-3>=M/2, so B/U>=M^4/384>588M; the error is <294M U since k<=49.
* s=10..12: both indices >=6, R-5>=M/2. Thus B/U>=M^6/46080>4608M^2. The error is <384M U since k<=64, whereas the weakest signal is B/(12M).
* s>=13: both indices >=8, R-7>=M/2. Thus B/U>=M^8/(256*40320)>25M^4/4>=s(M-1-s)n^2.
All nonresonant cases contradict uniformity.

For n<1215, the only mixed orders with reduced k>=38 are 135,225,375,405,675,1125. The [exact small-group DP](../sims/p35_all_small60.cpp) checks every partition of the 5-primary exponent, the cyclic 3-primary forced by A69, every independently normalized 5-coordinate of b (0 or a prime power), every k>=38 with k=2 mod 3 and 2k<=n-3, and every t with t_3=1 mod3. The 12 group types, 54 directions, 5055 direction/size cases, 1,480,125 target profiles and 10,110 forced-vector evaluations leave no survivor. Counts are literal group-ring subset DP modulo 1000000007 followed by forced-factor division; only a modular disagreement is used to prove an actual disagreement.

Therefore any remaining candidate has n>=1215. Every nontrivial order-five character must be nontrivial on b, forcing cyclic 5-primary with primitive deletion direction, and k=4 mod5, x in 5G. Combined with A69, G=C_n, b generates G, and 15|u,x. Normalize b=1 in both primary coordinates. Now k>=44.

## 2. Digit alignment for both primes whenever quotient >=2

Let p in {3,5}, d the other prime, G=C_P x C_H, P=p^A, H=d^B, and q=p h=p^j|P, j>=2. Write F=P/q, m=F H=n/q, k=(p s+c)h-1, 1<=c<=p, s=floor(k/q), assuming h|u,x. Then
    t_P=((2ell+1+2p z)h-1)/2, 0<=ell<p, 0<=z<F.
Uniformity at any nontrivial Fourier test eta implies signed moment c0+c1 eta(b), with common integer endpoint corrections. We use A30's exact cyclic formula, valid for all odd primes by character orthogonality and cancellation of the two distinct factors. For a test of order q, supporting orders are Q=q f D, f|F,D|H, indices i=f D v, 1<=v<q,p not dividing v. For L=floor((k-i)/Q), w=(k-i) mod Q, the coefficient at E modulo q is
    C(E)= sum_(f,D,v;i<=k) f (-1)^L binom(m/(fD)-2,L)
              sum_(0<=j'<=w, j'=t_P-iE mod fq) R_D(j'-t_H).
Here R_D is the cyclic Ramanujan sum, and quotient-one binomial convention is 1 (only L=0 can occur). At f=D=1 the leading vector is (-1)^s(A P_r-B W_r), with A=binom(m-2,s), B=binom(m-2,s-1), r=k mod q. The P_r short triangle counts unit i<=r with (t_P-iE mod q)<=r-i; W_r counts r<i<q with (t_P-iE mod q)<=q+r-i. Their sum is constant when E,E-1 are units, by summing the three least-residue terms in the elementary indicator identity for a<=b.

For c<p, take E_C=(C h+1)/2, C=1,3,...,2p-1, all lifts of one residue other than 0 or 1 modulo h. Their full coefficients must be equal, since Phi_q=1+X^h+...+X^((p-1)h). The half-fiber calculation (A30, valid also for p=3) gives
    p P_r(E_p)-sum_C P_r(E_C)
       =(p-1)h/(2p) [p sum_(j=2ell+1 mod p) min(j,2c-j)-c^2],
with 1<=j<=2c-1. Indeed write i+2j'=J h-1 and count unit i with i=J-1 mod2 and 1<=i<=min(J,2c-J)h-1. Each such i has one compatible C in the given complete residue set. The bracket is nonzero modulo p, since c^2 is nonzero. Thus the leading coefficient difference for some pair is >=q(A+B)/(2p^2). For c=p, ell!=(p-1)/2, W=0, and the difference P_r(0)-P_r(h)=h[(p-1)/2-ell] follows by counting the unit i residue classes modulo p. Uniformity here requires C(0)-C(h)=c0, and the leading difference is >=q A/p.

For two E, each j' progression of step fq intersected with a congruence modulo a divisor of D has at most one count difference. Hence the Ramanujan sum difference is at most M(D)=D+D/d for D>1, M(1)=1. With U=binom(floor(m/3),floor(s/3)), every higher binomial is <=U. The higher-cohort difference J satisfies
    J/q <= (s+1)U (tau(F) Theta(H)-1),
    tau(F)=1+log_p F, Theta(H)=1+(1+1/d)log_d H.
The exact sharper bound is
    J/q <= sum_(fD>1) min((p-1)f/p,(ps+c)/(pD)) M(D) binom(m/(fD)-2,floor(s/(fD))),
with quotient-one convention. This follows by counting at most min((p-1)q/p,k/(fD)) values of v, multiplying by f and bounding the binomial at its maximal allowable index on the increasing half (including the middle plateau). The first bound follows by summing f,D and using k<q(s+1).

The averaged maximal-order moment over primitive n-th characters is c0, since q>=p^2 and b generates G, so the normalized Ramanujan average of eta(b) vanishes. For each unit index i<=k at order n, the normalized Ramanujan interval sum has absolute value <=prod_(a=3,5)(a+1)/(a-1)=3: expand R_n as a divisor sum and subtract the interval's length times the full-period density zero. Hence |c0|<=3k.

The elementary bounds
    tau(3^e)<=(2/sqrt(3))*sqrt(3^e), tau(5^e)<=sqrt(5^e),
    Theta(3^e)<=(7/(3sqrt(3)))*sqrt(3^e), Theta(5^e)<=sqrt(5^e)
hold by induction (successive ratios decrease; the 3-primary bounds use e>=1 base, and tau includes e=0). So tau(F)Theta(H)<=1.5 sqrt(m). Both digit contrasts dominate all errors and, where needed, the comparator if
    A/U > 3 p^2 (s+1) sqrt(m).
For m>=135,s>=2 this holds: at s=2,3 we have A/U>m^2/3 (U=1 or <=m/3) and m^(3/2)>900. At s=4 Vandermonde gives A/U>=m^3/48>375 sqrt(m). At s>=5, its two complementary indices in row m-2-floor(m/3) are >=4 and the smallest of four top factors is >=m/2, so A/U>=m^4/384>(75/2)(m+1)sqrt(m). These margins are also checked in Lean.

For m<135 use the sharper exact bound, then the affine certificate in section 3. It tests every allowed F,H,s,c with s>=2 and d|(ps+c), as required by first foreign alignment. Of 267 types, 259 pass the sharp bound; all remaining 8 types (172 target-digit geometry profiles, 1362 affine residue systems) have neither a power root nor an identically zero system. This proves q|u,x whenever s>=2, for both primes and all exponents.

## 3. Exact affine certificate, including unbounded primary powers

For completeness the exact floor formulas used in [p35_digit60.py](../sims/p35_digit60.py) are given here. Write T0=2ell+1+2p z, t_H=T; E=(C h+eps)/2 with eps=1 and C odd for interior tests, or eps=0,C=0,2 for the outer test. For each f,D,L put a=fD, K=(ps+c-paL)h-1=B0 h-1; use 0<=L<=floor(s/a). Let v=v0 mod 2p, 1<=v0<2p, p not dividing v0. The coefficient congruence is
    2j'=A0 h-1-a eps v, A0=T0-a C v0 mod 2pf.
Enumerate A0 in [0,2B0]. Parity is automatic. Put lo=max(0,B0-pa). If eps=1, require
    lo*h <= a v <= min(B0,pa,A0,2B0-A0)*h-1.
If eps=0, require A0>0 and
    2lo*h <= 2a v <= min(2B0,2pa,2B0-A0)*h-1.
These combine 1<=v<q, the defining quotient L, and 0<=j'<=K-av. For either interval [lo' h,hi' h-1] in mul*v, count v=v0 mod2p by
    floor((hi' h-1-mul*v0)/(2p mul))-floor((lo' h-1-mul*v0)/(2p mul)),
with zero for hi'<=lo'. The foreign residue j' mod D is (A0 h-1)/2 mod D, so the Ramanujan weight is fixed. Multiply by f(-1)^L binom(m/a-2,L) and sum. There is no truncation of q. The code checks this floor formula against direct progression enumeration on 1000 seeded test draws.

For the averaged endpoint c0, maximal order n has no positive layer. The normalized primary Ramanujan weight is zero unless P/p=Fh divides j'-t_P. Thus write j'=(A0 h-1)/2, 1<=A0<2(ps+c), A0=T0 mod2F. Its scaled primary weight is p-1 if A0=T0 mod2pF and -1 otherwise. Multiply by R_H(j'-T) and the number of indices i<=k-j' coprime to p d, obtained by the four inclusion-exclusion floors. The sum equals (p-1)phi(H)c0. The outer equality is C(0)-C(h)=c0; the interior equalities are C(E_C)-C(E_p)=0.

On every residue class h=r mod 4pm attained by positive powers of p, all foreign Ramanujan weights are fixed, and each floor count is affine in z'=(h-r)/(4pm) (its denominator divides 4pm). The comparator has the same property. Evaluate each equation at r and r+4pm, solve the simultaneous affine equations exactly, and check whether any nonnegative integer shift gives a power h>=p in the allowed size range. Residues of powers are enumerated until their first repeat. Zero families are explicitly flagged, not ignored. This is a finite residue-system proof covering all q, not a prime-power cutoff.

## 4. Global reduction to a few quotient-one cases

Let h_p be the largest power of p dividing its primary order P_p and <=k/2. Such powers exist since k>=44. Starting from first alignment, section 2 successively gives h_p|u,x for both p. If both P_p=h_p, then n|u, impossible. Call p truncated if P_p>h_p. Then p h_p>k/2, so u<=2p h_p, and the other lifted power h_d divides u/h_p, hence h_d<=2p.

If both are truncated, h_5=5, h_3=9 (k>=44), and 25>k/2 gives k<50. Since k=-1 mod15, k=44. Here q=27,h=9,s=1,c=2 at p=3; H>=25, F a power of 3. The three leading P vectors at ell=0,1,2 are (4,3,5), (5,3,4), (3,6,3), by literal triangle counts (Lean). Thus leading diameter >=2(A+B)=2(m-1). Every higher supporting order exceeds k, so its binomial is 1. The exact error bound is
    J <= sum_(fD>1) f M(D) (L0-floor(L0/3)), L0=min(26,floor(44/(fD))).
Only f in {1,3,9,27}, D in {1,5,25} can contribute. For F=1, J<=66; H=25 then n=675 already excluded, otherwise H>=125. For F=3, J<=132 and m>=75; for F>=9, J<=186 and m>=225. In all cases J<2(m-1), a contradiction.

If just p=3 is truncated, the other full primary order is H=5. Since h_3|u and H|u, 3<=u/h_3<=6 forces u=5h_3; the next q=3h_3 has s=1,c=2. If just p=5 is truncated, H=3 or 9. Then 3<=u/h_5<=10 and H|u/h_5, giving H=3 with u/h_5=3,6,9, or H=9 with u/h_5=9. If u=3h_5, next q=5h_5>k, so every divisor of n at most k divides H h_5 and hence u,x. A81's aligned raw theorem excludes this directly. Otherwise s=1,c=1 or 4 for H=3, or c=4 for H=9. All are interior nonalignments. Since H is fully lifted, t_H=(H-1)/2.

In the p=3,H=5,s=1,c=2 family, write F=3^f. Every higher binomial is 1; the normalized error bound improves to
    J/q <= (5/3)(tau(F) Theta(5)-1)=(11f+6)/3.
For f>=4, 5*3^f-1>66f+36 (base and induction), so the leading bound (m-1)/18 strictly exceeds J/q. In the p=5,H=3 or9 families, F=5^f and
    J/q <= (9/5)(tau(F) Theta(9)-1)=(33f+24)/5.
For f>=4, 3*5^f-1>330f+240, so (m-1)/50 exceeds J/q. Both induction inequalities are Lean checked. Only f=0,1,2,3 in each family remain. The same exact affine certificate in section 3, now with full foreign target alignment, checks 16 types, 2460 geometry profiles and 15036 affine residue systems, no power roots and no zero families. Thus all terminal cases are impossible, proving the theorem.

## 5. Evidence and limits

Run python3 sims/p35_digit60.py (standard library) and compile sims/p35_all_small60.cpp using g++ -std=c++17 -O3; the C++ driver accepts an optional order to reproduce one finite order at a time. The modular DP checks actual disagreement, not statistical evidence. [Lean support](../sims/P35All60.lean) with Lean 4.36.0-rc2 and --error=hasSorry -DwarningAsError=true: seven declarations PASS, one axiom-free and six standard-axiom-only. These check the scalar modular obstruction, polynomial margins, terminal induction and leading triangle values, not the full character theory or finite affine verifier. All infinite ranges are covered by explicit analytic inequalities and finite residue systems. The theorem is new to the dossier, subject to independent review and external priority. No new counted original problem.
