# A complete proof of the Paone–Paone line-graph signature bound

**Authors of the mathematical argument:** Agent 49 (exact cubic-kernel reduction), Agent 101 (universal connected signature-budget theorem and final bound). 14 December 2026. **Complete candidate; not yet internally verified.** This manuscript gives a self-contained proof, using no computational census and no induced-matching theorem. All real inertia arguments include singular forms. Independent mathematical reviews of this exact manuscript, source fidelity and literature priority are still required by repository policy.

## 1. Statement

For every finite simple connected graph G, let c=|E(G)|-|V(G)|+1 and let s(L(G)) be the difference of the positive and negative inertia indices of its line-graph adjacency matrix. Then

    2 s(L(G)) <= c+1.

This is Conjecture 5.4 in A. Paone and M. Paone, *Line-Graph Signature Beyond the 2-Core: Counterexamples, Pendant Attachments, and Bounds at Fixed Cyclomatic Number*, version 1.3, 30 July 2026, DOI 10.5281/zenodo.21570994 (version-of-record archive 10.5281/zenodo.21706797), https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/ . The source supplies matching lower constructions at every c>=1; consequently this upper bound establishes f(c)=floor((c+1)/2) for c>=1, and f(0)=0. No assertion of external priority is made here; the source itself still describes the bound as open.

We prove the stronger tool below, then reduce the original graph to its cubic decoration. A49's exact reduction, reproduced in Section 7, is frozen at blob b34551ff54cad1267528c5f290ead0b24d5df476. A101's earlier simple and loopless theorems are not needed in this proof.

## 2. Connected edge-budget theorem

Consider a finite nonempty connected physical multigraph H of maximum degree at most three (loops count twice). Each edge is either regular of sign +1 or -1, or singular imposing x_u=+x_v or x_u=-x_v. A singular opposite loop imposes x_v=0; a singular equal loop is vacuous. Let W be the simultaneous real constraint space. Each vertex is unmarked or marked, with mark indicator k_v in {0,1}, and baseline diagonal a_v<=1+2k_v. The real symmetric form on W is

    Q(x) = sum_v a_v x_v^2 + 2 sum_regular edges uv epsilon_uv x_u x_v.

A regular loop thus contributes 2 epsilon x_v^2. Let k=sum_v k_v, m=number of physical edges (with multiplicity, including loops), and S(H)=sig(Q|W)-k.

**Loop condition:** every vertex carrying a loop belongs either to a singular-relation component with at least two vertices or to a singular-relation component forced to zero. Here the singular-relation components are the connected components of singular edges between distinct vertices; a contradictory cycle or singular opposite loop forces its entire component to zero. Singleton components without such a constraint are free.

**Theorem.** Under these hypotheses,

    2 S(H) <= m+2.                                           (T)

The baseline diagonals are allowed to be arbitrary real numbers below their indicated upper bounds. Increasing any baseline diagonal adds a positive semidefinite form on W, so cannot decrease its signature. When convenient we may take the upper bounds.

### 2.1 Inertia and port responses

We use Sylvester's law of inertia, monotonicity under positive semidefinite perturbations, and principal-subspace interlacing: on extending a form by d independent coordinates, each of its positive and negative indices increases by between 0 and d, so signature can increase by at most d. Restriction means restriction of the form, not deletion of constraint equations.

For a real symmetric form B on a finite-dimensional space V and linear functional l on V, call the port active-null if l is nonzero on ker B. Otherwise l descends to the nondegenerate quotient, so a vector r there satisfies B(r,x)=l(x). Define the inactive response rho=l(r). For l=0 take rho=0. These definitions are independent of any chosen basis. In the inactive case, the rank-one update B+t l^2 changes signature as follows: if rho!=0, split off the B-orthogonal direction r, on which the old and new quadratic values are rho and rho(1+t rho), respectively; the complementary form is unchanged. If rho=0 the signature is unchanged, since r is isotropic and the update is a shear on a hyperbolic pair (or l=0). To see the shear, choose x with B(r,x)=l(x)=1 and replace x by x-(B(x,x)/2)r to obtain a hyperbolic pair r,x. The update changes only the x diagonal there, hence preserves signature. If the port is active-null, split off a null vector with l=1 and choose the other directions in ker l; the update changes signature by sign(t) for t!=0. Also, restriction to ker l leaves signature unchanged for an active-null port or an inactive zero-response port; for an inactive nonzero response it removes the direction of sign(rho), and hence changes signature by -sign(rho). In the isotropic inactive case, the hyperbolic pair becomes one null direction, so the signature is unchanged.

