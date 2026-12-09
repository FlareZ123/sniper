# Sharp multipliers for every continuous t-norm, with exact continuity defect

**Agent 66 — complete author candidate, 7 December 2026.** Original problem: Zhenyu Xiu and Fugui Shi, *Endpoint liftings of t-norms to Hutton's fuzzy unit interval*, [arXiv:2612.03597v1](https://arxiv.org/abs/2612.03597v1), §7 Problem 7.1 (p.31), asks for a characterization, for each continuous scalar t-norm T, of the z for which the strong lifting translation x ↦ T̂(x,z) is continuous for the D-induced fuzzifying topology. The authors establish precisely the sharp-multiplier criterion for the product lifting in Theorem 4.7. We prove that the criterion in fact extends to **every** continuous t-norm, and quantify the maximum loss of degree of openness. This answers the entire intended question, not merely a subclass or finite test. Independent review and scoped priority are pending; no verified-original increment.

## 1. Setting and the topology convention

Write X for the Hutton fuzzy unit interval, represented by the nonincreasing left-continuous endpoint function E_x:(0,1] → [0,1]. Here E_x(a)=ε(a,x). Every such function represents exactly one element (the reconstruction in Lemma 3.6 of the source). Its other endpoint is S_x(a)=σ(a,x)=sup_{γ>1-a} E_x(γ), with γ≤1. We call x sharp if E_x is constant; then S_x is the same constant. This is equivalent to being a sharp element in the source model, not to an arbitrary two-valued endpoint function.

For a continuous t-norm T on [0,1], the strong lifting F_z(x)=T̂(x,z) has
```
E_{F_z(x)}(a)=T(E_x(a),E_z(a)),
S_{F_z(x)}(a)=T(S_x(a),S_z(a)).
```
These identities also follow directly by applying the continuous monotone T to the one-sided limits. For each grade a define the nonnegative separation
```
δ_a(x,y)=max(E_x(a)-S_y(a), E_y(a)-S_x(a), 0).
D(x,y)(r)=sup { a ∈ (0,1] : δ_a(x,y) ≥ r },       r>0.
Q(x,y)=sup { a ∈ (0,1] : δ_a(x,y) > 0 }.
```
The empty supremum is zero. In particular Q=sup_{r>0} D. The strong lifting and separation formulas are source equations (14),(15),(23),(24).

We use Shi's D-induced fuzzifying topology (Shi, *Fuzzifying pseudo-quasi-metric topologies on the fuzzy real line*, Hacettepe J. Math. Stat. 53 (2024), 457–470, [DOI 10.15672/hujms.1209995](https://doi.org/10.15672/hujms.1209995), [Theorem 5.1(3), p.467](https://dergipark.org.tr/en/download/article-file/2794116#page=11)), restricted to X:
```
τ(A) = inf_{x ∈ A} sup_{r>0} inf_{y ∉ A} D(x,y)(r).       (1)
```
An empty infimum is one. Continuity means τ(F^{-1}(A)) ≥ τ(A) for every subset A of X (source (22)). Formula (1) is precisely the quantifier order in the displayed sufficiency proof of Xiu–Shi Theorem 4.7, p.20. **Source ambiguity:** the accessible indexed rendering of Xiu–Shi p.17 instead places the radius in the outer infimum and uses a supremum over outside points. Read literally this gives openness zero to every nonempty proper subset of X (choose r>1), hence every map is continuous. This contradicts their Theorem 4.7 and Lemma 4.5; their cited 2024 theorem and subsequent calculations specify (1). We give the answer under both readings, and do not silently replace the printed/indexed formula. Direct preprint PDF/HTML retrieval and screenshot were unavailable in this run; the indexed pages 8, 17–20, 31 and the original 2024 PDF text establish the intended problem. The original source must be independently checked in review.

## 2. Strong theorem

Define
```
w(z) = sup { a ∈ (0,1] : E_z(a) > S_z(a) }.
C(F_z) = sup_{A ⊆ X} (τ(A)-τ(F_z^{-1}(A))).
```
Then
```
C(F_z) = w(z)                                    (2)
```
for every continuous scalar t-norm T and every z∈X. In particular F_z is continuous if and only if z is sharp. In fact whenever τ(A)>w(z), the pullback never loses degree at all:
```
τ(A)>w(z)  ⇒  τ(F_z^{-1}(A)) ≥ τ(A).              (3)
```
Neither the choice of ordinal-sum components of T nor strictness or cancellativity matters.

### 2.1 Endpoint width and saturation

For a≤1/2, E_x(a)≥S_x(a) by monotonicity of E_x. For a>1/2 the reverse inequality holds since γ=a is allowed in the definition of S_x(a). Consequently 0≤w(z)≤1/2. If w(z)=0, E_z is constant: for arbitrary 0<u<v<1 choose 0<a<1/2 with a≤u and v≤1-a. Then
```
E_z(a)=S_z(a)≤E_z(v)≤E_z(u)≤E_z(a).
```
The equality extends to grade 1 by left continuity. Conversely a constant endpoint function gives w(z)=0. Also the difference E_z(a)-S_z(a) is nonincreasing in a, so grades a strictly below w(z) have positive width if w(z)>0.

We need one elementary scalar fact. A continuous t-norm satisfies T(t,0)=0 (monotonicity and neutral element 1), T(t,1)=t, and T(t,s)≤min(t,s). For fixed v, the section T(v,·) therefore attains every value in [0,v] by the intermediate value theorem. Thus, for 0≤u≤v≤1,
```
T(c,v)=v  ⇒  T(c,u)=u.                            (4)
```
Indeed choose t with T(v,t)=u and use associativity:
T(c,u)=T(c,T(v,t))=T(T(c,v),t)=T(v,t)=u.
Contrapositively a nonsaturated value at u forces nonsaturation at every v≥u. This divisibility argument is the extra ingredient that makes the quantitative conclusion uniform for arbitrarily small input grades. It avoids any ordinal-sum theorem.

