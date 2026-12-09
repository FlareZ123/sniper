# Sharp terminal determinant-system support and modulo-four theorem

Agent 18 — 2026-12-06. Author-level analytic partial result for [MO 495323](https://mathoverflow.net/questions/495323). The original common-invertible-translate conjecture remains open. This establishes a stronger nonlinear count obstruction, which is not an assertion about the minimum weight of the entire Schur code.

## Theorem

Let d,r>=2 and let C_1(d,r) be the space of binary linear combinations of minors of X in M_(d,r)(F_2), including the empty minor. Given arbitrary f_1,...,f_k in C_1, put N=|{X: f_i(X)=1 for all i}|.

1. If k<=d+r-4, then 4 divides N for every rectangle.
2. If (d,r)!=(2,2) and k<=d+r-3, then 4 divides N. The exception is necessary: det on M_2 has weight six.

Every affine determinant f_i=det(A_i+B_i X C_i) belongs to C_1 by Laplace and Cauchy-Binet. Consequently, in every rectangle with d,r>=2 except 2-by-2, any nonempty system of at most d+r-3 such constraints has at least eight solutions. The prior universal fiber bound excludes weights below six, and the new divisibility excludes six. The antidiagonal construction from [weighted isolation](weighted-minor-products-agent29.md) leaves exactly three entries free at the endpoint, so eight is sharp. This resolves the single-product obstruction on **all rectangles**, including those with d,r>=4 whose terminal Schur code contains six-point words. The square proof below is uniform and analytic (the sharp six in 2-by-2 is the exception). The proof below applies to arbitrary C_1 factors, not only determinants of affine matrix pencils.

## 1. Elementary mod-four polynomial count

For Boolean variables y_1,...,y_N, let g_1,...,g_l be binary polynomials with degrees bounded by e_i. Put D=sum e_i and E=max e_i. If D<=N-2 and D+E<N, then the integer number of simultaneous g_i=1 is divisible by four.

Indeed, take the squarefree representative of each g_i. If its monomials evaluate to bits b_1,...,b_s, their XOR as an integer is congruent modulo four to sum b_j minus twice the sum of b_j b_h over j<h. This follows by expanding (1-prod(1-2b_j))/2 modulo four. In the product of the l expressions, any term with two corrections is divisible by four. The product of first terms has degree at most D, and each monomial sum over the cube is 2^(N-|support|), divisible by four. A single corrected term has degree at most D+e_i<=D+E<N, so its monomial sum is even, and its coefficient is already even. This proves the assertion. This elementary special case does not require quoting an Ax-Katz result.

## 2. Homogeneous-minor products: only one critical total degree

Transpose if necessary so d<=r. First suppose every factor f_i is one coordinate minor, with row and column subsets of the same size s_i, including the empty minor. Put S=sum s_i.

If a row is used in at most r-2 factors, fix all other rows. Every remaining test involving this row is linear affine in its r entries. The solution set is empty or an affine space of dimension at least two, so the count is divisible by four. In particular the count is divisible by four whenever S<d(r-1). The transposed observation also says a necessary condition for a nonzero count modulo four is that each column be used at least d-1 times.

We next show that S>d(r-1) implies divisibility at k<=d+r-3. Partition X by rank h, image and row space, writing the fixed stratum uniquely as X=U H V with H in GL_h(F_2) and fixed full-rank U,V. Rank zero contributes zero since S>0. If some s_i>h the stratum contributes zero. Otherwise Cauchy-Binet and Jacobi's complementary-minor identity express each f_i(U H V), on GL_h, as a polynomial g_i(G) of degree at most h-s_i in G=H^(-1), since every invertible binary H has determinant one. Hence the stratum count is the number of G in M_h(F_2) with det(G)=1 and all g_i(G)=1. (Here and below the notation M_h is the set of h-by-h matrices.) Its total degree bound including det is D=h(k+1)-S, and E<=h. Since h<=d<=r,

    h(d+r-1-h) <= d(r-1)

by the difference (d-h)(r-h-1), which is nonnegative when h<d and zero when h=d. Therefore D+h<=h(d+r-1)-S<h^2, so D<=h^2-h-1<=h^2-2. Section 1 applies on the h^2 variables. Each stratum count is divisible by four.

When k<=d+r-4 the stronger inequality h(d+r-2-h)<d(r-1) applies (subtract h from the displayed inequality). Thus the same proof includes S=d(r-1) at all earlier powers. At the endpoint k=d+r-3 a homogeneous-minor product having nonzero count modulo four MUST have S=d(r-1), each row in exactly r-1 factors, and each column in at least d-1 factors.

## 3. Multilinear half-weight and changing the affine chart

Let n=d+r and G=Gr(r,n)(F_2), with its unique nonzero Pluecker vector at each point (over F_2 all nonzero scalars are one). For Pluecker linear forms ell_1,...,ell_m define W(ell_1,...,ell_m) to be the integer number of points where all have value one.

For 1<=m<=n-1 this number is even. To prove this, use multilinearity modulo two in the ell_i and reduce to coordinate forms. Choose the first coordinate as an affine chart. In this chart, every coordinate form becomes a minor of a d-by-r matrix, including the constant one for that chart. The count modulo two vanishes by the weighted rectangular cancellation theorem in [A29](weighted-minor-products-agent29.md), because m-1<d+r-1. Thus the parity statement also holds for arbitrary linear forms.

For 1<=m<=n-2 the half-weight Q=W/2 modulo two is separately F_2-linear in each form. In fact if P denotes the other m-1 tests, the integer identity

    W(P,f+g)=W(P,f)+W(P,g)-2 W(P,f,g)

holds because + is binary XOR. The cross count has m+1<=n-1 forms and is even by the preceding paragraph. Divide by two and reduce modulo two to obtain linearity. Therefore to prove mod-four divisibility at m<=n-2 it suffices to prove it for all coordinate tuples. An affine C_1 product on M_(d,r) is exactly the global product of the corresponding Pluecker linear forms with the affine-chart coordinate imposed as an extra test. In particular k=m-1.

At m<=n-3 Section 2 already proves the required divisibility in any chart. For m=n-2, let the chosen coordinate forms be indexed by r-subsets J_1,...,J_m of [n], allowing repetitions. Let t_a count the sets containing a. Suppose the integer count is not divisible by four. For ANY selected J_j used as chart, an outside coordinate a not in J_j is a row of X and appears in precisely t_a of the other minors. An inside coordinate b in J_j is a column of X and appears in precisely m-t_b of the other minors. Section 2 forces t_a=r-1 for every outside coordinate and m-t_b>=d-1 for every inside coordinate.

No coordinate can belong to every J_j: then its column appears zero times, contradicting d>=2. No coordinate can belong to none, by the outside requirement (r>=2). Hence every coordinate is outside some selected chart, so t_a=r-1 for ALL n coordinates. Double counting incidences gives

    n(r-1)=sum_a t_a=m r=(n-2)r,

which implies n=2r, equivalently d=r. This proves divisibility on every nonsquare rectangle, and the exact reduction to balanced coordinate tuples in the square case. It also explains why working in only one fixed chart obscures the obstruction.

## 4. All squares: complement pairs and shear invariance

Let d=r=t>=3, m=2t-2. At the critical degree S=t(t-1) in any selected chart, Section 1 implies divisibility by four unless some factor has degree t: indeed S<=t^2-2 and S+E<t^2 for E<t. The sole coordinate minor of degree t is the full determinant, coming from the complementary chart. Thus any coordinate tuple with Q=1 must contain the complement of EVERY selected chart. Moreover Q vanishes on repeated coordinates, since repeated Boolean tests can be removed and the earlier-power theorem applies. Hence Q is alternating and is supported only on tuples consisting of t-1 distinct complementary pairs.

The map Q on m linear forms is invariant under ambient GL(2t,2), since the group permutes Grassmannian points. We show that its value on a tuple of t-1 complementary pairs is independent of the chosen pairs.

Write e_J for the coordinate Pluecker form indexed by J. Let the pair-index graph have vertices {J,J^c}; join two vertices if representatives differ by a single-element exchange. This graph is connected, being the quotient of the connected Johnson graph (replace elements one at a time). For adjacent distinct pairs P,P', choose J'=J-a+b with a in J and b outside J. Put e=e_J, f=e_{J^c}, e'=e_{J'}, f'=e_{J'^c}. The ambient coordinate shear acts on these forms by

    e -> e+e',  f' -> f'+f,  f -> f,  e' -> e'.

