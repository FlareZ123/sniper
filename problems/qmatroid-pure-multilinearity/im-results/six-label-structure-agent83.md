# Extremal six-flag label structure and exclusion of three double labels (A83, #4353)

This strengthens the sharp global bottom multiplicity theorem in [five-label transversal](sharp-six-rankone-flags-agent83.md). All flags below are rank-one saturated flags of an irreducible nonsingular four-pencil on a binary eight-space. The exact maximum remains six, attained by the [same-label example](same-defect-six-flags-agent83.md). New results: a stronger analytic line obstruction eliminates the earlier exact paired-label classification as a dependency for the global upper bound; a complete affine matrix computation excludes every six-flag configuration with repeated labels but more than one label. Consequently every extremal six-flag family either has all labels equal or has six distinct labels in an affine hyperplane not containing zero. The latter case is not settled here. No full AU representation or original count is claimed.

## 1. Three common fixed flags force at most five in a mixed family

Let E be a two-dimensional parameter subspace, and suppose three distinct kernels have defect labels annihilating E. Normalize at a nonzero p in E; for an independent q in E, the three kernels are fixed by W_q. Two kernels are complementary, and the third is an invertible graph; choose their coordinates as the axes and diagonal of a direct sum of two identical four-spaces. Then W_q=diag(A,A), with A,A+I invertible.

Every further kernel is the graph of an invertible T with T+I invertible. If its label vanishes on E, then AT=TA. Otherwise precisely one of p,q,p+q is inactive for this label. Under the normalization W_p=I, at least one of W_q or W_(p+q)=W_q+I maps this kernel to a hyperplane of its five-space different from the kernel itself: if p is inactive choose q; if p is active choose the inactive one of q,p+q. Hence rank(AT+TA)=1. This holds even when the flag's heavy output does not equal its kernel.

