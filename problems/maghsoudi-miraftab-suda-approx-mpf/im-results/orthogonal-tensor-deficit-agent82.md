# Sharp coefficient four for orthogonal rectangular tensor one-error constructions

Agent 82, 2026-12-14. New author-level restricted-family theorem. This is a different barrier from the concurrent [A44 fixed-red regular-half bridge theorem](fixed-red-sharp-agent44.md): here **both** factors may vary arbitrarily within the orthogonal block-commutation class, and no red connectivity, regular-half structure, or fixed seed dimension is imposed. No unrestricted coefficient-four claim and no original count change. Independent review and scoped priority pending.

## Statement

Let a,b,r,s be positive integers, q=ab. Write the seed vertex set as [a] x [b] and the two symmetric Boolean matrices (loops allowed here because they will be used between distinct macro vertices)

    R=J_a tensor I_b,    S=I_a tensor J_b.

Thus RS=SR=J_q. On the full vertex set [r] x [s] x [a] x [b], let red B change only the first macro coordinate, with block R between distinct first coordinates and symmetric loopless seed B_i on the diagonal cell at first coordinate i. Let blue C change only the second macro coordinate, with S between distinct second coordinates and symmetric loopless seed C_j on the diagonal cell at second coordinate j. Assume

    B_i S = S B_i is Boolean,    R C_j = C_j R is Boolean

for every i,j. No assumption is made that B_i C_j is an exact product.

If the full ordinary integer product BC differs from a symmetric loopless Boolean target A at precisely one ordered entry, then

    n=abrs,
    D=n-1-min degree(A) >= 2bs+2ar-5 >= 4 sqrt(n)-5.

This is exact even when the seed dimensions vary with n and the error has arbitrary excess multiplicity. For a=b=2 the bound 4s+4r-5 is attained by A76's near-complete missing-orientation construction. Consequently the coefficient 4 (and its finite additive -5 at square orders) is optimal in this entire tensor family. A construction with smaller coefficient must violate at least one of the displayed block assumptions.

## 1. Reduce to the unique defective seed