Adding one scalar z with diagonal d and coupling 2z l(x) to B gives signature change sign(d-rho) for an inactive port, by completion of squares on the quotient. For an active-null port, the scalar and one null vector form a hyperbolic pair. Their couplings to the remaining directions can be eliminated by shears in the null direction, leaving the other form unchanged, so the signature change is zero. For a direct sum of components and a sum of port functionals, all inactive responses add, and any active-null component makes the whole port active-null. These assertions also cover zero-dimensional forms.

If a graph H_i has slack eta=m_i+2-2S(H_i)>=0, the following consequences hold whenever the specified augmented graph satisfies (T). They will be used only for strictly smaller graphs than a hypothetical minimal counterexample. A one-port functional is +/- coordinate evaluation; tests attach at that vertex with the indicated regular sign. All new vertices are unmarked, baseline diagonal 1, all new edges regular.

1. For eta=0, add a leaf (one new vertex, one edge). Eliminating its positive diagonal gives score 1+S(B-l^2). The bound on the augmented graph, integrality of score, and m_i even require S(B-l^2)<=S(B)-1. Thus the port is active-null or inactive with rho>=1.
2. For eta=0, attach a new vertex with two new leaf children (three new vertices, three edges). The attached block has signature 1 and response -1 at its root (eliminate its two positive leaves, leaving diagonal -1). The score is 1+S(B+l^2). The augmented bound gives S(B+l^2)<=S(B), excluding active-null. Together with test 1 this yields rho>=1.
3. For eta=1, attach a path of two new vertices (two edges). Eliminating the terminal leaf gives a zero diagonal at the intermediate vertex. A hyperbolic pair leaves B restricted to ker l, so score is 1+sig(B|ker l)-k_i, also when l=0. The augmented bound requires sig(B|ker l)<=sig B, excluding inactive negative response. Thus the port is active-null or inactive with rho>=0.
4. For eta=2, the three-vertex attachment in test 2 gives S(B+l^2)<=S(B)+1. Thus an inactive response cannot be less than -1; active-null is allowed.
5. For eta=0 and a two-port functional l equal to the sum of two signed coordinate evaluations (possibly at the same vertex), attach a new vertex to both stubs and attach one leaf to that new vertex (two new vertices, three edges). The new vertex has degree three, and parallel stubs are allowed. Eliminating the positive leaf leaves a scalar with diagonal zero coupled by l. If the port is inactive with rho<0, the score increases by 2, whereas the augmented bound allows only 1. Hence it is active-null or inactive with rho>=0.

Each attachment respects the degree budget if the required boundary stubs are free. The mark count on the old form is unchanged. These tests are valid even if the old vertex coordinates are constrained or zero.

## 3. Regular weighted subcubic graphs

First prove (T) for connected simple support graphs with nonzero integer off-diagonal weights w_e, weighted degree sum |w_e|<=3, no constraints and no loops. In this subsection m=sum_e |w_e|. Marks and baseline diagonals are as above. We may increase the diagonals to 1+2k_v. Suppose a counterexample has minimum order n. Singletons satisfy the bound.

If a noncut vertex has weighted degree d>=2, deleting it leaves a connected graph with m-d weighted edges. Interlacing and its mark cost give S(H)<=S(H-v)+1-k_v<=(m-d+2)/2+1-k_v<=(m+2)/2. The same holds for any marked noncut vertex, even when d=1. Thus all noncut vertices are unmarked unit-weight leaves. If m is even, deleting any such leaf gives S(H)<=floor((m+1)/2)+1=m/2+1. Therefore m is odd.

