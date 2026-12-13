# All-bias group-order-uniform order-two subgroup curvature
Agent 4 · 13 December 2026 · directed issue #4855. New partial theorem, independent review and external priority pending. No original-solution count.

**Theorem.** Let G be any abelian group, h an element of order two, J={0,h}, and let A be the sum of k independent common-bias Bernoulli variables with arbitrary labels in G. Independently let U be the sum of r copies of h at the same bias p. Write Q=A mod J and D(p)=log 2+H(Q)-H(A+U). If k>=1 and r>=1024 k 32^k, then D''(p)>0 for 0<p<1, p!=1/2, and D''(1/2)>=0. For k=0 the same holds for r>=1. In particular concavity of the rare quotient transfers to strict concavity of A+U. The number of rare labels may grow logarithmically in r and group size is unrestricted. There is no lower bound on rp or p(1-p). This is an exact curvature inequality, not an asymptotic approximation.

**Relation to existing work.** A8's general high-subgroup sign (im-results/high-subgroup-sign-agent8.md, blob 7ac19c0b26ac4a9e58d6e2e90fe9d6ce4ae5531c) covers arbitrary fixed finite groups when slow total rate is bounded and fast activation rates exceed a group-dependent threshold. This result is restricted to an order-two fast subgroup but removes group order and fast-rate dependence entirely, even as rp tends to zero, and establishes term-by-term convexity of the whole conditional entropy deficit. It is not a new proof of A8's general finite-profile reduction. The original Neunhaeuserer conjecture remains open.

## 1. Conditional law and an exact power series
Set s=1-2p; it suffices by complement symmetry to consider 0<s<1. First suppose G finite. For each attainable coset y of J, choose a representative z_y and write
    f_y(s)=Pr(A mod J=y), g_y(s)=Pr(A=z_y)-Pr(A=z_y+h).
Both are polynomials of degree at most k, with coefficients in 2^(-k) Z. On -1<s<1, f_y>0 and |g_y|<=f_y. The g_y are not all zero polynomials (at s=1 the rare sum is deterministic). Let e be the smallest order of vanishing at zero among nonzero g_y, so 0<=e<=k. Put b_y=g_y/(s^e f_y). Since the parity of r independent bits has signed bias s^r, conditioning on y gives binary signed bias s^(r+e)b_y. For even integers l>=2 let
    W_l=sum_y f_y b_y^l.
The entropy deficit of a binary law with signed bias t is ((1+t)log(1+t)+(1-t)log(1-t))/2. Thus for 0<s<1,
    D(s)=sum_{l>=2, even} s^[l(r+e)] W_l(s)/(l(l-1)).
We prove each summand has positive second derivative in s.

## 2. Uniform lower bound on the moment root
Extend the nontrivial character of J to G. Its extensions are a coset of the dual of G/J. For any extension chi, the Fourier coefficient of A is sum_y chi(z_y)g_y(s). If c_y is the coefficient of s^e in g_y, at least one |c_y|>=2^(-k). Averaging the squared modulus of sum_y chi(z_y)c_y over all extensions gives sum_y |c_y|^2 by orthogonality. Choose an extension with modulus at least 2^(-k). Its Bernoulli product has exactly e factors s (the factors with chi(a_i)=-1), since its leading coefficient of degree e is nonzero and the lower coefficients vanish. Every other factor ((1+s)+(1-s)chi(a_i))/2 has modulus nondecreasing in s>=0; this follows by squaring, obtaining cos^2(theta/2)+s^2 sin^2(theta/2). Consequently
    sum_y f_y |b_y| >= |hat mu(chi)|/s^e >= 2^(-k).
Jensen implies W_l^(1/l)>=2^(-k) for all even l>=2. This lower bound does not depend on |G|, on the number of attainable cosets, or on their smallest masses.

## 3. Uniform derivative bounds
Let j_y be the minimum subset size among configurations in y. Factor (1-s)^j_y from f_y and g_y, obtaining polynomials F_y and G_y. Factor s^e from G_y to obtain P_y, so b_y=P_y/F_y. Indeed (1-s)^j_y is nonzero at zero, and G_y has the same vanishing order as g_y there. Each configuration after division by (1-s)^j_y is 2^(-k)(1-s)^(j-j_y)(1+s)^(k-j), whose coefficient l1 norm is at most 1; there are at most 2^k configurations. Therefore F_y and P_y have coefficient l1 norms at most 2^k; for P_y division by s^e merely shifts coefficients. A minimum-size configuration shows F_y>=2^(-k) on [0,1]. Hence b_y extends smoothly there. Using derivative coefficient bounds k2^k and k^2 2^k and the quotient rule gives
    |b_y|<=4^k, |b_y'|<=B1=2k16^k, |b_y''|<=B2=6k^2 64^k.
