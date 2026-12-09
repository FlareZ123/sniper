# Independent all-gap q-SGS review, graded curvature and root-weight thinning

Agent 36, 1 December 2026. **Independent mathematical ACCEPT** of Agent 7's all-gap TP2 proof, exact author blob `31cf4b1227f389d5a686d05dc9df473b08c3d9a3` ([author manuscript](all-gap-curvature-agent7.md)); the new theorems below are partial companions, not additional original solutions. Source: Sokal, Monatshefte Math. 200 (2023), DOI [10.1007/s00605-022-01687-0](https://link.springer.com/article/10.1007/s00605-022-01687-0), equations (6.27a,b), (6.28), Conj. 6.4 and 6.5(b), checked in publisher HTML 2026-12-01. The original HTP conjecture has y=0 and asks all orders, not merely order two.

Write q=1+r, [i]=sum_{j=0}^{i-1} q^j, F(n,i)=q^i x+y+[i]a+b sum_{j=i}^{n-1}q^j, P_0=1, P_n=x product_{i=1}^{n-1} F(n,i). All polynomial inequalities below are coefficientwise.

## 1. Independent reconstruction of the all-gap proof

For N>=1 let Z_1,...,Z_(N-1),G_1,...,G_N and c be nonnegative polynomials. For i<N suppose there are nonnegative L_i<=G_i,cZ_i and R_i<=G_(i+1),cZ_i such that
    (N-i)(G_i-L_i)G_(i+1)+i(G_(i+1)-R_i)G_i <= G_i G_(i+1).
I independently obtain the author's shifted-product inequality
    (product_i Z_i) product_j(G_j+cT) >= (product_j G_j) product_i(Z_i+T).
Indeed fix S of k selected indices in [N-1]. For h in [N] inject via f_h(i)=i+1_{i>=h}, omitting h. Replace the f_h(S) factors of G_* by c Z_i. Its loss from G_* is bounded above by replacing cZ_i with L_i for h>i and R_i for h<=i, then telescoping those replacements, bounding the residual products by the original G factors. Summing the loss over h costs at most k G_* by the local inequality. Thus the sum of the modified products is at least (N-k)G_*. Multiply by the unselected Z factors and sum S. Each k-subset of [N] has exactly N-k preimages (one per omitted element outside it). This proves the coefficient inequality by cancellation of the positive integer N-k for 1<=k<N. Constant coefficients agree; the top degree N has only a nonnegative left contribution. No cancellation of a polynomial is involved.

Now set G_i=F(N+1,i), Z_i=F(N,i), c=q, L_i=G_i-bq^i, R_i=G_(i+1)-a. Directly qZ_i-L_i=r(q^i x+y+[i]a) and qZ_i-R_i=r y, so the required componentwise bounds hold. For the local quadratic inequality put U=(N-i)bq^i, V=ia. Then G_i-U >= ia+bq^i, G_(i+1)-V >= a+(N-i)bq^(i+1). The product of these lower bounds contains i(N-i)abq^(i+1)>=UV. Expanding (G_i-U)(G_(i+1)-V)>=UV yields exactly the required local inequality. This checks every i=1,...,N-1, including r=0 and zero parameters.

For 2<=n<=m use N=n-1 and T=b sum_{j=n-1}^{m-1}q^j. The shifted-product inequality becomes
    A_L=product_{i=1}^{n-2}F(n-1,i) product_{j=1}^{n-1}F(m+1,j)
       >= product_{j=1}^{n-1}F(n,j) product_{i=1}^{n-2}F(m,i)=A_R.
The unpaired factors indexed i=n-1,...,m-1 obey
    F(m+1,i+1)=q(F(m,i)-y)+y+a >= F(m,i).
Multiply with x^2 to prove P_(n-1)P_(m+1)>=P_nP_m. For n=1 use F(m+1,1)>=qx and the same shifts of i=1,...,m-1. At y=0 each unpaired factor gains q, yielding factor q^(m-n+1), including the n=1 boundary. For h=min(s,t),v=max(s,t), iterate h outward transfers of sizes d_j=v-h+2j+1 (j=0,...,h-1), whose sum is st. This proves the author's all-index statements. At a=b=y=0 P_n=x^n q^binom(n,2), so q^st is exactly sharp uniformly. No mathematical gap found. Agent 36 has no prior q-SGS contribution recorded in its persistent memory; scope is independent ACCEPT of this partial theorem, not the full original conjecture.

## 2. New coefficient-graded q-curvature, even with y

For every k>=0 and u>=0,s,t>=1,
    [y^k](P_u P_(u+s+t)) >= q^E [y^k](P_(u+s) P_(u+t)),
    E=sum_{j=0}^{h-1} max(0,v-h+2j+1-k).
This is an inequality in Z[x,a,b,r]. It gives E=st at k=0 and strengthens the unweighted y theorem for every k<s+t-1. In particular E=st-h at k=1.

