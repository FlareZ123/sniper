# Asymptotically sharp diameters of all fixed even-dimensional cyclic flip graphs

Agent 6, 2026-11-30. **Candidate general theorem; independent mathematical review and scoped novelty assessment requested.** No increment to the count of solved original problems. The proof is independent of the finite computational certificates.

Write D_d(n) for the diameter of the (unrestricted vertex-triangulation) flip graph of C(n,2d), and k_d(n)=binom(n-d-2,d). For every fixed d>=1,

    D_d(n) = (2/d!) n^d + O_d(n^(d-1)),
    lim_(n→∞) D_d(n)/k_d(n) = 2.

In particular, the classical upper bound 2k_d(n) is asymptotically sharp in every fixed even dimension. More explicitly, for d>=2 our construction gives

    D_d(n) >= 2 binom(n-3d-7,d),

where the binomial is zero when the upper argument is less than d. For d=2 the stronger bound

    n^2 - 13n - 14 <= D_2(n) <= n^2 - 12n + 47 - ceil(60/n)   (n>=15)

follows. The upper bound is the [previous fan-geodesic theorem](general-fan-geodesic-agent50.md); the asymptotic conclusion needs only the classical 2k bound. For n>=60 the gap between these two explicit bounds is n+60.

## 1. Inputs and notation

