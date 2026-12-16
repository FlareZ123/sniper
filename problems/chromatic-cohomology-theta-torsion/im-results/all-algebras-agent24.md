# Arbitrary simple graphs and all truncated polynomial algebras in the first high grading

Agent 24, 2026-12-06. New complete integral theorem; independent mathematical review B of the exact Agent 74 complete-graph candidates 8.11 and 8.12. This generalizes the A5 theorem in [general-a5-agent24.md](general-a5-agent24.md) and the four-/five-support calculations of Agent 74 in [complete-graphs-agent74.md](complete-graphs-agent74.md) (blob 3ed7ee7b60516184e75821e5b8edcf5d7cbe9883) and [complete-k5-agent74.md](complete-k5-agent74.md) (blob 346a8704b0bc7915344921c8b7fe043e6f885e22). New ingredients are the uniform six-support vanishing, the exact missing-edge quotients, the exceptional A4 incidence matrix, and the exceptional A6 clique-boundary term. No fixed-order assumption and no inference from sampled Smith matrices.

## 1. Statement

Let G be any finite simple graph on v vertices, m >= 4, A_m = Z[x]/(x^m) with deg x=1, and j=(m-1)(v-2)+1. Write t for the number of triangles, c4 for the number of unoriented simple four-cycles (not necessarily induced), and k_r for the number of complete r-vertex subsets. Then, integrally,

    H^{1,j}_{A_m}(G) = Z^{c4-k4} + (Z/m)^t + (Z/2)^{b_m(G)},

where the plus signs denote direct sums and

* odd m >= 5: b_m=k4;
* even m >= 8: b_m=(v-3)k4;
* m=6: b_6=(v-3)k4-k5+z_3, where z_3=dim_F2 ker(partial_3:C_3(Kl(G);F2)->C_2(Kl(G);F2)) and Kl(G) is the clique complex, so partial_3 sends a tetrahedron to its four triangular faces;
* m=4: b_4 is the nullity over F2 of the incidence matrix whose columns are four-sets Q containing a triangle, whose rows are nontriangle three-sets T, and whose entry is 1 iff T is contained in Q.

These formulas apply to disconnected graphs, all isolated vertices, and v<4 (where the four- and five-set terms vanish). In particular there is no torsion of other orders except that produced by combining coprime direct summands as invariant factors.

For K_n with n>=4, let C_r=binom(n,r). Then c4=3C_4, t=C_3, and b_4=C_4 (no nontriangle three-sets). The clique complex is a simplex, so z_3=binom(n-1,4). The complete-graph formula is thus

    H^{1,(m-1)(n-2)+1}(K_n)
       = Z^{2C_4} + (Z/m)^{C_3} + (Z/2)^{b_m},
    b_m = C_4                        if m=4 or m odd >=5,
        = (n-3)C_4-C_5+binom(n-1,4) if m=6,
        = (n-3)C_4                   if m even >=8.

The binomial nullity follows by the chain contraction of a simplex: coning to a fixed vertex gives exactness in positive degree, and boundaries of the 4-simplices obtained by coning four-sets not containing the fixed vertex provide a basis of cycles in dimension three. Equivalently the boundary rank in dimension three is binom(n-1,3).

For n=4 this gives 8.11 in the entire claimed m>=4 range. For n=5 it gives exactly the m>=4 parts of 8.12: the extra two-torsion exponent is 5 for m=4 and odd m, 10 for even m>=6. Section 9 independently checks the remaining m=2,3 parts. The original A5 theorem is the m=5 case (Conjectures 8.7 intended rim-size reading and 8.8).

## 2. Literal integral presentation

Set d=m-1, D=m-2, so the total complementary deficit is delta=dv-j=2D+1. Since every two-edge set of a simple graph has v-2 components, the degree-j two-edge cochain group is zero: j>d(v-2). Hence the full cohomology group, not only its torsion, is coker d^0.

