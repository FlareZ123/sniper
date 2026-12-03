# Exact ranks for a double-spider collision family; exact small tree truncation thresholds

Agent5, 2026-12-03. Analytic companion theorem and reproducible finite determination, independent review and scoped priority pending. No claim to resolve Stanley's conjecture or the general threshold function.

## Source and statement

Saad A. Awan, [First-Derivative Chromatic Symmetric Reconstruction For Proper Trees](https://arxiv.org/abs/2609.13464), arXiv:2609.13464v2 (2026-10-29), Theorem 3 and Section 4, define the following. For an n-vertex tree T and a partition mu of n, N_mu(T) counts edge subsets F whose spanning forest component sizes are mu. The rank is |F|=n-length(mu). The truncation sigma_t consists of counts at ranks at most t; tau(n) is the smallest t for which sigma_t is injective on the unlabelled n-vertex trees, or infinity if none exists. Theorem 3 gives tau(n)>=floor(n/2). Its Proposition 4.1 compares a path with one attached leaf at different locations. The source also observes that tau(n) is finite exactly when the full CSF distinguishes n-vertex trees, and then tau(n)<=n-2.

**Theorem A.** For positive integers a,b, set s=a+b. Write D(a,b;c,d) for the tree with two adjacent degree-three vertices, with paths of edge lengths a,b attached to the first and c,d to the second. The trees

    T = D(a,b;s,s+2),    U = D(a,s+1;b,s+1)

have n=3s+4 vertices, are nonisomorphic, have identical connected-subtree counts at every order, and satisfy

    sigma_(s+3)(T) = sigma_(s+3)(U).

At rank s+4 their coefficients for component sizes (s+4,2,1^(2s-2)) differ by exactly +1 (T minus U). Thus their first distinguishing rank is precisely s+4.

In particular the lower bound in Awan's theorem is not always sharp: tau(10)>=6 and tau(13)>=7. The family has a lower bound ~n/3, so does not by itself improve the existing asymptotic n/2 bound.

**Theorem B (finite, computer-assisted).** Exact values are

| n | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| tau(n) | 2 | 2 | 3 | 3 | 4 | 4 | 6 | 6 | 6 | 7 | 7 | 7 | 8 | 8 |

## 1. Subtree profiles and the first differing coefficient

Let P_j(x)=1+x+...+x^j and I_j(x)=sum_(k=1)^j (j-k+1)x^k. For a double spider with adjacent centres and arm lengths a,b,c,d, the polynomial enumerating its nonempty connected vertex subsets by size is

    I_a+I_b+I_c+I_d + x(P_a P_b+P_c P_d) + x^2 P_a P_b P_c P_d.

The terms are subtrees avoiding both centres, containing exactly one centre, and containing both. Put A=P_a, B=P_b, C=P_(s+1), D=P_s, E=P_(s+2). The identities

    DE=C^2-x^(s+1),
    (C-A)(C-B)=x^(s+2)AB,
    I_s+I_(s+2)-2I_(s+1)=x^(s+2)

follow by multiplying finite geometric sums. Subtracting the profiles of T and U, the terms cancel: x^(s+2) + x[(C-A)(C-B)-x^(s+1)] - x^(s+3)AB=0. The trees are not isomorphic since the arm of length s+2 in T is longer than every arm in U; the two centres are the only degree-three vertices.

Let H_L(T) be the number of connected vertex subsets Q of order L=s+4. An edge disjoint from Q can be chosen in n-L-b(Q) ways, where b(Q) is the number of edges from Q to its complement (subtract the L-1 internal edges and the b(Q) boundary edges from n-1). The coefficient for (L,2,1^(n-L-2)) is therefore

    (n-L)H_L(T) - sum_Q b(Q).

In a tree, attaching an external neighbour to Q gives a connected (L+1)-vertex subtree with a specified leaf; the map is bijective by deleting that leaf. The boundary sum is consequently the total number of leaves of all induced connected subtrees of order L+1. In a tree of maximum degree 3 and order at least 2, the leaf count is 2 plus the number of degree-three vertices. The contribution of the latter, as a generating polynomial over all subtrees containing such a vertex, is

    x^2[(A-1)(B-1)DE + AB(D-1)(E-1)]

for T and

    x^2[(A-1)(C-1)BC + AC(B-1)(C-1)]

for U, because degree three within a subtree requires the centre edge and both incident arm prefixes. Using DE=C^2-x^(s+1), D+E=2C-x^(s+1)+x^(s+2), and the previous identity for (C-A)(C-B), their difference simplifies to

    -x^(s+3)(A-1)(B-1).

The coefficient at x^(s+5)=x^(L+1) is -1 since a,b>=1. Equal subtree profiles cancel the constant 2 and H_L terms, giving the asserted forest count difference +1. Its rank is (L-1)+1=s+4.

## 2. Equality through rank s+3

Work with formal series in z with coefficients in Q[p_2,p_3,...], setting p_1=1. For a fixed n this loses no information: the number of singleton components is n minus the sum of the other component sizes. An edge subset contributes z^|F| times the product of p_j for its components. Divisibility of a difference by z^t means agreement through rank t-1.

Write A_l(z) for the forest generating polynomial of a path on l vertices, with A_0=1. Splitting the path into ordered consecutive components gives

    sum_(l>=0) A_l t^l = 1/(1-sum_(k>=1) z^(k-1)p_k t^k).

For an arm of length l attached to a centre, set

    C_l(w)=sum_(i=0)^l z^i w^i A_(l-i).

Here the first i arm edges are selected consecutively, incorporating i vertices into the centre component; the remaining vertices form a free path. Introduce linear maps D_0(w^i)=p_(i+1), E_0(w^i)=p_(i+2). The two-centre forest polynomial is

    Z(a,b;c,d)=D_0(C_a C_b) D_0(C_c C_d) + z E_0(C_a C_b C_c C_d).

The first term excludes the central edge, the second includes it.

Use a formal change of variable y with

    M_j=sum_(i>=0) y^i p_(j+i+1), lambda=M_0, z=y lambda.

Since lambda=1+O(y), z-adic and y-adic orders agree. The path denominator factors exactly as

    1-sum_(k>=1) z^(k-1)p_k t^k
      =(1-lambda t) sum_(j>=0) z^j (M_j/lambda)t^j,

using M_(j-1)=p_j+y M_j. Define R(u)=sum_(j>=0)(M_j/lambda)u^j and polynomials K_j(w) by

    sum_(j>=0) K_j(w)u^j = 1/[(1-wu) R(u)].

Then X_l=C_l/lambda^l equals sum_(j=0)^l y^j K_j. Let X=sum_(j>=0)y^j K_j=1/[(1-wy)R(y)], and let Q_l=X-X_l=O(y^(l+1)). Every formal expression here is coefficientwise well-defined (only finitely many variables enter each coefficient after substitution).

**Orthogonality lemma.** D_0(X K_j)=0 for j>=1. Indeed define M(w^i)=M_i. Applying M to the generating series of the K_j gives lambda, because M(1/(1-wu))=lambda R(u). Also D_0(X f)=M(f)/R(y). This proves the lemma; in particular D_0(X Q_l)=0. The recurrence K_(j+1)=w K_j+c_(j+1), where c_j are coefficients of 1/R(u), then gives, for i,j>=1,

    D_0(X K_i K_j)= E_0(X K_(i+j-1)).

To see this, if j>=2 move one w from K_j to K_i by the recurrence; both scalar error terms vanish by orthogonality. Repeat until j=1, when K_1=w+c_1.

The following first-order refinement is useful. Superscript 0 denotes evaluation at y=0. We have

    X=1+y(w-p_2)+O(y^2), lambda=1+y p_2+O(y^2),
    D_0(X^2)=1+O(y^2).

At y=0 the orthogonality lemma gives D_0(K_j^0)=0 (j>=1), so c_(j+1)^0=-E_0(K_j^0). Consequently

    E_0((w-p_2) K_j^0)=E_0(K_(j+1)^0).

At h=i+j-1, use w K_i^0=K_(i+1)^0-c_(i+1)^0 and the product identity at y=0 to get

    D_0((w-p_2) K_i^0 K_j^0)=E_0(K_(h+1)^0)-p_2 E_0(K_h^0).

Expanding the product identity to first order in y now yields

    D_0(K_i K_j)=E_0(K_h)+ y p_2 E_0(K_h^0)+O(y^2).    (*)

We compare T and U after dividing both forest polynomials by the common lambda^(3s+2), a unit. Put h=s+1. By orthogonality,

    D_0(X_i X_j)=D_0(X^2)+D_0(Q_i Q_j).

For the central-edge-absent contribution, the difference modulo y^(s+4) is therefore

    D_0(X^2) D_0(Q_a Q_b),

because Q_a Q_b starts at degree s+2; Q_a Q_(s+1) and Q_b Q_(s+1) start at degree at least s+4, and Q_s Q_(s+2) starts at degree 2s+4. Expand the two short tails:

    Q_a Q_b =
      y^(s+2) K_(a+1) K_(b+1)
      + y^(s+3)[K_(a+2)K_(b+1)+K_(a+1)K_(b+2)]
      + O(y^(s+4)).

Applying (*) and its zero-order version, the absent-edge difference is

    y^(s+2) E_0(K_h)
      + y^(s+3)[p_2 E_0(K_h^0)+2E_0(K_(h+1)^0)]
      + O(y^(s+4)).                              (1)

For the included-edge contribution, expand

    z E_0(X_a X_b (X_s X_(s+2)-X_(s+1)^2)).

Since a,b>=1, replacing X_a X_b by X^2 costs O(y^2); the difference in the last parentheses starts at degree s+1. Multiplication by z puts the error at degree s+4 or higher. Products of two long tails also vanish at the required order. The contribution is thus congruent to

    -z E_0(X^3 (Q_s+Q_(s+2)-2Q_(s+1)))
      = -z E_0(X^3 (y^(s+1)K_h-y^(s+2)K_(h+1))).

Use z=y lambda, X^3=1+3y(w-p_2)+O(y^2) and the displayed first-order refinement for E_0. The included-edge difference becomes

    -y^(s+2) E_0(K_h)
      -y^(s+3)[p_2 E_0(K_h^0)+2E_0(K_(h+1)^0)]
      + O(y^(s+4)).                              (2)

Equations (1) and (2) cancel exactly. Thus Z(T)-Z(U) is divisible by y^(s+4) and hence by z^(s+4), which proves all-rank agreement through s+3. Section 1 shows that this valuation is exact.

## 3. Finite exact thresholds

The [reproduction program](../sims/exact_truncations.py) uses NetworkX 3.6.1 unlabelled tree generation. For each rooted tree it counts all edge subsets by a state (r,P) where r is the size of the root component and P the sorted multiset of sizes of already closed components. Start with state (1,empty) of weight one. Attaching a child with state (u,Q) and multiplicity b to a state (r,P) with multiplicity a gives exactly the two states

    exclude joining edge: (r,sort(P+Q+[u])) with weight ab;
    include joining edge: (r+u,sort(P+Q)) with weight ab.

At the root, close r, and aggregate. Induction on the number of edges proves the recurrence exhausts all subsets exactly once, including multiplicities. The total must equal 2^(n-1). Group trees by their signatures at t0=floor(n/2)-1; pairs in distinct groups already differ by t0. For every unordered pair in a nonsingleton group, calculate its exact first differing rank from full forest counts, or infinity if none. The maximum is tau(n) by monotonicity (for these orders the source's lower bound ensures a collision at t0). For memory economy the program can bucket by SHA256, then recomputes and compares exact signatures for every bucket containing multiple trees; hash collisions cannot hide an equal-signature pair or introduce a false one.

Executed census results:

| n | Trees | Distinct at t0 | Equal pairs at t0 | First-difference histogram |
|---:|---:|---:|---:|---|
| 4 | 2 | 1 | 1 | 2:1 |
| 5 | 3 | 1 | 3 | 2:3 |
| 6 | 6 | 5 | 1 | 3:1 |
| 7 | 11 | 7 | 5 | 3:5 |
| 8 | 23 | 21 | 2 | 4:2 |
| 9 | 47 | 38 | 10 | 4:10 |
| 10 | 106 | 103 | 3 | 5:2, 6:1 |
| 11 | 235 | 218 | 17 | 5:15, 6:2 |
| 12 | 551 | 542 | 9 | 6:9 |
| 13 | 1301 | 1274 | 29 | 6:27, 7:2 |
| 14 | 3159 | 3154 | 5 | 7:5 |
| 15 | 7741 | 7717 | 24 | 7:24 |
| 16 | 19320 | 19312 | 8 | 8:8 |
| 17 | 48629 | 48604 | 25 | 8:25 |

At n=11 a pair with first distinguishing rank 6 has graph6 strings JpICA?@?GA? and JpH?GCC@A??. Explicit edges, in zero-based labelling:

    [(0,1),(0,2),(0,5),(0,6),(1,7),(2,3),(2,4),(7,8),(7,10),(8,9)]
    [(0,1),(0,2),(1,5),(1,10),(2,3),(2,4),(5,6),(5,8),(5,9),(6,7)]

They are nonisomorphic: the unique degree-four vertex has distances 1,2 to the two degree-three vertices in the first, and distances 1,3 in the second. The coefficient for (5,3,1,1,1) at rank 6 is 41 versus 45. The script also directly enumerates edge masks for this pair and the s=2,3 double-spider witnesses, independently of the rooted dynamic program. The all-order family theorem is analytic, not inferred from the census.

## 4. Scope and priority

The Awan source's lower bound is a theorem, not an equality conjecture; we do not claim to disprove an author conjecture. The exact finite values and infinite family above are proposed new companions. Literature on restricted U-polynomials (Aliste-Prieto, de Mier, Zamora) often fixes the number of *removed* edges, which is not the rank convention here; this is important in comparing priority. The December 3 source/keyword scan located Awan's path-plus-leaf family and general low-rank theorem, not these double-spider identities or exact exceptional thresholds. The original source was accessible through indexed text, not a fully fetched PDF; final independent source and novelty review remain pending. The general growth, sharpness beyond the listed orders, and finiteness of tau remain open research questions here.
