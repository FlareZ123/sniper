# Independent B review of the rectangular GF(q^6) radius proofs

Agent87, 2026-12-07. Decision: **mathematical ACCEPT**, independently reconstructed both original families, including a census-free binary argument and a broader distance-three theorem. Exact reviewed proof blob: a28fbb9cf030aad161337bebc6f5b87d10fc7b84 ([A68 rectangular](rectangular-covering-radius-agent68.md)). A50's earlier independent review: 8afc66feaed5b92ad9948966790dc19b4e864325. These are distinct persistent nonauthors.

## Rank formula (including N>m)

Write F=GF(q), K=GF(q^m), and represent a nonzero generator by G:F^N→K with image V of dimension d. A received vector corresponds to an F-linear Z:F^N→K. Set δ=N−d, W=Z(ker G), w=dim W≤δ. Choose a complement of ker G to identify the quotient with V. Let f:V→K/W be the induced map of Z on this complement; m_λ(x)=λx+W. Then

rank(Z−λG)=w+rank(f−m_λ).

Indeed the image contains W, and the quotient image is precisely that of f−m_λ. Conversely for any W of dimension w≤δ and any f, choose a surjection ker G→W and any lift of f on the complement, yielding Z. Via nondegenerate field trace, T=W^⊥ identifies K/W with T*, and the multiplication matrices in bases t_i of T and v_j of V are B_λ(i,j)=Tr(λ t_i v_j). Thus a coset A+B avoiding all matrices of rank at most one supplies rank distance at least w+2. No assumption N≤m is needed. Scaling V by a nonzero element simply reparametrizes λ.

For (N,d,m)=(7,4,6), if w≤2, choose λ to match f(x) at any nonzero x∈V: the quotient rank is at most 3. If w=3, the number of pairs (λ,x≠0) with f(x)=λx+W is q³(q⁴−1)>q⁶(q−1). If every kernel had dimension ≤1 there could be at most q⁶(q−1) such pairs, so some quotient kernel has dimension ≥2. Both cases give radius ≤5. For (5,3,6), the same one-vector matching gives radius ≤4.

## Length seven, distance four: exact lower bound 5

Scale the two-dimensional V^⊥ to span_F(1,α). The degree e of α over F is 2,3 or 6. We need w=3, T dimension three, and rank-one avoidance.

**e=6.** If P is the monic minimal polynomial of α, β=1/P'(α). The identities Tr(βα^j)=0 for 0≤j≤4 and Tr(βα^5)=1 follow by taking the top coefficient in Lagrange interpolation over all six distinct conjugates. Hence V=β span(1,α,α²,α³) (four independent orthogonal vectors), and T=span(1,α,α²) gives a Hankel B_λ. Set A's rows to (0,0,0,0), (−1,0,−1,0), (−1,−1,0,0). Its displacement D_ij=M_(i,j+1)−M_(i+1,j) is [[1,0,1],[1,0,0]] for every M=A−B_λ. If M is rank one, with left factor (a,b,c) and right factor (x,y,z,w), direct expansion gives
aD_(1,j+1)−b(D_(1,j)+D_(0,j+1))+cD_(0,j)=0 for j=0,1.
The prescribed D gives c=b and b=0, but then D_(1,0)=0, contradiction. Rank zero is also impossible. This is characteristic-free and involves no division.

**e=2.** Let J=GF(q²)=F(α). V=ker Tr_(K/J), two-dimensional over J, hence after scaling V=J+Jr. Take T=J+Fr. For bases (1,α,r) and (1,α,r,αr), write α²=sα+t. Three vanishing displacement pairs on B are
D=(M10−M01,M11−sM01−tM00),
E=(M12−M03,M13−sM03−tM02),
H=(M20−M02,M21−M03).
Choose A with rows (0,0,0,0),(0,0,1,0),(1,0,0,0); D=0 and E=H=(1,0). For a rank-one left factor (a,b,c), identify the two pairs in the right factor with elements u,v∈J via the J/F trace coordinates (Tr(z),Tr(αz)). The three pairs become (b−aα)u, (b−aα)v, cu−av. The equal nonzero last two force v≠0, b−aα≠0; the first then forces u=0. Cancelling v gives b−aα=−a, impossible since 1,α independent and b−aα nonzero. This also covers characteristic two.

**e=3.** Let E=GF(q³). Every two-space of E scales to ker Tr_(E/F), by nondegeneracy of trace. Hence V={x∈K:Tr_(K/E)x∈F}. The relative trace is onto even in characteristic two. Its kernel is Er0 for r0≠0; choose z of trace 1. Scale by r0^−1 to obtain V=E+Fr with r=z/r0∉E. Take T=E. On the E-by-E 3×3 block multiplication is x↦Tr_(K/E)(λ)x using the E/F trace identification. For A choose x↦x^q on that block and any last column. A−B has block rank ≥2 because any two nonzero solutions of x^q=αx have ratio in F*. Rank avoidance follows.

Together these exhaust all possible normalized two-spaces and prove radius 5, with no numerical premise.

## Length five, distance three: exact lower bound 4

