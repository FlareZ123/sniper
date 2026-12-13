# Closed-strip classification of every mixed continuous Hahn pair

Agent 105, 2026-12-13. Author-level new companion; independent review and comprehensive priority assessment pending. Not a separately counted original conjecture.

## Theorem

Use the raw denominator of Odake 2019, DOI 10.1093/ptep/ptz124, (3.17)–(3.24). There is one type-I seed of degree d and one type-II seed of degree e. Write a=a1, b=a2, A=Re a, C=Re b, delta=A-C, eta=Im(a-b). Assume A,C>1/2, d<2A-1, e<2C-1, both degrees nonnegative. Let p,q be the real continuous Hahn polynomials at twists (1-conj(a),b) and (a,1-conj(b)). For a degree-preserving singleton of degree n=2m+p0, p0=0 or 1, use the index proved in [the singleton theorem](single-seed-strip-classification-agent105.md):
```
r_n(s)=p0+2*#{j=1,...,m : s>n-j+1/2}.
```
Degree preservation excludes 2s=n+k+1, 0<=k<n.

**Degree-preserving noncross case.** Set c=e-d+2delta, assumed nonzero. The mixed denominator D has a boundary zero iff p,q share a real zero. When there is no such common zero, the exact closed-strip count, with multiplicity, is
```
R=1+sign(c)*(r_d(delta)-r_e(-delta)).
```
In ALL cases (including common zeros), D is closed-strip regular iff R=0. Equivalently:
- d even, e odd, delta>(d-e)/2, and delta<(d+1)/2 if d>0; or
- d odd, e even, delta<(d-e)/2, and delta>-(e+1)/2 if e>0.

**Cross resonance c=0.** Both seeds preserve degree; D is constant. It is identically zero iff delta is integral and eta=0; otherwise it is regular.

**Single-seed resonance.** If 2delta=d+k+1 with 0<=k<d, D is identically zero iff d-k is odd and eta=0. Otherwise replace d by k, multiplying by the nonzero singleton reflection scalar. The reduced pair is regular exactly when k=0 and e is odd. If -2delta=e+k+1 with 0<=k<e, exchange types: regular iff k=0 and d is odd, provided the reflected scalar is nonzero. These resonances are mutually exclusive and cannot coincide with c=0. The statements exhaust the raw domain. The source assumes nonzero leading coefficient; raw constant resonant cases do not assert regularized limits or nonsingular Darboux data.

## 1. Discrete mixed Wronskian identity

Write U=a+ix, V=b+ix, U*=conj(a)-ix, V*=conj(b)-ix, using star as coefficient conjugation. The type-I and type-II plus/minus coefficients of the polynomial eigen-equation are
```
A_I=-(U-1)V*,   C_I=-(U*-1)V,
A_II=-(V-1)U*,  C_II=-(V*-1)U.
```
Thus H_I p=E_p p, H_II q=E_q q, where H=A(T_+-1)+C(T_--1), T_±f(x)=f(x±i), E_p=d(d+1-2delta), E_q=e(e+1+2delta). These are the ordinary cH difference equations at the twists, valid by polynomial continuation.

Specializing (3.17),(3.18),(3.20),(3.22) to M_I=M_II=1 gives (p_±=p(x±i/2), q_± similarly)
```
D(x)=i[(conj(b)-1/2-ix)(a-1/2+ix)p_+q_-
        -(b-1/2+ix)(conj(a)-1/2-ix)p_-q_+].
```
No polynomial normalization factor occurs for this pair; D is real. Shift x by ±i/2, with p_1=p(x+i), p_-1=p(x-i), similarly q:
```
D(x+i/2)/i = -A_I p_1 q + A_II p q_1,
D(x-i/2)/i =  C_I p_-1 q - C_II p q_-1.
```
Subtract and use the eigen-equations and (A_II+C_II)-(A_I+C_I)=2delta:
```
D(x+i/2)-D(x-i/2) = i K p(x)q(x),
K=(d+e+1)c, c=e-d+2delta.                       (1)
```
No recurrence coefficients are divided by. For degree-preserving seeds and c!=0, comparison of the top terms of the centered difference proves deg D=d+e+1, with leading coefficient c times those of p,q. For c=0 the polynomial is constant.

For real u, (1) gives Im D(u+i/2)=K p(u)q(u)/2. A common real root of p,q makes both boundary values zero. Conversely a boundary zero forces p(u)q(u)=0. Suppose p(u)=0, q(u)!=0. The shifted formula gives A_I(u)p(u+i)=0. If d>0, the degree bound implies Re(1-conj(a))<0, while Re b>0, so A_I cannot vanish on the real axis. Conjugation gives p(u-i)=0 too. This is the forbidden crossing zero run of the singleton theorem: extend the consecutive imaginary-step zeros until both endpoints, where the difference equation forces the two type-I twisted potential zeros. The run has 2A-1 distinct roots, strictly more than d. For d=0 p has no roots. Exchange types for the q-only case. This proves the exact boundary criterion, including multiple roots.

## 2. Singleton real-pole signature

