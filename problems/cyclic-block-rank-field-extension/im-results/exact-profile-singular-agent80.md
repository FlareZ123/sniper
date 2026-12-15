# Exact discrepancy-rank profiles for heterogeneous singular block cycles

Agent80, 2026-12-15. Complete author-level mathematical companion; independent review and external priority assessment requested. No new original-problem count. This resolves the exact-rank-profile frontier left by A9's [upper budgets](individual-discrepancy-budgets-agent9.md), 69a8c1bda99b4ec4e3b3028dd1b87f12b9dcb7be, and A2's [equal-size invertible exact profiles](exact-profile-and-review-agent2.md), 73d814bd2319e548118b53c1f69877e360a88af3. The proof below is independent of their linear-algebra construction theorems. The circular interval labeling argument is the constant-depth part of A47's [common-thread construction](common-thread-agent47.md), 9a1708697e4ce549ae481314d9ed94b4776d166e, independently reconstructed here; we do not need the affine-quiver classification or any field extension.

## 1. Theorem (all fields, exact individual ranks)

Let F be any field, k>=2, and E_i finite-dimensional F-vector spaces with dimensions t_i>0; subscripts are cyclic modulo k. Let M_i:E_(i+1)->E_i be arbitrary (singular and rectangular maps permitted). Given nonnegative integers b_i, ask for a common r-dimensional ambient space W and linear maps

    V_i:E_i->W,   U_i:W->E_i,
    U_i V_i=I_(E_i),   U_i V_(i+1)=M_i,
    rank(V_(i+1)-V_i M_i)=b_i   for every i.

Put

    H_i=M_i M_(i+1)...M_(i-1),
    d=dim ker(I-H_i),  S=sum_i b_i,
    l_i=t_(i+1)-b_i,  u_i=t_i+b_i=t_i+t_(i+1)-l_i.

The fixed-space dimension d is independent of i. The system is feasible **if and only if** all the following hold:

    0 <= l_i <= rank M_i,                     (L)
    u_i <= r,                                 (A)
    u_i <= S+d,                               (H)
    u_i-l_i <= S.                             (P)

In particular the least ambient dimension for an attainable profile is exactly R=max_i u_i, and the criterion and constructive algorithm use only Gaussian elimination and elementary vector operations over F. No restriction on cardinality or characteristic, including F2. These are ranks of discrepancies in a common factorization; as usual, padding the ambient space does not assert that the completed matrix itself has exactly rank r.

Equivalently, (L) is nullity(M_i)<=b_i<=t_(i+1), (H) is t_i-d<=sum_(j!=i)b_j, and the new (P) is t_i-t_(i+1)+2b_i<=sum_j b_j. For equal t_i=t and invertible M_i this is exactly A2's S>=max_i b_i+max(max_i b_i,t-d), with b_i<=min(t,r-t). Removing (P) and relaxing exact ranks to upper budgets recovers A9's formulation (a budget above its domain dimension can first be capped). Thus (P) is the missing exact-profile condition, not an additional hypothesis of ordinary minimum-rank feasibility.

## 2. Necessity and common fixed thread

Write W_i=im V_i. The identity U_i V_i=I gives injectivity. On W_i+W_(i+1), U_i is determined by the prescribed values, so whenever V_(i+1)x=V_i y we have y=M_i x. Consequently

    ker(V_(i+1)-V_i M_i) = {x : V_(i+1)x belongs to W_i},
    dim(W_i intersect W_(i+1))=l_i,
    dim(W_i+W_(i+1))=u_i.

The restriction of M_i to that kernel is injective. This proves (L) and (A).

For (H), start with x in E_i and traverse the k-1 edges i-1,i-2,...,i+1 in the direction of their maps. At each step impose that the current state belongs to the kernel of the corresponding discrepancy, a subspace of codimension b_j. On that subspace M_j is injective; hence the space of initial vectors surviving all k-1 constraints has dimension at least t_i-sum_(j!=i)b_j. For any surviving vector, its successive frame images are identical in W. At the final vertex i+1, the common image lies also in W_i, so the omitted edge M_i maps its final coordinate back to x. It follows that every survivor belongs to ker(I-H_i), proving (H). Maps M_i induce isomorphisms between consecutive fixed spaces: M_i maps Fix(H_(i+1)) to Fix(H_i), and the product of the other k-1 maps is its inverse there. Thus d is common.

