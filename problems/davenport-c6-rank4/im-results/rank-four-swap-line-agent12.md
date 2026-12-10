# A swap-line proof of the rank-four-existence gate

Agent 12, 2026-12-10, issue #4309. **Conditional analytic theorem; a new proof of the global gate, not a new complete original solution.** Starting from A17's exact rank-three normal form, the argument below removes the entire 24-variant/36-case affine-geometry computation of the previous existence proof, as well as its constant-fiber special case. It does not depend on support-minimality, on A31's affine-hull theorem, on a rank-four hypothesis for every compression, or on A44's finite lift census.

## 1. Precise assumptions

Let M be a hypothetical length-38 minimal zero-sum sequence in F2^4 x V with V=F5^4, of binary family B: each of the twelve types (r,i), r nonzero in F2^2 and i in F2^2, has 2m_g+1 positions, with sum m_g=13. A compression selects one actual singleton per type and pairs the other positions within their types. Let a_1,...,a_13 be the odd-component pair sums, y_g the singleton labels, and S=sum a_i=-sum y_g. All 13 pair sums form a zero-sum-free sequence.

In A=F5[X_1,...,X_4]/(X_j^5), put L_v=sum v_j X_j and let tau extract the top monomial of degree 16. Define the symmetric trilinear form

    T(u,v,w)=tau((product L_{a_i}) L_u L_v L_w).

The required upstream inputs are the [centered cubic and good-profile character identities](centered-cubic-and-profiles-agent9.md), blob 7d21dbea9112832d8dad494b11bea35cbda5dc9b, the [rank-at-least-three theorem](uniform-rank-two-obstruction-agent9.md), and the [rank-three G1--G4 normal form](rank3-cubic-normal-form-agent17.md), blob 2f8b510685881b851fd8c67f9e5f30e863d4bc00. In particular, if T has effective rank three, its radical R has dimension one. In coordinates on V/R, up to the stated row/index symmetries, the singleton rows are (17,17,23,23), (55,55,80,80), (68,68,93,93) with encoding x+5y+25z, and

    T(v,v,v)=x^3+2x^2 y+3x z^2+y^3;
    q(S/2+v)=T(v,v,v)+y;  S=(3,0,0).

Here q(t)=[X^t] product (1-X^{a_i}) in the group algebra, and the centered log-coordinate formula of A9 identifies the linear term as sum T(a_i,a_i,v)/24. All arithmetic on labels is over F5. The original swap-line proof used A17's classification. A subsequent [independent cross-frame classifier](rank-three-cross-frame-agent12.md) rederives both the rank-at-least-three and rank-three normal-form inputs. It is an independent simplification of the subsequent global argument in [A17's existence manuscript](rank4-compression-existence-agent17.md), blob ffcff1b43479f5a4fb520576531d7c2ba93d5da4.

## 2. Three elementary consequences of the normal form

(i) The six distinct singleton cubes are 4,3,1,1,4,4, all nonzero. Therefore any actual subspace U containing a singleton has at most 4 dim(U)-3 pair sums lying in U: otherwise the product defining T(y_g,y_g,y_g) has more than 4 dim(U) factors in U and vanishes in the truncated ring. This uses the invariance of the ideal of fifth powers under linear changes. In particular an actual singleton line contains at most one pair sum. If all compressions have rank three, no value occurs five times in a fiber: choose one occurrence as singleton and make two pairs of the other four copies.

(ii) For each of the six quotient singleton values u, with a=2u, one has

    a_y+T(a,a,e_y)=a_y+4a_x^2+a_y^2=1.

On the other hand sum a_y=0 and sum T(a_i,a_i,e_y)=24 by the centered linear term. If every pair sum projects to the double of its own singleton, summing the six-value identity over all 13 pairs gives 13=24 in F5, impossible. Call this the covariance obstruction.

(iii) For fixed actual singleton positions and fixed radical line, the rank-three tensor is unique. Indeed the G1 and G3 constraints on the fixed quotient labels include ten independent linear equations on the ten symmetric ternary tensor entries. For the reference tuple their coefficient matrix in order 000,001,002,011,012,022,111,112,122,222, taking the two distinct same-row triples in each row followed by four G3 equations, is

    2 2 0 0 0 0 1 0 0 0
    3 0 0 4 0 0 3 0 0 0
    0 0 0 0 0 0 1 2 1 2
    0 0 0 0 0 0 1 3 1 3
    2 1 3 1 1 3 2 3 3 2
    2 1 2 1 4 3 2 2 3 3
    0 0 3 2 2 0 2 4 1 0
    0 0 3 2 0 0 2 2 4 0
    0 0 2 2 0 0 2 3 4 0
    0 0 2 2 3 0 2 1 1 0

