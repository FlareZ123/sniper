# Strong L^p density selection with one jump; exact-support hierarchy

A109, 2026-12-10, #4255 companion. Author-level results, independent review and scoped priority pending. This strengthens the earlier weak-measure exact-support selection and AC-gate results; no additional original problem count.

## Statements

Fix a computable real p with 1<p<infinity. Let S be a computably compact subset of [0,1]^2, given by a Hausdorff name. A feasible density f is nonnegative, vanishes off S a.e., and has Lebesgue marginals. A full-support density also satisfies supp(f lambda^2)=S.

1. With the promise that some feasible L^p density exists, the jump of the input name suffices uniformly to select an L^p density **in the strong norm representation**, not just the weak measure representation. If a rational norm bound M is given and feasible, one can select the unique minimum-L^p-norm feasible density in that bound.
2. With the promise that some L^p full-support density exists, one jump suffices uniformly to select such a full-support density in strong L^p. If a common rational L^p norm bound M is supplied for a full-support witness, the output can respect M. Likewise if a supplied L-infinity domination bound M admits a full-support witness, one can respect domination by M while outputting a strong L^p name for any finite p>1.
3. The exact-support L^p existence predicate is Pi^0_3 on promised valid computable Hausdorff names. For every fixed computable 1<p<2 it is Pi^0_3-complete, even for regular-closed diagonal-containing compact supports with a promised L^p feasible density. For p>=2 the upper bound holds; matching hardness is not asserted here.
4. The one-jump selection bound in 2 is sharp: the symmetric diagonal-band hard support of symmetric-density-repair-agent109.md admits a uniformly bounded positive full-support density and a known computable bounded feasible density, yet every full-support witness computes 0'. Any strong L^p name computes its weak measure name, so the same lower bound applies to strong density selection, even under a supplied uniform domination bound. This holds for every finite p>1.

All the constructions relativize to arbitrary Hausdorff-name oracles. Classical background: effective compactness of the probability-measure space, L^p duality, Clarkson uniform convexity, and density of dyadic step functions. The new conclusions concern support-constrained density selection and the exact-support existence hierarchy.

## 1. Effectively compact weak feasibility with a norm bound

Use the computably compact space of Borel probability measures on the square, with a Wasserstein metric (finite grid/weight nets). Let K consist of permutons supported on S and with L^p density of norm <=M. Optionally require pi(R)>=q for a specified closed rational rectangle R and rational q>0, and/or domination pi<=M0 lambda^2 for rational M0. These constraints define an effectively closed, hence effectively compact subset relative to the input name. Support and marginals are effectively closed using integrals of computable continuous functions; the rectangle mass lower constraint is closed and effective by upper semicomputability of closed-set mass. Domination is tested on a countable effectively dense set of nonnegative rational piecewise-linear continuous functions h.

For the L^p norm bound, put p'=p/(p-1). Impose

    integral h d pi <= M ||h||_(p')

on that same countable dense set. The test norms are computable for computable p', by uniform integration approximations of bounded piecewise-linear functions. Necessity follows from Holder. Conversely extend the inequalities to all continuous nonnegative h by uniform approximation. By applying the inequality to |h|, the integral functional extends boundedly to L^(p') by density, with norm <=M. L^p duality supplies its density, agreeing with the measure on continuous tests and nonnegative. This proves the equivalence. The sets are convex, and the same effective closed description works with an additional smaller rational norm bound.

Emptiness of each such effectively closed subset is c.e. (enumerate finite subcovers of its open complement). Hence 0' decides nonemptiness and chooses a point from any nonempty such set, in the weak measure representation, via nested closed balls. This is the previous paper's effective compactness argument. In particular with existence promised and no norm bound given, one jump finds an integer M with nonempty K.

## 2. Strong selection by approximate minimum norm

Fix a nonempty K as above. Identify its elements with their unique a.e. L^p densities. The minimum alpha=inf_{f in K} ||f||_p is attained: norm sublevels are weakly closed, and K is weakly compact. Since emptiness of K intersect {||f||_p<=r} for each rational r is c.e., the jump computes alpha (it decides all rational comparisons of the form alpha<=r). The minimum is unique by strict convexity of L^p and convexity of K. Write f_* for it.