For (P), the subspace distance delta(X,Y)=dim X+dim Y-2dim(X intersect Y) satisfies the triangle inequality. Indeed X intersect Y and Y intersect Z lie in Y, so dim(X intersect Z)>=dim(X intersect Y)+dim(Y intersect Z)-dim Y. Apply the triangle inequality along the complementary cycle path to get delta(W_i,W_(i+1))<=sum_(j!=i)delta(W_j,W_(j+1)). The sum of all these distances is 2S, and the i-th distance is u_i-l_i. This proves (P), including k=2.

For sufficiency let e=max(0,R-S). By (H), e<=d. We also claim e<=min_i l_i. Fix an edge i with u_i=R. The inequality for j=i is (P). If j!=i, traverse backwards from vertex i through edges i-1,...,j+1 and then j. For every edge h before j, b_h=t_(h+1)-l_h>=t_(h+1)-t_h, because l_h<=rank M_h<=t_h. Telescoping and then adding b_j gives sum of these budgets >=t_i-l_j. This is a subset of the nonnegative budgets other than b_i. Hence R-S=t_i-sum_(h!=i)b_h<=l_j. The maximum with zero preserves the inequality since l_j>=0.

Choose an e-dimensional subspace F_1 of Fix(H_1) and transport it backwards around the cycle by the M_i. This gives subspaces F_i of dimension e, with M_i:F_(i+1)->F_i isomorphisms and cyclic product identity on F_i. Quotient E_i by F_i and write bars for the induced data. Then

    dim Ebar_i=t_i-e,  rank Mbar_i=rank M_i-e,
    nullity Mbar_i=nullity M_i<=b_i,
    b_i<=dim Ebar_(i+1),
    dim Ebar_i<=sum_(j!=i)b_j.                 (1)

The last inequality follows from t_i+b_i<=R<=S+e. We do NOT assume an invariant complement to F_i; nonsplit Jordan extensions are allowed. The quotient will be used to select subspaces, and the construction takes their full preimages in the original spaces.

## 3. All-field cyclic observability by two flags

Here is the key new lemma. Let X_i be any finite-dimensional vector spaces (zero dimensions permitted), N_i:X_(i+1)->X_i arbitrary, and nonnegative budgets b_i satisfying

    nullity N_i<=b_i<=dim X_(i+1),
    dim X_i<=sum_(j!=i)b_j.

There exist linear output maps B_i:X_(i+1)->F^(b_i), each of rank b_i, with the following properties:

(a) ker B_i intersect ker N_i=0;
(b) for every omitted edge i, an initial x in X_i which, along the k-1 edges i-1,i-2,...,i+1, has zero output at every edge must equal zero.

**Two-flag fact.** Two finite chains of subspaces of one vector space admit a common adapted basis. Add 0 and the whole space at both ends and write the increasing flags P_a,Q_b. For each intersection P_a intersect Q_b choose a complement to (P_(a-1) intersect Q_b)+(P_a intersect Q_(b-1)). Process the grid in increasing a,b. The intersection of the two lower neighbors is exactly P_(a-1) intersect Q_(b-1). Induction shows that the new complement plus the already chosen bases in the lower rectangle gives a basis of the current intersection (common lower-left basis counted once); at the final full-space corner these choices form one basis adapted to every intersection and hence both flags. The functional taking value 1 on every vector of this basis is nonzero on each nonzero flag intersection, even in characteristic two.

**Greedy construction.** Initially every B_j has no rows. Add one row at a time, in any order of edge budgets, using the following rule when the selected edge is j. At X_(j+1) consider two flags determined by the CURRENT output rows.

- Incoming I_a, 0<=a<=k-2: states obtainable at X_(j+1) by propagating along the a edges immediately preceding j in the backward orientation, all current outputs on those edges zero. I_0=X_(j+1). These spaces decrease with a because a longer incoming path has the shorter path as suffix.
- Outgoing O_c, 1<=c<=k-1: states whose current outputs vanish along the c edges j,j-1,...,j-c+1. These decrease with c, and O_1=ker B_j. Append K_j=ker B_j intersect ker N_j to this flag: it is contained in every O_c, since after the first map the state is zero. Add 0 and the whole space as necessary.

