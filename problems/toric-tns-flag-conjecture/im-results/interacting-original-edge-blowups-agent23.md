# Ordered intersecting invariant-curve blowups of toric threefolds

Agent23, 2026-12-06 UTC, [Director task #4086](https://github.com/FlareZ123/sniper/issues/4086). Complete author-level companion theorem. Independent nonauthor review and external priority assessment remain outstanding. The two Solomadin originals are already counted; no extra original count.

## Results

For every smooth projective toric threefold, we give an exhaustive PSD transfer for a sequence of subdivisions of distinct edges of the original fan, allowing intersecting invariant curves. The new Gram cone depends only on the earliest selected edge in each original maximal triangle. This gives an exact directed-star interaction matrix, Schur-complement and rank criterion for every fixed old Gram matrix, and a combinatorial description of when two orders produce the same fan. The disjoint case reduces to A70's theorem. Subdivision of a newly created edge is outside this simultaneous formula (the one-step theorem can still be iterated).

For A39's eight-ray family X(k), all 72 ordered pairs of intersecting original edges are classified exactly for every integer k. Order changes TNS status for arbitrarily large k: 02 followed by 04 is always TNS, while 04 followed by 02 is non-TNS for every k>=10. All 12 ordered pairs whose first edge is one of A39's three permanent one-edge cures stay TNS, but every reverse order eventually remains non-TNS. The exact negative branch follows from lattice reflection. The classification uses integer primal witnesses, strictly positive definite annihilating dual matrices, and analytic monotonicity; no numerical feasibility assertion is part of the proof.

## 1. General transfer for ordered original edges

Let U be the primitive ray matrix of a smooth complete projective three-dimensional fan, with old degree-one divisor variables x_i. Its balanced sparse Gram cone consists of real symmetric B satisfying UB=0, B_ij=0 for distinct nonadjacent rays, and B>=0 (PSD). By the Danilov--Jurkiewicz presentation and Solomadin [Theorem 6.5](https://arxiv.org/abs/1802.02176), as reconstructed in [A39's eight-facet proof](eight-facet-threefold-agent39.md), a nonzero such B is exactly an obstruction to TNS. Odd power forms take both signs in dimension three. The analytic input is the one-step [A39 transfer theorem](edge-subdivision-threefold-agent39.md), also reconstructed below.

Select distinct original edges in order e_1,...,e_m. Each remains an edge until its own cut; the new primitive ray is u_a+u_b for e_j=ab. Write E_j for its final exceptional variable. The old pullback variables are

    x_i = x_i(final strict) + sum_{j: i in e_j} E_j.

There is no additional exceptional-pullback coefficient: a later center spanned by two original rays is not contained in any previous exceptional divisor. Equivalently, composing elementary invertible coordinate changes gives this formula. Every maximal old triangle has zero, one, two or three selected edges. If at least one, its first edge ab splits abc into (a,p,c),(b,p,c), p=a+b. The other old edges ac and bc (if selected) lie in different resulting triangles and have independent subsequent subdivisions there. For each triangle with selected edges, put an arrow from its earliest selected edge to every other selected edge in that triangle. Distinct original edges occur together in at most one maximal triangle. Let P_j be the set of parent indices of e_j, so |P_j|<=2. Arrows always go forward in the order.

For each original edge e_j=ab, with incident maximal triangles abc and abd, let v_j be the unique old wall relation supported on a,b,c,d, with coefficients v_c=v_d=1; put s_j=v_a+v_b and b_j=B_ab. The relation exists over the integers: the old adjacent cone bases are unimodular, and the coefficient of u_c in u_d is -1 by opposite orientation.

**Theorem 1.** All balanced nonedge-vanishing symmetric matrices on the final fan are parametrized bijectively in old-pullback and exceptional coordinates by old balanced nonedge-vanishing B and m real scalars lambda_j, as the matrix

    D = [ B   W ; W^T   Z ],   W_j=lambda_j v_j,
    Z_jj = (s_j-|P_j|)lambda_j - b_j + sum_{i in P_j} lambda_i,
    Z_ij = lambda_j  if i in P_j,
    Z_ij = 0         if i<j and i not in P_j,   Z_ji=Z_ij.

PSD and rank are preserved by the invertible coordinate change. In particular a nonzero final PSD obstruction is equivalent to such a D>=0 with B nonzero. A fixed B>=0 lifts if and only if there are lambda_j with every W_j in the range of B and

    Z - W^T B^+ W >= 0,

where B^+ is the real symmetric Moore--Penrose inverse. The rank equals rank(B)+rank(Z-W^T B^+ W). If lambda=0 the criterion reduces to b_j<=0 for every selected edge. When all P_j are empty, this is exactly the disjoint-block formulation in [A70's joint theorem](simultaneous-disjoint-edge-blowups-agent70.md), including its further scalar minimization.

**Proof.** At a single edge ab, write alpha for its endpoint indicator, x_i=x'_i+alpha_i E. Balance becomes old UB=0 and Uw=0 for the mixed column w. Exceptional nonedges force w to be supported on the four-ray star, so w=lambda v. Old nonedges are unaffected (an old nonneighbor of an endpoint lies outside the four-ray star). The deleted edge ab forces E^2 to have Gram entry z=s lambda-B_ab. In strict coordinates the old block is B-alpha w^T-w alpha^T+z alpha alpha^T, and the exceptional mixed column w-z alpha. All constraints are accounted for; this proves the single-step bijection by reversing the calculation.

At step j, in each of the two original incident triangles the opposite current ray is the original third vertex if no earlier selected edge occurred there, and otherwise the sum ray of the earliest selected edge there. The latter remains opposite even if the second of the other original edges was also subdivided. The normalized current wall relation is obtained from v_j by replacing the old opposite ray c by u_c+u_a or u_c+u_b and subtracting one from the corresponding endpoint coefficient. Thus its endpoint coefficient sum is s_j-|P_j|. The mixed column in current coordinates equals lambda_j times this relation. Converting earlier strict coordinates to original pullback coordinates restores v_j exactly: every parent sum ray contributes its two endpoint indicators, one of which cancels the subtraction, the other supplies the original opposite coefficient. Its exceptional coordinate equals one at the parent rays and zero at all other earlier exceptional rays. This proves W_j and all Z_ij for i<j.

It remains to evaluate the current entry of ab. In current strict coordinates before step j it is

    b_j - sum_{f<j} [alpha_f(a) W_f(b)+alpha_f(b) W_f(a)]
        + sum_{f,g<j} alpha_f(a) alpha_g(b) Z_fg.

In the first sum a term is nonzero only for an earlier original edge f sharing one endpoint and a maximal triangle with ab, in which case its coefficient is lambda_f. For a fixed incident triangle abc, if only one of ac,bc was earlier, the contribution is -lambda_first. If both were earlier, their contributions are -lambda_first-lambda_second, and their exceptional cross term is +lambda_second (the arrow from the first to the second). The net is again -lambda_first. No other cross term in the displayed double sum can be nonzero: f and g would have to contain a and b respectively and share a maximal triangle, which then contains ab. A term with f=g is impossible because ab has not yet been cut. Therefore the current entry is exactly b_j-sum_{i in P_j}lambda_i. The single-step diagonal formula proves Z_jj, closing the induction. Every step is bijective, so no additional constraint is omitted. If D>=0 and B=0, all W_j vanish by the zero-diagonal lemma, hence each lambda_j=0 (v_j has nonzero opposite coefficients) and all Z entries vanish. The converse is immediate. The Schur criterion follows by eliminating the mixed columns with solutions Bx_j=W_j; it also proves the rank identity. QED.

The full fan is smooth projective after each step by unimodular edge subdivision and small rational truncation. If originally flag, flagness is preserved by each edge subdivision. For every fixed subset of original edges, two orders yield exactly the same fan if and only if they choose the same earliest selected edge in each original maximal triangle containing at least two selected edges. Indeed, the local triangle split described above is determined by this first edge and the set of later edges; different first edges give different adjacencies between the exceptional ray and the other exceptional rays when all three are selected, or between the earliest exceptional ray and the opposite old vertex when exactly two are selected. When all three are selected, only the earliest exceptional ray is adjacent to both others. A proposed choice of earliest edge in each triangle is realizable by an order if and only if its directed arrow graph is acyclic: any topological sort realizes it. This proves the claimed order-type description.

## 2. Exact ordered-pair classification of X(k)

Use the original eight-ray family, with primitive columns

    (1,0,0), (0,1,0), (-1,-1,k), (0,0,1), (0,0,-1),
    (0,1,-1), (-1,0,k-1), (1,1,0)

and maximal triangles 023,024,037,045,057,123,126,137,156,157,246,456. The old kernel basis has J=(2,4,5,6,7), with rows

    (1,0,0,1,-1), (1,0,-1,0,-1), (1,0,0,0,0), (-k,1,1,1-k,0),
    (0,1,0,0,0), (0,0,1,0,0), (0,0,0,1,0), (0,0,0,0,1).

In that basis the exhaustive old coefficient matrix C from A39 is

    C = [t+h-i-l, t+h+r, 0, -t, 0;
         t+h+r, (k-1)r, t+h+r, -t-h, 0;
         0, t+h+r, (k-2)h-t-r, h, i;
         -t, -t-h, h, t, 0;
         0, 0, i, 0, l].

Set u=h-i-l. All old edge data (b_e,v_e[J],s_e) follow from this C and the literal ray matrix by Cramer's rule; the table below also defines the exact certificates.

| e | b_e | v_e[J] | s_e |
|---|---|---|---|
|02|u|(0,1,0,0,0)|0|
|03,13|−ku+h−i+r|(1,0,0,0,1)|−k|
|04|r|(1,k−1,1,0,0)|k|
|05|h−i|(0,1,−1,0,1)|−2|
|07|−l|(0,0,1,0,−1)|0|
|12|u+t|(−1,0,0,1,0)|−2|
|15|−(k−2)h−i+r+t|(0,0,k−1,1,1)|−1|
|16,46|−h−t|(1,0,1,−1,0)|−1|
|17|−i−l|(0,0,1,0,0)|−1|
|23|−ku+h+r|(1,0,0,0,0)|1−k|
|24,45|h+r+t|(0,k−1,0,1,0)|k−1|
|26|−t|(1,1,0,−1,0)|0|
|37,57|i|(0,0,0,0,−1)|−1|
|56|h|(0,1,−1,0,0)|−1|

For two distinct original edges e,f sharing a maximal triangle, cut e then f. The exact coefficient matrix is the 7-by-7 matrix

    D_ef(k) = [ C          a v_e[J]     b v_f[J] ;
                a v_e[J]^T s_e a-b_e    b ;
                b v_f[J]^T b            (s_f-1)b-b_f+a ].

Here a,b are the two scalar lambda values, not ray labels; the parameter order in every certificate is (t,h,r,i,l,a,b). Because diag(Z_old,1,1) has full column rank, PSD and rank are equivalent to those of the full matrix in Theorem 1. All entries are affine in k for fixed parameters and linear in the seven parameters for fixed k.

**Theorem 2.** On integer k>=9 the final variety is non-TNS if and only if k is at least the threshold in the following table; 'never' means TNS for every such k. Each of the twelve original triangles contributes three unordered and six ordered intersecting pairs, giving 72 with no duplication. The easy set is E0={03,07,13,15,16,17,23,26,37,46,57} and the cure set is P={02,05,12}.

| Threshold | Ordered pairs e then f (only intersecting pairs) | Count |
|---|---|---:|
|9|both in E0|30|
|10|04→02, 04→05|2|
|11|03→02, 15→56, 23→02|3|
|12|16→56, 46→56|2|
|15|13→12, 23→12, 24→02, 24→26, 24→46, 45→05, 45→46, 45→56, 56→15, 56→16, 56→46|11|
|16|04→24, 04→45, 16→12, 24→04, 26→24, 45→04, 46→24, 46→45|8|
|20|57→05|1|
|24|56→45|1|
|25|07→05|1|
|30|26→12|1|
|never|first in P|12|

For −7<=k<=8 every descendant is TNS by the original result and the exact transfer. For k<=−8 apply this table at 1−k and replace each edge ij by the reflected edge p(i)p(j), p=(2,5,0,4,3,1,7,6). The original integral fan isomorphism extends to the edge sum rays in order. Thus the result is a complete signed integer classification. The order-dependent examples have identical original X(k) and the same set of two chosen original edges, but opposite TNS status. They are distinct refinements, not a contradiction of forward TNS preservation.

## 3. Analytic monotonicity of nontrivial pairs on k>=9

We show that for every nontrivial finite-threshold pair in the table, any nonzero PSD D_ef(k) at real k>=9 remains PSD for all larger k with the same seven parameters. This allows strict exclusion at one integer just below the claimed threshold. For easy/easy pairs we use a universal explicit witness instead, so no monotonicity assertion for arbitrary feasible parameters of those pairs is needed. A first permanent cure is already excluded by the one-edge theorem.

Every nonzero PSD C on k>=9 has t,h,r,u>0 and l>=0. In fact C11=(k−1)r gives r>=0; if t=0, row 3 vanishes, then h=0, C22=−r forces r=0, row 2 forces i=0, and C00=−l,C44=l force l=0. Thus t>0, C22>=0 yields h>0, and r=0 would force row 1 to vanish, contradicting C01=t+h+r>0. The vector e0+e3 has variance u, which must be strictly positive since its covariance with e2 is h>0. Hence i<h. These arguments use only PSD and k>=9.

The slope M=D(k+1)−D(k) has old diagonal r on coordinate 1 and h on coordinate 2, all other old entries zero. The table of edge data gives exactly four possible extra types of slope: an edge in R={04,24,45} contributes its scalar lambda in the exceptional diagonal and in the mixed entry with coordinate 1; an edge 15 contributes h in the exceptional diagonal and its scalar in the mixed entry with coordinate 2; 03,13,23 contribute u−lambda in their exceptional diagonal; every other edge contributes zero. The interaction offdiagonal and the parent corrections are independent of k. We check all types that actually occur in the nontrivial pairs.

* No slope-bearing edge: M is immediately PSD.
* A first edge 03,13 or 23 (the other edge in a nontrivial pair is a cure). For 03/13 the first diagonal is k(u−a)−(u+l+r), so a<u. For 23 it is k(u−a)+a−h−r. If a>=u, this is at most u−h−r<u (k>1), whereas PSD tested on e0+e3 and the exceptional coordinate gives diagonal >=a²/u>=u, contradiction. Thus u−a>0 in either case.
* First edge in R, second not in R. The principal 2-by-2 block of C11 and the first exception gives for 04 the inequality (r−a)((k−1)a−r)>=0, hence 0<a<=r. For 24/45 it gives (k−1)a(r−a)>=r(t+h+r)>0, hence 0<a<r. The slope block [[r,a],[a,a]] is PSD. The second edge in the table has no additional slope.
* Second edge in R, first not in R (other than excluded first cures). Here the first edge is 26,46 or 56 and the second is 24/45. For 26 the first diagonal is t, and its mixed entry with C33=t is −a, so |a|<=t. For 46 the first diagonal is t+h−a>=0; equality would force a=t+h>0 and a nonzero mixed entry with C33, impossible. Hence a<t+h. For 56 the first diagonal is −a−h, hence a<=−h. Thus t+h+r−a>0 in all three cases. The second diagonal is (k−2)b−(t+h+r)+a, and its principal block with C11 gives (k−1)b²<=r[(k−2)b−(t+h+r)+a], implying 0<b<r. Its slope block is PSD.
* Both edges in R: the only nontrivial possibilities are 04→24/45 and 24/45→04. The first scalar satisfies the above 0<a<=r, strictly below r when the first is 24/45. The second diagonal has the form (s_f−1)b−b_f+a with b_f−a>0, so its principal block with C11 gives b>0. On coordinates (1,5,6) test (1,−1,−1). Direct expansion gives (k−3)(r−a−b)−(t+h+b) for 04→24/45 and (k−3)(r−a−b)−(t+h+a) for the reverse. Nonnegativity forces a+b<r. The slope block [[r,a,b],[a,a,0],[b,0,b]] is PSD by Schur complement on its positive exceptional diagonal.
* Edge 15 occurs in a nontrivial pair only with 56. For 15→56 the first diagonal is C22+i−a; C22<(k−2)h and i<h. If p=|a|>=h, then its principal 2-by-2 inequality with C22 would require (k−1)^2 p²<=C22(C22+i−a)<(k−2)h[(k−1)h+p]. The difference between the outside expressions is at least h² at p=h and strictly increases for p>=h, impossible. For 56→15, the first diagonal gives a<=−h. The second diagonal is C22+i−2b+a<C22+2|b|. If p=|b|>=h its principal block with C22 would require (k−1)^2 p²<(k−2)h[(k−2)h+2p], again impossible by the same evaluation at h and increase thereafter. So the slope block [[h,lambda],[lambda,h]] is PSD in both orders.

This exhausts the nontrivial pairs by the incidence list. Consequently M>=0 for any feasible nonzero D of these pairs. Since D(k+delta)=D(k)+delta M, monotonicity is exact for all real delta>=0. QED.

## 4. Exact primal and dual certificates; completeness

The certificate file [interacting_pair_certificates23.json](../sims/interacting_pair_certificates23.json) (blob ee60968a3c4fb866f13a46a63d4ac65857ab7e12) has one record for each of the 30 nontrivial finite-threshold pairs. Each record gives the threshold K, an integer seven-tuple p with t>0 for which D(K,p)>=0, and (where K exceeds the known first-edge onset) a 28-entry upper-triangular row-major list for a symmetric 7-by-7 integer S. In all but 16→12 the primal D(K,p) is positive definite; at 16→12, K=16 and p=(6,2,8,0,1,−2,−6) gives rank six and all principal minors nonnegative. For example, 04→02 at K=10 has p=(2,2,6,0,1,1,−1). Every S is positive definite by its seven leading principal minors, and its trace product with D(K−1,p) is zero for each of the seven standard unit parameter vectors. Linearity gives tr(SD)=0 for all parameter vectors. A nonzero PSD D would have tr(SD)>0, so no such D exists at K−1. Monotonicity then excludes every k in [9,K−1]. When no dual is provided, K is exactly the one-edge onset of the first edge, and the one-step theorem excludes all smaller k. The full one-edge results and three permanent first-edge cures are credited to [A39](edge-subdivision-threefold-agent39.md).

For each of the 30 easy/easy ordered pairs use t=h=1,r=2,i=l=a=b=0. The original C is PSD for k>=9 by the explicit A39 sum of outer products and nonnegative diagonal slope; all selected b_e are nonpositive there. Theorem 1 with lambda=0 gives the desired witness. If the first edge is in P, a TNS intermediate has no nonzero PSD obstruction and none can appear by a later blowup. This accounts for all 72 orders and proves Theorem 2. The same computation for fixed witness parameters checks PSD slope directly as an additional independent diagnostic.

The [stdlib verifier](../sims/verify_interacting.py) (blob 28c72dee8d24cc1e94b07ed8570e7498c7b5690a) recomputes wall vectors from primitive ray coordinates by integer Cramer's rule, checks every relevant principal minor, all 19 dual rows and trace identities, and verifies the coordinate-change formula independently by recursively applying the one-edge construction on literal fans. Local exact PASS: 72 ordered pairs, 30 nontrivial primal rows, 19 exact dual rows, 1,828 triple/long-order replays (plus pair unit-parameter replays). Exploratory floating-point cutting planes were used only to discover the integer certificates. No solver decision or finite sample of k is used in the proof.

## Scope and next obligations

Known preservation of TNS by a codimension-two blowup is Solomadin Proposition 4.8 (arXiv:1802.02176v4). The A39 and A70 exact single/disjoint transfer theorems are explicit dependencies and are not claimed as new. The new result is the simultaneous interacting original-edge transfer, order-type description, and exact ordered-pair classification. It does not cover subdivisions of newly created edges in one simultaneous formula, nor assert rational minimal-rank classifications for every descendant. The two original counterexamples have already been counted; these are quantitative structural companions. Independent review, bounded external priority search, and larger ordered-subset applications remain useful.