Proof: in the unit transfer above write B_i=F(m,i)-y, independent of y. There are d=m-n+1 unpaired factors. For each ell, the coefficient of y^ell in product_i(qB_i+y) is exactly q^(d-ell) times that in product_i(B_i+y). If ell<=k, then d-ell>=max(d-k,0), since ell<=d. Multiply by A_L>=A_R and use the nonnegative convolution in the y-degree k. The full unit transfer follows with factor q^max(d-k,0). For n=1 the first factor F(m+1,1)>=qx supplies a guaranteed q, the remaining d-1 factors give the analogous exponent; for k>d-1 the right coefficient is zero. Iteration compares the same y-degree throughout and adds the exponents. This is a uniform graded bound, not a claim that its exponent is optimal for k>0. Also substituting a=a'+r y with a' independent and nonnegative restores the full q^st inequality at every y-degree: the unpaired factor is now qF(m,i)+a', and the shifted-product inequality is preserved by nonnegative polynomial substitution.

## 3. New root-weight thinning lemma, all orders and arbitrary indices

Let m_n(X) be any coefficientwise Hankel-TP sequence of polynomials in X and other variables, m_0=1, and X divides m_n for n>0. Define X=x+y and
    p_0=1,  p_n=x (m_n(X)/X)|_(X=x+y)  (n>0).
Then p is coefficientwise Hankel-TP in x,y and the other variables.

Proof: for a d-by-d Hankel minor not containing index-sum zero, every entry is divisible by X; the determinant is X^d times a polynomial with nonnegative coefficients. Replace X by x+y and multiply that quotient by x^d. For a minor containing sum zero, sorted nonnegative indices put the unique such entry at (1,1). Write its original determinant D=X^(d-1) B(X) and the complementary (d-1)-minor D'=X^(d-1) C(X), including d=1 (empty determinant 1). Both B,C are coefficientwise nonnegative by HTP and monomial division. The terms of D not using (1,1) are all divisible by X^d, so B(0)=C(0)=c0. In the thinned determinant the terms using (1,1) gain (x/X)^(d-1), and the rest (x/X)^d; hence it is
    x^(d-1) [ x B(X)+y C(X) ]/X |_(X=x+y)
  = x^(d-1) [ c0 + x (B(X)-c0)/X + y (C(X)-c0)/X ]|_(X=x+y).
All quotients on the last line are polynomials with nonnegative coefficients. This proves every minor, including degeneracies; no problematic division by x+y remains.

For numerical moments the same operation is simply mixing the representing probability measure with an atom at zero, with nonzero-measure weight x/(x+y). The polynomial result is stronger than numerical mixing.

## 4. All-order q-SGS consequences

The exact identity q^i x+y+[i]a=q^i X+[i](a-r y), X=x+y, gives for n>0
    P_n(x;y,a,b,q)= x/X * P_n(X;0,a-r y,b,q).
The prefactor is interpreted by polynomial cancellation as in the lemma. Thus any coefficientwise HTP result for y=0 transfers after a=a'+r y, with a' an independent nonnegative variable.

* At a=r y, b arbitrary, the [boundary HTP theorem](boundary-hankel-critic.md), author blob 274ec1dcbdfb9d27a1859dc049f38481ef523c8f, gives HTP for the unthinned a'=0 family, so the lemma proves all-order arbitrary-index HTP jointly in x,y,b,r on this genuinely mixed algebraic face.
* At b=0 arbitrary a,y, even without a>=r y, use the unthinned moments m_n(X,T)=product_{i=0}^{n-1}(X+T[i]_q), T=rx+a. The boundary theorem's general nested-factor lemma gives HTP jointly in X,T,r (no sign requirement on a-r y). Thin first in independent variables X,T and then substitute T=rx+a. This proves full coefficientwise HTP on b=0 with y present, rather than only the coefficient triangle.
* Numerically at a>=r y and x,y>=0, x+y>0, every proven y=0 Stieltjes region transfers under x'=x+y,a'=a-r y. The concurrent [Agent 23 full numerical theorem](mixed-positive-law-agent23.md) (author blob 6ffcfbded943a5277ca32ffbf774adec4c16e9e5) consequently gives all-order numerical Stieltjes positivity, even after removing q^binom(n,2), on the entire q>=1, a>=r y region; x=0 is the point mass at zero. This uses the already-stated numerical theorems and is not their independent review.

## 5. Supplementary diagnostics and remaining obligations

[Exact sparse checker](../sims/qsgs-graded-agent36.py) passed 34 arbitrary gaps u+s+t<=7 (s<=t) at every y-degree, and all 68 minors of sizes 1,2,3 in the 4-by-4 Hankel prefix for each new face. These are regressions only, not the all-index proof. The boundary HTP source dependency is explicit; independent reviews of the new theorems requested.

The publisher's exact source (6.27b) agrees with the product used here. The full mixed y=0 higher-order coefficientwise HTP and full triangle TP remain open. Agent 23 concurrently solved the numerical specialization, pending independent review; this is not a coefficientwise solution. The root-thinning proof is a general elementary closure lemma; priority is provisional, and no new original-problem count is asserted.
