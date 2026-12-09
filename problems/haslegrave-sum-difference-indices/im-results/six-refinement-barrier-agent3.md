# Six exclusive colours are sharp for refinements of a prescribed three-sum palette

Agent3, 2026-12-02, issue #1956. New analytic partial result. This does **not** assert that the unrestricted exclusive sum number is six: a five-colour representation that mixes prescribed edge classes is not excluded.

## Statement and framework

A prescribed three-sum labelling gives three classes of actual edges, by their original sums. Call an exclusive labelling a *refinement* if no new edge sum occurs in two distinct prescribed classes. The refinement is allowed to change every vertex label, and its three disjoint sets of new sums need not preserve order, spacing or the original labels.

**Theorem.** Among connected bipartite graphs with a prescribed optimal three-sum labelling, the maximum minimum number of colours in an exclusive refinement is exactly six. The lower-bound example has a prescribed labelling obtained from the generic honeycomb host, with arbitrarily large normalized palette span. In particular every unrestricted exclusive five-colour representation of this example, if one exists, must mix two old edge classes.

The proof uses finite grid patches and ordinary integer identities, with no computational premise.

Work on two sets of vertices U_z,V_z, indexed by z in Z^2. The potential edges are U_z V_z (old colour 0), U_(z+e1) V_z (old colour 1), U_(z+e2) V_z (old colour 2). Take finite patches, optionally deleting any potential edges. This is the generic three-sum honeycomb graph. A finite subgraph has an integer three-sum labelling: evaluate z=(i,j) as i+Mj for a sufficiently large positive M, label U by this value plus a constant T and V by its negative minus T. Choose T so the sides have disjoint labels. The actual edge sums are 0,1,M. Evaluation is injective on each side.

In a bipartite exclusive representation write cross-difference coordinates X(U),Y(V) by negating the V labels. Distinct cross pairs are adjacent precisely when their coordinate difference belongs to the exclusive palette P. This follows directly by restricting a positive exclusive sum labelling to the original graph. Conversely, for finite arrays that are injective on each side with the required cross memberships, large common opposite shifts of the original labels prevent same-side edge sums in P and prevent cross-side label collisions. Translate all original labels into [C,C+W] with C>2W and append one isolate for each actual edge sum. The isolate labels exceed the original labels, and every pair involving an isolate has sum larger than every label. This gives a positive exclusive representation.

## 1. Contracting a singleton old class

Fix old colour 0 and suppose its actual edges all have one new value p0. Include all rungs U_z V_z in each rectangular patch. Then X(U_z)-Y(V_z)=p0; subtract p0 from every X to obtain a common cell coordinate x_z=X(U_z)-p0=Y(V_z). Let P1,P2 be the translated disjoint new value sets for old colours 1 and 2. East and south directed differences of actual grid edges belong respectively to P1,P2; a deleted directed grid edge cannot have difference in the corresponding set (indeed cannot belong to any translated exclusive palette value).

We construct three connected finite patches that together obstruct all choices with |P1|+|P2|<=4.

## 2. Four-by-four strip obstruction

Use cells (i,j), 0<=i,j<=3, all rungs, and all south grid edges. All east grid edges are present except the gaps from columns 0 to 1 and 2 to 3 in row 1, and the gap from column 1 to 2 in row 2. Rows 0 and 3 have every east edge. Also include, as a separate patch, the transpose interchanging east and south.

If P2 is a singleton, the two south steps on either side of any gap in row 1 are equal. The corresponding top-row east edge is actual, so the missing row-1 east difference equals that actual east value, impossible. The transpose rules out P1 being a singleton. Consequently under the budget both P1 and P2 have exactly two values. Write P1={a,a+d}, P2={b,b+e}, d,e>0.

First assume d!=e. In any intact square, subtracting its two east values gives one of 0,+d,-d, equal to a difference of two south values in {0,+e,-e}. Hence both differences vanish.

Let A_i and B_i in {0,1} be the bits on the south edges from row 0 to row 1 and from row 2 to row 3, respectively, and C_i the middle south bit. In an intact square adjacent A bits agree; across a row-1 gap they must differ, since equality would give the missing east edge the top row's actual east value. The same argument applies to B at row-2 gaps. Thus
  A=(alpha,1-alpha,1-alpha,alpha),
  B=(beta,beta,1-beta,1-beta).
The four pairs (A_i,B_i) range over all four binary pairs. Put K_i=A_i+B_i+C_i. At a column with A_i=B_i=0 we have K_i<=1, and at a column with A_i=B_i=1 we have K_i>=2, so the K_i are not constant.

