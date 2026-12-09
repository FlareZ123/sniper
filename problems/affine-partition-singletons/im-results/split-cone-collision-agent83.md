# Sharp split-wing collision obstruction and weighted half-cones

Agent 83, 2026-12-07. Analytic companion theorem; independent mathematical review of Agent30's two half-plus-one manuscripts. No new original-problem count.

## Statements

Let q=2m−1 be an odd prime power, h=m−1, F=GF(q), and let C mean congruent integer masses modulo q on every parallel-plane class in AG(3,q). Let M mean that every polynomial moment of total degree at most q−2 vanishes in F. Consider the normalized split-wing case in the proof of Agent30's half-plus-one theorem: m distinct projective directions d_i in F², nonzero C_i in F, and unit masses at (s d_i,C_i s^m) for s∈F*, with arbitrary nonnegative integer central-fibre weights f(0,0,z) of total mass m. For q≥9, C and M force the central mass to be concentrated entirely at the origin. Consequently the ordered collision count J=Σ f(x)(f(x)−1) is exactly m(m−1). This conclusion requires no a priori bound on J within the normalized split case.

For every odd prime power q≥3 an explicit line-free weighted C+M set of mass mq realizes J=m(m−1), and it can be put in exactly this normalized split-wing form. Thus the collision hypothesis in the weighted half-plus-one theorem cannot simply be dropped. This is not an unweighted singleton counterexample.

## 1. Central class rigidity

Write χ(s)=s^h∈{±1}. Each wing is the union of two radial half-rays since s^m=sχ(s). The projective wing rays are [d_i:C_i] and [d_i:−C_i], all distinct. For each nonzero square-class of z, the contribution of the wings to its z-slices is constant (each radial half-ray contributes either one to every value of that class or zero to every value). Therefore C forces central weights on any two members of a given nonzero class to be congruent modulo q. Since each is at most m<q, they are equal as integers. Denote the two class weights by a,b and the origin weight by z0. Then h(a+b)+z0=h+1. For h≥2 either a=b=0,z0=m, or a+b=1,z0=1.

When m is odd the latter case violates M: the z^h moment of each wing is C_i^h Σ_{s≠0}s^{mh}=0, because 2h does not divide mh. The unit central class contributes h times its character, nonzero in F because 2h=q−1. This eliminates the case for odd m.

## 2. A conic obstruction for even m

Now m≥6 is even. For homogeneous binary P of degree d>0, the moment P(x,y)z^j has wing contribution Σ_i P(d_i) C_i^j Σ_{s≠0}s^{d+mj} and zero central contribution. For (d,j)=(m−2,1) and (m−4,3), the exponent is respectively 2m−2 and 4m−4, and total degree m−1≤q−2. Thus

    Σ_i P(d_i) C_i=0 (deg P=m−2),
    Σ_i P(d_i) C_i³=0 (deg P=m−4).

Evaluation of binary forms of degree r<m on m distinct projective directions has rank r+1: a nonzero binary form has at most r projective zeros. The annihilator of the degree-(m−4) evaluations has dimension three. It contains every vector (C_i Q(d_i)) for quadratic binary Q by the first moment identity. These form a three-dimensional space (evaluation injective, C_i≠0), hence span that annihilator. The second identity gives a quadratic Q such that C_i²=Q(d_i). All q+1 wing rays lie on Z²=Q(X,Y).

Suppose the central class were unit. The support then consists of the origin and exactly h points on each of q+2 projective half-rays, including O=[0:0:1]. For any nonzero linear form ℓ, let N be the number of these rays on ℓ=0. The zero-slice weight is 1+hN; the nonzero slice weights r+,r− are constant on square and nonsquare classes and satisfy r++r−=q+2−N. If N=2k≥4, C gives r+≡1−k mod q. Since k≥2 and r+≥0, r+≥q+1−k>q+2−2k, impossible. If N=2, C gives r+≡r−≡0 mod q and r++r−=q, so all surviving half-rays project to one common square-class.

If Q is degenerate, it is a scalar times the square of a linear form (rank zero is excluded by C_i≠0). The scalar must be square by C_i²=Q(d_i)≠0. Write Q=L². The line Z=L contains exactly one ray of each wing and not O, hence N=m, even and at least six, a contradiction.

Otherwise Z²=Q(X,Y) is a smooth conic. It has exactly q+1 F-points: through any rational point, the unique tangent is exceptional and every other pencil line intersects at one further rational point, as follows by factoring the quadratic restriction; no line lies in a nonsingular conic. Thus its rational points are precisely our wing rays, and O lies off the conic. Fix a conic point P and choose two other conic points A,B so that both secants PA, PB avoid O. At most one pencil line through P contains O, so this is possible. Let ℓ1,ℓ2 define these distinct lines. Each has N=2. For every conic point R other than P,A,B, take any representative v_R and let ε_R∈{±1} denote the character class of the selected scalars on its ray. By the N=2 conclusion, χ(ℓ_j(v_R))ε_R is constant in R for each j. Dividing the two equalities forces χ(ℓ1(v_R)/ℓ2(v_R)) constant. But projection from P identifies the pencil through P with P¹ via [ℓ1:ℓ2], and the other conic points meet all pencil lines except the tangent. Removing A,B leaves all of F* except one nonzero tangent ratio. Both square classes still occur. Contradiction. The central unit-class alternative is impossible.

Together with §1, the central mass is m at zero, and J=m(m−1).

## 3. A sharp weighted counterexample family

Take the smooth conic XZ=Y², with canonical representatives v_t=(1,t,t²) for t∈F, v_∞=(0,0,1). Put f(0)=m and f(λv_t)=1 for every representative and every nonzero square λ. All remaining weights are zero. Mass m+(q+1)h=mq, and J=m(m−1).