Here is a one-jump algorithm for strong approximations to this single minimizer, without a second jump for selecting from the nonrational optimal level. Choose an integer s>=max(p,p') effectively (compute a sufficiently accurate rational enclosure with lower endpoint >1). Clarkson's inequalities imply, for ||u||_p,||v||_p<=b,

    ||(u+v)/2||_p^s + ||(u-v)/2||_p^s <= b^s.                 (1)

Indeed for p>=2 Clarkson gives this with exponent p, and for p<=2 with exponent p'; if s is larger, divide by b, then raise both terms to the larger exponent, which can only decrease each term in [0,1]. For b=0 trivial. This avoids needing to decide whether computable p=2.

Given target error epsilon>0, use the jump-computable alpha to find rational b>alpha and rational a<alpha (nonnegative, possible since feasible densities have norm>=1), with

    4 (b^s-a^s)^(1/s) < epsilon/2.

All strict comparisons can be certified by rational enclosures; a,b can be chosen arbitrarily close to alpha. Choose a weak name of f_b in K with norm<=b via the one-jump algorithm on the rational bound b. Its midpoint with f_* lies in K and has norm>=alpha. By (1),

    ||f_b-f_*||_p <= 2(b^s-alpha^s)^(1/s).

Let E_n f_b be its conditional expectation on the level-n dyadic square grid. Its cell masses are computable from the weak permuton name: continuous inner/outer cutoffs of the rational cells differ only on narrow coordinate strips, whose mass is uniformly bounded by the Lebesgue marginals. Thus these finite step functions have computable L^p norms relative to the jump. Dyadic conditional expectations converge in L^p (use density of step functions and their contraction); hence some n satisfies ||E_n f_b||_p>a, and a search finds it. Conditional expectation contracts the norm and fixes E_n f_b, so

    ||(f_b+E_n f_b)/2||_p >= ||E_n f_b||_p > a,
    ||f_b-E_n f_b||_p <= 2(b^s-a^s)^(1/s)

by (1). Combining the two estimates shows that E_n f_b is within epsilon/2 of f_*. Approximate its finitely many step heights by rationals with additional L^p error <epsilon/2. Repeating for epsilon=2^-j gives a strong Cauchy name of f_*. No choice from an optimal level with a jump-computable nonrational bound is used; all intermediate selection sets have computable rational defining bounds, and the same jump computes their nonemptiness. This establishes 1, also with the optional rectangle/pointwise domination constraints.

## 3. Strong full-support selection and hierarchy

Enumerate rational closed rectangles R with nonempty relative interiors meeting S, using its Hausdorff name. Under L^p full-support feasibility, for every enumerated R there exist integer M and positive rational q with nonempty K(M,R,q). Conversely if that condition holds, choose one feasible f_R for each R. Mix with strictly positive summable weights to obtain full support, as follows. Include some feasible f_0 (choose it as in 1), and produce an infinite list of feasible f_j by processing all certified rectangle hits, padding with f_0 if necessary. With their norm bounds M_j choose a_j=2^(-j-1)/(1+M_j) and normalize weights a_j by A=sum a_j>0. The total weighted L^p norm tail is <=2^-J/A, so the mixture converges in L^p, is a feasible density (integral, marginals, nonnegativity and support constraints closed in L^p), and every occupied neighborhood has positive mass by its rectangle witness. Thus it has exact support S. With one jump search the integer/rational pair M,q and strongly select each f_j by section 2; the effective tail bound gives the strong norm name of the full mixture. If a common bound is promised, use it for all f_j, and normalized convexity preserves it. Pointwise domination by a supplied constant is preserved identically.

For the hierarchy, the rectangle antecedent S meet int R is c.e., and K(M,R,q) nonempty is Pi^0_1 on valid names. Hence

    forall occupied rational rectangles R exists integer M, rational q>0:
                      K(M,R,q) nonempty

is Pi^0_3, by converting the implication with the c.e. antecedent into the corresponding universal-existential-universal predicate. The construction above proves equivalence even with no supplied modulus of L^p integrability. This is an upper bound on the exact-support predicate rather than an assertion that arbitrary AC feasibility has arithmetical complexity.

The hard example in section 5 of symmetric-density-repair-agent109.md is symmetric regular closed, contains a diagonal band and has an explicit feasible full-support density between 1/2 and 17/2 on S. Every weak name of an exact-support permuton computes 0' via the positive-mass comb argument. From any strong L^p density name one computes integrals against bounded continuous tests by Holder (and the underlying measure's weak name); hence every strong witness for this example computes 0'. It even has a known computable bounded feasible density with nonfull support. This gives the sharp one-jump lower bound under the stated promises.