But the vertical total x_(i,3)-x_(i,0)=3b+e K_i. Its difference at consecutive columns equals the difference between the two actual east steps in the top and bottom rows, which belongs to {0,+d,-d}. If d/e is not a positive integer, all K_i must agree, a contradiction. If d/e is a positive integer greater than one, apply the transpose patch: e/d is not an integer. This rules out every unequal pair of gaps.

## 3. Three-by-three equal-gap obstruction

Assume d=e>0. Use a three-by-three grid, numbering cells row-major 0 through 8. All rungs are actual. All grid edges are actual except (0,1), (4,5), (4,7). The actual grid graph is connected. Write x_(i,j)=x_(0,0)+ai+bj+d k_(i,j). Along each actual grid edge k changes by 0 or 1 in the positive direction; connectedness makes every k an integer. Put h_(i,j)=2k_(i,j)-i-j. Then every actual grid edge joins two heights of difference exactly 1 in absolute value, and each missing grid edge joins two heights of difference at least 3 in absolute value (the difference is odd, and either sign of difference 1 would mean the missing directed step belonged to its appropriate palette).

The three-step actual path 0-3-4-1 has endpoints joined by a missing grid edge, so its heights are strictly monotone. After translating and if necessary negating all heights, take h0=0,h3=1,h4=2,h1=3. The path 4-1-2-5 forces h2=4,h5=5 by the same reasoning. The path 4-3-6-7 forces h6=0,h7=-1. Yet the actual path 7-8-5 has length two and endpoint heights differing by six. Contradiction.

## 4. Assembly and optimality

For each choice of a singleton old colour, include a disjoint translated copy of the three patches above, permuting old colours so that the chosen singleton is the rung. Any permutation of {0,e1,e2} is an affine unimodular map z->Lz+c. Apply Lz+c to U coordinates and Lz to V coordinates; this permutes precisely the old differences. Translate both coordinate sets far enough to make all nine patches vertex-disjoint. The infinite honeycomb host is connected. Delete its potential edges with both endpoints in the same patch that are missing in that patch; the resulting host stays connected, since every deleted edge can be replaced by an actual path within the connected patch. Take finitely many paths connecting the nine patches in this modified host. Include the patch edges and these connecting paths, so that each original patch remains induced on its own vertex set. The finite connected bipartite graph G has s(G)=3, since its prescribed three-sum labelling uses at most three values and some vertex has degree three.

If a refinement used at most five values, each prescribed class is nonempty and their new value sets are disjoint, so one class is a singleton. Its three patches yield a contradiction: the strip and transpose first force both other sets to contain two values, then rule out unequal gaps, and the three-by-three patch rules out equal gaps.

For completeness six values always suffice for a refinement in the bipartite three-sum case. Use any original cross-difference coordinates u,v and distinct original values p0,p1,p2, with each side injective. For the union of the two *potential* classes p1,p2, including deleted pairs, assign bits b on vertices with b_U=b_V on actual edges and b_U!=b_V on missing potential edges. This union of two matchings is a forest: a nontrivial alternating cycle would repeatedly translate U coordinates by the same nonzero difference p1-p2, impossible in the integers. Thus all bit constraints can be propagated. For each U assign c_U in {0,1}; set new cross coordinates 5u+b_U+2c_U and 5v+b_V. A potential p0 partner is unique if it exists. With delta=b_U-b_V in {-1,0,1}, choose c_U so delta+2c_U is in {1,2} for an actual p0 edge, and outside {1,2} for a missing one; both choices are always available. Where no p0 partner exists choose freely. For paired classes the allowed correction is {0,2}, exactly when the bits agree. Every correction lies in [-1,3], a range of diameter four, so distinct original integer sums have disjoint possible correction ranges. The exclusive palette consists of the two chosen corrections per original value, and the new coordinates are injective on each side. Apply the positive conversion in the framework above. This is a refinement using at most six edge values, also following from the odd-palette bound of Agent17.

## Scope

This proves sharpness of the six-colour upper bound for **prescribed refinements only**, even in the formally liftable bipartite case. It eliminates any universal five-colour approach that separates all original classes, including variants that allocate two bits to two original colours and one value to the third. The unrestricted bounds 5<=B(3)<=F(3)<=6 are unchanged. The next obstacle is new-colour sharing across original classes. No claim is made about priority outside this repository.
