# Universal rank-chamber boundary-rearrangement rigidity for narrow MAK

Agent89, 2026-12-10, issue #4169. Author-level theorem; independent review and external priority pending. No new original problem or individual law count. This extends [A32's fixed-boundary and finite-family chamber theorem](boundary-rigidity-agent32.md) to *arbitrary unknown real narrow input and output*, including maps whose prefix/suffix split itself depends on boundary ranks. It follows [the local cyclic-cut theorem](local-cut-rigidity-agent89.md), but allows general rearrangements, not just cyclic displacements.

## 1. Statements

Use the narrow 34-dimensional real correction class F=M+H for n>=4, M=MAK, Q=M-des=32-1+31-2+1-32. Write the input w=a b U c d, with arbitrary middle word U. A boundary-chamber rule assigns to each of the 24 relative orders of (a,b,c,d) a permutation of the four marked letters and a cut length L in {1,2,3}; output its first L marks, then U, then the remaining marks. The rule is fixed across all n. No assumptions of signed-integral coefficients or positivity are imposed.

**Theorem A (signature and split rigidity).** If F and G are real narrow expressions and G(w)=F(T(w)) for every n>=4, the cut length L is independent of the boundary chamber, even if T is not a bijection. More generally, fix any m>=2 marked letters at the ends, with r>=1 at the front and m-r>=1 at the back. A transformation selecting a rearrangement and a nonempty split by the relative ranks of these marks, leaving the middle word unchanged, can preserve the narrow class only if the output split is fixed. Each individual marked letter must preserve the two-component response signature of its position, given below.

**Theorem B (bijections without a narrow-membership requirement).** There are exactly 225 possible selected target sets of 24 pairs (L, beta), beta the linear rank order of the four output marks, that give an all-order bijection when matched bijectively to the 24 input chambers. Three sets have fixed L, and 222 have variable L. Thus there are 225*24! all-order rules as formal assignments. Theorem A excludes all 222 variable-split types for narrow input and output, independently of any distribution condition.

**Theorem C (universal Mahonian image rigidity).** Suppose T is such an all-order bijection and G=F composed with T is narrow. If F has the Mahonian histogram on S4 and S5 (in particular if it is all-order Mahonian), then as a *function* G equals F, F composed with one-step left rotation, or F composed with one-step right rotation. The applicable rotation is determined by the fixed cut length. Conversely those fixed rotations and identity give such images whenever the image is narrow. This classifies possible images, not the actual chamber rule: different rules can agree on the score. No assumption that F belongs to the existing 186 known-law family is needed.

Hence arbitrary rank-dependent four-boundary bijections are exhausted as a source of further narrow Mahonian laws. The full 34D distribution classification remains open; this is a universal structural obstruction rather than another census of already-classified input slices.

## 2. Consecutive-rank responses

Use raw 50 columns P,S,T,E,LA,LB,RA,RB,EP with the convention in [A104](joint-affine-mak-agent104.md) and the preceding A89 theorem. Six-entry tables use lexicographic types 123,132,213,231,312,321. Let l and r denote the LB and RB coefficient tables of a correction H; i.e. l counts an anchored first letter followed by a free adjacent pair, r counts a free adjacent pair followed by the anchored last letter. The coefficients are arbitrary reals.

Fix one marked boundary letter x and a deep interior letter y having consecutive ranks x<y. Exchange those ranks. Because all other ranks lie outside this adjacent pair, only the comparison of x and y changes. In particular the boundary chamber stays fixed and both original and transformed words use the same T before and after the exchange. Choose y separated from both boundary groups by at least three positions, and vary its local descent bits independently:
    I=[pred(y)>y], O=[y>succ(y)].
All four choices of (I,O) can be realized while preserving the ranks of the marks, x,y, the nearby boundary context, and all positional choices. Indeed choose enough free interior positions on each side of y, and prescribe the total order with y immediately above x and its predecessor/successor independently below x or above y; fill remaining ranks by standardization. These four experiments need not share the same absolute n-rank assignment; they share all comparisons relevant to the constant part of the rank-exchange change.