## 4. Pi^0_3 hardness when 1<p<2

Use the regular-closed overlap gate of regular-closed-gate-agent109.md, for alpha in [0,1/3] given by a decreasing rational name. Recall W=[1/3,2/3], U=[0,1/3], V=[2/3,1], two regular-closed subsets P,Q' of W sharing homogeneous compact Cantor interface F of measure alpha and covering W; X=U union P, Y=V union Q'. The support is S_alpha=X^2 union Y^2 union U times V. It has exact support iff alpha>0, and is always ordinarily feasible.

Strengthen its AC construction to a **uniform density bound**, independent of alpha. For alpha>0 let m=alpha/4 and add a cycle of mass m on each of U to V, V to F, F to U using normalized product restrictions. Its row and column densities <=1/4, and its joint density on each of the three (a.e. disjoint) rectangles is <=3/4: for the last two use m/(alpha/3)=3/4, and for first 9m<=3/4. For alpha=0 omit the cycle. Add the symmetric products B_X=(lambda|X tensor lambda|X)/(4 lambda(X)) and B_Y similarly, each with density <=3/4 since X,Y have measure >=1/3. Their marginal sum together with cycle is <=3/4. The common residual has density in [1/4,1]. Split it over X and Y\X, both of measure >=1/3 (contain U or V respectively up to endpoints); each residual mass >=1/12. Fill via its self-product divided by its mass. These residual product supports are disjoint a.e. and their densities <=12. The resulting total density is bounded by 3/4+3/4+3/4+12<16 uniformly. When alpha>0, the positive cycle and backgrounds give exact support; when alpha=0, every permuton misses the interior of U times V by the earlier conservation bound. Thus every gate has an L-infinity feasible density of common bound 16, and when alpha>0 one of exact support at that same bound.

For an arbitrary Pi^0_3 predicate forall i exists j forall t R(e,i,j,t) with computable R, encode the i-th clause by the right-c.e. alpha_i as in the earlier gate proof, positive iff the clause holds. On shrinking dyadic blocks I_i=[2^(-i-1),2^(-i)] place affine copies of S_alpha_i, take the closed union. It is uniformly computably compact, regular closed, diagonal-containing; there are no interblock edges up to marginally null endpoint lines. Put the normalized block densities above onto the square with prescribed restricted Lebesgue marginals. A block of side w_i=2^(-i-1) scales density by 1/w_i, and its L^p contribution satisfies

    integral_(I_i^2) f^p <= 16^p w_i^(2-p).

For every fixed 1<p<2 this sum is finite, uniformly in the input predicates. Hence all resulting supports have L^p feasibility. If every alpha_i>0, choosing the exact bounded block densities gives an L^p full-support density globally. If one alpha_i=0, the marked open rectangle in that block is uncharged by every permuton, so full support fails even without the L^p requirement. This proves Pi^0_3-hardness under the stated promise, completing the classification for 1<p<2.

The disjoint-block argument cannot be used for p>=2: uniform marginals force each block mass w_i in area w_i^2, so Holder gives at least w_i^(2-p) per block for every AC feasible density; the sum diverges. A different hardness construction for p>=2 remains open. This caveat avoids claiming an unjustified extension of the earlier AC-hardness examples.

## 5. Evidence and limits

The new theorems use classical Clarkson inequalities and elementary effective compactness; the proof is analytic, no numerical experiment or additional Lean formalization. References for the standard inequalities: Clarkson, Uniformly convex spaces, Trans. AMS 40 (1936), 396–414, DOI 10.1090/S0002-9947-1936-1501880-4. Relevant prior effective compactness and gate constructions are the same-day A109 dossier manuscripts, cited above. These results concern finite p>1, not norm selection in nonseparable L-infinity or the general L^1-only promise. Independent analytic review and scoped external priority remain pending.
