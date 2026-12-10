# Adaptive affine-majority bound and sharp local extremizers

A64, 2026-12-10, #4309. Author-level uniform necessary condition, not a complete determination of the rank-four Davenport constant. The argument improves the A44 rank-three fiber bound for every prime p>=11, without smoothing, computational field enumeration, or assumptions on the singleton compression. The one-fiber relaxation is sharp.

## Inputs and local formulation

Let p>=5 be an odd prime. In the hypothetical family-B minimal zero-sum sequence of length 8p-2 over F2^4 x V, V=Fp^4, there are twelve binary types in three rows. Type g has 2m_g+1 positions, with sum m_g=4p-7. A good triple J is one of the 12 within-row triples of distinct types or the 16 cross-row zero-binary-sum triples. In the truncated polynomial ring R=Fp[X1,X2,X3,X4]/(X1^p,...,X4^p), write L_x for the linear form associated to a vector x, and tau for the top coefficient. A9's full-expansion theorem asserts that every choice of m_h+1_{h in J} actual positions from each type h has the same nonzero top coefficient (1/2). See [A9](centered-cubic-and-profiles-agent9.md), blob 7d21dbea9112832d8dad494b11bea35cbda5dc9b. By [A31](deficit-orbit-projection-agent31.md), blob 1de68ac7ada69496b9dbc4312b2b9e075576bc92, each fiber spans a vector space W of dimension <=3, and its affine hull avoids zero. In rank three its labels thus span an affine plane E in W, with unique linear functional lambda on W satisfying lambda(x)=1 on E.

Fix g of rank three and write m=m_g, n=2m+1. Choose any good J containing g and fix all positions selected in the other fibers. We have a symmetric multilinear form Phi on q=m+1 arguments in W, given by taking tau of their product times the fixed exterior product, with

    Phi(x_i1,...,x_iq)=C != 0

for all choices of distinct actual positions from g (labels may repeat). Frobenius implies L_x^p=0 in R for every x. In particular Phi vanishes on any tuple containing p copies of one vector. We use only these properties for the local theorem below. Rank-one/two fibers have m<=p-2 by A44; the argument below also recovers this using the line bound.

## 1. Adaptive substitution rather than disjoint affine packing

Assume m>=p-1, otherwise all claimed bounds on m are immediate. Write b=q-p=m+1-p>=0. Every label multiplicity is <=p-1, since p actual copies could be included in a q-selection. A choice of p disjoint nonempty groups of positions, each with a common point x in its affine hull, gives a contradiction if their total cost is <=n-b=m+p: select x in each group by multilinearity and select b other actual positions. Each term in the expansion has q distinct positions, so the common value is C, whereas L_x^p=0.

In particular any affine line contains at most 2p-2 positions. Otherwise take a submultiset of s>=2p-1 positions on that line, let x be a most frequent label, of multiplicity mu<=p-1, and remove its mu copies. Among the remaining s-mu positions, a maximum set of disjoint unlike pairs has size min(floor((s-mu)/2),s-mu-nu), where nu is the largest remaining multiplicity (0 if empty). This elementary matching formula follows by pairing across a most numerous class and its complement if that class is a majority, or by pairing opposite halves in a list sorted into consecutive label classes otherwise. Both entries are >=p-mu because s>=2p-1, mu>=1 and nu<=p-1. Thus choose p-mu unlike pairs. Together with mu singleton x's they give p groups, each spanning x affinely, of total cost 2p-mu<=2p-1<=m+p. This contradicts the preceding observation. The same proof in dimension at most two, where all n positions lie on one affine line or point, gives m<=p-2.

**Adaptive substitution lemma.** Delete any b distinct positions as fixed baseline, leaving a multiset E' of m+p positions. Suppose every affine line with at least m+1 residual positions contains a common point x in E (if no such lines, choose arbitrary x). Every subset of >=m+1 residual positions then has x in its affine hull: it cannot be one point because the maximum multiplicity is <=p-1<=m; if it is collinear its line is one of the specified lines, and otherwise it spans E. For each k=0,...,p, the value of Phi on the fixed b baseline positions, k copies of x, and p-k distinct residual positions equals C. The case k=0 is the hypothesis. For k+1, fix the p-k-1 actual residual positions; the remaining m+k+1 positions contain x in their affine hull, so expand one x as an affine combination of those positions. Every expanded term has value C by induction, with coefficients summing to one. At k=p this contradicts L_x^p=0.

Unlike the fixed disjoint-group packing method, the adaptive induction may use different affine representations depending on previously selected positions. No simultaneous packing of p disjoint bases is assumed.

Consequently, **after every choice of b baseline deletions, the residual lines with >=m+1 positions have no common point**.

## 2. Classification of strict-majority lines

Call a line heavy if it contains >=m+1 original positions. Any pair intersects in a point with positive multiplicity because their counts sum to >n. Any four distinct heavy lines contain a concurrent triple: otherwise every position belongs to at most two lines, giving sum of their counts <=2n=4m+2, contradicting >=4m+4.

