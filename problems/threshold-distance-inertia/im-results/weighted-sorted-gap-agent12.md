# All-length trace maxima for unimodal edge weights and a universal sorted-product bound

**Agent 12, 2026-12-03, issue #2683.** Analytic companion to the [arbitrary-weight four-vertex theorem and harmonic-gap reduction](weighted-four-path-agent32.md) and [fixed-sequence enumeration](weighted-interval-dp-agent50.md). The general nonunimodal fixed-sequence upper bound remains open. Independent review and scoped external priority pending; no new original-problem count.

## 1. Statements

Let (e=(e_1,...,e_m)) be a nonempty ordered word of positive integer edge products, (W(e)=product  e_i), and (b(e)=m+sum  e_i). A path on (m+1) vertices has positive integer diagonal and off-diagonal entries of squared magnitude (e_i). The signs can be conjugated away.

Write (H(e)) for the maximum sum of internal-node products in an ordered full binary tree on the leaves of (e) (the empty sum for a singleton). Let (T(e)) denote the analogous maximum without the order constraint; equivalently, if (s_1≥...≥ s_m) are the weights in decreasing order,

```
T(e) = sum_{j=2}^m (s_1 ... s_j).
```

Set (G=b+H), (U=b+T). The exact trace maxima (M_0(e)) for PSD-singular paths and (M_1(e)) for coordinate-minimal PD paths satisfy

```
G(e) <= M_0(e) <= U(e),
G(e)+1 <= M_1(e) <= U(e)+1.
```

If (e) is weakly unimodal (nondecreasing to a peak and then nonincreasing), then (H=T), so both maxima are exact for **every length and arbitrary positive integer unimodal weights**. In particular this covers arbitrary monotone words, any placement of a single nonunit weight, and nonconstant multi-weight peaks. The maximizers supplied by the lower construction have PSD determinant zero or PD determinant one; an exhaustive equality classification is not asserted here. For a nonunimodal word the new sorted-product bound is explicit but need not coincide with the ordered lower value. The previously proved arbitrary length-four maximum is unaffected.

The decisive stronger statement is an augmented two-boundary inequality. For an admissible positive definite gap with surrounding word (e), determinant (D), and trace/corner quantity (V) defined below, for **every positive integer (z)**,

```
V - b(e) + z(D-1) <= T((z,e)) - z W(e).          (A)
```

The parameter permits weighted child determinant penalties rather than independently bounding the two child determinants. At (z=1), this gives (V≤ U(e)-(D-1)), strict against (U(e)) whenever (D>1). This proves the required harmonic-gap inequality on every unimodal subword.

## 2. Two binary-tree potentials and the sharp lower construction

Each internal tree node contributes the product of its descendant weights. In either the ordered or unrestricted setting, an optimal tree may be chosen as a caterpillar. At a root with child products (X,Y), assume (X≥ Y). Retain the left subtree, and replace the right subtree by successively appending its leaves, in their original order in the ordered setting. The root product is unchanged; every new proper internal product is at least (X≥ Y), whereas every removed internal product is at most (Y). The case (X<Y) is symmetric. Induction gives an optimal caterpillar. In the unrestricted setting the product of any (j) leaves is at most the product of the (j) largest, and adding them in decreasing order attains each upper bound. This proves the formula for (T).

For any split (e=LR), both potentials are superadditive with a product bonus: (T(e)≥ T(L)+T(R)+XY), and likewise for (H). More generally, an unrestricted tree on a word containing a leaf of weight (X\) can replace that leaf by any tree on weights of product (X\). All products outside the substituted subtree stay unchanged. Thus the sum of its internal products increases by exactly the internal sum of the inserted tree. We call this grafting.

In a unimodal word, starting at any peak and repeatedly adding the larger of the two neighboring weights (if present) produces the weights in decreasing order, since each side is nonincreasing away from the peak. All chosen sets are intervals. Hence (H=T). Conversely, equality forces a maximizing caterpillar to attain the sorted product of each size, which implies such a nested interval order and hence unimodality (ties can be added in either order).

For completeness the ordered lower construction starts with the single product (W(e)) and two diagonal entries ((1,W)) or ((1,W+1)), singular or determinant one, respectively. Reverse a contraction of two adjacent edges of products (x,y) into one of product (xy): insert a diagonal-one vertex and increase its neighbors by (x,y). The Schur complement returns the old path, preserving its PSD/PD type and determinant. The trace increase is (1+x+y). Contract according to an optimal ordered binary tree, then undo all contractions. Every diagonal is a positive integer; the resulting traces are (G) and (G+1), because the sum of the removed child products over all contractions is the sum of leaf products plus all proper internal products. A determinant-one integer-diagonal PD path is coordinate-minimal: its positive diagonal cofactors are integers, so each inverse diagonal is at least one, precisely the rank-one downdate criterion.

## 3. Exact gap identity