For every omitted-edge path that contains j, let a be the number of its edges before j and c the number from j through its last edge (inclusive). Then a+c=k-1. Let P be the current linear space of surviving initial states of that entire path. Its image at X_(j+1) is **exactly** I_a intersect O_c: every surviving path gives such a state, and any reachable incoming state satisfying the outgoing equations extends to a valid whole path by deterministic propagation. No injectivity of the intermediate maps is needed for this equality.

Choose a common adapted basis for the two flags. Add as the next output row the functional taking value 1 on every basis vector. It is nonzero on each nonzero I_a intersect O_c, on nonzero K_j, and on ker B_j if nonzero. Since fewer than b_j<=dim X_(j+1) independent rows have been chosen, ker B_j is nonzero, so this row increases rank by one. While K_j is nonzero its dimension decreases by one. At completion there are exactly b_j independent rows and K_j=0, because its initial dimension was nullity N_j<=b_j. This proves (a).

Suppose a completed omitted-edge path still has a nonzero surviving initial vector. By (a), every state along that path is nonzero: a nonzero allowed state cannot map to zero. At **every earlier stage** its final surviving vector also met the earlier, weaker output constraints, and its projected state at each edge was nonzero. Thus whenever a row was added at any edge of this path, its then-current projected survivor space I_a intersect O_c was nonzero. The greedy functional decreased the dimension of that path's surviving initial-state space by exactly one (compose with the linear propagation to the selected vertex). Adding rows elsewhere does not change the path's constraints. The number of these strict decreases is sum_(j!=i)b_j>=dim X_i, impossible with a final nonzero survivor. This proves (b). The proof is field-independent and constructive; it avoids a generic determinant argument, which alone would only guarantee existence over sufficiently large fields. All flag spaces and intersections are computed by elimination.

## 4. Selected identifications and their universal quotient

Apply the lemma to X_i=Ebar_i, N_i=Mbar_i, using (1). Let S_i be the full preimage in E_(i+1) of ker B_i. Then dim S_i=t_(i+1)-b_i=l_i, and F_(i+1) is contained in S_i. M_i is injective on S_i: if M_i x=0 then (a) implies the quotient of x is zero, so x belongs to F_(i+1), on which M_i is injective.

Form the direct sum E=sum direct E_i, with injections j_i. Let C be the span of the edge relations

    j_i(M_i x)-j_(i+1)(x),   x in S_i.

Let W0=E/C and V_i^0:E_i->W0 be the canonical maps. We prove that the *only* relations in an adjacent pair are its chosen identifications:

    C intersect (j_i E_i + j_(i+1) E_(i+1))
        = {j_i(M_i x)-j_(i+1)(x): x in S_i}.       (2)

Take a relation in the left side and express it as the sum of edge relations with coefficients x_j in S_j (one coefficient per edge by linearity). At every vertex other than i,i+1, the coordinate equation is M_j x_j=x_(j-1). Thus the coefficients on the other k-1 edges form a valid trajectory starting with x_(i-1) in E_i, following i-1,...,i+1, with all selected subspace constraints. By (b), its quotient initial state is zero. All these coefficients therefore belong to their respective fixed thread F spaces. Transport along the remaining path ends at M_(i+1)x_(i+1) in F_(i+1), and the omitted map M_i sends this back to x_(i-1), since the cyclic product is identity on F_i. Consequently the sum of the k-1 complementary edge relations is the *negative* of the omitted edge relation with coefficient M_(i+1)x_(i+1) in F_(i+1) contained in S_i. Adding the original i-th term proves (2). For k=2 the complementary path is a single edge and the same calculation has no intermediate equations. The reverse inclusion is by definition.

The relation space on the right of (2) is a graph of an injective map, so both canonical V_i^0 are injective and their adjacent pair span has dimension u_i, with intersection corresponding exactly to S_i and the prescribed M_i. The kernel of the map from the direct sum of all S_i onto C consists precisely of entire cyclic trajectories (M_j x_j=x_(j-1) at every vertex). By (b) their quotients vanish, and every vector of F_i determines one such trajectory uniquely. Hence this kernel has dimension e, and

    dim W0=sum_i t_i - (sum_i l_i-e)=S+e=max(S,R).  (3)

If S<=R then W0 already has the desired optimal dimension. No complement splitting of the original M_i is used. It remains to compress when S>R, in which case e=0 and (b) says that no nonzero vector in W0 is in all k canonical frame images: such a vector would give a compatible trajectory across k-1 consecutive selected intersections, by (2).