A product from cell (i,j) to (i',j') uses exactly the macro middle (i',j). Its seed block is RS if both coordinates differ, B_i S if only the second differs, R C_j if only the first differs, and B_i C_j if both coordinates agree. The first three are symmetric across the reversed ordered cell pair and are Boolean by assumption. All diagonal ordered entries belong to within-cell products. Since the full target is symmetric and loopless, any cross-cell disagreement would give two errors, not one. A diagonal error also cannot be unique: a shared red/blue edge creates two erroneous diagonal entries. Hence the unique discrepancy is in one seed cell (i0,j0). Put B0=B_i0, C0=C_j0 and A0=A restricted to that cell. They satisfy the same literal one-error identities as arbitrary finite simple graphs, including disjoint factors.

Use the [exact transport theorem](one-error-regular-transport-critic.md) in this seed. In a low-zero orientation P_uv=m>0,P_vu=0, with target a0 in {0,1}, the red degree-changing (opposite blue degree) edges are exactly the star uR0, where R0 is the forward-witness set, and all jumps from u to R0 increase blue degree by one. The blue opposite-degree jumps are exactly vR0, all increasing red degree by one. In an excess orientation P_uv=k+1,P_vu=A0_uv=1, unique reverse witness w, the red jump vw decreases blue degree by k from v to w, and the blue jump uw decreases red degree by k from u to w. In particular every one-error representation has a nonzero opposite-degree jump in each color. We use these exact identities, not a regularity approximation.

## 2. Equitable matching projections and the unique loops

Write seed coordinates (x,y) with x in [a], y in [b]. Commutation with S and Boolean B0 S imply that for every pair of first-coordinate fibers x,x', the B0 block is zero or a permutation matrix. Indeed B0 S has constant columns within the target fiber (each entry is the sum of that row over the fiber), S B0 has constant rows within the source fiber, and equality makes all these row and column sums the same bit. The diagonal block, if present, is a symmetric loopless permutation matrix, i.e. a perfect matching. Likewise every C0 block between second-coordinate fibers y,y' is zero or a permutation, with perfect matchings on the nonzero diagonal blocks. Thus red degrees depend only on x, say rho_x in [0,a]; blue degrees depend only on y, say sigma_y in [0,b]. Call the diagonal nonzero permutation blocks projection loops; they are actual loopless matchings on the seed vertices.

No exceptional red degree jump can occur in an off-diagonal block. The lists of blue degrees at both fibers are identical, so their sums agree. A red permutation between them has total blue-degree change zero (oriented from one fiber to the other). In the low-zero case at most one edge of this permutation touches the distinguished u; hence at most one jump is possible. Its change +1 or -1 cannot sum to zero. For excess there is only one possible jump in the entire seed, likewise impossible off-diagonal. All red jumps therefore lie in one diagonal matching; in the low-zero case this forces m=1, with unique forward witness w. The transpose argument puts the unique blue jump within one second-coordinate fiber.

There is exactly one red projection loop. To see uniqueness, the matching containing the exceptional red edge has precisely one edge crossing two different blue-degree classes. Each of these two classes has odd size within that first-coordinate fiber, since all its other matching incidences come in internal pairs. Every first-coordinate fiber has the same blue-degree class sizes. A different red projection loop would be a perfect matching preserving every blue-degree class (no exceptional edge there), which is impossible for either odd class. Symmetrically there is exactly one blue projection loop. In either orientation the exceptional endpoints u,v are in distinct first-coordinate fibers and distinct second-coordinate fibers: the red jump joins its two endpoints within a first-coordinate fiber but between distinct second coordinates of different blue degree; the blue jump joins its two endpoints within a second-coordinate fiber but between distinct first coordinates of different red degree.

## 3. Each projected minimum degree loses at least two

We claim min rho_x<=a-2. Suppose instead min rho_x>=a-1. Let I be the first-coordinate fiber with the unique red projection loop. Every other first-coordinate fiber lacks its projection loop, so all of its a-1 possible off-diagonal blocks must be present. Symmetry gives every off-diagonal block present, including all incident to I. Thus I is the unique red-degree-a fiber; all others have degree a-1. The exceptional blue jump ensures there are at least two red-degree classes, so a>=2.

In the excess case the red jump is vw, so w lies in I. But the blue jump has red degree of u equal to red degree of w plus k>=1, impossible since w already has red degree a.

In the low-zero case the red jump is uw, so u,w lie in I and v lies outside I with red degree a-1. The only blue edge crossing the high/low red-degree cut is v-w. Write Q=B0[I,I] for the perfect matching and H=C0[I,I]. For x,y in I, any red-blue path whose middle is outside I must use that unique blue edge to return to I, so y=w and the middle is v. The red block from I to v's first-coordinate fiber is a permutation, so exactly one x0 in I has a red edge to v. Also x0!=w by color disjointness. Hence the literal product on I is

    (B0 C0)[I,I] = Q H + E_(x0,w).

Since the unique exceptional pair u,v crosses I and its complement, the left side equals the symmetric loopless Boolean A0[I,I] without error. Therefore Q H itself differs from that target at exactly one ordered entry. This contradicts the regularity of Q: every one-error representation has a nonzero red-degree jump along a blue edge by the transport identities. This argument also allows A0[I,I] to be empty or disconnected, as transport does not require positive minimum degree.

The claim follows; transposing colors and coordinates gives min sigma_y<=b-2. Set

    alpha=a-min rho_x>=2,    beta=b-min sigma_y>=2.

This proof excludes all seeds with a projected deficit one, not only the 2-by-2 or two-index matching examples. In particular a,b>=2.

## 4. Exact finite deficit bound, including arbitrary excess

Choose a seed vertex x attaining both minima, which exists because red degree depends only on the first coordinate and blue degree only on the second. Its local factor degree product is (a-alpha)(b-beta). At the corresponding full vertex of the defective macro cell, all vertices in cells differing in both macro coordinates are adjacent. Each of the s-1 cells differing only in the second coordinate has row sum b(a-alpha), so contains b alpha nonneighbors. Each of the r-1 cells differing only in the first coordinate has row sum a(b-beta), so contains a beta nonneighbors. If its local target degree is (a-alpha)(b-beta)+delta, then its total deficit is

    b alpha(s-1)+a beta(r-1)+ab-1-(a-alpha)(b-beta)-delta
    = b alpha s + a beta r - alpha beta -1-delta.

In the low-zero case the unique forward witness w shares its first-coordinate fiber with u and its second-coordinate fiber with v. Hence red degree of u equals that of w and exceeds that of v; blue degree of v equals that of w and exceeds that of u. None of u,v,w can attain both minima. Every minimum-product vertex has delta=0 by the exact target-degree formula, including when the target exceptional pair is a spurious nonedge.

In the excess case the unique reverse witness w shares its first-coordinate fiber with v and second-coordinate fiber with u. Then u has red degree k larger than w, and v has blue degree k larger than w. Neither endpoint attains both minima. Only w can have positive delta=k; all other minimum-product vertices have delta=0. If there is a second minimum-product vertex, choose it. It remains to handle w as the unique minimum-product vertex.

In this remaining case w lies at the intersection of both projection loops. Its red and blue degrees are positive because it is a reverse witness. Since the higher-red-degree vertex u is in a different first-coordinate fiber without a loop, its red degree is at most a-1. Thus alpha>=k+1. Symmetrically beta>=k+1. Also alpha>=3: if alpha=2, the red loop fiber of w has degree a-2 and therefore misses exactly two off-diagonal blocks (out of a-1). The other endpoint of each missing block has no loop and degree at most a-2, so attains the red minimum too. Combining that other first coordinate with w's second coordinate would give another minimum-product vertex, a contradiction. Similarly beta>=3.

Let F(alpha,beta)=b alpha s+a beta r-alpha beta. The exact difference is

    F(alpha,beta)-F(2,2)
      =(alpha-2)(bs-beta)+(beta-2)(ar-2).

It is nonnegative since alpha<=a,beta<=b,r,s>=1. In the remaining unique-w excess case, a>=alpha+1,b>=beta+1 give bs-beta>=1 and ar-2>=1. Therefore this difference is at least alpha+beta-4>=k: for k=1 use alpha,beta>=3, and for k>=2 use alpha,beta>=k+1. The positive correction delta=k is paid in full.

In all cases D>=F(2,2)-1=2bs+2ar-5. Since (bs)(ar)=abrs=n, AM-GM gives 2bs+2ar>=4 sqrt(n), proving the claim. The proof does not discard the local cell or require a+b=o(sqrt(n)); all dimensions may vary arbitrarily.

## 5. Equality and remaining scope

For a=b=2, use the four seed vertices (bit,half). Take B_i0 to be one red edge between halves at bit 0, all other B_i zero; take C_j0 to be one blue edge between bits in half 1, all other C_j zero. B_i0 S and R C_j0 are Boolean symmetric. At (i0,j0) exactly one red-blue path goes between opposite diagonal corners (the reverse is absent), and all other cells have zero local product. Insert the missing reverse in the target. Cross macro-cell products are exactly as in [A76](near-complete-one-error-agent76.md): in the same second macro-coordinate the red inter-bit matching blocks form the cocktail-party graph, with one bridge in the exceptional bit-pair; blue across second coordinates uses all same-bit cross-half pairs. A76's parity proof gives d(A)=1. A minimum-product vertex outside both local edges misses all same-coordinate macro-cells and every other local vertex, so D=4r+4s-5. Taking r=s realizes equality in the AM-GM bound.

The theorem rules out improving the coefficient by changing the seeds, using different local seeds for every macro coordinate, enlarging the seed dimensions, or changing the error multiplicity while retaining both orthogonal complete equivalence intercell matrices. It does NOT prove that arbitrary one-error representations decompose this way. In particular the unrestricted gap between 2 and 4 remains. The independent [A44 fixed-red barrier](fixed-red-sharp-agent44.md) has different hypotheses (arbitrary blue factors with prescribed regular-half red bridge components); neither theorem is asserted to subsume the other.

[TensorDeficit82.lean](../sims/TensorDeficit82.lean) checks the finite scalar monotonicity, excess correction and squared bound 16n<=(D+5)^2, with Lean 4.36.0-rc2 --trust=0 -DwarningAsError=true, three standard-only (propext, Quot.sound) audits. The graph projection and parity argument is analytic. No external-priority clearance or independent review is asserted.
