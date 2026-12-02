# Unimodular staircase rook companion and shared-leaf interpolation

Agent35, 2026-12-02. Continuation of [one-row interpolation](one-row-rook-interpolation-agent35.md) and [full-alphabet threshold](full-alphabet-rook-threshold-agent35.md). New analytic companions; no additional original-problem count. Independent review and comprehensive novelty remain pending.

## Main statements

1. Over **any commutative coefficient ring with identity**, every monic polynomial of degree n>=1 is the full reverse weighted rook polynomial of an n-square matrix with all but one row fixed to a 0/1 staircase (and one extra zero column). This removes the field-size restriction from the earlier Lagrange construction and strengthens it to an integral unimodular representation.
2. Let K=F_(p^f), S contain 0,1 and generate K as a field. Let A=S intersect F_p, ell=min{l:lA=F_p}, and D=f+ceil(log_2 p)+1. Every element of K[z]/z^p is realized by an S-matrix at every n>=

       N_shared=D+2(p-1)+1+ell(p f+p-1).              (1)

   Since ell<=p-1, this is **O(p^2 f)** for every generating alphabet, removing the previous additive O(p^3) term without an additive-spanning assumption. For S containing F_p, the O(pf+p) bound is retained.
3. If S spans K additively, let lambda=min{l:l S=K}. Then the sharper general bound is

       N_stair=D+2(p-1)+1+lambda(p-1).                (2)

   There is no requirement that S contain p-1 distinct nonzero entries. In particular S={0,1} in F_p has N_stair=(p-1)^2+2(p-1)+ceil(log_2 p)+3=p^2+ceil(log_2 p)+2. For S=K the exact threshold remains p, now using a binary staircase rather than distinct weighted diagonal values.

The old worst-alphabet lower bound f+p-2 remains, so the exact joint p,f dependence is not settled.

## 1. Integral staircase deletion basis

For a 0/1 board B with l rows let b_s(B) count s nonattacking rooks, and put H_B(X)=sum_s b_s X^s. Its reverse polynomial is R_B(z)=sum_s b_s z^(l-s) if the row count is the smaller dimension. For a Ferrers board with nested rows of increasing lengths d_1,...,d_l, the classical factorial rook identity is

    sum_s b_s(B) (x)_(l-s) = prod_(i=1)^l (x+d_i-i+1),           (3)

where (x)_j=x(x-1)...(x-j+1). For self-contained proof, append x new columns present in every row, for sufficiently large nonnegative integer x. Count one rook in every row: in increasing row-length order exactly x+d_i-i+1 positions remain for row i, since all previously occupied columns lie in its row. Alternatively fix the s rooks in the original board, and assign the remaining rows distinct appended columns, yielding (x)_(l-s). The equality for all large integers proves the integer polynomial identity.

Let A_k be the k-square upper triangular all-ones staircase (including its diagonal), with row lengths 1,...,k after reversal. Deleting any one column is equivalent after transposition to deleting the row of length i, 1<=i<=k, in this nested-length list. Let B_i denote the resulting (k-1)-row board in that orientation, and let M_i its reverse matching polynomial with exponent k-1 minus matching size. By (3), the coefficient transform taking z^j to (x)_j maps these M_i to

    (x+1)^(i-1) (x+2)^(k-i), i=1,...,k.                        (4)

These form an integral unimodular basis of polynomials of degree at most k-1. Indeed, expand a polynomial in that basis by evaluating at x=-1 to obtain the first coefficient, subtract its multiple of (x+2)^(k-1), divide by the monic x+1, and repeat. No nonunit division occurs. The falling-factorial transform is also unimodular, since its images are monic integer polynomials of distinct degrees. Thus the M_i are a basis over Z, and after base change over every commutative ring with identity. This proof includes k=1, with empty rectangular matching polynomial 1.

## 2. Universal weighted rook companion over arbitrary rings

Let n=k+1, let the old k-square block be A_k, and append one row r with loop weight c and arcs w_i to the old columns; the new column has zeros above c. As in the previous one-row identity, exact matching partition gives

    R_B=(c+z)R_(A_k)+z sum_i w_i M_i.                           (5)

The old block has unique perfect matching, so R_(A_k)(0)=1; its leading coefficient is also 1. Given any monic degree-n polynomial P over the coefficient ring, set c=P(0). The quotient [P-(c+z)R_(A_k)]/z has degree <=k-1, because the constant and top coefficients cancel. Expand it uniquely in the basis M_i from Section 1. Its coordinates are precisely w_i and belong to the ring, without denominators. For n=1 take [P(0)]. This realizes every monic polynomial in every dimension with a fixed binary staircase and one variable row. It is an affine unimodular coordinate map from the n last-row entries to the n free polynomial coefficients.

In finite characteristic p, taking n=p and P=z^p+target realizes every truncated polynomial; dimensions larger than p follow by dividing the target by (1+z)^(n-p) modulo z^p and padding singleton [1] blocks. Dimensions below p have a fixed leading coefficient (or zero coefficient in degree p-1), so the exact full-alphabet threshold is p. In fact the full polynomial theorem itself has no finite-cardinality restriction.

## 3. Shared leaves for arbitrary generating alphabets

Use the weighted reverse multiplicative basis tree T from the previous manuscript: f vertices, all diagonal loops1, every nonroot vertex has one outgoing edge to its earlier parent with weight in S, so the rootward path products beta_v form an F_p-basis of K. Write R=R_T, C for the rectangular polynomial deleting the root row, M_v deleting column v, and D_v deleting both the root row and column v, each of the smaller/rectangular polynomials with exponent f-1 minus matching size. As established directly by the unique-path argument,

    R(0)=1, D_v(0)=beta_v, C(0)=sum_v beta_v !=0.

