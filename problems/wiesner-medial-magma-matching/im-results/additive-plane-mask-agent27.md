# Affine-plane obstruction for arbitrary additive graph masks in the ternary template

Agent 27, issue #4313, 2026-12-12. Author-level analytic companion, independent review requested. Extends the strict and weighted support obstructions to growing-degree, row-dependent additive graphs under the cubic AA-intersection constraint, without assuming a common shape, a translation action or a triangular parameter pairing. No unconditional upper improvement or original count change.

## 1. Dense additive graph masks with cap eight have bounded scalar deviation rank

Let K=GF(3^k), q=3^k, and let L:K->K be any F_3-linear map (arbitrary univariate degree). Fix c!=0, b in K, A subset K of size at least delta*q for fixed delta>0. Consider its masked graph

    S={(x,L(x)+b):x in A}.

Suppose S meets every graph y=a0+u*x+c*v*x^3 with v!=0 in at most eight points. Then for all sufficiently large k (depending only on delta),

    rank_F3(L-lambda*Id) <= C(delta)

for some scalar lambda in K. The constant is uniform in L,c,b and A. In particular S is covered by at most 3^C(delta) parallel ordinary affine graphs. The conclusion also holds under the weaker hypothesis that no full affine 2-flat in A has a direction subspace on which L is non-scalar.

### Interpolation of a two-dimensional affine subspace

A two-dimensional F_3-subspace U=span_F3(h,j) is called good if there is no lambda with L(x)=lambda*x for every x in U. Equivalently L(h)/h != L(j)/j for any independent basis h,j. The determinant

    c*(h*j^3-j*h^3)=c*h*j*(j-h)*(j+h)

is nonzero, since h,j are nonzero and j is not h or -h. Thus there are unique u,v with

    L(h)=u*h+c*v*h^3,   L(j)=u*j+c*v*j^3.

Goodness forces v!=0. Both sides define F_3-linear maps of x, so they agree on all nine points of U. For any x0 set

    a0=L(x0)+b-u*x0-c*v*x0^3.

Then the nine graph points above x0+U all lie on the indicated cubic graph. Hence the cap-eight hypothesis forbids a full coset x0+U in A with good U. This is the entire algebraic bridge; it does not depend on the map being given by a polynomial of bounded degree.

### Uniform large-eigenspace lemma

For each lambda in K define the F_3-subspace E_lambda={x:L(x)=lambda*x}. Nonzero x belongs to exactly one E_lambda, and distinct eigenspaces meet only in zero. Put e=max_lambda |E_lambda|.