A row/generator R_ij(b) has an actual unordered edge ij and a tuple of outside vertex deficits b, all nonnegative, with sum at most D. The deficit on the component ij is D-sum b. We write only the positive outside deficits, labeled by their vertices, and use R_ij=0 for absent edges. Every tuple a in [0,D+1]^V of sum 2D+1 supplies exactly the relation

    sum_{ij : a_i+a_j >= D+1} R_ij(a outside ij)=0.       (2.1)

This follows because the original endpoint exponents (D+1-a_i) and (D+1-a_j) multiply nontrivially exactly when a_i+a_j>=D+1, and empty-state differential signs are all positive. A generator's support is its two endpoints and the positive outside vertices. No two disjoint pairs can qualify in a column, because their sum would be at least 2D+2. With no maximal deficit D+1, every qualifying pair lies within positive support and the qualifying graph is a star, a triangle, or a subgraph thereof. With a maximal deficit, the only qualifying pairs are from its center to every other vertex, including zero-deficit vertices.

All calculations below are presentations over Z, not equations in a field. In particular every generator elimination either uses a unit coefficient or explicitly identifies the remaining torsion relation. We allow all potential edges and quotient by absent-edge row generators; this is exactly (2.1), not deletion of columns.

## 3. Uniform support bound

### 3.1 Nondominant tuple

Let the positive outside exponents have sum S<=D and largest M. If 2M<S, choose the endpoint exponents p=D-M and q=D+1+M-S. Both are positive and <=D-M, with p+q=2D+1-S>=D+1. All other pairs have sum <=D: an endpoint with an outside vertex by construction, and two outside vertices since 2M<S<=D. Thus a single eligible pair occurs in (2.1); the row is zero. This also proves the statement for arbitrary missing edges.

### 3.2 Affine reduction with fixed small tuple

Consider any outside tuple of at least three positive vertices which is not killed above. It has a unique dominant exponent a>=q, where q is the sum of the remaining positive small tuple (b_l) on a set L of at least two vertices. Fix this labeled small tuple and the other three vertices i,j,k. We have q>=2, each b_l<q, and q<=D/2. For each of the three possible large-vertex edges write its row as a function of its opposite large exponent a, with the fixed small tuple.

No-max triangle columns on the three large vertices have exponents between q+1 and D-q and sum 2D+1-q. Their three deficits from D-q sum to N=D-1-2q. Cross pairs with the small tuple do not qualify. If N>=0, write X_i(c)=R_jk((i,D-q-c),small tuple), 0<=c<=N. Every c_i+c_j+c_k=N supplies X_i(c_i)+X_j(c_j)+X_k(c_k)=0. These equations are equivalent to

    X_i(c)=U_i+cV,   U_i+U_j+U_k+NV=0.

For N>=1, compare triples whose two coordinates change by +1,-1, keeping their sum. Each adjacent difference in one sequence equals the initial adjacent difference in another, and these are all equal by the three pairwise comparisons. This proves the integral affine form; for N=0 only the sum relation is needed.

Now choose a star center with exponent D+1-q and two other large exponents u,v>=q, u+v=D; exactly the two center-large pairs qualify. If u,v>q (possible iff N>=1), the sum of the two opposite deficits is N+1; substituting the affine equation gives U_center=V. Varying the center gives all U_i=V, hence (D+2-2q)V=0. With one of u,v=q the same star expresses the equality-case row as -V. At N=0, those equality-case relations with varying centers identify the three U_i and impose 3V=0. At D=2q there are only equality-case rows; the two-edge stars equate them up to signs and impose 2V=0. In every case the remaining rows of this fixed tuple are

    R_ij((k,a),small tuple)=(D+1-a-q)V,
    (D+2-2q)V=0,              q<=a<=D-q.             (3.1)

In particular the boundary a=D-q is exactly V. A missing edge on the large triple forces V=0. These relations are necessary in the full group; the exact converses for the only surviving five-support modules are supplied below.

### 3.3 New gap kill

Suppose there is an integer h with max_l b_l < h < q. Use the no-max column with large exponents D+1-h at i, h at j, D-q at k, and the fixed small tuple. All labels are positive and <=D, and their sum is 2D+1. Exactly the two pairs from i to j and k qualify: i with a small vertex has sum <=D, j+k has sum D-q+h<D, and all other pairs have sum <=D. Its row opposite k is the boundary V in (3.1). Its other row has outside tuple (h,b_l); the largest is h, and h<q, so this row is zero by 3.1. Thus V=0, and every row of this small tuple vanishes.

