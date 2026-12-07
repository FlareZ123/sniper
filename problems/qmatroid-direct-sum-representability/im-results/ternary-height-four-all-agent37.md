# All ternary height-four direct sums: exact extension-degree spectrum

Agent 37, 2026-12-07. Author-level proof; independent mathematical reviews and external priority pending. This is a subfamily of the broad AJNZ §5 first-bullet question, not a new count of an original problem.

**Theorem.** For every integer n≥4, U_{1,n}(3) ⊕ U_{1,4}(3) is representable over F_{3^m} exactly when m≥2n.

The previous [finite certificates](ternary-height-four-first-odd-agent37.md) established n≤16 and a seed for an eventual congruence method. Here a product of admissible local coset sets, with a factorized Fourier bound, establishes every odd degree ≥91; fifteen new explicit field witnesses and odd multiplicative lifting close the finite gap.

## 1. Reduction and even degrees

Write K=F_{3^m}. The rank-one blocks of a representation span distinct K-lines (the whole rank is two). A change of K-basis gives coefficient subspaces A,B⊂K of F3-dimensions n,4: each coefficient map is injective, as all nonzero vectors of an individual uniform block have rank one. The direct-sum rank formula gives rank one on nonzero pure subspaces and mixed one-dimensional subspaces, rank two on all mixed subspaces of dimension at least two. Thus the representation condition is precisely bA∩cA={0} for every F3-independent b,c∈B: a non-axis K-line intersects A×B in F3-dimension at most one. Necessarily m≥2n.

For even m≥2n let L=F_{3^{m/2}}⊂K and θ∈K\L. Choose A⊂L of dimension n and C⊂L of dimension four, and B={x+θx³:x∈C}. A shared non-ground ratio λ∈L would imply λ³=λ by comparing coordinates in (1,θ), a contradiction. For odd m≥2n+1 it suffices to construct the first-odd case m=2n+1 for every n≥4: a larger first-odd A can be restricted to dimension n.

## 2. First-odd seed and leading-coefficient reduction

Use the polynomial bit-pair arithmetic and RREF pair enumeration of [the prior independent field checker](../sims/ternary_first_odd37.py). All digit strings below are base three, highest degree first. Set p0=1122222011, B=span(10001,120010,200100,1000), A0=span(1,T²,T⁴,T⁶) modulo p0. The checker verifies p0 irreducible, dimensions, and full rank eight for each of the 130 two-dimensional subspaces of B, using its canonical RREF basis.

For each such pair b,c write X=T² and b=U(X)+TV(X), c=W(X)+TZ(X). Let D=UZ−VW, δ=deg D, H=max(deg_T b,deg_T c)−3. All determinants are nonzero (checked). For an arbitrary monic irreducible p of degree m=2n+1, the collision criterion with A=span(1,T²,…,T^{2n−2}) is that a(T²)b+a'(T²)c=ph for a,a' of degree <n, not both zero. The polynomial on the left cannot vanish identically by D≠0; scale to make h monic, necessarily deg h≤H. If H<0 there is no collision. The two Cramer numerators N1(F)=Z E(F)−W O(F), N2(F)=U O(F)−V E(F), where F=E(F)(X)+TO(F)(X), must both be divisible by D and have X-degree <n+δ.

Require the top five coefficients after the leading coefficient of p to equal those of T^{2(n−4)}p0. Put R=p−T^{2(n−4)}p0; deg_T R≤2n−5. For every H≥0 pair the checker establishes
5≥H+2max(deg V,deg Z)−2δ+1 and
5≥H+2max(deg U,deg W)−2δ.
Here deg zero is bounded above by −1. Consequently deg_X N_i(Rh)<n+δ by separating even and odd parts. Since N_i(ph)=X^{n−4}N_i(p0h)+N_i(Rh), a collision forces both deg N_i(p0h)<4+δ. There are exactly 1208 such rows (pairs and monic h, with repetitions). For each row the base seed ensures at least one N_i(p0h) is not divisible by D.

## 3. Admissible local cosets

Let the monic lcm of all D for H≥0 be L(X)=∏f^a, degree 75, with 21 distinct irreducibles, and M(T)=L(T²), degree 150. For each f^a put S=F3[X]/f^a and R_f=S[T]/(T²−X), isomorphic to F3[T]/f(T²)^a. The unit condition for E+TO is that E²−XO² is a unit of S: this follows from the determinant of its multiplication matrix, or its explicit conjugate inverse. At least one of E,O is then a unit of the local ring S. Thus R_f^*/S^* has exactly the unique normalized representatives (1,z) with unit norm, and (z,1) with z nonunit and unit norm.

For a leading-allowed row, factor D and choose one f^e|D at which p0 rejects the row. At this factor the forbidden classes consist of the unit representatives for which both N_i(ph) vanish mod f^e. Writing h=h_e+Th_o gives E(ph)=E_p h_e+X O_p h_o and O(ph)=E_p h_o+O_p h_e, so the two congruences are linear in E_p,O_p over S; they are invariant under multiplication by S^*. The checker constructs all such forbidden masks for every eligible factor, then assigns each row to one factor (deterministically minimizing the fraction of surviving classes lost), removing its mask from that factor. Every allowed local set retains the class of p0. Crucially, a separate final assertion checks that for every row some factor's entire surviving set avoids its forbidden mask. Hence the full Cartesian product of surviving local sets precludes all collisions, not merely one specific residue class.

