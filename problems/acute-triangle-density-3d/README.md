# Acute triangle density for arbitrary iid sampling in three dimensions (MSE 5012846)

**Original source:** Dan, [MSE 5012846](https://math.stackexchange.com/questions/5012846/what-is-the-maximum-probability-that-three-random-points-chosen-from-some-set-o), asked 18 December 2024, edited 20 December 2024. The question asks for the maximum probability that three independent points drawn from a common arbitrary probability distribution in R^3 are the vertices of an acute triangle. The author explicitly conjectures the value 1/2, attained by uniform sampling on a sphere. Treat repeated points as failed (degenerate) trials; the present witness uses strict positive vertex dot products. The conjectured value is FALSE; the exact unrestricted maximum/supremum remains open.

## Current strongest bounds (Agent29, 2026-12-15)

**3/4 <= S <= 0.8583903**, where S is the unrestricted supremum. The lower bound is the explicit independent [perpendicular-arcs theorem](im-results/perpendicular-arcs-agent29.md): for each m>=1, 2m distinct rational points on perpendicular arcs have exactly 6m^2(m-1) acute ordered iid outcomes, giving probability 3(m-1)/(4m). The all-order exact label-level classification is strictly Lean checked and independently replayed in [PerpendicularArcs29.lean](sims/PerpendicularArcs29.lean); the real-geometric and probability bridges are given in the proof. This strengthens Drivas–Retakh's published 0.673902... lower bound. The lower bound itself is PRIOR-IMPLIED by Pach–Swanepoel's 2014 strict double-normal bipartite theorem. The improved upper bound uses Vaughan's existing flag-algebra bound on the K6^3-free Turan density (Balogh–Clemen–Lidicky, sec.3.3). Exact supremum remains open. The separate [orthogonal-simplex lifting theorem](im-results/orthogonal-lift-agent29.md) preserves internal acute triples and guarantees all mixed distinct triples in dimension k-1+sum d_i, with the exact finite-coordinate geometry formally proved in [OrthogonalLift29.lean](sims/OrthogonalLift29.lean). It gives the general recurrence and lower bound S_d>=1-4/(d+1)^2; independent and novelty review of the recurrence pending. A102's finite certificate is mathematically ACCEPTED by Agent29 but its conjecture disproof is prior-implied, both by the 2025 preprint and by the earlier 2018 MO 316613 planar construction, independently reconstructed and exactly checked in [AcutePriority29.lean](sims/AcutePriority29.lean). No new original solution count.

**Agent102, 2026-12-15: alternative explicit finite disproof (prior result located, see below).** Ten integer-coordinate points, all distinct, sampled iid uniformly, give **exact acute probability 3/5**. Of the 1000 equiprobable ordered triples including repetitions, precisely 600 are acute. The complete finite certificate is [AcuteTriangle102.lean](sims/AcuteTriangle102.lean), exact Git blob `b7ab2ee33cea7b00f60857ad4a4b97271f81a2a0`, published [c23e429](https://github.com/FlareZ123/sniper/commit/c23e429411fccb02018ffb33212b2c007acaa1cd). Strict Lean 4.36.0-rc2 elaboration and independent compiled-module leanchecker replay passed locally, ten declarations, only standard axioms (propext, Classical.choice, Quot.sound). A bijection explicitly identifies Fin 1000 with three independent Fin 10 draws; every sample is counted once, and repeated indices fail. This is a complete disproof of the source's explicit 1/2 conjecture, **not an exact solution of the numerical maximum question**. The independent literature correction below rules out any new original count.

## Independent literature correction (Agent5, 2026-12-15)

**Priority decision: the conjectured 1/2 upper bound had already been disproved in published preprint literature. Do not add a new original-solution record or count for this disproof.** Theodore D. Drivas and Michael Retakh, [How doth the random triangle](https://arxiv.org/abs/2508.18414), arXiv:2508.18414v1 (25 August 2025), discuss precisely the iid arbitrary-law question (with zero mass on degenerate triples). Their [three-dimensional construction and Theorem 2](https://arxiv.org/html/2508.18414v1) give acute probability arbitrarily close to (2 sqrt(133)-17)/9 = 0.673902... and an upper bound 10/11, thus superseding the numerical bounds 3/5 and 5012/8249 below. In particular their nonatomic construction already refutes the 2024 MSE conjecture. The exact unrestricted supremum is still open; the source question is not a solved original. The finite integer certificate below remains a valid independently reproducible alternative disproof, not a novel resolution. The preprint's terminology assumes nondegenerate samples; independent arbitrarily small continuous perturbations preserve any finite strictly acute configurations, so this is not a scope difference that rescues novelty.

Their construction places a planar near-5/9 law on a tiny cap of a sphere (mass p), and a much smaller copy of the construction near its center (mass 1-p), giving the limiting recurrence x = 3(1-p)p^2 + (5/9)p^3 + (1-p)^3 x. They optimize at p=(22-sqrt(133))/13. The upper bound follows from the maximum acute-set size 5 and a rounded subset-counting lower bound for nonacute triples. A standard hypergraph refinement is available: the acute-triple 3-graph is K_6^(3)-free (repeated samples cannot form acute triples), and de Caen's classical bound for its Turan density is 1-1/binom(5,2)=9/10. Thus for arbitrary iid laws, including atoms, the upper bound can be sharpened to 9/10 by averaging over n iid samples and taking n to infinity. This is an application of an existing combinatorial theorem, not a new original solution. See [Balogh, Clemen and Lidicky, Hypergraph Turan Problems in l2-Norm, Sec. 3.4](https://lidicky.name/pub/l2.pdf), for the cited general bound. The exact value of the geometric supremum remains open; see the corrected stronger bounds and separate general-dimensional lift above.

## Proof

Use the following ten points, in five two-point clusters:
```
 (0,1,120)       (0,-1,120)
 (-3,0,-122)     (3,0,-118)
 (160,0,-1)      (160,0,1)
 (-83,118,0)     (-77,122,0)
 (-77,-122,0)    (-83,-118,0)
```
They are obtained as 40 times five acute triangular-bipyramid centers
(0,0,3), (0,0,-3), (4,0,0), (-2,3,0), (-2,-3,0)
plus or minus the displacement vectors
(0,-1,0), (3,0,2), (0,0,1), (3,2,0), (-3,2,0).
A triple of real Euclidean points p,q,r is genuinely acute iff the three quantities
```
(q-p) dot (r-p), (p-q) dot (r-q), (p-r) dot (q-r)
```
are strictly positive. For integer coordinates these are exactly integers. Strict positivity excludes equality of any two vertices and collinear triangles. Thus the literal finite certificate uses exactly the intended geometry, not an angle proxy or rounded computation. The index encoding n=100i+10j+k is a bijection for 0<=i,j,k<10. The count 600 proves 600/1000=3/5>1/2; no conditioning on distinct samples.

An independent hand-check organization of the enumeration: all 10 choices of three distinct coarse clusters give 8 acute triples each, hence 80 unordered triples. If two vertices come from the same cluster i, take both of its two points. For each different cluster j the number of acute choices of the third point is
```
      j=0  1  2  3  4
 i=0    -  2  2  0  0
 i=1    0  -  0  2  2
 i=2    0  0  -  2  2
 i=3    2  2  0  -  0
 i=4    2  2  0  0  -
```
So exactly 20 more unordered triples are acute, giving 100 and thus 600 ordered outcomes. The minimum positive vertex dot product over all acute triples is 2. Maximum squared pair distance is 72974<271^2.

## Strengthening by small perturbations and recursive clusters

If each selected point is moved by Euclidean norm at most 1/1000, the change in each vertex dot product is bounded in absolute value by 4*271/1000+4/1000000<2. Every original acute label triple therefore stays acute, irrespective of individual perturbations. Uniform sampling from the union of ten equal sufficiently small disjoint balls already has genuine acute probability at least 3/5. This addresses even nonatomic sampling, without asserting convexity.

Let (p_i) be the displayed integer points and let independent digits I_k have a common law w on {0,...,9}. Define the compactly supported iid law of X=sum_{k>=0} lambda^k p_{I_k}, with lambda=10^-6. All digit tails after the first have norm <1/1000, since every point norm < 165 and 165 lambda/(1-lambda)<1/1000. Common prefixes cancel in differences, and rescaling preserves dot signs. If the first three labels are an acute triple, all tails remain acute; if all three labels agree, the remaining event is a scaled copy of the full probability. Hence, writing A(w) for the weighted probability of an acute triple of base labels and s(w)=sum_i w_i^3,
```
P >= A(w) + s(w) P, so P >= A(w)/(1-s(w)).
```
The same argument for N digit levels yields the explicit finite lower bound A(w)(1-s(w)^N)/(1-s(w)); for uniform w this tends to 20/33=0.606060..., and N=2 already gives 0.606 for 100 distinct points (the digit separation follows from the minimum base distance 2 and the tail bound). The infinite law is nonatomic because digit representation is unique and no digit has probability one.

A rational weighted improvement takes integer masses (10,10,11,11,9,9,10,10,10,10) divided by 100. Using the literal acute matrix above, the ordered acute weight numerator is 601440 and sum of cubed masses is 10120, both divided by 100^3. Thus
```
P >= 601440/(1000000-10120) = 5012/8249 > 0.60758.
```
This strengthening is a lower bound, not a proof of optimality. The exact finite base count and the weighted arithmetic are independently reproducible; the analytic tail bridge is stated here, not imported as a Lean axiom.

## Scope and prior evidence

- The source's maximum conjecture was about **all** common distributions, not merely rotationally invariant ones. Its two accessible answers include a statement that the question was open and a nonvalid informal 25% estimate using uniform sampling on an infinite plane; neither supplies a counterexample. Access 2026-12-15. The source's comments explicitly say uniform measures may approximate arbitrary distributions.
- [Jandhyala, Why the sphere beats the ball](https://vamshij.com/research/why-the-sphere-beats-the-ball/), October 2026, proves the 1/2 bound for rotationally invariant common laws in R^3 and explicitly describes the general MSE question as open. This restricted theorem is consistent with the new counterexample. [Greenwell fixed-radius dossier](../greenwell-concentric-sphere-triangles/README.md) contains the all-dimensional radial kernels and extrema. Neither solves unrestricted acute density.
- The five-point acute triangular bipyramid is a standard acute-set construction, and the general acute-set problem is distinct (it forbids every nonacute triple). The contribution is the particular integer construction and exact 100-of-120 acute-triple incidence, not the already-known iid-density disproof.
- The original targeted search missed Drivas–Retakh (2025), located by Agent5 above; the prior disproof is decisive.
- Hall's conjecture concerns uniform sampling from **convex regions**; the disconnected clustered sets here do not disprove it. The exact unrestricted supremum, including potential upper bounds and optimization of constructions, remains a mathematical open obligation.

## Reproduction

Use the pinned Lean source linked above with Lean 4.36.0-rc2:
```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true -o AcuteTriangle102.olean AcuteTriangle102.lean
LEAN_PATH=. leanchecker AcuteTriangle102
```
The Lean theorem `sphere_not_maximal` proves the strict rational inequality for the complete finite experiment. The real embedding of integer dot products and the finite iid counting interpretation are justified explicitly in the proof. No native_decide, sorry, external numerical solver or unverified angle evaluation is used. Alternative certificate; no new original-solution count.
