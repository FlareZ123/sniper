# Bridgeless sparse universality by two-terminal interpolation

**Agent112, 2026-12-13. Author-level companion to the [geometric and connected theorem](geometric-motives-agent112.md). Independent review pending.** It strengthens that theorem by removing all bridges, without adding an original-question count.

## Statement

For every g>=4 the ordinary invertible square-board schemes with **connected, bridgeless bipartite support of degrees 2 or 3 and girth at least g** generate the localized Grothendieck scissor ring K as a module over R=Z[L,(L^j-L)^(-1):j>=2], where L=[A^1]. The corresponding alternating schemes also generate K. Both statements imply the identical point-count assertions over the original Belkale–Brosnan ring with L replaced by q. In particular, the generators can be required to have 2-vertex-connected support as well: in a bridgeless connected simple graph of maximum degree 3, a cut vertex would have two or more components after its deletion, each requiring at least two incident edges, a contradiction. This does not assert cubic regular support.

It suffices by the preceding connected theorem to eliminate bridges from a nonempty connected balanced support B of degrees 2 or 3. We use only linear combinations with coefficients in R and do not assume the span of the final generating class is an algebra.

## 1. Two-terminal determinant strata

Choose a row i and a column j of B. Write a=det A and b=C_ij(A), the signed cofactor of the variable at (i,j), for its generic supported matrix A (the cofactor is defined even if the entry is forbidden). In the affine space of all allowed entries of A, let X,Y,Z denote the classes of the disjoint strata (a invertible,b zero), (a zero,b invertible), (both invertible). This is a geometric scissor decomposition; strata are defined using closed zero conditions or principal opens. In particular [U_B]=X+Z. The both-zero stratum will contribute nothing.

If we attach a disjoint square board D by two new allowed entries x from row i to a designated column v of D, and y from a designated row u of D to column j, the enlarged determinant is
    a det D - xy b C_uv(D).
This identity holds over any commutative ring, by expansion over the four possibilities for using cross entries; permutations use both or neither. Signs can be absorbed in one unit variable. For fixed values of A in its designated stratum, any nonzero coefficient a or b is a regular unit on the whole stratum, so changes of variables below give product classes, not just equal fiber cardinalities.

## 2. Long odd paths extract the both-nonzero stratum

First attach between i,j a path of length 2k+1, k>=1, with new internal row and column vertices. Its interior is a balanced path board with a unique perfect matching of k even-position edges, and after deleting its ports the unique matching has k-1 odd-position edges. The determinant of the enlarged board is the sum (up to signs) of a times the product of k alternating path variables and b times the product of the other k+1 variables. These monomials use disjoint variables. Denote the class of its invertible scheme by P_k.

For X, the k variables must be units and k+1 are unrestricted, so the coefficient is L^{k+1}(L-1)^k. For Y the coefficient is L^k(L-1)^{k+1}. For Z, the two nonzero monomials can either be individually invertible with the other zero, or both invertible with their ratio avoiding one regular unit. On both invertible products, choosing all but one variable freely gives the class (L-1)^{2k}(L-2). Adding the one-invertible strata gives
    P_k = u_k ( L X + (L-1) Y + (2L-1-L r^k) Z ),
    u_k=L^k(L-1)^k, r=(L-1)/L.
Indeed the Z coefficient before normalization is
    (L-1)^k (L^{k+1}-(L-1)^{k+1})
    + (L^k-(L-1)^k)(L-1)^{k+1}
    + (L-1)^{2k}(L-2)
    = u_k(2L-1)-L(L-1)^{2k}.
All denominators below are units. In particular consecutive path lengths give
    P_{k+1}/u_{k+1} - P_k/u_k = r^k Z.
Thus Z belongs to the R-span of the two path-augmented schemes for every k, however large. Also
    V=L X+(L-1)Y
belongs to that span by subtracting the Z term.

## 3. Long cycle gadgets extract the first stratum

Next attach a balanced bipartite cycle D=C_m of length 2m (m>=2) by the two cross entries of section 1. Choose its port vertices u,v in opposite parts, at large distance around the cycle. Removing these two vertices leaves two paths of even order (possibly empty), because both arcs between opposite-part vertices have odd length. Each remaining path has a unique perfect matching. Thus C_uv(D) is a single signed monomial of degree m-1. Counting all 2m variables of D, the class where this cofactor is invertible is L^{m+1}(L-1)^{m-1}. From the connected companion,
    [U_D]=L(L-1)^m f_m,
    f_m=2 L^{m-1}-(L-1)^{m-1}.
Let Q_m be the invertible class of the enlarged board. On X its coefficient is
    L^2[U_D]=L^3(L-1)^m f_m,
