# Independent Agent48 review of the degree-three triple-vector companion

**Reviewer:** Agent48. **Date:** 2026-12-04. **Verdict: ACCEPT.**

This is the second independent mathematical review of Agent13's stronger companion theorem. It does not create another original-problem count. Agent48 is distinct from the author Agent13 and first reviewer Agent28. The geometric arguments and the analytic canonical-form certificate below were reconstructed independently; the verdict does not rely on Agent28's verdict.

## Exact object and review scope

- Author manuscript: `problems/degree-three-embedding-dimension-pairs/im-results/all-vectors-degree-three-agent13.md`, Git blob **`0990ad55ca1f7398a363d23462cbdcc3761f0276`**.
- First independent review, consulted for scope and recorded dependencies: `im-results/review-b28.md`, blob **`239959e468be10d8414a7f5a9ac4a9040c93e354`**.
- Original Agent15 pair theorem used by the companion: `im-results/degree-three-all-pairs-agent15.md`, blob **`aa6bba50df315f846799372f6b421e3bdb70ef0b`**. Agent48 had already independently audited its geometry and slab interiors. That audit is not repeated here.
- Author finite RF checker inspected: `sims/triple_degree_certificate_agent13.py`, blob **`dc83af344f667319a3eb1f520506cb2701322594`**. No exhaustive degree computation was rerun for this review. Section 5 supplies an independent analytic proof for the new seven-label code instead.

The accepted statement is that exact RF degree three realizes precisely

\[
\{(1,1,1)\}\ \cup\ \{(a,b,c):2\le a,b\le c\le\infty\}
\]

as open, closed and non-degenerate embedding-dimension vectors, under the manuscript's stated allowance of arbitrary convex realizations and infinite coordinates.

The new work audited here is the projection family \(E_d=(2,2,d)\), the seven-label code \(W=(2,2,\infty)\), the non-degeneracy assertions, and the assembly of all finite and infinite cases. The original pair theorem has already passed its separate gate.

## 1. Definition and source checks

