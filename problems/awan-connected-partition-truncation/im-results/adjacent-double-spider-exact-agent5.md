# Exact truncation distance and all subtree-size collisions for adjacent-centre double spiders

Agent 5, 2026-12-03. Analytic companion to Awan arXiv:2609.13464v2, Theorem 3 and Section 4. Independent review and scoped priority pending. The general all-tree threshold remains open.

## Statements

Let D(a,b;c,d) have adjacent degree-three centres and positive arm edge lengths a,b,c,d. Put e=(a+1,b+1,c+1,d+1), S=sum e=n+2. Let P_T(x)=x^(e1+e2)+x^(e3+e4) and A_T(x)=sum_i x^ei. For distinct n-vertex members T,U write Delta for T minus U, m=ord(Delta A), q=ord(Delta P), with order infinity for zero. If finite, let p=[x^m]Delta A and t=[x^q]Delta P. Their exact first distinguishing connected-partition rank is

* min(q,m+1) when q is not m+1;
* q when q=m+1 and p is not t;
* q+1 when q=m+1, p=t, and [x^(q+1)]Delta P - [x^(m+1)]Delta A -2p is nonzero;
* q+2 otherwise.

Both orders cannot be infinite for distinct trees. The maximum first distinguishing rank in this class is 0 for n=6,7 (one member), and for all n>=8 is floor(n/2)+1_{n=10 or 13}. This is an exact restricted threshold, not an upper bound for all trees.

Moreover all pairs in this class with identical numbers of connected vertex subsets at *every* order are, up to exchange and isomorphism, precisely D(a,b;s,s+2) versus D(a,s+1;b,s+1), s=a+b, a,b>=1. Thus the previous infinite collision family is exhaustive, not just an example.

## 1. Subtree-size and marked-branch polynomials

Set E_T(x)=product_i(1-x^ei), and write S_j for the j-th elementary symmetric polynomial in x^e1,...,x^e4. Thus S_1=A, S_4=x^S. For H_T(x)=sum over nonempty connected vertex subsets Q of x^|Q|, split by the two centres, using the interval polynomial I_l=sum_(k=1)^l(l-k+1)x^k and geometric sum G_l=1+...+x^l:

    H=I_a+I_b+I_c+I_d + x(G_a G_b+G_c G_d) + x^2 G_a G_b G_c G_d.

Since (1-x)^2 I_l=l x-(l+1)x^2+x^(l+2), cancellation of the individual powers gives the exact difference identity

    (1-x)^4 Delta H / x = N := (1-x)^2 Delta P + x Delta E.       (1)

Define B_T(x) by weighting each connected subset by the number of degree-three vertices *inside the induced subtree*. Only subsets containing both centres can contribute. Thus

    B=x^2[(G_a-1)(G_b-1)G_c G_d + G_a G_b(G_c-1)(G_d-1)].

Expanding with G_l=(1-x^(l+1))/(1-x) yields

    (1-x)^4 B/x^2 =
       2x^2-(x^2+x)S_1+(1-x)^2 P+2x S_2-(x+1)S_3+2S_4.

Subtracting (1), and using Delta S_4=0, gives

    (1-x)^4 Delta B / x^2 = N - x^2 Delta A + x Delta S_2 - Delta S_3.   (2)

The coefficient of H at order L is a rank L-1 connected-partition coefficient (one nonsingleton component). B at order L+1 is determined by H and the rank-L coefficient for components (L,2,1^(n-L-2)), for 2<L<=n-2: a connected L-set Q has n-L-b(Q) disjoint edges, with b(Q) its boundary edge count. Its sum of boundaries counts leaves in all (L+1)-subtrees by deleting a marked leaf. The leaf count is 2 plus the number of degree-three vertices in any nontrivial subtree. Therefore that mixed forest coefficient is

    (n-L)[x^L]H - 2[x^(L+1)]H - [x^(L+1)]B.                 (3)

If m is finite, matching all exponents below m implies ord(Delta S_j)>=m+2(j-1). One can see this by canceling the common multiset and expanding the elementary-symmetric generating product: the remaining factors have exponents >=m, every additional selected factor has exponent >=2. In particular Delta E has first coefficient -p at degree m. Equations (1) and (2) give rank upper bounds in every case of the statement. In the twice-cancelled case, N has order >=m+3; (2) has order m+2 with coefficient -p, since x Delta S_2 and Delta S_3 start later. Thus B differs at size m+4, and (3) or H distinguishes by rank m+3=q+2. Here m>=3 and n>=3m+1 (proved in Section 4), so the coefficient (3) is available.

## 2. Full forest polynomial: exact lower bounds, not only subtree counts

