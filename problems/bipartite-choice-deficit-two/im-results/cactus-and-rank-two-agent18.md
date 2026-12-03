# All-deficit cactus theorem, rank-two extension, and one-list gluing

Agent18, 2026-12-03. Issue #2177. New partial theorem for Conjecture 8.2 and positive restricted versions of the disproved Conjecture 8.3. See [the general counterexample](weighted-extension-counterexample-agent18.md) and [all-size strengthening](weighted-extension-all-s-agent18.md). These are separate mathematical candidates; independent review and literal primary-source/priority gates pending. No new verified increment.

## 1. Statements

A family F of finite indexed s-element lists has transversal number tau(F), deficit delta(F)=|F|-tau(F), and W(F)=sum_T s^(-|T|) over inclusion-minimal hitting sets. The intersection graph G(F) has one vertex per indexed list and edges for nonempty intersections. Put p=1-e^(-1). A cactus is a graph whose blocks are edges, cycles or isolated vertices.

**Theorem A (cactus).** For every uniform indexed family F with cactus intersection graph, W(F)>=p^delta(F), strictly if delta>0. This permits arbitrary color multiplicity consistent with the cactus (in particular common colors in triangles), arbitrarily many overlapping lists, and arbitrarily large deficit. The bound is asymptotically sharp for each fixed deficit, already on disjoint unions of stars.

**Theorem B (restricted extension).** For F of lists of mass <=1, D a new list of total mass a<=1, W(F+D)>=(1-e^(-a))W(F) in either of these regimes:

1. Each color belongs to at most two lists in F+D.
2. D intersects at most two indexed lists of each connected component of G(F), with no restriction on color multiplicity in F.

The inequality is strict for a>0 and W(F)>0. In particular every step of adding lists within a cactus intersection graph has this property.

**Theorem C (one-list gluing).** Suppose F=F_L union F_R, where the families share exactly one indexed full row B, and no color occurs in a non-B row of F_L and a non-B row of F_R. Then W(F)>=W(F_L)W(F_R). This is unrestricted in color multiplicity and intersection graph. More precisely, if F is transversal-critical (every row deletion reduces tau), both sides are transversal-critical and delta(F)=delta(F_L)+delta(F_R).

Theorems B and C hold for arbitrary nonnegative real color masses, with a row mass <=1; C requires the common row to have mass exactly one. The cycle argument in Theorem A uses uniform lists, or weighted rows of mass one and the deficit of their positive-support hypergraph.

## 2. Component-local two-row extension: a new general case

We first recall the elementary monotonicity bound: adjoining a list of mass <=1 cannot increase W, and a family of such lists has W<=1 (empty family W=1). To see this, assign each new minimal transversal to one old minimal subset. The new one either equals that subset if it hits the new row, or is that subset plus one new-row color; the sum of assigned weights is at most the old subset weight. The assertion includes empty lists and zero masses.

Let D be contained in the old palette and intersect at most two old rows in total. Write w=W(F), v=W(F+D), w_h and w_m for weights of old minima hitting and missing D, respectively. If a=0 or w=0 the weak inequality is immediate. Otherwise let E=e^a. For each c in D of mass q_c set

    m_c = min_{i:c in A_i} mass(A_i intersect D),
    g_c = min(E,1/(1-m_c)),  A=sum_{c in D} q_c g_c,

with reciprocal at m_c=1 infinite.

For each old minimal U missing D and each c in D, choose deterministically a minimal transversal T of F+D contained in U+c. It has unique D-color c; put R=T-c. For fixed T, the preimages U-R are distinct minimal transversals of the old rows not hit by R, restricted outside D. Every element of U-R has an old private row relative to U not hit by R. Their weight is at most 1 by monotonicity. If T is old-minimal, its color c has an old private row and all residual rows contain c, so the residual weight is <=1-m_c. Therefore

    A*w_m <= sum_{T new-only} g_c*w(T)
            + sum_{T old-minimal, unique D-color c} g_c*(1-m_c)*w(T).

If A>=E-1, then g_c<=E<=1+A and g_c(1-m_c)<=1. Adding A*w_h gives A*w<=(1+A)*v, hence v/w>=A/(1+A)>=1-e^(-a).

To show A>=E-1, assign each c to a row attaining m_c, giving at most two groups of masses b_1,b_2 with b_1+b_2=a, m_c>=b_i for its group. Thus A>=sum_i b_i min(E,1/(1-b_i)). There are three cases:

- Both uncapped: by convexity the sum is >=a/(1-a/2)>e^a-1, using log((1+a/2)/(1-a/2))>a for a>0.
- Both capped: a*E>E-1, from 1-e^(-a)<a.
- One capped, the other b uncapped: put t=1-b>0. The sum is E*(a-1)+E*t+1/t-1 >= E*(a-1)+2*sqrt(E)-1 > E-1, using (1-a/2)e^(a/2)<1.