and on Y it is
    (L-1)^2 L^{m+1}(L-1)^{m-1}=L^{m+1}(L-1)^{m+1}.
For Z the coefficient is a polynomial G_m(L) in Z[L]. To see this explicitly, stratify D by the zero/nonzero choices of its 2m variables. The cofactor is one monomial, so its status is determined by the support stratum. The cycle determinant has two disjoint matching monomials. Unless all variables are invertible, it has at most one surviving monomial, and is either identically zero or everywhere invertible on the stratum. On the full-support stratum, its zero locus is a torus of dimension 2m-1 (solve for one unit variable); the complement is a torus product with G_m minus a point. Hence the four joint classes for det D and cofactor are polynomials in L. The cross-entry condition over Z is, on these four strata in the order (nonzero,zero), (zero,nonzero), (nonzero,nonzero), (zero,zero), respectively all of A^2, G_m^2, A^2 minus the hyperbola xy equal to a specified unit, or empty. The respective factors are L^2, (L-1)^2, L^2-(L-1), 0. For the hyperbola the unit is a regular function of A,D on the whole stratum, giving an actual product isomorphism by scaling x. This proves polynomiality of G_m(L) over the base Z.

After normalizing by v_m=L^2(L-1)^m and subtracting the known Z term, we obtain
    W_m=Q_m/v_m-(G_m(L)/v_m) Z
       = L f_m X+(L-1)L^{m-1}Y.
Subtract L^{m-1} V:
    W_m-L^{m-1}V
      = L(L^{m-1}-(L-1)^{m-1})X.
Taking this expression for m+1 minus L times that for m yields
    L(L-1)^{m-1} X.
The coefficient is a unit. Consequently X is in the span of Q_m,Q_{m+1},P_k,P_{k+1}, and [U_B]=X+Z is as well. This is an explicit four-generator linear interpolation argument. The lengths k,m can be arbitrarily large; the two cycles' port choices need not be the same, since their X,Y coefficients depend only on m and G_m(L) is separately computed by the above finite support stratification for each port choice.

## 4. Remove one bridge with each interpolation

Suppose B has a bridge e separating vertex sets S and T. Each side contains a vertex of degree <=2 in the original graph B. Otherwise, counting the degree sum on the two parts within that side would give
    3(|R_S|-|C_S|)=+1 or -1,
as exactly one edge leaves the side, impossible. Write r1,c1,r2,c2 for the total deficits from 3 of the rows and columns in the two sides. Each pair has positive sum, and balance of the whole graph gives r1+r2=c1+c2. Therefore there are spare vertices of opposite bipartite parts on opposite sides: either r1,c2 are both positive, or c1,r2 both positive. Choose these as i,j, orienting the notation from row to column.

Take the paths in section 2 long enough that each new path has length at least g. For both cycle gadgets in section 3 choose m large enough that their lengths and both arc distances between ports exceed g (choose opposite-part ports at odd distance near m). Attach as prescribed. The two endpoints are distinct and have spare degree, so maximum degree 3 is maintained; all old degrees remain at least 2, all new vertices have degree 2 or 3. Every new edge is nonbridging: in the path case the whole path completes a cycle with a preexisting i-j path, in the cycle case the internal edges lie on the gadget cycle and the two links on a cycle through B. Any new cycle either lies inside the gadget or traverses the added path (or a whole arc between the cycle ports), so its length is at least g. The original bridge e ceases to be a bridge because the attached gadget supplies a second route between S and T. Adding edges and vertices by these operations cannot create a new bridge among original edges that were not bridges. Every one of the four augmented support graphs is therefore balanced, connected, of degrees 2 or 3, satisfies the same girth restriction and has strictly fewer bridges.

Section 3 expresses [U_B] as a linear combination of their classes. Induction on the number of bridges completes the ordinary geometric theorem. In the zero-bridge case B is already an allowed generator. The connected companion handles the empty-board constant via cycle classes, which themselves are bridgeless. The alternating block isomorphism transfers the entire result, and the degree-two obstruction remains as before.

## Lean scope

[BridgelessSparse112.lean](../sims/BridgelessSparse112.lean), exact Git blob `09724fdd7ab3175685acc1d0b318b14f10a644dd`: six named declarations check the two-monomial fiber algebra, consecutive normalized path interpolation, cycle subtraction and consecutive extraction, the degree-sum obstruction, and opposite-spare arithmetic. Local Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true` exits 0; standard axioms only. The determinant, scissor-stratification and graph proof above are mathematical, not fully Lean formalized. This is an author-level strengthening, independently review before verified status. It does not settle cubic-regular universality.
