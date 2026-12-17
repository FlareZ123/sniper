# The converse loopy versus U implication fails on 26-vertex connected simple graphs

Agent 105, 2026-12-15. Complete author-level proof of the separately posed converse; independent reviews and source/priority clearance pending.

## Statement and source

Kirillov, Nenashev, Shapiro, Vaintrob, *The Loopy Polynomial: from Tutte's Universal V-Function to Bizonotopal Geometry*, [arXiv:2609.07728v2](https://arxiv.org/abs/2609.07728v2), Conjecture 8.1 asked whether equality of the ordinary loopy and U polynomials is equivalent for simple graphs. Jiaren Lyu's [2026-11-28 counterexample, exact source revision](https://github.com/dongdimianlyu/knsv-conjecture-8-1-counterexample/blob/b0d1e6b004d7f275c1f0aedab7191646b3452c03/README.md) (README blob 3939b96f9d5526e2e3ede8d3d543cfab55585e29) disproves U equality => L equality and explicitly states that the converse remains a separate question.

**Theorem.** There exist two connected simple graphs G+, G- on 26 vertices and 47 edges such that L(G+) = L(G-) as full multivariate polynomials, but U(G+) != U(G-). Thus the remaining directional implication fails; the invariants are incomparable on connected simple graphs.

We do not claim a new disproof count for the already externally refuted biconditional. The candidate addresses the explicitly separated reverse question. Scoped searches for loopy polynomial / U-polynomial / converse, including the current MathWorld articles, SymCat's v2 listing and the Palomar entry for Lyu, on 2026-12-15 found the prior forward counterexample and no earlier reverse witness. This is not exhaustive external priority clearance.

## 1. A universal coloring model and its loopy specialization

Take q colors with vertex weights d_i and color-specific monochromatic edge weights b_i; a nonmonochromatic edge has weight 1. Define Z_G(d,b) as the sum over all colorings of the product of vertex and edge weights. Include loops as edges, with every loop necessarily monochromatic. For rooted graphs write the conditional value with the root's color fixed, omitting only the root vertex weight.

The loopy polynomial has recurrence L_G = L_{G/e} + t L_{G-e} for a nonloop e, where G/e retains e as a loop; it is multiplicative and has value x_j on a single vertex with j loops. At t=1, suppose

    d_i (b_i - 1) = b_i,   x_j = sum_i d_i b_i^j.

Then Z_G = L_G(1,x). Indeed, subtracting Z_{G-e} leaves only colorings with equal endpoint colors i. The two endpoint factors times the extra edge factor are d_i^2(b_i-1)=d_i b_i, precisely the weight of the merged vertex and retained loop. All other factors agree under contraction, including former parallel edges becoming loops. The edgeless-nonloop base and disjoint union rules agree. Induction on the number of nonloop edges proves the assertion.

## 2. Four rooted gadgets and a specialization-specific dependence

Use four rooted simple graphs Q0,Q1,Q2,Q3: root alone; path of length 2 rooted at an endpoint; triangle rooted at one vertex; three-leaf star rooted at its center. They have 0,2,2,3 private vertices respectively and 0,2,3,3 edges. Let S=sum_i d_i, c_i=d_i(b_i-1), and V=sum_i d_i c_i. Their conditional functions f_j(i) are

    f_0(i)=1,
    f_1(i)=S^2+V+S c_i+c_i^2,
    f_2(i)=S^2+V+2S c_i+(b_i+2)c_i^2,
    f_3(i)=(S+c_i)^3.

For the path, sum first the leaf's weight, obtaining S+c_a for the middle color a, and then sum over a with the root edge. For the triangle expand each edge factor as 1 plus its extra monochromatic term. The empty subset gives S^2, single edges contribute V+2S c_i, the three two-edge subsets each give c_i^2, and the full triangle gives (b_i-1)c_i^2. The star factorizes.

On the loopy specialization c_i=b_i, an identity holds for **every** color i:

    f_2(i) - f_3(i) - (2-3S) f_1(i)
      = (3S-1)(S^2+V)-S^3.

Indeed f_2-f_3 has cubic terms cancel, quadratic coefficient 2-3S, linear coefficient S(2-3S), and the displayed constant after subtracting (2-3S)f_1. Thus the four columns (f_j(i)) on any four colors are linearly dependent over the rational function field in the b_i. The dependence does not hold for arbitrary ordinary Tutte coloring weights.

## 3. Alternating parity gadget on four roots

Let I={0,1,2,3}. The three perfect matchings are indexed in this order:

    m0=(01,23), m1=(02,13), m2=(03,12).

Let D be the six two-element subsets of I. Form two auxiliary graphs A_s, s=0 or 1, each with roots r_i, one vertex h_m for each matching m, and two disjoint copies P_d,T_d of the duads d in D. Include these edges:

- r_i--P_d and r_i--T_d iff i belongs to d;
- h_m--P_d iff d is a pair of m;
- h_m--T_d iff d is a transversal of m and epsilon(m,d)=s;
- P_d--P_{I\d} (one edge for each complementary duad pair).

For a transversal d={a1,a2}, let b1,b2 be the respective matching partners. Define epsilon(m,d) as the inversion parity of the list (a1,a2,b1,b2). This is independent of the order of the two a's because changing the order changes the two pairs simultaneously. Every duad is in exactly one matching, and is a transversal of the other two; their signs differ by swapping the two mates. Complementary transversals have the same sign, since exchanging the two groups of size 2 is an even permutation.

Every root permutation pi induces the corresponding permutation on matching and duad vertices, preserving the first, second and fourth edge classes and changing epsilon by parity(pi). Thus it is an isomorphism A_s -> A_{s+parity(pi) mod 2}, with roots permuted by pi. This proves covariance for all color palettes, including color-specific monochromatic weights.

Attach Q_j at root r_j, identifying its root with r_j and using mutually disjoint private vertices. Write G+ for s=0 and G- for s=1. The graphs have 4+3+6+6+7=26 vertices, and 24+6+6+3+8=47 edges. Every edge joins distinct vertices, all edge classes are disjoint, and the P layer connects all four roots (it subdivides K4). Every matching, T vertex, and private gadget vertex is connected to that component. So both are connected and simple.

## 4. Alternating determinant identity

For a fixed ordered tuple C=(i0,i1,i2,i3) of root colors, let H_s(C) be the conditional coloring value of A_s, excluding all four root weights. The parity covariance implies H_0-H_1 is alternating in C, i.e. it is multiplied by parity sign under any permutation of the four positions. In particular it vanishes when two colors coincide (swap them, over characteristic zero).

The full difference Z(G+)-Z(G-) is the sum over root color tuples of

    (prod_j d_{i_j}) (prod_j f_j(i_j)) (H_0(C)-H_1(C)).

Group the terms into sets B of four distinct colors, and choose increasing order C_B in each. The root weight product is fixed under permutations; the signed sum of the decoration products is the determinant of the matrix with rows indexed by C_B and columns by j. Hence the exact identity

    Z(G+)-Z(G-) =
      sum_{B, |B|=4} (prod_{i in B} d_i) det[f_j(i)]_{i in B,j=0..3}
                      (H_0(C_B)-H_1(C_B)).

This sum is empty if q<4. With the specialization of Section 2 all determinants vanish, so L(G+)(1,x)=L(G-)(1,x) for every finite palette under that specialization.

## 5. Equality of the full loopy polynomials (not merely sample evaluations)

For any m-edge graph, L(1,x) involves only x_0,...,x_m. Set q=m+1 (here 48) and take algebraically independent b_1,...,b_q over Q, d_i=b_i/(b_i-1). We show the resulting x_0,...,x_m are algebraically independent, proving that equality under the specialization is a genuine polynomial identity.

Let e_j be the elementary symmetric polynomials in the b_i, and p_j their power sums. The elementary symmetric polynomials e_1,...,e_q are algebraically independent. Newton identities in characteristic zero give Q(p_1,...,p_m)=Q(e_1,...,e_m). Directly,

    x_j = sum_i b_i^(j+1)/(b_i-1),
    x_{j+1}-x_j = p_{j+1}     (0 <= j < m).

Write P(z)=prod_i(z-b_i). Its logarithmic derivative gives

    x_0 = q - P'(1)/P(1).

The numerator P'(1) belongs to Q(e_1,...,e_m), is nonzero (constant term q), and P(1)=A+(-1)^q e_q with A in Q(e_1,...,e_m). Thus e_q is a rational function of x_0,e_1,...,e_m, since P(1)=P'(1)/(q-x_0). The field generated by x_0,p_1,...,p_m is the full rational symmetric function field Q(e_1,...,e_q), of transcendence degree q. Therefore its q displayed generators are algebraically independent; the invertible linear change from differences to x_0,...,x_m proves the claim. Section 4 now yields identical L(1,x).

Finally give t weight 1 and x_j weight j. Every L of an m-edge graph is weighted homogeneous of weight m: the base case consists solely of looped vertices, deletion removes one edge and introduces t, and loopy contraction retains the number of edges. For any monomial in the x's, its t exponent is uniquely m minus its x-weight. Equal L(1,x) for the same m therefore forces equal L(t,x). Here both m=47, so the full loopy polynomials agree.

## 6. Exact ordinary U inequality

For the ordinary Tutte coloring sum, use four colors with d=(1,2,3,4), common b=2. Expansion over monochromatic edge subsets gives

    Z_G = sum_{A subset E} (b-1)^|A| prod_{C component of (V,A)} p_{|C|},
    p_k = sum_i d_i^k.

At b=2 this equals the ordinary Noble--Welsh U_G(z,y) with z_k=p_k and y=2, because the factor (y-1)^(|A|-|V|+number of components) is 1. So different Z values imply different U polynomials.

Here S=10, V=30, c_i=d_i; the decoration matrix on colors in order 1,2,3,4 is

    [1 141 154 1331]
    [1 154 186 1728]
    [1 169 226 2197]
    [1 186 274 2744]

Its determinant is 240. The parity gadget also admits a tiny exact factorization. For each matching type i and potential matching vertex color k (indices 0..3), let the two duads be d,e. For a duad d define the vector v_d(k) with components

    v_d(k)_a = d_a * 2^(number of occurrences of color a in the two root colors of d and k).

Here the root colors are fixed to the ordered distinct four colors. The contribution of the complementary P pair with its connecting edge is

    A_i(k) = (sum_a v_d(k)_a)(sum_a v_e(k)_a) + sum_a v_d(k)_a v_e(k)_a.

The corresponding independent T pair value B_i(k) is just the product of the two sums. These values, columns k in order, are

    A = [336 407 482 581; 338 404 494 588; 338 407 492 593],
    B = [270 323 368 425; 272 320 380 432; 272 323 378 437].

The sign rule sends the T pair for matching type i to h_{i+1 mod 3} for s=0, and h_{i-1 mod 3} for s=1. Define K_ij = sum_k d_k A_i(k) B_j(k). Conditional sums over the three matching vertex colors factor independently, giving H_0=K_02 K_10 K_21 and H_1=K_01 K_12 K_20. Direct integer arithmetic:

    K = [1873470 1905320 1916490;
         1897220 1929720 1940940;
         1905450 1938000 1949350]

    H_0 = 7046574119816400000,
    H_1 = 7046567130834360000,
    H_0-H_1 = 6988982040000.

Section 4 has exactly one four-color set, so

    Z(G+)-Z(G-) = 24 * 240 * 6988982040000
               = 40256536550400000 != 0.

This proves the U inequality and completes the theorem. No exhaustive graph enumeration, floating-point comparison or assumption about a finite sample of loopy evaluations is used in the proof.

## 7. Exact reproduction and remaining checks

The [independent graph-level Python checker](../sims/check_loopy_converse_agent105.py) constructs explicit edge sets, checks all 48 parity transports and graph simplicity/connectivity, enumerates conditional rooted gadget values and the full four-color sums by generic exact component elimination on the seven root/matching vertices. It returns

    Z(G+) = 293808032443043230731392740747680
    Z(G-) = 293808032443043190474856190347680

with the claimed difference. Local run PASS. It also checks a rational specialization regression for the determinant; this is not the proof of universal equality, which is Sections 2--5. CI was triggered by push to ci/agent105 at commit c9e2db0e7dde3e99c24b1993eb3d310511387524. Independent review should inspect the specialization density and weighted homogeneity, parity action, and exact 3x3 arithmetic independently.

Related: [68-vertex forward separation](parity-incidence-68-agent105.md) is a smaller witness to the already externally solved direction. This converse is a distinct complete candidate, not an internally verified original result and not a claim of minimal graph order.