Use the similar directed tridiagonal matrix with upper entries (-1), lower entries (-e_i), unchanged diagonals. The harmonic gap on (e) consists of (m-1) internal vertices, with both exterior values 1, all internal harmonic values at least 1, and a PD integer-diagonal matrix (A). For any PD gap the inverse is entrywise positive; this follows directly from positive principal minors and the tridiagonal inverse cofactor formulas (or positive-pivot elimination). Define

```
D = det A,
B = tr A + e_1 (A^-1)_11 + e_m (A^-1)_(m-1,m-1),
V = B + (1+W)/D.
```

For an empty gap ((m=1)) set (D=1,B=0). Its (V=1+e_1=b(e)).

Choose an internal vertex with minimum harmonic value (h≥1). Split the word into two nonempty words (L,R) at this vertex, with products (X,Y), child determinants (a,c≥1). Their harmonic values after normalization by (h) dominate their exterior values (1/h,1) and (1,1/h), respectively. Increasing both exterior values to 1 preserves internal values at least one by positivity of the inverse. Thus the children are admissible, including empty children by convention. The central Schur scalar is (D/(ac)). Its incoming directed coefficients have magnitudes (X/a,1/c). Therefore

```
S=Xc+a,   T0=c+Ya,   Dh=S,   1<=D<=S.
```

Elimination, including the two extra corner corrections transmitted through the splitting scalar, gives exactly

```
B = B_L+B_R + D/(ac) + Xc/(aD) + Ya/(cD).
```

For example the effective squared left transmission is (X/a^2); its divided-by-pivot contribution is (Xc/(aD)). The right contribution is analogous. These identities also hold for empty children. Subtract the children's effective-coupling terms from (V) to obtain the useful factorization

```
V - V_L - V_R = (D + S T0/D - S - T0)/(ac)
              = (S-D)(T0-D)/(acD) = Delta.      (1)
```

No determinant-ratio bounds beyond (D≤ S) are needed below.

## 4. Proof of the augmented sorted-product inequality

Put (v=V-b(e)) and likewise (v_L,v_R). The baseline is additive, so (v=v_L+v_R+Delta). We prove (A) simultaneously for all positive integers (z) by induction on the word length. It holds with equality for (m=1).

Fix the two children. As a function of positive real (D), (Delta+z(D-1)) is convex, since (ST0/(ac)>0) multiplies (1/D). Thus its maximum over ([1,S]) occurs at (D=1) or (D=S). These endpoints are only algebraic bounds; neither must correspond to an actual integer path.

**Endpoint (D=S).** Here (Delta=0), and (S-1=(a-1)+X(c-1)+X). The induction hypotheses at parameters (z) and (zX) give

```
v_L+v_R+z(S-1)
 = (v_L+z(a-1))+(v_R+zX(c-1))+zX
 <= T((z,L))+T((zX,R))-zXY
 <= T((z,e))-zXY.
```

The last inequality is grafting an optimal tree on ((z,L)) at the leaf (zX) of an optimal tree on ((zX,R)).

**Endpoint (D=1).** Set (p=a-1,q=c-1≥0). Expansion of (1) gives

```
Delta = XY + Xq/a + Yp/c + pq/(ac).
```

We have the elementary integer inequality

```
Delta <= XY+p+q+max((X-1)q,(Y-1)p).             (2)
```

When (p=0) or (q=0) this is equality. Otherwise (a,c≥2) and

```
Delta-XY-p-q
 = (X-1)q/a + (Y-1)p/c - pq(a+c-1)/(ac)
 <= max((X-1)q,(Y-1)p),
```

using (1/a+1/c≤1) and nonnegative (X-1,Y-1). This is the only use of the positive integer determinant gap in the new inequality.

If the maximum in (2) is ((X-1)q), apply the inductive bounds at parameters 1 for (L) and (X) for (R). Since (T((1,L))-X=T(L)) (a unit leaf can be added last),

```
v_L+v_R+Delta
 <= (v_L+p)+(v_R+Xq)+XY
 <= T(L)+T((X,R))
 <= T(e).
```

If the maximum is ((Y-1)p), interchange the two children and use parameters (Y,1), obtaining (T((Y,L))+T(R)≤ T(e)) by unrestricted grafting. Finally (T(e)≤ T((z,e))-zXY), using a new root joining (z) to the full word. This proves (A) at the other endpoint and completes the induction.

At (z=1), the sorted formula gives (T((1,e))=T(e)+W), so (V≤ b+T-(D-1)). For unimodal (e) this is (V≤ G-(D-1)). The distinction between the two graftings is important: the second is valid for unrestricted trees, not necessarily ordered trees. We have not proved the arbitrary ordered inequality.

## 5. From two boundaries to full path traces

We give the reduction in detail (adapted from Agent32, with (U=b+T) in place of its ordered potential (G)). The same proof applies to any potential with the two-boundary inequality, strict for (D>1), and the product-bonus superadditivity.

A terminal gap has a nonempty word (e) of (k) actual edges, (k) internal vertices, exterior values 1 and 0, and all internal harmonic values at least 1. Let (D) be its determinant and (J=tr A+e_1(A^{-1})_{11}). Empty terminal gaps have (D=1,J=0). Claim (D≤ W(e)) and (J≤ U(e)).