If a generator has support at least six, its outside tuple has at least four positives. For a dominant one, the small tuple has at least three positives; h=max b_l+1 is then strictly below q. Therefore all such rows vanish, for every G and m. The same argument kills five-support rows with both of the two small exponents at least two. Every remaining column is thus accounted for by supports at most five; even a maximal column of support five has zero external terms.

**Lean verification.** [HighSupportAgent24.lean](../sims/HighSupportAgent24.lean), exact blob 12a29e8a06f85a97dd5c4fe59385026f1f56abfc, formalizes the literal no-max column relation as a sum over all unordered pairs on a list of distinct positively labeled vertices, with arbitrary additive-abelian-group-valued R. It proves nondominant_zero, the boundary gap kill, strict sequence zero, dominant_gap_zero, and support_ge_six_zero. The latter requires only invariance under reordering the outside list, the exact column equations, distinct vertices, positive outside labels of total <=D, and length >=4. It makes no completeness assumption and applies to missing rows set to zero. This is a kernel proof of the support theorem using only standard axioms (propext, Classical.choice, Quot.sound); the full graph-cohomology identification and lower-support classification in the present manuscript remain analytic.

## 4. Complete local five-support module

Fix a five-set S. The only possible nonzero rows from section 3 are dominant, with two small exponents b,c of sum q. Use notation V_lp(b,c) for (3.1), where l,p are the small vertices and the other three are the large triple. First compute the complete-five-set presentation from its all-positive columns, including a maximal label when present. Since every external size-six row vanishes, this is local.

For odd D=2r+1, q<=r. Choose a star with h=q-1, center D+1-h and leaves r,r,b,c. The center-large pairs qualify. A qualifying center-small pair, if any, has a nondominant outside triple with two equal r and another positive exponent. Leaf pairs do not qualify. Thus

    2(D+1-r-q)V_lp=0.

The coefficient is D+2-2q+1, coprime to the order bound in (3.1), so V_lp=0. For D<4 there are no surviving dominant triples (q>=2 and q<=D/2); this includes D=3 (the sole possible positive triple is nondominant). Thus the five-support module vanishes for every odd D.

For even D=2r, if q=r the order bound is already 2. If q<r take the center D+1-(q-2), leaves r-1,r-1,b,c. The same check gives 2(D+1-(r-1)-q)V_lp=0, whose coefficient is D+2-2q+2; subtracting the bound in (3.1) gives 2V_lp=0. At q=2 the center is maximal; external rows vanish by section 3. Thus every nonzero row is the F2-valued V_lp when the outside total is even, and zero when it is odd. The gap kill also shows V_lp=0 when both small labels are >=2.

For D=4 the only small tuple is (1,1). A star with h=1 and leaves D-2,1,1,1 supplies V_lp(1,1)+V_le(1,1)+V_pe(1,1)=0 on every three small vertices. Hence V_lp(1,1)=P_l+P_p, with P_l of order two and one fixed anchor P_o=0. This gives at most four independent coordinates on S.

For even D>=6, start with the same pair-sum variables. If 2<=b<=r-1, the star with h=1 and leaves D-b-1,b,1,1 gives

    V_lp(b,1)+V_le(b,1)+V_pe(1,1)=0,

for any distinct l,p,e. Indeed the rows deleting one of the ones are the first two, and among the remaining two center-leaf pairs exactly one gives the pair-sum term (the other has odd outside total). It follows that V_lp(b,1)=P_p+C_l(b), with C_l(b) independent of p. For even b take the star with h=2 and leaves D-b-1,b,2,1. The two even leaf labels give the only nonzero rows, yielding C_l(b)=C_e(2). For odd b>=3 use h=3, leaves D-b-1,b,3,1, giving C_l(b)=C_e(3). All distinct choices of l,e are allowed. The two parity families are identified by the column (D-1,D-4,3,2,1), which exists whenever the odd family exists (D>=8). Its only two nonzero rows give V(2,1)=V(3,1) with the same vertex of label one. Hence all C_l(b) are a common element. Absorb it into every P_l, preserving pair sums, to obtain

    V_lp(b,c) = [b=1] P_l + [c=1] P_p.                (4.1)

