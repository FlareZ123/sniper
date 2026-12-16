# Explicit perfect 2- and 3-minimal Cayley groups of arbitrary rank

Director, 2026-12-03. Constructive partial result for revised Davies–Hatzel–Yepremyan Conjecture 2. This removes a possible obstruction from simultaneous deletion-subgroup sparsity and solvability, but does NOT establish large chromatic number. Independent review and scoped priority remain pending.

## Theorem

For every integer r>=2 there are finite perfect groups G with an r-element generating set S, all elements of S of the same odd prime order, such that:

* S is revised 2-minimal, |G|<=168^(3^r), and all generators have order 7;
* S is revised 3-minimal, |G|<=660^(20^r), and all generators have order 11. If r>=3, this specific family is not 4-minimal.

The first and second graphs have girth at least 6 and 8 respectively, and chromatic number between 3 and 4 for the specified repeated-set choices. No growing chromatic lower bound is claimed. In conjunction with the earlier hereditary lower bound 2^(2^(r-1)), both constructions have log log |G|=Theta(r), i.e. the doubly exponential rank scale is attainable even within perfect groups.

## 1. Grid and group facts

Let K=PSL_2(F_p) for p=7 or 11, and let A_i be a finite nonempty subset of K for each i=1,...,r. Set X=product_i A_i. In K^X define s_i(x)=x_i and G=<s_1,...,s_r>. For any i, the omitted-generator subgroup H_i=<s_j:j!=i> consists of functions independent of x_i. This exact independence, unlike a single private coordinate, is what controls every fiber of H_i.

A nonidentity unipotent in K is represented by I+N where N is a nonzero rank-one square-zero matrix. Its unique fixed projective line is im N=ker N. The p powers are I+tN, t in F_p. Two nonidentity unipotents on distinct fixed lines generate K: conjugate the two lines to infinity and zero by an invertible linear change of basis, obtaining an upper and a lower elementary matrix with nonzero parameters. Their powers exhaust both root groups over the prime field. Row operations generate SL_2(F_p) from those two root groups. A projective linear change of basis induces an automorphism of PSL_2.

Choose A_1 and A_2 to have disjoint fixed-line sets. Then every coordinate projection of G contains a generating pair of K. Consequently G is a subdirect product of copies of the nonabelian simple group K, and is itself a direct product of copies of K, possibly with diagonal linkages. Here and below we use the classical simplicity of PSL_2(F_p) for p>=5. For clarity, the subdirect assertion follows by induction: project to all but the last factor, obtaining a product K^d by induction. The kernel of this projection, inside the last K, is normal in K and either trivial or all K. In the latter case the last factor splits off. In the former the last coordinate is a surjective homomorphism K^d->K, which is an automorphism on exactly one factor and trivial on the others, since the images of the direct factors are mutually commuting normal subgroups of simple centerless K. Thus diagonal blocks describe the entire subgroup. In particular G is perfect, since any nonabelian simple group is perfect. The generating functions are distinct, nonidentity and no pair are inverses: varying x_i changes s_i but not s_j for j!=i. All have order p.

## 2. Three labels suffice for revised 2-minimality

Take p=7. For each i choose unipotents u_i,v_i on two distinct lines, and let A_i={u_i,u_i^2,v_i}. Use disjoint pairs of lines for i=1 and i=2 (there are p+1=8 lines); later choices may repeat A_1. Fix i, and abbreviate u=u_i, v=v_i, H=H_i, s=s_i.

First, s is not in H because its values vary along each i-fiber. If h=s k s^-1 for h,k in H, fix arbitrary remaining coordinates. The constant value of k on this fiber must commute with u^-1 u^2=u and u^-1 v, because the conjugated value is the same at u,u^2,v. The centralizer of any nonidentity unipotent in PSL_2(F_p) is its root group U of order p: a commuting projective transformation must preserve the unique fixed line, and the triangular matrix equation gives precisely the unipotent root group in PSL_2 (a lift cannot conjugate I+N to -(I+N) because their traces 2 and -2 differ). In particular any nontrivial element of U has the same centralizer U. But u^-1 v does not belong to U since v has a different fixed line. Therefore the common centralizer is trivial. This holds on every fiber, so H intersect sHs^-1={1}.