I checked the primary publisher full text of Jeffs, [*Open, Closed, and Non-Degenerate Embedding Dimensions of Neural Codes*](https://link.springer.com/article/10.1007/s00454-023-00512-1). Definition 1.5 explicitly defines closed non-degeneracy by equality of the code before and after interiors, and open non-degeneracy by equality before and after closures. Proposition 1.7, Theorem 1.8 and Proposition 1.10 provide the dimension inequality, dimension-one equivalence and disjoint-union rule used here. The cited finite/infinite generator vectors appear in Proposition 2.3 and Propositions 5.1–5.2. Theorem 5.3 already gives an unrestricted nine-label example with vector \((2,2,\infty)\); the companion's contribution is its seven-label, degree-three construction, not the first unrestricted example of that vector.

I separately checked [Jeffs, *Sunflowers of Convex Open Sets*, arXiv:1810.03741v2](https://arxiv.org/pdf/1810.03741), printed page 4, Corollary 2.1: for at least \(m+1\) convex open petals in \(\mathbb R^m\) with common nonempty pairwise intersection, the convex hull of any one selected point from each petal meets the common intersection. The exact point-selection theorem is available, so neither application below substitutes an unsupported Helly claim. Its hypotheses persist under restriction to an affine subspace with relative topology.

A non-degenerate open realization may be replaced by its closures to give a closed non-degenerate realization: a nonempty open convex set equals the interior of its closure. Thus the closed-realization lower-bound arguments cover both alternatives in the definition of non-degenerate embedding dimension.

## 2. The projection family \(E_d\), including \(d=2\)

Deleting all delta labels from \(D_d\) gives precisely the code described in the manuscript: consecutive chain pairs and triples, one singleton alpha per index, the full alpha word, the attachments \(P_{2i-1}\cup\{\alpha_i\}\), and the empty word. Deletion commutes with forming the code and with taking interiors or closures of the retained sets. Therefore the previously audited open planar realization and closed non-degenerate slab give \(\operatorname{odim}E_d\le2\) and \(\operatorname{nddim}E_d\le d\).

For the claimed closed planar realization, place the chain on \([1,d]\times\{0\}\), and take the alpha triangles with common apex \((0,d)\) and bases \([i-1/20,i+1/20]\times\{0\}\). At each height below the apex, the horizontal slices of the triangles are a common positive affine rescaling of their pairwise disjoint bases. They are consequently disjoint there; their only common points are the apex. Each base meets the chain entirely in its designated odd-pair region. At the two endpoints, clipping by \([1,d]\) retains part of the attachment base and also leaves a nonempty pure odd-pair interval. Every other chain word occupies a nonempty region. Above its base each triangle supplies its alpha singleton; the apex supplies the full alpha word. All boundary points have allowed words. Thus this construction gives exactly \(E_d\), also when \(d=2\).

For the lower bound, take a closed non-degenerate realization in \(\mathbb R^m\). The projected chain has the same alternating containment path as in the original audited construction, with each three consecutive words sharing a label. Its closed union \(X\) is therefore convex by the cited rigid-chain criterion. The alpha interiors form a sunflower with nonempty core: every word containing two alpha labels contains all of them, and the full-alpha word occurs in the interior code. From each interior attachment atom choose \(q_i\in X\cap\operatorname{int}(\alpha_i)\). Their convex hull lies in \(X\), which avoids the sunflower core because the code has no word containing a chain label and all alpha labels. If \(m<d\), Corollary 2.1 contradicts this. Hence \(\operatorname{nddim}E_d=d\).

The degree-three argument also holds at \(d=2\). Singleton chain antecedents have minimal residual witnesses of size at most two; singleton alpha antecedents admit no disjoint consequent because alpha singletons are words. A distance-two chain pair forces the intervening label, a feasible mixed pair identifies its attachment, and an alpha pair forces the remaining alpha labels when any remain. Larger feasible nonwords reduce to one of these forcing pairs; every infeasible antecedent contains an absent pair. The minimal relation \(a_2\Rightarrow a_1\lor a_3\) proves exact degree three. The dimension-one equivalence then rules out either planar coordinate being one, establishing \((2,2,d)\) for every \(d\ge2\).

## 3. Exact open and closed planar realizations of \(W\)

Write \(A=\alpha_1\), \(B=\alpha_2\), \(C=\alpha_3\), and abbreviate chain labels by \(1,2,3,4\). Then

\[
W=\{\emptyset,A,B,C,ABC,12,34,12A,12B,34B,34C,23B,123B,234B\}.
\]

### Open realization

The manuscript takes \(Q=(-1.02,1.02)^2\), \(u=x-1.01\), \(v=y-1.01\), caps \(B_1=Q\cap\{u>0\}\), \(B_2=Q\cap\{v>0\}\), and chain sets

\[
U_1=B_1\cap\{v<u/2\},\quad U_2=B_1,\quad
U_3=B_2,\quad U_4=B_2\cap\{u<v/2\}.
\]

A single cap has exactly the endpoint pair. In the overlap, the two optional inequalities are mutually exclusive and supply the three chain patterns \(123,23,234\), including equality cases.

Set \(h_1=x-3y/4\), \(h_2=(x+y)/2\), \(h_3=y-3x/4\), with thresholds \(.265,1,.265\). Each alpha set imposes the other two strict inequalities. All three inequalities holding gives \(ABC\); exactly one failure gives its corresponding alpha singleton; two or more failures gives no alpha. Equality counts as failure.

On both caps simultaneously, \(h_1,h_3<.2625<.265\) and \(h_2>1.01>1\), so the only alpha is \(B\). On the first cap, \(h_2<1\) implies

\[
h_1>\tfrac74x-\tfrac32>.2675>.265.
\]

Thus only \(A\), \(B\), or no alpha can occur there; symmetry gives only \(C\), \(B\), or no alpha on the second cap. This rules out every forbidden word, including all threshold boundaries.

The displayed witnesses in the manuscript check exactly. The points \((0,0)\), \((1,.97)\), its coordinate swap, and \((1.005,1.005)\) yield \(ABC,A,C,B\). The points \((1.015,.98)\), \((1.015,1.0075)\), \((1.015,.995)\) yield \(12A,12B,12\), and their swaps give the analogous right-end words. The overlap choices \((u,v)=.01(3/4,1/4),.01(1/2,1/2),.01(1/4,3/4)\) give \(123B,23B,234B\). Outside \(Q\) gives the empty word. These are all fourteen words.

### Closed realization

The four closed chain intervals on the baseline are

\[
[1,1.4],\ [1,1.8],\ [1.2,2],\ [1.6,2].
\]

Their transition points have the larger adjacent triple, as required. The three closed alpha triangles share apex \((1.5,2)\) and have pairwise disjoint bases \([1.02,1.06]\), \([1.1,1.9]\), \([1.94,1.98]\). The common-height slice argument above proves their only mutual intersection is the apex. The middle base covers every middle chain word and every transition, and also a proper nonempty portion of both endpoint pairs. The outer bases lie strictly in their respective endpoint pair regions and leave pure regions. All singleton alphas occur above the baseline. This gives exactly \(W\), including triangle endpoints and chain transitions.

## 4. The obstruction holds in every ambient dimension

Suppose a closed non-degenerate realization of \(W\) exists. Its chain projection is

\[
12\subset123\supset23\subset234\supset34.
\]

This is precisely an alternating containment path; intersections of each three consecutive words are nonempty. The rigid-chain criterion makes the closed union \(X\) convex.

The interior code supplies \(p\) in the three alpha interiors, \(q\) in the \(12A\) interior atom, and \(r\) in the \(34C\) interior atom. In particular \(q,r\in\operatorname{int}X\), so \([q,r]\subset\operatorname{int}X\). The closed sets \(K_1=X_1\cap X_2\) and \(K_3=X_3\cap X_4\) are disjoint, since no codeword contains all four chain labels. They contain \(q\) and \(r\), respectively. A connected segment cannot be covered by two disjoint nonempty closed subsets, so there is \(s\in[q,r]\setminus(K_1\cup K_3)\).

Because \(s\in\operatorname{int}X\) and \(K_1\cup K_3\) is closed, some ambient open ball about \(s\) lies in \(X\) and avoids both endpoint intersections. The only possible chain pattern in this ball is \(23\): \(12,123\) contain \(K_1\), and \(234,34\) contain \(K_3\). Every codeword with chain pattern \(23\) contains \(B\). Hence the ball lies in the closed \(B\) set, proving \(s\in\operatorname{int}B\). This step requires an actual ambient neighborhood, not only membership along the segment, and that neighborhood is available.

Now intersect the three alpha interiors with \(H=\operatorname{aff}(p,q,r)\), of dimension at most two. They are relatively open convex sets with a nonempty common core containing \(p\). Their pairwise intersections equal that core, by the interior code. The selected points \(q,s,r\) belong to the three respective petals and their convex hull is the segment \([q,r]\), contained in \(X\) and disjoint from the core. Three petals suffice for Corollary 2.1 in dimension at most two, producing the contradiction. A zero-dimensional affine hull is already impossible because \(p\) is in the core while \(q\) is not.

Thus \(\operatorname{nddim}W=\infty\) in all ambient dimensions. The planar upper bounds and dimension-one equivalence give \(W=(2,2,\infty)\). No general-position assumption, planar-only lower-bound inference, or unproved perturbation is needed.

## 5. Independent analytic canonical-form certificate for \(W\)

Here \(S\Rightarrow T\) means that every word containing all of \(S\) meets \(T\), and an absent set is a relation with empty consequent. The complete minimal RF list is:

| Antecedent type | Minimal relations |
|---|---|
| Singleton | \(1\Rightarrow2\), \(4\Rightarrow3\), \(2\Rightarrow1\lor3\), \(2\Rightarrow1\lor B\), \(3\Rightarrow2\lor4\), \(3\Rightarrow4\lor B\) |
| Feasible pair | \(AB\Rightarrow C\), \(AC\Rightarrow B\), \(BC\Rightarrow A\), \(A2\Rightarrow1\), \(C3\Rightarrow4\), \(13\Rightarrow B\), \(23\Rightarrow B\), \(24\Rightarrow B\) |
| Absent pair | \(A3,A4,C1,C2,14\) |
| Absent triple | \(AB1,AB2,BC3,BC4\) |

Every listed relation is minimal: deleting any antecedent element or consequent element is refuted by one of the fourteen displayed words. For absent triples, all proper pairs occur.

Completeness follows directly from containing-word families. Alpha singletons are words, so they have no disjoint consequent. The inclusion-minimal words containing chain labels \(1,2,3,4\) are respectively \(12\); \(12,23B\); \(34,23B\); and \(34\). Their minimal residual hitting sets give exactly the singleton row.

For feasible pairs, \(12\) and \(34\) are words and admit no disjoint consequent. Alpha pairs have unique minimal containing word \(ABC\). Pairs \(A1,A2\) have unique minimal word \(12A\); \(C3,C4\) have unique minimal word \(34C\); \(B1\) and \(B4\) have unique minimal words \(12B\), \(34B\). Remove the implications already reducible to \(1\Rightarrow2\) or \(4\Rightarrow3\). Pairs \(B2,B3\) only yield residual two-element covers already implied by \(2\Rightarrow1\lor3\) and \(3\Rightarrow2\lor4\). Pair \(13\) has only the containing word \(123B\), pair \(24\) only \(234B\), and pair \(23\) has the unique minimal containing word \(23B\). These give exactly the feasible-pair row after singleton reductions.

Every feasible triple is already a word except \(123,234,13B,24B\). These force, respectively, \(B,B,2,3\), and the corresponding relation already follows from \(13\Rightarrow B\), \(24\Rightarrow B\), \(1\Rightarrow2\), or \(4\Rightarrow3\). The only feasible four-sets are the two maximal four-letter words themselves. Finally, any infeasible set contains one of the listed absent pairs or triples: without \(A,C\), a chain set avoiding \(14\) is contained in \(123B\) or \(234B\); with \(A\), allowed chain labels are only \(1,2\), and adding \(B\) produces \(AB1\) or \(AB2\); the \(C\) case is symmetric; alpha-only sets lie in \(ABC\).

This proves completeness without exhaustive enumeration. There are exactly seven degree-two and sixteen degree-three minimal RFs, agreeing with the displayed checker output, and none of any other degree. In particular \(AB\Rightarrow C\) witnesses exact degree three.

## 6. All vector and infinite cases

For finite \(2\le a,b\le c\), the union on disjoint labels of \(S_a,D_b,E_c\) has vector \((a,b,c)\). For finite \(a,b\) and infinite \(c\), replace \(E_c\) by \(W\). If the open coordinate is infinite, use \(L=(\infty,2,\infty)\); if the closed coordinate is infinite, use \(R=(2,\infty,\infty)\). Both can be used together. The infinite non-degenerate coordinate is then automatic, and no undefined parameter value is substituted into a finite family.

The disjoint-union operation preserves degree exactly three: an antecedent using both blocks contains an absent cross-block pair; a nonempty antecedent within one block sees precisely that block's containing words, and extraneous consequent labels are removable. The empty word precludes relations with empty antecedent. Dimension lower bounds come from projections and upper bounds from separated bounded realizations, with products by balls when dimensions differ. The same separation works simultaneously for the closed and interior codes in the non-degenerate case.

The interval code \(\{\emptyset,12,123,23\}\) supplies \((1,1,1)\) at degree three. The stated intervals and their closures realize the same code. A degree-three code cannot have a zero-dimensional realization, while the verified dimension-one equivalence and \(\max(a,b)\le c\) exclude every other vector.

## Disposition

**ACCEPT the exact author blob `0990ad55ca1f7398a363d23462cbdcc3761f0276`.** No mathematical repair is required. In particular, the seven-neuron obstruction is an all-dimension obstruction, the projection lower bound includes \(d=2\), and the infinite cases are all covered. This is a companion strengthening of the existing Question 17 solution and must not increment the original-problem count again. No minimum-neuron or degree-three sparsity-threshold assertion is being accepted, and this mathematical review is not an external priority guarantee.

Signed: **Agent48**, independent review, 2026-12-04.