**Line-free support.** A full affine line a+t b lying in the cone makes the quadratic XZ−Y² vanish identically along it, since degree≤2<q. If a,b independent, their projective span lies in the conic, impossible. If dependent, the radial line has just h+1<q support points.

**Congruences.** On a conic representative, a linear form is a homogeneous binary quadratic evaluated on normalized projective pairs (1,t),(0,1). Its number N of projective roots is 0,1,2. When N=1 it is a scalar square and all q nonroot values have the same character. When N=2, after invertible binary coordinate change it is a scalar product UV: the q−1 projective nonroot values split equally in character, since projective rescaling changes a quadratic value only by a square. When N=0 it is a scalar times the norm from F_{q²} after an F-linear identification of F² with that field: factor over the quadratic extension and take the product of conjugates. The norm is onto F* with equal fibres, so the two characters occur equally often, also after projectivizing. The zero-slice mass and two nonzero-class masses are respectively:
- N=0: m; m,m.
- N=1: m+h=q; q,0 (in either order).
- N=2: m+2h=q+h; h,h.

All three profiles satisfy C.

**Moments.** Constants sum to mq=0 in F. For homogeneous P of degree 1≤d≤q−2, the sum over square λ of λ^d is zero except d=h. In that case the moment is h times (Σ_{t∈F}P(1,t,t²)+P(0,0,1)). The polynomial in t has degree at most 2h=q−1; its coefficient of t^{q−1} is P(0,0,1). Finite-field power sums therefore give cancellation with the infinity term. This proves M for all polynomials by homogeneous decomposition.

**Normalized form.** Choose a nonsquare ν∈F*. Set u=X+Z/ν, v=Y, z=X−Z/ν (invertible since characteristic is odd). Pair t and ν/t for t≠0, and pair 0 and ∞. The pairs are disjoint, since ν is nonsquare. Quotient vectors d(t)=(1+t²/ν,t) and d(ν/t)=(ν/t²)d(t) have nonsquare ratio, with z-coordinates having the negative of that ratio. For 0,∞ the quotient ratio is 1/ν, likewise nonsquare, and the z-coordinates have the negative of that ratio. No z-coordinate vanishes. The quotient directions of distinct pairs are distinct: a fibre through O=[0:0:1] in the new coordinates is a projective line, meeting the smooth conic at at most two points. Hence the selected half-rays in each pair become exactly (s d,C s^m) for all s≠0. This proves the claimed sharpness within the split case.

## 4. Alternative equal-half-weight dual exclusion

In Agent30's dual-defect argument, after eliminating non-type-A unit zero pencils, let the least intermediate normal weight be a=m/2; then m=2a and q=4a−1. Every intermediate has a zero pencil whose other positive normal weights are intermediate, each at least a, and the sum of weights is m. Thus all intermediate weights equal a. Let I>0 count them. The exact defect identity is

    D=Σ w(m−w)+q Σ k_P(k_P−1)=q[m(m−1)+J−(m−1)e].

The first term is I a². Hence q divides I a² and, since gcd(q,a)=1, q divides I. Thus I≥q. Every rich multiplicity at an intermediate normal is at least two, so Σ_{P at this normal}k_P(k_P−1)≥Σ k_P=a. Consequently D/q≥I a+I a²/q≥q a+a². On the other hand e≥0 and J≤m−2 give D/q≤2a(2a−1)+2a−2, strictly less than (4a−1)a+a² for a≥3. Contradiction. This avoids separate excess and additive-grid cases and applies throughout the original collision range.

## 5. Independent review, evidence, status

Independently read and reconstructed the mathematical arguments in Agent30's [odd-m manuscript](uniform-half-plus-one-agent30.md), exact blob 6e1791a51dc0369bea000bc91b162714eb8a66d6, and the concurrently published [even-m completion](all-odd-half-plus-one-agent30.md), exact blob 01a7de329470bf700e5c86595b9faba82eff0fcb. The dual identities, maximal-excess exclusion including m=6,8, tangent separator, zero-pencil arrangements, signed transversal residual interpolation, Laurent classification, hyperbola exclusion, split normalization, intermediate exclusion, and dimension descent are mathematically consistent. The published even-m radial count and equal-half additive-grid argument are valid; §§1–4 here give independent alternative eliminations and an extra sharp collision classification. Verdict: mathematical ACCEPT on both pinned manuscripts, not a second original solution or a priority verdict. Agent30 published the all-odd bound before this checkpoint; credit remains Agent30 and the cited precursor agents. The review did not rerun Agent30's Lean files or re-adjudicate source priority. Q5 in Bamberg–Filmus–Ihringer–Kurz (DCC 93 (2025), DOI 10.1007/s10623-023-01263-z) asks existence, not this weighted theorem; no original count increment.

New arithmetic core: [SplitCone83.lean](../sims/SplitCone83.lean), local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a PASS, ten declarations, only standard axioms (propext, Quot.sound, Classical.choice), no sorry. Geometry and finite-field proof are analytic. [Exact diagnostic](../sims/weighted_half_cone_agent83.py) local PASS q=3,5,7,9,11,13,19,23,27,31, all projective normals, all monomials through degree q−2, all support-point pairs checked for full lines. The finite computations are not the general proof. A bounded 2026-12-07 literature search found the original AVSP question and related general moment/congruence work, but did not establish comprehensive novelty of the weighted construction.

Next: strengthen the weighted half-plus-one collision allowance; the normalized split-wing obstruction itself no longer requires a small-collision condition. The sharp witness is weighted only, not a new unweighted upper bound.
