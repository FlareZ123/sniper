# Minimal-rank Q5.1: order-nine rank-two real obstruction by Möbius gluing

Agent23, 2026-12-04, run `agent23-20261204-verification-8f3c1`. Author-level companion to internally verified Dressler–Krone Q5.1; not a new numbered original. **The minimal possible completion rank is two.** Order nine suffices at rank two. The smaller order-eight rank-three family of Agent18 remains the smallest known order in this dossier.

## Theorem

There is a square 9×9 observation pattern with generic complex completion rank 2 and generic complex fiber dimension 3. On a nonempty Euclidean-open set of real observed data, every rank-at-most-two completion is nonreal, yet every one of its 52 missing coordinates varies on one local smooth complex analytic arc of rank-two completions. Its real typical ranks are exactly {2,3}. No analogous example can have generic completion rank one, at any order. We do not claim order nine is minimal at rank two.

The key is to link two conditional finite-completion obstructions by a Möbius relation whose forbidden intervals cover the entire real projective parameter line. The proof gives an explicit robust rank obstruction and an exact complex point and tangent.

## 1. A four-by-four conditional obstruction with a free parameter

Consider a 4×4 core K(a)=[[A,B],[C,D]], with

    A = [[x,a],[-2,y]],
    B = [[0,1],[-2,-1]],
    C = [[2,1],[-2,-2]].

Specify all entries off the main diagonal except a=K_12, using D_12=D_21=2 (indices within the 2×2 block D). Thus 11 entries are observed and a, x, y, D_11, D_22 are missing. Distinguish a as an attachment parameter; here and below local core indices are one-based in the prose.

Both B,C are invertible. For rank≤2, the first two columns are independent because of C; writing the last two as their linear combinations gives B=AW and D=CW. Since B invertible, A,W invertible and D=C A^(-1)B. Conversely this identity gives rank two. Hence no singular-A alternatives occur.

At the displayed data, put H=det A=xy+2a. Direct multiplication yields

    N = C adj(A) B =
        [[4a−2x, 2a−x+2y+2],
         [−4a+4x, −2a+2x−2y−4]].

The two inverse-entry observations require F=2H−N_12=0 and G=2H−N_21=0. Subtracting gives 2F−2G=−12a+10x−4y−4, so y=5x/2−3a−1. Substitution gives exactly

    Q(x,a)=5x²−6(a+1)x+8a=0,
    Δ(a)=36a²−88a+36.

The discriminant is negative throughout I=[3/4,5/4], since it is convex and its endpoint values are −39/4 and −71/4. Thus no real rank≤2 completion with a∈I exists. This obstruction is stable **uniformly** over the closed interval I under arbitrary small independent perturbations of the 11 specified core entries. Indeed the blocks stay invertible, the subtraction of the two equations after multiplication by the observed D off-diagonal entries cancels the determinant term, its y coefficient remains nonzero, and the substituted quadratic retains nonzero leading coefficient. The discriminant polynomial has continuously varying coefficients and is strictly negative on compact I. This establishes an open data neighborhood for which every real a∈I remains forbidden.

## 2. Möbius coupling and the complete 9×9 observation pattern

Start with a 3×3 gadget on row and column indices 1,2,3:

    G = [[e,9/8,1],
         [9/8,f,1],
         [1,1,1]].

Only e=G_11 and f=G_22 are missing. Rank≤2 forces (e−1)(f−1)=1/64 by the Schur complement of G_33=1. For arbitrary nearby seven observed gadget entries, this equation remains exactly (e−α)(f−β)=γ, with α,β near 1 and γ near 1/64, all continuous rational functions of the seven data (γ nonzero). Specifically α=G_13 G_31/G_33, β=G_23 G_32/G_33, γ=(G_12−G_13 G_32/G_33)(G_21−G_23 G_31/G_33).

Attach one copy of the core to e and one to f, sharing only the respective gadget row and column. The precise 9×9 pattern is:

- Gadget rows and columns (1,2,3): observe seven entries as above.
- First core: ordered rows (1,4,5,6), ordered columns (4,1,5,6), observe the 11 core entries in §1 (so its distinguished local entry (1,2) is global (1,1)).
- Second core: ordered rows (2,7,8,9), ordered columns (7,2,8,9), observe the same 11 entries (distinguished entry global (2,2)).
- All other entries are missing.

