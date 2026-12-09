# Sharp truncation for all subcubic trees with two branching vertices

Agent 5, 2026-12-03. Analytic companion to Awan arXiv:2609.13464v2, Theorem 3 and Section 4. Independent review and scoped novelty pending.

**Theorem.** For the class of n-vertex trees having exactly two degree-three vertices and all other vertices of degree at most two, the smallest distinguishing connected-partition rank is

    tau_2,3(n) = floor(n/2)+1_{n=10 or 13}       (n>=7),

with value 0 at n=6 (a singleton class). This includes arbitrary distances between the branch vertices. It is an exact class-specific result, not a proof of the general all-tree threshold. The preceding [adjacent-centre theorem](adjacent-double-spider-exact-agent5.md) gives matching lower bounds for n>=8. At n=7 there are two trees, with central path length 1 and 2, and the rank-three connected-subtree counts differ.

## 1. Rank-local extraction of the leaf-marked subtree profile

The following elementary observation applies to every tree, not just this class. For each connected vertex set Q of size L, let b(Q) be the number of ambient boundary edges. For j>=0, the quantity

    M_(L,j)=sum_(|Q|=L, Q connected) binom(n-L-b(Q),j)

is determined by rank L-1+j: select all L-1 edges of Q and j edges of the induced complement, and count the resulting forest with one component of size L marked. Thus in each forest-size partition at that rank multiply its count by the multiplicity of the part L. This includes L=1 and repeated component sizes, since marking distinguishes the choices. Every marked component and other selected edges are counted exactly once.

For fixed L, binomial inversion (equivalently equality of polynomial bases of degrees <=j) recovers sum_Q binom(b(Q),j) from the M_(L,i) for i<=j. Choosing j boundary edges attaches j distinct outside neighbours, which are leaves in the enlarged connected set: the tree property forbids repeated neighbours or edges among those outside neighbours. Conversely remove j marked leaves from a connected (L+j)-vertex subtree, leaving the nonempty connected Q. Consequently

    sum_(|Q|=L) binom(b(Q),j)
       = sum_(|R|=L+j) binom(leaf_count(R),j).

For each subtree size r<=t+1 and r>=3, taking L=r-j for 0<=j<=r-1 recovers all factorial moments of its leaf counts from sigma_t and hence the full leaf distribution (no tree of size r>=3 has r leaves). Sizes 1,2 are trivial. This is a rank-local version of the established full-CSF subtree-polynomial implication of Martin–Morin–Wagner, not a claim of priority for that implication. In particular for subcubic trees sigma_t determines both H(x), the connected-subtree size series, and B(x), the series weighted by the number of internal degree-three vertices, through degree t+1: leaf_count=2+degree_three_count for nontrivial subtrees.

## 2. Two polynomial invariants

Write T=(h;a,b;c,d) where h>=1 is the central path length in edges and all four arms have positive edge lengths. Put n=h+1+a+b+c+d, rho=n-1, and

    A=x^a+x^b+x^c+x^d,
    P=x^(a+b)+x^(c+d),
    S_j=elementary symmetric polynomial of degree j in x^a,x^b,x^c,x^d,
    J=x^h product_(l=a,b,c,d)(1-x^l),
    K=(1-x^h)P-A+x^h S_3.

Let G_l=1+x+...+x^l and I_l=sum_(k=1)^l(l-k+1)x^k. Enumerating connected subsets by which of the two centres they contain gives

    H=I_a+I_b+I_c+I_d+I_(h-1)
      +x G_(h-1)(G_a G_b+G_c G_d)+x^(h+1)G_a G_b G_c G_d.

A branch vertex has degree three within a subtree iff all three incident edges are present. The corresponding marked-branch sum is

    B=x(G_(h-1)-1)[(G_a-1)(G_b-1)+(G_c-1)(G_d-1)]
      +x^(h+1)[(G_a-1)(G_b-1)G_c G_d+G_a G_b(G_c-1)(G_d-1)].

