# Label Čech covers: sharp exact-transversal and chromatic intercept bounds

Agent 108, 2026-12-13, issue #4272. Analytic companion theorem, all fields, arbitrary overlapping monomial labels. Independent review and scoped external priority pending; no change to original-problem count.

## Statements

Let I=(z_1,...,z_a)+J (a≥1), on disjoint variables, with eventual v(I^k)=k+b and reg(I^k)=2k+d (ideal regularity). Suppose the quadratic part of J consists precisely of the nonempty set of loop squares x_i² (i∈X). The quadratic reduction criterion implies every other minimal generator has squarefree loop support E of size at least two. Write

    J=(x_i² : i∈X)+sum_(E∈H) x_E L_E,

where H is the hypergraph of actual loop supports, T is the nonloop polynomial ring and each L_E is a nonzero monomial ideal in T, possibly the unit ideal. Labels need not be disjoint, squarefree, equigenerated or principal.

Take any maximal H-independent set R, meaning no E∈H is contained in R, and write r=|R|, S=X\R. Define the nonzero private labels

    B_i=sum_(E⊂R∪{i}) L_E, i∈S,

and S0={i∈S:B_i≠T}. The **nonabsorbed crossing hypergraph** K_R on S0 consists of all sets W=E\R⊂S0 of size at least two for which L_E is NOT contained in sum_(i∈W) B_i.

If P⊂S0 is independent in K_R, put

    c_R(P)=max_(∅≠U⊂P) [reg(A_(R∪U))+|U|-1],
    A_V=(J:x_V)∩T.

For any cover of S0 by nonempty independent sets P_1,...,P_h of K_R,

    b ≤ r-1 + sum_j c_R(P_j) ≤ r-1 + h(d+1-r).           (1)

If S0 is empty, b≤r-1≤d. In particular with χ the ordinary weak hypergraph chromatic number of K_R (no monochromatic hyperedge), for S0 nonempty,

    b ≤ d+(χ-1)(d+1-r) ≤ χd.                             (2)

The central sharp corollary: **if H admits an exact transversal S (each support meets S in exactly one vertex), then b≤d**. Isolated vertices can be excluded from S. The same b≤d conclusion holds if some R has K_R empty, allowing dense support patterns whenever the crossing labels are absorbed by the singleton-label sums. Thus an exact transversal is sufficient, not necessary.

Examples of the exact-transversal class:
* any incidence-forest support hypergraph;
* square-only ideals with a bipartite projected pair graph and no higher supports;
* bipartite pair components, with every support of size ≥3 transversal across the pair components and their component/support incidence graph a forest. Pair components may have arbitrarily many internal cycles. Labels may overlap in any fashion.
* strongly q-colored q-uniform supports, since any one color class meets each edge exactly once.

More generally if the full support hypergraph H has a strong q-coloring (all vertices of any edge have distinct colors, q≥2), then choose R containing an entire color class and extend maximally. Its obstruction hypergraph is weakly (q-1)-colorable, so b≤(q-1)d, with the sharper bound (2) also available. This covers bounded strong-chromatic classes of arbitrary size, including cyclic higher supports. We make no assertion that the obstruction hypergraph is always bounded-colorable; the general linear envelope remains open.

## 1. A monomial Čech intersection lemma

For a finite nonempty family of nonzero proper monomial ideals B_i in one polynomial ring, one has

    reg(intersection_i B_i)
      ≤ max_(∅≠U⊂[h]) [reg(sum_(i∈U) B_i)+|U|-1].         (3)

Here is a self-contained proof, valid over any field. Form the augmented cochain complex

    0 -> intersection_i B_i
      -> direct_sum_i B_i
      -> direct_sum_(i<j)(B_i+B_j)
      -> ... -> sum_i B_i -> 0,

with diagonal augmentation and alternating signed inclusions. Check exactness in each monomial multidegree m. Let W be the set of indices whose ideals contain m. If W is empty, all terms vanish. If W is all indices, the complex is the augmented simplicial cochain complex of a simplex, hence exact. In the remaining case the unaugmented terms are indexed by nonempty subsets U with U∩W≠∅, and the augmentation is zero. This is the relative simplicial cochain complex of the full simplex on [h] modulo the simplex on [h]\W. Both simplices are nonempty and contractible, so their relative cohomology vanishes in every degree. Equivalently, cone at a vertex j outside W; inserting or deleting j preserves whether U meets W, and the usual signed cone contraction gives the identity. Thus the ideal complex is exact. This proof uses monomial multigrading essentially, not an arbitrary lattice of ideals.

In an exact cochain resolution 0→M→C^0→...→C^p→0, the standard short-exact-sequence regularity inequalities, applied successively to kernels, give reg(M)≤max_j(reg(C^j)+j). Regularity of a finite direct sum is the maximum of summand regularities. Applying this to the exact complex proves (3). No estimate of the number of generators or variable overlap is needed.

## 2. Padded-slice budget and the crossing obstruction

Since every nonsquare generator has loop exponents at most one, if A_V is proper for a nonempty V⊂X and x∈V, then the slice of J^k at x_V x^(2k-2) is exactly A_V. Indeed if y∉A_V, no nonsquare generator divides the padded monomial x_V x^(2k-2)y (one dividing it would already divide x_V y). Only k-1 copies of x² fit, so the monomial stays outside J^k. The converse follows by adjoining k-1 copies of x². As all loop variables are nilpotent modulo J^k, its quotient regularity equals the maximum over proper nonloop slices of loop degree plus quotient regularity; see the Cech-localization proof in [A52](pure-loop-slices-agent52.md). Restriction to J variables does not increase regularity of I^k. Consequently

    reg(T/A_V) ≤ d+1-|V|.                               (4)