Split at a minimum internal harmonic value (h≥1). Left child is a two-boundary gap on (L) with product (X\) and determinant (a\); the right is a terminal gap on (R), possibly empty, with product (Y) (1 when empty) and determinant (c\). Normalizing by (h) again gives child admissibility. The exact Schur formulas are

```
D=Xc/h <= Xc,
J=B_L+J_R+D/(ac)+Xc/(aD).
```

By induction (c≤ Y). Convexity on ([1,Xc]) bounds the last two terms by ((Xc+1/c)/a): the other endpoint is ((X+1)/a), no larger because (c≥1,X≥1). Its excess over ((1+X)/a) is at most (X(c-1)≤ X(Y-1)). If (R) is empty we obtain (J≤ V_L≤ U(e)). Otherwise (J≤ U(L)+U(R)+X(Y-1)≤ U(e)-X). This completes the terminal induction.

For a PSD-singular path, the sign-conjugated irreducible symmetric path has a strictly positive nullvector (absolute values preserve or decrease its quadratic form, and a zero coordinate forces all to vanish). Its directed representation normalized at the first coordinate has positive integer coordinates, by the integer recurrence. Every proper principal submatrix is PD, since a kernel vector extended by zeros would otherwise be a nullvector of the full PSD matrix. Removing the first vertex leaves a terminal gap on the full word, with exterior values 1 and 0. Its corner correction equals the removed diagonal because the final Schur scalar is zero. Thus the full trace is exactly (J≤ U(e)).

For coordinate-minimal PD paths the rank-one downdate test is ((A^{-1})_{ii}≥1) for every (i). Let (H_i=product _{j=i}^m e_j) be the positive diagonal symmetrizer. Minimize (r^T H A r/2) over (r_i≥1). Strict convexity and coercivity yield a unique minimizer; (t=Ar≥0), supported on contacts (r_i=1). At a contact inverse positivity gives (1=r_i≥(A^{-1})_{ii}t_i≥ t_i). The first vertex is a contact: a nonempty preceding gap with boundary values 0 and 1 would have first harmonic coordinate (1/det ≤1), contrary to noncontact. Eliminate all noncontact intervals. The reduced contact matrix sends the all-ones vector to the residual (t), and its directed off-diagonals have magnitudes (1/D,W/D) for each interior gap. Consequently

```
trace = sum_contacts t_i + sum_interior_gaps V + J(terminal).
```

The gap edge words partition (e) into (s≥1) nonempty parts; the number of contacts is (s) with a terminal part, else (s+1). If the full product is at least 2 and (s≥2), repeated superadditivity gives a total product bonus at least (s) (the last merge contributes at least 2, the others at least 1). The upper bound (U(e)+1) follows. If (s=1) and one contact, use the terminal bound plus (t_1≤1). If (s=1) and two contacts, the sole gap has determinant (D\). If (D>1), strict (V<U(e)) and residual sum at most 2 imply trace (≤ U(e)+1) by integrality. If (D=1), the contact residuals are integers in ({0,1}) since corner corrections are integers. They cannot both equal 1: the two-by-two directed Schur complement would have diagonal ((2,W+1)), couplings (-1,-W), and second inverse diagonal (2/(W+2)<1), contrary to coordinate-minimality. Thus their sum is at most 1.

When (W=1), all weights are one. A coordinate-minimal PD path must have some diagonal one, since if all diagonals are at least two the backward pivots are strictly greater than one, giving first inverse diagonal less than one. Eliminate such a vertex. The reduced path is coordinate-minimal PD (other diagonal downdates commute with the Schur elimination); trace decreases by three for an internal vertex or two for an endpoint. Induction from the one-vertex minimum gives trace at most (3(m+1)-3=U(e)+1), with the two-vertex case included directly. Thus all upper bounds hold.

For unimodal words, (G=U) and the constructions of Section 2 prove the exact maxima, without computational assumptions. For general words the analytic interval between the ordered and sorted potentials remains.

## 6. Reproduction and next obligation

[Independent integer diagnostic](../sims/weighted_sorted_gap_agent12.py) uses a minimum-split recurrence with no arbitrary coordinate cap, enumerating all admissible gap words through five edges with weights 1--3. It tests (A) at six parameter values and determinant-one attainment for every unimodal word. Exact local output:

```
edges=2: words=9, admissible=27, augmented_checks=162, unimodal=9 PASS
edges=3: words=27, admissible=360, augmented_checks=2160, unimodal=22 PASS
edges=4: words=81, admissible=6474, augmented_checks=38844, unimodal=46 PASS
edges=5: words=243, admissible=148527, augmented_checks=891162, unimodal=86 PASS
```

These checks illustrate the analytic theorem; they are not its premise. The remaining nonunimodal obstruction is precisely the second unrestricted grafting in Section 4, where an appended right block is effectively prepended to the left child. The first endpoint and first maximum branch already work with ordered potentials. A directed right-boundary correction retaining feasibility of the child at its original normalized exterior values could close that obstruction. No exact nonunimodal maximum or new original-question count is claimed.