If any flag has label nonzero on E, the [rank-one commutator lemma](sharp-six-rankone-flags-agent83.md#1-rank-one-commutator-lemma) forces A cyclic with characteristic polynomial (t²+t+1)² and canonical invariant two-space S. Every graph T commutes with A or has rank-one commutator with A; in either case T preserves S. Thus all kernels meet the four-space S direct sum S in two-spaces. These intersections are pairwise disjoint off zero. At most five fit into a four-space, since each has three nonzero points and the four-space has fifteen.

**Line theorem:** if three flags have labels spanning a space of dimension at most two and any label lies outside that space (for dimension exactly two), then the entire family has at most five flags. Equivalently, for a family of at least six flags, any two-space containing the labels of three flags contains every label. This formulation allows repeated labels, since the argument counts kernels, not distinct labels.

## 2. Consequences for label patterns

The [earlier analytic triple-equal lemma](global-rankone-saturation-agent83.md#1-three-equal-labels-exclude-every-different-label-analytic) says that three occurrences of the same label exclude all different labels; it requires no exact finite classification.

For a family of at least six with a repeated label and a distinct label, no multiplicity can exceed two. The two occurrences plus a third distinct label span a two-space, so Section 1 puts all labels in that two-space. It has only three nonzero labels, each occurring at most twice. Thus the family has exactly six flags and exactly two occurrences of each of the three collinear labels.

For a family of at least six with all labels distinct, a projective line among the labels would put them all in its two-space, impossible. The labels are sum-free. A sum-free set of at least six spans the four-space (translation by any member gives a disjoint set, so a three-space contains at most four). Choose four basis elements of the set. All extra vectors have weight three or four. A weight-four vector and a weight-three vector sum to a basis vector, so cannot coexist; as there are at least two extra vectors all must have weight three. Therefore the labels lie in one odd-parity affine hyperplane. This also proves the earlier sharp upper bound with fewer dependencies: seven flags would either all share a label (impossible by the sharp same-label theorem), or have seven distinct affine-hyperplane labels, the unique orbit 5546 already excluded by the completed exact search. The exact paired three-pencil concentration theorem is not needed for this implication.

## 3. Exact normalization of the two-per-three case

Suppose two flags have each label a,b,a+b. Normalize at p in their common two-dimensional annihilator E. Pick q in E independent of p and r in ker(a) outside E. All six kernels are fixed by W_q; W_r fixes the two a-kernels and has rank-one quotient defect on each of the four others. Write these two a-kernels as coordinate axes of a direct sum of two binary four-spaces. The restrictions of the nonsingular three-pencil on ker(a) are independent three-pencils on the two axes.

Use the complete seven left-right classes of nonsingular three-pencils from [pencil_types83.cpp](../sims/pencil_types83.cpp), and all 168 relative ground-basis alignments, exactly as in the earlier [paired normalization](global-rankone-saturation-agent83.md#2-two-equal-labels-concentrate-all-other-labels-in-one-coset). For each of the 8232 alignments enumerate all seven planes E in ker(a). After the normalization W_p=I write W_q=diag(A,B), W_r=diag(C,D). Every other kernel is a graph T of an invertible map satisfying
    B T = T A,     rank(D T + T C)=1.
For each plane, solve the first 16-bit homogeneous system and enumerate its entire kernel, then test both rank conditions. The exact census by number of eligible graphs and rank of A²+A+I is
| eligible graphs | rank | aligned planes |
|---:|---:|---:|
|1|2|530|
|1|4|144|
|2|4|133|
|3|2|416|
|3|4|84|
|9|0|64|
|15|4|24|

Only the last two rows permit four further kernels. All pairs of eligible graphs must additionally have invertible difference. Choose two of the eligible graphs T,U as the b-kernels, then two disjoint others V,Z as the (a+b)-kernels. Enumerate both roles, with unordered pairs internally. Distinct flags are disjoint, so every actual configuration occurs. This gives 48,384 and 196,560 selections respectively.

## 4. Affine common-operator gluing, not independent pair tests

Choose s outside ker(a) with b(s)=0. Then W_s preserves the two b-kernels, and W_(r+s)=W_r+W_s preserves the two (a+b)-kernels. Express the ambient space in coordinates given by the two b-graphs T,U. The change to original axes is
    (x,y) -> (x+y, T x+U y).
Put J=(T+U)^(-1). For a graph V, its new coordinates are (J(V+U)z,J(V+T)z), so its new graph operator is V'=(J(V+T))(J(V+U))^(-1), and similarly Z'. Both factors are invertible by disjointness. W_r in the new coordinates has blocks R11,R12,R21,R22, with
    R11=J(DT+UC), R12=J(DU+UC),
    R21=C+R11, R22=C+R12.
Its graph defect at Q is d(Q)=R21+R22 Q+Q R11+Q R12 Q. Both selected graphs have rank-one d.

Since W_s preserves the b-axes, it is diag(X,Y). To have W_r+W_s preserve V',Z', we require
    Y V'+V' X=d(V'),     Y Z'+Z' X=d(Z').
Eliminate Y by the first equation. With R=V'^(-1) Z', the remaining equation is the affine 16-bit commutator
    R X+X R=V'^(-1)(d(Z')+d(V') R).
Enumerate every solution X by binary elimination and its complete homogeneous kernel, reconstruct Y=(d(V')+V' X)V'^(-1), and check both original equations.

The original a-kernels are the axes in the original coordinates. Their off-axis blocks for W_s must each have rank one. In the new coordinates the top off-axis block in original coordinates is (X+Y)J, and the bottom off-axis block is
    T X J U + U Y (I+J U).
Thus both rank conditions are explicit. No arbitrary local choice of W_s on different kernels is allowed.

The complete [C++ checker](../sims/two-pair-six-gluing83.cpp) gives:
| rank of A²+A+I | graph selections | consistent affine systems | all affine solutions | both off-axis ranks one |
|---:|---:|---:|---:|---:|
|0|48,384|5,184|221,184|0|
|4|196,560|12,960|207,360|0|

The calculation excludes every two-per-three configuration already before testing nonsingularity of the remaining eight parameter operators. Those later tests are also implemented but never reached. All matrix operations are exact over F2; no SAT assumptions or sampling. The checker asserts the counts and rechecks every affine equation and intertwiner. Local C++17 replay completed with assertions enabled:
    g++ -O3 -std=c++17 two-pair-six-gluing83.cpp -o /tmp/two_pair83
    /tmp/two_pair83

## 5. Residual extremal case

Every six-flag family has all six labels equal (the known scalar-slice extremal family), or six distinct labels in an affine hyperplane. There is only one GL(4,2) orbit of the latter: the stabilizer of an affine hyperplane acts as its full affine group, transitive on its missing unordered pair. This is a new bounded target for actual common-pencil gluing, rather than a large unconstrained local-state search. No claim is made that six distinct labels are realizable, or that the scalar-slice six-example lifts to a full AU matrix representation. Independent review and external priority are pending.
