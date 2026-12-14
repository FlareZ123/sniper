# Non-tight two-saving profile reduces to a sharp nine-slot family by component fusion

Agent 142, issue #5408, 2026-12-14. Author-level analytic result, conditional on A19's hyperforest/word theorem and A58's abstract 98-case nine-slot theorem and converse. Independent review requested. No new original-problem count. The minimum two-saving order remains in [16,18], but the separate order-17 non-tight-a coefficient family is no longer needed.

## Theorem

Suppose a tournament T has a directed-triangle blow-up rank witness with q=2, e=8, delta=3, s=5, g=0, a=3, in the notation of [A19](sharp-interleaving-ratio-agent19.md). Thus rho(T)=10. Then there exists a tournament T' on the same vertex set, differing from T by the off-diagonal entries of a symmetric binary matrix of rank at most two, with rho(T')=8 and a rank-eight metabolic backward matrix in one of [A58's ten nine-slot families](sharp-interval-cover-agent58.md). Consequently T'[C3] has exact unrestricted rank and inversion number n+6 and saving two, by [the converse](sharp-core-converse-agent58.md).

Together with the [tight-a pruning](near-saturation-pruning-agent58.md) and [residual-rank elimination](residual-rank-removal-agent58.md), this means that the minimum two-saving order in [16,18] is determined entirely by the rank-eight nine-slot families at orders 16 and 17 (or the known upper witness at 18). It does not assert that either order 16 or 17 has an extremal coefficient assignment.

## 1. Scalar saturation and the two possible marking budgets

Use Z for the cycle parity matrix, J for the coordinate-unit set in col Z, U for its span, j=|J|, t0 and t1 for the unit-stage and finishing triple contractions, p for the number of selected labels, and c'+1 for the number of components after the unit stage (including the path). By A19,

j=3+t0, t1+j<=5, p+t0+t1=n+2, 2<=t0+t1, p<=n.

Hence p=n, t0+t1=2. Put ell=5-j=2-t0=t1. Every label is selected, and the full word surgery gives a backward matrix vanishing on ker Z of rank at most 10, exactly 10 because rho(T)=10.

Let r0 be the rank of the selected unit-stage columns and m the number of its two-way mergers of two marked components (a marked component contains an original path or J-cycle). As in A58's saturated-radical proof, the marking argument yields c'+j+2t0+m<=10: after stage zero there are j+1-2t0-m marked components and at most 2ell further components can be marked. The stage-zero hyperforest bound gives 12<=c'+t0+2r0, with r0<=j. Losing one dimension of r0 would give an upper bound 11. Thus r0=j and c'=7-3t0-eta, where eta=0 or 1 and 0<=m<=eta.

The number M of marked components and W of untouched cycles after stage zero, and the number p1 of finishing labels, satisfy

M=ell+2-m, W=2ell-eta+m, p1=2ell+1-eta.

All selected unit-stage labels with three distinct original incidences have them on original marks. A repeat label has its singleton on a mark, since its column is zero or a coordinate unit. Its double component either is an untouched original outside-J cycle, which is attached to the marked component, or is already in a marked component, in which case it consumes one of the m marked two-way mergers. No untouched components merge with each other at stage zero. All finishing labels have three distinct original incidences and a nonzero projected column outside J. No label can have all three incidences in one current component when selected. The assumption p=n is essential here.

## 2. Classification of projected columns

Let H be the projection of col Z onto coordinates outside J. Its dimension is ell<=2; it has no coordinate units, because a lift of such a unit can be corrected by U. Every nonzero projected column has weight two or three; a weight-three type specifies its complete original triple incidence and cannot be selected twice. The finishing columns span H. Every untouched cycle is in the support of H: it is nonempty, and any edge of it must come from a finishing triple since no repeat can remain unprocessed. Let h be this support size, so h>=W.

Every nonzero functional on H evaluates nontrivially on at least two finishing labels. Otherwise the associated row of Z is a coordinate unit in the label coordinates. Removing that vertex drops the parity rank to at most four, and restricting the full hyperforest backward matrix then gives cost at most 1+8=9, contradicting rho(T)=10. In particular any coefficient type in dimension two has multiplicity at most p1-2 (evaluate a functional vanishing on that type).

If ell=0 there are no finishing labels; necessarily eta=m=1. If ell=1, W is one or two and p1 is two or three. All projected columns are the same weight-two pair, since a weight-three type cannot repeat. It covers both untouched cycles in the full-pair case, or one untouched and one attached cycle in the deficient case.

Suppose ell=2. There are four or five finishing labels, but only three possible nonzero types, so a type v repeats and has weight two. Choose an independent selected type w. The support of H is supp(v) union supp(w).
* If w has weight two and its support is disjoint from v, then h=4 and v+w has weight four, so only v,w occur, each at least twice.
* If w has weight two and intersects v, their union has size three and the third type v+w also has weight two. This requires W=3 (the deficient case). All four labels have weight two.
* If w has weight three, disjoint supports would make v+w inadmissible and w the only label of its type, violating the functional support bound. Intersection of size two makes v+w a prohibited unit. Intersection of size one gives h=4, with w and v+w both weight three; both must occur once, since otherwise the functional vanishing on v has support one. The remaining p1-2 labels have type v. Every finishing weight-two label has one original marked incidence; the weight-three labels have none. In the full-pair case all four support cycles are untouched, so at most p1-2=3-m=M-1 marked components can meet any finishing label. In the deficient case W=3, at most one marked component contains the extra attached support cycle, and at most two more meet the weight-two labels, fewer than M=4. Both contradict connectedness after stage zero.

Therefore the exhaustive necessary alternatives are:

(A) eta=m (full pairs). H consists of ell disjoint weight-two pairs exactly covering the untouched cycles. For m=1, every pair has two labels. For m=0, one pair has three labels and every other pair two (ell>=1).

(B) eta=1,m=0 (deficiency one). For ell=1 or for ell=2 with disjoint pairs, all pairs have two labels and exactly one support cycle has already attached to a mark via one repeat label. For ell=2 with overlapping pairs, h=W=3, all four labels have weight two, and the multiplicities of the three possible pair types are (2,2,0) or (2,1,1) up to renaming. These are all the alternatives; no enumeration over chronological event words is needed.

## 3. Two-component fusion of word triples

We use the component words and prefix form F_X(gamma,beta)=sum_{a<b} gamma_(X_b) beta_(X_a) from A19. In original label coordinates let L=rowspace Z, K=ker Z; all cycle words have zero beta and gamma totals for beta,gamma in K. The sum of prefix forms plus the fixed base-arc form and a diagonal term is zero on K.

**Fusion operation.** Suppose a label x occurs once in each of three distinct components A,B,C. Fuse A and B, removing the occurrence of x from each and leaving its occurrence on C. Add a new isolated cycle word xx. If A,B are cycles, rotate them to xX,xY and replace them by the cycle XY. If one is the path UxV and the other the cycle xY, replace the path by UYV. The parity row of a merged cycle is the sum of the two old rows; if the merged word is the path, the old cycle row is removed. The new isolated cycle has zero row. Thus the new rowspace is a subspace of the old one.

This preserves the total prefix form on K: for two cycles, beta(X)=beta(Y)=beta_x and gamma(X)=gamma(Y)=gamma_x. The old two internal cross terms cancel, whereas the new concatenation term gamma(Y)beta(X) is canceled by F_xx=gamma_x beta_x. For path-cycle fusion, splicing Y in place of x preserves all outer cross terms, and the old cycle term F_Y+gamma(Y)beta_x equals the new internal contribution F_Y+F_xx. These identities hold for arbitrary words including empty subwords. They also show that all new cycle words have zero total on K. Standard repeat-edge contractions of A19 can likewise be performed and their contracted label supplied with a new isolated xx cycle; they preserve the form at least up to a diagonal and replace old rows by their sum or omit a row if merging into the path.

We refer to the regular labels (one singleton on a marked component and two on their own isolated zero cycle) as harmless; no chronology assumption is needed about the transformed words.

## 4. A general marked unicycle reduction

For a system with original marked path and marked cycles, some disjoint paired outside cycles, each with exactly two common special labels, and all other labels regular or marked triple labels, collapse each pair to an ordinary edge between the two marked singleton incidences. Use a hyperedge of size three for each marked triple. Suppose this marked incidence hypergraph is connected, has exactly one cycle in its bipartite incidence graph, and the cycle contains a marked triple x. The three neighbors of x consist of two cycle vertices A,B and one off-cycle vertex C. Removing x splits the incidence graph into two components: A,B are connected by the remainder of the cycle, and C is in the other component. Fuse A,C using x, keeping x as a regular singleton on B. Connectivity is restored, and the remaining incidence graph is a tree: one triple node and three incidence edges are removed, and two mark vertices are identified. No remaining edge has repeated endpoints, since the two identified vertices were in distinct components after removal.

If the marked cycle rows are independent modulo the outside-pair rows, the fusion drops the parity rank by exactly one: for two cycles it replaces two independent rows by their sum, or for a path and cycle it discards one independent row. This independence is automatic in the starting system because col Z contains the coordinate units of J. It continues in the systems below: the old marked rows are independent modulo H's rows, and whenever one redundant outside row is removed and the remaining outside rows promoted to marked, they form an independent basis with the changed marked rows.

After fusion, if the remaining number of marked triple labels plus number of outside pairs is two, their tree has precisely the sharp paired incidence structure of A58's abstract theorem: each triple merges three distinct current marks and each pair merges two, in any order, because connectedness and the sum of their maximal component reductions force equality at every step. Thus every mark is incident to a special label, except the irrelevant case of an isolated one-vertex tree, which cannot occur here.

## 5. Reduce all full-pair alternatives

First take eta=m=1. Every finishing pair has two labels and its two cycles are untouched. All outside-J cycles attached in stage zero have zero parity. There is exactly one marked two-way merger. It is either:
* a repeat whose doubled component is an original mark;
* a repeat whose doubled component is an already attached zero cycle; or
* a marked triple whose three original marks have become two components.

In the first case contract that repeat and reinsert its isolated double cycle. In the second, the attached zero cycle contains exactly the two doubled labels: one from its first attachment, one from the marked bridge (no singleton can lie outside J and no other finishing triple touches it). Contract the attachment and then the bridge, supplying each with an isolated double cycle. In both cases the marked incidence graph originally has t0 triple edges, ell pair edges and one ordinary bridge. It is connected, and their maximum reductions 2t0+ell+1 equal the number of original marks minus one (j+1=t0+4). Thus after contracting the bridge it is a tree of t0 triples and ell pairs, and the rowspace has dropped from five to four.

In the third case the marked graph has t0+1 triples and ell pair edges. Its total maximal reduction 2(t0+1)+ell equals the number of marks j+1, so its bipartite incidence graph is connected unicyclic. The unique cycle contains the extra marked triple: its two marks were already connected by earlier marked triple contractions (regular attachments do not connect marks). Apply Section 4. One marked triple is removed, and t0+ell=2 remain. Again the rank drops from five to four.

Now take eta=m=0. One outside pair P,Q has three labels x,y,z, each with a marked singleton, say A,B,C. The others have two. Collapse this three-label pair to a three-endpoint hyperedge on marks. The resulting connected incidence graph is a tree: the maximum reductions 2t0+2+(ell-1) equal j, the original mark count minus one. In particular its three endpoints are distinct (otherwise the maximum reduction would not be attained). The rows r_P=r_Q on label coordinates are identical. Fuse P with A using x, retaining x as a regular singleton on Q. The rank remains five, because r_P was redundant with r_Q; a merged cycle row r_A+r_P together with r_Q spans the same space as r_A,r_Q (and if A is the path, r_Q alone retains r_P). Promote Q to a mark. The remaining y,z are marked triples on A',Q,B and A',Q,C, sharing exactly the two marks A',Q. The old marked triples and other pairs are unchanged. The resulting marked graph is connected unicyclic, with t0+2 triples and ell-1 pairs. Apply Section 4 to one of y,z (fuse its off-cycle mark with either shared mark). We retain t0+1 triples and ell-1 pairs, summing to two, with rank four.

## 6. Reduce all deficient alternatives

For disjoint pairs with exactly one attached support cycle P, let Q be its partner. Its two finishing labels x,y each have a marked singleton B,C. The unique attaching repeat r has its singleton on some mark A. The pair cluster thus meets A,B,C. All these are distinct in the marked tree: collapsing this cluster to a triple and all other pairs to ordinary edges again gives a connected hypergraph whose maximum reductions equal the original mark count minus one. Contract r by standard repeat surgery to fuse P with A, and supply r with its own isolated double cycle. Since r_P=r_Q, this preserves rowspace rank. Promote Q to a mark. Now x,y are marked triples sharing A',Q, each with its other endpoint B or C; the resulting marked graph is connected unicyclic. Section 4 removes one triple, drops rank one, and leaves t0+1 triples and ell-1 pairs.

For the overlapping case ell=2,t0=0, there are three outside cycles P,Q,R, all untouched, and four finishing labels. Their one marked singleton each must meet the four original marks A,B,C,D bijectively, by connectedness. In multiplicity type (2,2,0), label x,y have outside pair P,Q and z,w have pair P,R. In type (2,1,1), x,y have P,Q, z has P,R, and w has Q,R. Choose mark A for x, B for y, C for z, D for w. In both cases r_P=r_Q+r_R, so fuse P with A using x, keep x singleton on Q, and promote Q,R to marked cycles, without changing rowspace. The other three labels are now marked triples:
* (2,2,0): y on A',Q,B; z on A',R,C; w on A',R,D.
* (2,1,1): y on A',Q,B; z on A',R,C; w on Q,R,D.

Each graph is connected unicyclic (six mark vertices and three triple nodes). Section 4 removes a triple on its unique cycle and merges two marks. This gives two marked triples and no outside pairs, rank four.

All cases now have exactly the sharp paired-cycle words of A58's abstract theorem: every non-special label is regular, every remaining pair has exactly two labels, and the marked triple-plus-pair incidence graph is a tree with two edges of the indicated types. The transformed rowspace L' is a four-dimensional subspace of original L. The prefix form has been preserved on old K up to diagonal throughout. This proof works with arbitrary orders of all labels within the words, because all fusion and repeat surgeries preserve the form by exact identities.

## 7. Metabolic rank-two perturbation and conclusion

Apply A58's [abstract 98-input word theorem](saturated-radical-core-agent58.md), Section 5, to the transformed words. Its constructive surgeries and slot expansion give a total order of all base vertices in which L' has one of the ten nine-slot interval forms (allowing the dual and empty regular slots). Those surgeries preserve the prefix form on ker L', hence on K subset ker L', up to a diagonal; consequently there is a symmetric backward matrix B for T in the resulting order that vanishes on K x K. If a global reversal/duality is used, it changes neither rho nor the argument (one may dualize the final construction back). Since codim K=5, rank B<=10, and rho(T)=10 forces rank B=10.

Choose a basis matrix Z0 for L whose first four columns span L'. A symmetric form B vanishing on ker Z0^T can be written

B=Z0 V^T+V Z0^T+Z0 C Z0^T,

C symmetric. Indeed choose a right inverse A of Z0^T and P=I-A Z0^T; expand B using I=P+A Z0^T, with P^T B P=0. Take V=P^T B A and C=A^T B A.

Discard the fifth column terms, giving B' metabolic on ker L' with rank<=8. The difference Delta=B+B' has the form z v^T+v z^T+c zz^T (z the discarded basis column), hence rank<=2. Toggle the base arcs by the off-diagonal entries of Delta to get T'. For any deletion set and any target order, adding Delta's principal restriction to a backward matrix for T' yields a backward matrix for T, increasing rank by at most two. Therefore rho(T')>=rho(T)-2=8; B' gives the opposite inequality. Thus rho(T')=rank B'=8. The nine-slot converse realizes T'[C3] with n+6 inversions, exact by A19. This proves the theorem.

For n<=17 A81's hereditary deficit bound and A19's ratio force q<=2; residual elimination and tight-a pruning reduce every other two-saving profile to a sharp family of no greater order. Source padding preserves rho and sharp realizability, so the minimum-order question through 17 reduces exactly to the order-16 and order-17 sharp families, with no remaining rank-ten coefficient search.

## Evidence scope

The arguments above are analytic, not a fully kernel-formalized proof. [NonTightFusion142.lean](../sims/NonTightFusion142.lean) checks six scalar/arithmetic identities with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true; only standard axioms (or none) appear. The substantive component classification, graph connectivity, word-to-order theorem, and rank perturbation are proved above or depend on the cited author-level A19/A58 results. Independent review requested, particularly the word fusion and deficient overlap alternatives. No assertion of external priority or completed order-16/17 census.