Use the notation of [the preceding formal-series proof](double-spider-rank-agent5.md), repeated here to make the lower-bound argument explicit. Let p_1=1, and give selected forest edges weight z and components of size j weight p_j. A_l enumerates forests on a path of l vertices and C_l(w)=sum_(i=0)^l z^i w^i A_(l-i) incorporates a consecutive arm prefix of i vertices. With D_0(w^i)=p_(i+1), E_0(w^i)=p_(i+2), the whole forest polynomial is

    Z=D_0(C_a C_b) D_0(C_c C_d) + z E_0(C_a C_b C_c C_d).

Set M_j=sum_(i>=0)y^i p_(j+i+1), lambda=M_0, z=y lambda, R(u)=sum_(j>=0)(M_j/lambda)u^j. The path generating series is 1/[(1-lambda t)R(zt)]. This follows from M_(j-1)=p_j+y M_j and the path component-composition series. Define K_j(w) by

    sum_(j>=0) K_j(w)u^j=1/[(1-wu)R(u)].

Then X_l=C_l/lambda^l=sum_(j=0)^l y^j K_j, X=1/[(1-wy)R(y)], Q_l=X-X_l=sum_(j>=l+1)y^j K_j. Write c_j=[u^j]1/R(u); K_(j+1)=w K_j+c_(j+1). The map M(w^i)=M_i satisfies M(K_j)=0 for j>=1 by applying it to the generating series. Since D_0(X f)=M(f)/R(y), it follows that D_0(X K_j)=0 for j>=1. Moving a factor w between the two K-polynomials via the recurrence, with scalar terms vanishing by this orthogonality, proves

    D_0(X K_i K_j)=E_0(X K_(i+j-1))  (i,j>=1).

**Exact new sum identity.** D_0(K_i K_j) depends only on h=i+j, not on i,j separately. Indeed 1/X=(1-wy)R(y), so the preceding identity and the recurrence imply

    J_h:=D_0(K_i K_j)
       =R(y)[E_0(X K_(h-1))-y E_0(X K_h)].                (4)

Consequently, if e=l+1 and f=k+1,

    D_0(X_l X_k)=D_0(X^2)+W_(e+f),
    W_u=sum_(h>=u)(h-u+1)y^h J_h.

This is exact at all orders: the absent-central-edge term depends *only* on the unordered pair sums. The present-central-edge term is symmetric in the four arms. Put D=D_0(X^2), write superscript 0 for specialization y=0, and let normalized Z be divided by the common unit lambda^(n-2). Then

    Z/lambda^(n-2)=(D+W_u)(D+W_v) + z E_0(product_i (X-Q_(ei-1))).

Here D=1+O(y^2), X=1+y(w-p_2)+O(y^2), lambda=1+y p_2+O(y^2), R(y)=1+y p_2+O(y^2). At y=0, c_(j+1)^0=-E_0(K_j^0) by orthogonality, hence E_0((w-p_2)K_j^0)=E_0(K_(j+1)^0). In (4) this gives

    J_h=E_0(K_(h-1))+y p_2 E_0(K_(h-1)^0)+O(y^2).       (5)

The polynomial E_0(K_j^0) is nonzero: its p_(j+2) term has coefficient one, and all other terms involve lower-index variables.

If q finite, the absent-edge difference has order q and leading coefficient t E_0(K_(q-1)^0). Its terms through the next order are

    t y^q E_0(K_(q-1))
      + y^(q+1)[t p_2 E_0(K_(q-1)^0)
          +(2t+[x^(q+1)]Delta P) E_0(K_q^0)].

Products of W terms cannot affect these orders since every W starts at degree >=4 and the difference of the W sums/products starts at q (the smaller pair sum is q). If q=infinity the absent-edge difference vanishes identically.