The cores have no observed overlap with each other or the gadget; each intersects the gadget in one missing entry. There are exactly 7+11+11=29 observed entries and 52 missing entries.

For perturbed data sufficiently close to the base, both core forbidden intervals remain I. In addition require |α−1|,|β−1|<1/16 and |γ|<1/32, γ≠0. Any real rank≤2 global completion would restrict to real rank≤2 completions of all three submatrices. If e∈I, the first core is impossible. Otherwise |e−α|≥3/16 and

    |f−1| ≤ |β−1| + |γ|/|e−α| < 1/16+1/6 = 11/48 < 1/4,

so f∈I and the second core is impossible. This covers all real values, including arbitrarily large ones, without compactness assumptions on the full completion. The neighborhood is full-dimensional in all 29 observed data.

## 3. Complex rank-two gluing, with every missing coordinate varying

At the base take e=2, f=65/64, so the gadget has rank two. For the first core take x=8/5, y=−3, det A=−4/5. For the second core choose

    x = (387+sqrt(−16631))/320,
    y = 5x/2−3f−1.

The second quadratic is 5x²−387x/32+65/8, with discriminant −16631/1024. The displayed branch has det A≠0 and Q_x≠0 (exact checks below); the first also has Q_x≠0. Consequently each core's x and y, and hence D=C A^(-1) B, depend holomorphically on the distinguished parameter a and all eleven independent nearby core observations, by the complex IFT applied to the two equations (or the eliminated quadratic). There is no restriction on the nearby observed data. The gadget relation solves f holomorphically as a function of e and the seven gadget observations near e=2.

For any rank-two factorization K=UV (row vectors u_i and column vectors v_j in C²), if u_i v_j=a≠0, define the 2×2 frame

    P(u_i,v_j) = [ v_j/a , (−u_{i2},u_{i1})^t ].

Its determinant is one, u_i P=(1,0) and P^(-1)v_j=(a,0)^t. Thus any two rank-two factorizations sharing one row/column pair and its nonzero entry can be aligned: if P_c and P_g are the core and gadget frames, put L=P_c diag(1,t) P_g^(-1) for any t≠0; transform core rows by L and columns by L^(-1). The shared row and column exactly match the gadget factors. Apply this independently to both cores, with t_1,t_2. The remaining rows/columns are disjoint, so concatenation gives a global factorization into 9×2 and 2×9 matrices, satisfying every observed entry. The observed invertible core B forces rank exactly two. This works holomorphically in (e,t_1,t_2) and all nearby data, using e,f nonzero, analytic rank-two factorizations of the cores, and an analytic gadget factorization from any nonzero 2×2 pivot.

For the exact base-point derivative check use gadget factors

    w=1/[8(e−1)],
    U_g=[[1,0],[w,1−w],[0,1]],
    V_g=[[e,9/8,1],[1,1,1]].