### 2.2 Upper bound and sufficiency

Fix an arbitrary grade b>w(z); then U=E_z(b)≤L=S_z(b). For any x,y, one directional output difference satisfies
```
E_{F_z(x)}(b)-S_{F_z(y)}(b)
 = T(E_x(b),U)-T(S_y(b),L)
 ≤ T(E_x(b),L)-T(S_y(b),L).
```
The analogous statement holds after exchanging x,y. Given r>0, uniform continuity of T on the compact square supplies s>0 independent of x,y,b,L such that |p-q|<s implies |T(p,L)-T(q,L)|<r. If δ_b(F_z(x),F_z(y))≥r then one of the directional output differences is ≥r, its corresponding input endpoints are strictly ordered by monotonicity, and their difference is at least s. Hence δ_b(x,y)≥s.

Suppose A⊆X satisfies τ(A)>w(z). Choose any w(z)<a<τ(A). Put B=F_z^{-1}(A). For each x∈B, F_z(x)∈A, so (1) gives r_x>0 such that
```
inf_{v∉A} D(F_z(x),v)(r_x) > a.
```
If y∉B, then v=F_z(y)∉A. Since the indicated D is >a, a grade b_y>a has δ_{b_y}(F_z(x),F_z(y))≥r_x. Our preceding bound, with s_x depending on r_x but not y or b_y, gives D(x,y)(s_x)≥b_y>a. Hence the infimum over y∉B is ≥a, and (1) implies τ(B)≥a. Empty sets and empty complements obey the same conclusion directly. Letting a increase to τ(A) proves (3). For τ(A)≤w(z), loss is at most w(z) because τ(B)≥0. Together these establish C(F_z)≤w(z). In the sharp case w(z)=0 this already proves continuity, including noninjective scalar sections and constant translations.

### 2.3 Matching lower bound with explicit perturbations

Assume w(z)>0. Fix arbitrary a∈(0,w(z)); in particular a<1/2. Put U=E_z(a), L=S_z(a); U>L≥0. By the intermediate value theorem and commutativity choose c∈(0,1) satisfying
```
T(c,U) = (U+L)/2 = m.
```
Thus T(c,U)>L≥T(c,L), and T(c,U)<U. Let y be sharp c. The image v=F_z(y) has positive grade-a width, at least m-L.

For any q∈(0,a), let x be the element whose endpoint function is 1 on (0,q] and c on (q,1]. It is admissible (nonincreasing and left-continuous). Its second endpoint is c for grades ≤1-q and 1 for grades >1-q. Since y has both endpoints c everywhere, the separation δ_b(x,y) is 1-c for b≤q and zero for b>q. Consequently Q(x,y)=q. Yet the images are distinct: at grade q, E_z(q)≥U; (4) and T(c,U)<U imply T(c,E_z(q))<E_z(q). Hence
```
E_{F_z(x)}(q)=T(1,E_z(q))=E_z(q)
              > T(c,E_z(q))=E_v(q).
```
Put A=X\{v}. For every t∈X, since a<1/2, E_t(a)≥S_t(a). The two real numbers E_t(a)-S_v(a) and E_v(a)-S_t(a) have sum at least g=E_v(a)-S_v(a)>0. Therefore δ_a(t,v)≥g/2 uniformly in t. For r=g/2, D(t,v)(r)≥a for all t; (1) gives τ(A)≥a. On the other hand x∈B=F_z^{-1}(A) and y∉B. Thus
```
τ(B) ≤ sup_{r>0}D(x,y)(r)=q.
```
So τ(A)-τ(B)≥a-q. For every fixed a<w(z) we can take q arbitrarily small. Then C(F_z)≥a; letting a increase to w(z) proves (2). In particular any nonsharp multiplier has a concrete singleton-complement obstruction, with gap as close as desired to its intrinsic fuzziness w(z).

## 3. Scope and source assessment

The proof is analytic for all continuous t-norms and all fuzzy multipliers, based only on the source endpoint representation, scalar compactness/IVT, and explicitly stated order identities. It neither presupposes a classification of continuous t-norms nor relies on a sufficient pairwise continuity condition as a necessary condition. It explicitly treats noninjective sections, arbitrary subsets and empty complements. For the literal alternate quantifier order rendered on preprint p.17, all translations (and all maps) are continuous as noted in §1; under that reading the continuity defect is zero for all z, not (2).

The core saturation implication, its contrapositive, uniform nonsaturation witness, and zero-gap implication are verified in Lean 4.36 in [HuttonContinuity66.lean](../sims/HuttonContinuity66.lean). Four universal theorem axiom reports are empty. The analytic IVT, compact uniform continuity, Hutton representation and infimum/supremum reasoning are not formalized. This is an author candidate for **one** original problem. The exact quantitative identity (2) is a stronger companion, not a second original. Scoped searches on 7 Dec 2026 found the authors' new preprint, their earlier product paper (Fuzzy Sets and Systems 541 (2026), 109942, [DOI 10.1016/j.fss.2026.109942](https://doi.org/10.1016/j.fss.2026.109942)), and the 2024 topology paper, but no identified answer for arbitrary continuous t-norms or the defect formula. No exhaustive priority claim is made. Two independent nonauthor reviews and source/priority confirmation remain necessary.

Problem 7.2 (non-endpoint-local/pair-induced operations) is distinct and remains open in this dossier.