All strict comparisons hold for a>0. This proves the two-touched-row result, even if the old family contains arbitrarily many other rows and colors of arbitrarily high multiplicity.

## 3. Extension across disjoint old components

Let F split into components F_i of disjoint palettes, D_i its portion in each, and a_0 the mass of D outside the old palette. Put a_i=mass(D_i), w_i=W(F_i), v_i=W(F_i+D_i). Let M_i be the old weight missing D_i and N_i the sum, over old minimal T_i missing D_i, of w(T_i) times the mass of c in D_i such that T_i+c is minimal for F_i+D_i. Exact decomposition gives v_i=w_i-M_i+N_i. The decomposition is unique for new-only minima: their unique D-color can be deleted to recover an old minimal set. Moreover N_i<=a_i*M_i.

If a_i=0, take N_i=0, M_i=w_i, v_i=0. If M_i=0, every global old minimum hits D, hence no loss. Otherwise, new-only global minima likewise come from adding a unique D-color to a global old minimum missing D, so the exact global deficit is

    W(F)-W(F+D)=prod_i M_i * (1-a_0-sum_i N_i/M_i)
               <= (1-a_0)*prod_i (M_i-N_i).

The inequality is the elementary union bound (1-a_0)*prod(1-u_i)>=1-a_0-sum u_i with u_i=N_i/M_i in [0,1] and sum a_i+a_0<=1. Thus, whenever w_i>0,

    W(F+D)/W(F) >= 1-(1-a_0)*prod_i (1-v_i/w_i).       (1)

This proves Theorem B(2) by Section 2 applied inside each component, since 1-a_0<=e^(-a_0). The empty old family and zero-weight cases are immediate. The inequality is strict if a>0 and W(F)>0 because either the exterior factor is strict or at least one internal component factor is strict.

A cactus vertex has at most two neighbors in each component after its deletion: otherwise paths from three neighbors in that component would produce two distinct cycles sharing an edge incident with the vertex. The property is hereditary under vertex deletion. Thus all additions within a cactus satisfy B(2).

## 4. Rank-two extension and finite-neighbor gain

In Theorem B(1), every color of D meets at most one old row. Let z_i be the mass of D in old row i; exterior colors account for a-sum z_i. For each old minimal T missing D, selected colors (supports of size one or two) form a disjoint union of singleton rows, isolated edges, and stars with >=2 leaves. Indeed every selected support has a private row; an edge with both endpoints covered by other selected colors would be redundant. No two selected colors have the same support.

Call a row replaceable if it is the sole private old row of some selected color. These are precisely singleton rows and leaves of nontrivial stars; not centers or endpoints of isolated edges. Let Z(T)=sum of z_i over replaceable rows. The new-only minima are T+c precisely for c outside all replaceable rows, so

    W(F+D)=W(F)-sum_{T missing D} w(T)*(1-a+Z(T)).       (2)

If some z_i=1, every old minimum hits D and the conclusion is trivial. Otherwise consider replacing the selected color in any subset S of replaceable rows with a D-color from its row. Such a replacement preserves old minimality and all hits provided S does not contain all leaves of any one star. Remaining old colors retain their private rows; a replaced row is hit only by its new color. Distinct replaced rows are determined by the output D-colors. For a fixed output T', the sum of preimage choices at each replaced row is at most 1-z_i, since the original color there lies in A_i outside D. Weight charging, summing over S, therefore gives

    W(F) >= sum_{T missing D} w(T) L(T),
    L(T)=prod_{singleton i} 1/(1-z_i)
         *prod_{stars with leaf set R} [(1-prod_{i in R}z_i)/prod_{i in R}(1-z_i)].       (3)

For a group of d>=2 variables u_i in [0,1), log[(1-prod u_i)/prod(1-u_i)]>=sum u_i. In the logarithmic power series, the degree dr terms sum_i u_i^(dr)/(dr) dominate (prod u_i)^r/r by AM-GM. The degree-one terms remain; there is strictness if any u_i>0 (a positive term of degree>=2 not divisible by d). Singletons obey the same strict bound. Hence L(T)>=e^Z, strictly for Z>0. Since 1-a+Z<=e^(Z-a), strictly unless Z=a, (2)-(3) prove B(1) including strictness for a>0.

