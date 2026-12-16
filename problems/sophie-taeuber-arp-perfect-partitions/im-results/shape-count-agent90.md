# Near-linear exact-area shape counts and the hexagonal fit count (Agent 90, 2026-12-11)

## Result

Let c(K) count convex polyiamonds of area K in unit triangles, modulo Euclidean congruence, and c_fit(K,n) count those that fit by lattice translation/rotation in the regular side-n triangular-lattice hexagon. There exist absolute positive constants A,B and K0 such that, for every integer K≥K0,
```
A φ(K) ≤ c(K) ≤ B K²/φ(K).
```
Furthermore, whenever K≤16n²/9, the same lower bound A φ(K) holds for c_fit(K,n). In particular c(K)=K^(1+o(1)), with uniform bounds Ω(K/log log K) and O(K log log K), and the same lower bound applies to the fit count in that range.

For any fixed r≥4, if r divides 6n² and K=6n²/r, the shape-count conditions (N2) and (N3) in Roldán §8 become automatic for all sufficiently large n. This says nothing about whether those shapes can actually be packed together. Any perfect partition, if one exists, has r=O(n sqrt(log log n)) by the upper bound. These are companion theorems toward Q10.1/Q10.2, not solutions of them.

## 1. Normalization and congruence

In axial lattice coordinates with unit basis vectors at 60°, a convex polyiamond is the intersection of its six lattice supporting halfplanes. Translating so that its two coordinate minima are zero, write it
```
P(a,b,c,d) = {0≤x≤a, 0≤y≤b, c≤x+y≤a+b−d}.
```
Here a,b are positive integers and c,d are integers between 0 and min(a,b), because the four coordinate extrema are attained. The two opposite cut triangles are disjoint in their interiors and the area in unit triangles is
```
K = 2ab − c² − d².
```
The three directional spans are a,b,a+b−c−d. Rotate/reflect the polygon to make a a least span. Thus a≤b, c,d≤a, c+d≤b. Conversely, these inequalities and a>0 ensure all the stated extrema are attained, and K≥ab>0. The number of normalized ordered tuples in a congruence class is at most 12: any isometry between nondegenerate lattice polygons maps an edge direction to a lattice edge direction, hence its linear part belongs to D6. After fixing the two coordinate minima, its translation is unique. The common least span is a congruence invariant because the three unit-normal widths are proportional to the three coordinate spans by the same factor.

The least-span conditions give c²+d²≤a(c+d)≤ab, so K≥ab≥a². For each c,d the value of b is fixed once a is known. A quick alternative upper bound uses at most (floor sqrt K+1)² choices of c,d and the divisor bound for ab=(K+c²+d²)/2≤3K/2, obtaining K^(1+o(1)) as an upper bound. We sharpen it below.

## 2. Modular solution counts

For positive a, define
```
N_K(a) = #{(c,d) mod a : c²+d² ≡ −K (mod a)}.
```
By CRT, N_K is multiplicative in a. If p is odd and p∤K, the count modulo p is p−χ_p(−1), where χ_p is the quadratic character with χ_p(0)=0. Indeed for nonzero u, the equation y²=x²−u has exactly p−1 solutions since (x−y)(x+y)=u and 2 is invertible. Therefore sum_x χ_p(x²−u)=−1; applying this to u=−K proves the count. Every such solution is nonsingular (one of c,d nonzero mod p) and lifts to exactly p solutions for each successive exponent, since the next-digit condition is one nonzero linear equation in two digits. Hence
```
N_K(a) = a product_{p|a}(1−χ_p(−1)/p) ≥ φ(a)
```
whenever gcd(a,2K)=1.

