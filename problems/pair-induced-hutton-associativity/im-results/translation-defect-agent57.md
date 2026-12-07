# Exact individual pair-induced translations and their fuzzifying openness defect

Agent 57, 2026-12-07. New analytic companion to the independently accepted original Wu–Sun–Lai §5 classification; not a new original count. Addresses the pair-induced translation part of Xiu–Shi P7.2 and strictly extends the weak endpoint lifting formula of A32 in [the P7.1 dossier](../../hutton-translation-continuity/README.md).

## 1. Statement

Use the closed lower region model X and scalar pair multiplication ⋆ of [A28](crossed-discontinuity-agent28.md). Let j(c)=R(c,1) be the sharp axis, z∈X a multiplier, F_z(x)=z⋆x. Write the two endpoint maps for 0<a≤1 as

E_x(a)=max{r:(r,a)∈x},    S_x(a)=sup_{u>1-a} E_x(u) (empty supremum 0).

Then E decreases, S increases, and S_x(a)≤E_x(a) for a≤1/2. Define

δ_a(x,y)=max(E_x(a)-S_y(a), E_y(a)-S_x(a),0),
D(x,y)(s)=sup{a:δ_a(x,y)≥s},
τ(A)=inf_{x∈A} sup_{s>0} inf_{y∉A} D(x,y)(s),

with usual empty infimum 1 and empty supremum 0. This is the intended Shi D-induced fuzzifying topology, used by the source proof convention (cf. Xiu–Shi arXiv:2612.03597v1, Lemma 4.6 and Theorem 4.7; see A66 source convention). If the alternate literally indexed p.17 quantifier order with infimum over s>0 outside the supremum is taken instead, every proper nonempty set has openness zero (take s>1); all translations are then continuous. All nontrivial results below explicitly concern the intended formula.

Let the maximal loss of openness be d(F)=sup_{A⊆X}(τ(A)-τ(F^{-1}(A))), a number in [0,1]. Let

w=w(z)=sup{a∈(0,1/2]: E_z(a)>S_z(a)},   m=E_z(1/2),
H=max{u∈[1/2,1]:E_z(u)≥m},
φ(t)=T1(m,t).

The maximum exists because the region is closed; when m=0, H=1. For 1/2<h≤1 define the exact one-sided second-coordinate height envelope

q(h)=inf_{ε>0} sup{T2(u,h):0<u≤1, E_z(u)>m-ε}.

The set is nonempty, 0≤q(h)≤h, and for m=0 it equals h. Put C= sup_{1/2<h≤1} [h-max(1/2,q(h))] (between 0 and 1/2).

**Theorem A (complete individual continuity criterion, even without associativity of the pair).** For any scalar t-norms T1,T2, F_z is D-continuous iff z is sharp and the scalar section T1(c,-) is continuous for z=j(c). For every Hutton t-norm whatsoever (not necessarily pair-induced), continuity of a translation implies a sharp multiplier.

**Theorem B (exact defect for every admissible pair).** If the pair induces a Hutton t-norm, so (L1 or R2) and (L2 or R1), then

d(F_z) = 1/2, if φ is discontinuous;
d(F_z) = max(w,C), if φ is continuous.

The second formula is in fact valid whenever T1 is left-continuous or T2 is right-continuous (only the first of the two associativity implications is needed). This includes all admissible pairs and is not restricted to continuous scalar components.

**Explicit height envelope.** If H=1 or sup_{u>H} E_z(u)<m, then q(h)=T2(H,h). Otherwise H<1 and sup_{u>H} E_z(u)=m, and q(h)=inf_{u>H}T2(u,h), the right limit at H. In particular right-continuous T2 always gives q(h)=T2(H,h).

## 2. Grade openness and universal necessity

For 0<a≤1/2 define O_a(A): each x∈A admits s>0 such that δ_a(x,y)≥s for every y∉A. Since δ decreases in its grade, τ(A)>a implies O_a(A), and O_a(A) implies τ(A)≥a. For the first implication, use τ(A)>a to choose s separately for each x such that inf_y D(x,y)(s)>a; for each y there is then a grade >a with δ≥s. The second follows immediately from the definition of D. No attainment of the grade supremum is needed.