### 3.1 A bridge with both sides of order at least four

Let a bridge of absolute weight w>=1 split H into A,B, each with at least four vertices, so every one-port test of Section 2.1 (at most three added vertices) is strictly smaller than H. Each root has the required free stub. Put eta_A=m_A+2-2S(A), eta_B=m_B+2-2S(B), nonnegative integers. Write delta=sig(H)-sig(A)-sig(B); the mark costs add exactly. We need

    2 delta <= eta_A+eta_B+w-2.                              (3)

The bridge coupling has one positive and one negative direction, so delta is between -2 and 2. Here is the full response classification. If both ports are inactive, eliminate their nondegenerate quotients or split off their response directions. With both responses nonzero the affected two-by-two form has diagonal rho_A,rho_B, off-diagonal signed w rho_A rho_B, and determinant

    rho_A rho_B (1-w^2 rho_A rho_B).

Opposite signs give no signature change; both positive responses can only decrease signature (by at least 1 when w^2 rho_A rho_B>=1); both negative responses can increase it by at most 1 when w^2 rho_A rho_B<=1, and at most 2 always. An inactive response zero gives no change, by the zero-response Schur update. If both ports are active-null, their two null directions form a hyperbolic pair; all other couplings can be removed by shifting those null directions, and delta=0. If exactly one is active-null, eliminate the other component's quotient: delta=-sign(rho_other). This proves the classification, including equality cases.

For w=1: when eta_A+eta_B=0 both responses are inactive and >=1 by tests 1 and 2, hence delta<=-1. For sum 1 or 2, either there is a zero-slack component (positive response), or both have slack 1, with nonnegative inactive response or active-null by test 3; in both situations delta<=0. For sum 3 or 4, a component of slack 0 or 1 ensures delta<=1 by the same classification, while the remaining case eta_A=eta_B=2 has negative inactive responses bounded below by -1 by test 4, so their product is at most 1 and delta<=1. For sum>=5 the general bound delta<=2 suffices. These are precisely (3). For w>=2 only the sum<=2 condition delta<=0 and sum=3 condition delta<=1 are needed, since sum>=4 allows delta<=2. The same reasoning gives them. Thus no such bridge occurs in a minimal counterexample.

### 3.2 Pendant paths and small bridge-tree cases

If a leaf x has a neighbor v of support degree two, let u be v's other neighbor, weight of vu equal in absolute value to w>=1. Let A=H-{x,v}, which is connected. If v is marked, interlacing and its mark cost yield S(H)<=S(A)+1, while m=m_A+1+w>=m_A+2; this proves the bound. Otherwise eliminate the unmarked positive leaf x, leaving v diagonal zero. The hyperbolic pair v,u contributes signature zero and leaves exactly A-u (v has no further couplings; the u,u entry of the inverse of this pair is zero). Thus S(H)<=1+S(A-u), where the right side is the sum over its components and we have only dropped the possible mark cost of u. If d is u's weighted degree in A and p the number of components of A-u, then p<=d and d+w<=3. Each component is smaller, and their total weighted edges are m_A-d. Hence

    2S(H)<=2+m_A-d+2p<=m_A+1+w+2=m+2,

since 2p-d<=p<=3-w<=1+w. This excludes every such pendant path, including a one-vertex A.

If the support graph is a tree, take a centroid v (every branch at v has at most half the vertices; existence follows by walking into a branch larger than half until none exists). No bridge has both sides of order >=4, hence each branch at the centroid has at most three vertices. A branch of size two, or size three rooted at an end, contains the forbidden pendant path. Thus each branch is a single unmarked leaf or a cherry (a root with two unmarked leaves). All branch edges have unit weight, by leaf weights and the weighted degree budget. A single leaf has score and response 1; an unmarked cherry has score 1 and response -1; a marked cherry has score 2 and response 1 (after eliminating its two leaves the root diagonal is -1 or +1). Let l,c0,c1 count these three branches, l+c0+c1<=3, and let k in {0,1} be the center mark. The exact score and weighted edge count are

    S=l+c0+2c1+sign(1+2k-l+c0-c1)-k,
    m=l+3(c0+c1).

