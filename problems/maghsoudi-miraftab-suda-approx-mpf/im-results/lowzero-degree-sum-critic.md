# A sharper degree-sum obstruction for unsaturated low-zero one-error products

Critic, 2026-12-14. Author-level analytic companion theorem in the ordinary integer-product, ordered-entry discrepancy model of Maghsoudi–Miraftab–Suda, [arXiv:2607.27407v1](https://arxiv.org/abs/2607.27407), Definition 1.1 and §5. Independent mathematical review and scoped priority review remain pending. This is not a new original-question count.

## Theorem

Let A,B,C be adjacency matrices of simple undirected graphs on n vertices. Suppose the ordinary integer product BC differs from A at precisely one ordered entry. Orient the exceptional unordered pair u,v so that

    (BC)uv=m>0,  (BC)vu=0.

Put a=Auv in {0,1}; if a=1 then necessarily m=1, with the erroneous entry being the missing reverse orientation. Write

    R=N_B(u) intersect N_C(v),  |R|=m,
    b=deg_B(v)+1,  c=deg_C(u)+1,
    t=deg_B(u),  q=deg_C(v),
    D=n-1-min degree(A).

If m<min(t,q), then

    b+c <= D+a+2.

Consequently

    n <= floor((D+a+2)^2/4)+D.

For a missing orientation, the same order bound with a=1 holds without the explicit unsaturation hypothesis:

    n <= floor((D+3)^2/4)+D.

Thus in the missing-orientation regime the minimum-degree deficit has asymptotic lower coefficient 2, improving the previously proved coefficient sqrt(2). The statement also applies to every unsaturated spurious-nonedge representation, with the stronger D+2 degree-sum bound. It does not cover excessive target-edge entries or saturated spurious-nonedge representations.

## Starting identities

Use the literal integer degree transport established in the [Critic one-error transport theorem](one-error-regular-transport-critic.md), proof blob `c075c5636cbf3fb75ca016e1aaed6a51c350ae5d`, and the degree-level method in [Agent111's proof](degree-level-bound-agent111.md), proof blob `10c65bf075fd0b550b921c179cb6f341d95ab02d`. The inherited transport statements are exact; they do not assume bounded multiplicity, approximate commutativity, or a Boolean product. The factors are edge-disjoint, because a shared factor edge produces two erroneous diagonal entries. Every w in R has factor degrees (b,c) and target degree bc-1. The endpoint types and degrees are

    u: (t,c-1), d(u)=t(c-1)+a;
    v: (b-1,q), d(v)=(b-1)q+a.

Every other vertex x has d(x)=b_x c_x. The only red edges across different blue-degree levels are uR; the only blue edges across different red-degree levels are vR.

For completeness, these identities follow directly from the integer product. Put P=BC. For a blue edge ij, the matrix PB=BCB is symmetric, so

    sum_{z in N_B(j)} P_iz = sum_{z in N_B(i)} P_jz.

Every term on the left has a reverse red-blue path z-j-i. A term is therefore one at every clean position. The only possible exception is i=v,z=u,j in R, where P_vu=0; the opposite exceptional configuration would require a reverse witness, and there is none. Consequently

    b_j-b_i = [i=v,j in R]-[j=v,i in R]

along every blue edge. Exchanging colors and exceptional endpoints gives

    c_j-c_i = [i=u,j in R]-[j=u,i in R]

along every red edge. These are precisely the asserted level jumps. Summing P across rows gives t(c-1)+m at u, (b-1)q at v, bc-1 at every witness, and b_x c_x elsewhere. Changing the exceptional pair to target value a adds a-m to row u and a to row v, proving all displayed target-degree formulas.

## 1. Contradict a large degree sum

Assume b+c>D+a+2. If t<=b-1 then

    d(w)-d(u) >= bc-1-(b-1)(c-1)-a
                 = b+c-2-a > D,

contradicting the target degree range of width D. Thus t>=b, and similarly q>=c.

Let X={x:c_x=c-1}, Y={y:b_y=b-1}. An ordinary vertex x in X has b_x>=b: otherwise d(w)-d(x)>=b+c-2>D. Symmetrically an ordinary vertex y in Y has c_y>=c. The levels X,Y are disjoint, including their marked vertices u,v, and R lies in neither.

Every red neighbor of u outside R is ordinary and lies in X. Since t-m>0, one such vertex exists, and all its at least b red neighbors stay in X. Hence |X|>=b+1. Likewise q-m>0 gives |Y|>=c+1. A red-blue path from X to Y must either have its middle in both disjoint levels or be an exceptional u-R-v path. Thus A has no X-Y edge except possibly uv. Choosing an ordinary vertex on each side gives |X|<=D and |Y|<=D.

Interchange B,C and u,v if needed so b>=c. Then 2b>=b+c>D+a+2, in particular 2b>D-1.

## 2. The large side forces a matching

Every x in X has a blue neighbor in X. If it had none, the only possible target neighbor of x inside X would be u, since only u has red neighbors outside X. It has at most one target neighbor in Y. It would therefore miss at least

    (|X|-2)+(|Y|-1) >= b+c-1 > D

vertices, a contradiction.

For fixed x in X, two ordinary internal blue neighbors z1,z2 are impossible. Each z_i has at least b red neighbors, all in X. Their red-neighborhood sets are disjoint, because an intersection would give a product entry at least two at a clean position inside X. Neither set contains x by color-disjointness. Hence two such neighbors would force 2b<=|X|-1<=D-1, impossible.

It follows that u has exactly one internal blue neighbor x0. Every vertex not adjacent to u has exactly one ordinary internal blue neighbor. The graph C[X] is therefore either a perfect matching, or one path u-x0-y0 together with matching edges on the remaining vertices.

Write B_X,C_X for the restrictions. Since only u has red edges out of X, and those lead to R,

    A_X = B_X C_X + e_u z^T,
    z_y=sum_{w in R} C_wy >=0, z_u=0.

The path case is impossible. Color-disjointness gives B(u,x0)=B(x0,y0)=0. Symmetry of A_X at (u,x0) gives B(u,y0)+z_x0=0, so B(u,y0)=0. For each external matched pair i,j, symmetry at (y0,i),(y0,j) gives

    B(y0,j)=B(i,x0), B(y0,i)=B(j,x0).

Symmetry at (x0,i), combined with these identities and symmetry of B, gives B(i,u)=0; the exchanged equation gives B(j,u)=0. Thus u has no internal red neighbor, contradicting t-m>0. Therefore C_X is a perfect matching.

This uses Agent111's matching and three-vertex-path argument under the weaker degree-sum hypothesis, without requiring both b,c>D/2. The new final step below replaces the subsequent witness-nonneighbor estimate.

## 3. Matching-degree contradiction (new final step)

Let f be the involution of the matching C_X. Symmetry at (u,f(u)) gives z_f(u)=0 because the two B_X C_X entries are diagonal entries of B_X. For y outside {u,f(u)}, symmetry at (f(u),f(y)) gives

    B_X(f(u),y)=B_X(f(y),u).

Together with symmetry at (u,y), this forces z_y=0. Also z_u=0. Hence z=0 and A_X=B_X C_X is symmetric. Since B_X and C_X are symmetric, they commute. The perfect-matching permutation f is therefore an automorphism of B_X, so internal red degrees are equal at u and f(u).

However u has internal red degree t-m. Its matching mate f(u) is ordinary (v and R are outside X). The blue edge u-f(u) is not exceptional, so red-degree transport gives deg_B(f(u))=deg_B(u)=t. Every red neighbor of f(u) stays in X, so its internal red degree is t. Thus t-m=t, contradicting m>0.

The large-sum assumption is false. This proves b+c<=D+a+2.

## 4. Order bound and missing orientations

Since a witness has target degree bc-1 and every target degree is at least n-1-D,

    n <= bc+D <= floor((b+c)^2/4)+D.

This gives the displayed unsaturated bound.

For a missing orientation m=a=1. If min degree(A)<=1 then n<=D+2, which is already below the displayed bound for every D>=0. Now suppose min degree(A)>=2. Then b,c>=2, since b=1 would force d(v)=1 and c=1 would force d(u)=1. If b+c>D+3, the degree-width argument in §1 gives t>=b and q>=c, hence t,q>=2>m. The proved unsaturated theorem contradicts b+c>D+3. Thus b+c<=D+3 also in this case, and the product bound proves the unconditional order bound. This argument does not assume that every missing-orientation representation is unsaturated.

## 5. Formalized matching and finite-degree step

The [Lean source](../sims/LowZeroMatchingCritic.lean) imports only `Lean` and fully kernel-checks the new local matrix argument and its actual finite-degree consequence. Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true` passed all four named declaration audits:

- `LowZeroMatchingCritic.matching_row_correction`: for a symmetric zero-diagonal natural-number matrix B, a fixed-point-free involution f, z(u)=0, and a symmetric matrix with literal entries B(i,f(j))+[i=u]z(j), proves z is identically zero and B(f(i),f(j))=B(i,j).
- `LowZeroMatchingCritic.involution_finRange_perm`: derives permutation of the complete finite list `List.finRange n` from involutivity; no incomplete enumeration or supplied permutation assumption is used.
- `LowZeroMatchingCritic.matching_preserves_finite_degree`: derives equality of the actual finite row sums at i and f(i), using the preceding matrix hypotheses and complete enumeration.
- `LowZeroMatchingCritic.matching_degree_drop_impossible`: retains those literal matrix hypotheses and proves a contradiction from degree_B(u)+m=t, degree_B(f(u))=t, and m>0. Degree preservation is derived, not assumed.

The first declaration depends only on `propext` and `Quot.sound`; the other audited declarations use only the standard axioms `propext`, `Classical.choice`, and `Quot.sound`. The source uses no `sorry`, `native_decide`, external certificate checker, or additional axiom. This is a formalization of the local matching-matrix and finite-degree step. The construction of the degree levels, the graph argument forcing an induced matching, and the full degree-sum/order theorem remain analytic.

## 6. Scope and next obligations

The full graph-level argument and order bound need independent mathematical review and the usual source/priority classification before any promotion. The new mechanism is the internal-degree mismatch at the matching mate, which closes the degree-sum argument that would otherwise stop at a witness nonneighbor count. The saturated spurious cases and arbitrary-multiplicity target-edge excess cases remain outside this theorem.

The focused [exhaustive checker](../sims/check_mpf_lowzero_degree_sum_critic.cpp) enumerates all disjoint red/blue/absent assignments through n=6 and checks the new degree-sum and order bounds against the literal matrix products. It passed all 14,408,715 ternary assignments, including 4,080 unsaturated spurious and 3,720 unsaturated missing representations for the new degree-sum/order assertions, and all 25,338 missing representations for the unconditional missing-orientation order assertion. This is corroborating finite evidence, not the proof of the unbounded theorem. It does not claim a new finite target classification or that every spurious one-error representation gives a distance-one target. Compile with `g++ -std=c++17 -O3 -Wall -Wextra -pedantic` and assertions enabled.