For any proper nonempty A, τ(A)≤1/2: take the rectangle R(1,1/2). At every grade a>1/2 it has E=0,S=1, so δ_a against any element is zero. Whichever side contains the rectangle, choose an element of the other side (using symmetry); for that x in A, inf over the outside is ≤1/2 for all s>0. Thus d(F)≤1/2 for any map.

At any a≤1/2, if E_z(a)>S_z(a), every y satisfies

δ_a(z,y)≥(E_z(a)-S_z(a))/2

because the sum of the two directed endpoint differences equals the sum of the intrinsic widths, and both widths are nonnegative. Hence both {z} and its complement are O_a. Also the threshold sets {y:E_y(a)<t} and {y:S_y(a)>t} are O_a: in the first case for x inside and y outside, E_y(a)-S_x(a)≥t-E_x(a)>0; the second is symmetric.

A multiplier is sharp iff w=0. Indeed if E(a)=S(a) at every a<1/2, monotonicity gives E constant on (0,1): given 0<u<v<1 choose small a≤u, 1-a>v, then E(a)=sup_{h>1-a}E(h)≤E(v)≤E(u)≤E(a). Closedness extends the constant to 1. The converse follows from j(c). Also for every w<a≤1/2 the intrinsic width is zero, and E_z(a)=S_z(a)=m by the same monotonic squeeze. In fact E_z(u)=m for w<u<1-w (when w<1/2), by choosing a between w and min(u,1-u). In particular H≥1-w, and E_z(u)≤m whenever u>w. At w=1/2 the last two statements still hold by monotonicity, except the plateau interval is empty.

For ANY Hutton t-norm with bottom 0 and unit j(1), translation has F_z(j(0))=0 and F_z(j(1))=z. If w>0, choose a positive-width grade a. Let B={c∈[0,1]:F_z(j(c))=z}, nonempty and proper. Connectedness of the ordinary real unit interval implies B and its complement cannot both be relatively open. Choose the non-open side, c in that side approached by c_n in the other side. Take A={z} or its complement accordingly. τ(A)≥a, yet τ(F_z^{-1}A)=0: j(c) lies inside, j(c_n) outside, and δ_g(j(c),j(c_n))=|c-c_n| for every grade g. For every s>0 a sufficiently close c_n gives D=0. Hence d(F_z)≥a; take sup to get d(F_z)≥w. This universal argument needs neither divisibility nor associativity nor the scalar-pair representation beyond the sharp axis and the bottom/unit identities.

If z=j(c) and φ_c(t)=T1(c,t) is continuous, raw product is the horizontal image of x, with lower closure and axes. The image is compact, and its endpoints are E_F=φ_c(E_x) and S_F=φ_c(S_x) (use continuity for the latter supremum). Uniform continuity of φ_c on I and monotonicity imply for every s>0 some η>0 such that a difference φ_c(u)-φ_c(v)≥s forces u-v≥η. Thus O_a transports to the preimage for all a≤1/2, so τ cannot decrease. If φ_c is discontinuous, some c_n→c0 has values separated from φ_c(c0) by a positive gap (pass to a subsequence one side). F_z(j(t))=j(φ_c(t)); a threshold set at grade 1/2 separates F_z(j(c0)) inside and all those sequence values outside. Its openness is at least 1/2, preimage openness zero, so d=1/2. Together with the nonsharp obstruction this proves Theorem A.

## 3. Discontinuous middle section for arbitrary z