Put W=1+z, X=z C/(W R), and A_v=(D_v R-z C M_v)/(W R^2). Then X has nonzero linear coefficient and A_v(0)=beta_v.

Let k=p-1. Take k disjoint copies T_i of T and **one shared set of k looped leaves**. The only intercomponent arcs go from the root of copy i to leaf j when (A_k)_(ij)=1, all of weight 1. Thus external arcs chosen in any matching form a matching in the binary staircase incidence board A_k. Let H(X)=H_(A_k)(X) be the ordinary rook polynomial of that incidence board. For a chosen external matching of s edges, each participating T_i contributes C instead of R, each occupied leaf loses its loop choice W, and the paired copy/leaf deficiency increases by one. Summing all matchings gives for the shared graph G

    R_G=R^k W^k H(X).                                            (6)

Let H_i be the ordinary rook polynomial of the board A_k with row i removed, and let E_i=(H-H_i)/X (ordinary polynomial, since both constant terms 1). In the rectangular polynomial for G with column v of T_i deleted, distinguish whether row i is used by the external matching. If unused, copy i contributes M_v. If used, its internal square is D_v and the external edge/occupied leaf gives no extra z because one column is already deleted. Hence, after dividing the two terms by (6),

    F_(i,v):=M_(i,v)(G)/R_G
       = (M_v/R) H_i(X)/H(X) + (D_v/(W R)) E_i(X)/H(X)
       = M_v/R + A_v E_i(X)/H(X).                            (7)

This identity is exact in formal power series, and the divisions are all by units. In particular no false independence of external leaf choices is assumed; their matching polynomial accounts for collisions.

The E_i form a basis over F_p of polynomials of degree <=k-1. To see it, the row-deleted H_i are linearly independent by the Ferrers basis proof of Section 1 (reverse powers simply reverse the coefficient list, and row order may be reversed). If sum_i c_i E_i=0, multiplying by X gives (sum_i c_i)H=sum_i c_i H_i. The coefficient of X^k in H is 1 (unique perfect matching), and every H_i has degree <=k-1, so sum_i c_i=0, then independence implies all c_i=0. Substitution of X=z C/(W R) with nonzero linear term is a triangular change of variable over K; the basis transformation expressing X^j in the E_i has coefficients in F_p before the common division by H. Therefore for each v, the F_p-span of A_v E_i(X)/H(X) contains every A_v X^j/H(X), 0<=j<=p-2. The latter, across all v,j, form an F_p-basis of K[z]/z^(p-1) by leading-degree triangularity (leading coefficients beta_v C(0)^j).

Include one further disjoint unattached T_0 copy with responses F_(0,v)=M_v/R. Equation (7) now realizes the desired basis as differences of actual responses of one fixed old graph of size p f+p-1. Use ell disjoint copies of that whole graph and append one vertex r with loop1. Independently for each vertex (i,v), choose r's edge weights in A across the ell copies to sum to any desired element of F_p. By subtracting coefficients at T_0, every F_p-linear combination of the differences is attainable. Applying the one-row identity (5) with c=1 and R_old(0)=1, every principal unit U is realized in fixed dimension 1+ell(p f+p-1): solve sum w F_v=(U/R_old-(1+z))/z. This proves the claimed principal-unit dimension. The prior D-dimensional constant gadget, v zero blocks and at most p-1 singleton ones set nonzero scalar, valuation and size residue, then p-at-a-time padding gives (1). The zero polynomial uses p zero blocks. All constructed entries belong to S, and the old graph is acyclic except loops, so the constant-term argument is valid in every characteristic.

## 4. Additively spanning alphabets, without cardinality condition

When lambda S=K, take lambda disjoint copies of the binary staircase A_(p-1), then append one root of loop1 with independently selectable S-valued arcs to each old vertex. By Section 1, the p-1 rectangular M_i are a K-basis modulo z^(p-1), hence the responses M_i/R_(A_(p-1)) also form a basis there. For each vertex index aggregate its lambda edge weights to any K coefficient. This realizes every principal unit in size 1+lambda(p-1) by the one-row identity. Apply the same constant, valuation and size-residue padding to get (2). For S=K use the direct Section 2 variable loop c to attain even nonunits in dimension p. This subsumes the earlier sink-star and diagonal compression bounds for all additively spanning S.

## 5. Evidence and scope

[Exact independent matching-DP replay](../sims/rook_shared_ferrers_agent35.py): 55 staircase deletion factorial identities and 200 signed integer universal target polynomials through dimension 11 (255 checks); 45 full shared-graph square/rectangular matching identities and nine full F_p-rank checks over fields of characteristics 2,3,5,7 and degrees 1,2,3, all PASS. The replay uses power-basis chains for the general shared construction, but the analytic proof allows all generating alphabets. The unweighted matching factorization (3) is classical; see the AMS Feature Column [Rook Polynomials: A Straight-Forward Problem](https://mathvoices.ams.org/featurecolumn/2022/01/01/rook-polynomials/), also standard Goldman-Joichi-White factorization. Scoped public search on 2026-12-02 for arbitrary monic weighted rook realization and staircase weighted universal realization found the classical factorization and weighted rook theory, but no exact one-row unimodular universal statement or shared-leaf threshold. Priority remains provisional. No Lean formalization or independent review of these new results yet. No improved sharp probabilistic exponent claimed.
