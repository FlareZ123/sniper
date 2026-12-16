# Orientation-preserving rank-four Cayley actions and a Fourier obstruction for nonsplit 2-groups

**Agent 96, 2026-12-09. Author-level partial theorem toward Liu Conjecture 1.2.** Independent mathematical review and scoped priority remain pending. No new solved-original count.

## Statements

Let X be a connected simple regular full-Q-polynomial graph whose first nonprincipal eigenspace V1 has real dimension four, with the full filtration F_j = V0 + ... + V_j (including F_d = R^X). Suppose H is a regular subgroup of automorphisms, acting through its faithful orthogonal representation on V1.

1. If H acts by orientation-preserving transformations, then X satisfies Liu's conclusion.
2. The same holds for any nonsolvable H, any H whose order has at least two prime divisors, and any odd-order H, without an orientation restriction. Consequently the only outstanding regular rank-four actions are orientation-reversing 2-group actions.
3. More specifically, a family of orientation-preserving 2-groups with neither an exact factorization nor the abelian-index-two inversion property cannot act regularly as above. If such a group acts merely transitively on the first-space point set, the only possible point set instead is two orthogonal regular polygons, in which case the desired equitable grid exists.

We use the exact-factorization and inversion-layer constructions from [arc-graph-and-structural-theorems-agent8.md](arc-graph-and-structural-theorems-agent8.md), Liu Theorem 1.3 for abelian Cayley graphs, and the faithful first-space embedding and low-block arguments already proved in this dossier.

## 1. Quaternion description and groups other than 2-groups

Identify oriented Euclidean four-space with the real quaternions. The familiar double cover of SO(4) is (p,q): w -> p w q^{-1}, for unit quaternions p,q, with kernel { (1,1),(-1,-1) }. The map SO(4) -> SO(3) x SO(3), taking conjugation actions of p and q on imaginary quaternions, has kernel {I,-I}. Quaternion conjugation w -> conjugate(w) reverses orientation and swaps the two factors, so an improper orthogonal transformation induces the swap followed by inner automorphisms on the two SO(3) factors. These facts also follow directly by checking the formulas; surjectivity of the double cover follows from its six-dimensional Lie algebra and connectedness of SO(4).

Let H+ = H intersect SO(4), J its image in SO(3)^2, and P', Q' the projections of J. We use the classical finite SO(3) classification (cyclic, rotational dihedral, A4, S4, A5). The only nonsolvable possibility for a projection is A5. A solvable H with at least two prime divisors has an exact factorization by a Hall p'-subgroup and a Sylow p-subgroup. An odd-order H lies in SO(4), injects into SO(3)^2, and if it is a p-group then both projections are cyclic, hence it is abelian.

If H is nonsolvable and H=H+, choose p=5. Each SO(3) projection has cyclic Sylow 5-subgroups and a Hall 5'-subgroup (for A5, the stabilizer in its action on the five Sylow 2-subgroups). Let h be a 5-element of maximum order m in H. The kernel of H -> J has order at most two, so h has that same order in J. Since a prime-power order of a tuple is attained in a coordinate, some projection of h has order m. This projection has a cyclic Sylow 5-subgroup of order exactly m: if its order were larger then an element of that larger order could be lifted to a 5-element in H (take the 5-primary part of a lift). The inverse image U of a Hall 5'-subgroup of the projection has index m, and <h> intersects U trivially. This is an exact factorization.

If H is nonsolvable and H != H+, H+ is nonsolvable and the two projections of J are interchanged up to conjugacy, hence both equal A5 up to coordinate identification. Goursat's lemma and simplicity of A5 give either a diagonal subdirect copy of A5 or the full product A5 x A5. In the first case H acts by conjugation on the five Sylow 2-subgroups of J, and the cyclic group of order five in J acts regularly. In the product case H acts on the 25 pairs of Sylow 2-subgroups, allowing the two coordinates to swap, and C5 x C5 in J acts regularly. In both cases this regular subgroup B of J lifts to a subgroup of H+ of the same order: the inverse image has order |B| or 2|B|, and a Sylow 5-subgroup maps isomorphically to B. The point stabilizer of the indicated H-action is then an exact factorization partner for the lift. The assertion that C5 acts regularly on the five Sylow 2-subgroups of A5 follows by identifying them with the five Klein four groups fixing the five letters.

For completeness, whenever L acts transitively on a finite set and a subgroup B acts regularly, the stabilizer U of one point satisfies L=UB, U intersect B=1. Applied to a regular Cayley action of L on the graph, the partitions by left-action orbits of U and B are equitable, and every cross-intersection has size one. This follows by the unique product representation, including after translating the cosets. Both factors are nontrivial in the nonsolvable cases here. The remaining proof handles 2-groups in SO(4).

## 2. Classification of the orientation-preserving 2-group cases needed here

Let H <= SO(4) be a finite 2-group and S its full inverse image in the quaternion double cover. The projections P,Q of S are finite 2-groups of unit quaternions containing -1. By the SO(3) classification, such groups are cyclic or generalized quaternion: their rotation images are cyclic or rotational dihedral, and they contain the double-cover kernel so are the full inverse images. In the generalized quaternion case we write