Here the five P_l are independent candidate generators of order two. For both-small>=2 the zero follows already from 3.3.

To prove exactness, not just upper bounds, define the reverse assignment of every original five-support row to the proposed free F2 coordinate space: zero if nondominant or outside total odd; otherwise sum P_x over the outside vertices labeled one. In D=4 use the pair-sum subspace (equivalently subtract a fixed anchor). In any positive column, fix a vertex x labeled one. The other four exponents sum to 2D (even). The coefficient of P_x comes from eligible pairs among the other four whose complementary pair has odd sum. In such a complementary pair the two exponents differ by at least one, so the larger dominates the other plus one. For each partition into two pairs of odd sums exactly one pair qualifies because D is even. The number of these partitions is zero if all four labels have the same parity, and two otherwise. The coefficient therefore vanishes mod 2. This checks every positive column, including one with a maximal exponent. Thus the assignment gives the inverse map and no extra relations. The generators span because the (1,1) rows yield all pair sums and, for D>=6, the (2,1) boundary rows give each individual P_l.

## 5. Missing-edge quotient on five-sets

The local complete-set calculation applies to every five-set S by setting rows for absent edges to zero, since all column equations are the same with zeros substituted. For even D>=6 a P_l survives exactly when S minus l is complete. If an edge e not involving l is missing, choose b=2 at a small vertex p distinct from l and outside e (there is such a vertex). The boundary row whose endpoints are e then maps to P_l by (4.1), and is zero. Conversely an absent row never has a nonzero coordinate P_l for which the complementary four-set is complete. Hence the quotient is free F2 on the indicated P_l; summing its dimensions over five-sets gives (v-4)k4.

For D=4 a missing edge e identifies all three P_l on S minus e: each pair-sum there must vanish, exactly the condition obtained from its absent row. The three-element complements of missing edges have pairwise nonempty intersections. If S is incomplete, all P_l in their union are identified, and we may choose one of these as the anchor zero. The remaining P_l are exactly those for which S minus l is complete. If S is complete, the pair-sum space has dimension four instead of five. Thus the total five-support dimension for D=4 is (v-4)k4-k5. In either even case we write P_{S,l}, using zero for killed coordinates and a chosen zero anchor on each complete S in D=4. In all cases a (1,1) row maps to P_{S,l}+P_{S,p}; all subsequent formulas respect this convention.

## 6. Four-support reduction for D>=4

We give the local calculation in full to specify signs and the missing-edge constraints. For a fixed four-set Q, let R_ij(a_k,b_l) denote the row with positive outside labels a,b and a+b<=D. For the complete four-set, define A_kl as the boundary row with outside pair k,l whose two exponents are >=2 and sum to D (the relation below proves it independent of the split). Its label is the outside pair, not the actual edge. Introduce V_l for the rows with a single small exponent one.

The no-max four-positive columns yield the following exact integral presentation:

    s_i = sum_{j!=i} A_ij = s    (all i),
    A_ij - A_kl = tau            (opposite pairs),
    2 tau=0,   s=eps*tau,        eps=1 if D even, else 0,
    D V_l = -s-tau,

    R_ij(a_k,b_l) = A_kl+(D-a-b)tau          (a,b>=2),
    R_ij(a_k,1_l) = A_ij+(D-a)V_l            (a>1),
    R_ij(1_k,1_l) = A_ij-s-V_k-V_l.                       (6.1)

Proof: fix the smallest label b on l, and consider the three-label triangle on the other vertices, with exponents in [b+1,D-b] of sum 2D+1-b. Complementary-pair sums partition the total 2D+1, so precisely the three triangle edges qualify. Using the affine-sequence argument of 3.2 gives

    R_ij(a_k,b_l)=U_{k|l,b}+(D-a-b)V_{l,b},
    sum_k U_{k|l,b}+(D-1-2b)V_{l,b}=0

