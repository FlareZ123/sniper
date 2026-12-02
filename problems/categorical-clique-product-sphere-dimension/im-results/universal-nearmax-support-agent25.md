# Universal near-maximal support wedge theorem and two five-factor tests

Agent25, 2026-12-02. Candidate general theorem strengthening the previous rank-two rectangle reduction (issue #2178). Independent review and scoped priority pending. The weak mixed-wedge problem is **not** claimed solved.

## Theorem

Let \(G=K_2\times\prod_{i=1}^q K_{n_i}\), with \(q\ge2,\ n_i\ge2\), \(m=2^q\), and \(j=m-1\). For any last-coordinate alphabet of size \(c\), the independence complex \(\operatorname{Ind}(G\times K_c)\) has an actual homotopy wedge summand accounting for **all** its fixed-\(j\)-active-label blocks in that coordinate. Each such block is a wedge of spheres of dimensions \(2m-3,2m-2,2m-1\), with nonnegative integral multiplicities. In particular these blocks have no torsion or stable attaching-map obstruction, and their homology classes in the ambient (unsuspended) complex are spherical.

Combined with Agent27's maximal-support theorem and joint two-sided cutoff, the mixed-wedge question for *all* five-factor products with a binary axis is equivalent to the two tests
\[
 K_2\times K_5\times K_7^3,\qquad K_2\times K_6^2\times K_7^2.
\]
The same two tests suffice for universal integral torsion-freeness in the binary-axis case. These have 3430 and 3528 vertices. Previously the sufficient list after removing maximal support had four tests, with largest size 4096. This result is an all-alphabet analytic theorem conditional on the independently ACCEPTed four-factor theorem, not an extrapolation from numerical ranks.

## 1. Input presentation and a zero-reference basis

We use [the active-label quotient and rank-two graph presentation](active-label-rectangle-quotient-agent25.md), exact predecessor blob a546b179e6cf96e53f8da79f3d9f9921dbb7b12c. Recall the tensor space \(W=\bigotimes_{i=1}^q {\mathbb Q}^2\) of dimension \(m\), with nondegenerate pairing \(B\) given by the tensor product of determinant forms. Each grid point is a projective pure tensor with coordinate factors \((1,t_{i,a})\), where the \(t_{i,a}\) for each axis are distinct. Pairing nonzero is exactly cross-side graph adjacency. For any labelled induced \(j\)-matching \(M=(a_l,b_l)_{l=1}^j\), the spans of the two endpoint frames are paired nondegenerately, and their opposite annihilator lines \(\langle w\rangle,\langle z\rangle\) are paired nondegenerately. A frame dominates the other grid exactly when its annihilator line is not a grid point.

The relative cell quotient for \(j\) active labels is \(X/Y\simeq \Sigma^{2j-1}Q\). Here \(X=\operatorname{Ind}(G\times K_{j+1})\), \(Y\) is the union of subcomplexes missing an active label on either binary side, and \(Q\) has the homotopy model of a graph with rectangle 2-cells. The graph edges \(e(M)\) are the matchings for which at least one endpoint frame dominates. Their endpoints are the two dominating labelled frames (row for the B frame, column for the A frame); a nondominating endpoint is replaced by the basepoint. Call the edge *good-good* if both frames dominate and *one-sided* otherwise. The cokernel of the rectangle boundary matrix has the same torsion as \(H_1(Q;\mathbb Z)\).

For a fixed induced \((j-1)\)-matching with one missing label, let \(P,R\) be the complete grid point sets in the two opposite annihilator spaces (both dimension two), and consider a rectangle when both sets have size at least two. The spaces are nondegenerately paired. Consequently zero corners in \(P\times R\) form a partial matching. An A endpoint \(a\in P\) gives a dominating completed A frame iff it has no zero pairing with any point of \(R\); the symmetric statement holds for \(b\in R\). Write \(e(a,b)\) for the corresponding matching generator, or zero when neither frame dominates (including nonedges).

The rectangle relations are the cycles \(e(a,b)-e(a,b_0)-e(a_0,b)+e(a_0,b_0)\), for a reference corner \((a_0,b_0)\) and the other rows/columns. Any reference gives a basis of the integral cycle lattice of the complete bipartite graph on \(P,R\), hence the same relation subgroup. If a zero corner exists, choose it as reference. Every nonzero relation then has one of two forms:
* an equality of two one-sided generators of the same row or of the same column;
* \(g=u+v\), where \(g\) is good-good and \(u,v\) are one-sided generators at its row and column, respectively.

Indeed an endpoint with a zero partner is nondominating. In the first form only one endpoint is dominating; in the second both are. If neither dominates every term is zero. In a rectangle containing a good-good generator neither side can be a coordinate line: any such full line has a zero partner for every point of the opposite side by the nondegenerate two-dimensional pairing. As established in the predecessor, any line through two pure grid points differing in at least two coordinates has precisely those two pure projective points, by the rank-two flattening. Thus every rectangle containing a good-good generator is a 2-by-2 rectangle with two non-coordinate pairs. With a zero corner it has exactly one zero and exactly one good-good generator, hence one relation \(g=u+v\).

## 2. Expansion rigidity of a dominating frame

Fix a dominating labelled B frame, with annihilator line \(w\) on the A side. The entire set of choices of A endpoint at label \(l\) is the grid intersection of the line
\[
 L_l=\mathbb P(\operatorname{span}(a_l,w)).
\]
Call a label expandable when there are two or more choices. Since \(w\) is not a grid point, any expansion gives a decomposition of \(w\) as a linear combination with two nonzero coefficients of two pure grid tensors.

There are only three possible cases if any label expands.

1. If \(w\) is pure, each expandable line is a coordinate line. The nongrid pure point \(w\) has exactly one factor not in its coordinate grid (otherwise no such line could contain two grid points). Thus only one coordinate line through \(w\) can be expandable, and only one label can expand.

2. If the two grid tensors in a decomposition of \(w\) differ in \(k\ge3\) coordinates, this decomposition into two pure projective lines is unique. Flatten at one differing coordinate. The image on the remaining factors is the two-dimensional span of the two remaining pure tensors, which differ in at least two coordinates. Its only pure projective points are those two. Every other two-term pure decomposition has independent left and right factors at this rank-two flattening, so must use those same two right-factor lines. The left factors are then determined by the tensor. Consequently there is only one possible expandable line, and hence at most one expandable label.

3. Otherwise \(w\) is nonpure and a two-term decomposition differs in exactly two coordinates \(I=\{i,k\}\). For every common outside coordinate, flattening there has rank one. Any other two-term pure decomposition has the same outside factor at that coordinate: a sum of two rank-one matrices of rank one must share a left or right projective factor; sharing the entire right pure factor instead would make \(w\) pure. Hence every such decomposition lies in a fixed four-dimensional tensor fiber \(F_A\) with precisely these two varying axes, all other factors fixed grid points. Within those axes the matrix rank is two. Every expandable line lies in \(F_A\), and contains exactly two grid points differing in both axes. Since the \(a_l\) modulo \(w\) form a basis, there can be at most three such labels.

Distinct label lines have only the point \(w\) in common. This proves in particular that every row block is a point, a simplex on one label, or a cube of dimension at most three. The statement is symmetric for columns.

At a good-good matching with at least two common expandable labels, both residuals \(w,z\) must be in case 3. Let their varying coordinate pairs be \(I,J\), and their fibers \(F_A,F_B\). The restriction of \(B\) between these fibers has rank \(2^{|I\cap J|}\) if nonzero (each axis varying on both sides contributes rank two, one varying side contributes rank one, and outside fixed factors contribute scalars). For two common expandable labels \(l,k\), the triples \(w,a_l,a_k\) and \(z,b_l,b_k\) in the fibers have diagonal nondegenerate pairing. Thus the restriction has rank at least three, and \(I=J\). In particular all common expandable labels then change endpoints only inside a single pair of four-dimensional fibers on the same two coordinate axes.

## 3. Zero-free rectangles cannot create coupled relations

This removes the earlier ternary-alphabet limitation. Suppose a rectangle has no zero corner. It has two non-coordinate pairs \(a,a'\) and \(b,b'\) (coordinate-line cases always have zeros). Let \(I_A,I_B\) be their respective sets of differing coordinates, each of size at least two. Nondegeneracy of their 2-by-2 pairing matrix forces \(I_A\cap I_B\ne\varnothing\).

In fact \(|I_A\cap I_B|=1\). To see this, the determinant vanishes iff the product of the coordinate cross ratios
\[
 \prod_i \frac{(t_{i,a_i}-t_{i,b_i})(t_{i,a'_i}-t_{i,b'_i})}
 {(t_{i,a_i}-t_{i,b'_i})(t_{i,a'_i}-t_{i,b_i})}
\]
is one. A coordinate not varying on both sides has ratio one. At every common varying coordinate all four labels are distinct, since there are no zero corners. Over \(\mathbb C\), the cross ratio of four distinct finite points can take every value other than zero and one (choose three points and the fourth by a fractional linear equation, or move a quadruple on the projective line away from infinity). If there were \(k\ge2\) common varying coordinates, choose their ratios \(2,\ldots,2,2^{-(k-1)}\), filling all remaining label parameters with distinct values. This would give zero determinant. Yet for *every* such choice of distinct complex labels the fixed \((m-2)\)-matching has nonzero diagonal pairing, so its annihilator spaces are nondegenerately paired and two distinct grid tensors in each give bases. Contradiction.

Every corner of a zero-free rectangle is good-good. Its annihilator on each side is a two-term combination of the corresponding pair with both coefficients nonzero (each pairing with the opposite chosen endpoint is nonzero). If either pair differs in at least three coordinates, its dominating frame has only one expandable label by case 2. If both pairs differ in two coordinates, their varying coordinate pairs are distinct (intersection size one), so there cannot be two common expandable labels by the final paragraph of Section 2. Thus each of the four good-good generators occurs in this rectangle alone. The sole four-term relation can be eliminated by a unit pivot, leaving only free generators. This is valid for arbitrary alphabet sizes.

## 4. Localizing the remaining integral relations

After removing the zero-free relations as above, choose zero references everywhere else. A good-good generator occurring in just one relation can be eliminated by the unit coefficient in that relation; one occurring in none is free. Leave the other good-good generators (call them multiple generators) for now. Every multiple generator has at least two common expandable labels and hence has the common two-axis fibers of Section 2.

We prove that each connected incidence component of the remaining presentation that contains a multiple generator localizes to a complete two-axis subsystem. This is important: an arbitrary subset of a torsion-free matrix need not itself be torsion-free.

For a multiple matching, give it the tag
\[
 (I,F_A,F_B,T,\{(a_l,b_l):l\notin T\}),
\]
where \(I\) is its common coordinate pair, \(F_A,F_B\) are the respective four-dimensional fibers, and \(T\) comprises exactly the labels for which both endpoints lie in the corresponding fibers. Here \(2\le |T|\le3\): all common expandable labels belong to \(T\), and \(w\) together with the A tensors of \(T\) is independent inside \(F_A\). The tag includes actual labels, not just unlabelled sets.

A one-sided generator at the row of a multiple matching has the following intrinsic data. Its B frame dominates, so its annihilator \(w\) is unchanged and determines \(I,F_A\) uniquely. Its A frame is nondominating, with annihilator a grid point \(z_0\). The relation connecting the multiple generator to it arises at a common expandable label \(l\): one changes \(a_l\) to \(a'_l\) and the zero corner is \((a'_l,b'_l)\). Hence \(z_0=b'_l\) projectively, and \(F_B\) is exactly the fiber varying \(I\) through \(z_0\). Both the changed endpoints lie in the prescribed fibers, and all labels outside \(T\) remain fixed. The same argument applies at a column with sides exchanged. Thus every multiple relation incident to this one-sided generator yields the same tag. The residual grid point, not an arbitrary choice of a zero witness, determines the opposite fiber.

The tag is also preserved by all one-sided equality relations reachable from such a generator. For a row equality the B frame is fixed, so \(w,I,F_A\) are unchanged. The two A choices at the changed label differ in exactly the two axes \(I\), by case 3. The two nondominating A frames have distinct grid annihilator points \(z_0,z'_0\), namely their respective zero partners in the rectangle. Both differ from the fixed B endpoint of the dominating row. Thus the opposite rectangle set contains at least three points and must be a full coordinate line containing \(z_0,z'_0,b_l\). Its varying coordinate belongs to \(I\), because the two-dimensional pairing of the rectangle is nondegenerate and the A choices vary only on \(I\). It follows that \(z'_0,b_l\) are also in \(F_B\). The change preserves \(T\) and all outside edges. Column equalities are symmetric. This proves the claimed constancy throughout every incidence component meeting a multiple generator. Other components contain only unit equalities or free generators and have free cokernel.

Fix one tag and set \(t=|T|\). The annihilator of the \(j-t\) fixed outside B endpoints has dimension \(m-(j-t)=t+1\). It contains \(w\) and the \(t\) independent A endpoints in \(F_A\); hence it is precisely a subspace \(U\subset F_A\) of dimension \(t+1\). Similarly the opposite annihilator is \(V\subset F_B\), with nondegenerate pairing \(U\times V\). Every local induced \(t\)-matching between the grid intersections of \(U,V\) extends by those fixed outside edges to an induced \(j\)-matching, and conversely. Dominance of each endpoint frame is exactly local dominance, since any undominated grid point must lie in the corresponding outside annihilator. Candidate sets of a rectangle at a label in \(T\) are likewise exactly its local candidate sets.

For precision about components: take the *full* local presentation on these \(t\) labels, with the same zero references as the global rectangles, and perform the same free/unit eliminations of isolated zero-free rectangles and single-use good-good generators. A local good-good generator with multiple relations is also global multiple; a global multiple generator occurring in a local relation cannot have an additional relation outside \(T\). Indeed its residuals lie in \(U,V\) and are rank-two on the common axes by Section 2, forcing every common expandable label's endpoints into the fibers; labels outside \(T\) were fixed and cannot both lie there. Thus for any such local generator the multiple relation count agrees with the global count. Starting from the given tagged multiple component, every local equality or remaining multiple relation at one of its generators occurs globally. Conversely all global relations meeting this component are local by the tag constancy just proved. Consequently the component is an entire incidence component of the reduced local presentation, not a submatrix obtained by dropping relations. Unit eliminations preserve cokernels up to free factors; the full local cokernel being free suffices.

## 5. The two local systems have free integral cokernel

If \(t=3\), then \(U=F_A,V=F_B\). The pairing of these fibers is a nonzero scalar times the two-axis determinant pairing. The full local system is exactly the \(j=3\) rectangle presentation for \(K_2\times K_{n_i}\times K_{n_k}\). The [four-factor theorem](four-factor-theorem-agent25.md), exact blob 85ac0b79fa9b25f2ef7893f39f25e8f680179569 independently ACCEPTed in [Agent27's B review](review-b-and-finite-wedge-agent27.md), gives that \(\operatorname{Ind}(K_2\times K_{n_i}\times K_{n_k}\times K_4)\) is a wedge of 7-spheres for every pair of alphabets. Its all-three-active quotient has no degree-six homology by the two-sided support isomorphism. The predecessor quotient formula identifies that group with \(H_1(Q_{\rm local})\), since the suspension shift is five. The rectangle cokernel is therefore free. This uses only the independently reviewed four-factor result, not a five-factor assumption.

If \(t=2\), \(U,V\) are three-dimensional hyperplanes in the two four-dimensional fibers. An outside B endpoint has nonzero restricted pairing on \(F_A\) (otherwise the annihilator would contain all of \(F_A\)); it restricts to a scalar multiple of a decomposable two-axis determinant functional. Thus \(U=b_*^\perp\) for a grid point \(b_*\) of \(F_B\) with the same two-axis coordinates as that endpoint. Likewise \(V=a_*^\perp\). Nondegeneracy of \(U\times V\) forces \(B(a_*,b_*)\ne0\) (otherwise \(a_*\) is a left radical vector). Relabel the two axes so \(b_*=(0,0), a_*=(1,1)\). The local grids are the two crosses
\[
 A'=\{(x,y):x=0\text{ or }y=0\},\qquad
 B'=\{(x,y):x=1\text{ or }y=1\}.
\]
Adjacency is inequality in both coordinates.

Here the presentation is elementary, for all alphabet sizes. A two-point A frame dominates B' iff it consists of \((x,0),(0,y)\) with \(x,y\notin\{0,1\}\): a common coordinate permits a B' nonneighbor, and for points differing in both coordinates the only potential nonneighbors are \((0,0)\) and \((x,y)\), the latter belonging to B' iff \(x=1\) or \(y=1\). Similarly a dominating B frame consists of \((x,1),(1,y)\) with \(x,y\notin\{0,1\}\).

For a fixed ordered dominating B frame \(b_1=(x,1),b_2=(1,y)\) (or its label reversal), the four A choices are
\[
 a_1\in\{(0,y),(1,0)\},\qquad a_2\in\{(x,0),(0,1)\}.
\]
Exactly one choice dominates, \(a_1=(0,y),a_2=(x,0)\). Conversely a dominating A frame has four analogous choices and a unique good-good matching. The retained generators partition into blocks with one good-good generator \(g\), three bad row generators and three bad column generators. All relations stay in these blocks: the two-term relations preserve the row/column and a three-term relation uses that row/column's unique good-good matching. There is no zero-free rectangle since on two axes the non-coordinate endpoint pairs would differ on both axes, contradicting Section 3 (the rank-three local argument is the same, using one fixed matching edge and two-dimensional opposite annihilators).

In a row block, the bad generators with one alternate A choice are each identified with the generator with both alternate choices. For instance when \(a_2=(0,1)\) is fixed, the opposite candidates for \(b_1\) form the full line \(\{(s,1)\}\); the two choices for \(a_1\) have distinct zero partners \((0,1),(1,1)\), and \(b_1=(x,1)\) is dominating. The zero-reference two-term relation identifies these two row generators. The other equality follows by exchanging the axes/labels. Column equalities follow by exchanging sides and labels 0,1. Thus the three bad row generators become one \(u\), the three bad column generators become one \(v\). The good-good matching has a one-zero rectangle at each label and hence relation \(g=u+v\). For example with \(a_2=(x,0),b_2=(1,y)\) fixed, the two possible choices on each side are \((0,y),(1,0)\) and \((x,1),(1,0)\) respectively; the alternate-alternate corner is zero and the remaining three are edges. All other relations are equalities or this same equation. Each seven-generator block has free rank two after five unit pivots. If either alphabet has size two there are no dominating frames and no retained generators. This proves the local claim without a finite-alphabet assumption.

Sections 1–5 prove the full labelled rectangle cokernel torsion-free, hence \(H_1(Q)\) free. In the graph-plus-2-cells model all other reduced homology is free too. The suspension of a connected 2-dimensional CW complex with free \(H_1\) is simply connected with free homology in degrees two and three and is a wedge of spheres: choose a basis of \(H_2\) represented by 2-spheres by Hurewicz; after taking a simply connected 3-dimensional CW model, the attaching maps in degree three are determined by their degrees, and the Smith normal form has only unit nonzero factors. Equivalently use surjectivity of the degree-three Hurewicz map for a simply connected complex and homological Whitehead. Disconnected components add circles upon suspension. Thus \(X/Y\simeq\Sigma^{2j-1}Q\) is a wedge in the three asserted degrees.

## 6. Actual unsuspended spherical generation and the smaller finite criterion

We explain the step beyond the predecessor's stable summand, rather than infer unstable sphericity from stable homology. For the single active coordinate use the ordinary omission subcomplex \(Z=\bigcup_l X_{\widehat l}\), missing an active label entirely. It is contained in the two-sided omission \(Y\). The fold decomposition identifies both \(H_*(X,Z)\) and \(H_*(X,Y)\) with the same all-active summand and the quotient map induces the identity on that summand. Both quotients are simply connected: \(X\) is simply connected, and \(Z,Y\) are connected subcomplexes (all missing-label complexes contain the base-label simplex, and each missing-side complex is connected through its two binary sides and base-label vertices). Collapsing a connected CW subcomplex preserves simple connectivity. Homological Whitehead gives \(X/Z\simeq X/Y\).

For a binary-axis product use the [Dowker suspension decomposition](review-b-and-finite-wedge-agent27.md), Section 3 Theorem B. Write \(X=U_0\cup V_0\), where \(U_0\) is the full A-side simplex and \(V_0\) is the union of closed stars of B-side vertices. Both are contractible and their intersection \(D\) is the complex of A-side faces having a common compatible B-side witness. For any collection of omitted labels, \(U_0,V_0,D\) restrict to the same three complexes on the smaller alphabet. For the star union and witness complex, if a face on that smaller alphabet has a witness in the full alphabet, folding the omitted labels of that witness gives a witness in the smaller alphabet. All finite intersections of the restricted star unions are therefore the restricted star union for the combined omissions, and are contractible; all intersections of restricted A simplices are also contractible. The nerve lemma shows \(Z\cap U_0\) and \(Z\cap V_0\) contractible. Their quotients \(U_0/(Z\cap U_0)\), \(V_0/(Z\cap V_0)\) are contractible and intersect in \(D/Z_D\), where \(Z_D\) is the union of the omitted-label Dowker complexes. The homotopy pushout along CW inclusions yields
\[
 X/Z\simeq \Sigma(D/Z_D).
\]
Since \(D/Z_D\) is connected, this is the usual based suspension. The actual suspension splitting of \(D\) by commuting coordinate folds, applied only in this last coordinate, identifies \(\Sigma(D/Z_D)\) as the homotopy summand of \(X\simeq\Sigma D\) for these \(j\) active labels. The same argument after folding inactive labels supplies each of the \(\binom{c-1}{j}\) blocks, simultaneously by that splitting. These are therefore actual wedge summands with spherical homology, not merely stable retracts. Applying commuting projections from the other coordinates preserves spherical generation and freeness of each multicoordinate block (Hurewicz is additive in these dimensions).

Let \(r=q+2\) denote the number of factors. Agent27's [maximal-support matching theorem](top-support-matching-theorem-agent27.md) already handles active count \(m=2^{r-2}\), and larger counts vanish. This theorem handles \(m-1\) in every varying coordinate of a binary-axis product. Thus all residual profiles have \(1\le k_i\le m-2\). The earlier finite test \(K_2\times K_m^{r-1}\) improves to \(K_2\times K_{m-1}^{r-1}\), both for unsuspended mixed wedges and integral torsion-freeness. Indeed, if the smaller test is a wedge, its coordinate retracts have free spherical homology, all residual support blocks are projected from them, and all high blocks are already free and spherical by the two theorems. Simple connectivity and homological Whitehead finish. The converse is immediate, and for torsion alone the integral direct splitting suffices.

For \(r=5\), combine \(k_i\le6\) in the four varying axes with Agent27's [joint profile cutoff](binary-two-sided-support-agent27.md), \(\sum_i(k_i-1)(16-k_i)\le192\). Among the 126 sorted positive quadruples bounded by six, 124 pass. The only maximal active tuples are \((4,6,6,6)\) and \((5,5,6,6)\), by direct arithmetic enumeration (or checking their immediate successors). Adding one to every entry gives the two test products in the theorem. No assertion is made for nonbinary products or the lower-support blocks of these tests.

## 7. Exact diagnostics and larger mixed-alphabet computations

The analytic proof above needs no new large census. The small independent labelled local checker tests the two complete local systems at alphabet sizes (2,2),(2,3),(3,3), and the cross system at (3,4),(4,4),(3,5),(5,5). For cross sizes \(n,k\), it confirms \(14(n-2)(k-2)\) retained labelled generators, \(8(n-2)(k-2)\) nonzero two-term and \(4(n-2)(k-2)\) three-term columns, and integral rank \(10(n-2)(k-2)\). The full ternary local system gives 504 generators and rank 432, as in the predecessor.

For \(q=3,j=7\), a mixed-alphabet extension of the exact enumerator and packed labelled lift computes the following. All ranks are for a **fixed** seven-active-label block in the remaining coordinate, with labels distinguished. The choice of zero reference is an integral cycle-basis change, not removal of any 2-cell; retain the total 2-cell count including zero columns.

| Base grid axes | Unlabelled 7-matchings | Rectangles | rank \(d_2\), labelled | \(b_{13}\) | \(b_{14}\) | \(b_{15}\) |
|---|---:|---:|---:|---:|---:|---:|
|3,3,3|355752|503820|684754560|1088640|22861440|2835907200|
|3,3,4|2651616|3671568|5205876480|4354560|117573120|21272025600|
|3,3,5|13627440|20038320|26018496000|10886400|381024000|119968128000|

For (3,3,4): 1606176 matching edges, 275400 centers on each side, 14991336 six-edge contexts, 5253552 rectangle relations including 3913920 zero columns; the nonzero columns have sizes 2 and 3, counts 873504 and 466128. For (3,3,5): 7795440 matching edges, 1279800 centers per side, 74966760 six-edge contexts, 28965600 rectangle relations including 22079520 zero columns; counts 4602960 and 2283120. Neither profile has a zero-free rectangle. All exact reduced incidence components have monodromy orders 1 or 5 and largest labelled lift 1410 nodes. Every remaining relation reduced by unit integral elimination (no nonunit residuals). For (3,3,4), the original arbitrary-reference presentation had 36 components of monodromy order 2520 and largest lift 13910400 nodes; the zero-reference change removes this artificial complexity. The signed Euler ranks are 21158807040 and 119597990400 respectively. The computations use no modular inference of integral rank.

Replays: compile the mixed generator and packed compressed analyzer under sims with g++ -O3 -std=c++17. The generator takes either a single q for q ternary axes, or the actual alphabet sizes as separate arguments; redirect output to a temporary file, then pass the file to the analyzer. The analyzer is specialized to the zero-reference 2/3-term presentation and **asserts** its hypotheses; it does not silently treat an unexpected zero-free relation as absent. The analytic theorem covers zero-free rectangles independently. The larger (3,3,5) intermediate is about 489 MiB. The local checker is standalone Python. Exact commands (from the problem dossier root):

```sh
g++ -O3 -std=c++17 sims/nearmax-mixed-agent25.cpp -o /tmp/nearmax-mixed
g++ -O3 -std=c++17 sims/nearmax-compressed-agent25.cpp -o /tmp/nearmax-compressed
/tmp/nearmax-mixed 3 3 4 > /tmp/nearmax334.txt
/tmp/nearmax-compressed /tmp/nearmax334.txt
/tmp/nearmax-mixed 3 3 5 > /tmp/nearmax335.txt
/tmp/nearmax-compressed /tmp/nearmax335.txt
python3 sims/nearmax-local-cross-agent25.py
```

The local cutoff enumeration is `p=[k for k in combinations_with_replacement(range(1,7),4) if sum((x-1)*(16-x) for x in k)<=192]`; retain the componentwise maximal tuples.

No additional original-problem count. The central mathematical contributions are the universal integral localization theorem, the elimination of zero-free rectangles, and the actual (unsuspended) binary-axis support criterion. Independent review requested; unresolved cases are the remaining lower-support tests.