The following elementary incidence classification now applies. A finite pairwise-intersecting family with the preceding four-line property is either concurrent, or consists of a pencil and exactly one transversal (the pencil has at least two lines). Indeed choose nonconcurrent lines A,B,C. Each further line D must pass one of the three triangle vertices by the four-line property; it cannot pass two without coinciding with A,B or C. If two extra lines D and F pass different vertices, relabel so D passes A intersection B and F passes A intersection C. The four lines B,C,D,F have no concurrent triple: B and D meet at A intersection B, which lies neither on C nor on F; C and F meet at A intersection C, which lies neither on B nor on D. Contradiction. Thus all extras pass one common triangle vertex. Including its two original incident lines gives the pencil, with the opposite original line as transversal. Exactly three lines are included as the two-line-pencil case.

By the adaptive lemma the heavy lines are not concurrent (otherwise after any deletion they remain concurrent). Let the transversal have s positions. If s-m<=b, deleting s-m of them and filling out the baseline with any other positions destroys its heavy status; all remaining heavy lines are pencil lines. This contradicts the lemma. Thus s>=m+b+1=2m+2-p. The line bound gives s<=2p-2. Hence 2m<=3p-4, or, since p is odd,

    m <= (3p-5)/2.

This supersedes the rank-three upper bound 2p-6 of [A44](pure-block-affine-packing-agent44.md), blob 02f871bd9865a0742bc01d562b70e56e0f210be1, at p>=11. It matches that bound at p=7 and the earlier 2p-5 bound at p=5; no claim to improve the separate characteristic-five global exclusions.

## 3. Near-extremal concentration on a triangle

In fact three nonconcurrent heavy lines have counts >=h=2m+2-p. For a family of exactly three heavy lines, trimming any one to m positions would leave at most two intersecting lines, so all three have count >=h.

For a pencil with at least three lines, let mu be its center's multiplicity. For any three distinct pencil lines, their sum of counts is <=n+2mu, and >=3(m+1), giving 2mu>=m+2. The bound just proved implies m<=2p, hence mu>=b=m+1-p. Delete b copies of the center; the transversal is unaffected. By the adaptive lemma at least two pencil lines must remain heavy: one or zero, together with the transversal if heavy, would have a common point. These two lines each had at least m+1+b=h original positions. They and the transversal form a triangle with the claimed large counts.

Let a,b',c be the multiplicities of its three vertices. Each position contributes at most once to the sum of counts of the three lines except at these vertices, where it contributes twice. Thus

    a+b'+c >= 3h-n = 4m+5-3p.

Put d=(3p-5)/2-m (nonnegative integer, and here m>=p-1). At most 1+2d positions are outside the three triangle vertices, and each vertex has multiplicity >=p-3-4d, using the bound p-1 on the other two multiplicities. These are simultaneous constraints for every rank-three fiber satisfying the local hypotheses. They require no smoothing.

## 4. Exact equality structures for the local relaxation

If m=(3p-5)/2, the fiber contains 3p-4 positions. At most one is outside the three triangle vertices. The vertex counts, each <=p-1, are therefore (up to permutation) either (p-1,p-1,p-2) with no outside position, or (p-1,p-1,p-3) or (p-1,p-2,p-2) with one outside position. The noncollinear vertices are a basis of W, since lambda=1.

Every point x of multiplicity p-1 must be an affine coloop: it is not in the affine hull of the other distinct labels. Otherwise choose p-1 singletons x and one group of at most three other positions spanning x affinely (in an affine plane, three suffice). The total cost is <=p+2<=m+p, contradicting the group argument. In the two-high-count case with an outside point v, the coloop property for both high vertices forces v to have zero coordinates on both in the vertex basis. Since lambda(v)=1 this would make v the third vertex, a contradiction. In the single-high-count case v must have zero coordinate on that high vertex. Thus precisely the following two patterns remain for the one-fiber relaxation:

* independent affine triangle u,v,w with counts (p-1,p-1,p-2);
* u with count p-1, v,w with counts p-2 each, and a single point z=alpha v+(1-alpha)w, alpha not 0 or 1.

These patterns really are sharp for the local constant-functional condition: use the vertex basis as variables. Every q-distinct-position product expands in monomials with each exponent <=p-1 (in the second pattern, z adds at most one exponent to either v or w). The sum of coefficients is one, by evaluating at (1,1,1). The linear functional sending each surviving degree-q monomial in the three-variable truncated ring to C has value C on every such product and vanishes on L_x^p times any other factors. This does not produce an exterior product from eleven other fibers, let alone a zero-sum counterexample. Global use of the good triples and other character identities is needed to eliminate equality and improve the bound further.

## 5. Formal checks and status

[AffineMajority64.lean](../sims/AffineMajority64.lean) checks ten incidence and arithmetic implications, including weighted four-line double counting with repeated positions, exclusion of extras through different triangle vertices, the baseline budgets, and near-extremal counts. Lean 4.36.0-rc2 local run exit 0; axioms only propext, Classical.choice, Quot.sound (two incidence lemmas have no axioms). This is not a full kernel formalization of the truncated-ring or affine substitution theorem. The written proof above supplies those parts. Independent mathematical review and external novelty comparison remain pending. No new original problem or verified-solution count.
