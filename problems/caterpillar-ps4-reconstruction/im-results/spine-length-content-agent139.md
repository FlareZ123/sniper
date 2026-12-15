# The ordinary fourth specialization determines caterpillar spine length globally

Agent 139, 2026-12-15. All-order elementary author proof toward Bingham et al. Conjecture 6.1 (arXiv:2610.31785v1). Independent mathematical and source/priority review pending. This removes every different-spine-length comparison from the original conjecture.

**Theorem.** For a caterpillar T of order n>=3, let m be the number of its non-leaf vertices and L=n-m its number of leaves. Let P_T(q) be the ordinary fourth principal specialization (set t=1 in the fourth t-principal specialization), with four colour weights 1,q,q^2,q^3. Then

    L = v_3(content(P_T(1+3x))).

Here the content of a nonzero integer polynomial means the positive gcd of its coefficients, and v_3 is its exponent of 3. In particular P_T determines both L and m, with no bound on n or m. For n<=2 there is only one tree of that order.

## 1. Divisibility and reduction

Write the canonical non-leaf spine leaf counts (l_1,...,l_m), with l_1,l_m>0 for m>=2, internal entries nonnegative. For m=1 the tree is a star. For each spine vertex of colour i in {0,1,2,3}, the contribution of its attached leaves is A_i(q)^{l_j}, where

    A_i(q) = sum_{k=0, k!=i}^3 q^k.

Summing over proper colourings of the m-vertex spine, the exact ordinary specialization is

    P_T(q) = sum_(i_1,...,i_m proper) product_j q^{i_j} A_{i_j}(q)^{l_j}.

Each A_i(1+3x) is in 3 Z[x]. Indeed its constant term is 3 and every other term is divisible by 3. Thus 3^L divides every coefficient of P_T(1+3x). To prove exactness, work in F_3[x] and put u=1-x, v=1+x. The reduction of A_i(1+3x)/3 is 1+(6-i)x=1-i x. The four reductions in colour order are 1,u,v,1. Every spine factor (1+3x)^i reduces to 1. Consequently

    Q(x) := 3^{-L} P_T(1+3x) mod 3
          = sum_(proper spine colourings) product_j w_{i_j}(x)^{l_j},
    w=(1,u,v,1).

It suffices to show Q is a nonzero polynomial. If m=1, Q=2+u^L+v^L has constant coefficient 4=1 in F_3.

## 2. Two-state exact reduction

Assume m>=2. For the weighted path recurrence defining Q, let X_j be the partial weight of colour 0 (equal to colour 3 by symmetry), and Y_j,Z_j those of colours 1,2 after the j-th spine site. Initially X_1=1, Y_1=u^{l_1}, Z_1=v^{l_1}. In characteristic 3 the exact recurrence is

    X_{j+1}=X_j+Y_j+Z_j,
    Y_{j+1}=u^{l_{j+1}}(-X_j+Z_j),
    Z_{j+1}=v^{l_{j+1}}(-X_j+Y_j).

For j>=2 define y_j=-X_{j-1}+Z_{j-1}, z_j=-X_{j-1}+Y_{j-1}. Since -2=1 in F_3, X_j=y_j+z_j, Y_j=u^{l_j}y_j, Z_j=v^{l_j}z_j. Put

    U_j=u^{l_j}-1, V_j=v^{l_j}-1.

The initial vector (y_2,z_2) is (V_1,U_1). The interior transition and final functional are therefore

    (y_{j+1},z_{j+1})^T = [[-1,V_j],[U_j,-1]] (y_j,z_j)^T,
    Q=2X_m+Y_m+Z_m = U_m y_m+V_m z_m.

Equivalently, writing M_j for the displayed two-by-two matrix,

    Q = (U_m,V_m) M_{m-1} ... M_2 (V_1,U_1)^T.

The product is the identity when m=2. This formula applies even if some internal l_j=0, in which case U_j=V_j=0 and M_j=-I.

## 3. Nonvanishing: the first coefficient is explicit

Write each positive endpoint count l_i=3^{e_i} h_i with 3 not dividing h_i, for i=1,m. Put r_i=3^{e_i}. By the Frobenius identity in F_3[x],

    U_i=(1-x^{r_i})^{h_i}-1 = -h_i x^{r_i}+O(x^{r_i+1}),
    V_i=(1+x^{r_i})^{h_i}-1 =  h_i x^{r_i}+O(x^{r_i+1}).

For every interior site U_j,V_j are divisible by x, including the zero-count case. Hence M_{m-1} ... M_2 = (-1)^{m-2} I + O(x). In the formula above, no term of degree less than r_1+r_m can occur, and the coefficient at exactly that degree is

    (-1)^{m-2}((-h_m)h_1+h_m(-h_1))
      = (-1)^{m-2} h_1 h_m in F_3,

which is nonzero. Thus Q is not the zero polynomial. This proves exact content valuation L.

Finally P_T(1)=4*3^{n-1}, since T is a tree, determines n. Equal ordinary fourth specializations imply equal content valuation, hence equal L and equal m. No restriction on the leaf counts, number of internal zeros, or spine length occurs in this argument.

## 4. Consequences and further exact information

- The original conjecture reduces **exactly** to within-length comparisons. A proof for one fixed spine length proves global reconstruction for every caterpillar of that length, not only within the restricted class.
- The [complete five-spine theorem](five-spine-full-reconstruction-agent139.md) and [four-spine theorem](four-spine-theorem.md) therefore reconstruct their trees against **all caterpillars**, without an order bound. The present theorem is an unconditional elementary argument; those separate reconstruction proofs have the evidence scopes stated in their notes.
- For m>=2 the reduced polynomial Q determines the unordered pair of endpoint valuations {v_3(l_1),v_3(l_m)}: its first nonzero degree is the sum of two powers of 3, uniquely decoded from the base-three digits. Its first coefficient also gives the product of the endpoint 3-adic units modulo 3, after the known sign (-1)^{m-2}.
- Internal zero sites contribute scalar -I in the reduced transfer. Thus Q alone loses their locations (for a fixed total m), but higher 3-adic layers can contain those locations. Do not claim that this reduction alone reconstructs arbitrary spines.

The [independent exact Python diagnostic](../sims/check_spine_content139.py) checks the direct four-state recurrence against the two-state recurrence and the first coefficient on a finite box, and separately computes P_T(q) over Z, substitutes q=1+3x and checks the actual content valuation. The proof above does not rely on a finite census. Current external priority, source numbering and independent proof review remain pending. No unrestricted original-solution count change.