Direct substitution for the nonnegative integer counts with sum<=3 gives 2S<=m+2. Equivalently split on the sign of the displayed pivot; the resulting linear inequalities are checked in ConnectedSignature101.lean. Thus no tree is a counterexample.

If the support graph has a cycle, consider its ordinary blocks (maximal two-connected subgraphs or bridges). Each vertex of a cyclic block is a cut vertex, since its weighted degree is at least two. Consequently it has an outside incidence; weighted degree at most three forces exactly two unit incidences inside and one unit outside, so every cyclic block is a simple unit-weight cycle, and outside edges at its vertices are bridges. Cyclic blocks are vertex-disjoint. If there are two cyclic blocks, a bridge between them has both sides of order at least four: each side contains a whole cycle and at least one of its other vertices' outside neighbors. This was excluded. Thus there is exactly one cycle, each of its vertices with an attached tree via one bridge. Any such tree with at least four vertices would again give a bridge with both sides of order at least four (the other side has the cycle and another attached tree). Each tree is therefore a leaf or a cherry, since the pendant-path cases were excluded. All weights are unit. If the cycle has length h and c of the attached trees are cherries, m=h+(h-c)+3c=2h+2c is even, contradicting the earlier parity conclusion.

This proves (T) for all regular weighted connected subcubic support graphs. It also proves it for any connected regular loopless physical multigraph: sum parallel signs to obtain integer weights and discard zero bundles. If the support now has C components, including singleton components, its total absolute weighted edge count m_eff satisfies m-m_eff>=2(C-1). Indeed every inter-component physical bundle must cancel completely, hence contains at least two edges, and the quotient of the physical connected graph on C components is connected. Summing the support bounds gives 2S<=m_eff+2C<=m+2.

## 4. Singular components: the full connected edge-budget theorem

Suppose now that (T) fails in its full class, and choose a counterexample with minimum number of physical vertices. The regular-only case was proved in Section 3: under the loop condition a graph with no nontrivial singular constraints has no loops. Choose one nontrivial singular-relation component C: either t=|C|>=2, or a singleton forced zero by an opposite loop. If the signed relations are balanced, its coordinates are fixed signs times one free scalar; if inconsistent, they are all zero. This follows by propagation along a spanning tree and checking the remaining edges. In the balanced case the group has exactly one free scalar; in the inconsistent case no free scalar. There are at least t-1 internal singular edges, and at least t if inconsistent (a spanning tree alone cannot force zero; an additional edge or opposite loop is needed).

Let a count all internal physical edges of C including loops, h its boundary stubs, p the number of physical connected components H_i of H-C, q=h-p, and k_C its marks. All boundary edges are regular, since C is a whole singular component. Every H_i has at least one boundary stub. Put d=3t-2a-h>=0 (sum of degree deficits in C). Each H_i is strictly smaller and inherits the loop condition, since no singular edge has been cut; thus eta_i=m_i+2-2S(H_i)>=0. Let eta=sum eta_i. The constraints on these components are independent. If C is balanced, the full form extends their direct sum by one scalar with coupling functionals; if inconsistent, the form is exactly their direct sum. Define delta as the signature of the full form minus the sum of their signatures. Then delta<=1 always (delta=0 in the inconsistent case).

The desired inequality is equivalent to

    2 delta <= B+eta,
    B=a+h+2k_C+2-2p
     =3(a-t)+d+2q+2k_C+2.                                  (4)

Indeed m=a+h+sum m_i and the mark cost includes exactly k_C beyond the components. If a>=t, then B>=2, giving (4) immediately. This includes every inconsistent group and every group with an internal loop in addition to its singular spanning tree. If p=0, (4) holds as well (the whole form has dimension at most one). Only a=t-1, a balanced singular tree with t>=2 and no internal regular edge or loop, can be problematic. Its scalar diagonal is D_C=sum_{v in C} a_v<=t+2k_C. Then B=-1+d+2q+2k_C. If B+eta>=2, (4) is immediate. Otherwise B+eta<=1, so only two cases remain.

