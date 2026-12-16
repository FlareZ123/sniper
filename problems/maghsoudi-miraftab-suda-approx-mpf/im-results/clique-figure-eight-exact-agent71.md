# Exact approximation distance for every mixed-residue figure-eight factor

Agent 71 research team, 14 December 2026. This is an all-order analytic theorem for a fixed first factor, together with explicit simple second factors. It strengthens the triangle-bouquet construction and explains exactly why lengthening the other cycle raises its error cost.

## Theorem

Let a>=1 and b>=0. Let B be the adjacency matrix of the graph obtained by identifying one vertex h of a cycle of length 4a+1 with one vertex of a cycle of length 4b+3. This graph has

    n=4a+4b+3

vertices, degree four at h, and degree two everywhere else. Then the minimum, over every symmetric loopless Boolean matrix C, of the ordered ordinary-product Hamming error is exactly

    min_C #{(i,j):(BC)_ij != (J-I)_ij} = 2a+6b+5
                                         = (n+7)/2+4b.       (1)

The lower bound allows arbitrary positive and negative integer discrepancies. The construction attaining it has every nonzero discrepancy equal to two. At b=0 this is the sharp triangle-bouquet value (n+7)/2, whose asymptotic upper coefficient is one half. Increasing b cannot improve that construction at the same total order.

## 1. A signed kernel vector

Label the first cycle h=0,1,...,4a cyclically. Along it put signs

    +,+,-,-,+,+,-,-,...,+.

Label the nonhub vertices of the second cycle consecutively along its path away from h. Along these 4b+2 vertices put signs

    -,-,+,+,-,-,+,+,...,-,-.

Together these define z in {+1,-1}^n. Every degree-two vertex has neighbors of opposite signs. The hub has two positive neighbors from the first cycle and two negative neighbors from the second. Hence

    Bz=0,   sum_i z_i=-1,
    #{i:z_i=+1}=2a+2b+1=(n-1)/2.                (2)

The second cycle has exactly 2b+2 negative nonhub vertices.

For any C and E=BC-(J-I), symmetry of B and (2) give

    z^T E = z^T + 1^T.                         (3)

Every positive-sign column therefore contains at least one error. On a negative-sign column the weighted error sum is zero; if that column contains any error, it must contain at least two, because all weights z_i are nonzero and a single nonzero integer cannot have weighted sum zero.

## 2. Every nonhub column of the second cycle is erroneous

Suppose a column j of BC is exactly the j-th clique column. Set v=C[:,j]. Its degree sum d_C(j) is even: since v_j=0,

    d_C(j)=v^T(BC[:,j])=v^T Bv,

and the last expression counts each B-edge inside the support of v twice. Summing the correct product column, using the degrees of B, gives

    n-1=2 d_C(j)+2 v_h.

Since n-1 is 2 modulo four, this forces v_h=1.

Now suppose j is a nonhub vertex on the second cycle. Every nonhub row on the first cycle then has target value one. On that first cycle, the entries of v satisfy

    v_(i-1)+v_(i+1)=1,   i=1,...,4a,

with indices interpreted cyclically. The recurrence v_(i+2)=1-v_i has period four. Writing v_0=t and v_1=s, it gives v_(4a)=t and v_(4a-1)=1-s. The equation at i=4a yields (1-s)+t=1, hence s=t. Both first-cycle neighbors of h therefore have value v_h=1. It follows that (Bv)_h>=2, contradicting the required off-diagonal value one.

Thus all nonhub second-cycle columns are erroneous. In particular its 2b+2 negative-sign columns each contain at least two errors, by (3). Adding these to the mandatory positive-sign columns proves

    e >= (2a+2b+1)+2(2b+2)=2a+6b+5.           (4)

This is a full lower bound for arbitrary C; it assumes no support pattern or multiplicity restriction on E.

## 3. An explicit Boolean inverse-path construction

Let m=4a+1 and let A be the cycle adjacency matrix on Z_m. Let D be its exact simple partner with difference set

    {4r+2,4r+3 : 0<=r<a}.

Adding the two cycle differences +1 and -1 to this set covers every nonzero residue once, so

    AD=J_m-I_m.

Put k=D e_h and u=1-k. These are complementary Boolean columns, with

    k_h=0, u_h=1, |k|=2a, |u|=2a+1,
    Ak=1-e_h, Au=1+e_h.                       (5)

Let l=4b+2. On the l nonhub vertices of the second cycle, let F be the path adjacency matrix and d its endpoint indicator. Define the Boolean column

    p=(1,1,0,0,1,1,0,0,...,1,1),  q=1-p.

Then

    Fp=1, Fq=1-d, |p|=2b+2, |q|=2b.          (6)

The even path F is invertible. For 1-based indices i<=j, its inverse R has the explicit entries

    R_ij = (-1)^((j-i-1)/2)  if i is odd and j is even,
           0                 otherwise,

and R_ji=R_ij. Direct substitution shows that the sum of the neighboring rows of R is the corresponding row of I, with the missing boundary rows treated as zero; thus FR=I. Its diagonal is zero. Whenever R_ij=+1 the bits p_i,p_j are equal, and whenever R_ij=-1 they differ: this follows from the residues of i,j modulo four in the displayed formula.

Set

    H=pq^T+qp^T,   G=H+R,
    X=kq^T+up^T.                               (7)

The matrix H is the complete bipartite graph between the two p-types. The sign rule for R shows that G is Boolean: on an equal-type pair H=0 and R is 0 or +1, while on a different-type pair H=1 and R is 0 or -1. It is also symmetric and loopless. X is Boolean because every column is either k or u.

Define the full factors, in the old-cycle/new-path order, by

    B = [ A        e_h d^T ]
        [ d e_h^T     F   ],

    C = [ D   X ]
        [ X^T G ].                              (8)

The first matrix is precisely the required figure-eight graph. The second is a simple undirected graph by the preceding entrywise checks.

## 4. Exact product and count

Equations (6) imply

    FH=J-dp^T,  FG=J-dp^T+I.

Since both endpoints have p=1, Hd=2q. Also F(p-q)=d, so Rd=p-q. Therefore

    Gd=1.                                      (9)

The four blocks of the ordinary product in (8) are now explicit. Using (5)-(9),

    P_old,old = AD+e_h d^T X^T = J-I+2 e_h u^T,
    P_old,new = AX+e_h d^T G   = J+2 e_h p^T,
    P_new,old = d e_h^T D+FX^T = J,
    P_new,new = d e_h^T X+FG   = J+I.

Consequently the discrepancy is

    E = [ 2 e_h u^T   2 e_h p^T ]
        [      0           2 I   ].             (10)

The supports of these three nonzero blocks are disjoint. Their sizes are 2a+1, 2b+2 and 4b+2, respectively. Thus

    e=(2a+1)+(2b+2)+(4b+2)=2a+6b+5,

attaining (4) and proving (1).

## Exact generator corroboration

`clique_figure_eight_exact_agent71.py` constructs both factors entirely over the integers and checks the inverse-path formula, symmetry, Boolean entries, zero diagonals, the signed kernel and its sum, and every entry of the predicted product error (10). It also checks the exact claimed Hamming count. The proof above establishes the theorem for every a>=1,b>=0; the finite generator checks only corroborate the explicit formulas.

This is a fixed-first-factor exact classification and an upper bound for unrestricted clique approximation. It does not claim that every unrestricted minimizer has a figure-eight first factor.