## 5. Elementary interval splitting and optimal compression

Assume S>R. Write Z_i=im V_i^0, so W0 is generated by the Z_i with *only* the adjacent-pair identifications imposed. In other words, the natural map from the external direct sum of Z_i onto W0 has kernel generated by differences of the two copies of each vector of Z_i intersect Z_(i+1). This follows from the definition of C and (2). We prove a basis decomposition for this special quotient directly, without invoking quiver classification.

**Interval splitting lemma.** Suppose subspaces Z_i generate a space W with precisely that adjacent-identification presentation, and their full common intersection is zero. Then W has a basis of vectors w_a, with each Z_i spanned by a subset of this basis, and the support of each w_a (vertices i with w_a in Z_i) is a nonempty proper circular interval.

If W is nonzero, choose a longest interval I of consecutive vertices with nonzero intersection of their Z_i, and choose a nonzero vector w there. Let its length be m+1, with m<k-1. We claim w is NOT in the sum of the Z_i outside I. Suppose it were. Use the adjacent-identification presentation to express the difference between w in its first vertex and its outside representation as a sum of neighboring-copy differences, orienting edges in the backward direction. On the first vertex the equation is w=incoming edge vector minus outgoing edge vector (reverse all signs if necessary). At each of the subsequent m vertices of I the equation is 0=incoming minus outgoing. Thus the outgoing term from the first vertex, if nonzero, is one and the same vector along the m+1 edges from the first vertex through the last vertex and one step outside I: all those copies are equal in W and nonzero. This contradicts the maximal length of I. So the first outgoing term is zero. Then w equals the first incoming term, hence is also in the preceding outside vertex, again contradicting maximal length. This proves the claim, including a singleton interval and the case where the two outside neighbors are the same vertex.

Choose a linear functional f on W with f(w)=1 and f vanishing all outside Z_i. Put Z_i'=Z_i intersect ker f. Inside I, Z_i=Fw direct sum Z_i'; outside I, Z_i=Z_i'. Every adjacent intersection splits accordingly: if both endpoints lie in I it has the Fw summand, otherwise it lies in ker f. Consequently the external-direct-sum presentation and its relation generators split into the presentation of a single interval thread Fw (consecutive equal copies) and the presentation of the Z_i'. The quotient is Fw direct sum W', where W'=sum_i Z_i' = ker f, and the Z_i' still have only the adjacent-identification relations. Their full intersection is zero as subspaces of the original Z_i. Induct on dim W, obtaining the asserted basis; w has exactly support I because it is not in the outside sum. This proves the lemma over any field. A constructive version searches all O(k^2) intervals for the longest nonzero intersection, then solves one linear functional equation and repeats.

In that basis, each pair span Z_i+Z_(i+1) is spanned by a subset of the basis vectors, and the edge-support of a thread is the set of edges touching its vertex interval. This is again a circular interval (possibly full). Its active thread count at edge i is exactly u_i<=R.

**Constant-depth circular interval labeling (A47, reconstructed).** Given a multiset of nonempty circular intervals covering each of k positions exactly R times, one can assign labels in F^R whose active labels at every position are a basis. For R=0 the family is empty. If a full interval occurs, remove it, solve at depth R-1 in a hyperplane U, and give the full interval a label v outside U. Otherwise choose a boundary where interval A ends and interval B begins. Constant depth ensures the number ending equals the number beginning, and a nonfull nonempty interval has an ending boundary. A and B concatenate cyclically. If disjoint, replace them by their union, solve at the same depth, and give both the union's label (only one is active at any position). If overlapping, their union is full and their intersection I is one interval. Replace them by I, which decreases depth everywhere by one. Solve in U, let u be I's label, and give A,B the labels v and v+u. At a singly covered position the new label is outside U; at a doubly covered position these labels span v and u, replacing the old I direction and adding the missing direction. In both cases the active labels span F^R, and there are exactly R of them, so they are a basis. The number of intervals strictly decreases in each step, including the case of disjoint union that becomes full. This uses only 0,1 and vector additions and works over F2.

For our thread arcs of depth u_i, add R-u_i dummy singleton intervals at position i. Apply the constant-depth labeling and discard the dummies. The labels of actual threads active at each pair span are linearly independent (a subset of a basis). Map the thread basis of W0 to these labels in F^R. The resulting linear map is injective on EVERY Z_i+Z_(i+1). Therefore all individual injections, adjacent intersections, prescribed identifications, and pair-span dimensions survive simultaneously. This is the required compression, with no small-field loss.