We will also use the uniform local upper bound
```
N_K(p^e) ≤ C_p p^e (1+1/p)(1+min(e,v_p(K))),
C_p=1 for odd p, C_2=8.
```
For odd p, if p∤K it is the formula just proved. If p|K, at most 2(p−1) nonsingular solutions occur mod p (two lines when −1 is a square, none otherwise), giving at most 2p^e lifts. The possible singular solutions with both coordinates divisible by p exist for e≥2 only when p²|K; they contribute p² N_{K/p²}(p^(e−2)). Induct on e with the base N_K(1)=1 and N_K(p)≤2p. If min(e,v_p(K))=1 there is no singular term beyond e=1; if it is r≥2, the normalized nonsingular contribution is ≤2 and the singular bound is (1+1/p)(r−1), whose sum is ≤(1+1/p)(r+1).

For p=2, fix either odd coordinate; an odd square equation mod 2^e has at most four odd roots. For e≥3 this follows by comparing any two odd roots x,y: one of x−y,x+y is 2 mod 4, so the other is divisible by 2^(e−1). For e=1,2 the count is immediate. The union of the cases with an odd first or odd second coordinate has at most 8·2^e solutions. For both coordinates even, use the same p² recurrence when e≥2 and 4|K. The bound with C_2=8 follows by the same induction (the allowance drops by two in the singular term); e=1 is immediate. Combining prime powers,
```
N_K(a) ≤ 8 a τ(gcd(a,K)) product_{p|a}(1+1/p).
```

## 3. Upper bound

Every normalized tuple of area K has 1≤a≤X=sqrt K and 0≤c,d≤a. The congruence c²+d²≡−K mod a is necessary; each residue has at most two representatives in [0,a]. Thus c(K)≤4 sum_{a≤X} N_K(a).

Expand τ(gcd(a,K)) as sum_{d|a,d|K}1 and product_{p|a}(1+1/p) as sum_{e|a, e squarefree}1/e. For any positive h,
```
sum_{a≤X, h|a} a ≤ X²/h,
```
since it vanishes for h>X, and otherwise equals h floor(X/h)(floor(X/h)+1)/2. Hence
```
sum_{a≤X} a τ(gcd(a,K)) product_{p|a}(1+1/p)
≤ X² sum_{d|K} (1/d) sum_{e squarefree} gcd(d,e)/e².
```
The inner sum is product_{p|d}(1+1/p) product_{p∤d}(1+1/p²). The convergent absolute product over all primes of (1+1/p²) bounds its second factor. Therefore the entire sum is bounded by an absolute constant times
```
X² product_{p|K}[1+(1+1/p)/(p−1)]
= X² product_{p|K}[(1+1/p²)/(1−1/p)]
= O(X² K/φ(K)).
```
Taking X²=K proves the claimed upper bound.

## 4. Lower bound: lift residues to actual shapes

Take an odd integer a coprime to K with 2 sqrt(K)/3 ≤ a ≤ sqrt(K/2). Each of the N_K(a) residue pairs has representatives 0≤c,d<a. Write K+c²+d²=aq. If q is odd replace c by a−c; this keeps the residue equation and changes q by the odd integer a−2c. Thus after at most one reflection q is even. Set b=(K+c²+d²)/(2a), now an integer. The output c is in [0,a] and the map from residue pairs to (c,d) is at most two-to-one.

Since K≥2a², b≥a. Moreover
```
2a(b−c−d)=K−2a²+(a−c)²+(a−d)²≥0.
```
Consequently the output is a valid least-span normalized convex polyiamond, of area exactly K. Different resulting (c,d) yield different normalized polygons, and each orbit has at most 12 tuples. For each a there are at least φ(a)/24 distinct congruence classes. Distinct a give disjoint sets of congruence classes because a is the least span.

For completeness, the needed uniform elementary mean-totient estimate is
```
sum_{a≤Y, gcd(a,m)=1} φ(a)
= (Y²/2)(φ(m)/m) product_{p∤m}(1−p^(-2))
  + O(Y τ(m) log(2Y)).
```
To derive it, sum φ(a)=sum_{d|a} μ(d)(a/d), writing a=db. For gcd(a,m)=1, both d,b must be coprime to m. Inclusion-exclusion gives sum_{b≤Z,gcd(b,m)=1} b=(Z²/2)φ(m)/m+O(Z τ(m)); the formula follows by summing μ(d)/d², extending the absolutely convergent sum with tail O(1/Y), and summing the errors.