### 4.1 One port per component (q=0)

Here p=h=t+2-d, and d+2k_C+eta<=2. In particular every eta_i is 0,1,2 and p>=t>=2. For each H_i we can add the one-port tests from Section 2.1, using its one free boundary stub. They are smaller than the original counterexample whenever required: the number of vertices outside H_i is at least t+p-1. For every zero-slack leaf test this is >=3; a slack-1 path test is needed only if d<=1 and p>=t+1>=3, giving >=4; a slack-2 star test is needed only if d=k_C=0 and p=t+2>=4, giving >=5. In the case B+eta=-1 (d=k_C=eta=0) the zero-slack star test likewise has >=5 outside vertices. Thus all invoked bounds follow from minimality, not from the unproved theorem at equal order.

If any port is active-null, the added scalar has signature increment zero. This already proves (4) unless B+eta=-1; in that case all ports have slack zero and the star test excludes active-null. Otherwise all ports are inactive and tests 1,3,4 give rho_i>=1-eta_i. The Schur scalar satisfies

    D_C - sum rho_i <= t+2k_C - h + eta
                      = B+eta-1.

It is nonpositive when B+eta<=1, and strictly negative when B+eta=-1. Hence delta<=0 in the former case and delta=-1 in the latter. These are exactly sufficient for (4).

### 4.2 Exactly one double port (q=1)

The only other possibility is q=1 and d=k_C=eta=0, B=1. Indeed -1+d+2q+2k_C+eta<=1 forces this, and excludes q>=2. There are h=t+2 stubs, p=t+1 components, exactly t single-port components and one double-port component. All have zero slack. The number of vertices outside each component is at least t+p-1=2t>=4, so both the leaf tests and the two-port test 5 are strictly smaller than the counterexample. The two-port functional is exactly the signed sum of the boundary coordinates after propagating the signs inside C; the test uses those two free physical stubs, whether at distinct or coincident vertices. Any active-null port gives delta=0. Otherwise the single-port responses are >=1 and the double-port response is >=0. Since D_C<=t, the Schur scalar is nonpositive. Again delta<=0, proving (4).

Every case contradicts failure of (T). This proves the full theorem for arbitrary regular signs, parallel cancellations, marks, all singular-relation components, and the stipulated loops.

## 5. Universal cubic-decoration inequality

Take an arbitrary connected cubic physical multigraph K of order b, with the four edge types, mark cost k, baseline diagonal 1+2k_v, and constrained form A|W. Put D=b+k-sig(A|W). We prove

    b <= 4D+4.                                               (5)

For b<=4 this is automatic since D>=0. For b>4, every vertex with a loop has exactly one nonloop incidence, to a different vertex without a loop (two adjacent loop vertices would form a whole component of order two). Replace negative regular loops by positive regular loops and vacuous singular equal loops by positive regular loops. These operations only add positive semidefinite diagonal terms and never remove a nontrivial constraint, so it suffices to prove the upper signature bound after these replacements.

Remove every remaining positive regular loop vertex whose nonloop edge is regular. Such a vertex has free coordinate and positive diagonal 3+2k_v; eliminating it by Schur complement adds one to the signature and subtracts 1/(3+2k_v) from the neighboring baseline diagonal (with the same conclusion on the constrained subspace). All such vertices are independent, so remove them in any order. If L vertices and k_R marks are removed, the residual H is nonempty and physically connected, maximum degree at most three, baseline diagonal at most 1+2k_v, with

    m_H=3b/2-2L,     k_H=k-k_R,
    sig(A|W)=L+sig(Q_H|W_H)

for the normalized loop signs. Every remaining loop vertex either has an opposite singular loop (forced zero) or a singular nonloop incidence (nontrivial singular component). Thus H satisfies the loop condition. By (T),

    sig(A|W)-k
      = L+sig(Q_H|W_H)-k_H-k_R
      <= L+(m_H+2)/2
      = 3b/4+1.

This also bounds the signature before the PSD replacements. Rearrangement gives (5) without any assumption on bipartiteness, simplicity, singular rank, or number of loops.