There is a stronger bound when D is full (a=1), has m old neighboring rows, and belongs to no 4-cycle of G(F+D). A forbidden full star-leaf group cannot have all z_i>0: two such leaves and their common center would create a 4-cycle through D. The numerator factors in (3) are then one. By AM-GM, L(T)>=1/prod_{replaceable i}(1-z_i)>= (1-Z/m)^(-m) for m>=1 (pad with zeros). Maximizing Z*(1-Z/m)^m on [0,1] gives

    W(F+D)/W(F) >= c_m = 1-(m/(m+1))^(m+1),           (4)

with c_0=1. In particular c_1=3/4, c_2=19/27. The proof of the no-4-cycle variant also works for arbitrary old color multiplicities when D colors are private to single old rows: any uncovered old row after multiple replacements would require at least two removed colors from distinct touched private rows, hence a common old neighbor and a forbidden 4-cycle. Thus all replacement subsets are allowed in that case.

## 5. One-row gluing identity

Let old family F_L have root B, let N be the nonroot rows on the other side, and let X=B intersect union(N), with mass a. By hypothesis X is private to B among old rows, and no nonroot row of either side shares colors with the other side. Replace the old-only portion of B by fresh private filler of mass 1-a when computing W(F_R), which changes no weight.

Define P as the weight of minimal transversals of F_L minus B that avoid B. Old minimal transversals using X have weight aP. Partition old minima avoiding X into those where some selected color has B as its only private old row (weight H), and those which are already minimal for F_L minus B (weight K). Removing that sole-private color from an H-transversal leaves a minimal set avoiding B, so H<=(1-a)P. Thus

    W(F_L)=aP+H+K.

For N let w_0 be the weight of minimal sets avoiding X, w_1=W(N), and C=W(N+X). The right-side family with the full root has W(F_R)=C+(1-a)w_0 (a root-filler color is selected exactly when the other colors avoid X). Exact global decomposition gives

    W(F)=P*C+H*w_0+K*w_1.                            (5)

To justify (5): when the old-only selection avoids B and is minimal for F_L minus B, the new side must cover X in addition to N, giving P*C. If an old-only selected color has sole private row B, the new side must avoid X to keep that color, giving H*w_0. If the old-only selection already minimally covers the nonroot old rows and hits B, then the new side is just a minimal hitting set of N, giving K*w_1. These cases are mutually exclusive and exhaustive.

The elementary one-color charge shows C>=a*w_0: charge every old minimal U of N missing X and each c in X to a minimal set T of N+X inside U+c. T contains unique X-color c; the residual preimage weight is <=1 by monotonicity, exactly as in Section 2 without g_c. Also w_1>=W(F_R) by monotonicity. Subtracting the product from (5) gives the exact nonnegative difference

    W(F)-W(F_L)*W(F_R)
      =(C-a*w_0)*((1-a)*P-H)+(w_1-W(F_R))*K >=0.

This proves C for all incidence multiplicities.

For the deficit claim put tau_i^0=tau(F_i minus B) and eps_i=tau(F_i)-tau_i^0 in {0,1}. Since the two nonroot palettes are disjoint, the exact formula is

    tau(F)=tau_L^0+tau_R^0+eps_L*eps_R.

Indeed a minimum nonroot hitting set on either side can hit B iff its eps is zero; if neither can, one extra color suffices and is necessary. It follows that delta(F_L)+delta(F_R)-delta(F)=(1-eps_L)*(1-eps_R). If F is transversal-critical, B is essential, so eps_L=eps_R=1 and deficits add. For any row v on the left other than B, after deleting v the right eps remains 1, so the difference in global tau equals the difference in left tau. Hence criticality of F implies criticality on both sides, including B.

## 6. Odd cycles: all sizes, self-contained finite certificate at five

For rank-two incidences, tau=n-nu(G): selected pair supports can cover the endpoints of a maximum matching, then one color per unmatched row suffices; conversely a minimal cover is a star partition, and selecting one edge from each nonsingleton star gives a matching of size n-|T|. Thus delta=nu. For C_(2m+1) it equals m.

For m>=3 start with m pairwise disjoint (alternating) rows. Add the remaining m+1 rows in an order with one having one old neighbor and m having two old neighbors: the remaining vertices consist of m-1 independent vertices and one adjacent pair. No 4-cycle occurs in the intersection graph. By (4),

    W(C_(2m+1)) >= (3/4)*(19/27)^m > p^m,             (6)

since (3/4)*(19/27)^3=6859/26244>(1719/2719)^3 and 19/27>1719/2719>p (use e<2719/1000 by its elementary series).