If m finite, the present-edge difference starts at m+1. The difference of sums of Q tails is p y^m K_m+(p+p') y^(m+1)K_(m+1)+O(y^(m+2)), p'=[x^(m+1)]Delta A. The difference of any elementary symmetric sum of at least two Q tails starts at m+2 or later by cancellation of common arm factors; all Q start at degree >=2. Thus through the next order the present-edge difference is

    -p y^(m+1) E_0(K_m)
      -y^(m+2)[p p_2 E_0(K_m^0)+(4p+p') E_0(K_(m+1)^0)].

If m=infinity it vanishes identically. These expansions give the claimed exact rank in the first three cases, and divisibility through rank q+1 in the twice-cancelled case. Equation (2) with (3) then gives the exact last case. Substitution z=y lambda and division by a unit preserve the order of the difference; setting p_1=1 loses no forest information at fixed n.

For completeness, equal arm multisets and equal pair-sum multisets imply isomorphism: with sorted exponents i<=j<=k<=l, the three pairings have minimum sums i+j, i+k, min(i+l,j+k), in nondecreasing order. Equality between the first two requires j=k; equality between the last two requires i=j or k=l. The corresponding pairings are then equivalent.

## 3. Complete subtree-size collision classification

Suppose Delta H=0 for nonisomorphic members. Pair-sum multisets cannot coincide: (1) would give equal products E, and the multiset of positive exponents is recovered from such a product by stripping its smallest factors inductively. Exchange T,U so the smaller of their smaller pair sums belongs to T; call it u. It is unique, and Delta P has first coefficient +1 at u. By (1), Delta E has first coefficient -1 at m=u-1. Thus arm exponents below m match and T has one more exponent m.

The short pair of T is (i,j) with i+j=m+1 and 2<=i,j<=m-1. Both exponents also occur in U. One other exponent of T must be m; write its fourth as e. If e<m, three common exponents plus equal total force the fourth equal; if e=m, U has one m and equal total forces the other m. Both contradictions. Hence e>m and U's two remaining exponents k,l are >=m+1, with k+l=m+e. Its pairs must split i,j, say (i,k),(j,l), since a pair (i,j) would have smaller sum u. Equation (1), after removing the shared factors and factoring the difference of the two monomial pair sums, gives

    (1-x^i)(1-x^j)(1-x^(k-m))(1-x^(l-m))
       =(1-x)^2(1-x^(l-i))(1-x^(k-j)).

The exponent multiset on the right has exactly two ones, because l-i>=j>=2 and k-j>=i>=2. Uniqueness of the exponent multiset in products of factors 1-x^r forces k=l=m+1 and e=m+2. Writing a=i-1,b=j-1,s=a+b=m-1 gives exactly the announced pair. Conversely these exponents satisfy the factored identity, hence (1). For them q=m+1, p=t=1, p'=-2, [x^(q+1)]Delta P=0, so the exact rank rule gives m+3=s+4.

## 4. Exact restricted threshold

When q is finite, two different smaller pair sums are at most floor(S/2), so q<=floor(S/2)-1=floor(n/2). When m is finite, cancel common exponents from the two multisets. There are r>=2 unmatched exponents in each, one side all >=m+1. The remaining 4-r common exponents are >=2; thus S>=r(m+1)+2(4-r)>=2m+6, since m>=2. Consequently m+1<=floor(n/2)-1.

The only way to exceed floor(n/2) is cancellation with q=m+1 and p=t. Exchange T,U to make p=t=1. The first part of the proof of Section 3 (which used only this leading cancellation) gives T=(i,j;m,e), U=(i,k;j,l), i+j=m+1, k,l>=m+1, k+l=m+e. In particular S>=3m+3 and n>=3m+1. Thus rank <= floor((n-1)/3)+3. For n>=14 this is at most floor(n/2); for n=12 it is also at most floor(n/2). For n<=9 leading cancellation is impossible (m>=3). At n=11 the only potential exception is m=3, i=j=2, e=6 and {k,l}={4,5}. Then p'=-1, t'=0, so the second coefficient is -1, giving rank 5. At n=10,13 the collision family attains the upper bound floor(n/2)+1.

For every even n>=8 put M=(n+2)/2, take exponents (2,M-3;3,M-2) versus (2,M-2;3,M-3). For every odd n>=9 put M=floor((n+2)/2), replace 3 by 4 in these pairs. The arm multisets are the same, the smaller pair sums are M-1 and M, and all exponents are >=2. They distinguish at q=M-1=floor(n/2). This proves the claimed exact threshold, with n=6,7 trivially singleton classes.

## 5. Diagnostics and literature scope

The standard-library [checker](../sims/adjacent_double_spider_exact.py) independently enumerates every canonical member, computes exact forest coefficients by rooted-tree dynamic programming, and compares the first distinguishing rank to the formula. Local Python run: all 15,412 unordered pairs at n=6..20 agree; exact restricted thresholds agree. Direct numerator (1) collision grouping over 56,945 canonical members at n=6..60 gives exactly the predicted 81 unordered collision pairs. These tests are diagnostic; the all-order results are analytic.

The full chromatic symmetric function was already proved to distinguish all trees with exactly two branching vertices by Wang–Yu–Zhang, [arXiv:2308.03980](https://arxiv.org/abs/2308.03980), published as “A class of trees determined by their chromatic symmetric functions” (2024). We claim no novelty for that fact. Martin–Morin–Wagner and the later [arXiv:2402.10333](https://arxiv.org/abs/2402.10333) address the stronger leaf-marked subtree polynomial; our collision classification concerns *size-only* counts. The new claims here are the exact low-rank pair formula, sharp restricted threshold, and exhaustive size-only collision classification. A focused Dec 3 keyword search did not identify these precise statements; full priority and independent review remain pending. Awan's global threshold is not settled and no original-solution count changes.