Finally if HsH=Hs^-1H, there are h,k in H with s^-1=h s k. On any i-fiber, the two values u,u^2 give u^-1=h u k and u^-2=h u^2 k. Dividing the second equality by the first on the right yields u^-1=h u h^-1. This is impossible in PSL_2(F_p) for p=3 mod 4: a conjugator must preserve the unique line of u and in a basis adapted to that line an SL_2 triangular conjugator scales its nonzero parameter by a square, whereas -1 is not a square. Trace again excludes a minus sign on the SL_2 lift. Thus the double cosets are disjoint.

The exact [quotient criterion](quotient-girth-rank-director.md) now gives 2-minimality. Since |K|=p(p²-1)/2=168, |G|<=168^(3^r).

## 3. Five lines and four parameters suffice for revised 3-minimality

Take p=11. For each i choose five distinct projective lines L, and one nonzero rank-one square-zero N_L with image and kernel L for each. Let

    A_i={ [I+tN_L] : L in the five selected lines, t=1,2,3,4 }.

These 20 elements are distinct. Choose disjoint sets of five lines for i=1 and 2, possible among twelve lines. In particular choose infinity for A_1 with N_infinity=[[0,1],[0,0]], and zero for A_2 with N_0=[[0,0],[1,0]]. Other sets may repeat A_1. The preceding group facts apply.

We prove the elementary mixed-word detection lemma needed here. Fix constants B_1,...,B_l in SL_2(F_p), l<=3, and signs e_j=+1 or -1. Consider

    W(x)=x^e_1 B_1 x^e_2 B_2 ... x^e_l B_l.

If l is odd, or l=2 and the signs agree, this is not projectively trivial for every x in A_i. The same holds for l=2 with opposite signs provided B_1 is noncentral.

Proof: absorb central internal constants (±I) and combine adjacent powers; when the resulting exponent is zero, delete the power and combine neighboring constants, repeating as necessary. For odd l or same signs at l=2, the sum of exponents is nonzero (an integer of absolute value <=3), so at least one nonzero power remains. In the opposite-sign case with B_1 noncentral no combining is possible. The resulting word, up to multiplication by a fixed scalar, has at least one and at most three powers x^a_j, all a_j nonzero integers with |a_j|<=3, separated by at most two noncentral matrices. A noncentral 2-by-2 matrix has at most two invariant projective lines. Choose one of the five selected lines invariant under none of the internal constants. For N=N_L and any internal B, NBN is a nonzero scalar multiple of N: write N=v phi with phi(v)=0, ker phi=L, and NBN=phi(Bv)N. As x(t)=I+tN, x(t)^a=I+a tN, also for negative a. The leading coefficient of the word as a matrix polynomial in t is nonzero, a nonzero scalar times N times an invertible end constant (and possibly a leading constant). Its degree is the number of remaining powers, at most three. If W(x(t)) were projectively identity for t=1,2,3,4, the off-diagonal entries and the difference of diagonal entries would vanish at four distinct field elements, hence identically. The matrix polynomial would be scalar c(t)I. Its determinant is identically 1, so c(t)^2=1 in the integral domain F_p[t], forcing c constant. This contradicts the nonzero positive-degree leading coefficient. This proves the lemma, without any random-label premise.

Suppose a simple Cayley cycle uses the color s_i exactly l times with 1<=l<=3. Starting at an s_i-edge, it yields a relation

    s_i^e_1 h_1 ... s_i^e_l h_l=1,   h_j in H_i.

Fix all coordinates except i. Each h_j is constant along this fiber. For odd l or two agreeing signs, the lemma contradicts the relation on that fiber. For two opposite signs, h_1 cannot be identity: a nonempty simple non-s subpath cannot return to its starting vertex, and if empty the two s-edges immediately reverse, contradicting simplicity. Thus at some choice of other coordinates h_1 has nonidentity value; a lift B_1 is noncentral. Apply the lemma on that fiber. All cases give a contradiction. Thus S is 3-minimal. Since |K|=660, |G|<=660^(20^r).

## 4. Why this construction stops at 3-minimality