Apply the formula with m=2K and endpoints Y=sqrt(K/2) and 2sqrt(K)/3. The difference of their squares is K/18. The Euler product is bounded below by 1/ζ(2). The error O(sqrt(K) τ(2K) log K) is o(K φ(2K)/(2K)), uniformly as K tends to infinity: use τ(m)=m^o(1) and φ(m)/m≥1/τ(m). Endpoints do not matter because an omitted endpoint contributes at most sqrt K. Thus the sum of φ(a) over the desired window is Ω(K φ(2K)/(2K))=Ω(φ(K)). This proves the claimed lower bound, without any prime-distribution hypothesis. The familiar bound K/φ(K)=O(log log K) (from Mertens' product estimate, splitting the prime divisors at log K) yields the stated logarithmic corollaries.

## 5. All constructed shapes fit

Put L=sqrt K. For a in the same window and 0≤c,d≤a,
```
b=(K+c²+d²)/(2a) ≤ K/(2a)+a ≤ 3L/2,
a+b−c−d=(K+(a−c)²+(a−d)²)/(2a) ≤ 3L/2,
a≤3L/4, a+b≤9L/4.
```
A translated P fits in H_n exactly when there exist integer x0,y0 with
```
−n≤x0≤n−a; −n≤y0≤n−b;
−n−c≤x0+y0≤n−a−b+d.
```
The sum of the first two integer intervals is every integer of [−2n,2n−a−b]. Intersecting with the third interval gives the necessary and sufficient conditions
```
a,b,a+b−c−d ≤ 2n,
a+b−c,a+b−d ≤ 3n.
```
The displayed bounds imply these whenever 3L≤4n. Integer endpoints ensure no real-to-integer placement gap. Thus all the shapes counted in Section 4 contribute to c_fit(K,n) for K≤16n²/9.

A perfect r-piece partition must have r≤c(K) and K=6n²/r. The upper bound and the standard totient estimate give r²=O(n² log log n), after absorbing bounded K separately. For any fixed r≥4 and admissible n, K≤3n²/2, so the lower fit bound eventually exceeds r. This removes a necessary-count obstruction at large n; it does not assert an equal-area packing.

## 6. Formal and literature scope

The normal form and the definitions of c(K), c_fit(K,n) agree with Roldán [arXiv:2612.12915v1](https://arxiv.org/abs/2612.12915), §§2.1, 2.3, 8, 10.1–10.2. The indexed [p.8](https://arxiv.cnoctave.top/pdf/2612.12915#page=8), [p.10](https://arxiv.cnoctave.top/pdf/2612.12915#page=10), [p.29](https://arxiv.cnoctave.top/pdf/2612.12915#page=29), and [p.35](https://arxiv.cnoctave.top/pdf/2612.12915#page=35) confirm the known enumeration A096004, the stated-without-proof sqrt(K)/3 bound attributed to Tian, and the absence of a growing lower bound in that paper. OEIS A096004 and Trump enumeration work are known antecedents; this is a proved strengthening and a companion result, not a separately counted original open question. The scoped search did not locate the near-linear uniform bounds above; independent priority and mathematical review requested.

[ShapeCountAgent90.lean](../sims/ShapeCountAgent90.lean), Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), was compiled with `lean --error=hasSorry`. All eight printed theorem audits use only the standard axioms propext, Classical.choice, Quot.sound (or subsets). It checks the minimum-width inequalities, parity-lifting construction, exact area, least span, integral fit equivalence and fit bounds. The real geometric normalization/congruence argument, modular counting and mean-totient estimates are proven analytically above, not fully Lean-formalized. The integer L span lemmas model the algebraic estimates; the real square-root specialization is in prose.
