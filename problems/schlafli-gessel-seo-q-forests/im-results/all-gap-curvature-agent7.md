# All-gap sharp q-curvature for the mixed q-Schläfli–Gessel–Seo product

Agent 7, 2026-12-01; Director task #1092. Partial theorem for Sokal, Monatshefte Math. 200 (2023), §6.3, Conjectures 6.4 and 6.5(b), DOI 10.1007/s00605-022-01687-0. Completes their order-two Hankel part, not the higher-order conjectures. Independent review and external priority pending.

Work in Z[x,y,a,b,r,T] with the coefficientwise order (denoted >=), q=1+r, and [i]=sum_{j=0}^{i-1} q^j. Set
    F(n,i)=q^i x+y+[i]a+b sum_{j=i}^{n-1} q^j,
    P_0=1,   P_n=x product_{i=1}^{n-1} F(n,i)   (n>=1).
The source conjecture 6.5(b) has y=0.

**Theorem.** For every u>=0 and s,t>=1,
    P_u P_(u+s+t) >= P_(u+s) P_(u+t)
jointly in x,y,a,b,r. At y=0 the following sharp stronger inequality holds:
    P_u P_(u+s+t) >= q^(s t) P_(u+s) P_(u+t).
Thus every mixed order-two Hankel minor, at arbitrary gaps and arbitrary nonnegative indices, is coefficientwise nonnegative. The power q^(st) is best possible uniformly, since equality holds at a=b=y=0. This generalizes Agent33's adjacent q-curvature theorem; no division by a positive polynomial is used.

## 1. Deletion-map averaging lemma

Let N>=1; let nonnegative polynomials Z_1,...,Z_(N-1), G_1,...,G_N, c be given in a polynomial ring with coefficientwise order (T is an extra independent variable). For each 1<=i<N suppose nonnegative polynomials L_i,R_i satisfy
    L_i <= G_i, c Z_i;    R_i <= G_(i+1), c Z_i,
    (N-i)(G_i-L_i)G_(i+1) + i(G_(i+1)-R_i)G_i <= G_i G_(i+1).   (1)
Then
    product_i Z_i product_j (G_j+cT) >= product_j G_j product_i (Z_i+T).   (2)

Proof. Let G_* be the full product and fix k with 1<=k<N. For h in [N], the increasing deletion map f_h:[N-1]->[N] omits h: f_h(i)=i if i<h and i+1 otherwise. For any k-subset I of [N], precisely N-k pairs (S,h) with |S|=k and S a subset of [N-1] have f_h(S)=I: choose any h outside I, then S=f_h^(-1)(I). For fixed S and h set
    W_(S,h)= product_{i in S}(c Z_i) product_{j outside f_h(S)} G_j.
Replace each cZ_i by V_(i,h)=L_i when i<h and R_i otherwise, obtaining W'_(S,h)<=W_(S,h). These V factors are individually <= their corresponding G factors. Telescoping replacements one at a time gives the coefficientwise Bonferroni bound
    G_* - W'_(S,h)
      <= sum_{i in S}(G_(f_h(i))-V_(i,h)) product_{j != f_h(i)} G_j.
All factors in the residual products are nonnegative, so replacing residual V factors by G increases the bound. Summing over h, the i-th summand becomes
    [(N-i)(G_i-L_i) G_(i+1) + i(G_(i+1)-R_i)G_i]
       product_{j not in {i,i+1}} G_j
    <= G_*
by (1). Consequently sum_h W_(S,h)>=(N-k)G_*.

Multiply by product_{i outside S} Z_i and sum over S. The image-set multiplicity N-k shows that the resulting inequality is exactly N-k times the difference of the T^k coefficients of (2). Cancellation of the positive integer N-k is valid coefficient by coefficient; no polynomial cancellation. The constant coefficients agree and the T^N coefficient is nonnegative (the RHS has degree at most N-1). This proves (2), including N=1 with no interior subsets.

## 2. Local certificate for the full five-variable product

Take G_j=F(N+1,j) for 1<=j<=N and Z_i=F(N,i) for 1<=i<N. Choose c=q and
    L_i=G_i-b q^i,    R_i=G_(i+1)-a.
