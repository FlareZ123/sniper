# Four affine representations and exclusion of seventeen-position fibers (A31)

**Status:** Author-level strengthening of [the large-fiber theorem](large-fiber-secant-obstruction-agent31.md), p=5, issue #4309. Every hypothetical family-B minimal zero-sum sequence of length 38 admits a support-minimal representative with **m_g<=7 for every type** (fiber length <=15). In fact no 17-position fiber can occur in any support-minimal representative. This closes the m=8 case left in the previous checkpoint and does not rely on an additional search over candidate sequences. The smaller-fiber and high-multiplicity regimes remain open. No original-problem count change.

## 1. Inputs

By the preceding theorem, it suffices to exclude a fiber with m=8. Its 17 positions have distinct labels forming a projective cap, each label occurring at most twice. They lie in an affine hyperplane H={v:lambda(v)=1} in F5^4 and span V. Every affine plane in H contains at most ten of the positions, counting multiplicity. By the same-row quota-rank theorem, all positions in all other same-row types are also in H.

We use the elementary disjoint-bases criterion for a vector matroid on a multiset E of positions: k disjoint rank-r bases exist iff |E outside U|>=k(r-dim U) for every linear subspace U (equivalently all subsets S with U=span S). This is the matroid union rank formula max size of a union of k independent sets = min_S (|E minus S|+k rank(S)); a union of size kr consists of k bases. For our rank-four matroid, subspaces of dimensions 0,1,2,3 contain at most 0,2,4,10 positions respectively: this follows from nonzero labels, projective cap and the affine plane bound. Consequently after deleting one position there are three disjoint bases (16-occupancy >= 3*(4-dim U)); after deleting at most five positions there are two disjoint bases (12-occupancy >= 2*(4-dim U)). Every basis of positions in H has affine hull H because all lambda-values equal one.

## 2. A special property of PG(2,5)

Call a point external to a cap C a *free extension point* if it lies on no secant of C. For a four-point cap, normalize its points projectively to e1,e2,e3,(1,1,1): the first three form a basis, and the fourth has all three coordinates nonzero. Its six secants forbid zero coordinates and equality of any two coordinates. Thus the free extension points are exactly the six normalized vectors (1,a,b) with a,b distinct in {2,3,4}. These themselves form a cap. One proof: all six satisfy x^2+y^2+z^2+xy+yz+zx=0, whose symmetric matrix over F5 has eigenvalues 2,3,3 and is nonsingular. No two-dimensional subspace can be totally isotropic for this nondegenerate form in dimension three, so a projective line contains at most two of its zeros (restriction of the homogeneous quadratic is nonzero). Alternatively the six explicit vectors have all 20 distinct-triple determinants nonzero; the attached Lean certificate checks them directly.

For any cap C of at least four points, its free extension set is a subset of the free extension cap of any four of its points, hence contains no collinear triple.

Also every external point to a six-point cap lies on at least two secants. Zero secants would extend the cap to seven points, impossible by the six-point cap bound. If exactly one secant with endpoints a,b, the external point and a,b all lie in the free extension set of the remaining four cap points, contradicting its cap property. Secants through a fixed external point have disjoint support endpoints.

## 3. Four-group representation lemma

For **every x in H**, four pairwise disjoint nonempty groups of the 17 positions can be chosen whose affine hulls all contain x, and whose total cardinality is at most 13. The groups need not be bases: a group spans x linearly iff it contains x in its affine hull, since lambda(x)=lambda(y)=1 for every label y.

If x is a support label, use one singleton occurrence of x and three disjoint bases of the remainder by section 1. The total size is 1+3*4=13.

Suppose x is not in the support. Project the distinct labels from the line F5*x to PG(V/F5*x)=PG(2,5). All projections are nonzero. Two distinct labels with equal projected projective point give an affine secant group through x, and three labels with distinct collinear projected points give a triple group through x: the original three are linearly independent by the cap condition while their projections are dependent. Hence their span contains x. Each secant line through x meets at most two distinct support labels, and different such secants have disjoint support endpoints.