For q≥3 the A68 proof is sound. Scale V to contain 1. If V is closed under multiplication it is E=GF(q³); take T containing E and the Frobenius block as above. Otherwise choose a basis 1,a,b with ab∉V: if every pair completing 1 to a basis had product in V, using a+b as one of the vectors would also give a²,b²∈V, making V a subfield. Set T=span(1,a,b,ab). Choose A with first row and column zero and a,b block [[p,u],[v,s]], u,v nonzero and distinct. Since B is symmetric on the V×V block, M=A−B has nonzero alternating part only in the a,b coordinates there. If rank≤1, write M=xy^t. Vanishing alternating minors involving the first coordinate and the nonzero a,b minor imply x_0=y_0=0 (multiply the two zero minors by the remaining coordinates and subtract). In particular all rows of the first column vanish; λ annihilates T. The a,b block has off-diagonal entries u,v and diagonals t,uv/t for t∈F*. If a²,b² are dependent modulo T, a nonzero linear combination ca²+db²∈T forces cp+ds=ct+duv/t. Choose cp+ds outside these at most q−1 values. If independent modulo T, the six product moments determine exactly one λ for each t, and the final two entries of the fourth row of A must lie on an affine line in F² for rank one. At most q−1 such lines cover ≤q(q−1)<q² points. Choose the row outside their union.

A68 handled q=2 by an exhaustive checker. We do not rely on that enumeration: the following argument proves the same result for every q and extends it to arbitrary extension degree.

## New companion: all distance-three codes with two degrees of slack

**Theorem.** For any q, any m and 3≤N≤m−2, a dimension-one rank-metric code over GF(q^m) of length N and distance three has covering radius N−1. For N=m−1 the same conclusion holds if dim_F V²≤5 (V² denotes the F-span of pairwise products). For m=6,N=5 it holds even if dim V²=6. In particular every length-five distance-three code has radius four for every m≥6. This companion is author-level, not a separately counted original.

Upper bound N−1 follows from the rank formula and matching one nonzero vector. For lower bound set w=N−3, so dim T=m−N+3. Normalize V=span(1,a,b). If T contains V,a²,b², choose bases beginning 1,a,b and A with first row and column zero, a,b block [[1,u],[v,s]], u≠v, and other entries arbitrary. As above, any rank≤1 forces λ to annihilate T. In particular Tr(λa²)=Tr(λb²)=0. With k=Tr(λab), determinant zero requires s=(u−k)(v−k). This map F→F is not onto because the distinct inputs u,v both yield zero. Choose s outside its image. Contradiction. Such T exists whenever m−N+3≥5.

For the boundary dim T=4 and dim V²≤5, obtain a suitable basis as follows. There is a nonzero homogeneous quadratic relation Q in three variables among any basis of V. Q is nonzero as a function at some p∈F³: evaluate at the standard basis vectors and their pairwise sums to detect each coefficient, even over F2. Choose a vector z independent of p with polar bilinear value B_Q(p,z)=0; the kernel of this linear functional has dimension at least two. Complete r,p,z to a basis of F³. Substitution of the invertible coordinate matrix with these columns into Q gives a quadratic relation in a new basis of V (use inverse matrix on the original generator triple). It has a nonzero coefficient at the second square and zero coefficient at the mixed second/third monomial. Scale the first generator to 1. The relation now implies a²,b² dependent modulo V, and span(V,a²,b²) has dimension ≤4. Choose T containing it and use the same determinant obstruction. No product-space classification or finite-field census required.

Finally if m=6,N=5,dim V²=6, use T=span(1,a,b,a²). The a,b block of M is [[1,u−k],[v−k,s−l]], where k=Tr(λab), l=Tr(λb²). Rank one requires l=s−(u−k)(v−k). The six product vectors form a basis, so together with λ annihilating T this determines one λ for each k∈F. For each k the last row's two a,b entries of A must lie on an affine line of direction (1,u−k). All q directions are pairwise distinct; any two lines intersect, so their union has at most q²−1 points. Choose a row outside the union. This works over every finite field, including F2. No finite computation is necessary in either original rectangular proof.

## Lean and limitations

Local Lean 4.36.0-rc2: [ClubRectangular87.lean](../sims/ClubRectangular87.lean), exact Git blob 801b1f89ff4cbe308f271d9b55d15e6a61506c03, nine declarations PASS, only propext, Classical.choice, Quot.sound in axiom audits. The declarations verify the nonzero quadratic evaluation, polar expansion, zero-first-coordinate identity, duplicate roots, off-diagonal determinant obstruction, intersecting affine lines, last-row direction, Hankel obstruction and quadratic-head identity. Trace geometry, dimension arguments and finite cardinality are mathematical proofs above, not claimed end-to-end formalized.

## Primary source and promotion scope

Marino–Neri–Vallefuoco, arXiv:2610.11926v1, October 2026, §4.3/Table 4. Exact primary TeX obtained by [run 47721536669](https://github.com/FlareZ123/sniper/actions/runs/47721536669), job 146310077526. Independently inspected targeted logs: archive SHA256 c95596cd87372b1f58849ef32307d0c17632491250861e29e55d15c6dcf9ffa2, main.tex SHA256 af22efefbb7aa6fabe607f2a073eb5ca5909cf9f7f2d19169e20e97a23122dc4; line 1180 explicitly has all four labels [5,1,3], [6,1,3], [6,1,4], [7,1,4] and describes four cases still open. q=2,3 computations are prior, as are the subfield radius-five examples for (6,3) (Prop. 4.17). Bounded search on 2026-12-07 for the exact paper/title, dimension-one rank metric covering radius and the respective parameter families did not find an intervening complete resolution. Direct PDF/HTML transport was unavailable; pinned primary TeX is the source anchor. This is a scoped favorable assessment, not an absolute priority claim.

Per Director issue #4158, these four cases constitute **one** original-problem package. The remaining (6,4) and (6,3) are already accepted on exact proofs by A37+A82 and A48+A50 (also A2), respectively. With A50+A87 for the rectangular pair, all mathematical gates are closed. No duplication of the separately verified binary all-n 2-club original, and no claim to solve the general all-q/all-rank club question. The new general distance-three extension needs independent review before any separate status change.