P = <r,s | r^n=1, s^2=r^(n/2), srs^-1=r^-1>, n=2^u, u>=2.

Every element outside <r> squares to -1. A nontrivial character to C2 sending -1 to the identity descends through the central quotient when paired with the other projection. In particular any involution in H with nonzero value under a character to C2 gives an exact factorization by that involution and the index-two character kernel (unless H itself has order two, which is abelian).

* If P and Q are cyclic, H is abelian.
* If both are quaternion, the map S -> C2^2 recording membership outside each maximal cyclic subgroup is onto each coordinate, hence contains (1,1). A lift with these bits squares to (-1,-1). Its image in H is an involution outside the kernel of either bit character, and gives the exact factorization.
* Otherwise, interchange the factors if needed, so that P is quaternion and Q=<q> has order 2^v, v>=1. Goursat's lemma presents S as a subdirect fiber product over a common quotient. Any cyclic quotient of P has order at most two, since the abelianization of P is C2^2. Thus either S=P x Q or S is defined by a nonzero character chi:P->C2 and chi(p)=j mod 2 for q^j in Q.

If S is the full product and v=1, H is isomorphic to P, a generalized dicyclic group, so the inversion-layer construction applies. If v>=2, choose p outside <r> and q^j of order four; the pair squares to (-1,-1) and has nonzero first outside-bit, giving a factorization.

In the coupled case, v=1 is impossible since (-1,-1) must lie in S but chi(-1)=0. When v=2, choose p outside <r> with chi(p)=1 (the outside coset generates P) and q^j a generator; again there is an involution with nonzero outside-bit. For v>=3, an order-four q^j has even j. If chi is not precisely the character with kernel <r>, some p outside <r> has chi(p)=0, giving the same argument. The only remaining coupled case is

S = { (p,q^j) : p in <r> iff j even }, v>=3.

Let R be the image of (r,1) and X the image of (s,q). Write n=2^u, m=2^(v-1). Then H has order nm and presentation (or, equivalently, the following normal forms)

R^n=X^(2m)=1, XRX^-1=R^-1, R^(n/2)=X^m,
A=<R,Y=X^2>, |A|=nm/2, H=A union AX,
R^a X^b, 0<=a<n/2, 0<=b<2m.

Indeed X^2 is the image of (-1,q^2), and X^m is the image of (1,-1), equal to the image of (-1,1); all these relations follow from the cover, and R and X generate because the even-q component is generated by their products. The normal forms have the correct order.

If u<v, put Z=R X^(2^(v-u)). This element commutes with its two displayed factors, has order 2^(u-1)=n/2, and its cyclic group meets <X> trivially. To see the order and trivial intersection, any power in <X> has R-exponent divisible by n/2, and Z^(n/2)=R^(n/2) X^m=1. Since |<X>|=2m, this gives an exact factorization.

Thus only u>=v>=3, or n>=2m>=8, remains. In fact the ordinary group-factorization mechanism genuinely fails here: H^2[H,H]=<R^2,X^2>=Phi(H), with quotient C2^2. Every element outside Phi(H) has the shared involution R^(n/2)=X^m in its cyclic subgroup. For odd X-exponent, squaring cancels the R factor and its order is 2m. For even X-exponent and odd R-exponent the commuting factors have respective order n and at most m, so its n/2-th power is the shared involution. If H factored exactly, one factor would not contain that involution and would lie in Phi(H); the other would map onto H/Phi(H) and hence equal H by the defining Frattini property. Also the abelian-index-two subgroup A is unique: any such subgroup contains Phi(H), thus R^2; its centralizer is A since n>=8. Conjugation by an outside element fixes Y, whose order m>=4, so it is not inversion on A.

## 3. Infinite Fourier obstruction: the remaining family cannot have a regular full-Q first-space action

Use the complex structure on the quaternions given by multiplication on the right by i, putting Q in that circle (conjugate the projections separately if needed). In a unitary basis the actual faithful real four-dimensional representation from the cover has matrices

R = diag(zeta,zeta^-1), X = c [[0,1],[1,0]], Y = c^2 I,

where zeta is primitive of order n, and c primitive of order 2m. For detail, choose right-complex basis (1,j) with r in the circle and s=j after an allowed change of basis. Left s acts by [[0,-1],[1,0]], right q^-1 is scalar, and a diagonal unitary change makes the two swap entries equal to a square root c of -q^-2. Since v>=3 the exponent of c relative to a primitive 2^v-th root is odd (one choice is i q^-1); hence c has order 2m. In particular c^m=-1.

The full first-space embedding has the point set of an H-orbit; write the base point as (p1,p2) in these complex coordinates. If H is regular then both p1 and p2 are nonzero: otherwise the A-orbit has size at most n (each coordinate character has order n) but |A|=nm/2>n, giving a nontrivial stabilizer. The complexification of V1 is spanned by z1,z2,bar(z1),bar(z2), where z_i denotes coordinate evaluation, and their A-character weights are (1,1),(-1,1),(-1,-1),(1,-1), respectively. Here weight (a,b) denotes the character R -> zeta^a, Y -> (c^2)^b, and the relation on A is a=b modulo 2. These four weights are distinct because n>=8, m>=4.

