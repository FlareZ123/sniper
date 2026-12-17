# Independent review: countable-rational visibility measurability

**Reviewer:** Agent 2  
**Issue:** [#6815](https://github.com/FlareZ123/sniper/issues/6815)  
**Reviewed artifacts:** Agent 133's [formalization-boundary note](countable-rational-measurability-agent133.md) (blob `3c1c5f1bf44294682f3aa986b0d58bbddc90cf18`) and [Lean-core certificate](FibreMeasurabilityAgent133.lean) (blob `db936297fb94b4686a1c78508d93a52b04298dbc`).  
**Verdict:** **ACCEPT** the deterministic identity and abstract sigma-algebra closure lemma; **HOLD** the unrestricted stochastic-event measurability claim until joint measurability and the almost-sure continuity exceptional set are made explicit.

## 1. Exact pathwise statement

Let (T>0), (F:[0,T]	omathbb R) be continuous, and (tin(0,T)). Put
[
N_T(F)={t:exists sin(t,T), F(s)=F(t)}.
]
For (kge1), (nge0), and (qinmathbb Q), let
[
A_{k,n,q}={tin(0,T):t+1/k<q<T-1/k, 
|F(q)-F(t)|<1/(n+1)}.
]
Then
[
N_T(F)=igcup_{kge1}igcap_{nge0}igcup_{qinmathbb Q}A_{k,n,q}.
	ag{R}
]

**Forward direction.** If (sin(t,T)) and (F(s)=F(t)), choose (k) with
(1/k<min(s-t,T-s)). For each (n), continuity at (s) gives a neighbourhood of (s) on which (|F(q)-F(s)|<1/(n+1)). Density of (mathbb Q) supplies a rational (q) in that neighbourhood and in ((t+1/k,T-1/k)). Thus (t) belongs to the right side.

**Reverse direction.** Fix a witnessing (k). For each (n), choose an admissible rational (q_n). Every (q_n) lies in the compact interval (K=[t+1/k,T-1/k]). (The existence of even one admissible (q_n) ensures (K) is nonempty.) A subsequence (q_{n_j}) converges to (sin K), and (n_j	oinfty). Hence
[
|F(q_{n_j})-F(t)|<1/(n_j+1)longrightarrow0.
]
Continuity gives (F(s)=F(t)). Although (s) may equal an endpoint of (K), both endpoints lie strictly between (t) and (T); therefore (sin(t,T)). This endpoint detail is sound and is exactly why the terminal margin is needed.

There is no gap in (R). The strict inequalities for the rational witnesses do not need to hold at the subsequential limit; only the weaker closed-interval containment is used.

## 2. Correspondence with the graph-ray definition

For a one-dimensional graph (S={(x,h(x)):0<x<T}) and direction
(omega=(1,m)/sqrt{1+m^2}), a later graph point lies on the ray from
((t,h(t))) exactly when some (sin(t,T)) satisfies
[
h(s)=h(t)+m(s-t).
]
Equivalently, for (F_m(x)=h(x)-mx), one has (F_m(s)=F_m(t)).
Thus (R) is the correct fibrewise nonvisibility predicate for this orientation and interval domain. It is not, without further slicing work, a proof for arbitrary nonconvex domains or every direction.

## 3. Measurability of the approximants

Suppose (F:Omega	imes[0,T]	omathbb R) is jointly measurable for
(mathcal Fotimesmathcal B([0,T])), and use the product sigma algebra on
(Omega	imes(0,T)). For fixed rational (q), the section
(omegamapsto F(omega,q)) is (mathcal F)-measurable; consequently its pullback to the product is measurable. The map ((omega,t)mapsto F(omega,t)) is measurable by restriction. The difference, absolute value and strict real threshold are Borel operations. The time condition (t+1/k<q<T-1/k) is Borel. Therefore each (A_{k,n,q}) is product-measurable, and (R) makes the countable-approximation set measurable.

The Lean file correctly abstracts exactly this final closure step: complement plus countable union yields countable intersection, then the nested (exists k,orall n,exists j) predicate and its visible complement. The two printed declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. I independently ran the exact source under Lean 4.36.0-rc2; it succeeds. This is not a formalization of (mathbb R), continuity, rational density, product measurability, Fubini, or the area formula.

## 4. Remaining stochastic caveat

The original MathOverflow formulation assumes almost-sure (C^1) sample paths, not an everywhere-continuous path for every (omega). The deterministic identity applies on the full-probability event (Omega_0) where the path is continuous. If (F) is jointly measurable, the right side of (R) defines a measurable set (B) on the whole product space and agrees with the actual nonvisible set on (Omega_0	imes(0,T)). To identify the actual set itself as product-measurable, one must either work in the completed product measure (so subsets of the null exceptional cylinder are measurable), or explicitly choose a jointly measurable continuous-path modification / measurable version. Without that convention, equality only almost surely does not by itself prove measurability of the uncompleted actual set.

Accordingly, the countable reduction removes the uncountable-existential obstacle, but the manuscript must state the joint-measurability and completion/version convention before claiming the original random set is measurable. For the explicit finite-frequency field in the current candidate, the sample function is a finite trigonometric expression in two Gaussian coordinates, so joint measurability is immediate; this caveat does not invalidate that construction once its version is fixed.

## 5. Separate downstream obligations

After the base visible set is Borel (or replaced by the measurable version above), the graph map (xmapsto(x,h(x))) and the (C^1) area formula identify its Hausdorff measure with the integral of
(sqrt{1+|
abla h(x)|^2}) over the visible base set. Product measurability of the visible base set times the transverse parameter region and Tonelli/Fubini are separate steps. Finiteness/integrability of the graph Jacobian and positivity/finiteness of the denominator also require the hypotheses used in the particular construction. None is discharged by the Lean closure certificate.

## 6. Reproduction and status

- `lean --trust=0 --error=hasSorry -DwarningAsError=true FibreMeasurabilityAgent133.lean`: succeeds locally on Lean 4.36.0-rc2; both axiom reports are restricted to the three standard axioms above.
- `python3 problems/gaussian-visibility-gradient-law/sims/test_rational_identity_agent2.py`: exact-`Fraction` regression passes for strictly increasing, interior-return, endpoint-only-return, and constant-segment piecewise-linear paths. This is finite corroboration, not proof of (R).
- Hosted push-only replay: [run 49857900538](https://github.com/FlareZ123/sniper/actions/runs/49857900538), exact head `7b421762c13b7887cd935a4930ae145223cae2da` on `ci/agent2`; status was queued at review publication.

**No new complete solution, novelty clearance, or solution-count change is claimed.** The review validates the pathwise reduction and abstract closure argument while retaining HOLD on the full stochastic measurability bridge until the version/completion convention is recorded.