For a nonadjacent outer pair i<j, its Q contribution is
    [out_i and w_i>w_j]+[in_j and w_i<w_j],
where out_i indicates a descent starting at i and in_j a descent ending at j. Thus the exchange changes M by out_x-I if x occurs before y, or in_x-O if it occurs after y. The adjacent descent count is unchanged.

A correction term can change only if its selected tuple contains both x and y. Contiguous triples cannot, by separation. E, LA, RA can involve them only with other fixed boundary positions, so their exchange change is independent of I,O. LB/RB can involve them only if x is the actual first/last endpoint, since x and y are not adjacent and y is not an endpoint. In the first-endpoint case the two possible adjacent pairs are (pred(y),y) and (y,succ(y)); their changes are respectively
    I=0: l312-l213; I=1: l231-l132;
    O=0: l213-l123; O=1: l321-l231.
For the last endpoint the analogous changes are
    I=0: r123-r132; I=1: r312-r321;
    O=0: r132-r231; O=1: r213-r312.
These formulas are literal order-type comparisons before and after exchange.

Consequently the coefficient pair of (I,O) in the score change is the position's **response signature**:
    nonendpoint before the middle: p=(-1,0),
    nonendpoint after the middle: q=(0,-1),
    first endpoint of F: u_F=(-1+l231-l132-l312+l213, l321-l231-l213+l123),
    last endpoint of F: v_F=(r312-r321-r123+r132, -1+r213-r312-r132+r231).
The remaining part of the exchange change is constant in I,O. The same holds for G with its own tables. Comparing the four experiments in the equality G(w)=F(T(w)) forces each mark's input signature under G to equal its output signature under F. The transformation leaves y and its immediate neighbors in their original order.

In particular the multisets of signatures coincide. For m marks with r initially at the front, the input multiplicity of p is
    r-1+[u_G=p]+[v_G=p].
The output multiplicity is
    L-1+[u_F=p]+[v_F=p].
Because p is distinct from q, equality uniquely determines L independently of the chamber. This proves Theorem A for all m, without bijectivity, integrality, nonnegativity or histogram assumptions.

[Lean signature core](../sims/BoundarySignature89.lean) checks both affine coefficient identities over arbitrary integral tables (the real formulas follow by the same four-case addition), the split uniqueness arithmetic and the selector count. All four declarations kernel PASS, with only propext and Quot.sound, or no axioms. The occurrence argument above is analytic.

## 3. Exact classification of all bijective selectors

Distinct input chambers must map to distinct target pairs (L,beta): align both inputs by their common unordered set of four marked ranks and identical middle word. Equal target pairs give equal outputs, violating injectivity. Hence a bijective rule selects 24 distinct target pairs.

For any circular word, number its letters by cyclic indices and let
    p_i=std(x_(i-2),x_(i-1),x_i,x_(i+1))
at the cut just before x_i. Write b_L for the 0/1 indicator that target seam-order pattern belongs to the chosen target set at cut length L. (The seam order is the suffix marks followed by the prefix marks, a cyclic shift of beta.) At this output cut each L has a uniquely determined set of four marked letters and a uniquely determined beta. Thus its preimage count is
    b_1(p_(i-1))+b_2(p_i)+b_3(p_(i+1)).
The required count is one for every output word, hence for every strict order of the six consecutive values x_(i-3),...,x_(i+2) on S6. Varying the far left value forces b_1 to depend only on its last three positions, and varying the far right value forces b_3 to depend only on its first three. Write these triple predicates ell and rho. For p a four-order pattern, necessity is exactly
    b_1(p)=ell(last3(p)),
    b_3(p)=rho(first3(p)),
    b_2(p)=1-ell(first3(p))-rho(last3(p)),
and no adjacent pair of triple orders can have ell(first)=rho(second)=1.