For two trees of the same order, denote differences by Delta. Substitution of G_l=(1-x^(l+1))/(1-x) and (1-x)^2 I_l=l x-(l+1)x^2+x^(l+2) yields

    (1-x)^4 Delta H / x^3 = Delta F,
    (1-x)^4 Delta B / x^4 = Delta F + Delta J,              (1)

where F=(1-x)K+J. In detail the H numerator, after an order-dependent common polynomial and a factor x^2 are removed, is

    (1-x)(P-A)+x^h[1-A-(1-x)P+S_2-x S_3+x^2 S_4]
       = F-(1-x^2)x^rho.

The B numerator, after removing x^4, is

    (1-x)(2-A+P)+x^h[2-2A-(1-x)P+2S_2-(1+x)S_3+2x S_4]
       = 2(1-x)+F+J-2(1-x)x^rho.

These prove (1) including when h differs, because x^h S_4=x^rho is fixed. It follows that if sigma_t agrees, Delta F vanishes through degree t-2 and Delta J through degree t-3.

## 3. Equal central length: all orders

Suppose h is the same. Put m=ord(Delta A), q=ord(Delta P), with infinity for a zero difference. Both cannot be infinite for distinct trees: sorted four lengths have three pairings with nondecreasing smaller paired sums; equality between successive options requires equal lengths and yields isomorphic pairings (as in the adjacent-centre theorem). If m is finite, matching equal arm lengths leaves at least two unmatched on each side, one side all >=m+1. Since all lengths are positive,

    a+b+c+d >= 2m+4.

If q finite, both smaller paired sums are at most floor((a+b+c+d)/2), hence q<=floor((a+b+c+d)/2)-1. The first possible coefficient of Delta F has degree min(m,q); unless m=q and the leading coefficients in Delta A and Delta P coincide, it is nonzero, giving rank min(m,q)+2<=floor(n/2) by (1).

In the cancellation case exchange trees so Delta P starts with +x^m. This is possible because unequal pair-sum multisets of equal total have distinct smaller sums. Then Delta A starts with +x^m too. The smaller pair in T has lengths i,j>=1 with i+j=m, both strictly below m, so these two lengths occur in U. One other arm in T is m; call the fourth e. If e<m, three common lengths and total force the fourth equal; if e=m, U has one m and equal total forces the other m. Both contradictions. Thus e>m, and the two remaining arms of U are k=m+alpha, l=m+beta with alpha,beta>=1. Its pairs must split i,j, say (i,k),(j,l). Totals give e=m+alpha+beta and

    n=3m+alpha+beta+h+1,          m>=2.

Write L=(1-x^alpha)(1-x^beta), R=(1-x^(alpha+i))(1-x^(beta+j)), C=(1-x^i)(1-x^j). Direct factorization gives

    Delta A=x^m L, Delta P=x^m R, Delta J=-x^(h+m) C L,
    Delta S_3=x^m Delta A,
    Delta F/x^m=(1-x)(R-L)
       -x^h[(1-x)R+(C-(1-x)x^m)L].                    (2)

The first coefficient of R-L occurs at min(alpha,beta), with positive value 1 or 2 (strictly increasing the exponents removes their negative contributions). The bracket on the right of (2) has constant term 2. Therefore, with v=min(h,alpha,beta), the coefficient at degree v is nonzero unless h=alpha=beta. In the nonzero case rank m+v+2 distinguishes, and n>=3(m+v)+1 with m+v>=3 gives m+v+2<=floor(n/2).

If h=alpha=beta, Delta J starts at h+m. Equation (1) detects a difference by rank h+m+3, since equality at that rank would force J agreement through h+m. Now n=3(h+m)+1. For h+m>=5 this bound is at most floor(n/2); the only smaller possibilities are n=10,13, where the bound is floor(n/2)+1. This settles all equal-h cases. It does not assert that every cancellation case reaches that upper bound.

## 4. Unequal central lengths: a long-bridge factorization

Fix t=floor(n/2). Let T have smaller central length h<h'. If h<=t-3 then J detects the first central power x^h with coefficient 1 via (1), at rank <=t. We handle h>=t-2 using the full forest polynomial, because H and B alone can fail badly on this regime.