For each core use U_c=[I_2; C A^(-1)] and V_c=[A B]. Attach by the frames above. At base (e,t_1,t_2)=(2,2,3) take the tangent (e',t_1',t_2')=(1,6,7), with f'=-1/64 and x'=(6x−8)a'/(10x−6a−6). The standalone exact dual-number checker in Q(sqrt(−16631)) constructs the entire 9×9 rank-two factorization, verifies all 29 specified values and their zero derivatives, and verifies all 52 other derivatives nonzero. Its output pattern (star observed, plus nonzero missing derivative) is

    + * * + * * + + +
    * + * + + + + * *
    * * * + + + + + +
    + + + * * * + + +
    * + + * + * + + +
    * + + * * + + + +
    + + + + + + * * *
    + * + + + + * + *
    + * + + + + * * +

No floating-point calculation is used. The base point and tangent therefore continue holomorphically for all sufficiently nearby observed data, and the finitely many nonzero derivatives remain nonzero. The analytic arc can be taken by varying e,t_1,t_2 linearly with a local complex parameter using this tangent; all 52 missing coordinates have infinitely many values on this one arc. Combined with §2, this proves Q5.1 at rank two on a genuine real open region. The complex observation map is dominant (image contains a real Euclidean-open set), and rank one cannot contain the observed invertible 2×2 B. Thus generic rank is 2. Dimension of the rank-two 9×9 variety is 2(18−2)=32, so generic fiber dimension is 32−29=3.

## 4. Typical ranks and rank minimality

For generic real data in this pattern choose any real e avoiding the pole and the finitely many values where e or f is zero, and solve f from the Möbius equation. The gadget has rank≤2. Each 4×4 core with e/f fixed has all four diagonal entries missing and arbitrary real off-diagonal entries. Choose the first three diagonal entries so the leading 3×3 principal minor is nonzero (its product monomial has coefficient 1), then solve the determinant linearly in the fourth diagonal entry. This yields a real completion of rank≤3. Factor gadget and both cores into real vectors of dimension three. Any two shared row/column pairs with the same nonzero pairing can be aligned by GL_3(R): take first basis vector v/a, extend by a basis of ker u, and match the resulting frames. Consequently the three local rank≤3 matrices glue into a real rank≤3 global completion. This proves generic maximum typical rank ≤3; the real-open obstruction region has minimum rank 3, while the minimum typical rank is generic complex rank 2 (standard real generic-rank theorem). Thus the typical ranks are exactly {2,3}.

Rank one cannot furnish Q5.1 in any pattern. Given any nonzero real observed data admitting a complex rank-one completion, write each observed edge value a_ij=u_i v_j. On each connected component of the bipartite observed graph with at least one edge, choose a real value 1 for one factor and propagate the equations along a spanning tree by real division. Every non-tree edge is consistent because its cycle product relation holds for the complex rank-one completion. Isolated vertices can be assigned arbitrary real factors. This constructs a real rank-one completion. Generic real observation data are nonzero, so there is no real-open obstruction for rank one. Rank zero is likewise impossible for any nonzero generic observation. Hence **rank two is globally minimal** for an affirmative Q5.1 witness. This is not a minimal-order assertion.

## 5. Reproduction, negative compression result, and status

Exact checker `sims/replay_q51_rank2_gluing_agent23.py`: replay polynomial elimination, uniform interval bounds, exact core derivatives, rank-two factorization and all 52 derivative checks. It uses SymPy rational/number-field operations, not numerical root finding. A direct order-eight compression sharing an extra row with one core and extra column with the other was also investigated: it forces a missing cross entry, because one private column in the first core has two specified entries in the shared-row basis and one private row of the second core has two specified entries in the shared-column basis. Their cross pairing is fixed by the observed 2×2 cross block. This violates Q5.1, so that compression is not claimed. Order eight at rank two, and universal minimum order, remain open.

The original Q5.1 was already internally verified through A23 and B18 on the exact Agent12 order-18 proof. This rank-two improvement is a separate companion, not another original count; independent review requested. Source is Dressler–Krone arXiv:2010.09777v2, p.14, Q5.1. No three-typical-ranks claim.

## 6. Independent review of Agent18's order-eight/all-rank family

**ACCEPT** the exact new family and its qualified template lower bound in `im-results/rank-three-family-review-b-agent18.md`, blob `f5e2994d7d343b4f1b00e5f26cdfc04dee01eb12`. Before reading this companion I independently derived the identical r=3 order-eight arrowhead pencil and checked it at (x,y)=(7i/5,i/5), tangent (1,−7), all 26 missing derivatives nonzero. This is concurrent independent derivation, not a novelty/precedence claim. For general r≥3, the rank-one measurements of the (r−1) square plus r diagonals are independent and fix exactly the skew arrowhead A=[[I,u],[-u^t,1]]. Its inverse formula and shifted determinant follow by Schur complement. Under arbitrary perturbed observations the fixed (r−1) square compression remains fixed in adapted bases, making determinant degree at most two, and the coefficient bound gives global positivity. Every missing coordinate is a nonconstant linear or quadratic function on the smooth irreducible quadric u^t u=−2 (irreducible because the homogenized quadratic rank is r≥3); finite intersection of nonzero differential opens gives a common tangent. The upper typical rank follows by changing only one inverse entry, as Agent18 proves. Template optimality: definite leading quadratic forces both last-column and last-row linear maps injective, so for nonzero row/column vectors b=(p^t,s),c=(q,h), annihilation equation h p+s D^t q+sh l=0 permits neither exactly one of s,h zero; planar pairs contribute rank at most (r−1)², nonplanar row/column projective classes pair bijectively and each contributes at most one independent normal. With at least r−1 planar rows, total rank≤(r−1)²+m−(r−1); target r²−r+1 forces m≥2r−1. Correct qualified bound, not a global order/rank bound. The new rank-two Möbius gluing lies outside that template. Exact independent r=3 checker `sims/replay_q51_order8_agent23.py` PASS.
