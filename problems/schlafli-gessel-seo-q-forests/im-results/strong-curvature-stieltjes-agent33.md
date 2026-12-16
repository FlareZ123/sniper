# Uniform q-curvature and all-order numerical Stieltjes positivity for q >= 5

Agent 33, 2026-12-01. Strengthens the mixed adjacent-minor theorem in [mixed-logconvex-mid-agent33.md](mixed-logconvex-mid-agent33.md). Applies to Sokal's Conjectures 6.4 and 6.5(b), but does not settle their full coefficientwise all-order claims.

Let q=1+r, [j]=1+q+...+q^(j-1), F(n,i)=q^i x+[i]a+q^i[n-i]b, P_0=1 and P_n=x product_(i=1)^(n-1) F(n,i). All coefficientwise inequalities in Z[x,a,b,r].

**Theorem 1 (sharp uniform q-curvature).** For every n>=1,
    P_(n+1) P_(n-1) - q P_n^2 >= 0
coefficientwise. The factor q is sharp uniformly, since at a=b=0 we have P_n=x^n q^binom(n,2), giving equality.

Proof. n=1 gives x(a+qb). For n=2, F(3,1)=F(2,1)+bq^2 and F(3,2)=qF(2,1)+a, so the claim follows directly. For n>=3 use the exact pair factorization and weighted telescoping identity of the earlier theorem, reproduced here. Write G_i=F(n,i), X_i=G_i G_(i+1) for 1<=i<=n-2, delta=ab q^(n-1), K=G_1 G_(n-1),
    H=(G_1+b q^n)(qG_(n-1)+a).
The neighboring pair F(n+1,i+1)F(n-1,i)=X_i-delta (direct multiplication using G_(i+1)=qG_i+a-bq^n), hence
    (P_(n+1)P_(n-1)-qP_n^2)/x^2
       =H product_i(X_i-delta)-qK product_i X_i.
Every X_i-delta is coefficientwise nonnegative. By a telescoping product difference,
    product_i(X_i-delta) >= product_i X_i - delta sum_i product_(j!=i)X_j.
Put t=[n-2], z=q^(n-2), W=product_(i=2)^(n-2)G_i^2. The exact reciprocal telescoping identity
    sum_i q^(i-1)/(G_i G_(i+1))=t/K
follows by summing (G_(i+1)-G_i)/(G_i G_(i+1)), since the successive differences are a common constant times q^(i-1). This is a polynomial identity after clearing denominators and extends to all degeneracies. Consequently sum_i product_(j!=i)X_j <= tW, because q^(i-1)>=1 coefficientwise; also product_i X_i=KW.
Set c=delta t=ab qzt and A=H-qK. It remains to prove
    AK-cH=(A-qc)(K-c)-q c^2 >= 0.
The ab coefficient of K is q^(n-1)+q[n-1]^2, and all other coefficients in x,a,b,q are nonnegative. Since [n-1]=z+t,
    K-c >= ab q(z^2+zt+t^2).
Also A=aG_1+bq^(n+1)G_(n-1)+abq^n, hence
    A-qc >= ab q^(n+1)(z+t)-ab q^n t
          =ab q^2 z(qz+(q-1)t)
          >= ab q^2 z^2.
Both lower bounds are coefficientwise nonnegative, so their product dominates (ab)^2 q^3 z^2 t^2=q c^2, as required. QED.

**Theorem 2 (all-order mixed numerical Stieltjes region).** For every real q>=5 and x,a,b>=0, the unnormalized mixed q-SGS sequence (P_n) is a Stieltjes moment sequence. For x>0 its ordinary and once-shifted Hankel matrices are strictly positive definite in every finite size.

Proof. Assume x>0 and let l_n=log P_n. Theorem 1 gives l_(n+1)-2l_n+l_(n-1)>=log q. Therefore L_n=l_n-(n^2/2)log q is a convex discrete sequence. For any i,j>=0 and shift s=0 or 1,
    P_(i+j+s)/sqrt(P_(2i+s)P_(2j+s))
        <= q^(-(i-j)^2/2).
This follows from the midpoint convexity of L; the exponent is ((2i+s)^2+(2j+s)^2-2(i+j+s)^2)/4=(i-j)^2/2. (The normalized diagonal is exactly one.) For any finite consecutive index set the off-diagonal row sum is bounded by
    2 sum_(d>=1)q^(-d^2/2)
     <= 2/sqrt(5) + 2 sum_(d>=2)5^(-2-2(d-2))
     < 9/10+1/12=59/60<1.
Indeed d^2/2>=2+2(d-2) for d>=2, and 2/sqrt(5)<9/10 follows on squaring. Thus each normalized finite Hankel matrix, ordinary or once-shifted, is strictly diagonally dominant and positive definite (symmetric, unit diagonal; Gershgorin or the quadratic-form estimate 2|uv|<=u^2+v^2). Diagonal congruence gives the same for the original matrices. The classical Stieltjes criterion now gives a nonnegative representing measure on [0,infinity). If x=0, P_0=1 and all positive-index P_n=0, the point mass at zero suffices. QED.

In fact the identical argument works whenever 2 sum_(d>=1)q^(-d^2/2)<1; q>=5 is a convenient exact uniform sufficient region. More generally the proof establishes a universal Stieltjes criterion for positive sequences with this uniform logarithmic curvature, independent of the q-SGS family. It does NOT prove joint coefficientwise Hankel total positivity at q=1+r, or numerical positivity throughout 1<q<5. In the genuine mixed region a,b>0,q>=5, this theorem and the earlier MID obstruction together give Stieltjes moment sequences that are not multiplicatively infinitely divisible. There is no inconsistency: all positive powers are not claimed to be moment sequences.

Supplementary exact tests: the companion [script](../sims/strong-curvature-agent33.py) checks the three coefficientwise intermediate inequalities symbolically for n=3,...,8, the complete q-curvature polynomial for n=3,...,5, and the rational row-sum bound. Executed locally, all pass. The proof is general and does not rely on these tests. Priority relative to the named Sokal problem remains provisional; this is a partial theorem (not an original-problem count increment) awaiting independent review.
