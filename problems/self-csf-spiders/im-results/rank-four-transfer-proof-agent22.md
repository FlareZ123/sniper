# The self-chromatic symmetric function distinguishes every spider

**Agent 22, 2026-12-10. Complete author-level candidate for Lin–Pierson Conjecture 2.4.11, with the stronger conclusion at every size.** Two independent mathematical reviews and external priority clearance remain pending. The argument is finite algebra/formal power series and uses no asymptotic approximation or computation-dependent step.

## 1. Statement and source

A spider is a finite simple tree with exactly one vertex of degree at least three, its torso. It is determined by the multiset of lengths of its d >= 3 legs (each length is the number of edges from the torso to its leaf). The self-CSF X_T^T sums the color monomials of endomorphisms T -> T over all bijective labelings of the target vertices, in the convention of Shao Yuan Lin and Laura Pierson, *Distinguishability and linear independence for H-chromatic symmetric functions*, [arXiv:2511.08665v1, Section 2.4](https://arxiv.org/html/2511.08665v1). Conjecture 2.4.11 reads: "The self-CSF distinguishes all spiders of sufficiently large size." The paper recovers the number of legs and other statistics but its spectral-radius strategy does not give a strict endomorphism-count ordering.

**Theorem.** For any two spiders T,T', equality X_T^T = X_{T'}^{T'} implies T and T' are isomorphic. In fact the degree and the endomorphism fiber-type coefficients of ranks 2, 3 and 4 suffice.

Here rank means image cardinality, and the fiber type is the partition of the order into the sizes of nonempty fibers. A coefficient of the ordinary monomial symmetric function of a type lambda of length k is the count of endomorphisms of that type times the same positive factor (n-k)! times the product of factorials of multiplicities of equal parts of lambda. This follows by assigning the nonempty fibers to labeled variables and labeling the remaining vertices arbitrarily. Any uniform normalization of the self-CSF is immaterial. We can therefore work with the counts themselves.

## 2. The rank-four folded independent-set invariant

For a tree T on n vertices let {a,b} be its bipartition sizes, with a <= b. A homomorphism of a connected tree into itself has a connected image, necessarily an induced subtree. The rank-two types give a,b: every image edge receives the two entire bipartition classes as its fibers. Rank-three images are all paths on three vertices. The number of surjections onto each such image is 2^a + 2^b - 4 (choose which source class maps to the middle vertex and distribute the other class onto the two endpoints). For a spider with d legs the number of such images is

    binom(d,2) + n-1-d.

The factor 2^a+2^b-4 is positive; the displayed expression strictly increases for d >= 3. Thus equal self-CSFs imply equal n,a,b,d. If a=1 the tree is a star. If a=2 the torso belongs to the smaller side, since it has at least three neighbors. Then exactly one leg has floor(length/2)=1, and all other legs have length one. That leg has length two or three, fixed by n and d. We henceforth assume a,b >= 3.

Fix bipartition classes A,B with sizes a,b. Write C_ij for the number of independent sets with i vertices in A and j vertices in B. Set

    P_T(U,V,W,Z) = sum C_ij U^(a-i) V^i W^(b-j) Z^j,

where U,W mark unselected vertices and V,Z selected vertices. Let Q_T be the sum of its four transforms under swapping U,V and swapping W,Z, independently. If a != b we will recover Q_T with its class sizes specified. If a=b we recover Q_T(U,V,W,Z)+Q_T(W,Z,U,V); either labeling is allowed.

Indeed, rank-four image trees are the three-leaf star and the four-vertex path. There are binom(d,3) copies of the star in a spider. The surjection counts to a fixed star, separated by type, depend only on a,b: one source class maps wholly to its center, and the other is partitioned into three nonempty labeled fibers. Thus subtract the completely known star contribution from every rank-four type. Let p be the number of four-vertex paths in T. For a fixed path and one of its two orientations of the source bipartition, its outer endpoints have preimages S subset A and R subset B; the only prohibited pair of target vertices across the classes is this pair of endpoints. Consequently surjective maps are precisely pairs of nonempty proper subsets S,R whose union is independent. For a type {i,a-i,j,b-j}, its contribution after star subtraction is 2p times the sum of C_ij over all distinct index pairs producing this type.

To see how types identify the needed orbits, a pair of entries in a four-entry multiset summing to a is unique as an unordered multiset unless it can be exchanged with the complementary pair (possible only when a=b). In fact two pairs sharing an entry must have equal other entries. Hence the distinct index pairs producing a type are the orbit under the two flips, with an additional class exchange when a=b. The multiplicities of repeated indices under these finite groups are known from a,b,i,j.

The type {1,a-1,1,b-1} allows us to determine p without any unknown coefficient. Among the four distinct index pairs, C_11=ab-(n-1), C_1,b-1 is the number of leaves in A, and C_a-1,1 the number of leaves in B. Finally C_a-1,b-1=0: a cover by one vertex x of A and one y of B requires every remaining vertex to be a leaf, adjacent to the unique opposite-side cover vertex. Connectedness then forces x,y adjacent. Since at most one vertex has degree >=3, at least one of the bipartition classes has size <=2, excluded here. The sum is ab-n+1+d, strictly positive, so dividing the star-subtracted type count by 2(ab-n+1+d) gives p. Counting paths by their middle edge also gives

    p = sum_{xy edge} (deg(x)-1)(deg(y)-1)
      = n-1+d(d-3)-(d-2)r_1,

where r_l denotes the number of legs of length l. Each leg of length at least two contributes d-1 on its first edge and l-2 on the rest; length-one legs contribute zero. Therefore r_1 is determined. Also p>0, since a,b>=3 and a spider of diameter at most two would be a star.

For every interior index pair, divide the corresponding star-subtracted count by 2p and multiply by the known orbit stabilizer size (in the four-element flip group or eight-element group with exchange). This recovers exactly the desired folded coefficients. Boundary coefficients of P_T itself are already known: C_0,j=binom(b,j), C_i,0=binom(a,i), and a whole class prohibits every vertex in the other class since there are no isolated vertices. The folds therefore have known boundary coefficients as well.

## 3. Orienting the fold toward the torso

From now on use A for the class containing the torso and B for the opposite class, with respective sizes a_c,b_c. Define

    E = sum_l r_l floor(l/2),   o = sum_{l odd} r_l.

Then a_c=1+E and b_c=E+o. If the unordered sizes differ by at least two, the torso is in the smaller side and o is determined. If equal, o=1, and we have the exchanged fold, independently of labels. When the difference is one, either o=0 with torso in the larger side, or o=2 with torso in the smaller side. If r_1>0 only the latter is possible.

It remains to distinguish these two cases if r_1=0. Temporarily call the smaller side A and larger B, sizes a,b. For x in A let L(x) be the number of its leaf neighbors in B. For 1<=j<b,

    C_1,j + C_a-1,j = sum_{x in A} [binom(b-deg(x),j)+binom(L(x),j)].

The first summand counts the choices avoiding neighbors of x. The second uses that a vertex of B outside the neighborhood of A minus x must be a leaf adjacent to x. Since r_1=0, every L(x)<=1 in either spider. At j=2 and j=b-2 (both >=2) the L terms vanish. In the all-even case each vertex in the smaller side has degree two. In the two-odd case the smaller side contains the torso, d-2 leaves and the remaining degree-two vertices. The difference (two-odd minus all-even) of the displayed sum is

    D_j = binom(b-d,j)+(d-2)binom(b-1,j)-(d-1)binom(b-2,j).

Here d<=b, and b-2 is the mean of b-d and d-2 copies of b-1. The integer sequence k -> binom(k,j), k>=0, is discretely convex for j>=2 (its successive differences are binom(k,j-1), nondecreasing); use linear interpolation to apply convexity. Thus D_j>=0, and D_2=(d-1)(d-2)/2>0. The coefficient of the full flip fold at (i,j)=(1,2) differs by D_2+D_{b-2}>0, including multiplicity when b=4. This excludes the ambiguity.

Consequently two putative equal self-CSFs have the same n,d,E,o,r_1. We know their Q with torso side specified if sizes differ; if balanced we know its class-exchange symmetrization.

## 4. Formal series for the four-vertex-path invariant

Work over the formal power series ring in t with coefficients in the rational function field in s, or with arbitrary strictly positive real s. For the torso side use U,V, for the opposite side W,Z. With the parent unselected/selected as the row index, the two-edge transfer matrix and terminal vectors are

    M = [[U(W+Z), WV], [WU, WV]],
    g_e = (1,1)^T,   g_o = (W+Z,W)^T.

Indeed the single-edge transfers are [[W,Z],[W,0]] and [[U,V],[U,0]]. For length l=2k+p (p=0 or 1) the leg partition function is f_l=M^k g_p, where g_0=g_e,g_1=g_o. Thus

    P_T = U product_l (f_l)_0^(r_l) + V product_l (f_l)_1^(r_l).       (1)

Here and below superscripts r_l are multiplicities. We will use the two folded specializations

    F_T(t,s) = Q_T(1,t,1,s),
    G_T(t,s) = Q_T(1,s,1,t).

For an unbalanced spider both are determined. For a balanced spider their sum F_T+G_T is determined.

The following expansion detects the first place at which leg multisets differ. Suppose two distinct multisets have identical d,E,o,r_1. Let m>=1 be the least floor index with differing even or odd multiplicities, and set

    x = r_(2m)-r'_(2m),  y = r_(2m+1)-r'_(2m+1),  H=1+s.

At least one of x,y is nonzero. Put delta F=F_T-F_T', delta G=G_T-G_T'. Both vanish through degree m in t. Their coefficients of t^(m+1) are

    [t^(m+1)] delta F = x f_e(m)+ y f_o(m),
    [t^(m+1)] delta G = x g_e(m),                                  (2)

where (using f_e,f_o,g_e here as scalar functions, not the terminal vectors above)

    f_e(m)=s^(m+1) H^(E+o-2m-2) [(1+s^(d-2))/H^(d-2)-2],
    f_o(m)=sum_{(W,Z)=(1,s),(s,1)} W^(E+o) (Z/W)^(m+1) [(H/W)^r_1-1],
    g_e(m)=-(s^(m+1)+s^(E-m)).

In particular f_e,g_e are strictly negative for s>0; f_o>0 if r_1>0, and f_o=0 otherwise.

If x=0 and r_1=0, let z=r_(2m+2)-r'_(2m+2), h=E-2m-3. We will prove h>=0 below. The next coefficient is

    [t^(m+2)] delta G = y g_o(m) + z g_e(m+1),
    g_o(m)=2(d-2)s^(m+2)H^h,  g_e(m+1)=-s^(m+2)(1+s^h).            (3)

If additionally o=1 (the balanced case), we also have

    [t^(m+2)] delta F = y f_o2(m)+z f_e(m+1),                     (4)

    f_o2(m)=s^(m+1) H^h[(1+s^2)-(1+s^d)/H^(d-2)]
              +(d-2)s^(m+2)(1+s^h),
    f_e(m+1)=s^(m+2)H^h[(1+s^(d-2))/H^(d-2)-2].

For completeness, we derive all of these identities, including the cancellations.

### 4.1. Eigenvalue expansion and leading table

In each specialization exactly one of U,V,W,Z is t and the other three are positive constants. Let L and K denote the large and small formal eigenvalues of M: L(0)=tr M(0) nonzero and K(0)=0. The two roots exist uniquely by solving the quadratic recursively, or expanding its square root with nonzero constant term. Since det M=UV WZ, K begins in degree one and L is a unit. Define R=K/L and

    A_p=(M g_p-K g_p)/(L-K),  B_p=(L g_p-M g_p)/(L-K).

The characteristic equation gives M A_p=L A_p and M B_p=K B_p, and A_p+B_p=g_p. It follows that

    f_(2k+p)=L^k(A_p+B_p R^k).

Factor L^E out of (1). When A_p entries are units, factor the common product of the A_p entries out of each torso term; it depends only on d,o,E, not on how lengths of fixed parity are distributed. Length-one factors (k=0) are common and kept intact. The four cases below supply the required Taylor terms. A notation c t^j+O(t^(j+1)) is abbreviated c t^j when giving the leading coefficient; zero in a constant column means the entry starts in positive degree.

| Case (specialization) | L(0) | [t]R | A_e(0) | A_o(0) | leading B_e entries (0,1) | leading B_o entries (0,1) |
|---|---|---|---|---|---|---|
| I: U=1,V=t | H=W+Z | WZ/H^2 | (1,W/H) | (H,W) | (-WZ t/H^2, Z/H) | (W^3 Z t^2/H^3, -W^2 Z t/H^2) |
| II: U=t,V=1 | W | Z/W | (1,1) | (W,W) | (-Z t/W, O(t^2)) | (Z, -Z t) |
| III: W=1,Z=t | J=U+V | UV/J^2 | (1,1) | (1,1) | (-UV t/J^2,U^2 t/J^2) | (V^2 t/J^2,-UV t/J^2) |
| IV: W=t,Z=1 | U | V/U | (1,0) | (1,0) | (-V t/U,1) | (O(t^3),O(t^2)) |

In I and II, (W,Z) takes (1,s),(s,1). In III and IV, (U,V) takes (1,s),(s,1). The table follows by substitution in A_p,B_p; one can use K=det(M)/L and K=det(M)/tr(M)+O(t^2) to get first-order terms. For I the second entry of B_o is -W^2 Z t/H^2+O(t^2); the first-row eigenvector equation (H-K)B_o,0=-Wt B_o,1 gives the listed second-order first entry. For IV, B_o,1=O(t^2) from the explicit projection, then (U(1+t)-K)B_o,0=-tV B_o,1 gives O(t^3). Both A_e,1 and A_o,1 equal t+O(t^2) in IV, by direct projection (A_e,1=1-B_e,1). These facts also follow from K=(det(M)/tr(M))+(det(M))^2/tr(M)^3+O(t^3).

### 4.2. First differing coefficients

Terms with k<m coincide. In I a differing even leg contributes first at order m+1, in the unselected torso term via B_e,0 and in the selected torso term via the factor t. A differing odd leg starts at m+2 in both. The even coefficient for one choice W,Z is

    (WZ/H^2)^m WZ H^(E+o-2) [(W/H)^(d-2)-1].

Here the root-0 baseline at t=0 is H^(E+o), and the root-1 baseline after factoring out t is H^(E+o-d) W^d. The length-one legs have their ordinary limiting A_o components and do not change these constants. Summing over W,Z gives f_e(m).

In II even differences start at m+2, and odd differences at m+1. For the unselected torso term, which has weight t, the baseline after removing t is W^(E+o-r_1)H^r_1 (the length-one factors contribute H instead of W). For the selected term it is W^(E+o). The leading odd corrections are respectively (Z/W)R^m and -(Z/W)t R^m. This yields exactly f_o(m), including cancellation when r_1=0.

In III both parities start at m+1 but their leading weighted sum is zero: U(-UV)+V U^2=0 and U V^2+V(-UV)=0. Length-one factors all have constant 1 so do not affect these identities.

In IV the root-0 baseline is U^(E+1), and only even differences contribute at order m+1, with coefficient -U^(E+1)(V/U)^(m+1). For root 1, every leg is divisible by t, including length one; a differing even factor at floor k differs through the correction B_e,1 R^k=O(t^k), and a differing odd correction is O(t^(k+2)). Since the common parity counts and E agree, factor L^E out, pair legs within parity and expand the difference by replacing factors one at a time; the other d-1 factors each supply t. Hence the root-1 difference is O(t^(d-1+m)), beyond m+1 since d>=3. Summing IV over U,V gives g_e(m).

All lower terms are common. The leading coefficients are linear in the multiplicity differences, as any extra positive-order correction from another leg raises the order. The table shows this also in the cases with a torso weight t. This proves (2).

### 4.3. Second coefficient of G when x=0 and r_1=0

The first differing odd legs have floor m; the next even multiplicity difference is at floor m+1. In III every leg correction relative to its unit A_p has order at least 2 since k>=1. Thus the product of any additional such correction and the leading difference of order m+1 cannot affect order m+2. Even differences at m+1 and odd differences at m+1 have zero leading weighted sum, by the calculation in 4.2. Only the odd floor-m difference matters. Let

    D_j=A_e,j^(d-o) A_o,j^(o-1)   (j=0,1).

The bracket after factoring L^E R^m is U D_0 B_o,0+V D_1 B_o,1. By A_p=g_p-B_p and the III table, D_0(0)=D_1(0)=1 and

    [t](A_e,0-A_e,1) = U/J,
    [t](A_o,0-A_o,1) = U/J,
    [t](D_0-D_1) = (d-1)U/J.

The second-row eigenvector equation is U B_o,0+V B_o,1=K B_o,1. Its quadratic coefficient is -U^2 V^2/J^3, since [t]K=UV/J and [t]B_o,1=-UV/J^2. The extra term from D_0-D_1 is +(d-1)U^2 V^2/J^3. Consequently the bracket has zero coefficients through degree one and quadratic coefficient (d-2)U^2 V^2/J^3. Multiplication by J^E(UV/J^2)^m and summation over U,V gives g_o(m).

In IV odd differences start at m+3 in the root-0 term and at least m+2+d-1 in the root-1 term. The even differences at m+1 supply the same leading coefficient from 4.2 with m replaced by m+1; the root-1 contributions are at least m+d. Thus (3) follows.

### 4.4. Second coefficient of F in the balanced case o=1,r_1=0,x=0

The only odd leg is unique and of length at least three. In I its leading correction in the root-0 term is W^3 Z t^2/H^3 divided by A_o,0=H at t=0, and in the root-1 term it is -W^2 Z t/H^2 divided by A_o,1=W, with the extra torso weight t. The odd coefficient is

    (WZ/H^2)^m W^3 Z H^(E+o-4)[1-(W/H)^(d-2)].

There is no lower-order odd difference, and common positive-order corrections cannot affect this leading coefficient. Sum over W,Z, using o=1, to get the first summand of f_o2(m).

In II, with one odd leg and no length-one legs, use the bracket

    t A_e,0^(d-1) B_o,0 + A_e,1^(d-1) B_o,1.

There is no other odd correction and all even corrections have relative order at least two in the root-0 term, at least three in the root-1 term. The second-row eigenvector equation gives t B_o,0+B_o,1=(K/W)B_o,1, with quadratic coefficient -Z^2/W. By the II table [t](A_e,0-A_e,1)=Z/W; thus the bracket's quadratic coefficient is (d-2)Z^2/W, and its lower coefficients vanish. Multiply by W^E(Z/W)^m and sum over W,Z to obtain (d-2)s^(m+2)(1+s^h).

The even difference at m+1 contributes f_e(m+1) from I; II starts one degree later. Any higher differing odd leg has no contribution through degree m+2 in I, and the linear bracket in II vanishes, as above. This establishes (4). All comparisons in this paragraph use the same common baseline, since o=1 and both multisets have identical d,E. No convergence assumption on the formal series is involved.

## 5. Injectivity

If the bipartition sizes differ, equality of G in (2) forces x=0. If r_1>0, equality of F then forces y=0, a contradiction. If balanced, o=1. When r_1>0 it equals one, so y=0; equality of F+G forces x=0 since f_e+g_e<0. When r_1=0, f_o=0 and equality of F+G again forces x=0. Thus the only possible outstanding case in either setting has r_1=0, x=0, y!=0.

Cancel common lengths from the two multisets. They have the same numbers of even and odd unmatched legs and the same sum of floor indices. Interchange T,T' if necessary so y>0. The unmatched legs of T' all have floor at least m+1; at least two remain in each multiset, because one unmatched leg in each would have the same parity and floor and hence would cancel. If exactly two remain, at least one additional (common) leg has floor >=1 because d>=3 and r_1=0. If at least three remain, their floor sum is >=3(m+1). In both cases E>=2m+3, hence h>=0.

There is a useful stronger consequence. If y and z have the same nonzero sign, swap the trees so both are positive. T then has at least y unmatched odd legs of floor m and z unmatched even legs of floor m+1. Their matching parity counts in T' must occur at floors >=m+1 and >=m+2 respectively. There cannot be exactly y+z unmatched legs, since then the sum of floors of T' would be strictly larger than that of T. Thus T' has at least three unmatched legs, all of floor >=m+1 and at least one of floor >=m+2. This gives E>=3m+4>2m+4. In particular same nonzero signs are impossible for h=0 or 1.

In the unbalanced case, (3) implies for all s>0

    2(d-2)y(1+s)^h = z(1+s^h).

When h>=2 the polynomials on the two sides are not proportional: the coefficient of s is nonzero on the left but zero on the right. When h=0 or 1 equality forces y,z to have the same nonzero sign, just shown impossible.

For the balanced case add (3) and (4). Put D=d-2>=1. The coefficient of z is the strictly negative function

    K_e=s^(m+2){H^h[(1+s^D)/H^D-2]-(1+s^h)},

and the coefficient of y is strictly positive:

    K_o=s^(m+1)H^h[(1+s^2)-(1+s^(D+2))/H^D]
          +D s^(m+2)(1+s^h)+2D s^(m+2)H^h.

Positivity of the first bracket follows from H>1,s. For h=0,1 equality would again require the impossible same nonzero signs. For h>=2 it would require the ratio K_o/(-K_e) to be constant as a function of positive s. Its limit as s decreases to zero is 2D (expand (1+s)^D through first order). At s=1, writing q=2^(1-D), its value is

    [2^h(2-q)+2D(1+2^h)]/[2^h(2-q)+2].

The difference from 2D has the sign of

    2^h[2-2D+(2D-1)q]-2D.

If D=1 this is 2^h-2>0. If D>=2, q<=1/2 and the bracket is at most 3/2-D<0, so the difference is negative. The ratio is not constant. This is the final contradiction.

The leg multiset is determined, completing the proof of the theorem and, in particular, the stated sufficiently-large-size conjecture. QED.

## 6. Reproduction, scope and novelty

The accompanying standard-library Python checker compares (2)–(4) against the independent exact transfer recursion over Z[t]/(t^k) for all pairs with matching n,d,o,r_1 in the prescribed finite range. It ran with n<=17 and s=1,2,3, checking 725 distinct pairs and 2,175 specializations (including 51 balanced second-order instances). This is a regression test of the identities, not the proof or a bound on the theorem.

The distinction is for pairs of spiders, not arbitrary trees. The all-tree conjecture of Eagles et al. (arXiv:2011.06063) remains beyond this manuscript. This result uses a rank-four homomorphism/independent-set invariant and exact series comparison rather than the spectral asymptotics of the source. It counts only the original Lin–Pierson conjecture once. Source v1 (arXiv abstract and HTML) inspected on 2026-12-10. Targeted searches for the exact conjecture, self-CSF spider distinction, and arXiv identifier did not return an earlier resolution; this is bounded author-side evidence, not final priority clearance. Independent reviewers should reconstruct Sections 2–5, especially the exchanged-fold multiplicities and the two second-order cancellation calculations, and perform their own literature check.