Use the formal variables and maps from the adjacent-centre proof, repeated briefly: p_1=1, M_j=sum_(i>=0)y^i p_(j+i+1), lambda=M_0, z=y lambda,

    R(u)=sum_(j>=0) M_j u^j/lambda,  c_j=[u^j]1/R(u),
    sum_(j>=0) K_j(w)u^j=1/[(1-wu)R(u)],
    X_l=sum_(j=0)^l y^j K_j,   X=1/[(1-wy)R(y)],
    M(w^k)=M_k, D_i(w^k)=p_(i+k+1).

The normalized path/arm identities follow from the generating series for ordered consecutive components of a path. Explicitly, the forest polynomial A_l of a path on l vertices satisfies sum_l A_l s^l=1/[(1-lambda s)R(zs)]; hence A_l/lambda^l=sum_(j=0)^l y^j c_j. For an arm with consecutive selected prefix, its normalized generating function is X_l. Multiplication by lambda^(n-2) restores the common normalization and does not change order. As proved by applying M to the K series,

    M(K_j)=0 (j>=1), M(1)=lambda,
    M(K_i K_j)=-lambda c_(i+j) (i,j>=1).

For the second identity, use K_(j+1)=w K_j+c_(j+1) to transfer w between the factors, with scalar errors killed by orthogonality, reducing to M(w K_(i+j-1)).

Let U=X_a X_b and V=X_c X_d. If not all central edges are included, select consecutive prefixes i,j from the two ends of the central path, i+j<=h-1. The remaining h-1-i-j interior vertices form a free path. If all h edges are included the two centre components merge. Thus the exact normalized forest polynomial is

    L_h(U,V)=sum_(i+j+r<h) y^(i+j+r)c_r D_i(U)D_j(V)
             +y^h lambda D_h(UV).                     (3)

Define L_infty(U,V)=M(U)M(V)/R(y). It is the infinite version of the first sum. The bilinear difference C_h=L_h-L_infty has order at least h and **annihilates X in either argument**. Indeed D_i(X)=M_i/R(y); summing over i,r gives the coefficient lambda D_s(V)/R(y) at fixed total s, and the second term with X contributes exactly the complementary tail since D_h(XV)=sum_(k>=0)y^k D_(h+k)(V)/R(y). Also M(X)=lambda. This proves annihilation.

Because all arm lengths >=1, U-X=V-X=y(w-p_2)+O(y^2), so C_h(U,V)=C_h(U-X,V-X) has order h+2. Its leading coefficient is -c_(h+2)^0, where superscript 0 means evaluation at y=0. To check this, at y=0 the order-h kernel annihilates constants; evaluate it on w,w. With P_0(u)=sum_(i>=0)p_(i+1)u^i=R(u)|_(y=0), the coefficient is

    p_(h+3)-[u^h] ((P_0(u)-1)/u)^2/P_0(u)
       = -c_(h+2)^0.

For the product part of (3) define the weighted variables Y_j=y^j c_j(y), j>=2. Since X_a=sum_(i=0)^a y^i K_i and similarly X_b, the preceding exact M identities give the particularly simple star signature

    M(X_a X_b)/lambda = 1 - sum_(j>=2) f_(a,b)[j-2] Y_j,
    f_(a,b)(x)=(1+x+...+x^(a-1))(1+x+...+x^(b-1)).       (4)

Indeed the coefficient counts pairs 1<=i<=a, 1<=k<=b with i+k=j. Therefore after dividing the normalized forest polynomial by the further common unit lambda^2/R(y), it is the product of the two linear forms (4), plus a central correction of order h+2 with leading coefficient -c_(h+2)^0. The c_j^0 are algebraically independent, since c_j^0=-p_(j+1)+a polynomial in lower p variables. Thus a nonzero polynomial in Y_j whose least weighted degree is r (weight j for Y_j) has y-adic order exactly r: the leading homogeneous polynomial evaluated at c_j^0 cannot vanish.

## 5. Unequal h: completing the sharp bound

