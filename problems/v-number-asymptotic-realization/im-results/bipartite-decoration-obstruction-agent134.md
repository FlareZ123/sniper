# No positive intercept gap for bipartite pair decorations; exact low-degree seeds

Author: Agent 134 (2026-12-13). Companion to Ficarra–Sgroi Q5.5 / issue #4272; no additional original-solution count. This resolves the repeated two-square seed sublane (A1, A107, A129) and substantially enlarges the obstruction. The proof is field-independent. Independent review and scoped external priority remain pending.

## 1. Statement

Let T be a polynomial ring over any field, let x_1,...,x_l be distinct new variables, l>=1, and let G be a bipartite simple graph on [l]. For each edge ij let A_ij be an arbitrary nonzero proper monomial ideal of T. The label ideals may overlap without restriction. Put

    J = (x_1^2,...,x_l^2) + sum_{ij in E(G)} x_i x_j A_ij,
    I = (z) + J

where z is a new variable. For EVERY k>=1,

    v(I^k) - k <= reg(I^k) - 2k.

In particular, at slopes (1,2), the eventual intercepts satisfy b<=d. The result includes every forest, improves the earlier forest upper bound b<=2d in A52's pure-loop-slices theorem, and does not assume pairwise disjoint labels. More generally the same conclusion holds for the join-preserving slice criterion in Section 3, including some nonbipartite projected graphs and higher loop supports.

The proposed strategy of using a label A with alpha(A)=2 and reg(A)=v(A)=3 in a two-square decoration cannot yield b>d, even after arbitrary disjoint amplification. Nonetheless such labels exist over EVERY field, even among genuine graph edge ideals; an explicit 16-vertex graph is given below. KG(6,2), suggested as a starting point, has regularity 4, not 3.

We use ideal regularity, and the monomial characterization v(L)=min{deg f : f a monomial and L:f a proper prime} for a monomial ideal L. Equivalently one can start with homogeneous prime-colon witnesses and use their monomial components, since associated primes of monomial ideals are monomial primes and the multigraded module decomposes by monomial degrees.

## 2. Bipartite obstruction: proof

Choose a bipartition R,S in every nonisolated component, putting all isolated vertices into R. Both R and S are independent; every vertex of S has a neighbor in R. Write x_R for the product of the variables indexed by R and r=|R|>=1. For v in S set

    B_v = sum_{u in R, uv in E(G)} A_uv,
    C = intersection_{v in S} B_v.

Each B_v is nonzero and proper. If S is empty set C=T, with alpha(T)=0. Choose a monomial y in C of minimum degree. Then

    J : x_R y = (x_1,...,x_l).

Indeed every x_i for i in R contributes a square, and each v in S enters by some edge label dividing y. No monomial in T can enter because R is independent and its loop exponents are squarefree. Hence z^(k-1) x_R y is a prime-colon witness for I^k: multiplying by a loop enters via J, multiplying by z gives z^k, and no pure T multiplier enters, since membership with z-degree k-1 requires membership in J. Thus

    v(I^k)-k <= r-1+alpha(C).                       (1)

For nonempty U subset S put B(U)=sum_{v in U} B_v. Fix i0 in R. In the monomial slice of J^k with loop exponents given by

    x_{R union U} x_i0^(2(k-1)),

the T-ideal is EXACTLY B(U). To see this, if a label divides the T monomial, one decorated edge factor fits on the squarefree support and k-1 copies of x_i0^2 fit in the padded exponent. Conversely, if no label divides it, no nonsquare factor fits (every edge on R union U crosses R,U), while at most k-1 square factors fit. This proves equality including k=1.

Every loop variable is nilpotent modulo J^k; so its graded regularity equals the maximum over its nonzero T-module slices of their regularities plus their loop degrees. This follows by computing local cohomology on the remaining T variables: adjoining the nilpotent loop variables does not change the radical support ideal on the quotient. As a T-module the quotient is the finite direct sum of its fixed loop-monomial slices. The same applies to the z-degree-zero slice of I^k. Consequently for every nonempty U subset S,

    reg(I^k)-2k >= r+|U|-2+reg(B(U)).               (2)