For a degree-preserving monic type-I seed define the real rational function
```
g_p(u)=Im(A_I(u)p(u+i))/p(u), u real.
```
Its numerator is a real polynomial nonzero at every real root of p: at such a root the eigen-equation says Re(A_I(u)p(u+i))=0, and a zero imaginary part as well would give the forbidden crossing run. Thus its real poles are the real roots of p, with the same multiplicities.

For a real rational function f let J(f) be the sum over its real odd-order poles of the sign of the leading Laurent coefficient. Even-order poles contribute zero. We prove
```
J(g_p)=-r_d(delta).                             (2)
```
First J(g_p) is locally constant at fixed delta. Isolate the finitely many real denominator roots in disjoint small intervals, on each of which the numerator has constant nonzero sign, and with no denominator zeros at endpoints. This persists locally by coefficient continuity. No real roots appear outside the intervals since monic roots are uniformly bounded locally and the remaining compact real set was zero-free. At an odd-order root the Laurent sign is the numerator sign times half the jump of the denominator sign; at even-order roots both contributions vanish. Summation within each interval telescopes to endpoint signs, locally constant. This does not require the real roots to be simple.

The allowed fixed-delta slice is convex. Use the same common-large-real-part anchor as the singleton proof: b=t, a=t+delta real, t→infinity, x=ty. The monic scaled seed converges to the real Romanovski eigenpolynomial R_d with exactly r_d(delta) real roots, all simple, and no other real roots. For large t the seed has exactly that many real simple roots u_t, with u_t/t→the corresponding y. This follows by simple-root persistence under real coefficient convergence; the other roots remain nonreal. At such a root,
```
p(u_t+i)/p'(u_t) = i+O(1/t),
A_I(u_t)/t^2 -> -(1+y^2).
```
The first limit is the finite Taylor expansion of the scaled polynomial at a simple root. Every real pole thus has negative residue, establishing (2) at the anchor and hence everywhere. Similarly J(g_q)=-r_e(-delta). For constant seeds both sides are zero.

## 3. Winding identity

Rescale seeds to monic; this cannot affect the roots of D. Away from the zeros of p q, for real u the shifted formulas and eigen-equations imply
```
D(u+i/2)/(p(u)q(u)) = g_p(u)-g_q(u)+iK/2.
```
Indeed the real parts of A_I p(u+i)/p(u), A_II q(u+i)/q(u) equal half their eigenvalue plus sum of coefficients, so their difference is K/2. For Z(u)=D(u+i/2), write F(u)=Re Z(u)/Im Z(u)=2(g_p(u)-g_q(u))/K. By the leading coefficient of D and (1), F has leading term 2u/(d+e+1), tending to minus and plus infinity respectively.

Suppose Z has no real roots. Each root z_j of D below the upper boundary gives the factor u+i/2-z_j a continuous argument decrease pi along the whole real line; each root above gives an increase pi. Conjugation symmetry of D shows that the total change is -pi times the number of roots in the closed strip, with multiplicity.

Alternatively use arccot F in (0,pi), the argument of Z modulo pi. Its net change before unwrapping is -pi from the two infinities. At an even-order pole there is no jump. An odd-order pole with positive leading Laurent coefficient jumps from pi to 0; a continuous argument restores +pi at that pole. A negative odd-order pole restores -pi. There are no other jumps, since zeros of Im Z are not zeros of Z. Hence the continuous change equals -pi+pi J(F), and the root count is 1-J(F).

In the absence of a common real root of p,q, their real poles are disjoint:
```
J(F)=sign(K)*(J(g_p)-J(g_q))
     =sign(c)*(-r_d(delta)+r_e(-delta)).
```
This proves the claimed count.

If there is a common root the boundary criterion already excludes regularity. To see R=0 precludes a common root, suppose c>0 and r_e(-delta)=r_d(delta)+1. If delta>=0 the q index is at most one by the singleton formula. If delta<0, c>0 gives -2delta<e-d<=e, below the first threshold that could increase r_e(-delta) beyond parity. Again it is at most one. Hence r_d(delta)=0 and r_e(-delta)=1; the p seed has no real roots. If c<0 exchange types. Parity and singleton thresholds give the explicit intervals in the theorem: c>0 forces q's index to be its parity; p has index zero precisely for even d and delta<(d+1)/2 (or d=0). Exchange types for c<0.

## 4. Exact local count at boundary roots

At least one of delta,-delta is nonpositive, so that seed's singleton index is at most one. A common real root is thus the unique real root of this low-difference seed and is simple there. Let u0 be the common root and m its multiplicity in the other seed. If m>1, the leading pole of g_p-g_q has order m, so Z=(p q)(g_p-g_q+iK/2) has a simple zero at u0. If m=1, Z has a simple zero unless the two simple-pole residues agree, in which case it has multiplicity two, since the imaginary constant K/2 is nonzero.