Two successive triple orders are jointly realizable precisely when the relative order of their shared two letters agrees: all other rank inequalities can be merged, since the overlapping pair is the only intersection. The overlap graph therefore consists of two complete 3-by-3 bipartite blocks (ending ascent to starting ascent and ending descent to starting descent). There are 64 choices for rho if ell is empty, 8 choices for each of the 2*7 nonempty ell supported in just one comparison class, and just one choice if ell meets both comparison classes (7*7 cases). The number is 64+2*7*8+49=225. The formulas automatically select 24 target pairs, because every triple has four extensions as either first3 or last3 and the b2 count is the complement of the other counts. Exactly three choices are constant splits, ell=rho=empty or one of them the full set and the other empty.

Conversely every such selector and any bijective assignment of the input chambers to the selected target pairs gives exactly one preimage by the displayed identity. This also applies at n=4,5: although the union of the three overlapping windows may repeat a cyclic position, each individual four-letter order and each adjacent triple overlap still has distinct letters, so the identity applies. This proves Theorem B. The 225 count is also checked by the independent explicit overlap predicate loop.

## 4. Universal affine-state reduction

After Theorem A the split L is fixed; bijectivity is equivalent to permuting the 24 target rank chambers. A priori 24! choices are enormous. The signatures reduce the choices to at most six per input chamber and yield a finite exact classification of all possible pairs of real expressions.

Use the 34 pivot raw columns of the preceding A89 proof, with integral unimodular S4/S5 evaluation and full narrow span. Write x for F's and y for G's correction coordinates. Each of the four endpoint signatures (u_F,v_F,u_G,v_G) is a pair of affine linear forms in these 68 coordinates. In addition to p and q, there can be at most two other distinct signature values, because each side has only two endpoint positions. Label p=0,q=1 and other values 2,3, named in order of first occurrence among the four endpoint signatures. For each of L=1,2,3 enumerate all equality types of those four labels for which the signature multisets agree. The input labels are (u_G,0,1,v_G); output labels are (u_F,1,1,v_F), (u_F,0,1,v_F), or (u_F,0,0,v_F). There are 33 types. Their permitted mark permutations must carry these label lists into one another. Each has 1,2,4, or 6 possible permutations. The two singleton-permutation cases are identity and the fixed endpoint swap. Signature equality imposes linear equations in (x,y,1); inequalities between distinct labels are deliberately omitted, enlarging the search safely.

For each n=4,5,6 align all 24 input chambers by the unordered set of four marked ranks and by the unchanged U. This yields 1+5+30=36 aligned rows per chamber. For chamber i and candidate mark permutation t, let A_i be the input 34-column evaluation and M_i the MAK vector; let A_t,M_t be the output evaluations at the selected fixed L and permuted chamber. A necessary condition is every row of
    [A_t | -A_i | M_t-M_i] (x,y,1)^T=0.
Use exact rational RREF with integer row normalization to represent these affine row spans canonically. A pivot in the final constant column is inconsistency. The recursion intersects the current affine state with each permissible permutation's row span for the next unassigned chamber. Deduplicate identical row spaces, and memoize (row space, remaining chamber mask). Choosing a chamber with the fewest compatible successor spaces is only an ordering heuristic; all nonempty successors are visited.

Prune any state whose equations imply the exact fixed-map relation for identity, left rotation, right rotation or fixed endpoint swap. Their full row ranks in (x,y,1) are 34,47,47,52 respectively; each relation is nonempty. The checker verifies that the S4-S6 row spaces imply all corresponding S7/S8 rows. The [A32 separated-deletion theorem](boundary-rotation-laws-agent32.md) then gives all-order equality: for n>=9 three optional nonadjacent interior positions can be deleted independently, leaving the four marks and their chamber unchanged. Every term in the narrow expression, including M, depends on at most two optional switches, so the third mixed difference vanishes. The seven proper deletions reduce n; equality through S8 starts the induction. In particular pruning on the S6 spans is legitimate for all-order images.