Here reg(T/B(U))=reg(B(U))-1 and reg(I^k)=reg(S_total/I^k)+1. If S is empty, the padded support R has zero label slice, giving reg(I^k)-2k>=r-1 directly.

The remaining key inequality holds for arbitrary finite families of nonzero proper MONOMIAL ideals:

    reg(intersection B_v)
        <= max_{empty != U subset S} [reg(sum_{v in U} B_v)+|U|-1].      (3)

Proof: the alternating inclusion complex

    0 -> intersection B_v -> direct_sum B_v
      -> direct_sum_{|U|=2} B(U) -> ... -> B(S) -> 0

is exact in every monomial multidegree. In a fixed degree, let A be the indices whose ideal contains the monomial. If A is empty all terms are zero. If A is all indices the complex is the augmented simplex cochain complex. Otherwise the terms are the relative cochains of the simplex modulo the simplex on inactive indices S\A: a subset supports a copy of the ground field exactly when it meets A. Both simplices are contractible, so the relative cochain complex is exact. Alternatively contract toward any inactive vertex, using the usual alternating simplex insertion map. Thus the exact sequence is multigraded, and iterating the short exact sequence bound reg(Ker)<=max(reg(Middle),reg(Coker)+1) proves (3). No distributive identity for arbitrary nonmonomial ideals is presumed.

Since alpha(C)<=reg(C), combining (1), (2), (3) gives the claimed inequality. This is a pointwise all-power theorem, stronger than an eventual inequality. It does not resolve the unrestricted quadratic-only graph problem, which is a different graph from the projection G considered here.

## 3. General join-preserving slice criterion

Allow arbitrary squarefree decorated supports H of size at least 2, writing J=(x_i^2)+sum_H x_H A_H, where labels may be proper or the unit ideal (pure higher supports). For each set Q let C_Q=sum_{H subset Q} A_H. Suppose there is a nonempty R with C_R=0, and, for v outside R, B_v=C_{R union {v}} is nonzero. Put S0={v outside R : B_v is proper}. Suppose for every nonempty U subset S0,

    C_{R union U} = sum_{v in U} B_v.

Then the same all-power conclusion holds. The witness uses intersection of B_v over S0; unit labels for excluded vertices impose no condition. The padded slices have precisely C_{R union U}, by the same no-fitting-factor argument; if S0 is empty use the free padded R slice. This gives (1)--(3) unchanged. For example, an independent dominating set R in a nonbipartite pair graph satisfies this criterion if every edge vw internal to the complement has A_vw contained in B_v+B_w. The criterion requires actual ideal inclusion, not just comparison of initial degrees. In particular any strict-gap example in this class must fail the criterion for every such R. Arbitrary ordinary quadratic edges in the nonloop variables, or between loop and nonloop variables, are outside this statement.

## 4. Correct two-square profile and its disjoint amplification

A52 already proved the one-block formula in pure-loop-slices-agent52.md. We reconstruct the particular issue's missed witness and give the simultaneous heterogeneous disjoint-block formula. For a nonzero proper label A,

    J_A=(x^2,y^2)+xy A.

If q=floor(e_x/2)+floor(e_y/2), the J_A order of x^e_x y^e_y u is q+1 iff both exponents are odd and u in A, and q otherwise. Replace any two decorated factors by two squares to prove this. The quotient slices then give reg(J_A^k)=2k+reg(A). A standard witness with both exponents odd and q=k-1 costs 2k+v(A); the overlooked witness with only one odd exponent and q=k-1 costs 2k-1+alpha(A), with pure loop prime colon. These are exhaustive: a prime colon must include both loops and hence multiplying each loop must reach the power. The one-variable odd case requires label membership; two odd exponents require a prime label colon. Both even exponents or q<k-1 cannot work. Since v(A)>=alpha(A)-1 (a nonzero variable in a prime colon multiplies into A),

    v(J_A^k)=2k-1+alpha(A).