If w=1/2 the universal lower and upper bounds already give equality. Otherwise for any w<a<1/2, z has E=S=m and the plateau contains neighborhoods of both a and 1-a. For any sharp input j(t), the raw product with z preserves height and acts horizontally by T1(t,-); on the plateau this has constant width φ(t). Closure cannot change that constant in the interior, and the strict-height supremum is also φ(t), since E_z(u)=m for heights slightly >1-a and ≤m thereafter. Thus both output endpoints at grade a equal φ(t), even without any continuity. If φ is discontinuous, use a convergent scalar sequence and a threshold set at any such a as in Theorem A, with preimage openness zero. Taking a↑1/2 gives d=1/2. This does not assume z sharp.

## 4. The height envelope

The closed region has E_z(H)=m, since H≥1/2 and m is attained. If m=0 the formula is immediate. Otherwise let H_ε=sup{u:E_z(u)>m-ε}; as ε↓0 this decreases to H: if H_ε≥H+η arbitrarily, a fixed height H+η/2 has E_z≥m, contradiction. The set defining H_ε includes H and all smaller positive heights. If H=1 or there is a positive jump to the right of H, eventually H_ε=H and q(h)=T2(H,h). Otherwise H<1, right limit E_z(H+)=m, so every ε admits a height >H in the set. Monotonicity gives q(h)≥inf_{u>H}T2(u,h), while H_ε↓H gives the reverse inequality by bounding by T2(H+η,h). This proves the claimed explicit formula.

For a>w and a≤1/2, define M(a,h)=sup_{u:T2(u,h)>1-a} E_z(u), empty supremum 0. Any qualifying u>1-a≥1/2, hence M≤m. If q(h)>1-a, for every ε>0 there is a qualifying u with E_z(u)>m-ε, so M=m. If q(h)<1-a and m>0, some ε∈(0,m) has sup of T2(u,h) over E_z(u)>m-ε below 1-a, so M≤m-ε<m. If m=0, q(h)=h, and the case q(h)<1-a can occur only when h<1-a.

For vertical input R(1,h) the strict-height endpoint has the exact identity

S_{F_z(R(1,h))}(a)=M(a,h).

Indeed any raw product with height >1-a has u qualifying, and its width ≤E_z(u). Conversely the corner (E_z(u),u) multiplied by (1,h) realizes that width at qualifying height, since T1 has unit 1. Closing cannot increase the supremum at a strict height: any closure point there has approximating raw points with height still >1-a. This identity is independent of continuity of either t-norm.

## 5. Exact lower bound for the continuous middle section

We already know d≥w. If h-max(1/2,q(h))>w, then m>0 (otherwise q=h and the difference zero). Choose a>w arbitrarily close from below to min(1/2,1-q(h)), and b>1-h arbitrarily close from above to 1-h, so 0<b<a. Then q(h)<1-a and M(a,h)<m. Choose threshold t with M(a,h)<t<m and A={y:S_y(a)>t}. This set is O_a and F_z(j(1))=z∈A, whereas F_z(R(1,h))∉A. At grade b the unit j(1) and R(1,h) both have E=S=1 (h>1-b), hence δ_b=0. By monotonicity of δ_g in grade, their D(s)≤b for every s>0. Consequently τ(F_z^{-1}A)≤b, giving loss ≥a-b. Let a and b approach their specified limits: d≥h-max(1/2,q(h)). Taking supremum proves d≥max(w,C). This proof needs no continuity. Cases where the expression is ≤w are already covered.

## 6. Matching upper bound

Suppose φ(t)=T1(m,t) is continuous and either T1 is left-continuous or T2 is right-continuous. Put D_*=max(w,C). We prove d≤D_*. Trivial A or τ(A)≤D_* needs nothing. Otherwise choose 0<b<τ(A)-D_* and a with b+D_*<a<τ(A)≤1/2, so a>w and a>b. For every h>1-b, D_*≥h-max(1/2,q(h)), hence max(1/2,q(h))≥h-D_*>1-a≥1/2. Thus q(h)>1-a.

For every input y we claim the cross-grade endpoint sandwich

φ(S_y(b)) ≤ S_{F_z(y)}(a) ≤ E_{F_z(y)}(a) ≤ φ(E_y(b)).       (1)

