# Agent 72 — binary-direction Wronskian theorems and private-factor S6

2026-12-10, run agent72-d10-gpt62-20261210T0431Z-ceramic-proof.
Source: Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, [202603.0035 v1](https://www.preprints.org/manuscript/202603.0035/v1), conjectures L7.3, D6.2 and S6, and the proved L1/D5. All statements below are in characteristic zero. These are new candidate partial theorems, not a resolution of any entire numbered original; independent reviews and priority screening remain necessary.

## 1. Rank-at-most-two L7.3: nonvanishing

Write A=K[x_1,...,x_n]/(x_i^2). Let nonzero linear forms span at most a two-dimensional space. Combine proportional factors into t distinct projective directions L_l with positive multiplicities a_l, and put d=sum a_l. Discard variables outside their combined support, so n is the active support size. If

    n >= d+t-1,   |supp(L_l)| >= a_l for every l,

then the product P=prod L_l^{a_l} is nonzero in A.

In particular this proves the entire rank-at-most-two case of L7.3: its subset support premises |union_{l in I} supp(L_l)| >= sum_{l in I} a_l + |I|-1 imply these conditions (including after merging proportional directions). Two nonproportional directions already have union equal to the combined active support. Rank one follows from the usual factorial expansion of a power. For rank two, choose a basis X,Y for the row span, so P is an ordinary homogeneous binary polynomial evaluated in A. Let c_i=(X_i,Y_i) be the nonzero columns. The coefficient of a squarefree monomial indexed by a d-subset I is exactly (prod_{i in I} D_{c_i})P, with D_c the directional derivative. For X^p Y^q this is the sum over assignments of p columns to X and q to Y, weighted by p!q!. This identity, including the factorial weights, is checked in Lean for arbitrary integer coefficient lists; by polynomial identity it holds over all characteristic-zero fields.

### Binary subproduct span lemma

For a list of n nonzero binary dual linear forms with projective multiplicities m_l, let h=n-d, r_l=max(0,m_l-h), R=sum r_l, and Q_0=prod ell_l^{r_l}. Then the span of all d-fold subproducts using distinct indices is precisely

    Q_0 Sym^{d-R}(K^2).

Each subproduct contains the mandatory powers. Divide them out: the residual list has M=n-R entries, residual degree b=d-R, and each projective multiplicity is <=M-b=h. Conversely every b-subproduct of the residual list is allowed. Prove by induction on b that the residual products span Sym^b. For b=0 this is immediate. Otherwise there are two nonproportional entries (a single direction would have multiplicity M>M-b); deleting either chosen entry leaves the multiplicity condition valid for M-1,b-1. Thus the product span contains ell_1 Sym^{b-1} and ell_2 Sym^{b-1}; their sum is Sym^b. This proves the lemma including b=0.

### Apolarity and Wronskians

The characteristic-zero apolar pairing in degree d is perfect, since the monomial pairing is diagonal with nonzero factorials. By the span lemma, vanishing in A is equivalent to Q_0(D)P=0 as a binary polynomial of degree d-R. If R=0 this contradicts P!=0. For each mandatory direction c_l, the kernel of D_{c_l}^{r_l} in Sym^d is

    L_l^{d-r_l+1} Sym^{r_l-1},

where L_l vanishes at c_l. The kernel of Q_0(D) is their direct sum: apolar orthogonals turn the intersection of the subspaces ell_l^{r_l} Sym^{d-r_l} into the sum of these kernels, and the intersection consists exactly of Q_0 Sym^{d-R} by unique factorization. Dimensions are R and sum r_l, respectively. Thus decompose P into q nonzero independent summands P_nu, each divisible by a distinct L_nu^{d-r_nu+1}. If q=1 then the factor multiplicity is at least d-r_nu+1=n-m_nu+1, exceeding its support size n-m_nu, contrary to the premise.

For q>=2 extend scalars to an algebraic closure and change binary coordinates so all roots in question are finite. Dehomogenize to univariate polynomials of degree <=d. The Wronskian W of the q independent summands is nonzero in characteristic zero: choose a basis with distinct leading degrees, and the leading coefficient of its Wronskian is a nonzero Vandermonde times leading coefficients. The same choice gives deg W <=q(d-q+1), since the maximum sum of q distinct degrees is qd-q(q-1)/2 and the derivative orders sum to q(q-1)/2.

At each distinct root of a mandatory L_nu the corresponding column contributes order at least d-r_nu-q+2 (a negative bound is harmless). At every root of P with multiplicity a_l, replace one summand column by P=sum P_nu, changing W only by a unit sign, giving order >=a_l-q+1. If this root also belongs to one mandatory L_nu, keep that column and replace a different column (q>=2), so the two lower bounds ADD at that root. Summing over the distinct roots yields

    deg W >= q(d-q+2) - R' + d - t(q-1),

where R'=sum of the selected r_nu. The selected multiplicities sum to at most n, hence R'<=n-qh=d-(q-1)h. Since h>=t-1, this lower bound exceeds q(d-q+1) by at least 1 (in fact at least 1 from q-(q-1)). Contradiction. The argument does not assume the P roots avoid the column directions.

Sharp support threshold: for t>=2 let X,Y be sums on two disjoint blocks of t-1 variables each. Over a field containing the t-th roots of unity, the t full-support, distinct forms X-omega Y have product X^t-Y^t=0. Thus the uniform union bound n>=2t-1 for t exponent-one factors cannot be lowered to 2t-2 even in rank two.

## 2. Two-block mixed-product injectivity and relative version

In K[X,Y]/(X^{P+1},Y^{Q+1}), suppose B is a product of mixed linear forms (both coefficients nonzero), degree m, t distinct directions. If

    P+Q >= 2k+m+t-1,

multiplication by B is injective on degree k. This statement includes the degree-zero empty product trivially. For m>0 put D=k+m. If P>=D then the lowest Y-degree nonzero term of an input times the X^m term of B survives; if Q>=D use the symmetric argument. Otherwise P,Q<D, and the premise gives P,Q>=k+t, so a degree-k input has a unique ordinary homogeneous representative h. If nonzero hB vanishes in the quotient, dehomogenize in X to obtain

    F(z)=A(z)+z^{Q+1}C(z),
    deg A <= L-1, deg C <= H-1,
    L=D-P, H=D-Q, L+H <= m-t+1.

The missing coefficients are precisely the range Q>=j>=D-P that would survive truncation, so there is no cancellation hidden in this split. B supplies m nonzero roots of F counted with multiplicities. If either part vanishes then F has at most max(L-1,H-1)<=m-t such roots, impossible. Otherwise define

    W=z(A'C-AC')-(Q+1)AC.

It is nonzero: W=0 would make the derivative of A/(z^{Q+1}C) vanish, hence the ratio constant in characteristic zero, impossible for the disjoint degree ranges. Its degree is <=L+H-2<=m-t-1. But W=(A'F-AF')/z^Q, hence at each of the t distinct nonzero roots supplied by B of multiplicity a_l, it vanishes to order >=a_l-1. Thus deg W>=m-t, contradiction.

**Relative version.** Take u=X+Y, g a degree-j product of linear forms with t distinct directions, allowing pure X,Y factors. If P+Q>=2k+i+j+t, then hg!=0 implies hgu^i!=0 for homogeneous h of degree k. Remove all pure factors X^aY^b by reducing capacities to P-a,Q-b; if either capacity becomes negative then hg=0. The image of h is nonzero whenever hg!=0. The remaining mixed product, including u^i, has degree m=j-a-b+i and at most t+1 directions, so the preceding injectivity theorem applies. This proves the claim without requiring separate support conditions for pure factors.

Transfer to the squarefree ring on a partition S=S_1 disjoint union S_2, with U_l the sum of variables in S_l. If u=U_1+U_2 and all factors lie in span(U_1,U_2), the same relative implication holds when |S|>=2k+i+j+t. Indeed multiplication by U_l splits its Boolean algebra into homogeneous Jordan strings with symmetric endpoints p and |S_l|-p. This follows from the characteristic-zero Lefschetz property L1, or the usual sl_2 decomposition of tensor powers of the two-dimensional module. Tensor strings give truncated binary rings with capacities P=|S_1|-2p, Q=|S_2|-2q and degree shift p+q. On each component use k_eff=k-p-q; the global premise is exactly the component premise. Any nonzero component of hg survives multiplication by u^i. The mixed-only injectivity theorem similarly transfers under |S|>=2k+m+t-1. This gives a two-block class of the mixed-product multiplication problem D6.2. It does not assert arbitrary rank-two profiles satisfy the same injectivity theorem.

## 3. S6 with private outside variables and binary inside profiles

Retain S6's exact hypotheses f of degree k, g=prod_{l=1}^j v_l, fg!=0 and gu^{2k+i+j}!=0. Scale coordinates on S=supp(u) so u is the sum of S. Assume every outside variable occurs in at most one v_l, and the restrictions a_l=v_l|_S lie in the span of the sums on two fixed disjoint blocks partitioning S. Then fgu^i!=0 for arbitrary k,j,i.

Put s=|S| and delta=2k+i+2j-s. If delta<=0 use L1 directly on fg. The top premise forces delta<=j and a nonzero monomial of g involving at least delta outside variables. In particular at least delta distinct factors have outside variables. Suppose F=fg!=0 but Fu^i=0. Decompose by exact outside monomials. Each nonzero slice of outside degree r must satisfy 2r<delta, by L1 on its inside degree k+j-r. Choose a nonzero slice F_T of maximal outside degree r.

At most r outside-active factors meet T by privacy. Select p>=delta-r untouched outside-active factors and one private outside variable z_l for each. Extract the coefficient of T while leaving these z_l, setting every other outside variable to zero. The selected factors pull out as (a_l+c_l z_l) with c_l!=0. The expression is F_T independent of the selected z_l, since any nonzero term involving them would contradict maximality of r. For one selected factor write the remainder H_0+z_l H_1. The constant term is a_l H_0 and the z_l coefficient is c_l H_0+a_l H_1=0. Hence F_T=-a_l^2 H_1/c_l. No division by a_l or other zero divisor is used. Because z_l is private, H_1 still contains all other selected factors. Repeating yields

    F_T=h prod_{l selected} a_l^2,
    ell=deg h=k+j-r-2p.

If ell<0 or a selected inside form is zero, F_T=0, contradiction. Otherwise the squared product has degree 2p and at most t<=p distinct directions. The relative two-block theorem applies since

    s >= 2ell+i+2p+t,

which follows from s=2(k+j)+i-delta, p>=delta-r and 2r<delta. Thus F_Tu^i!=0, contradiction. This extends beyond pure powers and handles arbitrarily many distinct mixed factors with private outside groups. Shared outside variables, and general inside profiles without the two-block condition, are not covered.

## 4. Unrestricted S6 for j=2 and k<=1 (all i), also j=k=2,i=1

No binary inside hypothesis is needed here. With j=2 the top premise implies delta<=2. For delta<=0 use L1. If delta=1, an outside-active factor meets the previously established one-factor D5/L1 criterion. If delta=2 and some factor has at least two outside variables, it likewise meets that criterion (q=k+1, s=2q+i, union support >=2q+i+2). The remaining delta=2 case has at most one outside variable per factor, and the top premise forces these two variables to be distinct. Every nonzero slice of F has 2r<2, so F is inside-only. The private peeling argument gives F=a^2 b^2 h, deg h=k-2. For k<=1 this is impossible.

For k=2,i=1 we have s=7 and F is a nonzero scalar times a^2 b^2. If a,b omit a variable of S, multiplication by that term of u has a nonzero coefficient slice, proving Fu!=0. Otherwise their union support has size 7 and at least one support has size >=4; both supports have size >=2 by nonzero squares. If a^2 b^2 u=0, D5 with degree-one input u and exponents 2,2 (union >=7) implies u belongs to Ker_1(a^2)+Ker_1(b^2). The kernel corresponding to a support of size >=4 is zero by L1. The other kernel, if nonzero, consists of linear forms supported on its own support: a coefficient on an unused variable times a nonzero square cannot vanish. That support has size <=3 if its kernel is nonzero. Neither possibility contains full-support u, contradiction. These are all-n proofs of the stated slices, not just finite tests.

## Reproducibility and precise verification boundary

- [RankTwo72.lean](../sims/RankTwo72.lean), blob 9b029314ec95bd9b4ea4dc4f2b9e35db86f2d3be, Lean 4.36.0-rc2: nine named declarations checked, standard axioms only (no sorryAx or native_decide). The dual-number peel is checked under explicit semiring laws, the actual directional derivative / squarefree monomial coefficient identity is checked for integer column lists, and the Wronskian/mandatory multiplicity/private-factor degree inequalities are checked for all integer parameters. The polynomial/apolar span and Wronskian root-multiplicity arguments, field extension, and Jordan-string bridge are analytic, not end-to-end Lean.
- [rank_two_wronskian72.py](../sims/rank_two_wronskian72.py), blob b3527358987176ce49da9d770fbf8ded6c307210, exact integer-preserving rank computations: PASS 5,411 binary subproduct-span ranks; 11,164 literal squarefree rank-two products; 29,608 two-block multiplication ranks; 320 literal S6 private-factor rank comparisons. Samples are corroboration only, not a proof of the unbounded statements.
- Independent review requested. Full S6, L7.3 and D6.2 remain unresolved here; no increment to the verified-original count.