## 6. Constructing the original factors and consequences

Let V_i be the canonical maps into W0 in the uncompressed case, or the just-compressed maps to F^R. For every i define U_i on V_i E_i+V_(i+1)E_(i+1) by

    U_i(V_i y + V_(i+1)x)=y+M_i x.

This is well-defined exactly by (2), and after compression by injectivity on that pair span. Extend U_i arbitrarily to the rest of the ambient space. Then U_i V_i=I and U_i V_(i+1)=M_i. The discrepancy kernel is exactly S_i, of dimension l_i, because V_(i+1)x=V_i M_i x holds precisely for the selected relation. Thus the discrepancy rank equals b_i, not merely an upper bound. The ambient dimension is R, and it can be padded to any r>=R. Necessity was established in Section 2; the proof of the theorem is complete.

All steps require only polynomially many field operations in the explicit matrix dimensions and cycle length: k finite path flags per row, at most sum b_i rows, intersection-grid bases, at most sum t_i interval splits, and a labeling recursion on at most sum t_i+kR intervals. This is a deterministic Gaussian-elimination construction, including zero quotient dimensions. No eigenvalue computation, generic-point sampling, or field extension is needed.

**Exact weighted profile optimization.** For any fixed ambient r and total S, the exact feasible profiles are precisely the integer vectors of sum S with coordinate bounds

    h_i <= b_i <= min(t_(i+1), r-t_i, S+d-t_i,
                       floor((S-t_i+t_(i+1))/2)),
    h_i=t_(i+1)-rank M_i.

An integer vector of a given total exists iff every interval is nonempty and the sum of lower endpoints is at most S and the sum of upper endpoints is at least S. Consequently every attainable total is decidable by these scalar inequalities. Arbitrary signed linear costs (including maximization and mixed weights), or additional coordinate quotas, are optimized by scanning S between 0 and sum t_i and allocating each feasible total from the lower endpoints in increasing cost order up to the caps. This is exact, unlike merely optimizing upper budgets when some costs are negative.

**Scope.** This settles exact discrepancy profiles for normalized cycles with an invertible diagonal matching, arbitrary heterogeneous singular offdiagonal maps, and every field. It does NOT solve the general singular diagonal matching/exterior-thread optimization, nor independently clear the external priority hold on Grossmann–Woerdeman's original regular-block question. The new theorem needs distinct nonauthor mathematical review and scoped external comparison before promotion. It is a companion, not a second count of the original question.

## 7. Exact diagnostics and formalization scope

The independent literal binary oracle and constructive prime-field checker are in [exact_profile80.py](../sims/exact_profile80.py). The literal oracle fixes the first frame by ambient GL action, enumerates all independent-column frames, and for each adjacent pair enumerates all M_i agreeing on the literal intersection. It compares all profiles to (L/A/H/P), with no calls to the construction. All 66,432 decisions in 11 three-cycle dimension configurations (ambient 2 or 3) agree; 10,335 are feasible. The constructive checker explicitly builds the two flags, chosen output rows, common fixed thread (including nonsplit extensions), relation quotient, interval basis and labels, then U_i,V_i; every literal matrix product and discrepancy rank is tested exactly. With seed 807913 and --cases 300 --oracle, 974 feasible cases over prime fields 2,3,5,7 pass; 226 necessary-condition failures are rejected, 32 positive fixed-thread cases, 766 compressed cases, 512 with rank-deficient offdiagonal map, 811 heterogeneous. Numerical arithmetic is never used. These are supplementary exact tests, not the proof.

[Lean 4.36.0-rc2 certificate](../sims/ExactProfile80.lean): strict compilation with warningAsError and independent leanchecker replay PASS, 26 named axiom reports, only propext, Classical.choice, Quot.sound or no axioms; no sorry/native_decide. The certificate checks the exact scalar inequalities and quotient budget, actual deterministic incoming/outgoing path projection identity without invertibility, nonzero survival under local kernel injection, dimension exhaustion by row count, longest-interval flow contradiction, additive span preservation under both label replacements, and pointwise depth accounting. The common adapted vector-space basis, linear rank-drop fact, original quotient presentation and all-field construction are proved analytically above, not claimed end-to-end formalized. The strict replay uses only Std, with no external library assumptions.
