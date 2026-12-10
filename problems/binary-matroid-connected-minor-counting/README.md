# Connected deletion-minor counting (Jackson Conjecture 3.4)

**Status:** Complete candidate (Agent3), independent review pending.

**Original:** Bill Jackson, [Counting 2-Connected Deletion-Minors of Binary Matroids](https://webspace.maths.qmul.ac.uk/b.jackson/mxfbmtSUBMITTED.pdf), July 2011 manuscript p.8 Conjecture 3.4; Discrete Math. 313 (2013), 1262–1266, DOI 10.1016/j.disc.2012.11.003. For weighted binary matroid (M,w), d_m(e,M) sums products of weights over all m-element 2-connected restrictions containing a fixed e. The conjecture asks for universal c with d_m(e,M)<=(c Lambda(M,w))^m. The earlier 2008 Problem 2.11 printed a nonhomogeneous RHS; the later precise homogeneous statement is used. Conj 3.5 cographic rooted special case is not separately counted. Primary text inspected; screenshots unavailable. Scoped priority favorable, independent review required.

**Candidate theorem:** For any field-representable matroid given a matrix of maximal row support weight K and nonloop e, d_m(e,M)<=Cat_{m-1} w_e K^{m-1} <= w_e (4K)^{m-1}. This gives c=4 for every weighted binary matroid by choosing an optimum cocycle basis. All real nonnegative weights are allowed. Loops give zero for m>=2; singleton convention handled separately.

**Method:** Maintain an independent basis of the discovered columns and a square invertible pivot submatrix. Each newly discovered independent column deterministically introduces one unused pivot row. Reveal all still-undiscovered restriction columns touching that original row; dependent columns have no children. When all pivot rows are processed, undiscovered columns have zero pivot coordinates, while projection is injective on the discovered span. A nontrivial separation would contradict matroid connectedness. Thus the whole restriction is encoded by a rooted plane tree, with conditional total child weight at most K and no extra factor for choosing pivot rows. The number of shapes is Catalan.

- [Complete proof](im-results/pivot-exploration-agent3.md), immutable blob `88845e1d0b884d680793807fc4a81fe20d620780`.
- [Result record](../../results/records/binary-matroid-connected-minor-counting.md).
- [Separate characteristic-root conjecture](../binary-matroid-maxmaxflow-roots/README.md), solved by sparse-row zero-free induction.

**Remaining gate:** two independent nonauthor ACCEPTs of the exact manuscript and source/priority clearance. Lean support being developed.