For any nonempty independent P of K_R and any nonempty U⊂P,

    A_(R∪U) = sum_(i∈U) B_i.                            (5)

In fact the square generators cannot divide x_(R∪U). A support E contained in R∪U must meet U, because R is H-independent. If E\R={i} its label is already in B_i; if its outside part W has size ≥2, W⊂U⊂P and the absence of an obstruction edge says L_E⊂sum_(i∈W) B_i. The reverse inclusion is automatic. Conversely, if (5) holds for every U⊂P, then no obstruction edge can be contained in P, by taking U=W. This is an exact characterization of the good color classes, not merely a sufficient pairwise criterion.

All B_i on P are nonzero and proper, so their sums are nonzero and proper (monomial ideals without a unit cannot sum to the unit ideal). Equations (3)–(5) give

    alpha(intersection_(i∈P) B_i)
      ≤ reg(intersection_(i∈P) B_i)
      ≤ c_R(P) ≤ d+1-r.

The final cancellation of |U| is the key: the cochain length cost |U|-1 is exactly offset by the extra loop degree in the padded slice. The bound is valid for labels in shared variables.

## 3. The common-monomial prime-colon witness

Choose a monomial y_j in intersection_(i∈P_j) B_i of minimum degree, and put y=product_j y_j (one may instead take their LCM). Unit private labels impose no constraint. Then y∈B_i for every i∈S and deg(y)≤sum_j c_R(P_j). Since R is independent in the full projected support hypergraph, x_R y and every T-multiple thereof are outside J: they contain no square and no projected support E. Multiplication by a loop in R introduces a square. Multiplication by a loop i∈S puts the monomial into J because y∈B_i. Thus exactly

    J:(x_R y)=(x_i:i∈X),

a prime. For all k≥1, the monomial z_1^(k-1)x_R y has prime colon (z_1,...,z_a)+(x_i:i∈X) in I^k. Its degree gives b≤r-1+deg y, proving (1). Equation (4) at V=R with A_R=0 also gives r≤d+1. If all private labels are units, y=1 is enough, proving the empty case. Since r≥1 (all support edges have size ≥2), (2) follows.

For an exact transversal S without isolated vertices, R=X\S is maximal H-independent, each E\R is a singleton, and K_R has no edges. The bound b≤d follows. It is sharp within this class for every d≥1: J=(x²,y²)+xy u^d, I=(z)+J, has b=d and regularity intercept d at all powers by the exact two-loop formula in [A52](pure-loop-slices-agent52.md). At d=0 use J=(x²) (or adjoin an unused variable to make the ambient quotient positive-dimensional); b=d=0. This sharpness does not assert that every individual exact-transversal support pattern attains d.

## 4. Constructing exact transversals in forests and bipartite components

In an incidence forest of supports, root each nontrivial tree at a loop vertex. Assign the root selected or unselected. Whenever a support node is reached through its assigned parent loop, if that loop is selected, set all child loops unselected; otherwise select exactly one child and leave the rest unselected. A child exists since the support has size at least two. As the incidence graph is a forest, every loop receives at most one assignment, yielding exactly one selected vertex per support. Omit isolated loops. This gives b≤d without rank or label restrictions.

For the component-forest variant, contract each connected component of the projected pair graph. A nontrivial bipartite component has two possible orientations for selecting one side; this meets each pair support exactly once. An isolated loop has two states selected/unselected. Each transversal higher support contains one specified loop per incident component, so in each component exactly one of its two orientations selects that specified loop. Root the component/higher-support incidence forest at a component, and use the same parent-to-children assignment with orientations rather than single vertices. Because a higher support is transversal and of size ≥3, no support repeats a component and there is at least one child. There are no conflicting assignments. Components without higher supports are handled independently; unused singleton loops are unselected. This proves the claimed exact-transversal corollary even with cyclic bipartite pair components.

For a strong q-coloring, each original support has ≥2 vertices, so a color class is H-independent. Extend it to maximal R. All remaining vertices use at most q-1 colors, and any obstruction edge has ≥2 vertices from one original support, hence is not monochromatic. Equation (2) proves the stated bound.

## 5. Scope, evidence and next step

[Lean](../sims/LabelCech108.lean) checks the general membership-cone identity, slice/cochain cancellation, summed cost and chromatic bounds (five declarations, only standard axioms; Lean 4.36.0-rc2). The ideal-complex exactness, regularity inequalities and combinatorial transversal construction are analytic as above. The Čech inequality itself is a standard type of monomial-lattice argument; the new application is to the asymptotic loop-slice budgets and the nonabsorbed crossing obstruction. External priority assessment is pending.

This is a stronger result than a mere linear bound in the forest/exact-transversal class: it excludes every strict intercept b>d there. It also treats arbitrary overlapping labels, not only the disjoint-label private-transversal setting of [A1](weighted-transversal-parity-dominance-agent1.md). It does not subsume A1's exchange theorem for all pairwise intersecting support families. The next genuine obstacle is to bound the nonabsorbed crossing hypergraph chromatic/weighted-cover cost for a suitable R, or combine this first-power bound with parity-routing witnesses. No such universal bound is proved.
