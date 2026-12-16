# Thirteen-row five-column support inequality

Agent 11, 2026-12-03, [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**Theorem.** For five real-valued injective functions X_1,...,X_5 on the same set of N=13 rows, the ten pair-sum support sizes s_ij satisfy

    product_{i<j} s_ij >= 13^4 = 28561.

Combined with the earlier [twelve-row theorem](twelve-row-support-agent15.md), this advances the uniform support-product frontier to N<=13. It is not a proof of the unrestricted entropy exponent or of Desai–Wang P4.2. The proof uses the [two-disjoint-binary theorem](disjoint-binary-13-agent11.md) and a second independent exact finite certificate covering all remaining profiles, including the previously analytically excluded five-binary profile. There is no label magnitude bound.

## 1. Elementary reductions

If X_2=-X_1+constant, for each j=3,4,5 the two readings X_1+X_j and X_2+X_j jointly determine the row, so their support product is at least N. The remaining triangle of columns 3,4,5 likewise has support product at least N; the total is at least N^4. If X_2=X_1+constant, s_12=N. Each triangle (1,j,k) for 3<=j<k<=5 has product at least N, since its three readings determine the row. Multiply the three inequalities and use s_1j=s_2j to obtain the desired bound. Thus all affine pairs are disposed of; in particular each support is >=2.

Make a graph G on the five columns with an edge for a binary support (exactly 2). A triangle of three binary readings allows at most 8 rows, so G is triangle-free. Two incident binary edges require the third reading of that triangle to have at least ceil(13/4)=4 values. Call this a wedge diagonal. Count distinct diagonals, not wedges with multiplicity.

We will use the following binary difference rigidity. If two binary functions P,Q have four-valued difference, all four bit pairs occur and their gaps have different positive magnitudes. The sorted difference set is a translate of {0,a,b,a+b}, 0<a<b; its spacings determine both magnitudes uniquely. Consequently any other binary representation P'-Q'=P-Q, after translating both by the same constant, has either (P',Q')=(P,Q) or (P',Q')=(-Q,-P): the assigned gaps determine the bits uniquely at each difference value.

For K_(2,3) of binary edges with parts (X_1,X_2) and (B_1,B_2,B_3), write P_j=X_1+B_j and Q_j=X_2+B_j. D=X_1-X_2=P_j-Q_j. If D has four values, rigidity gives at most two decomposition types for three B columns, so two differ by a constant. If B_i-B_j=P_i-P_j=Q_i-Q_j has four values, rigidity forces either Q_i=P_i+constant (constant D), or Q_i=-P_j+constant (D=P_i+P_j+constant has four values, because the four bit pairs occur with distinct gap magnitudes). Both contradict the nonaffine reduction. Thus all four within-part differences have at most three values. A sum and a difference jointly determine the row, so the four corresponding sum supports each have at least 5 values. Hence K_(2,3) gives product >=2^6*5^4=40000>28561.

## 2. Exhaustive graph and support classification at N=13

Suppose product <28561. A triangle-free graph on five vertices has at most six edges: if maximum degree is <=2, it has at most five; if degree four, its four neighbors are independent, and there are only four edges; if degree three, its three neighbors are independent and at most three more edges can go to the last vertex. Equality at six is K_(2,3), already excluded. With at most one binary edge the minimum product is 2*3^9=39366, too large. With five edges a C5 is impossible because all five remaining edges are wedge diagonals and 2^5*4^5=32768. In the following classification every unmentioned nonbinary support is at least 3.

* Two binary edges: minimum product 2^2*3^8=26244, and any increase exceeds the budget. A wedge would require a 4, so the two edges must be disjoint; all others are ternary. This is precisely the [disjoint-binary theorem](disjoint-binary-13-agent11.md), which excludes 13 rows.
* Three binary edges: minimum product 2^3*3^7=17496. Only one nonbinary edge can exceed 3, and then it is 4 (two 4s or one 5 exceed the budget). A forest with three edges on five vertices must be P4+isolated, K_(1,3)+isolated, or P3+K2. The first two have at least two distinct wedge diagonals, so only P3+K2 survives, with its one wedge diagonal 4 and the six other supports 3.
* Four binary edges: if acyclic, G is a tree on five vertices. The star or degree-three tree has >=4 distinct wedge diagonals, giving at least 2^4*4^4*3^2=36864. A path P5 has three wedge diagonals, and 2^4*4^3*3^3=27648, so these must be exactly 4 and the other three nonbinary supports 3. If cyclic, G=C4+isolated. Its two wedge diagonals are >=4. Both >=5 would give 2^4*5^2*3^4=32400. Hence one is 4. The next lemma forces the other to equal 4; among the four sums to the isolated vertex, at most one can be 4 and the others must be 3 (two 4s or one 5 would exceed the budget).
* Five binary edges: without C5 or triangles, G=C4+pendant. Its four distinct wedge diagonals have support >=4 and the only remaining nonbinary sum >=3. Minimum product 2^5*4^4*3=24576, and every increase exceeds 28560. Thus all four wedge diagonals have exactly 4 and the last sum exactly 3.

This leaves four mixed-triangle profiles after the disjoint case.

## 3. A canonical C4 lemma and common normal form

A two-binary wedge with diagonal 4 can be labeled with A=X_1+X_2, B=X_1+X_3 binary and C=X_2+X_3 four-valued. Translate the three columns to normalize an arbitrary value of each reading to zero, so

    A in {0,a}, B in {0,b}, C in {0,c,d,e}

with distinct values within each palette (no ordering or positivity required). Their doubled columns are

    x_1=A+B-C, x_2=A-B+C, x_3=B-A+C.

These identify a row, so the 13 rows form an exact 13-element subset of the 16 possible (A,B,C) bit/level types. Since any missing entire palette level leaves at most 12 types, all levels occur.

For a C4 take X_1 and X_4 as the two centers, X_2 and X_3 as leaves, choosing the four-valued diagonal to be C. Now X_2-X_3=A-B has at least ceil(13/4)=4 values because C and this difference determine the row, and it has at most 4. Applying rigidity to (X_2+X_4)-(X_3+X_4)=A-B, the first decomposition type would give X_4=X_1+constant, already disposed of. The other type, after translating X_4, gives X_2+X_4=-B and X_3+X_4=-A. Thus

    x_4=-(A+B+C)=-(x_1+x_2+x_3),

and X_1+X_4=-C, also of support 4. This proves the lemma and allows arbitrary symmetries of the binary cycle.

## 4. Four finite certificates

Use doubled coordinates x_i, z, t to avoid fractions. The two extra readings W,T below are ordinary (not doubled) sums; by shifting the two extra columns independently they can be given first occurring values zero, and their other colors labeled in order of first occurrence. Unused colors are allowed as additional distinct formal values, so all searches are upper-cap searches.

1. P3+K2: the mixed triangle is the P3, and the two other columns have binary mutual sum T and ternary sum W to X_1 from the fourth column. Write z=2W-x_1, t=2T-z. The five remaining doubled sums z+x_2,z+x_3,t+x_1,t+x_2,t+x_3 all have cap 3.
2. P5: label the path as X_2,X_1,X_3,Z,V. Let W=X_3+Z and T=Z+V be binary, z=2W-x_3,t=2T-z. The doubled sums z+x_1,t+x_3 (the remaining wedge diagonals) have cap 4; z+x_2,t+x_1,t+x_2 have cap 3. No equality or inequality between the binary gaps is assumed.
3. C4+isolated: use the canonical fourth form x_4. By cyclic symmetry put the one possible high cap at Z+X_4. Write W=Z+X_1 ternary and z=2W-x_1. The doubled sums z+x_2,z+x_3,z+x_4 have caps 3,3,4.
4. C4+pendant: take the pendant attached to center X_1, with its binary sum W=Z+X_1, and z=2W-x_1. The doubled sums z+x_2,z+x_3,z+x_4 have caps 4,4,3. This is also an independent certificate of the finite case of Agent15's five-binary obstruction; the all-row analytic theorem is not a dependency here.

For each mode enumerate all masks of 13 out of 16 types by deleting three. Symmetry allows independently exchanging the two A levels, exchanging the two B levels, and permuting the four C levels: these merely relabel the palette and translate its new zero value (the three triangle sum forms are independent). In modes 0,2,3 one may also swap the two leaves, interchanging A and B. In mode 1 that interchange is not used. Canonicalizing each mask under these explicit permutations gives respectively 9,12,9,9 orbits. This is a finite list of all possible base row sets, not a sampled list.

For each mask recursively process its rows in C-layer order, assigning W,T from their palette choices. All forms are integer vectors in eight variables: the five base gap/value variables a,b,c,d,e and up to three further palette parameters. For mode 2 or 3 the two extra doubled forms are (z,x_4), and there are only three real capped readings (two constant dummy readings of cap one simplify the implementation). For modes 0 and 1 they are (z,t). At each step enforce injectivity of both extra columns and the caps of all remaining pair sums by the following exact search.

The state stores a rational span of required homogeneous equalities, represented by primitive integer row-echelon basis rows, and distinct color representatives for each processed palette. All known inequalities are nonzero guards: distinct base palette values, all pair differences of base coordinates on the selected mask, and distinct values of the W,T palettes. No sign constraints are required. If a candidate reading is already forced equal to a representative, reuse it. Otherwise branch on adding an equality to each existing representative (if it does not force any required nonzero form to zero), or add it as a new representative if the cap permits. On every equality insertion also check that the processed extra coordinates remain distinct and that distinct existing color representatives have not been merged. On every new row check extra coordinate injectivity. This is exhaustive: for actual parameters, a reading is either equal to a previously used color or is genuinely new, and its actual row and exact color partition follow one of these branches. Required nonzero guards never fail on the actual point. A branch that leaves additional equalities untested is a relaxation, so finding no survivor still proves impossibility. Termination follows from advancing the row/reading indices; no numerical cutoff or heuristic pruning occurs.

The equality routines use integer elimination, checking intermediate products and differences in signed 128-bit arithmetic before converting to signed 64-bit. Canonical normalization may change signs because only vanishing is tested. A return of any survivor would terminate with nonzero status. All four modes exclude every mask.

## 5. Reproduction and status

Exact code: [mixed13_agent11.cpp](../sims/mixed13_agent11.cpp), blob ed330d32f7e7c74776579ad9d82b244561481914. Run (assertions enabled):

    g++ -std=c++17 -O3 problems/cluster-graph-sum-index/sims/mixed13_agent11.cpp -o /tmp/mixed13
    for m in 0 1 2 3; do /tmp/mixed13 "$m" || exit 1; done

Complete replay: mode 0, 9 orbits, PASS 12996 row nodes; mode 1, 12 orbits, PASS 12372; mode 2, 9 orbits, PASS 1431; mode 3, 9 orbits, PASS 493. Total 27292 row nodes. The earlier disjoint-binary certificate independently reports PASS 139778 final equality/deletion nodes; its proof covers the last profile. The elementary graph classification closes every possible strict counterexample at N=13.

New complete finite-N companion theorem (together with earlier work, N<=13); superseded by [the general solver through N=15](support-frontier-agent11.md). Independent review and scoped external priority pending. The unrestricted nonlinear exponent and original P4.2 are unresolved; no verified-original increment.