For C3 without common color, let x,y,z be the three pair masses, and t=x+y+z, q=xy+xz+yz, r=xyz. The exact star-cover polynomial after inserting private masses is W=1-t+t^2-t*q+r. We have q<=t^2/3, and for t>=1 each x,y,z>=t-1 by the row constraints. Thus W>=1-t+t^2-t^3/3+max(0,t-1)^3. This lower envelope decreases to t=1 and increases thereafter (derivatives -(t-1)^2 and 2(t-1)^2), giving W>=2/3>p. No exact optimum is claimed here.

For C5 write x_i for edge masses cyclically and y_i=1-x_(i-1)-x_i for private masses. A minimal cover is a partition into singleton tiles (y_i), adjacent pairs (x_i), and consecutive triple stars (x_i*x_(i+1)). The feasible polytope x>=0,x_i+x_(i+1)<=1 has 12 vertices: 11 incidence vectors of matchings (including empty) and the all-half vector. To prove this, a fractional-coordinate component joined by tight adjacent-sum equations is a path unless all five fractional coordinates form the tight odd cycle. On a path alternate small positive and negative perturbations, preserving active constraints and both directions feasible, so such a point is not extreme. On the full tight odd cycle every coordinate is 1/2.

Write x as a convex combination of these 12 vertices, with coordinates lambda_j, and homogenize the tile polynomial to degree five using sum lambda=1. The accompanying exact coefficient checker uses scaled (2*x,2*y) integral vertex data, expands each tile product with the required factors of 2 and sum lambda, and verifies all binom(16,5)=4368 coefficients divided by their multinomial coefficients and 2^5. Their minimum is **13/30**, hence W(C5)>=13/30>p^2. This is a fixed finite rational certificate, not an optimization claim. The earlier unrestricted deficit-two theorem would also suffice for this cycle.

## 7. Absolute deficit: critical core and cactus blocks

Let H be inclusion-minimal among subfamilies with tau(H)=tau(F). Every row deletion reduces tau by exactly one, so H is transversal-critical. Add the omitted rows back one at a time; all intermediate tau equal tau(F) by monotonicity. Each addition increases delta by one and, within a cactus, Theorem B(2) costs strictly less than a factor p in the sense W_new>p*W_old.

It remains to prove the bound for H. Disconnected components have disjoint palettes, so their weights multiply and deficits add; criticality holds in each. Split a connected cactus at cut rows and use Theorem C. Every resulting block is transversal-critical, and deficits add at every split. A two-vertex edge block is not critical (tau=1 before and after either deletion). An even-cycle block has rank-two incidences, tau=m on 2m vertices and also tau=m after one vertex is deleted, so is not critical. A triangle with a common color likewise has tau=1 both before and after a deletion, and is not critical. Thus the only nontrivial blocks are odd cycles without common colors, all rank two. Singleton blocks have W=1, delta=0. Section 6 proves W>p^delta for each nontrivial critical block, and C then gives W(H)>=p^delta(H). Adding back the deleted rows proves Theorem A. Strictness follows if delta>0. For sharpness at fixed delta, take disjoint unions of delta stars with s leaves: center meets each leaf in one distinct color, leaves have s-1 additional private colors. Each star contributes 1-(1-1/s)^s, tending to p.

## 8. General rank-two reduction and remaining problem

Even without the cactus hypothesis, the same critical-core argument applies to a rank-two family by B(1). A connected rank-two core is critical iff its graph is factor-critical in the matching sense (or, equivalently here, deleting every vertex preserves matching number). One may obtain the required factor-critical component reduction without this equivalence: take an inclusion-maximal Tutte-Berge maximizing set S. Its remaining components are odd and factor-critical. Indeed adding a vertex of an even component does not decrease the deficiency, contradicting maximality. For an odd component H not factor-critical, some H-v has no perfect matching; Tutte's theorem gives Y with o(H-v-Y)>=|Y|+2, and adjoining v,Y to S does not decrease the deficiency, also a contradiction. Thus

    nu(G)=|S|+sum_components (|H|-1)/2.

Each row addition from S costs at least p by B(1). The connected factor-critical components decompose at cut rows into factor-critical blocks by the criticality/deficit part of C (or by the parity of the components after deleting an articulation). Hence the full rank-two conjecture reduces to uniform weight lower bounds for 2-connected odd factor-critical graphs. All odd cycles are now solved and the gluing also handles arbitrary cactus assemblies. Arbitrary dense factor-critical blocks remain an open obligation; no claim of the full rank-two or unrestricted conjecture is made.

## Reproduction

[Exact Python replay](../sims/cactus-and-rank-two-agent18.py) uses only standard library, independently checks 150 literal rank-two extensions and the no-C4 bound, 120 literal arbitrary-incidence one-root gluings, and the complete 4368-coefficient C5 certificate. The proofs outside the finite C5 calculation are analytic. The tests do not stand in for the proofs. Independent review and primary-source/priority remain pending.