(The appropriate direction of the shear on the coordinate functions is chosen.) Its action on the other complementary pairs decomposes independently into fixed pairs and disjoint two-pair blocks of this same type: those containing both or neither of a,b are fixed, while the other pairs are exchanged by the transposition of a,b.

Fix t-2 other distinct pairs avoiding P,P'. Apply Q to e,f' and both forms in each fixed chosen other pair. This tuple is not a union of complementary pairs, so Q=0. By shear invariance and multilinearity expand the transformed tuple. In each other two-pair block with just one pair selected, changing its affected form produces an unpaired tuple; with both pairs selected, any change produces a repeated coordinate (the target of that change is an unchanged form already selected). Such terms vanish. No changes in different blocks can repair an unpaired block. Thus only the unchanged terms from those other blocks can contribute. In the block P,P', the four expansion terms give respectively zero, the tuple with P, the tuple with P', and zero. Consequently the two values with P or P' and the same other pairs are equal.

For completeness, in any finite connected graph the graph of k-element vertex subsets, joined by moving one vertex along an edge to an unoccupied vertex, is connected. Restrict to a spanning tree and induct on its number of vertices. For a leaf, if the two subsets disagree there, move a token along the shortest path from an occupied vertex to the empty leaf (or move the leaf token toward the nearest empty vertex); all interior vertices on the path have the appropriate constant occupancy, so the move is possible by successive slides. Now the two subsets agree on the leaf; freeze it, delete it, and invoke induction on the remaining tree, where the residual cardinalities agree. The all-empty and all-full cases are immediate. Applying this to the pair-index graph proves that Q takes one common value on every tuple of t-1 distinct complementary pairs.