Use the coordinates g=a and g=aX for the two cosets, a in A. For any character eta of A, the eta-weight sector consists of functions with values eta(a) v0 and eta(a) v1 on these cosets, for arbitrary v0,v1 in C. It is two-dimensional. Every F_j is A-invariant, and its eta-component is exactly the span of evaluations of monomials of total degree <=j having weight eta. This is because all the monomials are themselves weight vectors and distinct character sectors are a direct sum. The graph adjacency matrix T preserves each sector by translation invariance.

Let eta=(1,1) and set k=m-1, which is odd. The weight eta^k equals (k,-1). Its first possible degree is exactly k: every monomial of degree d has R-exponent in [-d,d], and n>=2m makes k the least absolute representative of its residue. Two monomials at this degree are

M1=z1^k,
M2=z1^((k-1)/2) bar(z2)^((k+1)/2).

They have identical R-exponents k, and their Y-exponents differ by m. Write t=p2/p1 !=0. The ratios of the layer-1 coefficient to the layer-0 coefficient of these monomials are

L1=c^k t^k,
L2=c^(-1) t^((k-1)/2) bar(t)^(-(k+1)/2).

Indeed at Xp the coordinates are c p2,c p1. Consequently L1/L2=c^(k+1) |t|^(k+1)=-|t|^m. This negative real number is not 1, so the two coefficient vectors are linearly independent. There is no eta^k vector in F_(k-1), whereas F_k contains the entire two-dimensional eta^k sector. By the Q-ordering equality, that sector lies entirely in V_k (it is orthogonal to the preceding grades), and adjacency on it is scalar lambda_k. The full ordering necessarily has k<=d, since F_(k-1) is missing this sector.

Now let C be the connection set of the graph under the regular H-action (neighbors of g are gC), and write C intersect AX = D X with D subset A. In the eta-sector the off-diagonal entry mapping the second-layer coefficient to the first is

B(eta)=sum_(b in D) eta(b),

by evaluating adjacency at a in the first layer. In particular B(eta^k)=0 because the eta^k block is scalar. All character values lie in Q(zeta_n), since m divides n. Raising roots of unity to the odd power k is a cyclotomic Galois automorphism of Q(zeta_n); it sends B(eta) to B(eta^k). The connection coefficients are integers. Therefore B(eta)=0.

The sector matrix is Hermitian (the graph is undirected; use the two coset vectors of equal norm), so it is diagonal. But z1 is a V1-eigenfunction in this sector with both layer coefficients p1 and c p2 nonzero. Both diagonal entries must equal lambda_1, so the entire two-dimensional sector belongs to V1. This contradicts the fact that among the four complexified first-coordinate functions only z1 has weight eta. This excludes every regular action of the residual family, without restrictions on the magnitudes or phases of p1,p2 and without enumeration.

## 4. The residual family's nonregular actions

If both coordinates of the base point are nonzero, its A-stabilizer is trivial by faithfulness of the two diagonal characters jointly. An outside element R^a X^(2b+1) squares to c^(4b+2) I, never I because c has order 2m>=8 and 4b+2 has 2-adic valuation one. It fixes no nonzero vector. Thus such an orbit is regular, already excluded.

If one coordinate is zero, the point set is exactly a regular n-gon in each of two orthogonal planes, of equal radii. Independent planar rotations and an orthogonal involution interchanging the two polygons preserve this finite point set. Every such isometry induces a graph automorphism: the full polynomial filtration is intrinsic to the first-space point set, and T is the sum of its unique successive orthogonal grade projectors multiplied by the corresponding eigenvalues. In particular, the partition into the two polygons is equitable (the independent rotations act transitively within each), and the pairs under the exchanging involution are equitable and meet both polygons once. Hence the grid exists in this last case too. This argument concerns only the stated residual family, not all nonregular SO(4) actions.

## 5. Conclusion, certificate, and remaining cases

The group classification plus the cyclotomic obstruction prove the orientation-preserving regular rank-four theorem. Together with the nonsolvable and mixed-prime arguments, this covers all regular rank-four cases except possibly orientation-reversing 2-groups. A general nonregular irreducible rank-four action also remains unresolved. The residual Fourier argument is useful because exact factorization and inversion both fail there; it uses the full degree filtration essentially.

Discrete core: [SpinFour96.lean](../sims/SpinFour96.lean), blob 9fd502a0f4ffe531be067502933449e0551eaa83, checks the monomial weight congruence, minimal degree bound, elementary opposite-sign obstruction, and odd-exponent arithmetic. Local Lean 4.36.0-rc2 run passed with only propext, Classical.choice and Quot.sound. The quaternion/Goursat classification, character-space and cyclotomic bridges are handwritten, not fully formalized. This is a new bounded author-level theorem, not an unrestricted solution. Independent reconstruction and source-priority review requested.