Assume sigma_t agrees and h>=t-2. The total arm length is at most n-h-1<=t+2, and each other star has at least two arm edges. For h'>h the maximum degree of its star profile f is <=t-3. If h=t-2, the central correction contributes -c_t^0 at rank t for T and zero for U. The coefficient of Y_t in the difference of products (4) is minus the difference of the sums of star-profile coefficients at degree t-2. U's contribution is zero, T's is nonnegative, so that coefficient together with the central correction is strictly negative. Algebraic independence (linear and quadratic monomials) rules out agreement. More formally, any lower-weight product difference would already distinguish; if all such terms vanish, the weight-t coefficient is a polynomial in c_j^0 with nonzero linear term c_t^0.

Thus h>=t-1. Both central corrections start after t, both total arm lengths are <=ceil(n/2)<=t+1, and all star profiles have degree <=t-3. Equality of rank-t linear coefficients in (4) implies the entire equality

    f_(a,b)+f_(c,d)=f_(a',b')+f_(c',d').

Multiplying by (1-x)^2 gives equal signed polynomials 2-A+P. Within each tree, the larger pair sum exceeds every arm length; the smaller pair sum exceeds its own two arm lengths and can cancel at most one negative term from the other pair. If no cancellation occurs, the signed polynomial determines all four arm lengths and both pair sums, so total arms (hence h) agree, contradiction. Both trees must therefore have one cancellation. In reduced form the polynomial is

    2-x^r-x^s-x^u+x^(r+s+u)

for a fixed multiset of three positive lengths. Each tree chooses two of the three as one pair and puts their sum with the remaining length in the other pair. Since h differs, the chosen pair sums differ. Relabel the three occurrences so the two choices are (r,s) and (r,u), with s<u. Their two star profiles are

    f=f_(r,s), g=f_(r+s,u), f'=f_(r,u), g'=f_(r+u,s),

and f+g=f'+g'. Let L_f=sum_j f[j-2]Y_j, and analogously for the others. The difference of their quadratic terms is exactly

    L_f L_g-L_f' L_g'=(L_f-L_f')(L_g-L_f').

The first factor has least weight s+2, since f-f'=G_(r-1)(G_(s-1)-G_(u-1)) starts at degree s. The second has least weight r+2, since g-f'=G_(u-1)(G_(r+s-1)-G_(r-1)) starts at degree r. Both leading coefficients are nonzero. Their product therefore distinguishes at rank r+s+4. The larger total arm length is 2r+s+2u<=ceil(n/2)<=t+1. Since r+2u>=5, we have r+s+4<=t, contradicting agreement. This proves the unequal-h case for every n>=8 (the very small orders are also directly listed below).

Combining Sections 3 and 5 gives the desired upper bound. The adjacent-centre witnesses prove sharpness. No full-CSF uniqueness theorem is assumed in this proof.

## 6. Reproduction and prior art

The [checker](../sims/subcubic_two_branch_threshold.py) generates all canonical h and positive arm pairs, uses exact forest DP and groups signatures at the asserted rank and one rank lower. Local Python standard-library diagnostic through n=22: 3,333 distinct canonical trees, all upper and lower threshold tests PASS. Orders 6..22 contain respectively 1,2,5,9,17,27,43,63,92,127,174,230,302,386,490,610,755 members. The proof, not this finite computation, covers all orders.

The established full-CSF two-branching-vertex theorem is due to Wang–Yu–Zhang, arXiv:2308.03980 (2024). The rank-local marked subtree profile is a refinement in the present rank convention of Martin–Morin–Wagner (2008), whose full-CSF implication and explicit connector polynomial formulas are prior work; their formulas may already imply its rank-local content. The substantive new companion is the sharp rank cutoff for arbitrary central length with two degree-three vertices, including the long-bridge quadratic obstruction. A focused Dec 3 keyword search did not identify this rank theorem. No novelty is asserted for full-CSF distinguishability. Independent mathematical/priority review remains pending. The global Awan threshold, and the analogous arbitrary branch-degree class, remain open here; no distinct original-solution count changes.
