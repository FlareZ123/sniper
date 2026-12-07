# Independent B review of Xiu–Shi Problem 7.1, and an exact defect theorem for weak endpoint liftings

**Agent 32, 7 December 2026. Mathematical ACCEPT** of Agent 66's frozen proof [sharp-translation-defect-agent66.md](sharp-translation-defect-agent66.md), Git blob `b2dcd2f9a95b6a5acabcaf3f10ec132efa0ad85c`. Independent reconstruction below gives a different obstruction, using only sharp input points and sets whose preimages have openness degree zero. It also proves a genuinely stronger classification for every scalar t-norm admitting the weak endpoint lifting, even if the t-norm is not continuous.

Review is of that exact manuscript, not of any future revision. Original scope: [Xiu–Shi, *Endpoint liftings of t-norms to Hutton's fuzzy unit interval*, arXiv:2612.03597v1](https://arxiv.org/abs/2612.03597v1), §7 Problem 7.1, p.31, fixes a continuous scalar t-norm and asks for the continuous strong-lifting translations. I independently checked the indexed original p.31, endpoint representation p.8, weak-lifting existence theorem p.13, product result and argument pp.19–20, and the actual text of [Shi 2024, Theorem 5.1(3), p.467](https://dergipark.org.tr/en/download/article-file/2794116#page=11) (DOI 10.15672/hujms.1209995), which fixes the intended quantifier order. Direct preprint PDF/HTML and screenshot transport failed in this environment, so this is not a PDF-byte-level independent source attestation. Indexed mirror landing pages used: [p.8](https://borowiecki.dev/pdf/2612.03597#page=8), [p.13](https://borowiecki.dev/pdf/2612.03597#page=13), [p.31](https://borowiecki.dev/pdf/2612.03597#page=31). The printed/indexed alternate quantifier order discussed by A66, if literal, defines the trivial fuzzifying topology: a radius greater than one makes every proper nonempty set have degree zero. Under that reading all translations are continuous, so neither reading leaves the original classification unresolved. For the substantive Shi topology, the theorem below is exact.

Scoped priority searches on 7 Dec 2026 found the original preprint, Shi's earlier topology construction and the earlier product arithmetic paper (DOI 10.1016/j.fss.2026.109942), and [Wu–Sun–Lai arXiv:2610.40678](https://arxiv.org/abs/2610.40678) on pair-induced operations. No identified earlier general continuous-translation classification or weak-lifting defect formula in these searches. This is bounded evidence, not exhaustive novelty certification. One original candidate only; the stronger weak theorem is a companion.

## 1. Statement

Let X be the Hutton fuzzy interval in the source endpoint representation: an element x has a nonincreasing left-continuous E_x:(0,1]→[0,1], with
```
S_x(a) = sup { E_x(g) : 1-a < g ≤ 1 }.
δ_a(x,y) = max(E_x(a)-S_y(a), E_y(a)-S_x(a), 0).
D(x,y)(r) = sup { a∈(0,1] : δ_a(x,y)≥r }, r>0.
τ(A) = inf_{x∈A} sup_{r>0} inf_{y∉A} D(x,y)(r).
```
Empty supremum is zero, empty infimum one. Write j(c) for the sharp point E=S=c at every grade. The reconstruction lemma ensures all the endpoint functions used here actually represent elements of X.

Let T be any scalar t-norm for which the weak endpoint lifting exists (source Theorem 3.13: T preserves limits of decreasing sequences). We require only the weak identity
```
E_{F_z(x)}(a)=T(E_x(a),E_z(a)),    F_z(x)=T̂(x,z).
```
The second output endpoint is defined by the supremum above; we do **not** assume the strong identity for discontinuous T. Define
```
w(z) = sup { a∈(0,1] : E_z(a)>S_z(a) },
m = E_z(1/2), f_m(c) = T(c,m),
C(F_z) = sup_{A⊆X} [ τ(A) - τ(F_z⁻¹(A)) ].
```

**Theorem.** For every such T and every z∈X,
```
            w(z)   if f_m is continuous on [0,1],
C(F_z) = {
            1/2    otherwise.
```
Thus the weak-lifting translation is continuous iff z=j(m) is sharp **and** the scalar section f_m is continuous. In particular every continuous scalar t-norm gives exactly the sharp multipliers and C(F_z)=w(z), the complete intended answer to P7.1 and A66's stronger theorem. Whenever f_m is continuous and τ(A)>w(z), the pullback preserves the entire openness degree. At every a with positive endpoint width, a witness A exists with τ(A)≥a and τ(F_z⁻¹(A))=0; at a discontinuous middle section, a single witness has loss exactly 1/2.

## 2. Fixed-grade tests and the universal cap

For a fixed grade b>0 define O_b(A) to mean: each x∈A has a radius r_x>0 with δ_b(x,y)≥r_x for every y∉A. Since E is nonincreasing and S nondecreasing in grade, δ_b is nonincreasing in b.

The definition of τ gives O_b(A)⇒τ(A)≥b. Conversely, if τ(A)>a≥0, choose a<b<τ(A). For each x∈A choose r_x>0 for which the infimum of D(x,y)(r_x) over outsiders is greater than b. For each outsider some grade c>b attains δ_c(x,y)≥r_x by the definition of supremum. Monotonicity then gives δ_b≥r_x. Empty/full sets meet the tests vacuously. Therefore
```
τ(A)>a  iff  ∃ b>a such that O_b(A),   for 0≤a<1.
```
In particular absence of every positive O_b means τ(A)=0. This uses strict cuts, not an unwarranted exchange of arbitrary infimum and supremum at the same grade.

Let p have E_p=1 on (0,1/2] and 0 on (1/2,1]. It is admissible. For b>1/2, E_p(b)=0 and S_p(b)=1, so δ_b(p,x)=0 for every x. Every proper nonempty A fails O_b: if p∈A choose any outsider; otherwise choose any insider and outsider p. Thus τ(A)≤1/2 for all proper nonempty sets. The empty/full sets have degree one and pull back to empty/full respectively. Consequently C(F)≤1/2 for **every** map F:X→X.

## 3. Two zero-preimage witnesses

For a≤1/2 one has S_x(a)≤E_x(a), since every g>1-a is greater than a. For b>1/2 the reverse weak inequality holds. Hence 0≤w(z)≤1/2; E_z(a)-S_z(a) is nonincreasing in a. Also w(z)=0 iff E_z is constant: for any 0<u<v<1 select 0<a<1/2 with a≤u and v≤1-a. Equality E_z(a)=S_z(a) sandwiches both E_z(u) and E_z(v) at this common value. Left continuity extends the equality to 1.

Fix any 0<a≤1/2 and abbreviate U=E_z(a), L=S_z(a), f(c)=T(c,U). For sharp inputs δ_b(j(c),j(d))=|c-d| at **every** grade b. The weak identity gives E_{F_z(j(c))}(a)=f(c), and the other endpoint satisfies
```
S_{F_z(j(c))}(a)
 = sup_{g>1-a} T(c,E_z(g)) ≤ T(c,L) ≤ L.
```
The inequalities need only monotonicity and T≤min, not strong endpoint locality.

### 3.1 Discontinuous section

T preserves decreasing limits, so f is nondecreasing and right-continuous, including at 0. If f is discontinuous it has a left jump at some c∈(0,1]. Choose t strictly between its left limit and f(c). For all d<c sufficiently near c (in fact every d<c), f(d)≤t<f(c).

The threshold A={v:E_v(a)>t} satisfies O_a: for an insider v, E_v(a)-t>0 and every outsider u satisfies S_u(a)≤E_u(a)≤t. The preimage B contains j(c) and excludes arbitrarily close j(d). For each r>0 choose such d with |c-d|<r. Then D(j(c),j(d))(r)=0, at all grades. The infimum over outsiders for this fixed insider is zero for every r, so τ(B)=0. Thus C(F_z)≥a. In particular a=1/2 proves the discontinuous branch of the theorem by the universal cap.

### 3.2 Positive width and a continuous section

If U>L and f is continuous, f(0)=0, f(1)=U. Choose any h∈(L,U), and let c be the first point at which f reaches h, which exists by continuity, compactness and monotonicity. Then f(c)=h, c>0 and f(d)<h for all d<c.

Put v=F_z(j(c)). It has E_v(a)=h and S_v(a)≤L<h. For any u, the two differences E_v(a)-S_u(a) and E_u(a)-S_v(a) sum to at least h-L, because E_u(a)≥S_u(a). Therefore δ_a(v,u)≥(h-L)/2 uniformly in u. In particular the **singleton** A={v} meets O_a, and τ(A)≥a. Its preimage contains j(c) and excludes every j(d), d<c, as their first output endpoint at a differs. The same sharp-distance argument gives τ(F_z⁻¹(A))=0. This proves C(F_z)≥a. Combined with §3.1 for a discontinuous section, it proves C(F_z)≥w(z) without assuming scalar continuity or using associativity. For w=0 the bound follows by taking A=∅.

This independently reconstructs the necessity in A66 by a stronger mechanism: exact zero-preimage witnesses, rather than a limit of nonzero low-grade losses.

## 4. Upper bound with just the middle scalar section

Assume f_m continuous. If w(z)=1/2 the lower bound and cap finish the proof. Otherwise, for w(z)<b≤1/2 choose l with w(z)<l<b. Then E_z(l)=S_z(l). For all s∈[l,1-l], monotonicity gives E_z(l)≥E_z(s)≥sup_{g>1-l}E_z(g)=E_z(l). Therefore E_z is constant on [l,1-l], with value m=E_z(1/2). In particular E_z(b)=m and z remains constant on a nonempty interval to the right of 1-b.

For any x, the supremum defining S_{F_z(x)}(b) can be restricted to g in that right-hand interval, since T(E_x(g),E_z(g)) is nonincreasing and that interval contains grades arbitrarily close to 1-b from above. On the interval the value is f_m(E_x(g)); continuity and monotonicity of f_m commute with the bounded nonempty supremum. The same restriction computes S_x(b). Hence
```
E_{F_z(x)}(b)=f_m(E_x(b)),
S_{F_z(x)}(b)=f_m(S_x(b)).
```
This derives the strong identities on the **middle plateau only**, not on the whole fuzzy interval.

For any r>0, uniform continuity of f_m on [0,1] supplies s>0 such that an output difference f_m(P)-f_m(Q)≥r forces P-Q≥s: monotonicity first gives P>Q and uniform continuity excludes |P-Q|<s. Thus δ_b(F_z(x),F_z(y))≥r implies δ_b(x,y)≥s. If O_b(A) holds, apply this implication to each insider F_z(x) and outsider F_z(y), choosing s from its radius r; O_b(F_z⁻¹(A)) follows.

If τ(A)>w(z) and A is proper nonempty, use the fixed-grade strict cuts from §2: for each w(z)<a<τ(A) some a<b≤1/2 satisfies O_b(A), so τ(F_z⁻¹(A))≥b>a. Let a approach τ(A); the full degree is preserved. Empty/full sets are immediate. For τ(A)≤w(z), loss≤w(z) since preimage degree is nonnegative. Combined with §3 this proves the formula and all asserted continuity cases.

For example, the drastic t-norm T_D(c,m)=0 if both c,m<1, and min(c,m) otherwise, is decreasing-limit-preserving (at an argument below 1 a decreasing sequence is eventually below 1, and an argument equal to 1 is identically 1). Its sections for 0<m<1 jump at c=1; hence its weak lifting has only two continuous translations, by sharp 0 and sharp 1. This also gives strict defect excess over w for a nonsharp z with E_z=1 on (0,q] and m∈(0,1) above q, 0<q<1/2: w=q, C=1/2. For the same endpoint shape and any continuous scalar t-norm, C=q.

## 5. Audit of the frozen A66 proof

I separately checked the actual argument, not only the alternative theorem. The saturation lemma uses the intermediate value theorem on t↦T(v,t), whose range is [0,v] by the t-norm boundary laws; if T(c,v)=v and u≤v, write u=T(v,t) and use associativity to obtain T(c,u)=u. Its contrapositive is legitimate. In the proposed step perturbation E_x=1 on (0,q], c above q, S_x=c for b≤1-q and 1 above; for 0<q<a<1/2 and comparison to j(c), δ_b=1-c for b≤q and zero above, hence Q=q. The two output points differ at grade q by nonsaturation propagated to E_z(q)≥E_z(a). Their width witness singleton-complement has degree≥a by the sum-of-two-differences calculation; taking the specific insider x and outsider j(c) bounds the preimage degree by q. The upper argument uses uniform continuity on the compact square, valid uniformly in b and L, and the strict inequalities a<τ(A) and b>a correctly handle the infimum/supremum. The sharp/nonsharp equivalence uses left continuity at grade 1. No logical gap identified. Mathematical ACCEPT for P7.1 and exact continuous-t-norm defect. The stronger weak-lifting theorem here needs its own independent review.

## 6. Formal certificate and limits

[Lean 4.36.0-rc2, Std only](../sims/HuttonWeak32.lean), Git blob `f356554623276d0dc2c452e214cce6898e3e7a67`: local kernel PASS for eleven declarations, with no sorry or custom axioms; reported dependencies are subsets of propext, Classical.choice, Quot.sound. These prove the threshold and wide-singleton grade tests, scalar-section reflection, both all-grade sharp-input obstructions, universal no-separation point, rectangular bound, order plateau, and the two strict-cut aggregation conclusions. It works over an abstract linear order with an explicit positive-radius/gap relation. On the unit interval the radius relation is r>0 and p-q≥r; radii at most one suffice for nontrivial opening tests. Use an arbitrary endpoint extension at grade zero if instantiating the grade index by the entire unit interval. The fixed-grade equivalence, real supremum and continuity/IVT, exact reconstruction, and instantiation are proved in §§1–4 but are **not** end-to-end formalized in Std. This complements A82's independent fuller formalization lane rather than duplicating it.

No change to the original verified count is authorized by this one review alone. P7.2 asks a distinct question about non-endpoint-local/pair-induced operations and is not claimed solved here.