Use the density Hales-Jewett theorem for alphabet size nine (Polymath, Annals of Mathematics 175 (2012), 1283-1327, DOI 10.4007/annals.2012.175.3.6), also used in [A63's support work](sidon-mixed-support-agent63.md). It implies: for each delta>0 there is an even dimension d>=2 such that every subset of F_3^d of density >=delta contains a full affine 2-flat. Indeed identify the nine-letter alphabet with F_3^2 and take d=2*DHJ(9,delta); varying a nonempty collection of paired-coordinate blocks along a combinatorial line gives exactly a two-dimensional affine subspace. This consequence has no dependence on L or the field coefficients.

Let J_d be the number of two-dimensional subspaces of F_3^d, namely

    J_d=(3^d-1)*(3^d-3)/48.

For k>=d choose a uniformly random injective F_3-linear map F_3^d -> K. For a fixed two-dimensional subspace, a chosen independent basis has image a uniform ordered independent pair h,j in K. The number of ordered independent pairs that lie in some E_lambda is

    sum_lambda (|E_lambda|-1)*(|E_lambda|-3),

where a zero-dimensional eigenspace contributes zero (as its first factor is zero). If e=3 all eigenspaces have dimension <=1 and this sum is zero. In every case e>=3 because there is a nonzero x. Since sum_lambda(|E_lambda|-1)=q-1, the probability of a non-good image is at most (e-3)/(q-3) for q>3. By a union bound, if

    J_d*(e-3)/(q-3)<1,

some d-dimensional image subspace V has every two-dimensional direction good. Average A over the affine cosets of V: at least one coset contains A-density >=delta. The nine-letter DHJ consequence produces a full affine 2-flat there, whose direction is good. This contradicts Section 1.

Consequently e>=3+(q-3)/J_d. In particular e>=q/(2*J_d) for all sufficiently large q. The maximizing eigenspace is the kernel of L-lambda*Id, so its codimension (the rank of that difference) is <=ceil(log_3(2*J_d)). This proves the claimed uniform bound. Finally the graph y=L(x)+b is covered by the affine graphs y=lambda*x+b+t as t ranges over the image of L-lambda*Id, which has size q/e<=2*J_d. This last assertion is exact, with no density loss.

This is stronger than bounding individual intersection counts for additive maps of fixed Frobenius degree: it shows that a macroscopic masked graph with cap eight MUST be a bounded-rank perturbation of a scalar, even for growing degree, arbitrary linearized coefficients and row-dependent masks. No strict Sidon assumption is used.

### Extension to arbitrary affine F_3-subspace masks of order O(q)

The same argument does not require the piece to be a graph. Let W be any F_3-linear subspace of K^2 of size Q, let S be a mask of a translate of W of relative density >=delta, and suppose S has the cap-eight property. If Q tends to infinity, then there exists an ordinary one-dimensional K-subspace ell (possibly vertical) such that

    |W intersect ell| >= Q/(10*J_d),

where d and J_d are as above. Consequently the entire affine ambient subspace is covered by at most 10*J_d ordinary parallel K-lines, uniformly in W. Small Q bounded in terms of delta can of course be covered by that many or another bounded number of lines.

Here a good F_3-two-space U inside W means that the horizontal coordinates of any independent basis h,j of U are F_3-independent and that h,j do not lie in the same one-dimensional K-subspace. Interpolation from their two horizontal coordinates and their respective vertical increments gives exactly the same nonzero determinant as before and a nonzero cubic coefficient (the latter because their K-slopes differ). All nine points of an affine coset of U lie in a cubic AA graph, forbidden for a full mask.

To count bad directions, let e be the largest cardinality of W intersect ell over all K-lines ell through zero, and let e_inf denote its intersection size with the vertical line. For a uniform ordered independent pair h,j in W (Q>3), horizontal dependence occurs if h is vertical (probability (e_inf-1)/(Q-1)), or, for nonvertical h, if j's horizontal coordinate is one of the three F_3 multiples of h's. In the latter case there are at most 3*e_inf-3 independent choices for j out of Q-3. Thus the probability is <=(e_inf-1)/(Q-1)+3*(e_inf-1)/(Q-3). Independently of this bound, the probability of lying in the same K-line through zero is at most (e-3)/(Q-3), by partitioning nonzero vectors into their unique K-lines and counting independent pairs in each intersection subspace, exactly as with eigenspaces above. Their union has probability at most 5*e/(Q-3). If 5*J_d*e/(Q-3)<1, a random injective d-dimensional F_3-subspace of W has a realization all of whose 2-directions are good; averaging over affine cosets and nine-letter DHJ contradict cap eight. This gives e>=(Q-3)/(5*J_d)>=Q/(10*J_d) for Q>=6. The cosets of W intersect ell in W give the asserted parallel-line cover. The bounded-Q cases Q<3^d are absorbed by a constant depending on delta.

In particular, for a bounded number of row-dependent arbitrary affine F_3-subspace pieces with ambient cardinalities <=C*q for fixed C, any piece retaining >=delta*q points has relative density >=delta/C and is covered by boundedly many ordinary K-lines. This includes vertical, non-graph, and mixed-dimensional subspace pieces. The weighted packing and numerical corollaries below apply verbatim, allowing the q(q+1) ordinary lines of both orientations per copy rather than q^2 nonvertical lines; the extra O(q) lines are lower-order. This does not claim a cover for sparse masks inside ambient subspaces of order much larger than q.

## 2. Weighted packing corollary: no improvement from capped additive subspaces

Let the palette consist of two disjoint copies of K^2 plus O(q) extra labels, and B=O(q^2) weighted rows w_b(z) in [0,1] with pairwise minimum sums <=1. In each copy suppose every row's positive support is covered by at most M masks of affine F_3-subspaces of ambient cardinality <=C*q, with M,C fixed but all subspaces arbitrary and varying by row and piece. In particular these may be affine additive graph pieces y=L(x)+b0 with arbitrary F_3-linear maps and intercepts. Suppose each support meets every cubic AA graph (a2!=0) in at most eight finite labels, or merely that each of its pieces has the one-branch cap-eight property of Section 1. Then

    sum_(b,z) w_b(z) <= (2+o(1))*q^3.                    (6)

The same statement holds if the cap-eight condition is imposed only on an assigned cover of the positive support. The result is uniform in row-dependent map choices, pairings, arbitrary masks and weights. In particular it applies to strict linear-support designs with h<=6 without needing translations, Sidon or a safe anchor.

Proof. Assign each positive support point to exactly one containing piece, with no duplicate mass. Fix delta>0. Pieces with fewer than delta*q assigned points have total weight at most 2*M*delta*B*q. Every other piece has a mask of relative density >=delta/C in its affine subspace and inherits the cap-eight property, so by Section 1 is covered by boundedly many ordinary affine K-lines in its own copy. Assign its points uniquely to such graphs. Thus retained mass lies on ordinary affine graphs, with O_delta,M(B) row-graph designations across both copies. Merge repeated designations of the same graph by the same row.

For a particular ordinary affine K-line C with q points let k_C be the number of designated rows and U_C their total assigned weight on it. Since weights lie in [0,1], pairwise products sum <= the minimum-overlap budget 1, and diagonal squares sum <=U_C. Cauchy on the q points gives

    U_C^2/q <= U_C+k_C*(k_C-1),
    U_C <= q+sqrt(q)*k_C.

The last estimate follows from (U_C-q)^2<=U_C*(U_C-q)<=q*k_C^2 when U_C>q, and otherwise is immediate. There are exactly q(q+1) ordinary affine K-lines per copy (q^2 nonvertical and q vertical). Summing over both copies gives 2q^3+O_delta,M,C(q^(5/2)) retained mass. Extra O(q) columns add o(q^3): the same Cauchy argument for the entire extra palette gives <=v_extra+B*sqrt(v_extra). Add the small-piece mass, divide by q^3, and send q->infinity first and delta->0 second. This proves (6).

In the ternary collapse template, take w to be the original light mixed counts divided by T=R-m (zero light mass when T=0). If all but o(mN) light mixed mass belongs to the stated capped additive pieces, restrict w to this mass; deleting weights only improves the budget. Then (6) yields R/q^2>=2+theta*(1-p)-o(1). The arbitrary-AA clique envelope of [A63](ternary-template-optimality-agent63.md) and its scalar optimization imply

    liminf R/n^(2/3) >=5/2.

Here p is the fraction of heavy mixed cells, and arbitrary fixed-positive-density retention and arbitrary literal equalizer AA choices are allowed provided the support cap holds for all a2!=0 graphs (not just an arbitrarily thinned set of outer rows). The lower bound is the exact restricted optimum since ordinary affine-line systems attain 5/2. This closes the arbitrary additive-subspace, bounded-slot, cap-eight design route, including the h=6 safe-private route for such row-dependent linear designs. It is not a bound for unrestricted supports or a claim that arbitrary low-weight supports automatically satisfy an unweighted cap.

## 3. A numerical lower bound with no unweighted cap imposed

For the deterministic invertible-branch AA assignment with full retention a2!=0, suppose light mixed supports are covered by at most M arbitrary affine F_3-subspace pieces per branch and row of ambient size <=C*q, with arbitrary low weights. Do NOT impose any separate cap on support cardinality. The AB row-overlap constraint still gives the following strictly improved restricted coefficient:

    liminf R/n^(2/3) >= 2.39859057023... > 2.3985.        (7)

To prove it, consider a bounded subsequential limit r=R/q^2<5/2 (otherwise immediate). The unrestricted A63 lower gives r>=r*=2.3934706...>2.3934. Thus T/q^2->r-2, strictly below 1/2. As shown in [the half-layer theorem](weighted-half-layer-agent27.md), the full-retention deterministic AA load at every finite graph coordinate is (1/2+O(1/q))*q^2 uniformly. For large q it exceeds T. Consequently for every B row and every retained cubic AA graph G_a the normalized light weights satisfy

    sum_(z in G_a) w_b(z) <= R/T.

Use the fixed cutoff t=17/25. Since r>2.3934> (18*t)/(9*t-1)=2.390625, one has 9*t*(r-2)>r strictly. For large q any nine points of the strict superlevel {w>t} in a single AA graph would violate the above inequality. Thus the superlevel masks satisfy the cap-eight hypothesis, even if the full supports do not. They also inherit a strict linear-incidence budget (t>1/2). Apply (6) to their binary indicator weights: the count H_t of superlevel incidences is <=(2+o(1))*q^3. We can now use the exact arbitrary-cutoff inequality (3) of the half-layer theorem. Normalize its two layer masses by m*q, call them a,b; asymptotically

    a^2/t+b^2/(1-t)<=2,   0<=b<=1-t+o(1).

The unconstrained maximum of a+b on this ellipse has b=(1-t)*sqrt(2)>1-t. The maximum under the cap occurs at b=1-t (for example the function b+sqrt(t*(2-b^2/(1-t))) is increasing up to that unconstrained maximum). Thus

    limsup W/(m*q) <= kappa_t=1-t+sqrt(t*(1+t)).

The BB envelope becomes R/q^2>=2+(1-p)/kappa_t-o(1), so the full-retention AA inequality yields the stated coefficient at their unique crossing c_t=1/kappa_t, p_t=(-c_t+sqrt(c_t^2+8*c_t))/4. This crossing gives 2.3985905702367... . For a simple exact rational check, (25/18-8/25)^2-(17/25)*(42/25)=1/8100>0, hence kappa_t<25/18 and c_t>18/25. The crossing for c=18/25 exceeds 4464/10000, whose coefficient 2+2*(4464/10000)^2 exceeds 23985/10000. No numerical experiment is used as proof. Off-cover light mass o(mN) can be deleted before applying the same argument; the superlevel count bound remains valid and the discarded mass is restored in the envelope.

This weaker quantitative corollary applies even without the explicit cap-eight support hypothesis, and does not claim the full 5/2 lower in that broader weighted class. It requires deterministic AA loads at full retention; arbitrary skewed equalizer assignments are not included.

## Evidence and scope

The Moore determinant, additive cubic interpolation, nonzero cubic coefficient and affine extension identities are checked in [MedialLayerCake27.lean](../sims/MedialLayerCake27.lean), local Lean 4.36.0-rc2 ordinary kernel, standard axioms only. DHJ is the stated analytic input; the finite subspace union bound, rank reduction, packing proof and asymptotic transfer are not claimed end-to-end kernel formalized. The 5/2 corollary depends on A63's clique envelope; the direct weighted packing bound (6) does not depend on A29's nilpotent recurrence theorem. Independent review and external priority assessment remain pending. The unrestricted h=6 support/design problem remains open for non-additive pieces, unbounded numbers of pieces and arbitrary other geometries. No original count change.