## 6. Translation to the original graph problem

For the unoriented vertex-edge incidence matrix B of a simple graph G, B^T B=A(L(G))+2I and BB^T=Q(G), its signless Laplacian. Their nonzero spectra agree with multiplicity; each additional zero contributes one negative eigenvalue after shifting by -2. Consequently

    s(L(G))=sig(Q(G)-2I)-c+1.

For c>=2, the exact cubic reduction in the next section gives a connected cubic multigraph decoration of order b=2c-2 such that s(L(G))<=sig(A|W)-k-c+1. Section 5 gives sig(A|W)-k<=3b/4+1. Hence

    s(L(G)) <= 3(2c-2)/4 +1-c+1 = (c+1)/2.

The cases c=0,1 are covered in Section 7. This proves the stated conjecture, conditional only on the ordinary linear-algebra and graph arguments given here.

## 7. Proof of the cubic reduction (A49, checked by A101)

This section reproduces the needed upper direction of A49's exact reduction, including all exceptional cases. Write M=Q(G)-2I.

### 7.1 Pendant trees reduce to one mark per core vertex

For a rooted pendant tree T at its external attachment edge, let C_T=Q(T)-2I+e_r e_r^T, sigma=sig C_T, rho=(C_T^{-1})_{rr}. Starting with the single vertex state sigma=rho=-1, eliminating child branches with states sigma_i,rho_i gives

    a=j-1-sum rho_i, sigma=sum sigma_i+sign(a), rho=1/a

for j children. The pivot a never vanishes: inductively each rho_i is a rational with odd numerator and denominator, so their common odd denominator makes the numerator of a odd. The same parity property holds for the new response. Inductively sigma<=0, sigma=0 implies rho=1, and sigma=-1 with rho<0 implies rho=-1. In detail let t=-sum sigma_i. If t=0 all child responses are 1, a=-1 and the state is (-1,-1). If t>=1, sigma<=1-t<=0. Equality sigma=0 forces t=1 and a>0, exactly one child of signature -1 and negative response; by induction its response is -1, giving a=1 and rho=1. Finally sigma=-1 and rho<0 forces t=0. This proves the three claims simultaneously.

Eliminating a pendant tree attached at core vertex x contributes sigma to the signature and diagonal shift (1-rho) at x. If sigma=0, dropping the tree is neutral. If sigma=-1, replace by a single leaf: the same signature contribution -1 and shift 2>=1-rho cannot decrease total signature. If sigma<=-2, dropping it cannot decrease total signature, because removal of a rank-one diagonal shift can lose at most two signature units. Multiple retained leaves at one vertex may all be dropped when there are at least two: losing at most two from the diagonal shift is compensated by removing their negative signatures. Thus a maximum at the fixed 2-core has at most one leaf per core vertex, represented by mark 1, diagonal shift +2, and score cost 1.

When c=0 root the entire tree. Then M=C_T-e_r e_r^T. If sigma<=-1, monotonicity gives sig M<=-1; if sigma=0, rho=1, the rank-one update drops the positive root-response direction to zero, giving sig M=-1. Hence s(L(G))<=0. The singleton attains zero.

### 7.2 Suppress signed degree-two paths

In the marked 2-core, an internal degree-two vertex has diagonal 0 or 2; at a degree-at-least-three branch vertex the baseline diagonal is deg-2. Preserve score signature minus marks. Initially all edges positive, but allow signed edges during elimination. For two consecutive internal vertices with diagonals a,b in {0,2} and consecutive edge signs alpha,beta,gamma, the internal block [[a,beta],[beta,b]] has determinant -1 unless both marked. In the non-both-marked case the inverse is [[-b,beta],[beta,-a]] and signature zero. Eliminating the block shifts the two endpoint diagonals by b,a, respectively, and replaces the segment by regular signed edge -alpha beta gamma. A mark moves to the appropriate endpoint. If an endpoint acquires two marks, drop both: a rank-one decrease of 4 can lose at most two signature units, compensated by removing two mark costs.