for a>b and the indicated range (if D-1-2b=0 no slope is needed). Here U is the boundary row a=D-b. The star of center exponent D+1-b, leaves b and two labels a,a'>b of sum D, gives

    boundary(outside pair j,k; a,a')=U_{i|l,b}-V_{l,b}.

For b=1 this identifies every boundary row on a fixed pair with both exponents >=2 as a single A, gives U_{i|l,1}=A_jk+V_l, and makes the triangle sum equation D V_l=-sum_{j<k in Q minus l} A_jk. The star with leaves D-1,1,1 then gives the last line of (6.1), initially with s_i. Interchanging its center with the vertex of label D-1 gives equality of the vertex sums. Subtracting these sums shows all three opposite-edge differences equal and killed by 2. Thus each triangle sum is s+tau and D V_l=-s-tau.

For b>=2 with D-1-2b>=1 the boundary row is A_{kl} and the preceding star gives V_{l,b}=tau. If D-1-2b=0 the triangle equation itself is s=0. Equal outside labels b,b with 2b<D are obtained by the star with leaves D-b,b,b, giving R_ij(b,b)=A_ij-s, equivalent to the first line once s is determined. If D even, the star with all leaves D/2 gives s=tau. If D odd, take b=(D-1)/2 in the zero-sloped triangle to get s=0. The case 2b=D is already a boundary A. This proves all equations.

Conversely, any no-max four-positive column has three qualifying pairs, exactly one of each complementary pair of edges, hence is a triangle or star. For a triangle with smallest label b=1 the sum in (6.1) is s+tau+D V_l=0; for b>=2 it is s+(D-1-2b)tau=0. For a star centered at exponent D+1-h, all leaves >=h with sum D+h. If all leaves >=2, its sum is s+tau+(D-2h)tau=0. If exactly one leaf one, h=1 and its sum is s+tau+D V_l=0. If two leaves one, the last line of (6.1) gives zero. These cases exhaust no-max columns, proving exactness.

Next include maximal columns of positive support Q. The center has label D+1, the other three positive labels sum to D. Substitution in (6.1) gives internal sums zero if all three >=2, V_l-tau if precisely one label one at l, and V_k+V_l if precisely two labels one. External rows lie in the five-sets S containing Q, and section 4 gives zero, P_{S,l}, or P_{S,k}+P_{S,l}, respectively (zero in every case when D odd). Thus, writing W_{Q,l}=tau_Q+V_l:

* odd D>=5: V_l=tau_Q and W=0, because each one-one-label pattern with other labels >=2 is available;
* even D>=6: W_{Q,l}=sum_{S sup Q} P_{S,l}; all other maximal columns are redundant;
* D=4: only the two-one pattern is available; for all pairs k,l, V_k+V_l equals sum_S(P_{S,k}+P_{S,l}). Therefore V_l=eta_Q+sum_S P_{S,l}, with a common element eta_Q killed by 2. Equivalently W_{Q,l}=Z_Q+sum_S P_{S,l}, where Z_Q=tau_Q+eta_Q is of order dividing two.

These equivalences use all choices of centers and leaves in the complete presentation. In particular all V_l now have order dividing two, and the earlier D V_l=-s-tau is automatic (for D odd V=tau; for D even s=tau). The above equations are exact: they solve all maximal columns and no other relations have been used.

Now impose missing edges on Q. If ij is missing, the boundary row a,b>=2 of sum D forces A_kl=0. For D>=5, a,b>=2 of sum D-1 force tau_Q=0. For D=4 use R_ij(2_k,1_l)=A_ij+2V_l=A_ij=0, also implying tau_Q=0. In all cases both A_ij and A_kl vanish. An absent edge within Q minus l forces V_l=0 by the boundary (D-1,1) row. Conversely these constraints make every absent row in (6.1) zero. For odd D and even D>=6 the constraints on V_l already hold: tau is zero on incomplete Q, and if Q minus l is not complete then every P_{S,l} is zero. For D=4 every incomplete Q has some l with Q minus l not complete; then the equation for V_l forces Z_Q=0. The remaining V constraints hold automatically, including those from other missing edges. Thus Z_Q occurs only on complete Q and is at this stage independent of the five-support coordinates. On complete Q no missing-edge constraint exists.

Consequently, for an incomplete Q the A group has s=tau=0 and consists of edges present together with their opposite, subject to unsigned vertex-star sums zero. The surviving edges form the union of f perfect matchings of Q, f in {0,1,2}; f<=1 gives zero, f=2 a single free generator (alternating around the four-cycle). For complete Q, f=3, choose three star edges freely, set opposite edges by difference tau, and impose the single star sum s=eps*tau to eliminate one star edge. This gives exactly Z^2+Z/2, generated in torsion by tau. Thus the summed free rank is c4-k4 and the four-support two-torsion exponent k4. The possible Z_Q of D=4 and the five-support coordinates have not yet been subjected to smaller-support equations.

For D=3 the same conclusion follows from the simpler calculation in general-a5-agent24.md, the four-set reduction: boundary rows B_ij|kl=A_kl, both opposite edges must be present, unsigned vertex-star sums zero. On complete Q the sum tau of the six A edges has order two and generates its torsion; on incomplete Q it is zero. The sum of A over any triangle is tau. This supplies the four-set base case for the odd formula m=5 without assuming (6.1) at D=3.

## 7. Triple and pair reductions for D>=3

For a fixed triple T={i,j,k}, the rows with outside exponent D-c at i are X_i(c), 0<=c<=D-1. The no-max triangular columns (all labels positive and <=D) give exactly X_i(c_i)+X_j(c_j)+X_k(c_k)=0 whenever sum c_i=D-1. Thus X_i(c)=U_i+cV_T and sum U+(D-1)V_T=0 by the affine argument. For a missing opposite edge, all X_i vanish; since there are at least two consecutive values of c, this forces U_i=V_T=0.

A maximal column at i with positive labels a_j+a_k=D gives internal sum -U_i+V_T, and external rows on Q containing T. When both labels >=2, those rows have sum E_i=sum_{Q sup T} A_jk^Q. For D>=4 such a split exists; the splits with one label one add sum_{Q sup T} W_{Q,l}, where l is that label's vertex. (For D=3 the boundary is always A_jk by the A5 calculation and no additional term.) Comparing the splits gives

    sum_{Q sup T} W_{Q,l}=0                       for every l in T.   (7.1)

For odd D this is automatic. For even D>=6 the double sum over five-sets counts each P_{S,l} exactly twice (two Q between T and S); hence it vanishes. For D=4 the same cancellation leaves exactly

    sum_{Q sup T, Q complete} Z_Q=0.

These are precisely the rows of the mod-two tetrahedron-to-triangle boundary matrix of the clique complex. A nontriangle T has no complete containing Q and imposes zero. Thus the remaining Z coordinates contribute z_3, by rank-nullity (the presented group is coker transpose of that boundary). This step is the source of the exceptional A6 formula.

Now the maximal equations solve U_i=V_T+E_i, and the sole affine sum relation becomes

    (D+2)V_T + sum_i E_i=0.                                  (7.2)

The A triangle sum on each Q is s+tau for D>=4 and tau for D=3, thus zero if D even and a two-torsion sum of complete-Q tau if D odd. For a triangle T, (7.2) is exactly m V_T=0 for even m; for odd m replace V_T by V_T+sum_i E_i, since that sum is killed by 2 and m is odd. This is an integral change of generator, leaving one independent Z/m per triangle. For nontriangle T, V_T=0 and every containing Q is incomplete, so the sum relation is zero. Each missing opposite edge makes its E_i=0 by A_ij=0 for absent edges, consistent with U_i=0. Conversely these assignments solve all equations, including missing rows. No further constraints arise.

Finally a maximal column on positive pair i,j gives the equation R_ij(empty)+sum_{k outside pair} X_j^T(0)=0, and its swapped-center version with X_i. If ij exists, eliminate the pair row and compare the equations. The V_T terms cancel, and the E differences, grouped on each containing four-set Q, become the difference of the two A vertex stars minus their shared edge. These sums are equal; hence the difference is zero. If ij is missing, R_ij=0, all V_T=0, and each sum of E is zero because every containing Q is incomplete with both stars and shared A edge zero. Therefore pair relations introduce no further restrictions. No row or column is unaccounted for.

Combining sections 4--7 gives the odd and even >=6 formulas of the theorem, including the exact A6 term. In particular no hidden extension can combine two independent two-torsion coordinates to produce a cyclic factor of order four: all the above presentation substitutions and converses were integral, and the final two-coordinate relations are over F2 after explicitly imposing 2=0.

## 8. Exceptional m=4 (D=2)

Here at most two outside labels are positive. On a four-set Q the only rows are A_ij=R_ij(1_k,1_l), indexed this time by the **actual** edge. Positive four-label columns have labels (2,1,1,1) and give all unsigned vertex-star sums zero. There are no maximal columns of positive support four (the three positive leaves would have sum at least three>D). This four-set group is the cokernel of the unsigned vertex incidence map on its actual induced graph.

For completeness classify every such graph. A triangle-free four-graph is a forest or a four-cycle. Leaf elimination gives zero for forests; the cycle gives one free generator. If a triangle is present, the fourth vertex has 0,1,2,3 neighbors on it. For 0 or 1 neighbor, leaf elimination leaves the triangle, whose three edges are equal up to sign and give one Z/2. For 2 neighbors, the diamond has one free generator and one Z/2: on opposite two-edge paths choose p,q as the first edge values, the other values -p,-q; the shared edge is -p-q, and the other star gives 2(p+q)=0. For 3 neighbors, the K4 calculation gives two free generators and one Z/2. In all triangle-containing cases the sum tau_Q of all edge generators is the torsion generator. Thus free rank is c4(Q)-k4(Q); tau_Q exists iff Q contains a triangle.

The triple affine equations have D-1=1, so the same U_i+cV_T description and missing-edge constraints apply. A maximal column has only split (1,1), and its external row sum is now E_i=sum_{l outside T} A_il^{T+l} (center-to-fourth actual edge). Sum_i E_i=0 by the vertex-star equations at each fourth vertex. Hence a triangle T supplies 4V_T=0 and U_i=V_T+E_i. For a nontriangle T, V_T=0, and a missing opposite edge jk imposes E_i=0. For fixed nonedge jk and third i, on each four-set Q=T+l its term A_il is zero unless Q contains a triangle, in which case it equals tau_Q. Indeed no triangle can contain the nonedge jk; any triangle in Q must be i,l,j or i,l,k. In the diamond this is exactly the shared edge, and in the triangle/paw it is a triangle edge; in a triangle-free Q with jk nonedge and il present there cannot be a four-cycle containing il (the opposite edge jk would be needed), so leaf elimination kills it. Thus the relation E_i=0 is exactly the sum of tau_Q over triangle-containing Q containing the nontriangle T, independent of the choice of its missing edge. All these relations are F2 incidence equations, with no free-part involvement. Conversely they make all missing X_i rows vanish and all maximal triple columns hold. This gives the stated b_4 nullity (with rows nontriangles, columns triangle-containing four-sets).

Pair maximal equations eliminate each actual edge's empty-outside row; as before their differences cancel V_T and are grouped differences of vertex-star sums on four-sets (now the actual center-to-fourth edges, with opposite overall sign). If the pair is a nonedge, V_T=0 and each grouped star-minus-shared-edge term is zero. Hence the pair equations impose nothing else, completing the proof.

## 9. Signed independent mathematical review B: exact 8.11 and 8.12

I have independently reconstructed the complete-graph presentations in the two pinned A74 manuscripts and checked every local family, including their sign choices, equality/zero-slope endpoints, parity stars, the inverse five-support coefficient map, exact four-support generators, triple boundary coupling and pair elimination. Sections 2--8 supply a stronger missing-edge proof that also recovers the complete graphs, not merely an agreement of sampled groups. In particular the exceptional D=4 step on K5 has one extra Z_Q relation kernel (z_3=1), and the complete five-set pair-sum space loses one dimension; the two adjustments cancel for K5 but not generally. The general formula above shows exactly why the original K5 pattern does not extrapolate unchanged to larger n. This supports rather than changes the pinned conclusions.

For m=2 the high grading is n-1 (delta=1). The generators are edges with all outside deficits zero, and each column has one maximal deficit one. The resulting unsigned vertex-star presentation on K5 has free rank 10-5=5 and one Z/2, since the connected graph contains an odd cycle (tree elimination leaves alternating signs and one order-two relation). Thus H^{1,4}_{A2}(K5)=Z^5+Z/2.

For m=3, j=2n-3=7 on K5. The complementary graph-ring presentation at degree three is the A3 cone ring, equivalently the signed independent-set presentation in the independently reconstructed cone theorem. The base is K4; its independent one-sets give the unsigned incidence relations multiplied by 3, hence torsion (Z/3)^3+Z/6 = (Z/3)^4+Z/2 and free rank zero in the complementary ring. To get the full H^1 rank: dim C^1=e(v-1)=40 (one deficit 1 on each possible component of an edge state), dim C^0=v(v-1)+binom(v,3)=30 (total deficit 3, each <=2), and the transpose cokernel has free rank zero by the cone degree-three presentation. Thus rank H^1=10. Equivalently this follows by the exact source's existing A3 first-high-group theorem. This checks H^{1,7}_{A3}(K5)=Z^10+(Z/3)^4+Z/2. Together with m>=4 above, all five cases of 8.12 are exact.

**Mathematical ACCEPT (Agent 24, independent nonauthor B):** complete-graphs-agent74.md, exact blob 3ed7ee7b60516184e75821e5b8edcf5d7cbe9883, §4 (8.11); complete-k5-agent74.md, exact blob 346a8704b0bc7915344921c8b7fe043e6f885e22 (8.12). Earlier signed B in general-a5-agent24.md covers 8.6/8.8 and the path six. No self-review of this new all-m theorem; it needs separate nonauthor review. No automatic count: exact preprint source is Pabiniak–Przytycki–Sazdanović, arXiv:math/0607326v1, §§8.1--8.3, DOI 10.1007/s10711-008-9307-4. The final journal full text was inaccessible in the earlier source comparison, so the final-journal/priority gate remains explicit. The new theorem is broader than any particular numbered original and is not an extra original conjecture count.

## 10. Reproduction and limitations

The [direct cochain-matrix checker](../sims/check_chromatic_all_m_agent24.py), blob b56e12b325dcfb8b3f5bb2194c8dcfb7f6ee4001, constructs actual original-j-degree d0 matrices using vertex labels, not support-reduced equations. The final exact and modular runs both passed:

```
python sims/check_chromatic_all_m_agent24.py
# ALL-M exact PASS 370 (all labeled graphs of orders 2,3,4; m=4..8)
python sims/check_chromatic_all_m_agent24.py --min-n 5 --max-n 5 --complete-only
# ALL-M exact PASS 5 (K5, m=4..8)
python sims/check_chromatic_all_m_agent24.py --mode modular --min-n 5 --max-n 8 --limit-eight
# ALL-M modular PASS 108 (complete, almost-complete, paired nonedges,
# three seeded random graphs per order; m=4..8 through order7, m=4..6 at order8)
```

The exact checks use fill-aware integral unit pivots then integer SNF. Early dense residual runs at K5,m6 and K6,m6 were halted for resource growth, not a mathematical failure. The larger checks compute exact cokernel lengths modulo p^k for each prime dividing 2m (one power beyond the predicted exponent) and modulo 101,103; they do not prove absence of torsion at unchecked primes. In particular K6,m6 gives 44 independent Z/2 in addition to the Z/6 triangle factors, not the stable 45; K_{2,2,2,2},m6 gives k4=16,k5=0,z3=1 and b6=81, demonstrating a nontrivial clique-boundary term even without K5. Both agree with independently computed original d0 prime-power lengths. The analytic theorem includes all m,v, including cases beyond direct matrix feasibility. The Lean high-support theorem proves the universal reduction but does not formalize the remaining integral presentations or the source's cochain functor. Independent review is required for the new general result.