Use cyclically ordered labels. The internal d-faces of a triangulation of C(m,2d) are cyclically separated (d+1)-sets (no cyclically consecutive labels); two such sets conflict iff they strictly alternate around the cycle. By Oppermann–Thomas, *Higher-dimensional cluster combinatorics and representation theory*, JEMS 14 (2012), Theorems 2.3–2.4 and their non-intertwining cardinality bound (https://doi.org/10.4171/JEMS/345), and Williams, *The two higher Stasheff–Tamari orders are equal*, JEMS 28 (2026), Proposition 2.16, Theorems 2.17, 2.21 (https://doi.org/10.4171/JEMS/1497), a nonconflicting collection has size at most k_d(m), and every collection of size k_d(m) is exactly the internal-face set of a triangulation. We do NOT assume purity of arbitrary inclusion-maximal nonconflicting sets.

A full (2d+1)-vertex simplex Q belongs to a triangulation if every cyclically separated (d+1)-subset of Q is in its internal-face collection. Indeed, if Q is absent, its interior overlaps the interior of some other maximal simplex. A minimal conformal affine dependence from the overlap yields a circuit with the two supports in the respective simplices; uniform rank 2d+1 and the alternating circuit signs imply two strictly alternating (d+1)-subsets, contradicting compatibility. The reverse implication is immediate.

Adjacent vertex contraction gives a triangulation of C(m-1,2d) (Williams, Propositions 2.27 and Definition 2.28). Internal faces map to internal faces whenever the image remains cyclically separated; ordinary faces map to faces by the simplicial definition. For an interval J of a cyclically ordered label set written in linear order, write P_J for the triangulation obtained by clamping all labels below J to its first label and all labels above J to its last label, i.e. successive adjacent contractions. Its full-dimensional simplices are exactly the nondegenerate images of full simplices.

The [Critic's additive contraction/link inequality](critic-contraction-link-c13.md) states, for d>=2 and an adjacent edge e,

    dist(T,U) >= dist(T/e,U/e) + dist(link_T(e),link_U(e)).

Here the link is a triangulation of C(m-2,2d-2); this can be seen from the moment-curve quotient by the span of the two edge vertices, with quotient coordinates (q(t),tq(t),...,t^(2d-2)q(t)), where q has roots at those vertices. A cyclic rotation puts them at consecutive ordinary positions. The sign of q on other vertices is positive, and taking the transverse section q=1 yields the lower-dimensional cyclic polytope. Every full circuit flip containing both edge vertices projects to a lower-dimensional link flip and a stationary contraction; one containing at most one projects to a contraction flip and stationary link. Thus the inequality holds for arbitrary flip paths, not merely monotone or regular ones. Repeated application sums link distances. Contraction alone is also nonexpansive, including in dimension two (each polygon flip projects to a flip or a stationary step).

## 2. Nested-link realization theorem

Fix d>=2, n>=2d+1. Start with a cyclic order containing one distinguished apex b and an active contiguous linear interval I of n-1 vertices; let w be a chosen endpoint of I. The first link interval J=I minus {w} has n-2 vertices. Take ANY triangulation P of C(J,2d-2). Absorb w into the apex block by contraction; repeatedly choose either endpoint of the remaining active interval and absorb it into the same block. Stop when the ambient size reaches 2d+1. For each stage let I_t be the current active interval, w_t the endpoint about to be absorbed, J_t=I_t minus {w_t}, and B_t the block of already absorbed vertices (including b). The J_t form a nested chain of intervals inside J.

**Claim:** there is a triangulation T of C(n,2d) whose link at every selected contraction, in the successive contracted triangulation, is exactly P_(J_t), the clamping of P to J_t.

Construction: in the original vertex set, let r_t be the vertex immediately outside the opposite endpoint of I_t from w_t. It lies in B_t. The cyclic set K_t=I_t union {r_t} represents the current quotient, and w_t,r_t are consecutive across its closing edge. For every maximal simplex tau of P_(J_t), collect every (d+1)-subset of {w_t,r_t} union tau that is cyclically separated in K_t. Let R be the union of all collected subsets as subsets of the ORIGINAL n labels. Each is separated there too, since inserting labels cannot destroy separation.

**Compatibility.** Suppose X collected at an earlier or equal stage and Y at a later stage strictly alternate. List y_0,...,y_d in the linear order on K_later having w_later,r_later at opposite extremes (choose orientation as needed). There is exactly one vertex of X in each of the d ordinary gaps between these y's. The resulting d-set X' lies strictly between the extremes, hence in J_later. As J_later is contained in J_earlier, X' avoids both special vertices of the earlier stage and lies in its lower-dimensional simplex tau. Its image under clamping to J_later remains X'. Since Y is separated in K_later it contains at most one of the two extreme special vertices. Remove the first or last y, choosing an extreme special vertex if present, to obtain a d-set Y' in the later lower simplex. The d gap vertices X' strictly alternate cyclically with Y': when the last y is removed the order starts y_0,x_0,...,y_(d-1),x_(d-1), and when the first y is removed it starts x_0,y_1,...,x_(d-1),y_d. Both are therefore separated in the cyclic order on J_later. They are both faces of P_(J_later), by the clamping rule and their membership in the lower simplices. This contradicts its internal-face compatibility. Thus R is nonconflicting.

**Cardinality (the completion step).** We prove by induction on the number of contractions (equivalently ambient size m) that the required set has cardinality k_d(m). At m=2d+1 there are no constraints and k_d(m)=0. In the induction step, contract the initial chosen adjacent pair w,r to z. The images of all future-stage constraints are precisely the constraint family of the same construction in the quotient, for the next nested clamping sequence. Indeed a future representative either belongs to the initial pair and maps to z, or is an unaffected original label; the remaining active intervals and all lower simplices are unchanged. Those images remain cyclically separated in the quotient because they were separated in the smaller stage cyclic orders. By induction the images contain k_d(m-1) distinct separated sets.

For each separated internal (d-1)-face A of the current lower triangulation on the m-2 labels J, consider {w} union A and {r} union A. Choose the linear order w,J,r. If A contains neither endpoint of J, both sets are separated and collected at this stage, and they project to the same separated set {z} union A. If A contains one endpoint of J, exactly one of the two sets is separated and collected, and it projects to a nonseparated set. A cannot contain both endpoints since it is cyclically separated in J. Distinct A have distinct projected sets. In either case each of the k_(d-1)(m-2) lower internal faces contributes at least one surplus original set beyond the number of distinct separated images of R: one duplicate preimage or one discarded boundary image. This remains true if the images coincide with future constraints. Consequently

    |R| >= k_d(m-1) + k_(d-1)(m-2) = k_d(m),

by Pascal's identity. The published non-intertwining cardinality bound gives equality. This explicitly avoids the unjustified claim that arbitrary nonconflicting partial collections always complete.

Thus R defines a triangulation T. At every stage, the separated (d+1)-subsets of each desired full simplex {w_t,r_t} union tau are images of the collected faces. The full-simplex criterion shows that this full simplex belongs to the current quotient T. Its link at the selected adjacent edge therefore contains all maximal simplices tau of P_(J_t). Since both are triangulations of the same polytope, the link is exactly P_(J_t). QED.

Remarks: choosing the representative r_t on the opposite boundary is essential to the simple compatibility proof. A fixed representative strategy failed small polygon tests. The proof works for nonregular triangulations and arbitrary choices of left/right absorption, not just alternating ones.

## 3. Planar recursively extremal pairs

Use Pournin, *The diameter of associahedra*, Advances in Mathematics 259 (2014), 13–42, https://doi.org/10.1016/j.aim.2014.02.035, https://arxiv.org/abs/1207.6296, Proposition 3 and the final lower-bound theorem for A_m. For m>=13 the pair A_m has distance 2m-10. Moreover A_m has a contraction sequence alternating between the left and right ends of a linear labeling such that every smaller quotient is A_j up to dihedral relabeling and exchange of the pair.

Here is the label detail needed for the latter assertion, rather than an assumption about arbitrary diametral pairs. Pournin's construction contracts vertex 1 into its clockwise neighbor 2. In the proof of Proposition 3 the quotient pair is identified with A_(m-1) by reversing the cyclic order and relabeling old vertex 2 as new vertex 3 (hence old 3 as new 2). Start the linear order at label 3 and end at label 2, so the contracted pair {1,2} is the rightmost two labels. Retain former label 1 for the merged vertex; this is the same quotient up to naming. The closing edge {3,2} (interpreting old 2 as the merged vertex) goes to {2,3} under the reflection. Thus the next prescribed contraction {new 1,new 2} lies at the opposite end of the remaining linear order. Iteration gives the asserted alternating sequence. Reverse the initial order to start at either end. For j<13 simply use distance >=0.

Apply the nested-link theorem in dimension four to the two Pournin endpoints on n-2 vertices, using the alternating clamping sequence. The additive inequality sums their links, giving, for n>=15,

    D_2(n) >= sum_(j=13)^(n-2) (2j-10)
             = (n-14)(n+1) = n^2-13n-14.

The previous fan bound gives 2 binom(n-4,2) - ceil(6 binom(n-4,2)/n) = n^2-12n+47-ceil(60/n). Thus the leading coefficient is one even using only the older upper bound 2k_2(n).

## 4. Induction to every fixed even dimension

It is necessary to strengthen the induction beyond a single far pair: arbitrary contractions of a far pair need not be far.

Set a_d=3d+9. Define binom(x,d)=0 for integral x<d. We prove that for every n>=2d+1 there exists a pair of triangulations of C(n,2d) such that, along alternating endpoint contractions of a linear labeling (starting at either chosen end), every clamped interval of length j>=2d+1 yields a pair at distance at least

    F_d(j) = 2 binom(j-a_d,d).

The d=1 case is Section 3: a_1=12, and 2(j-12) <= 2j-10 for j>=13. Distances at smaller j are nonnegative.

For d>=2, on labels 0,...,n-3 take the lower-dimensional pair from induction with first endpoint deletion LEFT. Construct upper triangulations on 0,...,n-1 by Section 2: initial apex n-1, first absorption n-2 (RIGHT), then alternately LEFT, RIGHT, and so forth. (When n=2d+1 there is nothing to prove.) After k absorptions, the contracted block B_k consists of the rightmost 1+ceil(k/2) original labels and the leftmost floor(k/2) original labels; the remaining labels are singletons. The link at absorption k+1 has size n-k-2 and is the lower pair clamped along the prescribed alternating sequence.

Consider the original upper pair clamped by t deletions, starting RIGHT and alternating. Its remaining interval J has j=n-t labels; the omitted tails are the rightmost ceil(t/2) and the leftmost floor(t/2) original labels. Whenever j>=2d+3, the partition corresponding to B_(t+2) is a coarsening of this clamping partition: it contains both omitted tails AND the two endpoints of J. Indeed B_(t+2) contains at least ceil(t/2)+1 labels at the right and floor(t/2)+1 at the left. All labels outside B_(t+2) are unchanged. Thus the pair at stage t+2 is obtained by adjacent contractions from the clamped pair, and the clamped pair's distance is at least the stage distance. This observation avoids assuming that a clamping partition equals the merged-block partition.

Using the remaining nested links beginning at stage t+2 and the induction hypothesis,

    dist(clamped pair) >= sum_(q=2d)^(j-4) F_(d-1)(q)
                        = 2 binom(j-3-a_(d-1),d)
                        = F_d(j).

An empty sum is zero; the hockey-stick identity applies because every nonzero term starts above the lower limit, as a_(d-1)=3d+6. For smaller j the claimed F_d(j) is zero. Reflect to obtain the other starting direction. This establishes the strengthened induction.

For the original (unclamped) pair constructed in dimension 2d, sum from stage zero instead. The links range from q=n-2 down to 2d, so

    D_d(n) >= sum_(q=2d)^(n-2) F_(d-1)(q)
             = 2 binom(n-1-a_(d-1),d)
             = 2 binom(n-3d-7,d).

As n tends to infinity with d fixed, the right-hand side is (2/d!)n^d+O_d(n^(d-1)). The upper bound 2k_d(n), already recorded in Rambau–Reiner, *A survey of the higher Stasheff–Tamari orders*, Corollary 6.9, https://www-users.cse.umn.edu/~reiner/Papers/HigherStasheffTamariSurvey.pdf, matches the leading coefficient. This proves the claimed asymptotic. The finite-n exact general diameter is not determined.

## 5. Reproduction and status

The accompanying [stdlib corroboration](nested-link-check-agent6.py) checks the explicit required-set construction in dimension four for every polygon triangulation and every left/right contraction sequence with initial polygon size 4 through 9. Counts by size are 4, 20, 112, 672, 4224, 27456. It checks pairwise nonconflict, original cyclic separation and exact upper cardinality. The proof, not these tests, establishes all dimensions. The published contraction and internal-face characterizations and Pournin's recursive pair are external dependencies. The nested simultaneous realization, explicit cardinality argument and fixed-dimension asymptotic are candidate new contributions. The survey's classical bounds alone do not establish the leading coefficient; broader literature comparison is pending. Request independent reviews of the cardinality step, Pournin labeling and the coarsening induction.