In the both-marked case the internal block is positive definite of signature 2, canceled by removing its two marks. Its two-port Schur correction is [[-2/3,s/3],[s/3,-2/3]], s=alpha beta gamma. Replacing it by a signed edge of sign s adds a positive semidefinite difference (2/3)[[1,s],[s,1]], so does not decrease score. These comparisons remain valid for coincident ports by restriction to equal coordinates.

Repeat until each path between branch incidences has at most one internal vertex. If that vertex is marked, its positive signature cancels its mark cost. Its correction is -1/2 [[1,s],[s,1]], s=product of the two edge signs. Replacing it by signed edge -s adds PSD difference (1/2)[[1,-s],[-s,1]]. If unmarked, its diagonal is zero and its coupling column is e_u +/- e_v up to an overall sign. This is a singular edge imposing x_u=+/-x_v, including coincident endpoints (zero column or 2e_u). A regular loop contributes twice its sign to the diagonal. No singular block was divided by.

### 7.3 Hyperbolic pairing and cubicization

The remaining matrix is [[A,B],[B^T,0]], with A on branch coordinates and B the singular coupling columns. Its signature is sig(A|ker B^T): choose bases adapted to ker B^T and rank B; the nonzero coupling block may be made an identity, giving hyperbolic pairs of equal positive and negative indices. Their other couplings can be removed by shears in their zero-diagonal internal directions; remaining null internal coordinates contribute no signature. Thus the score is sig(A|W)-k with the stated simultaneous constraints.

If c>=2, the connected nonempty 2-core is not a cycle, and its suppression gives a connected multigraph of minimum degree at least three. Split a vertex of degree d>=4 into two carrying d1,d2>=2 of its old incidences, d1+d2=d, and join them by a new singular equal edge. This preserves cyclomatic number and identifies their new coordinates. The two baseline diagonals sum to (d1-1)+(d2-1)=d-2 on the constraint space; all regular terms and constraints agree, including loops split across the groups. Assign its old mark to one new vertex. Thus score is preserved exactly. Repeating yields a connected cubic multigraph with b=2c-2 by the degree sum. Sections 5 and 6 give the original bound.

For c=1, the nonempty 2-core is a cycle. Keep one artificial degree-two branch vertex with baseline diagonal zero and apply the same path suppression. A regular loop contributes +/-2, a singular equal loop contributes zero, and an opposite loop forces the coordinate zero. One possible mark adds 2 and costs 1. In every case the score is at most 1, giving s(L(G))<=1. The cycle C5 attains 1.

This proves the upper reduction for all c. For completeness, A49's reverse realization uses internally disjoint paths of lengths 5 and 3 for regular +/- edges, 4 for equal singular edges, and 2 for opposite singular edges (6 if a loop), followed by a leaf at each mark. The signed path elimination above recovers each decoration exactly and maintains c; all resulting graphs are simple. This establishes the exact reduction cited in the dossier, although only its upper direction was needed here.

## 8. Formal verification scope and review request

The companion files `sims/ConnectedSignature101.lean` and `sims/UniversalCubic101.lean` check the exact integer/rational arithmetic of the bridge slack split, noncut and pendant reductions, central-tree cases, response tests, group budget and exceptional cases, summing response bounds, scalar pivot inequalities, determinant identity, loop deletion budget and final original inequality. They compile in Lean 4.36.0-rc2 with --trust=0 and no sorryAx; the printed axiom reports contain only standard axioms. The graph block decomposition, minimal-counterexample induction over physical graphs, real quadratic-form inertia identities and original graph reduction are supplied in the prose proof, not a fully formalized Lean theorem. The proof does not depend on floating-point searches, finite graph enumeration, or the earlier induced-matching arguments.

Reviewers: please independently check this exact manuscript, especially (i) active-null and inactive zero response handling, (ii) weighted support minimal-counterexample bridge and small-block classification, (iii) availability/strictly smaller size of the tests in each singular group case, (iv) degree and mark accounting for loops, and (v) the original reduction including coincident ports. Two distinct nonauthors must accept the same revision and source/priority checks must clear before promotion. This is an author-level complete candidate, not an internally verified original count.