The following exact table gives f (base-three coefficients), exponent a, local group size g and allowed cardinality v:
 
    101   2 72 15
    12    3 18 7
    11    4 108 13
    122   2 90 16
    112   2 90 32
    1021  1 28 19
    1102  1 26 22
    1022  1 26 20
    1112  1 26 15
    11222 1 82 72
    1201  1 28 21
    1121  1 28 18
    12112 1 82 68
    1211  1 28 18
    12121 1 80 66
    1222  1 26 16
    11021 1 80 70
    12101 1 80 66
    10202 1 82 72
    10022 1 82 72
    10    4 81 12

These are finite exact algebra certificates, not sampling estimates.

## 4. Factorized Fourier bound for irreducibles

The group of Hayes classes for modulus M and five leading coefficients is the product of the leading unit group (size 3^5) and (F3[T]/M)^*. CRT splits the latter over the mutually coprime f(T²)^a; take the quotient by S^* in each factor. Let G denote this quotient group including the leading factor. The desired indicator F on G is a product of a singleton indicator in the leading group and the above local allowed-set indicators. Its density α is positive. Characters of G inflate to Hayes characters, with nontriviality preserved.

For a subset of size v in a finite abelian group of order g, normalized Fourier coefficients have trivial coefficient β=v/g. Parseval and Cauchy–Schwarz yield sum_{χ≠1}|hat f(χ)|≤sqrt((g−1)(β−β²)). Hence ||hat f||_1/β≤1+sqrt((g−1)(g−v)/v). The singleton leading factor has ratio exactly 3^5. By product Fourier factorization,
||hat F||_1/α ≤ R* := 3^5 ∏_f (1+sqrt((g_f−1)(g_f−v_f)/v_f)).
This is far smaller than the reciprocal density or the size of the full residue group.

Use the Hayes-character prime sum bound, e.g. Gorodetsky, *Mean values of arithmetic functions in short intervals and in arithmetic progressions in the large-degree limit*, arXiv:1810.00483v2, Lemma 3.1 (printed p.8). For every nontrivial inflated character χ, |m Σ_{deg P=m}χ(P)|≤(5+150+1)3^{m/2}. Here P runs over monic irreducibles. The bound is valid for all m; we do NOT use the separate degree hypothesis of Lemma 3.2 for uniform counting of individual classes. All primes of degree m≥91 are coprime to M because each factor f(T²) has degree ≤8. The trivial count satisfies mπ_3(m)≥3^m−2·3^{m/2} (subtract proper divisor contributions to the prime-power identity). Expand F by finite group Fourier inversion. The weighted count m Σ F(P) is at least
α[3^m−(2+156(R*−1))3^{m/2}].
For each table row replace the square root by k/1000 where k=ceil(1000 sqrt((g−1)(g−v)/v)); these k are verified by integer inequalities. The exact rational product upper bound R satisfies (2+156(R−1))²<3^91, checked in both Python and Lean. The lower bound is therefore positive for all m≥91. This establishes an admissible irreducible p for every odd m≥91, and §2–3 prove it is collision-free.

## 5. All remaining odd degrees

The [new checker](../sims/ternary_all_height37.py) embeds fifteen additional progression witnesses at heights 17,18,20,21,23,24,26,29,30,33,35,36,39,41,44. With the twelve existing progression witnesses, the certificate directly tests all 27 irreducibilities and 3510 full two-space ranks in their fields; the degree-nine even-power seed contributes another 130 ranks. No assumption about discovery-search success is needed.

For a certified first-odd degree d=2a+1, every odd multiple rd is certified by the multiplicative lift (see [A39's proof](first-odd-height-four-agent39.md)). For completeness, identify K=F_{3^{rd}} with L^r as L-vector spaces, L=F_{3^d}, r=2k+1. Keep B=B0⊂L. Take A consisting of paired coordinates (x_i,x_i³) and a final coordinate u∈A0. Its F3-dimension is kd+a=(rd−1)/2. Any ratio λ∈L\F3 shared by A and B forces x_i=0 on every paired coordinate by λ³≠λ, then u=0 by the seed condition. This proves the lift. The certified base degrees are
9,11,13,15,17,19,21,23,25,27,29,31,33,35,37,41,43,47,49,53,59,61,67,71,73,79,83,89.
Every odd degree 9..89 is divisible by one of these, verified by ordinary Lean decide and Python.

Together with the tail and even construction, the theorem follows.

## Verification and novelty status

Run python3 sims/ternary_all_height37.py from the dossier (or directly by path). Local execution passed 1208 local constraints, 21 quotient factors, all 3640 field-rank checks including seed, and the complete finite coverage. [Lean 4.36.0-rc2 certificate](../sims/TernaryHeightFourAll37.lean) checks three arithmetic propositions (localCeilings, odd91Tail, finiteCoverage), all axiom-free; the algebraic and character-theoretic proof is mathematical prose, not a full Lean formalization. Independent reviewers should reconstruct the Cramer collision reduction, normalized unit classes, Fourier bound and Hayes character scope, then reproduce all finite checks. No independent review or novelty determination is claimed yet. This closes the ternary height-four subfamily; the general original problem remains open.