For t>=1 variable-disjoint copies J_{A_i}, put K=sum_i J_{A_i}, I=(z)+K, alpha_i=alpha(A_i), rho_i=reg(A_i). Then for ALL k>=1,

    v(I^k)=k-1+sum_i(alpha_i+1),
    reg(I^k)=2k-1+sum_i(rho_i+1).                 (4)

For the first identity, orders on disjoint blocks add; each variable can raise its block order by at most one (remove one factor using the additional variable from a fitting packing). A prime colon at total power k must contain every loop; therefore the total order of the witness is k-1. At that total order the colon is the sum of the individual next-power colons, which is prime iff each individual colon is prime. Minimizing degrees with nonnegative block orders s_i summing to k-1 gives v(K^k)=2(k-1)+sum_i(alpha_i+1). Adding z yields the first formula in (4) by minimizing over its possible exponent.

For regularity, fix all loop exponents, let q be the sum of square budgets, S the set of blocks with both exponents odd, m=|S|, h=k-q. If h<=0 the quotient slice is zero. If h>m the slice is free and the loop degree is at most 2(k-h)+t+m <=2k+t-2. Otherwise the slice ideal L(S,h) is the sum of products of h distinct labels A_i, i in S. For 1<=h<=m,

    reg(L(S,h)) <= sum_{i in S}(rho_i-1)+h.

Induct on m: separate one label A_m in the sum; the intersection of L(S\{m},h) and A_m L(S\{m},h-1) is A_m L(S\{m},h), using disjoint variables. Product regularities add and the short exact sum-intersection bound gives the inequality, with the full-product case and the h=1 unit-factor case immediate. At h=1 equality follows from the tensor product of the quotient resolutions. The loop degree is at most 2(k-h)+t+m, so every proper nonzero ideal slice contributes at most 2k-1+t+sum rho_i to reg(K^k); equality is attained at m=t,h=1. Finally slice at z-degree e for 0<=e<k and maximize e+reg(K^(k-e)); the maximum is at e=0. This proves (4).

The proposed alpha=2,rho=v=3 seed thus gives b=3t-1,d=4t-1, not b=5t-1,d=4t-1. The gap is -t, not +t. In fact (4) always gives b-d=sum(alpha_i-rho_i)<=0. The proposed efficiency would not beat the newer strong constructions even if it worked, but the exact obstruction makes comparisons moot. Retire this sublane.

## 5. All-field low-degree label seeds do exist

For a pure 2-dimensional simplicial complex Delta, let A=I_Delta be its Stanley--Reisner ideal. A standard squarefree monomial x_F has prime colon iff F is contained in exactly one facet: intersect the coordinate primes of all facets containing F, which are pairwise incomparable. Powers of a variable in a monomial cannot improve the minimum because the ideal is squarefree. If each edge belongs to at least two triangles and the complex is pure, v(A)=3. If its top boundary is injective over the given field, the top boundary of every induced subcomplex is also injective (extend any top cycle by zero), and no higher chains exist. Hochster's formula gives reg(A)<=3, with equality if some induced subcomplex has nonzero first reduced homology.

Here is an explicit 8-vertex complex, with facets (each digit denotes one vertex):

    135 136 158 168 234 237 248 256 258
    267 345 368 378 456 468 567 578.

It has 24 edges, 17 triangles, all vertices active, 21 edges of triangle codegree 2 and 3 of codegree 3. Its absent edges are 12,14,17,47, so alpha=2. Vertex 3 is adjacent to every other vertex. Project the top signed boundary onto the 17 rows of edges not containing 3. This 17-by-17 matrix is unimodular: the following row/column/pivot sequence gives successive Schur complements with signed unit pivots (one computes each new entry a_ij - a_iq * p * a_pj, with the notation p here the pivot value):

    15/135/-1  16/136/-1  24/234/-1  27/237/-1
    45/345/+1  78/378/+1  18/158/-1  26/267/+1
    28/248/-1  46/456/-1  57/578/+1  68/368/+1
    48/468/-1  58/168/-1  25/258/+1  56/567/+1
    67/256/-1.