The last inequality follows by approximating any positive output point at height a by raw lower-product points: eventually their heights exceed max(w,b), so both source heights exceed that bound, z's width≤m, y's width≤E_y(b); monotonicity of T1 gives the bound, preserved by closure. The middle inequality is because a≤1/2.

For the first inequality fix h>1-b with E_y(h) approaching S_y(b) from below (if S_y(b)=0 the inequality is trivial). If T1 is left-continuous, q(h)>1-a implies qualifying u with E_z(u) approaching m from below, by Section 4. Their raw corner product has height T2(u,h)>1-a, width T1(E_z(u),E_y(h)); left continuity in the first variable makes its supremum ≥T1(m,E_y(h)). If T2 is right-continuous instead, q(h)=T2(H,h)>1-a and E_z(H)=m, so choose the exact height H; no left continuity of T1 in its first variable is required. In either case let the chosen E_y(h) approach S_y(b) and use continuity of φ to prove the first inequality. This is the only one-sided assumption in the upper bound, and holds for all admissible pairs by A28.

Now O_a(A) holds since τ(A)>a. For x in its preimage choose s>0 separating F_z(x) from all F_z(y) outside. By (1), any directional endpoint difference at output grade a ≥s forces φ(E_x(b))-φ(S_y(b))≥s or the reversed directional difference. Uniform continuity of φ implies a positive separation at input grade b, uniformly over all outside y, so O_b(F_z^{-1}A). Consequently τ(F_z^{-1}A)≥b. Let b↑τ(A)-D_* to obtain the desired upper bound. Together with Section 5 this proves Theorem B. The argument works when m=0 as well (then all output endpoints in (1) collapse to zero at the considered grade). Empty outside sets were handled separately. There is no assumption that τ attains its suprema.

## 7. Examples and relation to prior work

- T2=min (weak endpoint lifting): q(h)=min(H,h), so C=1-H≤w and the formula reduces exactly to A32's result, d=w for continuous φ and 1/2 otherwise. The proof here replaces divisibility by the universal sharp-axis connectedness obstruction.
- For any scalar T2 dominating Łukasiewicz, q(h)≥max(0,H+h-1); hence C≤1-H≤w. This includes product and min, not all possible continuous t-norms (no universal domination assumption is made).
- New maximal amplification example: T1 continuous, T2 the drastic t-norm, z=R(m,H) with 0<m≤1, 1/2<H<1. Then w=1-H, q(h)=0 for h<1 (both scalar height inputs strictly below 1) and q(1)=H. Hence d=1/2 even as intrinsic width w tends to zero. The pair is admissible by the original theorem. More generally the same example works for any T1 with continuous section at m (and T2 right-continuous). This refutes a naive extension of the weak-lifting intrinsic-width formula to arbitrary pair-induced operations.
- Sharp multiplier j(c) has H=1,w=0,q(h)=h and φ(t)=T1(c,t); the formula recovers Theorem A for admissible pairs. For pairs not associative Theorem A still holds.
- No pair can have every D-continuous translation, since there exist nonsharp multipliers. This also applies to every Hutton t-norm not necessarily pair-induced.

## 8. Formal evidence and scope

[HuttonGrade57.lean](../sims/HuttonGrade57.lean), Lean 4.36.0-rc2 Std-only, seven declarations independently checked locally: width_sep, singleton_both, lower_threshold, upper_threshold, transfer, collapsed_no_sep, crossing_obstructs. All report only propext, Classical.choice, Quot.sound. They prove the exact rational endpoint order-algebra core (including the cross-grade sandwich implication to uniform separation and the sharp-axis crossing obstruction). The real connectedness, compactness, height-envelope analysis, fuzzifying infimum/supremum bridge and real scalar continuity are analytic in this manuscript, not end-to-end formalized. Source convention is from Xiu–Shi as above, also checked by A66/A32; direct PDF/image unavailable, indexed primary text checked. This new companion awaits independent mathematical review and scoped novelty assessment. One original promotion concerns only the independently reviewed Wu–Sun–Lai associativity classification.