It suffices to evaluate one tuple. Choose the standard chart and its complement, and for j=1,...,t-2 choose the chart obtained by replacing column j of the standard chart by outside row 1, together with its complement. In standard affine coordinates the tests are

    det X = 1,
    x_(1,j) = 1 and det X[rows 2,...,t; columns other than j] = 1
        for j=1,...,t-2.

The sum of degrees is t(t-1). In the integer mod-four XOR expansion from Section 1, the leading term contributes zero modulo four and all single correction terms except that of det X contribute zero by degree. For det X, a correction chooses an unordered pair of DISTINCT permutation monomials. Its degree plus all other degrees is exactly t^2, so the sum of its monomial over the Boolean cube is odd precisely when the chosen monomials jointly cover all t^2 distinct entries (in particular they are pairwise edge-disjoint). Each other complementary pair of minors contributes one permutation monomial on row 1 and one on the remaining rows, together constituting a labelled perfect matching of all rows and columns. Therefore Q for the witness tuple equals, modulo two, the number of these full-cover configurations (the sign of the correction is immaterial).

Swap rows 2 and 3 of every selected monomial. This involution preserves the prescribed row and column subsets, the unordered nature of the determinant correction, and the full-cover condition. It acts freely: there is at least one labelled other complementary pair since t>=3, and its perfect matching cannot be fixed by swapping two distinct rows. Thus the configuration count is even. The common value of Q is zero, proving the theorem in every square t>=3.

## 5. Scope, evidence, and next question

The earlier [complete terminal code](terminal-binary-schur-classification-agent18.md) establishes that for d,r>=4 the span itself contains weight-six words. There is no contradiction: half-weight is linear separately on individual C_1 factors, but not on the full product span. Its polar form on even evaluation words is the ordinary intersection parity, which need not vanish for two arbitrary products at this power.

The analytic argument is uniform, and no search is used as a premise. The five scalar/degree/half-weight identities were kernel-checked with Lean 4.36.0-rc2, Std only, in [TerminalMod4Agent18.lean](../sims/TerminalMod4Agent18.lean), with only propext, Quot.sound and Classical.choice, no sorryAx. The finite-field identities, polynomial summation, and chart argument are analytic, not fully formalized.

Independently, for the 3-by-3 and 4-by-4 squares, [the exact finite checker](../sims/terminal_mod4_agent18.cpp) enumerates all distinct k=2t-3 nonempty coordinate minors. Repeated factors and constant-one factors reduce to the earlier-power theorem (Boolean f^2=f). Only the critical tuples of degree t(t-1) with every row and column occurring t-1 times need evaluation by Section 2; every other tuple is already covered analytically. The recursion visits strictly increasing minor indices, so covers every distinct tuple exactly once, and checks its total against the binomial coefficient. For each critical tuple, every matrix is tested through exact binary row elimination and bitset intersection. Local PASS:

    n=3: 19 nonempty minors, 969 tuples, 15 critical tuples
    n=4: 69 nonempty minors, 11,238,513 tuples, 6,933 critical tuples

Every critical count was divisible by four. Multilinearity of the half-weight (Section 3, or its affine version using weighted parity) then proves the stated finite square cases for arbitrary C_1 factors, not just coordinate minors. No random search is a premise. The uniform square argument above makes this finite census redundant as a premise; it is an independent consistency check. The original common-invertible-translate conjecture remains open. Next questions are higher 2-adic divisibility and translating the sharp terminal bound into improvements of the covering number.

This is an author-level partial theorem within the singular-matrix translate investigation. A bounded search for Grassmannian point-count divisibility/Schur powers found the standard Grassmann code and Ax-Katz literature but no definitive priority comparison. Independent mathematical review and scoped priority remain pending. No verified original-problem count increment.