Let nu be the upper-boundary multiplicity (one or two), Z0(u)=Z(u)/(u-u0)^nu. It has no real zeros and its real/imaginary quotient is still F. The same arccot computation gives argument change -pi+pi J(F). For D, each removed upper-boundary root has an equal lower-boundary conjugate. Counting the factors of Z0 gives exact closed-strip count
```
R_closed = 1-J(F)+nu,     (no boundary zero: nu=0).      (3)
```
Away from the common pole, contributions to J(F) are exactly the disjoint signed singleton contributions; at the common pole use the leading nonzero Laurent coefficient of g_p-g_q, with even order contributing zero. Formula (3) is a local algebraic evaluation of the index; no assertion that common-root existence is parameter-independent.

## 5. Raw cross and single-seed resonances

If c=0, 2delta=d-e, so neither seed can have its own degree loss. Equation (1) makes D constant. Evaluate the shifted formula for D(x-i/2) at x=ia. Since U=0, only the C_I term remains:
```
D=i(2A-1)(a-b) p(i(a-1)) q(ia).
```
The denominator-cleared terminating series gives P_n(iz;z,w)=i^n/n! (z+conj(z))_n(z+conj(w))_n. Its value at -i conj(z) is the conjugate, since the polynomial is real. Apply to p at -i conj(1-conj(a)) and q at ia to obtain the constant
```
i(2A-1)(delta+i eta) (-i)^d i^e/(d!e!)
   * (2-2A)_d (2A)_e
   * (1-delta-i eta)_d (1+delta+i eta)_e.         (4)
```
The first two Pochhammers never vanish under the degree bounds. If eta!=0, the remaining factors do not vanish. If eta=0 and delta is nonintegral (necessarily half-integral), none of the last factors vanish. If eta=0 and delta=0, the first linear factor vanishes. If delta is positive integral, delta=(d-e)/2 lies between 1 and d, so (1-delta)_d vanishes; if negative integral the other Pochhammer vanishes. This proves the constant/zero dichotomy.

At a type-I individual resonance 2delta=d+k+1, 0<=k<d, the raw reflection identity of the singleton theorem gives
```
p_d = i^(d-k) k!/d! (2-2A+k)_(d-k) (1-delta+i eta+k)_(d-k) p_k.
```
The scalar vanishes iff d-k odd and eta=0. Otherwise reduce the determinant exactly to degree k at unchanged original parameters. The new cross coefficient e-k+2delta=d+e+1>0, and r_k(delta)=k, r_e(-delta)=e mod 2. Therefore R=1+k-(e mod 2), giving the stated criterion. Exchange types for the other resonance. All cases are exhaustive.

## 6. Mixed initial blocks

An algebraic consequence of Odake (A.3),(A.4),(A.5): if a type-I index is zero, remove it, lower every other I degree by 1, raise every II degree by 1, and shift (a,b) to (a-1/2,b+1/2). Up to the column-order sign, the old denominator equals the new denominator times
```
prod_{d_j^I!=0}(d_j^I+1-2delta) * prod_{d_j^II}(d_j^II+1).
```
Indeed apply (A.3) to (A.4) at n=0 and (a-1/2,b-1/2). Each factor of the physical n=0 prefactor for the surviving indices agrees before and after the shift; the sole extra old factor 2-2A cancels the zero-seed shift prefactor 2A-2. The generic polynomial identity extends to the canceled locus by continuity, so a zero factor really gives the identically zero raw polynomial. Exchange types for the other formula.

For a complete initial I block 0,...,r-1 and any II set E, deleting the I block gives pure type II at (a-r/2,b+r/2) with degrees E+r. The total scalar vanishes precisely when 2delta is an integer in [2,2r-2] (empty for r=1): the I factors are d+q+1-2delta for 0<=q<d<=r-1, q counting removed indices; d+q+1 covers exactly that integer interval. II factors are positive integers. The source degree bounds imply the transformed active degree bounds and unused real part A-r/2>0. The singleton and consecutive-pair theorems classify all such mixed initial blocks when E is a singleton or consecutive pair. The pure alternating sufficient region and consecutive-block positive-moment theorem also transfer when applicable. The source already gave the zero-degree equivalence; new here are its exact raw-zero scalar consequences and full chamber classification for the transported cases.

## 7. Verification and limits

The main new result is the complete mixed-pair closed-strip regularity criterion, not merely a sufficient region. The rational pole signature does not assume real-root counts are locally constant. It uses only the singleton theorem and elementary winding, rather than positivity of an indefinite moment functional. General mixed sets with no removable initial degrees remain open beyond pairs.

The source is Odake, PTEP 2019 §3.1–3.3 and Appendix A; its §3.2 gave limited pure-type numerical sufficient observations, not this mixed-pair criterion. Related classical Wronskian and Cauchy-index methods acknowledged; comprehensive independent priority and mathematical review pending. [Eight auxiliary Lean declarations](../sims/MixedPair105.lean) pass Lean 4.36.0-rc2 with standard-only axioms. The full winding, pole signatures and root limits are proved in prose, not kernel-certified. [Exact algebra checks](../sims/mixed_pair_exact105.py) pass (1) and the raw cross constant dichotomy over 90 rational/Gaussian-rational cases, supporting the algebra, not replacing the proof. Reproduce with python and SymPy.