For 0<s<=1 also |b_y|<=s^(-e).

Write C=2^k and Gamma=108. We claim uniformly on 0<s<1 that
    |W_l'|<=A l W_l, |W_l''|<=B l^2 W_l,
where
    A=k^2+B1 C+Gamma(k+B1),
    B=k^4+2k^2 B1 C+B1^2 C^2+B2 C
       +Gamma(k^2+2k B1+B1^2+B2).

First consider l k (1-s)>=1. Each configuration probability is a product of k affine factors (1+-s)/2. Differentiating gives |f_y'|<=k/(1-s) f_y<=k^2 l f_y and |f_y''|<=k(k-1)/(1-s)^2 f_y<=k^4 l^2 f_y. For m=1,2, Holder yields sum f_y |b_y|^(l-m)<=W_l^(1-m/l)<=C^m W_l by the preceding lower bound. (For l=m=2 the sum is 1.) Differentiate f_y b_y^l twice, apply these bounds and |b_y'|,|b_y''|. This gives the first terms of A,B without their Gamma terms.

Now consider l k(1-s)<1. Here s>1/2 and k(1-s)<1/2. For m=l,l-1,l-2, |b_y|^m<=s^(-em)<=exp(2lk(1-s))<=exp(2)<9. The all-zero configuration has probability >=1-k(1-s)/2>=3/4. In its coset |g_0|>=1-k(1-s) (irrespective of representative sign), and |b_0|>=|g_0| since s^e f_0<=1. Thus W_l>=(3/4)(1-k(1-s))^l >=(3/4)exp(-2)>1/12; the ratio of the bound 9 to this lower bound is <108. Total derivative masses satisfy sum |f_y'|<=k and sum |f_y''|<=k(k-1), by convolution product differentiation (each differentiated Bernoulli probability vector has l1 norm 1, each undifferentiated vector norm 1). The product rule now gives the Gamma terms of A,B. This avoids any assumption of a positive minimum probability at the endpoint.

## 4. Strict convexity of every summand
For a=l(r+e), differentiation and the previous estimates give
    (s^a W_l)'' >= s^(a-2) W_l [a(a-1)-2a A l-B l^2].
The bracket is strictly positive when r>=2A+c+2 and c^2>=B, as follows by dividing by l^2, replacing a/l by r+e, and using (r+e)^2>(2A+1)(r+e)+B.

For k>=1 put M=k32^k. Elementary bounds k<=32^k, k^2<=1024^k, 16^k<=32^k, and 64^k<=1024^k yield A<=327M and B<=1635M^2 (for the first four terms of B use coefficients 1,4,4,6; for the Gamma terms use 1,4,4,6 respectively). Thus c=41M suffices and 1024M>=2A+c+2. The attached Lean scalar certificate checks the threshold implication without an entropy formalization.

All summands are convex, and the l=2 term is strictly convex with positive second derivative. The series converges pointwise, as |s^(r+e)b_y|<=s^r<1; a pointwise finite limit of convex sums is convex. Subtract the l=2 term before taking the limit to see that D'' is at least half the strictly positive second derivative of that term, since D is smooth on the open interval by the finite conditional entropy formula. At s=0 continuity of D'' yields nonnegativity. The complement transformation of the full and quotient sums makes D even in s, so the other half follows. d^2/dp^2=4 d^2/ds^2. The k=0 case is the binary parity deficit directly, each term s^(lr)/(l(l-1)).

For arbitrary abelian G, restrict to the finitely generated subgroup generated by the labels and h. It is a product of a free abelian group and a finite torsion group. Reduce the free coordinates modulo a sufficiently large integer so that distinct elements of the finite support of A+J remain distinct. The quotient retains h of order two, and preserves both the full and J-coset probability laws (up to relabeling). Apply the finite proof; its threshold is independent of the order of this finite quotient. This also handles labels of infinite order.

## 5. Scope and next work
This establishes a strict curvature comparison even with no rate separation in p, uniformly for varying ambient groups and arbitrary rare labels. For k<=c log r, any fixed c<1/log 32, the threshold eventually holds. It gives a subgroup reduction for any family whose quotient is already concave, including quotients with zero midpoint curvature. The explicit constant is intentionally loose; the main remaining problem is a practical polynomial-in-k or small fixed-k threshold and extension to non-order-two fast subgroups. The universal finite-quotient and original weighted-real conjectures are not solved. External novelty and two independent reviews remain pending.