* If at least two disjoint secant pair groups exist, choose them, then two disjoint bases in the remaining 13 positions. Total group size 12.
* If exactly one secant pair group is available, remove it. In the remaining 15 positions the projection on distinct labels is injective: the only radial secant had minimum endpoint multiplicity one, so one endpoint was exhausted. There are at least eight distinct projected points, each with multiplicity at most two. The cap bound six gives a collinear triple of distinct projected points. Use this triple, then two disjoint bases after the five deletions. Total size 2+3+4+4=13.
* If no secant pair group exists, the projection is injective on distinct labels from the outset. We give the remaining argument below.

### Three disjoint triple groups in the injective projection case

The projective-plane multiset has 17 positions, each point of multiplicity <=2. It contains two disjoint collinear triples with distinct endpoints, by greedy choice: 17 and then 14 positions give at least nine and seven distinct points, each above the cap bound. If the remaining eleven positions contain a collinear triple of distinct points, we have three disjoint triples. Otherwise the remaining support is a six-point cap C with five doubled points and one singleton c0.

Of the six removed positions at most one is at C (an extra occurrence of c0); all five doubled points already use their full multiplicity. Thus at least five removed positions are outside C and give at least three distinct outside points p1,p2,p3. Choose one occurrence of each. Each p_i lies on at least two secants of C by section 2. Choose for each p_i one secant pair avoiding c0, possible because these secant pairs are disjoint for fixed p_i. The resulting three pairs use only doubled vertices. The only possible capacity violation is a vertex contained in all three pairs. If that occurs, switch one pair to another secant for its same p_i. If some chosen pairs coincide, switch one of the identical pairs; otherwise switch any pair. The alternate pair is disjoint from the original pair of that p_i and avoids the common vertex; in the repeated-pair case it avoids the entire intersection of the other two chosen pairs, and in the distinct case that intersection is just the common vertex. No doubled point is now used three times. The singleton c0 is used at most once, because only one pair was switched. Thus the three selected outside positions and these six cap occurrences form three disjoint triples. This proves their existence in all cases.

### Completing three triples by a fourth group

Take any three such disjoint triples in the injective projection case. There are eight original positions remaining. If their linear span contains x, take a subset of size at most four spanning x and finish (total size <=13).

Otherwise their span U has dimension exactly three: eight positions of multiplicity <=2 contain at least four distinct labels and any three distinct labels are independent, while U does not contain x. Projection from x restricts to an isomorphism on U, so the projected remaining support C is a cap with at least four points. Its original positions lie in U intersect H, an affine plane of occupancy <=10 in the full 17 positions. Thus at least seven of the full positions are outside U, and all are in the three triples already removed. At least one of the removed triples T consists entirely of positions outside U.

The three projected points of T are collinear and distinct. They are outside C (injective projection and T outside U). They cannot all be free extension points of C, by section 2. Hence one projected point t of T lies on the secant of two distinct projected remaining points r,s. Replace T by the triple (t,r,s), using the corresponding original positions. The new remainder retains six of the original eight positions, at least three distinct labels, which span U. It has also gained the other two positions of T outside U. Therefore the new remainder spans V, so choose a fourth group of at most four positions spanning x. Total group size again <=13.

This completes the proof of the four-group representation lemma.

## 4. Contradiction by a same-row anchor

Choose the good triple J consisting of the other three types in the row of g. Thus q_g=m_g=8, and each other same-row type has a positive quota. Pick any label x from one of these types; x is in H by the same-row slot-rank theorem. Use the four-group representation lemma in g to produce four virtual labels equal to x. Complete the eight groups in g with four unused singleton positions; at most 13+4=17 positions are needed. In the other same-row type use the actual label x as a singleton group and complete all its other quotas, and select arbitrary legal groups elsewhere.

The nonzero top coefficient prescribed by the good triple identity now contains five factors L_x. Since L_x^5=0 in the characteristic-five truncated polynomial ring, this is impossible. The m=8 case is excluded. Combined with the preceding m>=9 exclusion, the support-minimal family-B problem is reduced to m_g<=7. This reduction is conditional only on the previously stated top identities, smoothing and prior cap-two theorem, not on rank of the compressed cubic or on a numerical projection score for m8.

## 5. Reproduction and limits

[Lean arithmetic companion](../sims/CapExtension31.lean) checks the six extension-point determinants, deletion cardinality, group budget and finite base-packing inequalities in Lean 4.36.0-rc2; four declarations passed locally with only standard axioms as reported in the file. The projective, multiset-packing and affine arguments above are analytic and not yet fully formalized. The result remains author-level pending independent review; no exact D(C10^4) proof or new original count.