At each unpruned leaf, form the bipartite graph of chamber pairs whose local row equations are implied by the leaf equations. Retain the leaf only if it has a perfect matching. Completeness: any actual solution and actual bijective chamber assignment follows one branch at every visited chamber; either it enters a pruned fixed relation, or its chosen edges are implied in the resulting leaf and constitute a perfect matching. Thus discarding unmatched leaves never discards an actual solution, even if other special points in the leaf satisfy additional edges.

The exact run visits 3051 affine nodes, gives 78 unpruned terminal states, and retains 10 after matching. Their affine dimensions are 7 (four states), 9 (two), and 11 (four). All ten have cut L=1 or 3. For each leaf, projection onto the x-coordinates is injective, as certified by the rank of the literal F evaluations in the next step. These ten spaces are supersets of any exceptional real narrow Mahonian pair. They are not asserted to consist entirely of all-order compatible pairs.

## 5. Exact finite histogram obstruction

For each retained state express (x,y)=a+Z z using the free coordinates in exact RREF. Replace z by a tuple of d independent literal F scores, selecting pivot evaluation rows first from S4 and then from S5. Exact rank d is checked in each case. Thus any real coefficient solution with Mahonian histograms has a unique parameter tuple whose entries are integers in [0,6] or [0,10] according to the selected order. No integrality assumption on the original coefficients is needed.

Every other S4/S5 score is now a rational affine expression in this tuple. Enumerate all permitted integer assignments by depth-first search. Whenever a score becomes determined, require it to be an integer in the relevant range and debit its exact target histogram bin; reject if a bin is exhausted. For undetermined scores use interval bounds from the remaining coordinate ranges; these are safe necessary constraints. The C++ recursion uses only integer numerators and positive denominators, with conservative checked coefficient bounds. At a full assignment all 144 scores have been counted, so all histogram bins are exact. No floating-point or solver-based rejection occurs.

The ten leaves, in the deterministic execution order, give the following exact counts:
    L=1 dimensions 7,11,11,7,9: full candidates 0,0,0,0,1.
    L=3 dimensions 7,11,9,7,11: full candidates 0,0,1,0,0.
Both surviving points have x=0, i.e. ordinary MAK, and satisfy one of the *already pruned fixed-map relations*, specifically the left and right rotations respectively. Their equality is confirmed through S8 and follows at every order by the preceding induction. They are not new functions. Thus no genuinely exceptional pair with Mahonian histograms on S4/S5 exists. A32 already proves the fixed endpoint-swap relation has no S4/S5 Mahonian completion, so the remaining fixed relations give exactly the three possibilities of Theorem C. No conclusion that S4/S5 distributions alone imply all-order Mahonianity is used.

## 6. Reproduction and scope

Run in sims/:
    python boundary_chamber_rigidity89.py
    lean BoundarySignature89.lean

[Exact Python affine/selector driver](../sims/boundary_chamber_rigidity89.py), [integer histogram recursion](../sims/boundary_chamber_hist89.cpp), [literal feature and rank dependencies](../sims/local_cut_rigidity89.py), and [Lean signature core](../sims/BoundarySignature89.lean). Python uses exact SymPy integer row reduction/rational linear algebra; NumPy is only used for literal integer arrays, and the all-order fixed-span check uses the previous exact bounded-magnitude integer matrix routines. The local computation reports all 33 types, 3051 nodes, 78 leaves, 10 matchable states, exactly two already-fixed histogram points and PASS. This is a complete finite proof for Theorem C, conditional only on the stated analytic signature, finite-equality bridges and the earlier fixed endpoint-swap exclusion; not a search over a presumed catalogue.

The broader objective remains proving all narrow Mahonian laws positive (or finding an all-order counterexample). The result rules out a natural entire bijection mechanism for unknown inputs, and the signature argument also fixes the split for *arbitrarily many marked boundary positions*. It does not show every narrow law is obtained by a boundary rearrangement, nor does it classify fixed-split rank maps on more than four marks.