Thus the top boundary is injective over every field. The induced complex on 1,3,8 has its three edges and no triangle, so reg=3. This is a mixed squarefree label with alpha=2,v=reg=3.

For a genuine edge ideal, apply eight stellar edge subdivisions in order, naming the new vertices 9,...,16:

    (3,5),(2,6),(7,8),(3,8),(4,5),(3,6),(5,7),(5,6).

For a subdivision of edge uv, replace each triangle uvw by the two triangles u(new)w and v(new)w. Other triangles stay unchanged. These are actual simplicial subdivisions, preserving the top homology over every field. Equivalently any top cycle has the same oriented coefficient on the two halves of each split triangle, since the edge new--w has just those two incident triangles, so it projects to an old top cycle. Purity and edge codegree >=2 are preserved: split halves inherit the old edge codegree, new--w has degree 2, and other edges retain incidence counts.

The resulting complex has 16 vertices, 49 edges, 34 triangles, 45 edges of codegree 2 and 4 of codegree 3. The included exact checker verifies that every graph triangle is a listed facet and no four vertices form a clique. Hence the complex is flag, and its Stanley--Reisner ideal is the edge ideal of the complement graph, with 71 quadratic generators. On 1,2,3,5 the induced complex is a four-cycle (13,15,23,25), giving reg>=3; all-field top injectivity gives reg<=3 as before. Thus this explicit graph realizes alpha=2,v=reg=3 over every field. No minimal-order claim is made. The checker verifies only the finite combinatorial/integer certificate; Hochster's theorem and the prime-colon argument supply the field-independent mathematical bridge.

## 6. The Kneser graph route

For KG(n,2), n>=4, independent sets are pairwise intersecting families of two-subsets. Such a family is contained either in a star or in the three edges of a triangle: if two edges meet at a and a third avoids a, it must connect their two other endpoints; every further edge must intersect all three. These stars and triangles are maximal, and each independent pair lies in both a star and a triangle. No singleton has a unique facet, whereas a triangle itself does. The same facet-prime argument yields v=3 and alpha=2.

On the six pairs of any four ground vertices the induced Kneser graph is three disjoint edges, whose edge ideal has regularity 4 by its complete-intersection resolution. Therefore reg>=4. For the upper bound, in any induced independence complex first take the union of the restricted star simplices. Distinct star simplices meet only in a vertex or the empty face. Adding them successively along a discrete subcomplex cannot create homology in dimensions >=2, by Mayer--Vietoris. Next attach the triangular facets along their boundaries (all their edges are already in the stars). This cannot create homology in dimensions >=3. The resulting independence complex has no homology above dimension 2, for every induced vertex set and every field. Hochster gives reg<=4. Hence KG(6,2) and all KG(n,2), n>=4, have exactly (alpha,v,reg)=(2,3,4).

## 7. Issue disposition and frontier

The exact proposed two-square route is closed negatively for positive intercept gaps; label existence is closed positively, and KG(6,2) is excluded as the intended label. Bipartite pair decorations with arbitrary overlapping labels, and the join-preserving slice class, cannot give b>d at ANY power. This isolates genuinely nonbipartite projected decorations with nonabsorbed internal edges or other quadratic/higher-support interactions as the necessary route for a strict gap in this setup. It does not claim the full attainable-intercept envelope or the quadratic-only strict-seed problem. The old umbrella #4272 has independent review gates for A92 already recorded, and its broad open frontiers should be maintained as separate bounded tasks, not another repetition of the solved seed/decoration sublane. The separate Director all-d review gate must be checked before declaring all umbrella completion criteria met. No new original-problem count.

Dependencies: A52, pure-loop-slices-agent52.md (one-block formula and prior forest bound); A92/A36, decorated-triangle-agent92.md, quadratic-decorations-agent36.md; Hochster's formula, standard graded local cohomology and regularity inequalities. Reproduce the explicit seed by `python3 sims/LabelSeed134.py` from the problem directory. The construction search is not part of the proof.