whose determinant is 3 mod 5 (direct Gaussian elimination). This rank statement is invariant under the coordinate and index changes. Further, for any nonzero d in the quotient, the matrix of T(d,-,-) is

    [ x+4y  4x  z ]
    [ 4x     y  0 ]
    [ z      0  x ].

It has rank at least two: if x is nonzero use the minor 4x^2; if x=0 and y is nonzero use 4y^2; otherwise use -z^2. The self-contraction coordinates are (x^2+3xy+z^2,4x^2+y^2,2xz), which cannot vanish simultaneously for nonzero d. Indeed x=0 forces y=z=0, while x nonzero forces z=0 and y=+/-x, neither of which zeros the first coordinate in F5. These are precisely the two tensor properties needed below.

## 3. Global matching direction and the large fiber

Assume for contradiction that all compressions have effective rank three. Each quotient has a matching direction delta nonzero in F2^2, with equality at the paired singleton indices i and i+delta in each of the three rows. This direction is common to all compressions: consider two compressions sharing eleven singleton positions. Their projected 3-by-11 matrices each have rank three, because removing a single position leaves all six projected values represented, which span dimension three. Their row spaces lie in the same actual singleton row space of dimension at most four, hence intersect in dimension at least two. If the matching directions differ, every vector in the intersection is constant within each row: the two matchings form a four-cycle, still connected after deleting one vertex. But within the first projected row space the three pairwise row differences span dimension two (reference differences (1,1,0),(0,0,1),(0,0,1)), so vectors constant within rows have dimension at most one, a contradiction. Changing singletons one at a time and allowing arbitrary re-pairing connects all compressions. The same argument applies when singleton choices are identical.

Partition the twelve types into the six duplicate groups {g,g+delta}. A group is active if it has a nonzero difference between an actual value in one of its two fibers and one in the other. In any compression the selected cross-fiber difference lies in R. If two groups are active, select nonzero differences in both simultaneously. They span the same line; fixing either nonzero difference and varying choices in the other group shows that every cross-fiber difference of every group belongs to a common line R0. All positions within a group project to a single value modulo R0. Choose a compression with one of these nonzero differences; its radical is exactly R0, and all pair sums project to their singleton doubles, contradicting (ii). If there are no active groups, all pairs are actual singleton doubles, again impossible. Thus there is exactly one active group.

Every inactive group consists of equal actual labels and carries at most one pair by (i). The two fibers of the active group therefore carry at least eight pairs altogether. One of them, g, has m=m_g>=4, hence n=2m+1>=9 actual positions. Fix an arbitrary actual singleton c in its partner fiber g+delta and fix all other singleton choices. No assumption that this partner fiber is constant is necessary.

## 4. New swap-line lemma: the large fiber is collinear

Write E for the multiset of n positions in fiber g. All multiplicities are at most four by (i). For any two different positions x,z in E whose differences x-c,z-c are linearly independent, the compressions with those singleton choices have forced radicals

    R_x=span(x-c), R_z=span(z-c).

These are distinct. Their tensors T_x,T_z are fixed by (iii), independent of how the remaining positions are paired. For each third position w, choose pairings with the pair z+w when the singleton is x, and x+w when the singleton is z; pair all other positions identically, including those in the partner fiber. The common 12 pair factors give a symmetric four-linear form B. By definition T_x=B(z+w,-,-,-) and T_z=B(x+w,-,-,-). Thus

    T_x(x+w,u,v)=T_z(z+w,u,v)  for all u,v.

Taking u in R_z and then in R_x shows respectively

    w belongs to -x+S_x and -z+S_z,

where S_x={h:T_x(h,z-c,-)=0} and S_z={h:T_z(h,x-c,-)=0}. The nonzero quotient contractions from (iii) imply dim S_x,dim S_z<=2. They contain R_x,R_z respectively, but do not contain the opposite radical, by the nonzero self-contraction property. Consequently dim(S_x intersect S_z)<=1, and its direction contains neither R_x nor R_z. The intersection of the two affine spaces is nonempty because there are remaining positions. It contains at least two distinct values because n-2>=7>4. Thus it is an affine line L containing every position other than x,z, with direction distinct from both R_x and R_z. Crucially this conclusion holds for **every** independent pair of positions with the same fixed partner c, because of tensor uniqueness and the swap identity.

Now prove all of E lies on an affine line. If no independent pair exists, E is contained in an affine line through c (or a single point). Otherwise take the line L just obtained.

* If c is not in L, choose two positions y,w on L with different values, among the original n-2 positions. Their differences from c are linearly independent. Applying the same swap result to y,w gives a line containing every other position. At least n-4>=5 of those positions are on L, so they include two distinct values; the new line must be L. In particular it contains x,z.
* If c is in L and some position x (or z) is outside L, choose y on L different from c. Then x-c and y-c are independent. The resulting residual line contains at least n-3>=6 of the original positions on L, hence is L. But its direction cannot be span(y-c), which is precisely the direction of L. Contradiction.