General obstruction: in a direct product ambient group, if H_s contains nonidentity h,k with disjoint coordinate supports, then s h s^-1 commutes with k. The word s h s^-1 k s h^-1 s^-1 k^-1 evaluates to identity. Its four s-edges in the quotient Q_s form a cyclically nonbacktracking closed walk, because every separating H_s path has nonidentity endpoint displacement (h,k,h^-1,k^-1), so adjacent original s-edges cannot be reversals of one another. If Q_s has girth>3, it is simple, and a cyclically nonbacktracking closed walk of length four is a four-cycle. Hence such an H_s is incompatible with 4-minimality, even if it is compatible with 2- and 3-minimality.

For the specified 3-minimal grid and r>=3 choose i=3. H_i projects surjectively onto every coordinate because it retains s_1,s_2. It therefore is a product of simple diagonal blocks as in Section 1. It has at least two blocks: take two coordinates with x_1=[U]=[I+N_infinity], x_2=[I+tN_0] for t=1 or 3, and all other coordinates fixed. At these coordinates the traces of lifts of s_1 s_2 are 3 and 5 respectively. Their discriminants are 5 (a nonzero square mod 11) and 10 (a nonsquare mod 11). The first matrix is diagonalizable with distinct eigenvalues in F_11, so its projective order divides (11-1)/2=5; the second has eigenvalues in the norm-one group of F_121, so its projective order divides (11+1)/2=6. Both are nonidentity, so their orders differ. They cannot be linked by an automorphism. Nonidentity elements of the two distinct diagonal blocks have disjoint supports. Apply the general obstruction, proving the family is not 4-minimal.

## 5. Chromatic frontier and comparison

For both families a monochromatic cycle has length p, since its component is a p-cycle. A cycle using at least two colors has length at least 2(m+1). These prove the girth lower bounds, and the odd p-cycles show chi>=3. The earlier order lower bound and these explicit upper bounds match at the log-log scale. Unlike a construction in a p-group, these groups are perfect, so a solvable-group or abelianization argument cannot dispose of the full revised conjecture.

There is also a sharp design restriction from coordinate projections. For any grid, choose a transversal x=(x_i). Coordinate projection is a graph homomorphism to Cay(K,{x_i:i<=r}): every generator projects to a nonidentity element. Thus if a set of k elements of K (up to inverse pairs) meets every A_i, one can choose x with at most k distinct inverse pairs, and chi(G,S)<=2k+1 by greedy coloring, irrespective of how large G is. This is a genuine necessary condition: the minimum size of such a hitting set must grow in any grid family with unbounded chi. For the specific constructions above, choose all A_i for i>=3 equal to A_1 and take x_i=x_1=u for all such i, with x_2=v on a different fixed line. Then the target graph is connected 4-regular on K, not complete (|K|>5), so Brooks's theorem gives chi<=4. In particular these exact repeated-set constructions have 3<=chi<=4. Fixed K cannot yield unbounded chi even without repetitions because of coordinate projection. Merely making K grow while keeping the repeated-set structure is likewise insufficient.

The remaining key question is whether one can choose grids with K growing AND no bounded hitting set of labels (or different correlated label families) such that chi tends to infinity. A useful sufficient spectral condition would be a uniform lower bound near zero for the least eigenvalue of Re(r^-1 sum_i L_{s_i}); the ambient direct-product representation has tensor factors over exponentially many coordinates and the grid labels are highly correlated. The private-site entropy proof for ordinary minimal Cayley graphs does not directly apply, and the above is not evidence that the desired spectral bound already holds. For m>=4, any extension also has to overcome the disjoint-support obstruction, not just choose longer word-avoiding labels.

Related literature: Martin Otto, [Acyclicity in finite groups and groupoids](https://arxiv.org/abs/1806.08664), studies stronger coset acyclicity and finite covers; arbitrary-rank acyclicity alone is not claimed new. The explicit perfect-group construction, quantitative log-log scale and disjoint-support barrier are the claims for review and priority comparison. The target definition is the revised proper-minimal-relation one, as described in the [dossier](../README.md); direct v2 authentication remains outstanding. This is entirely analytic, with no computation or formalization premise. No original solution-count increment.