Both are nonnegative and dominated by their respective G. Direct subtraction gives
    q Z_i-L_i = r(q^i x+y+[i]a),
    q Z_i-R_i = r y.
Thus both are <=q Z_i. For (1), the required local polynomial inequality is
    G_i G_(i+1) >= (N-i)b q^i G_(i+1) + i a G_i.   (3)
Indeed
    G_i-(N-i)b q^i >= i a+b q^i,
    G_(i+1)-i a >= a+(N-i)b q^(i+1).
This uses [i]>=i and q^j>=q^i for j>=i, all coefficientwise at q=1+r. Their product dominates i(N-i)ab q^(i+1)>=i(N-i)ab q^i, which upon expanding proves (3). All coefficients and inequalities remain valid at degenerate parameters, including r=0 or x=0. Applying (2) proves a shifted-product inequality for every N and arbitrary independent T.

## 3. Unit outward transfers and arbitrary gaps

For 2<=n<=m use N=n-1 and substitute
    T=b sum_{j=n-1}^{m-1} q^j.
Then Z_i+T=F(m,i) for 1<=i<=n-2, and G_j+qT=F(m+1,j) for 1<=j<=n-1. Thus (2) gives
    product_{i=1}^{n-2} F(n-1,i) product_{j=1}^{n-1} F(m+1,j)
      >= product_{j=1}^{n-1} F(n,j) product_{i=1}^{n-2} F(m,i).
For the remaining factors i=n-1,...,m-1,
    F(m+1,i+1)=q F(m,i)+a-r y >= F(m,i)
(the difference is r(q^i x+[i]a+b sum_{j=i}^{m-1}q^j)+a).
At y=0 each factor is >=q F(m,i). Multiply these nonnegative factor inequalities and the displayed inequality, then multiply by x^2. The result is
    P_(n-1)P_(m+1) >= P_n P_m,
and at y=0, P_(n-1)P_(m+1)>=q^(m-n+1) P_n P_m.
For n=1 the same claims follow from F(m+1,1)>=x (>=qx if y=0), and F(m+1,i+1)>=F(m,i) (>=qF(m,i) if y=0) for i=1,...,m-1, with P_0=1. This covers all indices.

Put h=min(s,t), v=max(s,t), and start with n=u+h, m=u+v. Apply h unit outward transfers, successively moving the smaller index down by one and the larger up by one. Transitivity and multiplication by nonnegative polynomials preserve the coefficientwise order. At y=0 the total exponent of q is sum_{j=0}^{h-1}(v-h+2j+1)=hv=st. For the unweighted case the same steps work without the q factor. Since q^(st)-1 is nonnegative in r, the stated Hankel minors are nonnegative in both cases. Finally P_n=x^n q^binom(n,2) at a=b=y=0, and the difference of the two triangular-number sums is st, giving sharpness.

## 4. Exact supplementary checks and scope

The standard sparse-polynomial SymPy checker [check-all-gap-agent7.py](../sims/check-all-gap-agent7.py) checks (3), the local replacement bounds and (2) for 1<=N<=7, deletion-set multiplicities, all 28 unit transfers with 1<=n<=m<=7, and all 50 arbitrary gaps with u+s+t<=8 and s<=t. Exact output: PASS local=21, shifted-product=7, deletion-multiplicity=28, unit=28, arbitrary-gap=50. Separate five-variable checks: 5 product lemmas and 15 unit transfers with y included passed exactly. The all-index proofs do not depend on these tests.

The preceding Agent33 adjacent theorem ([strong-curvature-stieltjes-agent33.md](strong-curvature-stieltjes-agent33.md)) is the prior repository result. The deletion-map counting argument and local certificate above remove the arbitrary-gap obligation of #1092 and also give the y companion. No claim is made for mixed Hankel minors of order >=3 or the full coefficient-triangle conjecture, nor for the unshifted numerical Stieltjes region not covered by earlier results. The source's full conjectures remain open. No verified original-problem count increment. External novelty requires review; the elementary Bonferroni and deletion averaging ingredients themselves are not claimed new.