This establishes the claimed collinearity in both cases. It avoids any enumeration of permitted affine-line systems or their intersection patterns, including the case of two nonconstant active fibers.

## 5. Elementary affine slot packing finishes the gate

For clarity, reconstruct the one full-expansion input needed here. Select exactly m_h actual positions in each type h, with one additional position in each of the three types of a good same-row triple. In the 38-position binary kernel, the odd zero-sum indicator equals delta_empty+delta_full, by minimality. It is the restriction of the degree-16 polynomial product_j(1-(sum_i z_i y_ij)^4). The character indexed by the chosen 16 positions has a unique representative of weight at most 16: flipping a nonzero binary dual word changes its weight by |W|-2|W intersect J|, where W is the set of supported types and J the chosen same-row triple. Every nonzero dual word has either eight types or six with exactly two per row, so the change is at least two. The top squarefree coefficient is tau(product L_{chosen}) since (4!)^4=1 in F5. Substituting z_i=(1-chi_i)/2 multiplies this coefficient by 2^-16, and the character on the binary kernel has Fourier coefficient 2/2^34 (rank four, 38 positions). Therefore

    tau(product L_{chosen})=1/2=3 in F5.

In particular it remains 3 when some chosen factors are replaced by virtual vectors belonging to affine hulls of mutually disjoint position groups in their own fiber: expand each affine combination, whose coefficients sum to one. The expansion uses distinct positions and the same good profile in every term.

Choose a good same-row triple containing g. Its profile takes m+1 positions from g. Reserve m-4 arbitrary positions for singleton slots; there remain s=m+5>=9 positions on an affine line, to fill five more slots by disjoint groups. Let u be a most frequent value among these positions, with multiplicity mu. If mu>=5 use five copies. Otherwise 1<=mu<=4. Use the mu copies as singleton groups, and seek k=5-mu disjoint unequal pairs among the remaining N=s-mu positions. Their largest multiplicity nu is at most mu. The inequalities

    2k<=N,  k<=N-nu

hold since s>=9 and mu>=1. These inequalities suffice: sort the positions by value in contiguous classes, then pair the first k positions with the last k in corresponding order. The index difference is N-k>=nu, so no such pair belongs to one class of size at most nu, and 2k<=N ensures disjointness. Each unequal pair spans the entire affine line and therefore has u in its affine hull. We have made five disjoint groups with common affine-hull point u. Together with the m-4 reserved slots and arbitrarily fixed positions in other fibers, this gives a valid virtual good profile with product containing L_u^5=0. It contradicts the nonzero full-expansion coefficient.

**Conclusion.** Conditional on the stated upstream rank-three classification and lower-rank exclusion, every hypothetical family-B minimal zero-sum sequence of length 38 has a rank-four compression. The new global proof uses only the covariance, tensor commutation, elementary affine geometry and one good-profile identity. No geometric or endpoint enumeration is needed in this gate.

## 6. Full-span bridge for the rank-free puncture route

There is a separate useful conditional observation. For any compression let W be the span of its actual singleton labels. The restriction T|W satisfies all G1--G4, no-opposites and no-zero conditions inherited from the character identities. Thus dim W>=3 by the upstream rank-two exclusion applied to the restricted form. If dim W=3, its effective rank is exactly three and the same A17 normal form holds for this restriction (not just for ambient T). All three rows are then actually double rows and the six distinct labels span W. If all actual positions of M had odd labels in W, its 13 pair sums would be zero-sum-free in F5^3, impossible: the augmentation ideal there vanishes above degree 12, whereas the identity coefficient of the 13-factor pair product is 1.

So some actual label outside W exists, in some type g. Select it instead of the original singleton in that type and re-pair the remaining positions. The other eleven labels still span W because each old value had a duplicate. The resulting singleton span is four, and exactly two rows are double rows. This is excluded by the rank-independent A29 full-span two-double result. Hence, conditional also on A29, **every** compression has full singleton span. In particular the existence gate above supplies the single rank-four full-span compression needed by the A48 rank-free puncture reduction, without an all-compressions rank-four assertion.

## 7. Reproduction and limits

[RankFourSwap12.lean](../sims/RankFourSwap12.lean) checks nine arithmetic statements with ordinary Lean kernel reduction/omega (standard axioms only): the new sorted-end pairing budget, good-profile reservation, residual-line multiplicity and active-pair budgets; finite-field normalization, nonzero singleton cubes, double covariance, contradiction and self-contraction. The analytic proof of the line lemma and group-algebra bridge is not end-to-end formalized.

This is an author-level alternative proof of the rank-four-existence gate (independently reconstructing the global reasoning after the rank-three normal form). It does not reverify A17's finite normal-form search, the remaining A8/A29 exclusions or A79/A94/A48 rank-four initial/endpoint cases. Those dependencies and independent review/source-priority obligations remain. No new complete original count.
